public with sharing class BasicProgramHelper {
    
    public static void calculateBillAmount(){

        Integer quantity, unitPrice, billAmount, discount, netBilAmount;

            quantity = 50;
            unitPrice = 250;

            billAmount = quantity*unitPrice;
            System.debug('Bill Amount is : '+billAmount);

            discount = (billAmount*20)/100;
            System.debug('Discount Amount is : '+discount);

            netBilAmount = billAmount - discount;
            System.debug('Net Bill Amount is : '+netBilAmount);
    }

    public static void calculateSimpleInterest(Integer principleAmount, Decimal rateOfInterest, Integer tenureYears){

        Decimal interestAmount = (principleAmount * rateOfInterest * tenureYears)/100;

        System.debug('Interest Amount is : '+interestAmount);

        System.debug('Total Amount is : '+(principleAmount+interestAmount));
    }

    public static void getStudentResult(Integer english, Integer hindi, Integer maths, Integer science, Integer social){

        if (english >=40 && hindi >=40 && maths>=40 && science>=40 && social>=40) {
            System.debug('Result is : PASS');
        }
        else {
            System.debug('Result is :  FAIL');
        }
    }

    public static void getSeasonName(Integer monthNumber){

        if (monthNumber >=1 && monthNumber <=4) {
            System.debug('This is Winter');
        }

        else if (monthNumber >=5 && monthNumber <=8) {
            System.debug('This is Summer');
        }

        else if (monthNumber >=9 && monthNumber <=12) {
            System.debug('This is Spring');
        }
        
        else {
            System.debug('Invalid Entry');
        }
    }

    public static void calculateNetBillAmount(Integer quantity, Decimal unitPrice){

        Decimal billAmount = quantity*unitPrice;
        Decimal discount;

        if (billAmount < 5000) {
            discount = (billAmount*5)/100;
        }

        else if (billAmount >= 5000 && billAmount < 10000){
            discount = (billAmount*10)/100;
        }

        else if (billAmount >= 10000 && billAmount < 20000){
            discount = (billAmount*15)/100;
        }

        else if (billAmount >= 20000 && billAmount < 25000){
            discount = (billAmount*20)/100;
        }

        else if (billAmount >=25000){
            discount = (billAmount*30)/100;
        }

        Decimal netBillAmount = billAmount - discount;

        System.debug('Bill Amount is : '+billAmount);
        System.debug('Discount Amount is : '+discount);
        System.debug('Net Bill Amount is : '+netBillAmount);
    }

    public static void getStudentResultWithGrade(Integer english, Integer hindi, Integer maths, Integer science, Integer social){

        Integer totalMarks = english+hindi+maths+science+social;

        if (english>=40 && hindi>=40 && maths>=40 && science>=40 && social>=40) {
            
            System.debug('Result: PASS');
            System.debug('Total Marks: '+totalMarks);

            Integer avgMarks = totalMarks/5;

            if (avgMarks>=60) {
                System.debug('GRADE-A');
            }
            else if (avgMarks>=50 && avgMarks <60) {
                System.debug('GRADE-B');
            }
            else if (avgMarks>=40 && avgMarks<50) {
                System.debug('GRADE-C');
            }
        }
        else {
            System.debug('Result: FAIL');
            System.debug('Total Marks: '+totalMarks);
        }
    }

}