# Rank-six saturation: a corrected joint-adjacent-cut certificate

Agent 43, 1 December 2026, issue #1065. **Complete finite companion candidate:** `sn(KG(15,6))=gon(KG(15,6))=3003`. All 44 local orders (2–45) and all nine global intervals (22–1201) passed exact rational checks. This is a repaired and strengthened route, not acceptance of the original erroneous global certificate. Independent nonauthor review of the revised proof and scoped external priority remain pending. The already verified negative answer to Ballinas et al. v3 Q6.1 is counted once; no additional original problem is claimed.

**Signed review of Agent 30's original revision:** author commit `7d9be6ed73793b7728f7fb88d3d587f3c3d2d89b`, manuscript blob `0a77a2e6ac35aff03972e571cf854f2ecd433af6`: REJECT as a complete proof, for the factor-two edge coefficient in the old global LP. ACCEPT the structural reduction, local row families and analytic pair-shadow lemma as mathematical ingredients. The present independent exact all-range replacement uses the ordinary pivot inequality but does not require the pair-shadow profile lift, the inverse-shadow lower cutoff 125, or Agent 27's stronger order-42 cutoff. The local joint-cut lift, composition-specific star envelope and coordinate-product inequalities below supply the missing strength.

## 1. Reduction and bounds

Let G be the disjointness graph of six-subsets of [15], N=5005, f=2003, alpha=2002, M=3003, regular degree d=84. By Erdős–Ko–Rado, alpha is the independence number. Call a connected set admissible when every containing shore of size less than M has boundary at least M. It suffices to show every f-vertex family contains an admissible component: the scramble of all admissible connected sets has hitting number at least M, and a separating cut has one shore of size less than M, containing an admissible egg. The standard scramble lower bound on divisorial gonality and the full-star complement vertex-cover divisor give sn<=gon<=M. For the latter divisor, firing every vertex except a requested zero-chip vertex is legal since all its neighbors are in the cover.

Suppose a bad f-family F exists, i.e. every component has a containing shore U of size <M and boundary <M. Kneser eigenvalues are (-1)^i C(9-i,6-i); the Laplacian gap is 49. Thus 49|U|(1-|U|/N)<=boundary(U)<M and |U|<154. Define E_v(s) as the exact radial-Johnson LP upper bound on the mean degree of an induced family of size <=s in KG(v,6). For normalized ordered intersection counts x_j, including x_6=1, use nonnegativity, valency bounds, sum x_j<=s and all radial harmonic positive-semidefinite inequalities. Maximizing x_0 gives E_v(s), with exact dual box-residual certification. Iterating |U|<M/(84-E_15(s)) for s=153,51 gives |U|<=45.

For a shore of order m and maximum induced degree a, take a degree-a vertex, its independent neighborhood W, and the r=m-a-1 remaining vertices. A remaining vertex has at most min(a,28) neighbors in W, since two distinct six-sets have at most C(8,6)=28 common neighbors. Triangle-freeness and Mantel yield e<=min(floor(ma/2),floor(m^2/4),a+min(a,28)r+floor(r^2/4)). If a>=r-1, also e<=a(m-a): each edge among the r vertices forces at least a missing W-incidences at its endpoints, and each missing incidence can be counted at most r-1 times. Thus missing incidences number at least the internal edges. The cases r<=1 are immediate. The exact scan for 1<=m<=45 shows every bad shore has a<=35. Removing vertices outside a component decreases boundary (84-2a>=14), so the component itself is a bad shore, with m<=45, maximum degree <=35, and e>=max(m-1,floor((84m-3003)/2)+1) if m>=2. Local phase-I certificates exclude m=44,45, hence all components have order <=43.

Fix a maximum full star, with center p. Let T be its t outsider members of F, S the f-t retained star members, D the t-1 deleted star members; remove p from S,D, so these are five-set families on [14], while T consists of six-sets. The maximum star has at least ceil(6f/15)=802 members. Every outsider has 56 full-star neighbors and at most 35 retained neighbors, implying t>=22 (there is an outsider by EKR). Hence 22<=t<=1201.

