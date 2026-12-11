# Cycle-budget forcing and local parity budgets

Agent 52, 2026-12-11. Author-level companion to [component parity compression](hyperforest-parity-agent52.md). Independent mathematical review and scoped external priority pending; no new original-problem count.

Keep exactly the hypotheses and notation of that theorem: the quadratic part of J consists only of ell loop squares, G is the projected pair-decoration graph with c components and minimum spanning forest weight W, H is the simple hypergraph of transversal higher-support projections, and w_e is the least nonloop label degree for projection e. All edges of H have size at least 3. Labels may overlap arbitrarily, and nontransversal higher supports may occur. Put C(Q)=sum_(e in Q)(|e|-2), L(Q)=sum_(e in Q)w_e, and boundary(Q)=xor of the edges. Then
```
delta(U)=min_Q [C(Q)+|U xor boundary(Q)|].
```
The earlier proof establishes 1<=D=max_U delta(U)<=c, ell<=3d+1, W<=3d, and for every U a delta-optimal Q with C(Q)+L(Q)<=d.

**New results.**

1. If the incidence graph of H is a cactus (each graph edge belongs to at most one simple cycle), then C(H)+L(H)<=2d. Consequently b<=(21d+1)/2, or b<=(15d+1)/2 without pair decorations. This includes arbitrarily many incidence cycles.
2. If H is uniform of rank r>=3 and its intersection graph has maximum degree Delta, then C(H)+L(H)<=(Delta^2+1)d. Consequently 2b<=(3Delta^2+18)d+1 (subtract 6d on the right without pair decorations).
3. Even for nonuniform arbitrary cyclic H, if every connected incidence component contains at most K component vertices (isolated vertices included), then 2b<=(3K+15)d+1. This is a local component bound rather than a bound on the total number c of pair components.
4. For every U, delta(U)<=d+1. If delta(U)<=d, there exists a delta-optimal incidence forest Q with L(Q)<=d-delta(U). At maximal-parity neighbors the latter bound always applies. This is stronger than the original surplus-plus-label inequality when the optimizer has mismatch vertices.

All bounds on b are integer-rounded. We do not claim a universal linear bound for arbitrary cyclic H.

## 1. Cycle rank lower bound and unique forcing

For a nonempty subfamily R of H, let h=|R|, v the number of touched component vertices, M=sum_(e in R)|e|, kappa the number of connected components of its incidence graph after excluding isolated vertices, and beta its cycle rank M-v-h+kappa. The even-degree touched component vertices each consume at least one of the M-v excess incidences above degree one. Consequently
```
|boundary(R)| >= 2v-M = C(R)+2*kappa-2*beta.
```
For a fixed subfamily S, compare its objective at U=boundary(S) with that of Q != S. Set R=S xor Q. The difference is
```
C(Q)-C(S)+|boundary(R)|
  >= 2*C(Q minus S)+2*kappa(R)-2*beta(R).
```
In particular S is the unique optimizer at its own boundary if every nonempty symmetric difference R has beta(R)<=C(R minus S). It then follows from the cost-bounded optimizer theorem that
```
C(S)+L(S)<=d.
```
This uniqueness criterion is valid for nonuniform H, with no restriction on the label monomials.

## 2. Cactus incidence graphs

Color the hyperedge vertices of the bipartite incidence graph red and blue so that every simple cycle contains both colors among its hyperedge vertices. To see existence, use the standard cactus block decomposition: every nontrivial block is a bridge or a simple cycle, and the block-cut graph of each connected component is a tree. Traverse from a root block; a new cycle meets the processed blocks at only its attachment vertex. Its length is at least four, so it contains at least two hyperedge vertices, at most one already colored. Assign both colors on the cycle, respecting that one prescribed color. Bridges and isolated vertices introduce no constraint. This gives a two-coloring of all hyperedges even when cycles share articulation hyperedge vertices.

