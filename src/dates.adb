with Ada.Text_IO; use Ada.Text_IO;

package body dates is
   procedure Increase_Month
     (Some_Day : in out Date) is
      -- renaming component from the Data Record via the name of it in arg
      -- passed into it, know you can do this
      -- and is possible
      M : Months renames Some_Day.Month;

      --renaming function (for months enum)
      function Next(M : Months) return Months renames Months'Succ;
   begin
      if M = December then
         M := January;
         Some_Day.Year := Some_Day.Year + 1;
      else
         M := Next(M);
      end if;
   end Increase_Month;

   procedure Display_Month (Some_Day: Date) is
      Y : Integer renames Some_Day.Year;
   begin
      Put_Line("Months: " & Months'Image(Some_Day.Month) & ", Year: " &
              Integer'Image(Y));

   end Display_Month;



end dates;
