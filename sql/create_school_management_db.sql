/*
  School Management System baseline schema for SQL Server Express
  Target instance: WAHEED\SQLEXPRESS
*/

IF DB_ID(N'SchoolManagementSystem') IS NULL
BEGIN
    CREATE DATABASE [SchoolManagementSystem];
END
GO

USE [SchoolManagementSystem];
GO

IF OBJECT_ID(N'dbo.Students', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Students (
        StudentId INT IDENTITY(1,1) PRIMARY KEY,
        AdmissionNo NVARCHAR(50) NOT NULL UNIQUE,
        FirstName NVARCHAR(100) NOT NULL,
        LastName NVARCHAR(100) NOT NULL,
        DateOfBirth DATE NULL,
        Gender NVARCHAR(20) NULL,
        Phone NVARCHAR(30) NULL,
        Email NVARCHAR(255) NULL,
        Address NVARCHAR(500) NULL,
        CreatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME()
    );
END
GO

IF OBJECT_ID(N'dbo.Teachers', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Teachers (
        TeacherId INT IDENTITY(1,1) PRIMARY KEY,
        EmployeeNo NVARCHAR(50) NOT NULL UNIQUE,
        FirstName NVARCHAR(100) NOT NULL,
        LastName NVARCHAR(100) NOT NULL,
        Phone NVARCHAR(30) NULL,
        Email NVARCHAR(255) NULL,
        HireDate DATE NULL,
        CreatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME()
    );
END
GO

IF OBJECT_ID(N'dbo.Classes', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Classes (
        ClassId INT IDENTITY(1,1) PRIMARY KEY,
        ClassName NVARCHAR(100) NOT NULL,
        Section NVARCHAR(20) NULL,
        ClassTeacherId INT NULL,
        CONSTRAINT FK_Classes_Teacher FOREIGN KEY (ClassTeacherId) REFERENCES dbo.Teachers(TeacherId)
    );
END
GO

IF OBJECT_ID(N'dbo.Subjects', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Subjects (
        SubjectId INT IDENTITY(1,1) PRIMARY KEY,
        SubjectCode NVARCHAR(50) NOT NULL UNIQUE,
        SubjectName NVARCHAR(100) NOT NULL
    );
END
GO

IF OBJECT_ID(N'dbo.Enrollments', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Enrollments (
        EnrollmentId INT IDENTITY(1,1) PRIMARY KEY,
        StudentId INT NOT NULL,
        ClassId INT NOT NULL,
        AcademicYear NVARCHAR(20) NOT NULL,
        RollNo NVARCHAR(20) NULL,
        EnrolledAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
        CONSTRAINT FK_Enrollments_Students FOREIGN KEY (StudentId) REFERENCES dbo.Students(StudentId),
        CONSTRAINT FK_Enrollments_Classes FOREIGN KEY (ClassId) REFERENCES dbo.Classes(ClassId),
        CONSTRAINT UQ_Enrollment_Student_Year UNIQUE (StudentId, AcademicYear)
    );
END
GO

IF OBJECT_ID(N'dbo.ClassSubjects', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.ClassSubjects (
        ClassSubjectId INT IDENTITY(1,1) PRIMARY KEY,
        ClassId INT NOT NULL,
        SubjectId INT NOT NULL,
        TeacherId INT NULL,
        CONSTRAINT FK_ClassSubjects_Classes FOREIGN KEY (ClassId) REFERENCES dbo.Classes(ClassId),
        CONSTRAINT FK_ClassSubjects_Subjects FOREIGN KEY (SubjectId) REFERENCES dbo.Subjects(SubjectId),
        CONSTRAINT FK_ClassSubjects_Teachers FOREIGN KEY (TeacherId) REFERENCES dbo.Teachers(TeacherId),
        CONSTRAINT UQ_Class_Subject UNIQUE (ClassId, SubjectId)
    );
END
GO

IF OBJECT_ID(N'dbo.Fees', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Fees (
        FeeId INT IDENTITY(1,1) PRIMARY KEY,
        StudentId INT NOT NULL,
        AcademicYear NVARCHAR(20) NOT NULL,
        FeeType NVARCHAR(50) NOT NULL,
        Amount DECIMAL(12,2) NOT NULL,
        PaidAmount DECIMAL(12,2) NOT NULL DEFAULT 0,
        DueDate DATE NULL,
        PaidDate DATE NULL,
        Status NVARCHAR(20) NOT NULL DEFAULT N'Pending',
        CONSTRAINT FK_Fees_Students FOREIGN KEY (StudentId) REFERENCES dbo.Students(StudentId)
    );
END
GO

PRINT 'Database and baseline schema are ready: SchoolManagementSystem';
GO
