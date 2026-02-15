with Ada.Text_IO; use Ada.Text_IO;

procedure greet_arr is
   -- stronly defined/types defined in ada where we can also define
   -- value constrains they are allowed to use in ada. Can also be done
   -- with enums
   type My_Int is range 0 .. 1000;
   type index is range 1 .. 5;

   -- defining the array and its dtype that it takes in for
   -- dtype in index and dtype in the values it stores
   type My_Int_Array is array (Index) of My_Int;
   -- the array type defined above has it's index of dtype index we defined
   -- above and of value dtype of My_Int we defined above as well

   -- this means that the index is of the SIZE of how many values the
   -- defined dtype can store, and of range of what the dtype is from min to max.

   -- the values each item in the array can store is of the range of values
   -- of the dtype for that is defined to be.

   Arr : My_Int_Array := (2, 3, 5, 7, 11);
   -- access idx values:  1  2  3  4  5
   -- all items of My_Int dtype

begin
   -- because of how strong types Ada is, we cannot use a value not defined
   -- within the index of array to iterate and access values within the array.
   -- if you do, compile error.
   for I in index range 1 .. 5 loop
      -- Arr(i) == Arr[i] | array index in Ada vs. C++
      Put(My_Int'Image(Arr(I)));
   end loop;
   Put_Line("");

   -- another way we can iterate safely over the array
   for idx in Arr'Range loop
      Put(My_Int'Image(Arr(idx)));
   end loop;
   Put_Line("");

end greet_arr;
