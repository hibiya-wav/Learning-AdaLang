with Ada.Text_IO;

with Increment;

procedure show_increment is
   A, B, C : Integer;
begin
   C := Increment; -- paramterless call, value of I is 0 and Incr is 1.
   -- because of default args.

   Ada.Text_IO.Put_Line
     ("Using defaults for increment_By is " & Integer'Image (C));

   A := 10;
   B := 3;
   C := Increment (A, B); -- regular paramter passing;

   Ada.Text_IO.Put_Line ("increment_By is " & Integer'Image (C));

   A := 20;
   B := 5;

   -- named paramter passing, we can omit either and it'll work
   -- "as intended" bc it has default values in the args.
   C := Increment(I => A,
                  Incr => B);

   Ada.Text_IO.Put_Line ("increment_By is " & Integer'Image (C));

   -- if you want to call a function and do not need its result, you will still
   -- need to explicitly store it in a local variable. since we need/use
   -- func for their value they return.

   --  Increment(A, B) -> line like this don't work because of the above

   C := Increment(2,3); --> will work as we have seen !
end show_increment;
