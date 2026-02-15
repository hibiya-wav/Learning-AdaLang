with Ada.Text_IO; use Ada.Text_IO;

procedure month_example is
   type Month_Duration is range 1 .. 31;
   type Month is (Jan, Feb, Mar, Apr,
                  May, Jun, Jul, Aug,
                  Sep, Oct, Nov, Dec);

   -- this array dtype is defined to have
   -- index of dtype Month (enum) and of size of value range of dtype Month (enum)
   -- values of dtype Month_Duration where all values are of this range
   type My_Int_Array is array(Month) of Month_Duration;

   -- constant array cannot be modified once defined
   mths : constant My_Int_Array :=
     (31, 28, 31, 30, 31, 30,
      31, 31, 30, 31, 30, 31);

   Feb_Days : Month_Duration := mths(Feb);
begin
   for I in Month range Jan .. Dec loop
      Put(Month_Duration'Image(mths(I)));
   end loop;
   Put_Line("");

   for I in Month'Range loop
      Put(Month_Duration'Image(mths(I)));
   end loop;
   Put_Line("");

end month_example;
