import java.sql.Connection;
import java.sql.Date;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Types;
import java.util.LinkedHashSet;
import java.util.Scanner;
import java.util.Set;

public class agent {

    static final String url = "jdbc:mysql://localhost:3306/realestates";
    static final String DB_USERNAME = "root";
    static final String DB_PASSWORD = "";

    static final Scanner in = new Scanner(System.in);

    public static void main(String[] args) {
        try (Connection con = DriverManager.getConnection(url, DB_USERNAME, DB_PASSWORD)) {
            System.out.println("Connected to database!");

            System.out.println("\n------ AGENT LOGIN ------");
            int agentId = readPositiveInt("Enter Agent ID: ");
            System.out.print("Enter Password: ");
            String pass = readNonEmptyString("Enter Password: ");

            String loginQuery = "select agentid from agent where agentid=? and password_hash=?";

            try (PreparedStatement ps = con.prepareStatement(loginQuery)) {
                ps.setInt(1, agentId);
                ps.setString(2, office.hash(pass));

                try (ResultSet rs = ps.executeQuery()) {
                    if (!rs.next()) {
                        System.out.println("Login failed! Invalid agent ID or password.");
                        return;
                    }
                }
            }

            System.out.println("Successfully Logged in...");

            while (true) {
                System.out.println("\n------ AGENT MENU ------");
                System.out.println("1. View Available Properties");
                System.out.println("2. Add New Property");
                System.out.println("3. Record Deal");
                System.out.println("4. View My Deals");
                System.out.println("5. View My Related Properties");
                System.out.println("6. Logout");

                int n = readMenuChoice("Enter choice: ", 1, 6);

                switch (n) {
                    case 1 -> viewAvailableProperties(con);
                    case 2 -> addProperty(con);
                    case 3 -> recordDeal(con, agentId);
                    case 4 -> viewMyDeals(con, agentId);
                    case 5 -> viewMyRelatedProperties(con, agentId);
                    case 6 -> {
                        System.out.println("Logged out...");
                        return;
                    }
                }
            }

        } catch (SQLException e) {
            System.out.println("Database connection failed: " + humanizeSqlError(e));
        }
    }

    public static void viewAvailableProperties(Connection con) {
        String query = """
                select p.propid, p.ownerid, p.property_type,
                p.num_bedrooms, p.areasqft,
                p.purpose, p.propstatus,
                p.sale_price, p.rent_price,
                a.city, a.state
                from property p
                join address a on p.addressid = a.addressid
                where lower(p.propstatus)='available'
                order by p.propid
                """;
        office.executeQuery(con, query);
    }

    public static void addProperty(Connection con) {
        try {
            System.out.println("\n------ ADD PROPERTY ------");

            String propId = readAlphanumericId("Enter Property ID: ", 10);

            if (recordExists(con, "select propid from property where propid = ?", propId)) {
                System.out.println("Property ID already exists.");
                return;
            }

            int ownerId = readPositiveInt("Enter Owner ID: ");
            if (!recordExists(con, "select userid from users where userid = ?", ownerId)) {
                System.out.println("Owner ID does not exist.");
                return;
            }

            int addressId = readPositiveInt("Enter Address ID: ");
            if (!recordExists(con, "select addressid from address where addressid = ?", addressId)) {
                System.out.println("Address ID does not exist.");
                return;
            }

            String propertyType = readLimitedString("Enter Property Type: ", 15);
            int year = readYear("Enter Construction Year: ");
            double area = readPositiveDouble("Enter Area (sq ft): ");
            String facing = readOptionalLimitedString("Enter Facing Direction: ", 15);
            int bedrooms = readNonNegativeInt("Enter Bedrooms: ");
            String purpose = readChoice("Enter Purpose (sale/rent): ", "sale", "rent");
            String status = readChoice("Enter Status (available/sold/rented): ", "available", "sold", "rented");
            Date listedDate = readSqlDate("Enter Listed Date (YYYY-MM-DD): ");

            if (purpose.equals("sale") && status.equals("rented")) {
                System.out.println("Sale property cannot have status 'rented'.");
                return;
            }

            if (purpose.equals("rent") && status.equals("sold")) {
                System.out.println("Rent property cannot have status 'sold'.");
                return;
            }

            Double salePrice = null;
            Double rentPrice = null;

            if (purpose.equals("sale")) {
                salePrice = readPositiveMoney("Enter Sale Price: ");
            } else {
                rentPrice = readPositiveMoney("Enter Rent Price: ");
            }

            String sql = """
                    insert into property
                    (propid, ownerid, addressid, property_type,
                    construction_year, areasqft, facing_dir,
                    num_bedrooms, purpose, propstatus,
                    sale_price, rent_price, listed_date)
                    values(?,?,?,?,?,?,?,?,?,?,?,?,?)
                    """;

            try (PreparedStatement ps = con.prepareStatement(sql)) {
                ps.setString(1, propId);
                ps.setInt(2, ownerId);
                ps.setInt(3, addressId);
                ps.setString(4, propertyType);
                ps.setInt(5, year);
                ps.setDouble(6, area);

                if (facing.isEmpty()) {
                    ps.setNull(7, Types.VARCHAR);
                } else {
                    ps.setString(7, facing);
                }

                ps.setInt(8, bedrooms);
                ps.setString(9, purpose);
                ps.setString(10, status);

                if (salePrice == null) ps.setNull(11, Types.DECIMAL);
                else ps.setDouble(11, salePrice);

                if (rentPrice == null) ps.setNull(12, Types.DECIMAL);
                else ps.setDouble(12, rentPrice);

                ps.setDate(13, listedDate);

                int rows = ps.executeUpdate();
                System.out.println(rows + " property added successfully.");
            }

        } catch (SQLException e) {
            System.out.println("Add Property Failed: " + humanizeSqlError(e));
        }
    }

