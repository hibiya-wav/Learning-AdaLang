-- with is used to reference external modules that are needed in the procedure
-- similar to how import and the #include is used in C/C++

-- the `use` clause below which uses the package-name is similar to the
-- `use namespace` in C++ where we can just call the function within the package
-- itself and not prefix it with the package names and order

with Ada.Text_IO; use Ada.Text_IO;
with Check_Positive;
with Check_direction;
with greet_5a;
with greet_5a_reverse;
with greet_5a_bare;
with greet_5a_while;
with prop;
with show_increment;
with param_modes;
with show_renaming;
with img_rename;
with Week;
with operations;
with Week.Child; use Week.Child;
with dates; use dates;
with greet_arr;
with month_example;

-- procedures are similar/the same as void functions in C/C++

procedure main is
   -- we can rename packages as well
   package TIO renames Ada.Text_IO;

   -- defining a record for data via positional components
   --  D : dates.Date := (1 , January, 2000);

   -- defining a record for data via names components
   D : dates.Date := (Day => 1,
                      Month => January,
                      Year => 2000);
begin
   --commment | print "hello, world" to the screen
   -- there are no multi-line comments in Ada, only single line like this.
   Ada.Text_IO.Put_Line ("Hello World!");
   Put_Line ("Hi There"); -- valid bc of `use` clause

   -- Check_Positive;
   --  Check_Direction;
   --  greet_5a;
   -- greet_5a_reverse;
   --  greet_5a_bare;
   --  greet_5a_while;
   --  prop;
   --  show_increment;
   --  param_modes;
   --  show_renaming;
   --  img_rename;

   -- accessing entities from a pacakge uses the Dot notation like below
   -- similar to when we need to access record fields as well.
   Put_Line("First Day of the week is: " & Week.Sun);

   Put_Line("Operations: " & Integer'Image(operations.Increment_By(10,20)));
   Put_Line("First Day of the week is: " & Get_First_Of_Week);
   TIO.Put_Line("renamed, ok");

   -- work with dates record ex.
   dates.Display_Month(D);

   Put_Line("Incr. Month ...");
   dates.Increase_Month(D);

   dates.Display_Month(D);

   greet_arr;

   month_example;

end main;
