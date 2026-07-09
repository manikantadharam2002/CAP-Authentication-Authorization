using { employee.security as db } from '../db/schema';

service EmployeeService {
    entity Employees as projection on db.Employee;
}

annotate EmployeeService.Employees with {

    employeeName @title : 'Employee Name';
    email        @title : 'Email Address';
    salary       @title : 'Monthly Salary';
    department   @title : 'Department';

    email @mandatory;

    createdAt  @readonly;
    createdBy  @readonly;
    modifiedAt @readonly;
    modifiedBy @readonly;

};