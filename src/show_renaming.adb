with a_procedure_with_v_long_name;

procedure show_renaming is
   -- subprograms/procedures can be renamed under a new name for another
   -- procedure name. This can be useful for functions that can't be renamed/
   -- changed and improved on readability of application

   -- take note that the dtype and arg paramters have to match the
   -- incomming procedure we rename, other than that, yeah all good.
   procedure show(S : string) renames
      a_procedure_with_v_long_name;
begin
   show("rename_procedure_hi");
end show_renaming;
