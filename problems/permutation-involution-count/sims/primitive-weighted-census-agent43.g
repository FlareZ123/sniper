# Finite primitive census, exact rational weighted involution sums.
# Set lo,hi before Read. GAP 4, PrimGrp library.
if LoadPackage("primgrp")=fail then Error("PrimGrp unavailable"); fi;
if not IsBound(lo) then lo:=2; fi;
if not IsBound(hi) then hi:=126; fi;
zs:=[5/12,71/100,58/100,1/2,1];
aa:=[1,2,3,9/2,1];
bb:=[0,2,3,4,1];
bad:=[];
total:=0;
cases:=0;
Print("GAP ",GAPInfo.Version," range ",lo,"..",hi,"\n");
for n in [lo..hi] do
  num:=NrPrimitiveGroups(n);
  seen:=0;
  for i in [1..num] do
    G:=PrimitiveGroup(n,i);
    gsize:=Size(G);
    # Natural S_n/A_n are covered by explicit recurrences, not this census.
    if gsize>=Factorial(n)/2 then continue; fi;
    seen:=seen+1;
    total:=total+1;
    D:=DerivedSubgroup(G);
    for g in GeneratorsOfGroup(G) do
      D:=ClosureGroup(D,g^2);
    od;
    if Size(D)<gsize then
      hom:=NaturalHomomorphismByNormalSubgroup(G,D);
      Q:=Image(hom);
      if not IsAbelian(Q) or Exponent(Q)<>2 then Error("nonbinary quotient"); fi;
      M:=MaximalSubgroupClassReps(Q);
      if Length(M)<>Size(Q)-1 then Error("incomplete index two kernels"); fi;
    else
      M:=[];
    fi;
    sums:=List([1..1+Length(M)],j->List(zs,z->0));
    for cl in ConjugacyClasses(G) do
      g:=Representative(cl);
      if Order(g)<=2 then
        s:=Length(MovedPoints(g))/2;
        if not IsInt(s) then Error("odd support"); fi;
        w:=List(zs,z->Size(cl)*z^s);
        sums[1]:=sums[1]+w;
        if Length(M)>0 then
          q:=Image(hom,g);
          for j in [1..Length(M)] do
            if not q in M[j] then sums[j+1]:=sums[j+1]+w; fi;
          od;
        fi;
      fi;
    od;
    for j in [1..Length(sums)] do
      if j=1 then hsize:=gsize; else hsize:=gsize/2; fi;
      cases:=cases+1;
      for t in [1..Length(zs)] do
        if t=1 and n>30 then continue; fi;
        if t=3 and n>72 then continue; fi;
        if t=4 and n>60 then continue; fi;
        if t=5 and n>9 then continue; fi;
        w2:=sums[j][t]^2/hsize;
        if t=1 then ok:=w2<=1;
        elif t=5 then ok:=w2^4<=(9/2)^n;
        else ok:=(w2*aa[t]^n)^4<=(9/2)^(bb[t]*n); fi;
        if not ok then
          Add(bad,[t,n,i,gsize,j,sums[j][t],hsize]);
        fi;
      od;
    od;
  od;
  Print("degree ",n," library ",num," nonnatural ",seen,"\n");
od;
Print("CENSUS total nonnatural groups ",total," cosets ",cases,"\n");
for r in bad do Print("EXCEPTION ",r,"\n"); od;
Print("CENSUS_DONE exceptions ",Length(bad),"\n");
