--  function Increment (I : Integer) return Integer is
--    begin
--  return I + 1;
--  end Increment;

function Increment
  (I : Integer := 0;
   Incr : Integer := 1) return Integer is
begin
   return I + Incr;
end Increment;

--  function incrr return Integer is
--  begin
--     return 2;
--  end incrr;
