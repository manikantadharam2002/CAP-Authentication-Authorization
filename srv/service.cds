using { employee.security as db } from '../db/schema';


service EmployeeService {

     @restrict: [
        { grant: '*', to: 'Admin' }
    ]

   /*   @restrict: [
        { grant: 'READ', to: 'Employee' },
        { grant: ['READ', 'CREATE', 'UPDATE'], to: 'Manager' },
        { grant: '*', to: 'Admin' }
    ] */

    


    entity Employees as projection on db.Employee;

     annotate Employees with {

        employeeName @title       : 'Employee Name';
        email        @title       : 'Email Address';
        salary       @title       : 'Monthly Salary';
        department   @title       : 'Department';

        email        @mandatory;
        createdAt    @readonly;
        createdBy    @readonly;
        modifiedAt   @readonly;
        modifiedBy   @readonly;

    };

      
    action approveEmployee(ID : UUID) returns String;

    function calculateBonus(salary : Decimal(10,2))
        returns Decimal(10,2);

    

}

