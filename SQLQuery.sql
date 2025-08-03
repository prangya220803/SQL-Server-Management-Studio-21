-- creating table valued functions

select * from emptable
create function dbo.empcheck()
RETURNS table
as
RETURN
    select * from emptable where employeeid =100

    --displaying function result
    select * from dbo.empcheck()
    

    -- scalar valued functions

    CREATE FUNCTION dbo.CalculateTotal
    (
        @Price DECIMAL(10,2),
        @Quantity INT
    )
    RETURNS DECIMAL(10,2)
    AS
    BEGIN
       RETURN @Price * @Quantity;
    END
    SELECT dbo.CalculateTotal(100.50, 3) as TotalAmount;

    --another example on scalar valued functions
    CREATE FUNCTION dbo.GetDiscountedPrice
    (
       @Price DECIMAL(10,2),
       @DiscountRate DECIMAL(5,2)
    )
    RETURNS DECIMAL(10,2)
    AS
    BEGIN
       RETURN @Price - (@Price * @DiscountRate / 100);
    END

    --SCALAR VALUED FUNCTION
    CREATE FUNCTION dbo.GetDiscountedPrice
(
    @Price DECIMAL(10,2),
    @DiscountRate DECIMAL(5,2)
)
RETURNS DECIMAL(10,2)
AS
BEGIN
    RETURN @Price - (@Price * @DiscountRate / 100);
END

SELECT dbo.GetDiscountedPrice(1000.00, 10.00)
AS DiscountedAmount;


--ANOTHER EXAMPLE OF SCALAR FUNCTION
create function dbo.area(
	@Radius Decimal(5,2)
)
returns decimal(5,2)
as 
begin

return (PI() * @Radius*@Radius);
End

select dbo.area(2.4) as Area_of_Circle;

--JOINS
select * from person p join orders o on p.id>=o.orderid
select * from employee
--INNER JOIN / JOIN
select * from employee e join company c on e.empid=c.empid

--OUTER JOINS-- LEFT, RIGHT, FULL
select * from employee e left outer join company c on e.empid=c.empid
select * from employee e left join company c on e.empid=c.empid

select * from employee e right outer join company c on e.empid=c.empid
select * from employee e right join company c on e.empid=c.empid

select * from employee e full outer join company c on e.empid=c.empid
select * from employee e full join company c on e.empid=c.empid

--cross join --cartesian product
select * from employee cross join company

--SELF JOIN
select * from employee
select * from employee e1, employee e2
where e1.empid > e2.empid

select * from employee e1, employee e2
where e1.empid < e2.empid

--SET OPERATORS
select * from employee
union
select * from company

select * from employee
union
select * from orders

--INTERSECT
select empid from employee where city='Pune'
intersect
select empid from company where city='Pune'

select empid from employee where city='Pune'
except
select empid from company where city='Pune'

select * from employee
select * from company

--CARTESIAN PRODUCT
select * from employee cross join company

--STORED PROCEDURE
create proc displayallempdetails
as
  begin
     select * from employee
  end

  exec displayallempdetails



  create proc greaterempids
as
  begin
     select * from employee where empid > 1001 
  end

  exec greaterempids



  create proc lesserempids
as
  begin
     select * from employee where empid < 1005
  end

  exec lesserempids

  --WITH PARAMETERS
  create proc delemp
  (@eid int)
  as
  begin
      delete from employee where empid=@eid
  end

  exec delemp 1006

  --insertion for employee table--sp
  create proc insertemp
  (@eid int, @ename varchar(50), @city varchar(50), @salary int)
  as
  begin
      insert into employee(empid, empname, city, salary)
      values(@eid, @ename, @city, @salary)
  end

  exec insertemp 1006, 'Pratyush', 'Mumbai', 5000;

  --UPDATION FOR EMPLOYEE TABLE--SP
  create proc updateemp
(@eid int, @new_salary int)
as
begin
    update employee
    set salary = @new_salary
    where empid = @eid
end

-- To execute the procedure and update an employee's salary
exec updateemp 1006, 55000;


--INPUT AND OUTPUT PARAMETERS
CREATE PROCEDURE SimpleInOutProcedure
      @input INT,
      @inOutParam INT OUTPUT
AS
BEGIN
     SET @inOutParam = @inOutParam + @input
END

DECLARE @val INT = 5
EXEC SimpleInOutProcedure @input = 3, @inOutParam = @val OUTPUT
PRINT @val

--Another program
create proc SimpleIOProc
	@input int output,
	@inout int 
as begin
	set @inout= @inout + @input 
End

declare @val int =5
exec SimpleIOProc @input=@val output, @inout=3 
print @val;

--create a stored procedure to display empid in employee table--in ascending order
CREATE PROCEDURE GetEmpIdAscending
AS
BEGIN
    SELECT empid
    FROM employee
    ORDER BY empid ASC;
END;
EXEC GetEmpIdAscending;


--create a stored procedure to display empid in employee table in descending order
CREATE PROCEDURE GetEmpIdDescending
AS
BEGIN
    SELECT empid
    FROM employee
    ORDER BY empid DESC;
END;
EXEC GetEmpIdDescending;


--IF, IF...ELSE, IF...ELSE IF

DECLARE @SalesAmount INT = 6000;
IF @SalesAmount > 5000
BEGIN
   PRINT 'Sales target achieved!';
END

ELSE

BEGIN
   PRINT 'Sales target not yet achieved.';
END;


--EXCEPTION HANDLING

Declare @val4 int;
Declare @val5 int;

BEGIN TRY
   Set @val4=8;

BEGIN TRY
    Set @val4=8;
    Set @val5=@val4/0; /* Error Occur Here */
END TRY

BEGIN CATCH
    Print 'Error Occur that is:'
    Print Error_Message()
END CATCH

Set @val5=@val4/0; /* Error Occur Here */
END TRY

BEGIN CATCH
    Print 'Error Occur that is:'
    Print Error_Message()
END CATCH

--ANOTHER PROGRAM

Declare @val1 int;
Declare @val2 int;

BEGIN TRY
Set @val1=8;
Set @val2=@val1%2;

if @val1=1
    Print ' Error Not Occur'
else
Begin
    Print 'Error Occur';
    Throw 60000,'Number Is Even',5
End

END TRY
BEGIN CATCH
Print 'Error Occur that is:'
Print Error_Message()
END CATCH




