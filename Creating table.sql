*Table Creation:*

```
CREATE TABLE employees (
    emp_id NUMBER PRIMARY KEY,
    emp_name VARCHAR2(100),
    email VARCHAR2(100)
);

CREATE TABLE employee_timesheet (
    timesheet_id NUMBER PRIMARY KEY,
    emp_id NUMBER,
    date_worked DATE,
    hours_worked NUMBER,
    attendance_status VARCHAR2(20),
    CONSTRAINT fk_emp_id FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

CREATE SEQUENCE employee_timesheet_seq START WITH 1 INCREMENT BY 1;
```

*Inserting Data:*

```
INSERT INTO employees (emp_id, emp_name, email) VALUES (1, 'John Doe', 'john.doe@example.com');
INSERT INTO employees (emp_id, emp_name, email) VALUES (2, 'Jane Smith', 'jane.smith@example.com');

INSERT INTO employee_timesheet (timesheet_id, emp_id, date_worked, hours_worked, attendance_status) 
VALUES (employee_timesheet_seq.NEXTVAL, 1, TO_DATE('2022-01-01', 'YYYY-MM-DD'), 8, 'Present');
INSERT INTO employee_timesheet (timesheet_id, emp_id, date_worked, hours_worked, attendance_status) 
VALUES (employee_timesheet_seq.NEXTVAL, 1, TO_DATE('2022-01-02', 'YYYY-MM-DD'), 7, 'Present');
INSERT INTO employee_timesheet (timesheet_id, emp_id, date_worked, hours_worked, attendance_status) 
VALUES (employee_timesheet_seq.NEXTVAL, 2, TO_DATE('2022-01-01', 'YYYY-MM-DD'), 8, 'Present');
INSERT INTO employee_timesheet (timesheet_id, emp_id, date_worked, hours_worked, attendance_status) 
VALUES (employee_timesheet_seq.NEXTVAL, 2, TO_DATE('2022-01-02', 'YYYY-MM-DD'), 6, 'Absent');
