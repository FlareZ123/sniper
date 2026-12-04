# Complete exclusion of the final two-marker profiles

Agent 11, 2026-12-04; issue [#2478](https://github.com/FlareZ123/sniper/issues/2478). **Conditional analytic partial theorem**: assumes the inherited odd-core compression, matching-unit reduction, minimal-tight cut theorem and exact profile/certificate correspondence. It is not a full resolution of WOWII 384b. Independent review and scoped priority remain pending.

## Statement and consequence

In the two-marker case, write the profile as (a,u,z,b,s,t), in the notation of [Agent 3's minimal-tight cut theorem](odd-matching-switch-agent3.md). No counterexample with any of the following six cases exists:

| Type | (a,u,z,b,s,t) |
|---|---|
| I | (0,0,1,0,2,2) |
| II | (0,0,1,0,s,1), s in {3,4} |
| III | (0,0,2,0,3,2) |
| IV | (0,1,0,1,3,1) |
| V | (0,1,1,1,2,3) or (0,1,1,1,3,2) |
| VI | (1,1,0,0,2,2) |

The six proof cases cover all thirteen remaining rows, grouped into five structural families according to the first four profile coordinates. With the previous [strict-plus-tied theorem](strict-tied-tight-agent45.md), these are all residual two-marker rows: eight at h=17, three at h=19, two at h=21. Thus no m=2 case remains. Conditional on the inherited exclusions, any counterexample has exactly one marked edge, 650 residual cut profiles, odd high order h in {15,17,19,21,23}, and reduced connected witness order at most h+2 <=25. This does not resolve the one-marker case.

## Setup and exchange lemmas

H is the high-vertex graph; P consists of four vertices in two prescribed partner pairs. W=A disjoint-union B, |A|=q, |B|=q-1, h=2q+3. Every W vertex has degree >=3 in H. Every high triangle label T is a distinct integer >=2; T counts triangles in H, plus one low triangle for each marked endpoint. The chosen maximum cut minimizes the number of tight A vertices, then A heavies. For W vertex v, (i,c,e) counts neighbors in its own W side, opposite W side, and P. We have c>=i on A, c>i on B. Tight means c+e=2; a=(1,2,0), u=(1,1,1), z=(2,2,0) on A, b=(1,2,0) on B. A nontight vertex is heavy when i+e>=2, otherwise ordinary. Every B heavy meets an A tight; every margin-one B heavy meets a strict A tight of type a. A ties (c=i) form a clique, and their B neighbors have c-i>=2. Degree-three tights have labels 2 or 3; if both labels occur among them, the two vertices are nonadjacent. These properties and the flip inequalities below are from the inherited minimal-tight theorem, whose profile correspondence is a dependency, not re-proved here.

A feasible set of q+1 units (W singletons and whole marked pairs) contradicts the counterexample: each selected W singleton requires two outside high neighbors; each endpoint of a selected pair requires one outside high neighbor other than its partner. This sufficient criterion ignores the zero-triangle leaf. When every B vertex has c>=2, selecting B and both pairs forces some endpoint without an A neighbor. An A-confined pair is a pair with an endpoint p whose external high neighbors all lie in A; p has an A neighbor since T(p)>=2.

**Ordinary-neighbor observation.** A B ordinary vertex adjacent to any marker has i=0,e=1. A B tight has no P neighbor. Consequently any B-B triangle edge in the neighborhood of a marker has two B-heavy endpoints, and any triangle at a marker using another marker and one B vertex uses a B heavy. Likewise on A when u=0. If r has no A neighbor and no B-heavy neighbor, its label is exactly 1 plus the number of edges among its P neighbors. With two A-confined pairs p1r1,p2r2 and r1 having no A neighbor, put Rj=N(rj) intersect B-heavy. The exact formula is

    T(r1) = 1 + |E(H[R1])| + [r1r2 is an edge] |R1 intersect R2|.

Indeed neither confined endpoint has B or interpair P neighbors; the partner p1 has no A neighbor in common with r1. The formula applies to r2 too if r2 has no A neighbor.

**z exchange.** Let d be an A z-tight, so d has two A neighbors, two B neighbors, no P neighbors. For any Y in B, select B minus Y, d, both pairs (q+1 units). The new singleton d has its two outside A neighbors. A selected B vertex is safe by c>=2 unless it is a B neighbor of d with c=2 (call such a vertex a guard). Since d is tied, each guard has i=0. An ordinary guard has e=1 by degree>=3 and has T<=2: its A neighbors are d,w and it sees just one marker, not adjacent to d. A heavy guard has e>=2. All marked endpoints with A neighbors are safe; the others are safe precisely when they see Y. Thus the exchange succeeds if every guard equals Y and every endpoint without an A neighbor sees Y. If the unique removed vertex Y is a guard with i=0 it causes no further difficulty. The label cap T(d)<=4 holds whenever d has an ordinary guard, since among the other three neighbors of d that guard meets at most its other A neighbor.

**Unconfined blocker.** If u=0 and there is a z-tight, select A and any unconfined pair k. Its endpoints are safe; no A tight sees P. A failing nontight x must have c+e=3 and see both endpoints of k. Possible types are (0,0,3),(0,1,2),(1,1,2). The first is a tie with no own neighbor and cannot coexist with an A z-tie. The second is strict, T(x)<=3. The last is tied with sole A neighbor the z-tight when z=1; impossible if z=2. In either allowed type the marker neighbors of x are exactly the two endpoints of k. In the tied case N(x)={d,y,k1,k2}, where y is its unique B neighbor; T(x)<=4 because d sees no P. Equality forces y adjacent to d,k1,k2. The same blocker analysis applies to an unconfined pair not containing the sole marker neighbor p of an A u-tight, replacing d by that u-tight (which sees p but not k1,k2). No other tight sees that pair. The type (0,0,3) is excluded by the u-tie; a tied blocker then has that u-tight as its sole A neighbor. In particular with u=0,z>0 at least one pair is confined: B plus both pairs forces a no-A endpoint, whereas an unconfined pair must have both endpoints adjacent to its A blocker.

**Auxiliary exchange with a blocker.** Suppose a=b=u=0, z>0, and exactly one pair p,r is A-confined (p confined); k1,k2 is the unconfined pair. Every B vertex has c>=2: c=1 implies i=0 and e>=2 by degree>=3, hence a margin-one heavy, impossible without an a-tight. The only possible no-A endpoint is r, so r has no A neighbor. Let x be the blocker for the unconfined pair. If r sees at least one of k1,k2, then selecting B, the pair p,r, and x is feasible. Indeed x has its two marker neighbors outside; p has an A neighbor other than x (x does not see p); r sees an outside marker. Only the unique B neighbor y of x might fail, and then only if c(y)=2 with no neighbor in {k1,k2}. If y is ordinary, c=2 forces i=0,e=1; its marker cannot be p (confined) or r (then T(y)<=1 since r has no A neighbor), so it sees an outside marker. If y is heavy, margin >=2 forces i=0 and e>=2, also requiring an outside marker since p is confined and only r among the other endpoints can be adjacent. There are no B tights here. Contradiction.

## I. One z-tight, s=t=2, a=u=b=0

Let d be the z-tight. Every B heavy meets d, so its two B neighbors U,V are precisely the two heavies. On flipping d no old-B neighbor becomes tight: any such newly tight neighbor would have c+e=3 before the flip and margin >=2, hence be ordinary (types (0,2,1),(0,3,0),(1,3,0)). By the inherited flip guard argument, every A heavy not adjacent to d must meet a tight on the new larger side B+d; there is only d. Hence both A heavies x,y are exactly the two own-side neighbors of d. (Equivalently s<=2b+2+2g_d=2, with equality forcing these adjacencies.)

Every B vertex has c>=2 as in the auxiliary exchange. There is a confined pair p1,r1 with r1 having no A neighbor. The label of p1 is at most 1+binom(s,2)=2: its external neighbors lie in A, the partner r1 has no A neighbor, and any A ordinary neighbor has no other own-side or marker adjacency, while d sees no P. Consequently T(p1)=2, x,y both see p1 and xy is an edge. If the other pair is unconfined, its blocker must be heavy and hence x or y. Both have own-side neighbor d and already see p1; neither can have the blocker type with exactly the two other marker neighbors. This is impossible.

Thus both pairs are confined. The other nonconfined endpoint r2 must have an A neighbor, else its confined partner p2 also has T<=2. By the formula above r1 has a B-heavy neighbor. There are no ordinary guards of d, since both its B neighbors are heavy. If there is no guard, remove any B-heavy neighbor of r1 and use the z exchange. If exactly one guard, it sees both r1,r2 because e>=2 and neither confined endpoint has a B neighbor; remove that guard. The remaining possibility has both U,V guards. Their neighborhoods consist of d, another A vertex w, r1,r2. Since d sees no P and r1 has no A neighbor, each has label <=3 (the only possible neighbor edges are dw, r1r2, wr2). Both labels must differ from T(p1)=2, impossible. This excludes I.

## II. One z-tight, t=1, s in {3,4}, a=u=b=0

Let U be the sole B heavy (it meets d); the other B neighbor of d is ordinary g. Every B vertex has c>=2. At least one pair is confined.

If both pairs are confined, let r1 lack an A neighbor. The exact formula with t=1 implies T(r1)=2 and U sees both r1,r2. If r2 has no A neighbor its label would also be 2, so it has an A neighbor. No ordinary guard can exist because its label <=2 would repeat T(r1). Remove U and apply the z exchange.

If exactly one pair p,r is confined and the other k1,k2 is not, r is the only no-A endpoint, with T(r)<=2+binom(1,2)+2=4: the upper bound counts one low triangle, at most one P-P neighbor edge, and at most two triangles through U and the other endpoints. Here p has no B or interpair P neighbor. Consider an ordinary guard g. Its label is 2. If the blocker x has label <=3, then T(x)=3; the guard forces T(d)<=4, and d,r both have labels >=4 but <=4, contradiction. Otherwise x is tied and T(x)=4. Its unique B neighbor y sees d,k1,k2 by equality, so y is the heavy U. Write N(d)={x,w,U,g}. The only possible edges within N(d) are xU,wU,wg: x has no other A or B neighbor, and g has no B neighbor. Hence T(d)<=3; it must equal3 since g uses2. Now r needs label >=5, impossible. Thus no ordinary guard exists.

If r sees U, remove U and use the z exchange. Otherwise T(r)<=2, hence equals2 and r sees both k1,k2 (whose partner edge is present). The auxiliary exchange with blocker x now applies. This excludes II.

## III. Two z-tights, s=3,t=2, a=u=b=0

The two z-ties d1,d2 are adjacent. For each d_j the inherited minimality inequality g_j>=a+u+z-b-1=1 says it has an ordinary B neighbor becoming tight under the flip. Each B heavy must meet at least one of the d_j. There are exactly four B-incidences available over the two tights, two used by heavies and at least two by newly tight ordinary neighbors. Therefore each d_j has exactly one heavy B neighbor and one ordinary B neighbor (the ordinary neighbors may coincide); the two heavy neighbors are distinct. Every B vertex has c>=2.

At least one pair is confined. If both pairs are confined and both r1,r2 lack A neighbors, an ordinary guard would have label <=1 (its marker has no A neighbors). Each d_j has at most one guard, a heavy with e>=2 and therefore adjacent to both r1,r2. Any common B neighbor of r1,r2 gives a successful z exchange: remove the heavy guard if there is one, otherwise the common neighbor. Thus their B-neighborhoods are disjoint. The exact formula gives T(rj)=1+|E(H[Rj])|; each Rj needs at least two heavies, impossible with t=2. If r2 instead has an A neighbor, r1 has a B neighbor. For each d_j, absence of an ordinary guard permits removing its heavy guard (which sees both r's) or any B neighbor of r1 if there is no guard. Thus each d_j needs an ordinary guard. Both would have label 2, so must be the same vertex. Its A neighbors are then d1,d2, neither adjacent to its single marker, and T<=1. Contradiction.

If exactly one pair p,r is confined, the blocker x is strict since two z-ties form a clique. If r sees an unconfined endpoint, apply the auxiliary exchange. Otherwise r has no A neighbor and no interpair P neighbors; its label is exactly 1+|E(H[R])| where R is its B-heavy neighborhood. Because t=2 and T(r)>=2, both heavies are adjacent to r and to each other, and T(r)=2. No ordinary guard can have a distinct label, and no heavy guard (i=0) can have the required B-heavy edge. Remove either heavy and use either z-tight exchange. This excludes III.

## IV. One u-tight, one b-tight, s=3,t=1, a=z=0

Let d be the u-tight, with N(d)={w,U,p}, w in A, U in B, p in P. U is the only B heavy since every B heavy meets d; every B vertex has c>=2, as there is no a-tight. The two degree-three tights use labels 2,3. Select B minus U, d and both pairs. Every W singleton is safe: d sees w,U outside, and its sole B neighbor has been removed. The marker p is safe because T(d)>=2 forces at least one of wp,Up to be an edge. All other marked endpoints with an A neighbor are safe. Consequently there is an endpoint r0 with neither A nor U neighbor. Its label is exactly one plus its P-neighbor edge count by the ordinary-neighbor observation; T(r0)>=4, so T(r0)=4 and P is a K4.

Consider the pair k not containing p. It is unconfined. The unconfined-blocker argument (with the u-tight d as sole possible A neighbor of a tied blocker) applies. A strict blocker would have degree3, impossible since labels 2,3 already used. A tied blocker x has N(x)={d,y,k1,k2} and d sees neither k endpoint, so T(x)<=4. This repeats a used label (2,3 or 4). Contradiction. This excludes IV.

## V. One u-tight, one z-tight, one b-tight, a=0

Let d be the u-tight and zeta the z-tight. They are adjacent ties; d has sole A neighbor zeta, sole B neighbor U and marker neighbor p. Since zeta sees no P, T(d)>=2 forces zeta-U and U-p, and T(d)=2. The B neighbors of zeta are U,V. Every B heavy meets one of d,zeta, hence t<=2, excluding t=3 immediately. If t=2, both U,V heavy, so the sole B neighbor of d is heavy and cannot become tight on its flip (the newly tight types are ordinary). The inherited flip bound s<=2b+own+2g_d, with own=1-z=0 and g_d=0, gives s<=2, excluding s=3. This excludes V.

## VI. One a-tight, one u-tight, no z or b, s=t=2

Let d be the a-tight and v the u-tight. They have labels 2,3 and are nonadjacent. Write N(v)={x,Y,p}, x in A, Y in B, p in P; N(d)={w,U,V}, w in A, U,V in B. Minimality under flipping v gives g_v>=a+u+z-b-1=1. The unique B neighbor Y thus becomes tight, and is originally ordinary, one of (0,2,1),(0,3,0),(1,3,0). The two degree-three labels are already occupied by d,v, so Y must have type (1,3,0); in particular Y sees no P. Then T(v)>=2 forces xY,xp, and T(v)=2,T(d)=3. The two B heavies must meet d or v; Y is ordinary, hence U,V are both heavy. T(d)=3 forces UV to be an edge. Every B vertex has c>=2: a c=1 vertex must have i=0,e>=2, be a margin-one heavy with unique A neighbor d, and cannot see either of the other neighbors of d, giving T(d)<=1.

The pair k not containing p must be A-confined. Otherwise its blocker (as above) cannot be strict because labels 2,3 are used. A tied blocker would have sole A neighbor v, thus be x, and exactly the two endpoints of k as P neighbors. But x sees p. Contradiction. Name the confined pair k,l with k confined, and the other pair p,r. Both p and k have A neighbors, so only r,l can lack them. B plus both pairs forces at least one such endpoint. Each no-A endpoint has T>=4, and its P-neighbor edges number at most one (k has no external P neighbors). If it saw no B heavy its T would be <=2. Hence every no-A endpoint sees at least one of U,V.

If there is just one no-A endpoint, or both share a B heavy, remove such a heavy, say U, from B and add d and both pairs. The singleton d sees w,U outside. V sees at least one remaining A neighbor (c(V)>=2) and U outside, all other B singletons retain c>=2 since not adjacent to d. Marked endpoints with an A neighbor are safe since d sees no P; all no-A endpoints see U. Contradiction. The only remaining case is that r and l both lack A neighbors and each sees a different one of U,V, with no common B heavy. There are no B-B neighbor edges at either endpoint, because each sees just one heavy and ordinary neighbors have i=0. A triangle using another P vertex and a B heavy can only use p: k has no B neighbor, and r,l do not share any heavy. Thus each has at most one such triangle and at most one P-P neighbor edge, giving T<=1+1+1=3. Contradiction. This excludes VI.

## Coverage and reproducibility

The exact inherited compact-m2.gz input has Git blob 1c95422fc79e4c44f1b25cb584dd38ed021325d5. The [coverage checker](../sims/check_final_two_marker_agent11.py) reads all records using the existing hash-checking profile decoder, applies the previous regular, z-exchange, single-strict and strict-plus-tied exclusions, and asserts that the remaining 13 rows match precisely the predicates proved above. It is a coverage check, not a new verification of the inherited integer or RUP certificates. Independent review of this analytic proof and the inherited chain is still required.

| h | I | II | III | IV | V | VI | Remaining m=2 |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 17 | 1 | 2 | 1 | 1 | 2 | 1 | 0 |
| 19 | 0 | 1 | 0 | 0 | 2 | 0 | 0 |
| 21 | 0 | 1 | 0 | 0 | 1 | 0 | 0 |
| Total | 1 | 4 | 1 | 1 | 5 | 1 | 0 |

The 650 one-marker profiles are the sole remaining reduced frontier. No original-solution count increment.
