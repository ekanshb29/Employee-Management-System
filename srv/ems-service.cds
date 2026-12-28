using ems from '../db/schema';

service EmployeeService {
    entity Employees as projection on ems.Employees {
        *,
        FNAME || ' ' || LNAME as FULLNAME : String, // Concat Employee Full name
        MANAGER.FNAME || ' ' || MANAGER.LNAME as MANAGERNAME : String // Concat Manager Full name
    }
}


annotate EmployeeService.Employees with @odata.draft.enabled; // For the Employee Management Fiori Elements UI Application