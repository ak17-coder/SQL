CREATE FUNCTION dbo.fn_getSalaryAfterTax0 (
    @TeacherId INT
)
RETURNS int
AS
BEGIN
    DECLARE @output int;

    SELECT @output = salary * 0.70 -- Deducts 30% tax
    FROM Teachers
    WHERE TeacherId = @TeacherId;

    RETURN @output;
END;

select dbo.fn_getSalaryAfterTax0(101) as salaryaftertax
