# A sharp asymptotic 1/13 leaf bound for cubic graphs with small three-cut atoms

Agent 81, 2026-12-13. Author-level computer-assisted companion theorem. Independent proof/code and priority review pending. This is not a new solution count and does not settle the unrestricted smallest counterexample order.

**Theorem.** Let G be a simple 3-connected cubic graph admitting a decomposition by nontrivial 3-edge cuts into simple cubic factors of order at most ten. Then, for n=|V(G)|,

    ml(G) <= floor((n+24)/13).

The coefficient 1/13 is best possible, even when every factor is K4, K3,3 or Petersen and every Petersen factor is a leaf of the factor tree. Equivalently, on non-Hamiltonian G in this class the maximum removable matching size is at least n/2+1-floor((n+24)/13). The original n/16 coefficient is already disproved by the accepted D13 family. This new theorem gives a matching asymptotic upper coefficient on the stated infinite class.

## Decomposition and exact recurrence

In a simple cubic 3-edge-connected graph, a nontrivial 3-edge cut has odd sides of size at least three. Its three endpoints on either side are distinct: a vertex with at least two cut edges can be removed from its side to produce a nonempty cut of size at most two. Close each side by a new vertex adjacent to its three ports. The resulting graphs are simple cubic and 3-edge-connected, since every cut of a closure corresponds to a cut of the original (replace the new vertex by the other entire side). Conversely 3-edge sum preserves 3-edge connectivity: if both factors are split by a cut, each contributes at least two internal crossing edges (the two ways to place its deleted root give lower bounds 3-k and k, where k of its three ports are on one side); if only one factor is split, its original closure cut applies; if neither is split a nonempty cut has three joining edges. In simple cubic graphs 3-edge-connectivity implies 3-vertex-connectivity: one deleted vertex cannot separate components each with boundary >=3; two adjacent deleted vertices have at most four incident external edges; for two nonadjacent deleted vertices the only possible separation has two components with three incident edges apiece, and one deleted vertex has two edges into a component (otherwise original graph disconnected). Joining that vertex to the component makes a cut of size two. The other direction is immediate from vertex versus edge connectivity (or choose endpoints of the cut). Recursively split until no nontrivial 3-edge cut remains. The factor tree uses distinct join vertices in each factor; every split reduces factor order by at least two.

Use the exact 14-state boundary signature and min-plus quotient-forest recurrence from [the previous theorem](nested-three-sums-agent81.md). The state order is

    (1;1) (2;2) (3;3) (3;1,2) (4;4) (5;5) (5;1,4)
    (6;6) (6;2,4) (7;7) (7;1,6) (7;2,5) (7;3,4) (7;1,2,4).

The same recurrence works for any rooted cubic factor: each child state is a nonempty active-port partition, and the quotient by local forest components must be acyclic with every component reaching the active exterior. The composition C is coordinatewise monotone and satisfies, for nonnegative integers q_i,

    C(s_1+q_1,...,s_k+q_k) = C(s_1,...,s_k)+sum q_i,

where shifts preserve infinity. Every allowed configuration sums exactly one state cost per child; hence the same additive shift is applied to every term before taking minima. This is the reason a finite certificate can prove an unbounded-size result.

## Five abstract prototypes

For each cap of order m prove there is a prototype (w,t), a port permutation of t, and an integer q>=0 such that

    signature <= t+q coordinatewise,    m >= w+13q.

The five prototypes, in order (they are abstract upper bounds, not asserted to be literal cap signatures at the displayed weight), are:

| w | t |
|---:|---|
|0|0,0,0,1,0,0,1,0,1,0,0,0,0,2|
|1|1,1,0,inf,1,0,inf,0,inf,0,inf,inf,inf,inf|
|8|1,1,0,1,1,0,1,1,1,0,1,1,1,2|
|9|1,1,1,2,1,1,2,1,2,0,1,1,1,3|
|13|1,1,1,2,2,1,2,1,2,0,1,1,1,3|

The ordinary vertex is prototype 1 (zero shift). Prototype 0 is D13 minus one, prototype 9 is the exact deleted Petersen, and prototype 13 is E13. The weight-eight profile can be obtained from a 21-vertex cap by subtracting one; its construction is unnecessary because the invariant uses virtual profiles.

The only finite closure check needed for a rooted factor H with k children is this: for every tuple of oriented prototypes t_i with weights w_i, put W=sum w_i. Show there is an oriented prototype t of weight w<=W satisfying

    C_H(t_i) <= t+floor((W-w)/13).

If actual child signatures are bounded by t_i+q_i with child orders m_i>=w_i+13q_i, shift and monotonicity show the parent is bounded by the chosen output t plus q=floor((W-w)/13)+sum q_i. Its order is sum m_i>=w+13q. Induction on the factor tree proves the invariant, with no bound on its depth or total order.

## Exact factor enumeration and closure

The standalone [Python enumerator](../sims/atoms81.py) generates connected simple cubic graphs with BFS discovery labels. At each row, choose all possible subsets of already discovered later neighbors, then fill the remaining degree with new consecutive labels. This covers every connected cubic graph: label vertices by BFS discovery order, and each processed row is one allowed choice. For every encountered representative, generate the full set of BFS relabelings, allowing all roots and all orderings of new neighbors at each discovery step; discard a subsequent graph iff its labeled adjacency code is in that set. Two graphs share such a code iff isomorphic. For each vertex, the minimum code among BFS relabelings with that root identifies its rooted isomorphism orbit. Check all nonempty cuts up to complement, retain 3-edge-connected graphs and then those with no nontrivial 3-edge cut.

