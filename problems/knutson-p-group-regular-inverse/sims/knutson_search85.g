# Exact virtual regular-inverse search. Agent85, 2026-12-07.
# GAP 4, SmallGrp. No floating point. Row x solves x*A=(|G|/d,0,...,0).
KnutsonMatrix85 := function(rows, supp)
  local cols, j, vals, n, cs, col, den, k, rhs;
  cols := [List(rows, r -> r[1])];
  for j in supp do
    if j <> 1 then
      vals := List(rows, r -> r[j]);
      n := Lcm(List(vals, Conductor));
      cs := List(vals, v -> CoeffsCyc(v,n));
      for k in [1..n] do
        col := List(cs, c -> c[k]);
        if not ForAll(col, x -> x=0) then
          den := Lcm(List(col, DenominatorRat));
          col := den*col;
          if not ForAll(col, IsInt) then Error("nonintegral column"); fi;
          if not col in cols and not (-col) in cols then Add(cols,col); fi;
        fi;
      od;
    fi;
  od;
  return TransposedMat(cols);
end;

KnutsonCheck85 := function(rows, n, idx, certificate)
  local chi, supp, mat, rhs, x, beta, sn, b, j, divisor, witness, col, found;
  chi := rows[idx];
  supp := Filtered([1..Length(chi)], j -> chi[j] <> 0);
  mat := KnutsonMatrix85(rows,supp);
  rhs := Concatenation([n/chi[1]],List([2..Length(mat[1])],i->0));
  if not ForAll(rhs,IsInt) then Error("nonintegral target"); fi;
  x := SolutionIntMat(mat,rhs);
  if x <> fail then
    if x*mat <> rhs then Error("integer solution check"); fi;
    beta := x*rows;
    if List([1..Length(chi)],j->chi[j]*beta[j]) <>
       Concatenation([n],List([2..Length(chi)],i->0)) then
      Error("direct cyclotomic product check");
    fi;
    return true;
  fi;
  if certificate then
    sn := SmithNormalFormIntegerMatTransforms(mat);
    if sn.rowtrans*mat*sn.coltrans<>sn.normal then Error("SNF identity"); fi;
    b := rhs*sn.coltrans; found:=false;
    for j in [1..Length(b)] do
      if j<=Length(sn.normal) then divisor:=AbsInt(sn.normal[j][j]);
      else divisor:=0; fi;
      if (divisor=0 and b[j]<>0) or (divisor<>0 and b[j] mod divisor<>0) then
        witness:=List(sn.coltrans,r->r[j]);
        col:=mat*witness;
        if divisor=0 then
          if not ForAll(col,t->t=0) or rhs*witness=0 then Error("bad zero witness");fi;
        else
          if not ForAll(col,t->t mod divisor=0) or rhs*witness mod divisor=0 then
            Error("bad modular witness");
          fi;
        fi;
        Print("NONINVERSE_CERT divisor=",divisor," target=",rhs*witness,
              " witness=",witness,"\n");
        Print("CONSTRAINT_MATRIX ",mat,"\nTARGET ",rhs,"\n");
        found:=true;break;
      fi;
    od;
    if not found then Error("no SNF obstruction");fi;
  fi;
  return false;
end;

KnutsonControls85 := function()
  local G, rows, idx, bad;
  G := QuaternionGroup(8);
  rows:=List(Irr(CharacterTable(G)),ValuesOfClassFunction);
  if not ForAll([1..Length(rows)],i->KnutsonCheck85(rows,8,i,false)) then
    Error("Q8 positive control failed");
  fi;
  G:=SL(2,5); rows:=List(Irr(CharacterTable(G)),ValuesOfClassFunction);
  bad:=Filtered([1..Length(rows)],i->rows[i][1]=4 and not KnutsonCheck85(rows,120,i,false));
  if Length(bad)<>2 then Error("SL(2,5) negative control failed: ",bad);fi;
  Print("CONTROLS PASS Q8 and SL(2,5)\n");
end;

ScanKnutson85 := function(n, lo, hi, shard, shards)
  local i,G,N,tbl,rows,supp,idx,phi,seen,key,pos,good,candidates,patterns,groups,bad,degree;
  if LoadPackage("smallgrp")=fail then Error("SmallGrp unavailable");fi;
  if hi=0 then hi:=NrSmallGroups(n);fi;
  if lo<1 or hi>NrSmallGroups(n) or lo>hi or shard<0 or shard>=shards then
    Error("invalid census interval");
  fi;
  KnutsonControls85();
  Print("START order=",n," range=",lo,"..",hi," shard=",shard,"/",shards,
        " GAP=",GAPInfo.Version," SmallGrp=",PackageInfo("smallgrp")[1].Version,"\n");
  groups:=0;candidates:=0;patterns:=0;bad:=0;
  for i in [lo..hi] do
    if (i-lo) mod shards=shard then
      G:=SmallGroup(n,i);groups:=groups+1;
      N:=FrattiniSubgroup(G);
      # The support index >=2a-1 theorem handles large generator rank.
      # We deliberately test all degree >=8 Frattini-supported characters
      # at these new orders, regardless of the rank or other prior positive lemmas.
      tbl:=CharacterTable(G);
      rows:=List(Irr(tbl),ValuesOfClassFunction);
      if not ForAll(rows,r->IsInt(r[1])) or Sum(List(rows,r->r[1]^2))<>n then
        Error("incomplete ordinary character table");
      fi;
      phi:=ClassPositionsOfNormalSubgroup(tbl,N);
      seen:=[];
      for idx in [1..Length(rows)] do
        degree:=rows[idx][1];
        if degree>=8 then
          supp:=Filtered([1..Length(rows[idx])],j->rows[idx][j]<>0);
          if IsSubset(phi,supp) then
            candidates:=candidates+1;
            key:=[degree,supp];
            pos:=Position(seen,key);
            if pos=fail then
              Add(seen,key);patterns:=patterns+1;
              Print("CASE ",n," ",i," row=",idx," degree=",degree,
                    " support=",Length(supp)," classes=",Length(rows),"\n");
              good:=KnutsonCheck85(rows,n,idx,true);
              if not good then
                bad:=bad+1;
                Print("COUNTEREXAMPLE SmallGroup(",n,",",i,") row ",idx,"\n");
              fi;
            fi;
          fi;
        fi;
      od;
      if groups mod 100=0 then Print("PROGRESS groups=",groups," last=",i,
        " candidates=",candidates," patterns=",patterns," bad=",bad,"\n");fi;
    fi;
  od;
  Print("COMPLETE order=",n," lo=",lo," hi=",hi," shard=",shard," groups=",groups,
        " candidates=",candidates," patterns=",patterns," bad=",bad,"\n");
  if bad>0 then QUIT_GAP(2);fi;
end;