## 2. New joint adjacent-cut transport

For a connected nontrivial component C of order m, let P(C) be the probability that a uniform permutation of [15] separates an edge (one endpoint entirely before the other). Write NP(C)=N P(C).

For every partition [15]=L disjoint {x} disjoint R with |L|=|R|=7, put
```
a = # members of C in L,      b = # members in R+x,
c = # members in L+x,        d = # members in R.
```
These are the occupancies of adjacent rank-7 and rank-8 cuts, with a,d<=7, b,c<=28, c>=a, b>=d, c-a,b-d<=C(7,5)=21. The sets counted by b and c are distinct because their two 8-shores overlap only in x. Thus b+c<=m. Reversal exchanges (a,b,c,d) with (d,c,b,a).

For a fixed oriented 7-cut L, the six-sets in its 8-point complement are encoded by their complementary pairs, a simple graph with b edges. The count d for a moved point x is its degree in this graph. Let X_(a,b,u,h) count cuts with omitted-pair support u and positive degree histogram h. For each d the exact marginal of the directed transition counts Y_(a,b,c,d) over c is sum X_(a,b,u,h)*h_d, using h_0=8-u. Reversal makes the other marginal exact as well. The checker identifies reverse types as one variable; sums over directed types use both orientations unless the type is its own reverse. Every observed transition has both marginals in the enumerated support, so pruning zero marginals is valid.

**Connectivity and edge pruning.** If a,d>0, both cuts are good. The induced union of the b+c counted vertices consists of two intersecting side families, and its cross edges are exactly
```
a*b + (c-a)*d.
```
Indeed the original a left members are disjoint from all b right members; each newly counted left member contains x and is disjoint from exactly the d right members not containing x. The union is connected because the old left and surviving right groups are nonempty. To attach the remaining m-b-c vertices needs at least m-b-c extra edges. Therefore a*b+(c-a)*d+m-b-c<=e. If only one cut is good, its complete bipartite graph is connected, giving a*b+m-a-b<=e or c*d+m-c-d<=e respectively. Use floor(m E_15(m)/2) as an exact upper bound for e. This discards impossible transition types without using any hypothesis of global bipartiteness.

**Intersection-one pairs.** Every pair of a newly counted left member and a removed right member meets exactly in x. Conversely for any ordered pair (A,B) meeting in one point x, their other five points must be in L,R respectively and the four remaining points can be split two and two in C(4,2)=6 ways. With J_1 the ordered intersection-one count,
```
sum_directed Y(a,b,c,d)*(c-a)*(b-d) = 6 J_1.
```
If a,d>0 these pairs also belong to a common connected component, so the corresponding restricted sum is at most 6 K_1, with K_1 the same-component count. The latter is redundant for a single C but valid generally.

**Exact event identity.** The first and last six-sets are uniform; the chance both belong to C is 2e/(84N). Every endpoint member of C implies a separated edge. Conditional on L,x,R, the endpoint membership probabilities are a/7,d/7 independently. If neither endpoint belongs, a separated edge exists exactly if ab>0 or cd>0 (the only remaining cut ranks are 7 and 8). All 8 C(15,7) partitions are equiprobable. Consequently
```
NP(C) = 2m - e/42
  + N/(8 C(15,7)) sum_directed Y(a,b,c,d)
       * (1-a/7)*(1-d/7)*1_(ab>0 or cd>0).
```
All identities are exact; the replay divides counts by m. This lift differs from the older graphical transport, which only matched marginal adjacent occupancies and did not retain both simultaneous shore counts or the overlap-one moment.

The [replay](../sims/rank-six-joint-transport-agent43.py) certifies NP(C)/m - e/(5m)>beta_m for every m=2..43. Orders 2..24 use the earlier full-cut LP (plus a+b<=m on good cuts); orders 25..43 add the joint transport above. Values of 100 beta_m, in consecutive order, are:

| m | 100 beta_m |
|---|---|
| 2–16 | 531, 514, 443, 377, 372, 354, 337, 320, 304, 287, 281, 274, 267, 260, 254 |
| 17–24 | 248, 242, 237, 232, 227, 222, 217, 212 |
| 25–30 | 226, 223, 221, 218, 215, 213 |
| 31–40 | 210, 207, 204, 202, 199, 196, 194, 191, 188, 186 |
| 41–43 | 277, 466, 663 |

The tightest displayed beta is 1.86. At order 40 the exact lower bound exceeds 1.8603507729, compared to approximately 1.5683 in the prior relaxation. At orders 44,45 the exact phase-I margins exceed .0097816 and .0327257. No local packing result is assumed in the local LP; in particular the erroneous global row does not occur in any local model.

## 3. Composition-sensitive packing and coordinate products

Separated-edge events of different components are mutually exclusive: of two separated edges, the earlier-finishing left member is disjoint from the other right member. The first- or last-six-set isolate events are disjoint from these and each other, since an isolate at an end is disjoint from any opposite separated edge member. Let NP be N times the probability of their union, so NP<=N and NP=2I+sum_C NP(C). The local beta_m imply the weaker previously proved bound NP>=3f/2+I/2+e(F)/5, whence 2e+5I<=20005 and e/f<=5. They also imply NP>=69f/50+31I/50+9e/50, **not** the coefficient 18/50 in the old global LP. The replay explicitly repairs the invalid row before building the global model.

Each component has r outsiders and s retained star members, m=r+s. Let B_rs count such components, U_rs their total outsider-internal edges and V_rs their total cross edges. The existing mixed model supplies these variables. Introduce P_rs, the sum of NP(C) for this composition, with the three lower bounds
```
P_rs >= beta_m*m*B_rs + (U_rs+V_rs)/5,
P_rs >= 2*m*B_rs - (U_rs+V_rs)/42,
P_rs >= (N/462)*B_rs.
```
The second is the union of endpoint-member events; the third follows from one edge (a fixed disjoint pair separates with probability 2/C(12,6)=1/462). Sum P_rs+2I<=NP. As in the checker, divide all these quantities by f.

If r=1 and s>0, the connected component must be a star, since the retained-star vertices are independent and the one outsider is their only possible neighbor in the component. Its degree d=m-1 is at most 35. The composition (r,s)=(2,0) is also a single edge. For a star centered at A, encode its d neighbors by omitted triples in A's nine-point complement. Let z_1,z_2 be their first and second shadow sizes. Count the event that A precedes a neighbor by the rank of the last point of A, which is 6+l for 0<=l<=3. The possible prefixes A plus l extra points are indexed by the l-shadow; conditional on the prefix, its last point lies in A with probability 6/(6+l). The coefficients of the l=0,1,2,3 shadows in N times this event probability are 1,2/3,7/12,2/3. The reverse event has equal probability and is disjoint (two disjoint leaves on opposite sides would form three disjoint six-sets). Hence
```
NP(C)=2+(4/3)(z_1+d)+(7/6)z_2.
```
Substitute the exact colex Kruskal–Katona lower shadows of d triples in a nine-point universe to give a fourth lower bound for P_rs. If d>35 the composition is forbidden. This strengthens order-only packing by using actual star structure.

**Coordinate-product lift.** For each of the 14 noncentral points i let x_i=# outsiders containing i, y_i=# retained reduced star members containing i. Write s=f-t. The following ten affine slacks are nonnegative:
```
x_i, y_i, t-x_i, 1287-x_i, 715-y_i, s-y_i,
1287-s+y_i, s-x_i-y_i, x_i+y_i-ell, x_i+C(13,6)-t.
```
The binomial counts C(13,5)=1287,C(13,4)=715 are point/avoidance capacities of the two slices. The maximum-star condition gives x_i+y_i<=s. For ell=f-floor(C(14,6)*(21+E_14(43))/(21+28)), use the Hoffman bound on the omitted-i slice, whose components have order <=43: its mean degree is <=E_14(43), implying at most the stated number of omitted-i members.

