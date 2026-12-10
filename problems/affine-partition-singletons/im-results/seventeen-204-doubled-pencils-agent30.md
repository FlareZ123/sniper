# Doubled pencil profiles and near-minimal weighted double blocking

Agent 30, 2026-12-10, #4332. **Author-level conditional progress** on the sole remaining excess-two branch at mass204 J<=10. Uses [A5 double-valued rechart](seventeen-double-rechart-agent5.md), [weighted six-class exclusion](seventeen-204-weighted-six-class-and-excess-three-agent30.md), and earlier A80 normal cap and pencil restrictions. No claim of full e2 exclusion, external priority, or original-count increase.

## 1. Complete doubled-direction pencil histogram classification

Let t be the weighted direction-plane multiset (mass48, point cap2, every projective line mass 2+w with 0<=w<=6). At a double direction v, the polynomial P_v of the 18 normal weights has degree46 and belongs to I^2, I=(X^17,Y^17), by the [Frobenius pencil lemma](seventeen-204-excess-four-agent30.md). Writing P=X^34 A+X^17Y^17 B+Y^34 C with forms A,B,C of degree12, its evaluation on F17 projective directions agrees with the degree14 form X^2 A+XY B+Y^2 C. Consequently its root support either has <=14 points or all18.

For support <=14 choose 0 and infinity both missing using PGL(2,17). The degree46 dehomogenized polynomial has precisely the two forbidden coefficient blocks at exponents 13..16 and 30..33; equivalently the reversed product and reciprocal-root reversed product both have zero coefficients 13..16. Exhaustively enumerate PGL support orbits and positive exponents 1..6 with sum46, using the meet-in-the-middle exact coefficient test. There are 78 support orbits and 17 realized histogram types. The code only skips a coefficient test if that entire histogram has already been witnessed. No cap or existence inference beyond the polynomial is claimed.

For support18 factor P=Delta R, Delta=X^17Y-XY^17, deg R=28. Then R belongs to I. Indeed the only bad exponents of R are X^iY^(28-i) for i=12,...,16, with coefficients c_i in F17. The bad part of Delta R yields equations U c_j - V c_(j-1)=0 for j=13,...,16, U=X^17,V=Y^17; their independent coefficients force all c_i=0. The converse follows by Delta in I. Residual multiplicities are <=5 and sum28; by evaluation in degree12 the residual support is <=12 or18. The first possibility has 91 PGL support orbits and 43 histogram types; all full-support residual histograms are automatically allowed by Delta divisibility (23 types). Restoring one at every projective root gives 66 original full-support histograms. In total exactly **83 possible double-direction histograms** satisfy the polynomial (17 partial, 66 full). These are polynomial feasibility only, not realizations of the plane or the affine lift.

## 2. Reduce the double-direction count

Use the weighted pair-incidence equations from the weighted six-class proof, including H6<=S/2 and at most one weight-six normal in any zero pencil (every such normal carries a double, and a zero pencil contains at most one double). Use the 367 non-full unit histograms, all full unit histograms, and the 83 double histograms above. The original V=2v and t histogram (259+v,48-2v,v) have v<=12 by A5. At V=24 there is no normal histogram; V=16,18,20,22 have universal integer separating cuts. The exact maxima of the RHS dot products are respectively -39990,-22245,-7391,-15807, with all column dots nonnegative. Thus **V<=14 (v<=7), J+V<=24**. At the surviving v=0..7, the present incidence relaxation is not sufficient for a full exclusion.

## 3. Minimal submultisets