    public static void recordDeal(Connection con, int agentId) {
        try {
            System.out.println("\n------ RECORD DEAL ------");

            String propId = readAlphanumericId("Enter Property ID: ", 10);

            if (!recordExists(con, "select propid from property where propid = ?", propId)) {
                System.out.println("Property ID does not exist.");
                return;
            }

            int buyerId = readPositiveInt("Enter Buyer ID: ");
            if (!recordExists(con, "select userid from users where userid = ?", buyerId)) {
                System.out.println("Buyer ID does not exist.");
                return;
            }

            int ownerId = readPositiveInt("Enter Owner ID: ");
            if (!recordExists(con, "select userid from users where userid = ?", ownerId)) {
                System.out.println("Owner ID does not exist.");
                return;
            }

            if (buyerId == ownerId) {
                System.out.println("Buyer ID and Owner ID cannot be the same.");
                return;
            }

            if (!isMatchingOwner(con, propId, ownerId)) {
                System.out.println("Owner ID does not match this property.");
                return;
            }

            if (!isPropertyAvailable(con, propId)) {
                System.out.println("Property is not available for a new deal.");
                return;
            }

            double dealPrice = readPositiveMoney("Enter Deal Price: ");
            Date dealDate = readSqlDate("Enter Deal Date (YYYY-MM-DD): ");
            double commissionRate = readCommission("Enter Commission Rate: ");

            String sql = """
                    insert into deals
                    (propid,buyerid,ownerid,agentid,deal_price,deal_date,commission_rate)
                    values(?,?,?,?,?,?,?)
                    """;

            try (PreparedStatement ps = con.prepareStatement(sql)) {
                ps.setString(1, propId);
                ps.setInt(2, buyerId);
                ps.setInt(3, ownerId);
                ps.setInt(4, agentId);
                ps.setDouble(5, dealPrice);
                ps.setDate(6, dealDate);
                ps.setDouble(7, commissionRate);

                int rows = ps.executeUpdate();
                System.out.println(rows + " deal recorded successfully.");
            }

        } catch (SQLException e) {
            System.out.println("Record Deal Failed: " + humanizeSqlError(e));
        }
    }

