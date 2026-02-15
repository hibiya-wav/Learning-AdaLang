-- we can define pacakage hierarchies as well
-- this is a child class of the week package defined both in name and here
-- in package name as well

package Week.Child is
   function Get_First_Of_Week return String;
end Week.Child;

--  you can also have child of child packages, just look up docs to see and
-- do this if needed.
-- https://learn.adacore.com/courses/intro-to-ada/chapters/modular_programming.html#child-of-a-child-package