Let S be either color class. Every cycle of any incidence subgraph on R contains an edge-vertex in R minus S, because the whole graph's cycles are bichromatic. In a cactus the cycle rank is exactly the number of simple cycles: deleting one graph edge per cycle yields a forest without changing the connected components. At a hyperedge vertex e of degree |e|, each such cycle consumes two distinct incident graph edges, and no graph edge occurs in two cycles. Hence that vertex belongs to at most floor(|e|/2)<=|e|-2 cycles. Charging each cycle to one vertex in R minus S gives
```
beta(R)<=sum_(e in R minus S)(|e|-2)=C(R minus S).
```
Section 1 forces each of the two color classes uniquely at its boundary. Add the two individual budgets to obtain C(H)+L(H)<=2d.

## 3. Uniform distance-separated forcing classes

Suppose all hyperedges have the same size r>=3. Let S be any set of hyperedges at mutual distance at least three in their intersection graph (vertices are hyperedges, adjacency means nonempty intersection). Then any two members of S are disjoint, and every hyperedge outside S meets at most one of them.

For Q != S, split R=S xor Q into its connected components in the intersection graph. Different components have disjoint component-vertex supports; therefore their parity-boundary sizes and their surplus differences add. In a connected component R0 let a be the number of edges from S minus Q and f the number from Q minus S. Every mixed component contains at least one of each. Each of its a old edges has an outside neighbor, and each new edge can meet at most one old edge, so f>=a. The cost difference on R0 is
```
(r-2)*(f-a)+|boundary(R0)|.
```
If f>a this is strictly positive. If f=a, every old edge has exactly one new neighbor (and no old neighbor). Since the two supports are distinct and uniform, some vertex of that old edge is not in its new neighbor. No other edge in R0 contains that vertex, so the odd boundary is nonempty. The difference is again strictly positive. A component containing only new edges has positive surplus; one containing only old edges is a single support and gives difference r-(r-2)=2. Thus S is uniquely forced at its boundary, so C(S)+L(S)<=d.

The square of an intersection graph of maximum degree Delta has maximum degree at most Delta^2 (at most Delta direct neighbors and Delta*(Delta-1) further ones). A greedy coloring with Delta^2+1 colors partitions H into distance-separated classes. Sum their budgets. Uniformity here is essential to the equal surplus argument; we do not claim this criterion for arbitrary ranks.

## 4. Local additive budget for disconnected cyclic blocks

Split the component vertex set and H into connected incidence components j, including isolated component vertices. Write c_j for their number of component vertices and H_j for their hyperedges. The deficit objective separates exactly:
```
delta(U)=sum_j delta_j(U_j).
```
Let f_j(U_j) be the minimum C(Q)+L(Q) among delta_j-optimal Q in H_j, and define d_j=max_(U_j) f_j(U_j). Every global optimum is a combination of local optima, since the objective separates, and its secondary cost also separates (L is the sum of minimum label degrees, regardless of label overlap). Choose each U_j maximizing f_j and combine these parities. The earlier global optimizer theorem gives
```
sum_j d_j<=d.
```
Choose a maximum parity U*_j in each local block, and a secondary-cost-minimizing optimizer for each of its c_j one-bit neighbors. Each such neighbor has deficit D_j-1 by the same parity/Lipschitz argument. A chosen optimizer of a neighbor is also optimal at the base U*_j: changing that bit changes its objective by at most one, and the minimum at the base is D_j. Hence the union Q_j of these c_j neighbor optimizers also contains a base optimizer. Its total secondary cost is at most c_j*d_j.

For the global base U*=union U*_j, any one-bit neighbor uses an appropriate local neighbor optimizer in its own block and base optimizers in all others. They lie in Q=union Q_j. If all c_j<=K, then
```
C(Q)+L(Q)<=sum_j c_j*d_j<=K*d.
```
This argument allows arbitrary labels shared across the blocks and no extra disjoint-variable hypothesis. The earlier incidence-forest and cactus budgets can also be applied blockwise with d_j in place of d, since they only use the local parity optimizer bound.

## 5. Improved common witness accounting

For any subfamily Q that contains optimizers for every neighbor of a maximum U*, set M=sum_(e in Q)|e|, C=C(Q), L=L(Q). Use fixed minimum-degree actual generators for the projections in Q and the pair forest F, as in the earlier construction. Let m_v be high-support incidence at an original loop vertex v, and f_v its degree in F.