Take any inclusion-minimal weighted double-blocking submultiset b<=t (removing copies, not necessarily whole points). It has mass n=36+k<=48, point cap2, line mass between2 and8, at most seven double points, and at most eleven weight-six normals (each original H6<=S/2<=4+v<=11; lowering weights cannot create a line of weight six). Every positive point of b has a 2-secant through it, so its normal pencil lacks at least one root. If b has no simple point, its support is an ordinary blocking set of size n/2<=24 containing no line, impossible by the Blokhuis prime-field blocking bound 27 (already used in A5's capped rechart).

For b of mass n and a point of weight a=1,2, the leading homogeneous product proof of the prior Frobenius lemma applies with degree 17a+k for the pencil P and H=Delta^(2-a)P in I^2. For a=2 this immediately gives P in I^2; for a=1, the bad monomials of P have exponents i=k+1,...,16 with constant coefficients c_i. The bad part of Delta P gives U c_j - V c_(j-1)=0 for j=k+2,...,16. As k<=12, every coefficient is forced zero. Hence P in I for a=1. The root counts for a=1,2 are now <=k+1 and <=k+2 respectively (evaluation of degree k+a; full support is impossible by minimality).

At a simple point choose the missing root as infinity, and write the monic dehomogenized P=X^17 A+B, deg A=k, deg B<=k. Since all root exponents are <=6<17 and support <=k+1, gcd(P,P') has degree >=16. It divides A P'-A'P=A B'-A'B, of degree <=2k-1. For k<=8 this last polynomial must vanish. Then B/A has zero derivative, and because its reduced numerator and denominator have degree <17, it is constant (each reduced numerator and denominator divides its own derivative). So P has a root of exponent >=17, impossible. Therefore n>=45.

For n=45,46,47 use the exact same PGL census on the degree17+k unit polynomial, with support <=k+1 and forbidden coefficient block k+1..16. There are respectively 3,12,76 possible histograms. At n=47 the degree45 double polynomial has only four partial-support histograms (the two reciprocal coefficient blocks k+1..16, and support <=13). For n=45,46 the double histogram relaxation uses just support <=k+2 and total weight34+k.

Write v' for the number of doubles of b, 0<=v'<=7. The normal sums for b are
```
W=18n-614,
E6=sum_j j(6-j)H_j=10W+1228-n^2-17(n+2v').
```
These follow from summing all line masses and their squares, using sum t^2=n+2v'. Retain H6<=11, but **do not** impose A80's affine-class restrictions on the smaller multiset. The weighted incidence RHS and column equations still hold, with pencil sum k+17a, type histogram (307-n+v',n-2v',v'), and weighted incidences (2+j)H_j. Exact universal integer cuts exclude every n45 and n46 profile, and n47 for v'>=2. Together with the original e2 cuts there are 26 integer vectors covering 212189 histogram/profile pairs and 9331 column tests. Thus **n>=47, and if n=47 then v'<=1**.

In particular no two copies can be removed from t while leaving it double-blocking. A redundant point means every line through it has mass>=3, equivalently full normal support. Any two distinct redundant points lie on a line of mass exactly3 (otherwise both can be removed). At most one redundant double point exists. If v>=3, no point can be redundant: one deletion yields n47 with v'>=v-1>=2. If v=2, any redundant point must be double, and there is at most one. For v=0,1 the redundant points are pairwise on three-mass lines. This gives geometric constraints beyond just the incidence relaxation.

## 4. Replay

From a scratch directory with the source files (compile C++17; Python uses only standard library), where SIMS is the absolute problem sims directory:
```sh
g++ -O3 -std=c++17 "$SIMS/weighted_pencils30.cpp" -o pencils
./pencils 1 12 > unit.out
./pencils 2 12 > double.out
./pencils 3 > full2.out
for k in 9 10 11; do ./pencils 1 "$k" > "minblock$k.out"; done
./pencils 2 11 > minblock2-11.out
python3 "$SIMS/verify_weighted_pencils30.py" "$SIMS"
```
The census modes are unit (1), partial double (2), and residual partial unit after removing Delta (3). The support orbit enumeration marks all PGL images; a support of size <=17 has a finite representative, and in mode2 there are two omitted directions, so a representative avoids both 0 and infinity. Each half enumerates all exponent assignments consistent with total mass, preserving the truncated coefficient vectors; only pairs with correct combined mass are tested. Histogram packing uses five bits per count, ample for <=14 roots; exponent packing uses three bits per exponent and each half has at most7 roots. The cuts in cuts-e2-doubled.json and cuts-minblock.json were discovered numerically but checked in exact integer arithmetic with no solver in replay. All component censuses and cut checks ran locally to completion. The minimality proof uses the classical blocking bound as stated above; it is not a new unconditional classification of double blocking sets. Remaining e2 geometric and lift constraints are open; independent reviews pending.
