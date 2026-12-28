namespace ems;
using { cuid } from '@sap/cds/common';

// cuid : generates UUID on its own for the table making it the primary key

@assert.unique: { EMPID: [EMPID] } // no two employees should get same EMP-XXXXXX (e.g. EMP-100001)
entity Employees: cuid {
  @readonly EMPID : String(10);   // filled by the server
  FNAME     : String(50);
  LNAME      : String(50);
  EMAIL         : String(100);
  PHONE         : String(20);
  DEPT    : String(50);
  DIVSN      : String(50);
  POSTN      : String(50);
  MANAGER       : Association to Employees;  // Self-referencing: Reporting Manager manager_ID
}