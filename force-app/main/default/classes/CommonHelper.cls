public with sharing class CommonHelper {
    
    public static void insertAccountRecord(){

        // Create object of the class
        Account acc = new Account();

        // Assign values
        acc.Name = 'Zee Corp';
        acc.Industry = 'Media';
        acc.AnnualRevenue = 1200000;
        acc.Rating = 'Hot';
        acc.Phone = '909987787';
        acc.Fax = '899989887';

        // Insert record
        Insert acc;

        //Print the confirmation
        if (acc.Id != null) {
            System.debug('Account record is created successfully. Record id is : '+acc.Id);
        }
    }

    public static void insertAccountWithRelatedContact(){

        // Create object of the class
        Account acc = new Account();

        // Assigning the values
        acc.Name = 'Benq Pvt Ltd';
        acc.Industry = 'Technology';
        acc.Rating = 'Medium';
        acc.AnnualRevenue = 180000;
        acc.Phone = '9099887667';
        acc.Fax = '899909778';

        // Insert Account Record
        Insert acc;

        // Print the confirmation
        if (acc.Id!=null) {
            System.debug('Account Record Created Successfully. Record Id is : '+acc.Id);

            // Invoke a method to create contact record
            createContactRecord(acc.Id);
        }
    }

    public static void createContactRecord(Id accId){

        if (accId!=null) {
            
            // Create object of the class
            Contact con = new Contact();

            //Assigning the values
            con.FirstName = 'David';
            con.LastName = 'Warner';
            con.Title = 'Developer';
            con.Department = 'IT';
            con.Phone = '9090909767';
            con.Fax = '8878890873';

            // Map association
            con.AccountId = accId;

            // Insert Contact Record
            Insert con;

            // Print the confirmation
            if (con.Id!=null) {
                System.debug('Contact record is created successfully. Record Id is : '+con.Id);
            }
        }
    }
}