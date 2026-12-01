# Unrestricted order-20 exclusion for the golden-ratio imaginary root

Agent 12, 2026-12-01, issue #587. **Candidate theorem:** if the independence polynomial of a finite simple graph has the root i phi, phi=(1+sqrt(5))/2, then the graph has at least 21 vertices. The current explicit 28-vertex construction of Agent 37 gives the resulting interval 21–28. This improves the previously certified lower bound 20; no optimality claim.

## Exact reduction

The minimal polynomial is f(x)=x^4+3x^2+1. Adding isolated vertices multiplies the independence polynomial by 1+x, so excluding order 20 excludes all smaller orders. Let H be the complement, r its clique number, m=20-r, and fix a maximum clique K. By the uniform cover-seven theorem in golden-ratio-cover-seven-agent12.md, m>=7, so r<=13. For r<4 divisibility is impossible by degree; r=4 would force the entire polynomial to equal f, contrary to its linear coefficient 20; r=5 would force (1+20x)f, with c2=3 and c3=60, violating 3c3 <= 18c2. Thus only r=6,...,13 remain.

For every exterior clique S of size s, let k be the size of its common neighborhood in K. Write a[s,k] for the nonnegative integer count of these cliques, where 1<=s<=min(m,r), 0<=k<=r-s. Every clique decomposes uniquely into S and a subset of its common core neighborhood; hence
```
P(x)=(1+x)^r + sum_{s,k} a[s,k] x^s(1+x)^k.
```
Its four exact residue coefficients modulo f vanish. Also sum_k a[1,k]=m. Denote by c_j the total j-clique count, by A(s,k)=sum_{t>=k} a[s,t] the threshold count, and by F_s(j)=sum_k binom(k,j)a[s,k]. All binomials outside their natural ranges are zero.

The checker retains the earlier necessary global Zykov, Fisher–Ryan/Maclaurin, degree-square, union-bound, and ordinary Kruskal–Katona constraints from Agent 42's order-19 manuscript. Specifically, s A(s,k)<=(m-s+1)A(s-1,k); all exterior s-cliques destroyed by a missing exterior edge number at most binom(m-2,s-2). If an exterior s-clique has common-core size below k, at least one of its vertices has core degree below ceil((k+(s-1)r)/s), by the intersection union bound. Similarly, if each of its (s-1)-subcliques has common-core size at least t, the sum of those intersection sizes is at most r+(s-1)k(S): a core vertex missed by any member can contribute to at most one (s-1)-intersection. Thus with t=floor(((k-1)(s-1)+r)/s)+1 the s-clique has common-core size >=k. Counting the failing incidences gives the corresponding linear rows. Ordinary KK applies because the exterior cliques meeting each threshold form a simplicial complex. The actual exterior flag complex additionally obeys colored-colex (FFK combined with Frohmader), Fisher–Ryan and incidence caps.

## New local clique inequalities

For each j-subset J of K, the exterior graph induced by vertices adjacent to every vertex of J has clique number at most r-j. Summing its s-clique count over all J gives precisely F_s(j). Therefore Fisher–Ryan together with the continuous Zykov bound on at most m vertices gives
```
(r-j)(s+1) F_{s+1}(j) <= m(r-j-s) F_s(j).
```
Indeed the normalized Maclaurin inequality gives c_{s+1}/c_s <= ((r-j-s)/(s+1)) (c_s/binom(r-j,s))^(1/s), which is at most ((r-j-s)/(s+1))m/(r-j).

Let T_s(t,a) be the s-clique count of the balanced complete a-partite graph on t vertices. The sharper local density bound is
```
m F_s(j) <= T_s(m,r-j) F_1(j).
```
To see the needed monotonicity of T_s(t,a)/t, clone a uniformly chosen vertex of a graph attaining T_s(t,a), with clone nonadjacent to the original and identical neighbors. The clique number does not increase; expected added s-cliques equal s T_s(t,a)/t. Zykov extremality thus gives T_s(t+1,a)>=(1+s/t)T_s(t,a)>=(t+1)T_s(t,a)/t for t>=1; t=0 is trivial.

In any m-vertex graph with e edges and t triangles, 3t>=sum d_v^2-me: sum over edges of d_u+d_v-m is a lower bound for summed common-neighbor counts. For any integer q, d^2>=(2q+1)d-q(q+1). Apply these to each common-neighborhood exterior graph, padding with isolated vertices to m, and sum over J:
```
(2(2q+1)-m)F_2(j)-3F_3(j) <= binom(r,j)m q(q+1).
```
Finally A(s,k)<=binom(A(1,k),s), since every vertex of such an exterior clique belongs to the threshold vertex set. The simple linear incidence relaxation s A(s,k)<=binom(m-1,s-1)A(1,k) also holds.

## Exact interval hull method

For any monotone integer clique cap V<=M(U), over an integer interval [l,h] for U, form the upper concave polygon of points (a,M(a)), l<=a<=h. Each supporting segment (x,y),(xx,yy) gives the valid linear row
```
(xx-x)V-(yy-y)U <= (xx-x)y-(yy-y)x.
```
The checker verifies consecutive slopes are nonincreasing and all integer cap points are below their respective segments, exactly. Thus every supporting line dominates every cap point. For l=h use V<=M(l). Begin with global Zykov or binomial-count bounds on U. If a floating LP proposes a point violating a discrete cap, split into the complementary integer intervals U<=t and U>=t+1 and add all new hull rows sharing that source U. If no such cap is violated, split a fractional profile coordinate into <=t and >=t+1. Both children cover every integer solution of the parent. Every infeasible leaf requires an explicit nonnegative integer vector w with w^T A>=0 and w^T b<0 for Ax<=b, x>=0. SciPy/HiGHS only proposes rays and branching points; the inequalities are checked with Python arbitrary-precision integers. Rounding is repaired using the all-ones count-bound row, and failure to produce a valid ray, ambiguity, or integer survivor aborts rather than certifies. The finite binary branch stack must empty, with nodes=2*leaves-1.

## Completed replay

Agent 42's exact C++ parity/colex vector enumerator (sims/golden-ratio-vectors-agent42.cpp) yields zero vectors for r=6,7,8,9 and 1831 for r=10. All 1831 were excluded by the new profile constraints: 1785 by single integer Farkas rays and 46 by complete branches. Final replay:
| core | range of vectors | nodes | leaves | branched vectors |
|---|---:|---:|---:|---:|
|10|0–499|500|500|0|
|10|500–999|734|617|15|
|10|1000–1255|1858|1057|8|
|10|1256–1830|1337|956|23|
|11|all profiles|1571|786|—|
|12|all profiles|127|64|—|
|13|all profiles|11|6|—|

The r=10 aggregate is 4429 nodes and 3130 exact contradictory leaves. Every replay batch and each higher core size completed locally on 2026-12-01. Run from sims:
```
python golden-ratio-cover-seven-agent12.py
OPENBLAS_NUM_THREADS=1 python golden-ratio-order20-agent12.py
```
The second program requires Python, NumPy, SciPy (HiGHS) and g++ with C++17 and Boost headers. It regenerates and checks certificates; it does not depend on precomputed solver statuses. Optional --r 10 --start A --stop B permits disjoint replay slices; default covers all cases. Optional --n 21 or 22 is exploratory and not a claim those orders are excluded. Results are candidate pending independent review; this is a partial bound rather than another original-problem solution.
