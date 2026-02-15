with Ada.Text_IO;

procedure prop is
   -- this section in the procedure is known as the declarative region
   -- you can have var, consts, inner subprograms/procedures here

   -- we define X to be an integer in use in the scope of this procedure here
   -- and can initialize it here or below, (preferrably here tho)
   X : Integer;

   -- inner procedures like this are like private void functions work in C++
   -- they can only be used within here and cannot be called in any other place
   -- in the project either other file or other procedure
   -- we can use any variabled defined/declared in the upper parent procedures
   -- and use them how we want. parent can't use what we define inside
   -- inner procedures. works similar to inheritance
   procedure inner is
   begin
      Ada.Text_IO.Put_Line ("Hi there | inner");
      X := X + 1;
   end inner;
begin
   X := 0;
   Ada.Text_IO.Put_Line ("The initial value of X is: " & Integer'Image (X));
   inner;

   Ada.Text_IO.Put_Line ("Value of X: " & Integer'Image (X));
   X := X + 1;
   Ada.Text_IO.Put_Line ("Value of X: " & Integer'Image (X));

   loop
      Ada.Text_IO.Put_Line ("Please enter your name: ");

      -- declaration
      -- a declaration cannot appear as a stmt. If you need to declare a local
      -- variable amidst the stmts, you can introduce a new declarative region
      -- with a block stmt like below
      declare
         -- if we want our declaration to be defined by what a FUNCTION returns
         -- we call and perform the declaration like so.
         Name : String := Ada.Text_IO.Get_Line;
      begin
         exit when Name = ""; -- exit if input is empty
         Ada.Text_IO.Put_Line ("Hi " & Name & " !");
      end;
   end loop;
end prop;
