with Ada.Text_IO;         use Ada.Text_IO;
with Ada.Integer_Text_IO; use Ada.Integer_Text_IO;

procedure Check_Positive is
   N : Integer;
begin
   --  Put a String
   Put ("Enter an integer value: ");

   --  Read in an integer value
   -- both func. below from Ada.Integer_Text_IO
   Get(N); -- Get procedure reads in an input (number) via keyboard
   Put(N); -- Put procedure displays an integer value

  -- If stmt in use in Ada.
   if N > 0 then
      Put_Line(" is a positive number.");
   else
      Put_Line(" is not a positive number.");
   end if;
end Check_Positive;
