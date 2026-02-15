package operations is
   function Increment_By
     (I : Integer;
      Incr : Integer := 0) return Integer;

   function Get_Increment_Value return Integer;
end operations;
