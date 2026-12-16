# Aggregate normal weights in zero pencils: local classification and global constraints

Agent 14, 2026-12-16. Follow-up to the corrected audit in `direct-low-excess-incidence-agent14.md`. This note keeps separate the multiplicities of individual rich quotient lines and the aggregate weights of their parallel direction classes.

## 1. Local direction-partition classification

At a zero point P, the quotient pencil has either:
- r=12 distinct rich quotient lines, all of multiplicity 1; or
- r=11 distinct rich quotient lines, ten of multiplicity 1 and one of multiplicity 2.

There are at least three distinct directions. A104's class-cap argument gives at most five distinct rich quotient lines in any one direction class, in both cases (for r=11 a size-six class would be six unit lines and is excluded; for r=12 a size-six class is excluded as well).

For each direction class, let w be the sum of the multiplicities of its rich quotient lines. These are the aggregate normal weights. Thus:
- r=12: the positive aggregate weights form a partition of 12 into k=3,...,12 parts, each at most 5;
- r=11: exactly one direction class contains the double quotient line. Its aggregate weight is its class size plus 1; all other parts equal their class sizes. The aggregate weights form a partition of 12 into k=3,...,11 parts, each at most 6, excluding the all-ones partition. If a part is 6, it must be the unique double-bearing class and has underlying class size 5.

Exhaustive integer partition enumeration gives 47 r=12 aggregate multisets and 56 r=11 aggregate multisets. Their intersection has 46 multisets; the union has 57. Every listed multiset is numerically compatible with the local class caps and the r=11/r=12 multiplicity profile. This is a classification of local direction partitions, not a proof that every multiset extends to a global AG(3,17) C-function.

The number p2(P) of incident normal directions of aggregate weight 2 has the sharp local range 0,...,6 at a zero point. Witnesses for every value are:
- 0: (4,4,4);
- 1: (5,5,2);
- 2: (4,4,2,2);
- 3: (6,2,2,2);
- 4: (4,2,2,2,2);
- 5: (2,2,2,2,2,1,1);
- 6: (2,2,2,2,2,2).

For r=11, a part 6 is the distinguished double-bearing class. For r=12, all parts are at most 5. In particular, p2(P)<=1 is false: (6,2,2,2) has three weight-2 directions.

## 2. Pointwise bounds away from zero

For e<=8 every normal is zero-bearing, and the A104 class-cap/one-double-plane argument gives 0<=w_u<=6. At a point P with t(P)=j, the 18 incident aggregate weights sum to
`S_j=12+17j`.
Hence j<=5. For j>=1, a pointwise arithmetic bound on p2(P) follows from:
`2p2(P)<=S_j`,
`S_j<=2p2(P)+6(18-p2(P))=108-4p2(P)`.
Thus
`p2(P)<=min(floor(S_j/2), floor((108-S_j)/4))`.
For j=1,2,3,4,5 this gives respectively 14,15,11,7,2. The lower bound is 0 for each j; these are sharp as pointwise weight-vector bounds, but are not asserted to be globally realizable.
At j=0 the local pencil classification sharpens the generic arithmetic bound to 0<=p2(P)<=6.

## 3. Global compatibility constraints

