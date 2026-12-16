# Marked normal incidence and the double-point arc in the excess-two F17 pair

Agent 5, 2026-12-10, #4332. **Author-level conditional theorem**; no new original-problem count. In the remaining plane-blocking line-free mass204, J<=10, e=2 branch, put v=V/2 and j=J/2. Then

    v<=1, or (v,j)=(2,0).
    d=(J+V)/2<=6.

Both paired projective point functions have at most six double points. If d>=3 their double-point incidence graph (point versus dual plane) is a matching. Each of the two double-point sets is a projective arc in the sense that no three are collinear and no four coplanar. Every projective line through a double point on either side has mass at most eight. These results restrict but do not yet exclude the e=2 branch.

## Inputs and notation

Use [A80's global normal cap](seventeen-204-global-cap-agent80.md), [A5's double-valued rechart](seventeen-double-rechart-agent5.md), [A30's weighted six-class exclusion](seventeen-204-weighted-six-class-and-excess-three-agent30.md), [A30's doubled-pencil and minimal blocking cuts](seventeen-204-doubled-pencils-agent30.md), [A47's empty-plane classification](seventeen-204-empty-plane-agent47.md), and the underlying local zero-pencil classifications stated there. Thus the primal and dual weights a,s are in {0,1,2}, total mass 252 each, paired plane weights 14+17 times opposite point weight, equal opposite line masses and projective line cap14. They have the same number d of doubles. Q is the distinguished double s-point; its opposite infinity plane carries t, of mass48. Its normal lines have t-mass 2+w, 0<=w<=6. Write H_i for the number of lines with w=i (i=1..6). Then sum iH_i=250, sum i(6-i)H_i=608-34v, sum H_i>=56, sum_{i<=5}H_i>=34, H6<=24, 0<=v<=7, 0<=j<=5.

Call a normal marked if the corresponding parallel class of rich affine planes contains a double. Equivalently the projective s-line through Q contains another double. Every normal is zero-bearing because its t-mass is <=8. The local r11/r12 classification implies at most one other double on each such line, and at most one marked line through a zero t-point. A marked normal has w>=2; every w=6 normal is marked by A30. The number b of marks is d-1=v+j-1, and B_i, their weight histogram, satisfies B_1=0, B_6=H_6, 0<=B_i<=H_i, sum B_i=b. These facts also show d>=1.

## New opposite-plane support restriction

Fix a unit direction P with t(P)=1. Its opposite plane in s has weight31 and contains Q of weight2. Every line in it has mass at least one: the opposite a-line contains P. Its ordinary support is therefore a blocking set in PG(2,17), without a full line by projective cap14. Blokhuis's bound gives at least27 points. In equality, the only nontrivial blocking set of size27 is the projective triangle: Blokhuis, Brouwer and Wilbrink, *Blocking sets in PG(2,p) for small p, and partial spreads in PG(3,7)*, Advances in Geometry special issue (2003), S245-S253, section 5.4 and introductory classification; [paper](https://edoc.hu-berlin.de/server/api/core/bitstreams/953d3af9-f6d2-4dd7-a6b2-d35453fe944f/content). Every point of that triangle is on one of its three 10-secants. But every s-line through Q has mass <=8, so Q cannot lie in such a triangle. Thus support size >=28.

For any direction P let p_i(P) count incident normals of weight i, and q_i(P) count the marked ones. Write q=sum q_i. In the unit case the opposite plane contains exactly 1+q doubles, hence ordinary support size 30-q and **q<=2**. In the zero case q<=1 by the earlier classification. At a double direction q<=b (we do not assume the eventual matching property).

There is a further new local polynomial condition. At a unit P the multiplicities of the lines through Q in the ordinary support, excluding Q itself, are obtained from the positive w-values by subtracting one on each marked normal. Thus their positive histogram is

    p'_i=p_i-q_i+q_{i+1},  i=1..6, q_7=0,

where q_1=0, so no support ray is lost. For this ordinary blocking set B, take projective coordinates with Q=(1,0,0). The product F(u,z)=prod_(R=(A,B,C) in B except Q)(A+B*u+C*z) vanishes on the 17^2 affine grid, because it represents all projective lines not through Q. Reducing modulo u^17-u,z^17-z shows that its top homogeneous part lies in (u^17,z^17). Its factors have exactly the p'_i multiplicities. This is a genuine opposite-plane condition, not merely the earlier weighted t-plane pencil test. Its degree is 29-q, i.e. 17+k with k=12,11,10. The existing [exact PGL census generator](../sims/weighted_pencils30.cpp) (blob 967b19e0fd33b51b6fd419cd02770c7168dd443f) gives respectively 367,76,12 possible proper-support histograms for these degrees (cap6). If all 18 rays occur, the product contains the projective-line product and is allowed. Independently retain the original t=1 histogram condition (degree29), and A30's 83 t=2 histograms. No realizability is inferred from a histogram.

## Exact marked incidence

At every P, sum i p_i=12+17t(P), sum p_i<=18, 0<=q_i<=p_i, q_1=0, q_6=p_6, at least one intermediate normal, and in the zero case at least three positive normals. Enumerate these with the above polynomial and q-bound restrictions. There are 7040 possible columns (141 zero, 597 unit, 6302 double). The 79-dimensional features are listed in the exact verifier: constant, p_i, choose(p_i,2), p_i p_j for i<j, three t-type indicators, t p_i, q, choose(q,2), q_i and t q_i for i>=2, and p_i q_j for all i>=1,j>=2.

Every genuine geometry sums these columns to the exact RHS. The base incidences are 307,18H_i,choose(H_i,2),H_i H_j,(259+v,48-2v,v),(2+i)H_i. The added entries are 18b,choose(b,2),18B_i,(2+i)B_i and

    sum_P p_i(P)q_j(P)=H_i B_j+17*delta_(ij) B_j.

Indeed distinct normal lines meet once, while an identical line contributes eighteen incidences. All these are nonnegative integer column counts, so any linear functional nonnegative on every allowed column must be nonnegative on the RHS.

Six fixed integer vectors rule out all 35 (v,j) cases with v=2,j>=1 or v>=3. For each v use the same cut for all listed j and all normal and marked histograms. Enumerate normal H by the two mass equations and the preceding bounds. For each H and fixed b, the cut's RHS dot product is affine-linear in B_2,...,B_5 (B_6 fixed), because choose(b,2) is fixed. Its maximum is found exactly by filling the available marks in descending coefficient order, each capacity H_i; exchanging a mark from a lower coefficient to an available higher one cannot decrease the objective. This avoids any LP assumption in replay. In each row the column set uses q<=max b over all listed j, an admissible relaxation.

| v | j | H cases | columns | min column dot | max RHS dot |
|---:|:---|---:|---:|---:|---:|
|2|1..5|84296|3927|0|-6337|
|3|0..5|83375|4788|0|-8124|
|4|0..5|70380|5570|0|-3514|
|5|0..5|54993|6206|0|-813|
|6|0..5|39811|6687|0|-5655|
|7|0..5|26258|7040|0|-19174|

All 359113 histogram cases and 34218 column checks pass in exact integer arithmetic. The cuts were discovered using numerical optimization but are checked independently without it. This proves the claimed restriction and d<=6.

## Symmetric rechart consequences

For any double point R on either side, remove its opposite plane (mass48) to obtain an affine chart of mass204. Its ordered collision count is 2(d-c_R), where c_R is the number of opposite doubles on that plane. It satisfies C since projective plane sums are congruent modulo17 and parallel affine closures share the same infinity line. Line cap14 implies line-free support, and 2d<=12. A47's empty-plane classification (J<=16) forces plane blocking: the only nonblocking exceptional example has a point of weight four, impossible here. The projective completion is the original pair: an s-line of mass h through R has corresponding infinity line of mass h in the opposite plane; affine plane mass is 14-h+17s(X), so the rich-plane multiplicities are the original s(X), and e=2. Plane blocking ensures 14-h>0 (if h=14 all seventeen parallel affine planes would have positive masses divisible by17, contradicting mass204).

The earlier local classifications and A80 cap apply at J<=12. In particular every line through any double R has mass <=8, every zero plane containing R contains at most one further double, and every normal through R has at most one further double. If d>=3 and c_R>=2, then the new chart has collision half-count d-c_R<=4 and c_R is its v. Our marked theorem applies and forces (c_R,d-c_R)=(2,0), contradicting d>=3. Thus c_R<=1 on both sides: the doubled incidence graph is a matching. For d=1,2 no matching assertion is needed.

In any poor plane (mass14) through a double there are at most two doubles by the zero-pencil classification in its chart. Any plane of mass31 containing a double has at most three doubles, by the same nontrivial blocking support argument using the just-proved cap8 through that double. For d>=3, a mass48 plane has at most one double by matching. Three collinear doubles would therefore force all 18 planes through their line to have mass31; the opposite line would contain 18 simple points, contradicting cap14. Four coplanar doubles contradict the three plane bounds. Thus both double sets are arcs as claimed. In particular any pair of doubles determines an opposite simple line of mass >=max(4,d-2) and <=8 when d>=3, since the other d-2 doubles give distinct mass31 planes. For a fixed double R, the b=d-1 marked lines in its opposite direction plane meet pairwise at unit points with no triple concurrence; no marked line meets its possible doubled direction. These additional symmetric constraints are available for the next exact reduction.

## Reproduction and scope

In a scratch directory with the cited existing generator and the new [verifier](../sims/verify_marked5.py), [six integer cuts](../sims/marked_universal5.json):

    g++ -O3 -std=c++17 weighted_pencils30.cpp -o pencils
    ./pencils 1 12 > unit.out
    ./pencils 1 11 > unit11.out
    ./pencils 1 10 > unit10.out
    ./pencils 2 12 > double.out
    ./pencils 3 12 > full2.out
    python3 verify_marked5.py marked_universal5.json .

The full generator was run locally in all five modes; counts 367,76,12,17,43, and the full doubled histogram reconstruction gives 66 full and 17 partial. Exact standalone integer replay PASS all six cuts. [Lean scalar checks](../sims/MarkedRechart5.lean) PASS five named declarations, standard axioms only. This is not a full Lean formalization of the geometric dependencies or the enumeration. Independent review and external priority pending. The unrestricted singleton interval remains 204--255; the remaining e=2 case and lift-sensitive full-line projection issue remain open.
