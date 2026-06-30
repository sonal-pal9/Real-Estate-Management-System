import java.sql.*;
import java.util.*;
public class sg6_dba {
    public static void main(String[] args)
    {   String url="jdbc:mysql://localhost:3306/realestates";
        String username="root";
        String password="sonal@3007";
        Scanner in=new Scanner(System.in);
        try{
            Connection con=DriverManager.getConnection(url,username,password);
            System.out.println("connected to database!");
            
            
            while(true)
            {   System.out.println("MENU");
                System.out.println("1.predefined demo queries");
                System.out.println("2.Custom Sql queries");
                System.out.println("3.Show all tables");
                System.out.println("4.show contents of tables");
                System.out.println("5.Exit");
                
                System.out.println("enter your choice");
                int choice=in.nextInt();
                switch(choice)
                {
                    case 1:
                        predefinedquery(con, in);
                        break;
                    case 2:
                        customquery(con,in);
                        break;
                    case 3:
                        System.out.println("current tables in the db:");
                        executeSelect(con,"SHOW TABLES");
                        
                        break;
                    case 4:
                        while(true)
                        {
                        System.out.println("view tables:");
                        System.out.println("1.users table");
                        System.out.println("2.agent Table");
                        System.out.println("3.property table");
                        System.out.println("4.address table");
                        System.out.println("5.deals table");
                        System.out.println("6.exit");
                        System.out.println("enter your choice:");
                        int n=in.nextInt();
                        in.nextLine();
                        switch(n)
                        {

                        case 1:
                            executeSelect(con,"select * from users");
                            break;
                        case 2:
                            executeSelect(con,"select * from agent");
                            break;
                        case 3:
                            executeSelect(con,"select * from property");
                            break;
                        case 4:
                            executeSelect(con,"select * from address");
                            break;
                        case 5:
                            executeSelect(con,"select * from deals");
                            break;
                        case 6:
                            break;
                        default:
                            System.out.println("invalid");
                            break;

                        }
                    if(n==6)
                    {
                        break;
                    }
                    break;
                }
                        
                     
                    case 5:
                        return;
                    default:
                        System.out.println("invalid choice");


                }
            }

    }
    catch(SQLException e) {
         System.out.println("SQL Error: " + e.getMessage());
    } catch(Exception e) {
        System.out.println("Error: " + e.getMessage());
    }

    }
    public static void customquery(Connection con,Scanner in)
    {
        while(true)
        {
            System.out.println("-:Custom query menu:-");
            System.out.println("1.run select queries");
            System.out.println("2.run insert/update/delete queries");
            System.out.println("3.Exit");
            System.out.println("enter:");
            int choice=in.nextInt();
            switch(choice)
            {
                case 1:
                    System.out.println(
                        "enter your select Query"
                    );
                    in.nextLine();
                    String query=in.nextLine();
                    executeSelect(con,query);
                    break;
                case 2:
                    System.out.println("enter your insert/update/delete query");
                    in.nextLine();
                    String upquery=in.nextLine();
                    executeUpdate(con,upquery);
                    break;
                case 3:
                    return;
                default:
                    System.out.println("invalid choice entered");
            }


        }
    }
    public static void predefinedquery(Connection con,Scanner in)
    {
        while (true) {
            System.out.println("---MENU---");
            System.out.println("1.List the houses in Guwahati that are built later than 2023 and are available for rent");
            System.out.println("2.Find the addresses of the houses in guwahati costing between Rs.20,00,000 and Rs. 60,00,000");
            System.out.println("3.Find the addresses of the houses for rent in G.S.Road with at least 2 bedrooms and costing less than Rs.15,000 per month");
            System.out.println("4.Find the name of the agent who has sold the most property in the year 2023 by total amount in rupees");
            System.out.println("5.For each agent, compute the average selling price of properties sold in 2018, and the average time the property was on the market");
            System.out.println("6.List the details of the most expensive houses and the houses with the highest rent, in the database");
            System.out.println("7.Exit");
            
            System.out.println("enter your choice:");
            int choice=in.nextInt();
            String query="";

            switch(choice)
            {
                case 1:
                    query="select * from property p join address a on p.addressid=a.addressid " + 
                "where a.city='guwahati'"+"and p.construction_year>2023 "+" and p.purpose='Rent'"+" and p.propstatus='available';";
                executeSelect(con, query);
                    break;
                case 2:
                    query="select a.addressid,a.houseno,a.streetname,a.street_number,a.city,a.state,a.pincode,p.sale_price"+
                    " from address a join property p on a.addressid=p.addressid"+" where a.city='Guwahati' and p.purpose='sale' and p.sale_price between 2000000 and 6000000;";
                    executeSelect(con, query);
                    break;
                case 3:
                    query = "select a.addressid, a.houseno, a.streetname, a.street_number, a.city, a.state, a.pincode, p.rent_price " +
                    "from address a join property p on a.addressid = p.addressid " +
                    "where lower(p.purpose) = 'rent' " +
                    "and lower(p.propstatus) = 'available' " +
                    "and p.num_bedrooms >= 2 " +
                    "and p.rent_price < 15000 " +
                    "and lower(a.streetname) like '%gs road%';";
                    executeSelect(con, query);
                case 4:
                    query = "SELECT u.firstname, u.lastname, SUM(d.deal_price) AS total_sales " +
                    "FROM deals d " +
                    "JOIN agent ag ON d.agentid = ag.agentid " +
                    "JOIN users u ON ag.agentid = u.userid " +
                    "WHERE YEAR(d.deal_date) = 2023 " +
                    "GROUP BY u.userid, u.firstname, u.lastname " +
                    "ORDER BY total_sales DESC " +
                    "LIMIT 1";
                    executeSelect(con, query);
                    break;
                case 5:
                    query="SELECT u.firstname, u.lastname, " +
                                "AVG(d.deal_price) AS avg_selling_price, " +
                                "AVG(DATEDIFF(d.deal_date, p.listed_date)) AS avg_days_on_market " +
                                "FROM deals d " +
                                "JOIN property p ON d.propid = p.propid " +
                                "JOIN agent ag ON d.agentid = ag.agentid " +
                                "JOIN users u ON ag.agentid = u.userid " +
                                "WHERE YEAR(d.deal_date) = 2018 " +
                                "AND LOWER(p.purpose) = 'sale' " +
                                "GROUP BY u.userid, u.firstname, u.lastname;";
                    executeSelect(con, query);
                    break;
                case 6:
                    query="select * from property "+
                    "where sale_price=(select max(sale_price) from property ) or rent_price=(select max(rent_price) from property);";
                    executeSelect(con, query);
                    break;
                case 7:
                    System.out.println("exiting...");
                    return;
                default:
                    System.out.println("invalid choice");
                    continue;
                
            }


        }
    }
    public static void executeSelect(Connection con,String query)
    {
try{
    Statement stmt=con.createStatement();
    ResultSet rs=stmt.executeQuery(query);
    ResultSetMetaData md=rs.getMetaData();
    int columns=md.getColumnCount();
    boolean found=false;
    for (int i = 1; i <= columns; i++) {
        System.out.printf("%-20s",md.getColumnName(i));
    }
    System.out.println();
    for(int i=1;i<=columns;i++){
    System.out.print("-----------------");
    }
    System.out.println();
    
    while(rs.next())
    {
        found=true;
        for(int i=1;i<=columns;i++)
        {
            String value=rs.getString(i);
            if(value==null)
            {
                value="NULL";
            }
            System.out.printf("%-20s", value);

        }
        System.out.println();
    }
    if(!found)
    {
        System.out.println("no records found");
    }   

        rs.close();
        stmt.close();
    

}catch(SQLException e)
{
    System.out.println("Sql error:"+e.getMessage());
}
    }
    public static void executeUpdate(Connection con,String query)
    {
        try{
            Statement stmt=con.createStatement();
            int rows=stmt.executeUpdate(query);
            System.out.println("rows affected:"+rows);
            stmt.close();
        }
        catch(SQLException e)
        {
            System.out.println("SQl Error:"+e.getMessage());
        }
    }
}