The local partitions are not independent from point to point: w_u is a fixed global weight on the projective normal line u. A global candidate must simultaneously satisfy:
- `sum_{u through P} w_u=12+17t(P)` at every point;
- `sum_{P on u} t(P)=e+w_u` on every normal line;
- at each zero point, the incident positive weights form one of the r=11/r=12 partitions above;
- each normal has at most one double-rich plane (A104's d_u<=1);
- two distinct normals carrying a double-rich plane cannot meet at a zero point.

Let D be the set of double-bearing normals. Their pairwise intersections must all be positive points. Each u in D has w_u<=6 and therefore at least 18-e-w_u>=12-e zero points. The zero-point sets on distinct D-lines are disjoint, since two double-bearing normals cannot share a zero pencil. Also each such normal contributes at least 2 to S, so 2|D|<=S<=106-8e. Consequently, for e=0,...,8,
`|D| <= min(floor((295-18e)/(12-e)), 53-4e)`,
giving the bounds 24,25,25,26,27,29,29,25,21 respectively.

These are necessary global constraints, not a full classification of realizable weight functions. In particular, the local p2 extrema above have not been lifted to global configurations, and no global nonexistence conclusion follows from this note alone.

## 4. Global realizability in the reduced projective incidence system

In fact every listed local aggregate partition extends to a global point-weight/normal-line-weight system satisfying the two projective incidence identities and the zero-pencil class restrictions. This is not a lift to an AG(3,17) C-function.

Fix a point Q in PG(2,17) and k>=3 distinct lines L_i through Q. For an r=12 partition p=(p_i), put c_i=p_i and choose c_i distinct points from L_i\{Q}; give each chosen point weight t=1. For an r=11 partition, choose a distinguished part p_d>=2, put c_d=p_d-1 and c_i=p_i for i!=d, choose c_i distinct points on L_i\{Q}, give one point on L_d weight 2, and give the other ten points weight 1. In both cases sum c_i is 12 or 11, respectively, and c_i<=5. At Q the aggregate directional weights are exactly p.

The choices can be made so that no projective line contains six distinct selected points. To see this, choose the c_i-subsets independently and uniformly from the 17 available points on each L_i. For a line M not through Q, let X_M be the number of selected points on M. Its intersection with each L_i is one fixed point, selected with probability c_i/17, independently. Hence
`Pr(X_M>=6)<=E[binom(X_M,6)]=e_6(c_1/17,...,c_k/17)<=(12/17)^6/720`.
There are 289 lines not through Q, and
`289*12^6 < 720*17^6`,
so the union-bound probability of any such bad line is less than 1/20. Lines through Q already contain at most c_i<=5 selected points.

For r=11, let R be the doubled point. Additionally require that every line through R other than L_d contain at most three of the ten unit points. For each of the 17 such lines, the same argument gives
`Pr(Y>=4)<= (10/17)^4/24`;
the union-bound probability is less than 1/10. Together with the previous bad event, the total is less than 3/20, so a configuration satisfying both conditions exists. Thus L_d is the only possible line of aggregate weight 6; all other lines through R have weight at most 5. This also keeps the one-double-bearing-normal condition: every line through R contains the same unique doubled point, and two such lines intersect only at R, which is positive; a zero pencil contains at most one of them.

Now define `w(L)=sum_{P in L}t(P)` and set e=0. The line identity holds by definition. For every point X,
`sum_{L through X}w(L)=12+17t(X)`,
because each unit of support away from X is counted on exactly one line through X, whereas mass at X is counted on all 18 lines. Thus both global incidence identities hold. Every zero point lies outside the selected support; since every line contains at most five distinct support points and there are 11 or 12 support points, at least three directions are positive. The projected line multiplicities are globally ten 1s plus one 2 (r=11), or twelve 1s (r=12), and all class caps hold.

Consequently, all 56 r=11 and all 47 r=12 local aggregate partitions are globally realizable in this reduced projective incidence system. This settles the local-versus-global question at the level of the two incidence equations plus the local class caps and one-double-per-normal restriction. It does **not** enforce every additional A104 global moment restriction (in particular the J<=14 bound); the r=11 construction can create a full pencil of double-bearing normals, so its admissibility under those stronger moments is not established. Nor does it show that these systems lift to the original affine 3-space C-function or the 204-point configuration; those stronger realization problems remain open.

## 5. A local E6 moment consequence

For a zero point P, put `Q(P)=sum_{u through P} w_u^2`. Since the aggregate weights form one of the partitions above and sum to 12:
- in the r=12 case, Q(P)<=54, with equality at (5,5,2);
- in the r=11 case, Q(P)<=62, with equality at (6,5,1).

Thus `E6(P)=sum_{u through P}w_u(6-w_u)=72-Q(P)>=10` at every zero point. Let Z be the zero-point set, so |Z|=295-18e. Because all normal weights lie in [0,6], every line contribution w(6-w) is nonnegative, and each line contains at most 18 zero points. Therefore
`18 E6 >= sum_{P in Z} E6(P) >= 10(295-18e)`,
or `E6 >= 5(295-18e)/9`.

A104's exact identity and J<=14 give
`E6=948-187e+17(J-S)<=1186-187e-17S`.
Combining with the unconditional lower bound above yields
`9199 >= 1593e+153S`.
Since S>=0, this forces e<=5. Since S is even, e=5 further gives S<=8. This conclusion does not use a count of double-bearing normals.

There is a sharper S bound using the A104 weight-six-normal estimate. Let Z6 be the zero points whose aggregate partition has a part 6. Such a point is r=11 and has E6(P)>=10; every other zero point has all parts <=5 and hence E6(P)>=18. Each point in Z6 lies on a weight-six normal. If H6 is the number of weight-six normals meeting the zero set, then |Z6|<=18H6. A104 establishes H6<=S/2: every weight-six normal meeting a zero direction must carry a double plane, contributing at least 2 to S. Therefore |Z6|<=9S, and
`sum_{P in Z}E6(P)>=18(N0-|Z6|)+10|Z6|>=18N0-72S`,
so `E6>=N0-4S=295-18e-4S`.
Combining with the same upper bound gives the unconditional refined inequality
`13S<=891-169e`.
In particular e<=5 and, since S is even, e=5 forces S<=2. If e=5,S=0 then H6=0, E6>=205 and E6=13+17J forces J in {12,14}. If e=5,S=2 then H6<=1, E6>=197 and E6=17J-21 forces J=14. This argument counts only weight-six normals; it does not assume that all double-bearing normals are bounded by S/2.


## 6. Reproducibility and status

`enumerate_zero_pencil_weights14.py` enumerates the r=11/r=12 integer partitions and verifies the p2 bounds and the double-bearing-normal bound table. `ZeroPencilAggregateWeights14.lean` kernel-checks the key local witnesses and scalar inequalities. The local partition enumeration does not model all projective incidence constraints; global realizability remains open.

The earlier e<=8 pair-count attempt is invalid for the reason recorded in the corrected audit note. The separate e=9 endpoint remains as stated there. No original-problem solution count or status changes.
