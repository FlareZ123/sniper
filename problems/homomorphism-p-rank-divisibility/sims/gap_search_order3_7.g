LoadPackage("smallgrp");
if LoadPackage("smallgrp") = fail then
  Error("SmallGroups package unavailable");
fi;

Print("Scanning groups of order 729 for odd automorphism groups...\n");
badIds := [];
for i in [1..NrSmallGroups(729)] do
  Q := SmallGroup(729, i);
  autSize := Size(AutomorphismGroup(Q));
  if autSize mod 2 = 1 then
    id := IdGroup(Q);
    Add(badIds, id);
    Print("NI729 ", id, " aut=", autSize, "\n");
  fi;
od;
Print("N.I. candidates: ", badIds, "\n");
if Length(badIds) = 0 then
  Print("No order-729 N.I. groups found; stopping.\n");
  QUIT;
fi;

Print("Scanning groups of order 2187 for an even positive number of maximal subgroups isomorphic to an N.I. candidate...\n");
found := [];
for j in [1..NrSmallGroups(2187)] do
  H := SmallGroup(2187, j);
  maxs := MaximalSubgroups(H);
  counts := List(badIds, id -> 0);
  for M in maxs do
    mid := IdGroup(M);
    pos := Position(badIds, mid);
    if pos <> fail then
      counts[pos] := counts[pos] + 1;
    fi;
  od;
  for t in [1..Length(badIds)] do
    if counts[t] > 0 and counts[t] mod 2 = 0 then
      item := rec(Hid := IdGroup(H), Qid := badIds[t], count := counts[t],
                  maximalCount := Length(maxs), generators := Length(MinimalGeneratingSet(H)));
      Add(found, item);
      Print("FOUND ", item, "\n");
    fi;
  od;
od;
Print("TOTAL FOUND: ", Length(found), "\n");
