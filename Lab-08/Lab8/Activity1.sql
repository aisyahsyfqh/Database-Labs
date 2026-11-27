create table project (
ProjectNo INT PRIMARY KEY,
ProjectName VARCHAR(100) NOT NULL
);

CREATE TABLE Job (
JobID VARCHAR(5) PRIMARY KEY,
JobDescribtion VARCHAR(50) NOT NULL,
RateHour DECIMAL(8,2) NOT NULL CHECK (RateHour>0)
);

CREATE TABLE Employee (
EmpNo INT PRIMARY KEY,
EmpName Varchar(100) NOT NULL,
JoinDate DATE NOT NULL,
JobID VARCHAR(5) NOT NULL,
CONSTRAINT fk_employee_job
foreign key (JobID)
references Job(Jobid)
);

CREATE TABLE WorkOrder (
  WorkNo VARCHAR(10) PRIMARY KEY,
  AssignDate DATE NOT NULL,
  ProjectNo INT NOT NULL,
  CONSTRAINT fk_workorder_project
    FOREIGN KEY (ProjectNo)
    REFERENCES Project(ProjectNo)
);

CREATE TABLE WorkAssignment (
  WorkNo VARCHAR(10) NOT NULL,
  EmpNo INT NOT NULL,
  WorkHour INT NOT NULL CHECK (WorkHour > 0),
  PRIMARY KEY (WorkNo, EmpNo),
  CONSTRAINT fk_wa_workorder
    FOREIGN KEY (WorkNo)
    REFERENCES WorkOrder(WorkNo),
  CONSTRAINT fk_wa_employee
    FOREIGN KEY (EmpNo)
    REFERENCES Employee(EmpNo)
);

