package body Week.Child is
   function Get_First_Of_Week return String is
   begin
      -- bc child of Week pacakge, we can call its values easily as well.
      return Mon;
   end Get_First_Of_Week;
end Week.Child;
