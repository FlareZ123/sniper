# Exact ordinary character-table library scan for Wilde MO 479178 A.
# Reports every library table with exactly two non-real classes of order four.
# No randomized or numerical comparisons. This is evidence, not exhaustive
# over all finite groups. Run with GAP and the CTblLib package.
if LoadPackage("ctbllib") = fail then
  Error("CTblLib package unavailable");
fi;
names := AllCharacterTableNames();
Print("GAP ", GAPInfo.Version, " ordinary table names ", Length(names), "\n");
tested := 0;; skipped := 0;; candidates := 0;; bad := 0;;
for nm in names do
  tbl := CharacterTable(nm);
  if tbl = fail then
    skipped := skipped+1;
    Print("SKIP ",nm,"\n");
    continue;
  fi;
  tested := tested+1;
  inv := InverseClasses(tbl);
  nr := Filtered([1..Length(inv)], i->inv[i]<>i);
  if Length(nr)<>2 then continue; fi;
  ords := OrdersClassRepresentatives(tbl);
  if not ForAll(nr,i->ords[i]=4) then continue; fi;
  candidates := candidates+1;
  x := nr[1];
  vals := List(Filtered(Irr(tbl), chi->chi[x]<>GaloisCyc(chi[x],-1)),chi->chi[x]);
  if Length(vals)<>2 then Error("nonreal character count mismatch"); fi;
  Print("CANDIDATE ",nm," size=",Size(tbl)," classes=",nr,
        " centralizer=",SizesCentralizers(tbl)[x]," values=",vals,"\n");
  if ForAny(vals,v->v+GaloisCyc(v,-1)<>0) then
    bad := bad+1;
    Print("COUNTEREXAMPLE ",nm," value(s) ",vals,"\n");
  fi;
od;
Print("COMPLETE tested=",tested," skipped=",skipped," candidates=",candidates,
      " nonzero-real-part=",bad,"\n");
QUIT;
