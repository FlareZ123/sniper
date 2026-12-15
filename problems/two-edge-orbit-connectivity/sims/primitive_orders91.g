# Agent91: the only non-long-prime checks in the 475,605,775 proofs.
if LoadPackage("primgrp") <> true then Error("primgrp missing"); fi;
Print("GAP ",GAPInfo.Version," primgrp ",PackageInfo("primgrp")[1].Version,"\n");
for n in [95,121,155] do
  cnt:=NrPrimitiveGroups(n);;
  bad:=[];; big:=[];; checked:=0;;
  for i in [1..cnt] do
    g:=PrimitiveGroup(n,i);; s:=Size(g);;
    if s>=Factorial(n)/2 then
      Add(big,s);
    else
      Print(n," ",i," order=",s," v43=",Valuation(s,43),"\n");
      if s mod 43=0 then Add(bad,i); fi;
      checked:=checked+1;
    fi;
  od;
  Print("SUMMARY n=",n," representatives=",cnt," proper=",checked," alternating/symmetric=",Length(big)," bad=",bad,"\n");
  if SortedList(big)<>[Factorial(n)/2,Factorial(n)] or checked+2<>cnt or Length(bad)>0 then QUIT_GAP(1); fi;
od;
Print("PASS: proper primitive groups of degrees 95,121,155 have no factor 43.\n");
QUIT_GAP(0);