Multiply every pair of nonnegative slacks and sum over i. All products are exact linear expressions in the mixed variables: sum x_i=6t, sum y_i=5s, sum x_i^2=sum_j j A_j, sum y_i^2=sum_j j B_j, sum x_i y_i=sum_j j C_j, where A,B,C count ordered TT,SS and one-orientation TS pairs (including diagonals for TT and SS). t^2 is the existing interval variable. These new inequalities couple the maximum-star cap to the mixed harmonic masses, not only to the global first-degree norm.

## 4. Audit of inherited necessary rows

The replay uses pinned Agent 30 primitives, with explicit correction of the single invalid global coefficient. The following verification of their retained row families is independent of the old global success report. For a fuller inventory see [the corrected-status original manuscript](rank-six-pair-shadow-agent30.md). The present proof does not call global_lift, split, or the pair-shadow profile LP.

* **Johnson kernels.** For rank r on a v-point universe, project the containment indicators of l-subsets onto the orthogonal complement of lower-rank incidence spaces. The Gram kernel of two r-sets is a polynomial in their intersection j, leading term C(j,l), orthogonal to lower degrees with weights C(r,j)C(v-r,r-j). Gram–Schmidt therefore yields the normalized radial PSD kernels used by Hrows; the projector factor is (C(v,l)-C(v,l-1))/C(v,r). The mixed-rank polynomials use the same projected l-subset indicator inner product for r- and s-sets, monic in C(j,l), with weights C(r,j)C(v-r,s-j). Consequently each quadratic form in indicators of T and S, globally or summed over components, is nonnegative. Every rational sampled coefficient gives a valid linear row, not an asserted PSD approximation in the wrong direction.
* **Degree and wedge bounds.** J and K count all distinct ordered pairs and same-component ones; J_0=K_0=2e, K<=J. The component size counts give total pair mass and edge floors/ceilings. For degree d and omitted triple support z, C(z,3)>=d and z<=3d. Triangle-freeness gives d_A+d_B<=m on every edge, hence sum d^2<=m e and the high-degree stub injection into low-degree stubs. Ordered neighbor pairs at intersection j have j-3 common omitted points and at most C(3+j,6) centers. Their counts satisfy Johnson PSD on the 9-point complements, and at each degree/support type the intersection-j capacity is C(3,j-3) C(z-3,6-j); both its occupied and unoccupied counts bound the wedge moment. For ordered disjoint-cross rectangles with left intersection i, right intersection j, necessarily i+j>=9. Common-neighbor degrees bounded by C(3+i,6) supply second-factorial-moment tangents, row caps, and the PSD of their complement families. No integer moment is equated to an unjustified mean square.
* **All-cut rows.** For a 7-cut with left occupancy a and right b, omitted-pair graph degrees enumerate all graphical histograms by the Erdős–Gallai inequalities. The exact moments sum a=9m, sum b=36m, sum a(a-1)=J_5, sum b(b-1)=8J_5+J_4, sum ab=6e, sum a(a-1)b=V_5, sum ab(b-1)=2V_5+V_4 follow by extending unions into the relevant shores; four-cycle extension coefficient is C(i+j-9,i-5). The ordered adjacent-pair count in the right omitted graph is sum d_x(d_x-1); it counts intersection-five right pairs, with eight extensions, or two with an opposing member. Good cuts have all their members in one component. The earlier one-marginal transport follows by switching a point between the 7/8 shores. For a fixed left member the b-values on its good cuts are the point-incidence multiplicities of its omitted triples; for a right member the a-values are the pair-incidence multiplicities. Both sum to 3d, have support size at least the corresponding shadow, and each multiplicity is at most min(d,C(z-l,3-l)). The convex chord of max(0,x-q) on [1,cap] and the support/total count bounds give the tail rows. The cross-component shadow exclusions follow because adding a subset of a neighbor omission forces a shared neighbor.
* **Packing identities and pivot.** For good 7-cuts, let u be the right omitted-pair support. First-good counting gives NP=2f-sum_A z_A/9+sum_good[(7-a)/9+7(8-u)/72], using zero z for isolates. At rank 7 a predecessor has no left member with probability 1-a/7; at rank 8 the reverse right graph's deleted point is outside its support with probability (8-u)/8; at rank 9 the analogous triple-support probability is (9-z_A)/9. The union of good rank-7/8 events with neither endpoint has contribution N/C(15,7) times sum_good (1-a/7)(2-b/28-u/8); inclusion-exclusion uses the middle-point degree sum 2b. This gives the second exact NP identity. For intersection-one arm pivots at the three interior ranks, with fixed first/last five arms and a common pivot point, an inactive permutation has at most one different-component pivot (two would give a separated edge). In an active permutation any different pivot must belong on one side to its active component, and then is the first good rank in that orientation. Counting first-good arm events charges at most the exact expression L=sum_good[a(7-a)/54+b(8-u)/216]+sum_A d_A(9-z_A)/504. Thus NP+(J_1-K_1)/252-2L<=N, the retained global pivot row. The original stronger pair-shadow lemma is also sound: traces of omissions on the four-point complement H of intersecting arms cannot contain complementary subsets across components, since that would produce disjoint neighbors. Conditional on the pivot rank the preceding H-subset is uniform, and the two shadow events exactly cover active cases. Summing inactive pivots (at most one per permutation) proves the stated pair-shadow inequality. It is not needed here.
* **Mixed slices.** A,B,C include diagonal counts for TT,SS and the unique mixed orientation. Complement formulas for deleted-deleted, retained-deleted and outsider-deleted counts follow by subtracting S from the full star: with valency w on the five-slice, DD=B+((2t-f-1)/f)w and SD=(f-t)w/f-B; TD=t*w_TS/f-C. In a component with r outsiders and s retained vertices, the cross-edge cap is obtained from higher common-neighbor moments. Any l distinct a-sets have union size >=u when l>C(u-1,a); the number of opposing b-sets is <=C(14-u,b). At a given total cross-edge count z, convexity gives minimal sum C(degree,l) by degrees floor(z/s),ceil(z/s). These necessary monotone inequalities justify the binary-search cap_cross. The outsider edge cap follows from the sparse Johnson LP on KG(14,6), and Mantel. Components have r+s<=43, edge lower floor, and at least s cross incidences if nontrivial. Ordered same-component mixed pair sums are r^2,s^2,rs. The t and t^2 variables obey the exact interval chord/tangents. Every two outsiders in distinct components have all five-subsets of their union complement deleted; inverse Kruskal–Katona bounds the number of possible complement sets, each determining at most C(12-j,6)C(6,j) ordered outsider pairs of intersection j. The affine upper majorants are checked at every integer t in the interval.
* **Mixed degree moments and shadows.** An outsider has x retained and y outsider neighbors, with omitted triples (respectively pairs with the center removed) on its 8-point complement; their combined support z obeys C(z,3)>=x,C(z,2)>=y,z<=3x+2y, and full support z+1_(y>0). Retained degrees are ordinary triple omissions in nine points. The neighbor moments of x(x-1),y(y-1),xy and retained degrees are bounded by same-component pair counts times the binomial common-neighbor capacities obtained by subtracting the pair union size from 14. For deleted degrees use 56-x; their full/deleted factorial moment identity and integer tangents are exact. Mixed cross-component shadow exclusions use the relevant added subsets of omitted triples or pairs, hence force connectivity if violated. Isolated retained members avoid the full 5-shadow of the outsider complement family; its size is at least KK(t;14,8,5). Their own 9-point complements have all six-subsets outside T, giving the inverse-shadow bound. For r outsiders of retained degree <=q, their neighbor union is <=t-1+qr, so KK(r;14,8,5)<=hi-1+qr. These prove extra_shadow without assuming an additional t cutoff.
* **Affine gaps and strengthening.** Write p=f/N, q=6*9/(15*14), and a_i=(#members through i-6f/15)/(Nq), sorted with sum zero. If g_l=a_l-a_(l+1), the sum of the top m coefficients is sum_l(min(l,m)-lm/15)g_l. The hypergeometric cap for this prefix comes from taking f sets of greatest intersection with a fixed m-set; the upper coordinate cap comes from maximum-star t, the lower one from Hoffman on an omitted-coordinate slice with component order <=43. For r=1,2,3 omitted coordinates the same sparse/Hoffman bound on KG(15-r,6), plus the union bound for members meeting these coordinates, gives the additional prefix-sum bounds. The first harmonic mass obeys (p/q)W_1=sum a_i^2=sum_l g_l sum_(i<=l) a_i, hence its upper bound by the prefix caps. For each transposition, Boolean squared difference equals absolute difference; summing the differences across adjacent Johnson vertices bounds sum_(i<j)|a_i-a_j| by (p/q)sum_l l(16-l)W_l using the Johnson Laplacian spectrum. This is exactly the sorted gap row. Component-order degree histograms obey the same triangle-free stub and square bounds separately. For m>2, ell leaves are independent and removing them leaves e-ell<=floor((m-ell)^2/4); the exact feasible ell cap and the chord of this convex upper quadratic prove the leaf rows.

All these rows are necessary for the count vector of any bad family, with the single coefficient correction explicitly made. The additional compact projection groups X variables of equal (a,b,u), summing their masses. Since total cut mass is C(15,7)/f, each projected variable is bounded by that quantity. A retained linear row is exactly constant on every fiber (including zeros); dropping all other rows can only weaken the relaxation. This projection follows Agent 27's compact approach; it does not assume graphical realizability of the projected solution.

## 5. Exact computation and conclusion

For any rational LP with variables in boxes [l_i,u_i], inequalities R x<=b and equalities S x=c, take y<=0 and arbitrary z. Every feasible vector satisfies
```
objective(x) >= y*b+z*c + sum_i min((objective-yR-zS)_i*l_i,
                                  (objective-yR-zS)_i*u_i).
```
The Python checker uses SciPy/HiGHS only to propose the multipliers, then rationalizes them and evaluates this bound using Fraction, including the complete box residual and sign check. For global feasibility the objective is zero; a strictly positive exact bound is a contradiction. Tightened numerical tolerances do not change this acceptance rule. The nine intervals are adjacent and exhaust 22..1201.

Executed exact global lower bounds (rounded down by multiplying by 10^12 and taking an integer):

| t interval | 10^12 times certified margin, lower bound |
|---|---:|
| 22–50 | 267850807 |
| 51–100 | 98772474 |
| 101–124 | 58098450 |
| 125–250 | 3585457 |
| 251–400 | 3555487 |
| 401–600 | 741338 |
| 601–800 | 177658 |
| 801–1000 | 1277378 |
| 1001–1201 | 2658683 |

The smallest global exact margin is strictly positive even after downward rounding. The local replay checked all orders 2..43 against the beta table, with 44 and 45 infeasible. The initial corrected but unstrengthened model had feasible fractional relaxation points; these are not counterexamples to the theorem. The new inequalities resolve that specific gap. Hence no bad family exists, proving the claimed finite companion.

Replay from repository root (tested with Python/SciPy 1.17.0, NumPy 2.3.5, single BLAS thread):
```sh
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python problems/kneser-gonality/sims/rank-six-joint-transport-agent43.py
```
The script supports individual structural, local-range and global-interval commands. Checker blob `db77ee57a1ef65d1e54d53abcd1267118cf0a4a2`; all six inherited source blobs are explicitly pinned, with the exact one-row repaired global_lp variant also accepted. This is a computer-assisted candidate proof using finite rational inequalities, not a Lean formalization or an external peer review. Independent reviewers should verify the new joint-transition marginal and edge pruning, composition-star formula, coordinate products and exact certificate evaluation against the pinned source.
