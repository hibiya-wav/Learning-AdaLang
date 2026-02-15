with Ada.Text_IO;

procedure greet_5a_while is
   I : Integer := 1;
begin
   -- while loops in ada
   -- know that ada doesn't need and have a break stmt like C/C++ does.
   while I <= 7 loop
      Ada.Text_IO.Put_Line ("Hello There" & Integer'Image (I));
      I := I + 1;
   end loop;
end greet_5a_while;