    public static void viewMyDeals(Connection con, int agentId) {
        String sql = """
                select dealid, propid, buyerid, ownerid,
                deal_price, deal_date, commission_rate
                from deals
                where agentid=?
                order by deal_date desc
                """;

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, agentId);
            try (ResultSet rs = ps.executeQuery()) {
                office.printResultSet(rs);
            }
        } catch (SQLException e) {
            System.out.println("View Deals Failed: " + humanizeSqlError(e));
        }
    }

    public static void viewMyRelatedProperties(Connection con, int agentId) {
        String sql = """
                select distinct p.propid, p.ownerid,
                p.property_type, p.num_bedrooms,
                p.areasqft, p.purpose, p.propstatus,
                p.sale_price, p.rent_price
                from property p
                left join deals d on p.propid = d.propid
                where d.agentid = ?
                order by p.propid
                """;

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, agentId);
            try (ResultSet rs = ps.executeQuery()) {
                office.printResultSet(rs);
            }
        } catch (SQLException e) {
            System.out.println("View Properties Failed: " + humanizeSqlError(e));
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

    public static boolean isMatchingOwner(Connection con, String propId, int ownerId) throws SQLException {
        String sql = "select propid from property where propid = ? and ownerid = ?";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, propId);
            ps.setInt(2, ownerId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }

    public static boolean isPropertyAvailable(Connection con, String propId) throws SQLException {
        String sql = "select propid from property where propid = ? and lower(propstatus) = 'available'";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, propId);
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

    public static String readLimitedString(String prompt, int maxLen) {
        while (true) {
            String s = readNonEmptyString(prompt);
            if (s.length() <= maxLen) return s;
            System.out.println("Input too long. Maximum length is " + maxLen + " characters.");
        }
    }

    public static String readOptionalLimitedString(String prompt, int maxLen) {
        while (true) {
            System.out.print(prompt);
            String s = in.nextLine().trim();
            if (s.isEmpty()) return "";
            if (s.length() <= maxLen) return s;
            System.out.println("Input too long. Maximum length is " + maxLen + " characters.");
        }
    }

    public static String readAlphanumericId(String prompt, int maxLen) {
        while (true) {
            String s = readNonEmptyString(prompt).toUpperCase();
            if (s.length() > maxLen) {
                System.out.println("ID too long. Maximum length is " + maxLen + " characters.");
            } else if (!s.matches("[A-Z0-9]+")) {
                System.out.println("ID must contain only letters and digits, with no spaces.");
            } else {
                return s;
            }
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

    public static int readNonNegativeInt(String prompt) {
        while (true) {
            System.out.print(prompt);
            String s = in.nextLine().trim();
            try {
                int value = Integer.parseInt(s);
                if (value > 0) return value;
                System.out.println("Enter a positive integer greater than 0.");
            } catch (Exception e) {
                System.out.println("Invalid input. Enter a valid integer.");
            }
        }
    }

    public static double readPositiveDouble(String prompt) {
        while (true) {
            System.out.print(prompt);
            String s = in.nextLine().trim();
            try {
                double value = Double.parseDouble(s);
                if (value > 0) return value;
                System.out.println("Enter a value greater than 0.");
            } catch (Exception e) {
                System.out.println("Invalid input. Enter a valid number.");
            }
        }
    }

    public static double readPositiveMoney(String prompt) {
        while (true) {
            double value = readPositiveDouble(prompt);
            if (value <= 9999999999.99) return value;
            System.out.println("Value is too large.");
        }
    }

    public static double readCommission(String prompt) {
        while (true) {
            System.out.print(prompt);
            String s = in.nextLine().trim();
            try {
                double value = Double.parseDouble(s);
                if (value >= 0 && value <= 100) return value;
                System.out.println("Commission rate must be between 0 and 100.");
            } catch (Exception e) {
                System.out.println("Invalid input. Enter a valid number.");
            }
        }
    }

    public static int readYear(String prompt) {
        while (true) {
            int year = readPositiveInt(prompt);
            if (year >= 2000 && year <= 2026) return year;
            System.out.println("Enter a realistic year between 2000 and 2026.");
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

    public static Date readSqlDate(String prompt) {
        while (true) {
            System.out.print(prompt);
            String s = in.nextLine().trim();
            try {
                return Date.valueOf(s);
            } catch (Exception e) {
                System.out.println("Invalid date. Use YYYY-MM-DD.");
            }
        }
    }

    public static String humanizeSqlError(SQLException e) {
        String msg = e.getMessage().toLowerCase();
        int code = e.getErrorCode();

        if (code == 1452 || msg.contains("foreign key constraint fails")) {
            return "Invalid reference. Check owner ID, buyer ID, address ID, property ID, or agent ID.";
        } else if (code == 1062 || msg.contains("duplicate entry")) {
            return "Duplicate entry. This record already exists.";
        } else if (code == 1048 || msg.contains("cannot be null")) {
            return "A required field is missing.";
        } else if (msg.contains("incorrect date value") || msg.contains("incorrect datetime value")) {
            return "Invalid date. Use YYYY-MM-DD.";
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
}