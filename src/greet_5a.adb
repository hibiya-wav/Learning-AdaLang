with Ada.Text_IO; use Ada.Text_IO;

procedure greet_5a is
begin

   -- for loops in ada

   -- I is the loop parameter (name is arbitrary, can be named anything) and it
   -- holds the value within the range defined

   -- 1 .. 5 is a discrete range, meaning from 1 to 5 inclusive, our I holds
   -- these values and when used witin that # of loop iteration, uses said value
   -- it is at inside the range.

   -- any attempt to modify the value of I inside the loop is illegal and the
   -- compiler will crash.
   for I in 1 .. 5 loop

      -- more on the image later.. we know for logging purposes, impt.
      -- `&` symbol is the concatenation operator for string values in ada
      Put_Line("Hello There | Loop" & Integer'Image(I));
      --  I := 100; -- illegal, will crash/not compile
   end loop;
end greet_5a;
