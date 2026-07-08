using { cuid, managed } from '@sap/cds/common';

namespace employee.security;

entity Employee : cuid, managed {
    employeeName : String(100);
    email        : String(100);
    salary       : Decimal(10,2);
    department   : String(50);
    
}