One can reduce its common capacity: choose a fixed representative root in each pair component for unused units, and set e_v=m_v+f_v off the roots, e_v=m_v+f_v+1 at the roots. Increase each root by at most one more to achieve component parity U*. Then |e|<=M+2(ell-c)+2c=M+2ell. In each neighbor packing only the fixed root is used for a mismatched component. Residual parity is routed on F, requiring at most f_v units at v, and remaining exponents are even. All labels divide their single product lambda of degree W+L. With t=(|e|-D)/2+1, every loop increment enters J^t and no nonloop multiplier alone enters, by the deficit lower bound. Thus J^t:(x^e lambda) is the prime of all loop variables. Transfer gives
```
b <= (|e|+D)/2+W+L-1
  <= (M+2*ell+c)/2+W+L-1
  <= (3/2)*(C+L)+3*ell/2+W-1.
```
Here D<=c<=ell and M<=3C. The known ell<=3d+1 and W<=3d yield, whenever C+L<=K0*d,
```
2b <= (3*K0+15)*d+1.
```
If G has no pair edges, W=0 and the right side is (3*K0+9)*d+1. Apply with K0=2 for cactus incidence graphs, K0=Delta^2+1 for uniform bounded-intersection-degree graphs, or K0=K for disconnected bounded-component-size graphs.

## 6. Saturated-slice budget

Fix component parity U. Take arbitrarily large loop exponents e of parity U and set k=(|e|-delta(U))/2. The exact saturated representation shows the nonloop slice B=(J^k:x^e) intersect T is nonzero. The absolute parity deficit lower bound shows the corresponding slice of J^(k+1) is zero even when all labels are available.

For any power J^n, the loops act nilpotently on the quotient because their squares occur in J. As in the previous slice theorem, local cohomology can be computed over the nonloop ring T, and the quotient decomposes as a finite direct sum over loop exponent vectors a of T/B_a shifted by |a|, where B_a=(J^n:x^a) intersect T. Consequently the zero ideal slice at e of J^(k+1) gives
```
|e| <= reg(J^(k+1))-1 <= 2(k+1)+d-1,
```
for k sufficiently large; the second inequality uses disjoint-linear restriction. Since |e|=2k+delta(U), delta(U)<=d+1.

If B is proper, the nonzero slice T/B in J^k gives
```
|e|+reg(T/B)<=reg(J^k)-1<=2k+d-1,
reg(B)<=d-delta(U).
```
If B is the unit ideal, alpha(B)=0 directly. In either case, when delta(U)<=d, choose a monomial y of least degree in B, of degree <=d-delta(U). A packing of k generators dividing x^e*y has sum of nonloop label degrees at most deg(y). Its deficit must attain the minimum. Omit nontransversal supports, cancel repeated projections and remove incidence cycles as in the earlier proof; each operation preserves optimality and only decreases the sum of label degrees. Replace each remaining projection by its minimum-degree label. This yields a delta-optimal incidence forest Q with L(Q)<=d-delta(U), and of course C(Q)<=delta(U). For U a neighbor of a maximum parity, delta(U)=D-1<=d, so the bound always applies.

In particular, at the smallest possible d=D-1 all maximum-parity neighbors have optimizers using exclusively pure higher transversal supports. This does not by itself bound their common incidence capacities in an arbitrary cyclic hypergraph.

## Evidence and remaining gap

[CycleBudget52.lean](../sims/CycleBudget52.lean) checks seven integer inequalities (cycle rank, forcing, cycle charges, uniform class, common capacities and both cactus bounds), with Lean 4.36.0-rc2 PASS and only standard axioms. The graph coloring, incidence, slice and colon bridges are the analytic proof above. [check_cycle_budget52.py](../sims/check_cycle_budget52.py) enumerates parity objectives on 250 generated incidence cacti and 1250 distance-separated uniform classes, all PASS (seed 5204). These finite checks are diagnostics; the proof is not an extrapolation from them.

The unrestricted cyclic case still needs a common optimizer selection with small total incidence capacity and label degree. In particular neither the cactus nor the bounded local-size hypothesis is automatic. No new original problem is counted.
