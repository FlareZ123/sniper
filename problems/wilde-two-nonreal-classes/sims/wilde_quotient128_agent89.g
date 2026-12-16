# Exact necessary-condition screen for the 2328 GAP groups of order 128.
# Agent 89, 2026-12-12. Does not enumerate central extensions.
if LoadPackage("smallgrp") = fail then Error("SmallGroups unavailable"); fi;
if LoadPackage("autpgrp") = fail then Error("AutPGrp unavailable"); fi;
if NumberSmallGroups(128) <> 2328 then Error("unexpected catalogue size"); fi;
types := [[4,4],[4,16],[8,8]];;
stats := [0,0,0,0,0,0,0];;
survivors := [];;
Print("GAP ",GAPInfo.Version,"; catalogue ",NumberSmallGroups(128),"\n");

# Return exact data for each class. The central commutator image of q
# factors through C_Q(q)/(<q> C_Q(q)').  For an involution it must
# surject onto C2^2, so the mod-Frattini quotient after killing q
# must have order at least 4.  Index 1 is impossible for every q!=1;
# index 2 forces a nonidentity regular class in exactly one sector.
Screen := function(Q)
 local cl, forced, possible, c, q, C, L, k, A, p, T, Cp,
       typ, cs, cand, triples, tri, i, j, l, P, aut, act, hom,
       tr, stab, image, records, pow, expA, S, f, eligible,
       witnesses, fs, nontriv, ca, h, pi, Ti, z, zpos, pp;
 cl := Filtered(ConjugacyClasses(Q), c->Order(Representative(c))>1);
 forced := []; possible := [];
 for c in cl do
   q:=Representative(c); L:=Order(q); k:=Size(c);
   C:=Centralizer(Q,q);
   A:=ClosureGroup(DerivedSubgroup(C),q);
   if Index(C,A)=1 then return [1,[]]; fi;
   if L=2 then
     if Index(C,ClosureGroup(FrattiniSubgroup(C),q))<4 then
       return [2,[]];
     fi;
   elif Index(C,A)=2 then
     Add(forced,c);
   fi;
   typ:=[L,k];
   if typ in types then
     T:=Normalizer(Q,Group(q)); p:=q^(L/2); Cp:=Centralizer(Q,p);
     # All odd powers of q must be conjugate to q.
     if Index(T,C)<>L/2 or Index(Cp,T)<2 then continue; fi;
     if IsSubgroup(T,Centralizer(Q,q^2)) then continue; fi;
     # For L=8,k=8, the exact normalizer/centralizer result:
     if L=8 then
       if Size(Cp)<>128 or not IsAbelian(C)
          or not IsNormal(Q,Group(q^2)) then continue; fi;
     fi;
     # If p is central and the abelian quotient of C killing q
     # has exponent <=2, f_p vanishes on C. At k=L=4, C must
     # equal the order-32 kernel of the surjective f_p:Q->C2^2.
     if L=4 and k=4 then
       if not IsSubgroup(A,FrattiniSubgroup(C)) then
         # A contains C' by definition; this branch just means
         # some square survives, so the conditional filter is absent.
       else
         if not IsNormal(Q,C) or not IsElementaryAbelian(FactorGroup(Q,C))
           then continue; fi;
       fi;
     fi;
     Add(possible,c);
   fi;
 od;
 if Length(forced)>3 then return [3,[]]; fi;
 if not IsSubset(possible,forced) then return [4,[]]; fi;
 records:=[];
 for typ in types do
   cand:=Filtered(possible,c->[Order(Representative(c)),Size(c)]=typ);
   if Length(cand)<3 or not IsSubset(cand,forced) then continue; fi;
   for tri in Combinations([1..Length(cand)],3) do
     cs:=cand{tri};
     if not IsSubset(cs,forced) then continue; fi;
     # All three classes must have equal intrinsic centralizer
     # isomorphism type and power-centralizer sizes.
     if Length(Set(List(cs,c->IdGroup(Centralizer(Q,Representative(c))))))<>1 then continue; fi;
     if Length(Set(List(cs,c->List([1..LogInt(typ[1],2)-1],
          j->Size(Centralizer(Q,Representative(c)^(2^j)))))))<>1 then continue; fi;
     # For k=L the unique involution powers p_i are central and
     # T_i=ker(lambda_i f_{p_i}). If all p_i agree, the three
     # T_i must be distinct and contain each q_j, with common
     # intersection of index four.
     if typ[1]=typ[2] then
       pp:=List(cs,c->Representative(c)^(typ[1]/2));
       if Length(Set(pp))=1 then
         Ti:=List(cs,c->Normalizer(Q,Group(Representative(c))));
         if Length(Set(Ti))<>3 or Index(Q,Intersection(Ti))<>4 then continue; fi;
         if not ForAll(Ti,t->ForAll(cs,c->Representative(c) in t)) then continue; fi;
       elif Length(Set(pp))<>3 then
         # A 3-cycle on the classes cannot yield exactly two powers.
         continue;
       fi;
     fi;
     Add(records,[typ,cand,tri]);
   od;
 od;
 if Length(records)=0 then return [5,[]]; fi;

 # The S3 action on the three selected classes must be induced by
 # actual automorphisms of Q, not just by matching class invariants.
 aut:=AutomorphismGroup(Q);
 act:=function(c,a) return ConjugacyClass(Q,Image(a,Representative(c))); end;
 witnesses:=[];
 for typ in types do
   cand:=Filtered(possible,c->[Order(Representative(c)),Size(c)]=typ);
   if Length(cand)<3 then continue; fi;
   ca:=Filtered(records,z->z[1]=typ);
   if Length(ca)=0 then continue; fi;
   hom:=ActionHomomorphism(aut,cand,act); P:=Image(hom);
   for z in ca do
     tri:=z[3];
     stab:=Stabilizer(P,tri,OnSets);
     image:=Action(stab,tri);
     if Size(image)=6 then
       Add(witnesses,[typ, List(cand{tri},c->Position(cl,c))]);
     fi;
   od;
 od;
 if Length(witnesses)=0 then return [6,[]]; fi;
 return [7,witnesses];
end;;
for id in [1..2328] do
 Q:=SmallGroup(128,id);;
 result:=Screen(Q);;
 stats[result[1]]:=stats[result[1]]+1;
 if result[1]=7 then
   Add(survivors,[id,result[2]]);
   Print("SURVIVOR ",id," ",result[2],"\n");
 fi;
 if id mod 100 = 0 then Print("PROGRESS ",id," ",stats,"\n"); fi;
od;
Print("FINAL_STATS ",stats," SUM ",Sum(stats),"\n");
Print("SURVIVORS ",survivors,"\n");
QUIT;
