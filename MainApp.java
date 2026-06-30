import java.util.Scanner;

public class MainApp {

    static Scanner sc = new Scanner(System.in);

    public static void main(String[] args) {

        while (true) {
            System.out.println("\n======================================");
            System.out.println("        REAL ESTATE SYSTEM");
            System.out.println("======================================");
            System.out.println("1. Login as Agent");
            System.out.println("2. Login as Office Owner");
            System.out.println("3. About / Contribution");
            System.out.println("4. Exit");
            System.out.println("======================================");
            System.out.print("Enter choice: ");

            int choice;
            try {
                choice = Integer.parseInt(sc.nextLine().trim());
            } catch (Exception e) {
                System.out.println("Invalid input!");
                continue;
            }

            switch (choice) {

                case 1:
                    System.out.println("\n--- Agent Login ---");
                    agent.main(null);
                    break;

                case 2:
                    System.out.println("\n--- Office Owner Login ---");
                    office.main(null);
                    break;

                case 3:
                    System.out.println("\n==============================================================");
                    System.out.println("                     PROJECT CONTRIBUTION");
                    System.out.println("================================================================");

                    System.out.printf("%-10s %-30s %-30s%n", "ID", "NAME", "CONTRIBUTION");
                    System.out.println("--------------------------------------------------------------");

                    System.out.printf("%-10s %-30s %-30s%n", "2401204", "Sonal Pal", "MainApp + Improvements + Some Agent Interface");
                    System.out.printf("%-10s %-30s %-30s%n", "2401219", "Nikhithaa Sreeya", "Office Interface");
                    System.out.printf("%-10s %-30s %-30s%n", "2401158", "Ramadugula Sai Pranav", "Security Management and Constraints");
                    System.out.printf("%-10s %-30s %-30s%n", "2401135", "N Chandu", "Agent Interface");

                    System.out.println("==============================================================");
                    break;

                case 4:
                    System.out.println("Exiting system...");
                    return;

                default:
                    System.out.println("Invalid choice, try again.");
            }
        }
    }
}