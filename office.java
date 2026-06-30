import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.SQLException;
import java.util.LinkedHashSet;
import java.util.Scanner;
import java.util.Set;

public class office {

    static final String url = "jdbc:mysql://localhost:3306/realestates";
    static final String DB_USERNAME = "root";
    static final String DB_PASSWORD = "";

    static final String OWNER_USERNAME = "manager";
    static final String OWNER_HASH = "866485796cfa8d7c0cf7111640205b83076433547577511d81f8030ae99ecea5";

    static final Scanner in = new Scanner(System.in);

    public static void main(String[] args) {

        try (Connection con = DriverManager.getConnection(url, DB_USERNAME, DB_PASSWORD)) {

            System.out.println("Connected to database!");

            System.out.println("\n------ REAL ESTATE OWNER LOGIN ------");

            String ownerUser = readNonEmptyString("Enter username: ");
            String pass = readNonEmptyString("Enter password: ");

            if (!(OWNER_USERNAME.equals(ownerUser) && OWNER_HASH.equals(hash(pass)))) {
                System.out.println("Login failed! Invalid username or password.");
                return;
            }

            System.out.println("Successfully Logged in...");

            boolean running = true;

            while (running) {

                System.out.println("\n------ OWNER MENU ------");
                System.out.println("1. View Sales Report");
                System.out.println("2. View Rental Report");
                System.out.println("3. Agent Report");
                System.out.println("4. Sales Report by Particular Agent");
                System.out.println("5. Rental Report by Particular Agent");
                System.out.println("6. Area Wise Property Count");
                System.out.println("7. Most Active Agent");
                System.out.println("8. Logout");

                int n = readMenuChoice("Enter choice: ", 1, 8);

                String query;

                switch (n) {

                    case 1:
                        query = """
                                select distinct d.agentid,u.firstname,d.dealid,
                                d.deal_date,d.propid,d.deal_price,
                                p.property_type,p.num_bedrooms,a.city,p.purpose
                                from deals d
                                join property p on d.propid=p.propid
                                join address a on p.addressid=a.addressid
                                join users u on d.agentid=u.userid
                                where lower(p.purpose)='sale'
                                order by d.deal_date
                                """;
                        executeQuery(con, query);
                        break;

                    case 2:
                        query = """
                                select distinct d.agentid,u.firstname,d.dealid,
                                d.deal_date,d.propid,d.deal_price,
                                p.property_type,p.num_bedrooms,a.city,p.purpose
                                from deals d
                                join property p on d.propid=p.propid
                                join address a on p.addressid=a.addressid
                                join users u on d.agentid=u.userid
                                where lower(p.purpose)='rent'
                                order by d.deal_date
                                """;
                        executeQuery(con, query);
                        break;

                    case 3:
                        query = """
                                select ag.agentid, u.firstname, u.lastname,
                                count(case when lower(p.purpose)='sale' then 1 end) as total_sales,
                                coalesce(sum(case when lower(p.purpose)='sale'
                                then d.deal_price end),0) as sales_amount,
                                count(case when lower(p.purpose)='rent' then 1 end) as total_rentals,
                                coalesce(sum(case when lower(p.purpose)='rent'
                                then d.deal_price end),0) as rental_amount
                                from agent ag
                                join users u on ag.agentid=u.userid
                                left join deals d on ag.agentid=d.agentid
                                left join property p on d.propid=p.propid
                                group by ag.agentid,u.firstname,u.lastname
                                order by sales_amount desc
                                """;
                        executeQuery(con, query);
                        break;

                    case 4:
                        viewSalesByAgent(con);
                        break;

                    case 5:
                        viewRentalsByAgent(con);
                        break;

                    case 6:
                        query = """
                                select a.city,a.state,
                                count(p.propid) as total_properties,
                                count(case when lower(p.propstatus)='available'
                                then 1 end) as available_properties,
                                count(case when lower(p.propstatus)='sold'
                                then 1 end) as sold_properties,
                                count(case when lower(p.propstatus)='rented'
                                then 1 end) as rented_properties
                                from property p
                                join address a on p.addressid=a.addressid
                                group by a.city,a.state
                                order by total_properties desc
                                """;
                        executeQuery(con, query);
                        break;

                    case 7:
                        query = """
                                select d.agentid,u.firstname,u.lastname,
                                count(d.dealid) as total_deals,
                                sum(d.deal_price) as total_business
                                from deals d
                                join users u on d.agentid=u.userid
                                group by d.agentid,u.firstname,u.lastname
                                having count(d.dealid)=(
                                    select max(deal_count)
                                    from(
                                        select count(*) as deal_count
                                        from deals
                                        group by agentid
                                    ) temp
                                )
                                """;
                        executeQuery(con, query);
                        break;

                    case 8:
                        System.out.println("Logged out...");
                        running = false;
                        break;
                }
            }

        } catch (SQLException e) {
            System.out.println("Database connection failed: " + humanizeSqlError(e));
        } catch (Exception e) {
            System.out.println("Unexpected error: " + e.getMessage());
        }
    }

