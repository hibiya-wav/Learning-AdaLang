with Ada.Text_IO; use Ada.Text_IO;

procedure img_rename is
   -- this HAS to be renamed as a function and NOT a procedure because
   -- procedures perform actions, functions return values

   -- since the Integer'Image is an attribute that returns a string, we
   -- need to return that back since the behavior of how we define the
   -- rename is what makes this the case.
   function img(I : Integer) return String
                renames Integer'Image;
begin
   Put_Line(img(67));
   Put_Line(img(100));
end img_rename;
