# Exact tuple-generating polynomials for the binary class-two exponent-four variety.
# Input globals: CENSUS_ORDER, CENSUS_START, CENSUS_STOP, CENSUS_STRIDE,
# CENSUS_LITERAL (boolean). Output: poly.csv and completion marker.
if LoadPackage("smallgrp") = fail then Error("SmallGrp unavailable"); fi;
if CENSUS_ORDER = 256 and NrSmallGroups(256) <> 56092 then
    Error("unexpected order-256 library cardinality");
fi;
if CENSUS_ORDER = 128 and NrSmallGroups(128) <> 2328 then
    Error("unexpected order-128 library cardinality");
fi;
if CENSUS_START < 1 or CENSUS_STOP > NrSmallGroups(CENSUS_ORDER) or
   CENSUS_START > CENSUS_STOP or CENSUS_STRIDE < 1 then
    Error("invalid census interval");
fi;
SizeScreen([1000, 1000]);
Print("GAP ", GAPInfo.Version, "; SmallGrp ", PackageInfo("smallgrp")[1].Version, "\n");

GenPolynomial65 := function(n, a, r)
    local p, q, i, j;
    p := [1];
    if r > 0 then
        for i in [0..r-1] do
            q := List([1..Length(p)+1], j->0);
            for j in [1..Length(p)] do
                q[j] := q[j] - 2^i*p[j];
                q[j+1] := q[j+1] + p[j];
            od;
            p := q;
        od;
    fi;
    return Concatenation(List([1..a], j->0), p,
                         List([1..n-a-r], j->0));
end;

NormalV465 := function(H)
    local z, cent, invol, x, E, g, gens;
    cent := Centre(H);
    invol := Filtered(Elements(cent), x->Order(x)=2);
    if Length(invol) >= 2 then
        return Subgroup(H, invol{[1,2]});
    fi;
    if Length(invol) <> 1 then Error("2-group center has no involution"); fi;
    z := invol[1];
    gens := GeneratorsOfGroup(H);
    for x in Elements(H) do
        if x <> z and Order(x)=2 and
           ForAll(gens,g->x^g=x or x^g=x*z) then
            E := Subgroup(H,[x,z]);
            if Size(E)<>4 or not IsNormal(H,E) or not IsElementaryAbelian(E) then
                Error("bad normal Klein-four certificate");
            fi;
            return E;
        fi;
    od;
    return fail;
end;

Good65 := function(H)
    return Exponent(H)<=4 and NilpotencyClassOfGroup(H)<=2;
end;

Polynomial65 := function(H)
    local n, E, pi, Q, s, m, all, good, cl, U, P, a, r, coeff, mult, j, roots, expected;
    n := LogInt(Size(H),2);
    if IsAbelian(H) then
        roots := Number(Elements(H), x->Order(x)<=4);
        a := LogInt(roots,2);
        if 2^a<>roots then Error("abelian root count not a power of two"); fi;
        good := List([1..n+1], j->0);
        good[a+1] := 1;
        return good;
    fi;
    if Good65(H) then
        good := List([1..n+1], j->0);
        good[n+1] := 1;
        return good;
    fi;
    E := NormalV465(H);
    if E=fail then
        pi := fail; Q := H; s := 0;
    else
        pi := NaturalHomomorphismByNormalSubgroup(H,E);
        Q := ImagesSource(pi); s := 2;
    fi;
    m := n-s;
    if Size(Q)<>2^m then Error("bad quotient size"); fi;
    all := List([1..m+1], j->0);
    good := ShallowCopy(all);
    for cl in ConjugacyClassesSubgroups(Q) do
        U := Representative(cl);
        mult := Size(cl);
        a := LogInt(Size(FrattiniSubgroup(U)),2);
        r := LogInt(Size(U),2)-a;
        coeff := GenPolynomial65(m,a,r);
        for j in [1..m+1] do all[j]:=all[j]+mult*coeff[j]; od;
        if pi=fail then P := U; else P := PreImage(pi,U); fi;
        if Good65(P) then
            for j in [1..m+1] do good[j]:=good[j]+mult*coeff[j]; od;
        fi;
    od;
    expected := List([1..m+1],j->0); expected[m+1]:=1;
    if all<>expected then Error("subgroup partition checksum failed"); fi;
    return Concatenation(List([1..s],j->0),good);
end;

Eval65 := function(p,X)
    local v,i;
    v:=0;
    for i in Reversed([1..Length(p)]) do v:=v*X+p[i]; od;
    return v;
end;

LiteralPairs65 := function(H)
    local roots,x,y,c,total,one;
    roots:=Filtered(Elements(H),x->Order(x)<=4);
    one:=One(H); total:=0;
    for x in roots do
        for y in roots do
            c:=Comm(x,y);
            if c^2=one and Comm(c,x)=one and Comm(c,y)=one then total:=total+1; fi;
        od;
    od;
    return total;
end;

Run65 := function()
    local id,H,p,roots,count,n,elapsed,start;
    n:=LogInt(CENSUS_ORDER,2);
    PrintTo("poly.csv","");
    count:=0; start:=Runtime();
    for id in [CENSUS_START,CENSUS_START+CENSUS_STRIDE..CENSUS_STOP] do
        H:=SmallGroup(CENSUS_ORDER,id);
        p:=Polynomial65(H);
        if Length(p)<>n+1 then Error("degree length mismatch"); fi;
        roots:=Number(Elements(H),x->Order(x)<=4);
        if Eval65(p,2)<>roots then Error("literal one-generator mismatch"); fi;
        if CENSUS_LITERAL and Eval65(p,4)<>LiteralPairs65(H) then
            Error("literal two-generator mismatch");
        fi;
        AppendTo("poly.csv",id,",",JoinStringsWithSeparator(List(p,String),","),"\n");
        count:=count+1;
        if count mod 128=0 then
            Print("processed ",count," last=",id," cpu_ms=",Runtime()-start,"\n");
        fi;
    od;
    Print("CENSUS_COMPLETE count=",count," start=",CENSUS_START,
          " stop=",CENSUS_STOP," stride=",CENSUS_STRIDE,
          " cpu_ms=",Runtime()-start,"\n");
end;
Run65();
QUIT_GAP(0);
