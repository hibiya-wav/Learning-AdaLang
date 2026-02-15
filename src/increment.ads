--  function Increment (I : Integer) return Integer;


-- function have paramters, but if a function has no paramters, then it doesn't
-- need a paramter section like above at all.
--  function incrr return Integer;

-- our function can also hold default values if no values are passed into their
-- corresponding arg. its fine.

-- as you can see above and from compilation, along funcs with no
-- package/procedure, need to be named exactly after the file-name
-- duplicates aren't accepted either in name and function args.
-- and we can't have multiiple funcs defined, just the 1.

function Increment
  (I : Integer := 0;
   Incr : Integer := 1) return Integer;
