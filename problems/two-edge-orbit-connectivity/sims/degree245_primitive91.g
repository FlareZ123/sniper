# Agent91: finite primitive-group obstruction for degree-245 shape-(L) atoms.
# A subgroup orbit of length 27 forces a Sylow 3 subgroup orbit of >=27.
# The large alternating/symmetric cases are handled analytically.
LoadPackage("primgrp");;
Print("GAP ", GAPInfo.Version, "; primgrp ", PackageInfo("primgrp")[1].Version, "\n");
for n in [35,49] do
  cnt := NrPrimitiveGroups(n);;
  checked := 0;; big := 0;; bad := [];; maxorb := 0;;
  Print("degree ", n, " primitive representatives ", cnt, "\n");
  for i in [1..cnt] do
    g := PrimitiveGroup(n,i);;
    s := Size(g);;
    if s >= Factorial(n)/2 then
      if not (s = Factorial(n)/2 or s = Factorial(n)) then
        Print("unexpected index<=2 order ", n, " ", i, "\n"); QUIT_GAP(1);
      fi;
      big := big+1;;
    else
      p := SylowSubgroup(g,3);;
      lens := SortedList(List(Orbits(p,[1..n]),Length));;
      if Sum(lens) <> n then QUIT_GAP(1); fi;
      Print(n," ",i," order=",s," sylow3=",Size(p)," orbit_lengths=",lens,"\n");
      checked := checked+1;; maxorb := Maximum(maxorb,Maximum(lens));;
      if Maximum(lens) >= 27 then Add(bad,i); fi;
    fi;
  od;
  Print("SUMMARY n=",n," checked=",checked," alt_sym=",big," maxorbit=",maxorb," bad=",bad,"\n");
  if big <> 2 or checked+big <> cnt or Length(bad) <> 0 then QUIT_GAP(1); fi;
od;
Print("PASS: proper primitive groups of degrees 35,49 have no subgroup orbit of size 27.\n");
QUIT_GAP(0);