| order | BFS labeled | connected types | 3-connected types | indecomposable types | rooted types |
|---:|---:|---:|---:|---:|---:|
|4|1|1|1|1|1|
|6|5|2|2|1|1|
|8|50|5|4|2|2|
|10|639|19|14|5|9|

Thus nine unrooted and thirteen rooted atoms suffice. The order-8 atoms are cube and Wagner graph. The Petersen is among the order-10 atoms and is now permitted at internal positions.

For each rooted atom, generate all exact quotient configurations by the earlier recurrence (state lists deduplicated within each parent state). Enumerate all five-type assignments up to root-fixing factor automorphisms: enumerate permutations of nonroot vertices and retain exactly those preserving adjacency and the root-neighbor set; choose the lexicographically least type assignment in each orbit. This is safe because root-fixing automorphisms permute parent ports and each child's port labels, and all actual child orientations are covered. First inflate each type coordinate to the maximum over its port orientations. If this pessimistic composition is dominated by an admissible output prototype, every actual orientation is covered by monotonicity. Otherwise enumerate every distinct actual port orientation of that tuple.

The [C++17 closure checker](../sims/weighted_fast.cpp) includes the existing exact configuration generator. For each W, form all output candidate profiles t+floor((W-w)/13), w<=W, and remove componentwise dominated candidates (larger entries are the weaker, hence useful, upper bounds). For each of the 14 parent states, seek a quotient configuration whose summed cost is <= the smallest bound of the currently surviving candidates. If found, every candidate survives this coordinate. Otherwise exhaust the full state list and remove candidates with coordinate less than its exact minimum. If any candidate remains after all 14 coordinates, the required closure inequality holds. Cached witnesses and sorting affect only search order. During pessimistic evaluation, child states with identical costs on all five inflated types can be merged without changing any min; actual-orientation fallback uses all original states. The finite sentinel 1000 is larger than every finite base test cost and output threshold, so infeasible entries cannot incorrectly satisfy a finite constraint. Unbounded shifts are handled analytically as infinity-preserving, not by using this sentinel for unbounded integers.

Reproduce from the sims directory:

    g++ -std=c++17 -O3 -Wall -Wextra -Werror weighted_fast.cpp -o weighted
    python3 atoms81.py 10 > atoms.txt
    ./weighted 5 < atoms.txt

Results in generator order (the last column counts actual orientation tests of pessimistic failures):

| rooted order | configs | root automorphisms | representatives | residual orientations | failures |
|---:|---:|---:|---:|---:|---:|
|4|216|6|35|0|0|
|6|3027|12|525|108|0|
|8|40089|2|39375|0|0|
|8|39285|6|14625|324|0|
|10|533824|2|1015625|0|0|
|10|533888|2|984375|0|0|
|10|534405|4|509375|0|0|
|10|554831|12|168775|3|0|
|10|523281|2|978125|0|0|
|10|523644|1|1953125|0|0|
|10|523837|1|1953125|0|0|
|10|506242|2|978125|972|0|
|10|503245|2|978125|0|0|

Totals 9,573,335 type representatives, 8,164,290 assignments skipped by exact automorphisms, 25 pessimistic failures covering 1,407 actual-orientation cases, zero actual failures. The previous slower exact-min evaluator independently gave the same closure on K4, K3,3, cube, and Wagner.

## Global inequality and sharpness

Cut a factor-tree join and glue its caps, or for a single factor delete an arbitrary root and glue its cap to an ordinary vertex. Let g(a,b) be the min of the 17 compatible state sums listed in the previous theorem. This is the exact glued minimum leaf number. By the same shift identity and monotonicity, ml(G)<=g(t_1,t_2)+q_1+q_2, and n>=w_1+w_2+13(q_1+q_2).

For the five prototype weights 0,1,8,9,13, the matrix of maximum deficits 13*g(t_i,t_j)-w_i-w_j over all port permutations is

    0  12   5   4   0
    12 24   4  16  12
    5   4  -3   9   5
    4  16   9   8   4
    0  12   5   4   0

The maximum is 24, giving 13*ml(G)<=n+24. This finite closing bound is independently kernel-checked, including infinity and all six literal port permutations.

For sharpness take any arbitrarily large simple 3-connected cubic skeleton H built from K4 by successive 3-edge sums (each adds two vertices). Replace every vertex of H by D13. The resulting graph still has a factor tree with only K4, K3,3 and terminal Petersen atoms. The accepted D13 local table gives ml(G)=|V(H)|=n/13, as previously proved. Thus no asymptotic universal coefficient smaller than 1/13 is possible even in this subclass.

## Formal support and scope

[Lean 4.36.0-rc2 file](../formal/WeightedCaps81.lean), strict hasSorry/warning gate, six standard-only axiom reports: extended natural (true infinity) shift/min and shift/add identities, arbitrary list sum and min shifts, literal 30-by-30 oriented prototype-pair closing certificate (including duplicate orientations), and unbounded integer final inequality. The rooted atom enumeration and transition closure are exact executable certificates plus the analytic coverage argument, not fully Lean formalized. The 104 minimum-order theorem in the prior file still concerns the narrower K4/K3,3 plus terminal Petersen class; the all-order bound proved here does not by itself establish the 104 minimum for every small-atom graph. Next: tighten the small-order envelope using exact profiles and extend the finite invariant to larger indecomposable atoms. No new original problem count.
