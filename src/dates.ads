package dates is

   -- how we define enums in ada lang.
   type Months is
     (January, Feburary, March, April,
      May, June, July, August, September,
      October, November, December);

   -- how we define record in Ada
   -- A record allows us to compose a value out of instances of other types
   -- each of thsoe instances will be given a name and a dtype.
   type Date is record
      -- Day field is Integer dtype and constricted to only be of values ranging
      -- from 1 to 31 (inclusive)
      Day : Integer range 1 .. 31;
      -- the dtype is the type defined above which is an enum
      Month : Months;
      -- the default value for this field if non is given is 2026.
      Year : Integer range 1 .. 3000 := 2026;
   end record;

   procedure Increase_Month
     (Some_Day : in out Date);

   procedure Display_Month
     (Some_Day : Date);
end dates;