    public static void viewSalesByAgent(Connection con) {
        try {
            int agentId = readPositiveInt("Enter Agent ID: ");

            if (!recordExists(con, "select agentid from agent where agentid = ?", agentId)) {
                System.out.println("Agent ID does not exist.");
                return;
            }

            String sql = """
                    select d.agentid,d.dealid,d.deal_date,
                    d.propid,d.deal_price,p.property_type,
                    p.num_bedrooms,p.areasqft,p.propstatus
                    from deals d
                    join property p on d.propid=p.propid
                    where lower(p.purpose)='sale'
                    and d.agentid=?
                    order by d.deal_date desc
                    """;

            try (PreparedStatement ps = con.prepareStatement(sql)) {
                ps.setInt(1, agentId);
                try (ResultSet rs = ps.executeQuery()) {
                    printResultSet(rs);
                }
            }

        } catch (SQLException e) {
            System.out.println("Sales Report Failed: " + humanizeSqlError(e));
        }
    }

    public static void viewRentalsByAgent(Connection con) {
        try {
            int agentId = readPositiveInt("Enter Agent ID: ");

            if (!recordExists(con, "select agentid from agent where agentid = ?", agentId)) {
                System.out.println("Agent ID does not exist.");
                return;
            }

            String sql = """
                    select d.agentid,d.dealid,d.deal_date,
                    d.propid,d.deal_price,p.property_type,
                    p.num_bedrooms,p.areasqft,p.propstatus
                    from deals d
                    join property p on d.propid=p.propid
                    where lower(p.purpose)='rent'
                    and d.agentid=?
                    order by d.deal_date desc
                    """;

            try (PreparedStatement ps = con.prepareStatement(sql)) {
                ps.setInt(1, agentId);
                try (ResultSet rs = ps.executeQuery()) {
                    printResultSet(rs);
                }
            }

        } catch (SQLException e) {
            System.out.println("Rental Report Failed: " + humanizeSqlError(e));
        }
    }

    public static void executeQuery(Connection con, String query) {
        try (PreparedStatement ps = con.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            printResultSet(rs);
        } catch (SQLException e) {
            System.out.println("Query Error: " + humanizeSqlError(e));
        }
    }

    public static void printResultSet(ResultSet rs) throws SQLException {

        ResultSetMetaData md = rs.getMetaData();
        int cols = md.getColumnCount();
        boolean hasData = false;

        for (int i = 1; i <= cols; i++) {
            System.out.printf("%-20s", md.getColumnLabel(i));
        }

        System.out.println();

        for (int i = 1; i <= cols; i++) {
            System.out.print("--------------------");
        }

        System.out.println();

        while (rs.next()) {
            hasData = true;

            for (int i = 1; i <= cols; i++) {
                Object value = rs.getObject(i);
                System.out.printf("%-20s", value == null ? "NULL" : value.toString());
            }

            System.out.println();
        }

        if (!hasData) {
            System.out.println("No records found.");
        }
    }

    public static boolean recordExists(Connection con, String sql, Object value) throws SQLException {
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setObject(1, value);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }

    public static int readMenuChoice(String prompt, int min, int max) {
        while (true) {
            System.out.print(prompt);
            String s = in.nextLine().trim();
            try {
                int value = Integer.parseInt(s);
                if (value >= min && value <= max) return value;
                System.out.println("Enter a choice between " + min + " and " + max + ".");
            } catch (Exception e) {
                System.out.println("Invalid input. Enter a number.");
            }
        }
    }

    public static String readNonEmptyString(String prompt) {
        while (true) {
            System.out.print(prompt);
            String s = in.nextLine().trim();
            if (!s.isEmpty()) return s;
            System.out.println("This field cannot be empty.");
        }
    }

    public static int readPositiveInt(String prompt) {
        while (true) {
            System.out.print(prompt);
            String s = in.nextLine().trim();
            try {
                int value = Integer.parseInt(s);
                if (value > 0) return value;
                System.out.println("Enter a positive integer.");
            } catch (Exception e) {
                System.out.println("Invalid input. Enter a valid integer.");
            }
        }
    }

    public static String readChoice(String prompt, String... allowed) {
        Set<String> set = new LinkedHashSet<>();
        for (String a : allowed) set.add(a.toLowerCase());

        while (true) {
            System.out.print(prompt);
            String s = in.nextLine().trim().toLowerCase();
            if (set.contains(s)) return s;
            System.out.println("Allowed values: " + String.join(", ", set));
        }
    }

    public static String humanizeSqlError(SQLException e) {
        String msg = e.getMessage().toLowerCase();
        int code = e.getErrorCode();

        if (code == 1452 || msg.contains("foreign key constraint fails")) {
            return "Invalid reference. Related record does not exist.";
        } else if (code == 1062 || msg.contains("duplicate entry")) {
            return "Duplicate entry. This record already exists.";
        } else if (code == 1048 || msg.contains("cannot be null")) {
            return "A required field is missing.";
        } else if (msg.contains("incorrect date value") || msg.contains("incorrect datetime value")) {
            return "Invalid date value.";
        } else if (msg.contains("data too long")) {
            return "Input is too long for one of the fields.";
        } else if (msg.contains("out of range")) {
            return "A numeric value is out of allowed range.";
        } else if (msg.contains("doesn't have a default value")) {
            return "A required field was not provided.";
        } else if (msg.contains("unknown column")) {
            return "Database schema mismatch. A column name is incorrect or missing.";
        } else if (msg.contains("table") && msg.contains("doesn't exist")) {
            return "Database table not found.";
        } else {
            return "Database error occurred. Please check your input.";
        }
    }

    public static String hash(String input) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] bytes = md.digest(input.getBytes(StandardCharsets.UTF_8));
            StringBuilder sb = new StringBuilder();

            for (byte b : bytes) {
                sb.append(String.format("%02x", b));
            }

            return sb.toString();

        } catch (Exception e) {
            throw new RuntimeException("Hash Error");
        }
    }
}