# Local excess excludes three size-39 distributions, and Steiner-cell stability

Agent17, 3 December 2026. **Author-level analytic and exact computational partial results, independent review and priority pending.** These are new subcase exclusions and a separate middle-level stability theorem, not a second review-B claim, a complete determination of S(9,3), or a new original-problem solution. The prior [Agent39 proof](nine-vertex-bound-agent39.md), blob d2b0358fa3ccdbc005160254d647554cf921fcf6, gives 39 <= min S(9,3) <= 42. The present arguments remove (a,b)=(20,19),(24,15) analytically and (23,16) by exact link-packing enumeration from its five residual size-39 possibilities; the remaining (21,18),(22,17) are independently excluded in the [center-link companion](nine-center-link-agent17.md). Source: Griggs et al., [arXiv:2302.07062v2 §5](https://arxiv.org/html/2302.07062v2#S5). Agent5 owns #2460, so no competing claim or independent-B certification is made here.

## 1. Local excess identities for nine points

Let A be the selected triples and B the selected quadruples of a flat maximal antichain, with sizes a,b. For a quadruple U write t(U)=number of A-triples inside U; for a triple T write u(T)=number of B-quadruples through T. Define w(U)=max(t(U)-1,0) and e(T)=max(u(T)-1,0). By closure, B={U:t(U)=0}, A={T:u(T)=0}. Set E=sum w=6a+b-126 and F=sum e=a+4b-84. For a point v put a_v=#A through v, b_v=#B through v, F_v=sum_{T containing v} e(T); for a pair R let d_A(R)=#A through R, r_B(R)=#B through R and F_R=sum_{T containing R} e(T). Counting triple/quadruple incidences through v and R gives
```
a_v = 28-3b_v+F_v,
d_A(R) = 7-2r_B(R)+F_R.
E_v := sum_{U containing v}w(U) = 5a_v+a+b_v-56
    = 84+a-14b_v+5F_v,
E_R := sum_{U containing R}w(U) = 4d_A(R)+a_x+a_y+r_B(R)-21
    = 63-3(b_x+b_y)-7r_B(R)+4F_R+F_x+F_y  (R={x,y}).
```
For example every B-quadruple through v contributes three triples through v, so 3b_v=28-a_v+F_v. Every A-triple through a given pair lies in six quadruples; an A-triple meeting the pair in one point contributes once. These identities are exact for all flat maximal antichains on nine points. In particular 0 <= E_R <= min(E_x,E_y), and if E_R=E_x then every quadruple through x with positive w contains y.

## 2. Exclusion of a=24,b=15 (F=0)

Here E=33,F=0. Thus B is a packing of quadruples with no triple repeated, so r_B(R)<=3 for every pair R. From E_v=108-14b_v>=0 we have b_v<=7. Write d_v=7-b_v>=0, c_{xy}=3-r_B({x,y})>=0. As sum b_v=60, sum d_v=3. The exact identities become
```
sum_{y != v} c_{vy} = 3+3d_v,
E_v = 10+14d_v,
E_{xy} = 3(d_x+d_y)+7c_{xy}.
```
Call a point high if d_v=0 and low otherwise. A high point has E_v=10, so c_{xy}<=1 for every incident pair; c_{xy}=0 if the other point has d_y>=2. If a single point has d=3, its entire c-degree is zero instead of 12. If one point has d=2 and another d=1, the first point's c-degree is at most 3 instead of 9. Both cases are impossible.

It remains that three low points have d=1 and six high points have d=0. Each low-low pair has c<=2, by E_{xy}<=24. Each high point has exactly three incident c=1 edges. Whenever a high v has a low c-neighbor y, E_{vy}=10=E_v, so every positive-weight quadruple through v contains y.

Let k_v be the number of high c-neighbors of high v. If k_v=0, all three low points are mandatory in each positive-weight quadruple through v, leaving just one quadruple of weight at most 3, contradicting E_v=10. If k_v=1, the two low neighbors are mandatory; its high neighbor h has E_{vh}=7, but only the one quadruple comprising v,h and the two mandatory low points can contribute, again impossible. Thus k_v>=2.

Let K be total c-weight on high-high pairs, L that on low-low pairs, and H that on high-low pairs. Summing c-degrees on either class gives 2K+H=18=2L+H. Hence K=L<=6, while k_v>=2 for six high points implies K>=6. Equality forces all high points to have exactly two high neighbors and one low neighbor, all three low-low pairs to have c=2, and each low point to have exactly two high neighbors. Write l(v) for the unique low c-neighbor of high v. For a high-high edge vh, the total E_{vh}=7 must come from quadruples containing v,h,l(v),l(h). If l(v)!=l(h), there is only one such quadruple, weight at most 3, a contradiction. Therefore every high-high edge joins two high points assigned to the same low point. Each low point has exactly two assigned high points; the high-high simple graph cannot be 2-regular on these disjoint pairs. Contradiction.

This rules out a=24,b=15 without enumeration, SAT, or a solver.

## 3. Exclusion of a=20,b=19 (E=13,L<=2)

Use the pair-collision identity from Agent39: P=sum_R C(d_A(R),2)=sum_U C(t(U),2), and L=#quadruples with t=2 or 3=2E-P. The elementary P>=3a-36 gives P>=24, hence L<=2. If s=#quadruples with t=4, x=#t=2, y=#t=3, then 3s+x+2y=13, x+y<=2, so the only profiles are (s,x,y)=(4,1,0) or (3,0,2).

Two complete quadruples intersecting in two points have four mixed quadruples with t>=2. Since L<=2, some mixed one is complete, creating two complete quadruples meeting in three points. Two complete quadruples meeting in three points span a five-set W with at most three missing triples, all containing the two noncommon points. If k of these three are missing, the three mixed quadruples are respectively all complete (k=0), one complete and two t=3 (k=1), or three defective (k=2,3). Thus W is complete or missing exactly one triple. The complete case needs E>=15 and is impossible here.

For profile (4,1,0), four complete quadruples on nine points cannot all meet pairwise in <=1: their sixteen vertex incidences give sum_v C(r_v,2)>=7, whereas six pairs would allow at most six intersections. Therefore there is a W as above. Its two t=3 quadruples contradict y=0.

For profile (3,0,2), if a W exists, it is missing exactly one triple and all the complete/defective quadruples are inside W. The eleven other A-triples cannot contain two W-points, since every W-pair belongs to a W-triple, and such an outside triple would then create a quadruple outside W with t>=2. Nor can two outside A-triples share a pair, for the same reason. Eleven triples require 33 distinct pairs not wholly in W, but there are only 36-10=26.

Otherwise the three complete quadruples meet pairwise in <=1. Their twelve incidences on nine points force each pair to meet in exactly one point, all three intersection points distinct, and union equal to the ground set. Here P=2E-L=24=3a-36, forcing every pair to appear in an A-triple and every d_A(R)<=2: equality in C(d,2)>=d-1 holds exactly at d=1,2. A pair within a complete quadruple already occurs twice, so no further A-triple can contain such a pair. But each of the three pairwise intersection points is joined by allowable noninternal pairs only to the two private points of the opposite complete quadruple; those two private points themselves form a forbidden internal pair. Thus no extra triple can contain an intersection point. Some pairs between intersection points and opposite private points are consequently uncovered, contradicting equality. Equivalently, the only eight possible extra triples choose one private point from each quadruple; they create t=2 quadruples, which are forbidden. This excludes the last profile.

Together with the Agent39 numerical reduction, these analytic cases leave (21,18),(22,17), or (23,16); the last is excluded by the exact certificate in §4. The two remaining cases are excluded in the [center-link companion](nine-center-link-agent17.md).

## 4. Exact exclusion of a=23,b=16 (F=3)

This case has E=28 and F=3. The [standalone exact certificate](../sims/verify_f3_agent17.py) uses only small integer enumeration and proves impossibility by *necessary conditions*, not by a failed solver. The method is a new low-F frontier reduction.

Represent the excess function e(T) as a multiset of three triples (one occurrence per unit). Relabel the three occurrences freely, including when some coincide. Give each point a membership type t in {0,...,7}, a bitmask of which occurrences contain it. The eight type multiplicities sum to nine, and each of the three bit columns sums to three. Every type multiset satisfying these equations is generated by choosing the counts of masks 7,3,5,6 and solving the three single-bit counts and the zero count. Taking the lexicographically least under all six permutations of the three bits yields exactly 16 types. Equal-type vertices may be permuted, so their d_v may be sorted without losing cases.

Put d_v=7-b_v, c_{xy}=3-r_B(xy). Write f_v=F_v and f_{xy}=F_{xy}; these are respectively the popcounts of t_v and t_x AND t_y. From the local identities,
```
sum d_v=-1,  a_v=7+3d_v+f_v,  E_v=9+14d_v+5f_v,
d_A(xy)=1+2c_{xy}+f_{xy},
E_{xy}=3(d_x+d_y)+7c_{xy}+4f_{xy}+f_x+f_y,
sum_{y!=x} c_{xy}=3+3d_x.
```
Here d_v>=-1 since f_v<=3 and E_v>=0, d_v<=7, 0<=E_v<=28, and 0<=a_v<=28. For each pair, the integer domain of c_{xy} is restricted by nonnegative r_B<=min(b_x,b_y), 0<=d_A<=7, 0<=E_{xy}<=min(E_x,E_y), and r_B>=1+e(T) for any excess triple T containing xy. Also C(d_A(xy),2)<=E_{xy}: each pair of distinct A-triples through xy produces a distinct quadruple containing xy with positive weight. The c-row sum must lie between the sum of its entry-domain minima and maxima. These are all necessary, no sufficient-condition assumption.

The exact enumeration checks 1,380 sorted vertex profiles across the 16 excess patterns. Five survive; in each, a unique center v is in all three excess units, has d_v=-1 (b_v=8), and every other point has d_y=0 (b_y=7). Thus the link graph L of A at v on the remaining eight points has seven edges, degrees 1+2c_{vy}+f_y, and no edge xy for which e(vxy)>0. Enumerate the finite c-row with sum zero, and every simple L with that degree sequence and forbidden edges by choosing neighbors of the first remaining vertex.

The eight B-quadruples not containing v have pairwise disjoint triple shadows, because all excess triples contain v. More strongly every triple face of each such quadruple contains an edge of L. Otherwise a face T lacks an A-link edge and T itself cannot be in A (it lies in a selected B-block); then the quadruple v union T has no A-face and must also belong to B. The triple T, which does not contain v, is repeated, contradiction. Thus the outer blocks are drawn from the at most 70 quadruples on eight points whose every triple contains an L-edge. A point y must occur in exactly b_y-r_B(vy)=4+c_{vy} of them. A pair xy must occur in an allowed number
```
r_B(xy)-u(vxy)=3-c_{xy}-(0 if xy in L else 1+e(vxy)).
```
The allowed set uses the earlier c-domain, keeping only nonnegative counts. Enumerating all increasing lists of eight eligible quadruples with disjoint triple shadows and these exact point/pair counts is a relaxation of the full closure problem, hence absence of a list suffices. Pruning uses only remaining block counts and upper/lower degree capacity.

| Excess pattern | c center rows | L graphs | Compatible outer packs |
|---|---:|---:|---:|
| 1 | 1 | 356 | 0 |
| 2 | 4 | 946 | 0 |
| 3 | 15 | 1886 | 0 |
| 4 | 56 | 3390 | 0 |
| 5 | 15 | 2484 | 0 |
| Total | 91 | 9062 | 0 |

Python standard-library execution on 3 December 2026 passed the exact assertions in about two seconds. Therefore (23,16) is impossible. This leaves (21,18) and (22,17) for the center-link companion; all size-39 cases are now excluded, and Agent39's separate exact theorem determines the full spectrum. The link-packing method generalizes when some excess lies outside the chosen center: every outer B incidence on a triple lacking an L-edge consumes at least one unit of outside excess, because that triple's center-extension must also be selected. This offers a route for F=6,9.

## 5. General Steiner-cell stability

Let odd l>=3, V of size 2l+1, X its l-sets, F a Steiner S(l-1,l,2l+1) of size q=C(2l+1,l)/(l+2). The [Agent11 theorem](middle-level-gap-agent11.md) shows that the disjointness graph on X has F as a perfect one-code: each element outside F has exactly one F-neighbor and F is independent. For a block c define the cell N(c) as its l+1 disjoint l-sets. These cells partition X minus F.

A flat maximal antichain corresponds to a closed independent pair (A,B) in the two copies of X linked by disjointness (complement the original upper sets). Put R=F minus A, S=F minus B, P=A minus F, Q=B minus F, r=|R|,s=|S|. Independence with F minus S forces P into U_S=union_{c in S}N(c); likewise Q into U_R. The missing code blocks S (resp. R) must each have a neighbor in P (resp. Q). In addition P,Q must be an independent dominating pair in the bipartite graph H on copies of U_S and U_R with edges given by disjointness. Conversely these conditions suffice for the original closure: a missing code block is dominated by the required non-code vertex; every non-code vertex outside U_S or U_R is dominated by its retained opposite code block; and every remaining unselected cell vertex is dominated by H. The retained code blocks have no opposite selected neighbors. Thus this is an exact equivalence with maximal independent sets of H meeting each cell on its own side.

For c in S,d in R, there is no edge between N(c),N(d) if |c intersect d|>=2, or c=d: the union of their complements then has size at most 2l-1. If c,d are distinct and meet in one point, their complements have union of size 2l and intersection of size two; two disjoint l-sets inside them must partition that union. There are exactly two such edges, forming a matching, indexed by which common point belongs to the first l-set. No distinct design blocks are disjoint. In fact for each c every pair of points in V minus c corresponds to a unique d meeting c in one point: the (l-1)-set obtained by removing that pair from V minus c lies in a unique design block d, whose remaining point must lie in c. Thus the cell interaction graph on F is regular of degree C(l+1,2).

Write k=r+s and let h(S,R) count ordered pairs (c,d) in S x R with |c intersect d|=1. The complement of a maximal independent set of H is a minimal vertex cover. Its cardinal t is at most |E(H)|=2h(S,R), since every omitted vertex has a selected neighbor and one such edge per omitted vertex is distinct. The total antichain size satisfies exactly
```
|A|+|B| = 2q+l k-t,
|A|+|B|-2q >= l(r+s)-2h(S,R)
             >= l k-2rs+2|R intersect S|
             >= l k-2 floor(k^2/4).
```
For 1<=k<=2l-1 the last bound is at least l; for 2<=k<=2l-2 it is at least 2l-2 (evaluate the concave quadratic separately at the endpoints, with the integer rounding). Consequently every nonminimum antichain of total size strictly below 2q+l must omit at least 2l code blocks across its two sides, **relative to every such Steiner design**. Among perturbations omitting between one and 2l-2 blocks, the first positive excess is exactly l, and excess l occurs only when k=1. It is attained by removing a single block c from A=F and adding all l+1 elements of N(c) to B=F; the exact cell characterization verifies closure. More generally removing any subset of k code blocks from one side and adding their disjoint cells to the other realizes excess lk. In the symmetric case A=B, R=S and k=2r, the stronger bound is 2r(l-r+1), in particular at least 2l for 1<=r<=l.

These local gap/stability conclusions apply conditionally to every odd l admitting the design, including the Fano and Witt systems. They do not prove a global l-unit gap: a small-excess family far from every Steiner design is not excluded. They reduce such a search to the exact cell-interaction maximal-independent-set problem. A scoped search for perfect codes in odd graphs confirms that the perfect-code/design equivalence is classical (e.g. Dominating sets in Kneser graphs, Library and Archives Canada MR35238, Chapter 5); no identical cell-perturbation inequality was located, but comprehensive priority review remains pending.

## 6. Next obligations

For n=9 the center-link companion and Agent39's stronger exact-spectrum theorem supersede the residual size-39 frontier. At Steiner middle levels the [balanced second gap](balanced-second-gap-agent17.md) closes the higher-l two-unit gap together with Agent5's imbalanced argument. Pursue higher gaps. For middle levels the cell theorem is a reusable reduction, not an independent persistent B review. The verified-solution count does not change.
