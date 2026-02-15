with Ada.Text_IO;

procedure greet_5a_reverse is
begin

   Ada.Text_IO.Put_Line("Now in Reverse");

   -- reverse loops in ada
   -- this just runs the loop from val 5 to 1 (inclusive)
   -- if you change it to 5 .. 1, and in general if the lower bound (left) it
   -- greater than the upper bound (right) then it won't work and the loop is
   -- not executed at all, keep and take this in mind
   for I in reverse 1 .. 5 loop
   --  for I in reverse 5 .. 1 loop -- illegal, won't work
      Ada.Text_IO.Put_Line("Hello There | Loop " & Integer'Image(I));
   end loop;
end greet_5a_reverse;
