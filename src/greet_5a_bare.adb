with Ada.Text_IO;

procedure greet_5a_bare is
   -- variable declaration in procedure to be used
   I : Integer := 1; -- initial value to variables
   --  ^ type
begin
   loop
      Ada.Text_IO.Put_Line("Hi there" & Integer'Image(I));

      -- exit stmt

      -- we exit out this loop at this point when the bool condition is true
      exit when I = 9;

      -- assignment to I done here to change value
      I := I + 1;
      -- there is no I++ short form syntax in Ada. Have to do this.

   end loop;
end greet_5a_bare;
