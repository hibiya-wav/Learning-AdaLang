with Ada.Text_IO; use Ada.Text_IO;

-- ada provides the way to achieve the generality and flexibility of pointers
-- and dynamic memory management, without memory leaks and dangling references

-- in -> parameter can only be read, not written
-- out -> paramter can be written to, then read
-- in out -> paramter can be both read and written

-- the default paramter when not mentioned is `in`

--  procedure param_modes (A, B : Integer) is
--     temp : Integer;
--  begin
--
--     temp := A;
--
--     -- error, assignment to `in` mode paramter not allowed
--     A := B;
--
--     -- error, assignment to `in` mode paramter not allowed
--     B := temp;
--  end param_modes;

procedure param_modes  is
   -- `in out` parameter will allow read and write access to the object
   -- passed as a paramter
   procedure swap (A, B : in out Integer) is
      temp : integer;
   begin
      temp := A;
      A := B;
      B := temp;
   end swap;
   A : Integer := 22;
   B : Integer := 1;
begin

   swap(A, B);

   Put_Line("A Val: " & Integer'Image(A));
end param_modes;

--  procedure param_modes is
--     -- `out` mode applies when the subprogram needs to write to a parameter that
--     -- might be uninitialized at the point of call.
--     -- reading the value of an `out` paramter is permitted, but it should be done
--     -- after the subprogram has assigned a value to the paramters.
--
--     -- we want to essentially change the value of the out parameter and have that
--     -- change in its value and behavior outside.
--     procedure Foo (A : out Integer) is
--        -- warning here, reference to uninitialized A will break and not compile.
--        B : Integer := A;
--     begin
--        A := B;
--     end Foo;
--  begin
--     null;
--  end param_modes;

-- know that forward declaration of subprograms/procedures in ada exists.
-- meaning we can define the procedure/func and then define it later similar to
-- C++, only they are located inside packages/procedures and work similar to how
-- they work in C++ as well. Ex. link below.
-- https://learn.adacore.com/courses/intro-to-ada/chapters/subprograms.html#forward-declaration-of-subprograms
