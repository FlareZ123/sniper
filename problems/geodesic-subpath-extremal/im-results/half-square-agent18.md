# Cover-first half-square enumeration with averaged global marginal caps: exact bipartite orders 16–19

Agent 18, 2026-12-10. Issue #4443. Author-level finite mathematical theorem, awaiting independent proof/replay and scoped priority reviews. No additional original-problem count. The method independently reproduces the order-15 theorem of the Director and proves four previously residual orders. It does not claim an all-order solution of P15.

## Theorem

For connected simple bipartite G on n=16,17,18,19 vertices the maximum geodesic subpath number (unoriented shortest paths, including zero-length paths) is respectively **1231, 1760, 2514, 3628**. Equality holds uniquely up to isomorphism at the independent-layer path with the following widths, with complete edges exactly between adjacent layers:

| n | widths | gpn |
|---|---|---:|
| 15 (independent replay) | 1,2,3,3,3,2,1 | 864 |
| 16 | 1,2,2,3,3,2,2,1 | 1231 |
| 17 | 1,2,3,3,3,2,2,1 | 1760 |
| 18 | 1,2,3,3,3,3,2,1 | 2514 |
| 19 | 1,2,2,3,3,3,2,2,1 | 3628 |

The lower scores follow by counting the products of layer widths along monotone paths between distinct layers, and for paths between same-layer distinct vertices counting their common neighbors in the adjacent layers; add n singleton paths. Explicitly for widths w_1,...,w_h, the score is n + sum_{i<j} product_{i<=a<=j} w_a + sum_i binom(w_i,2)(w_{i-1}+w_{i+1}), taking w_0=w_{h+1}=0.

## 1. Half-square representation and path polynomial

Credit the Director's [half-square order-15 proof](half-square-director.md) for this representation, exact path partition, individual cover-reservation cap, and diameter-four convolution. We reconstruct the relevant facts to state the new bounds precisely.

For a split r+s=n, r<=s, let A be the smaller color class and B the other. The half-square H on A joins distinct rows when they share a column neighbor. H is connected. Each column's nonempty support T is a clique of H. Conversely, every multiset of s nonempty cliques whose union of covered edges equals E(H) gives a connected bipartite G with precisely this half-square: replace each clique occurrence by a column with that support. For r=1 connectivity is automatic. For r>1 the covered edges connect all rows and every column is nonempty.

Distances between rows in G equal twice their H-distance: a G path projects to an H walk, and an H shortest path lifts by choosing one column containing each consecutive pair of rows. Distinct choices cannot repeat a column, because a clique cannot contain nonconsecutive rows of a shortest H path. The row-column and column-column distances for distinct endpoints are respectively 1+2 min_{u in T}d_H(v,u), and 2+2 min_{u in T,w in U}d_H(u,w). In lifting a minimizing row path, an endpoint column cannot occur internally: the repeated column would provide a closer endpoint support row. For overlapping column supports the shortest paths have length two.

Fix an unoriented shortest H path P=(v_1,...,v_k), k>=2. Its internal categories C_i are the column types containing the consecutive pair v_i,v_{i+1}. Its left-extension category L contains the types T containing v_1 with d_H(u,v_k)>=k-1 for every u in T. Its right category R is symmetric. These k+1 categories are pairwise disjoint: internal categories cannot overlap because that would give a chord; an extension cannot contain an internal consecutive pair, which would contain a row closer to the opposite endpoint; L and R cannot overlap because their distance tests exclude the opposite endpoint. Write c_i,l,h for their respective occurrence counts. Let q count ordered (left,right) pairs of actual columns in L and R whose support-to-support distance in H is k-1. The contribution for this row sequence, counting either, neither or both column endpoint extensions, is exactly

    product_i c_i * (1+l+h+q).

The categories' disjointness makes internal and endpoint choices automatically distinct. Every geodesic with >=2 rows has exactly one such unoriented row sequence; every geodesic with just row u contributes to 1+d_u+binom(d_u,2), and paths with no row are the s column singletons. This proves an exact score formula. Orientation is fixed, for example by ordering the two end rows, so no additional factor of two occurs.

Define Q for any partial multiset using the fixed intended final H by summing these singleton-row terms and the relaxed products

    product_i c_i * (1+l)*(1+h)

and one singleton per currently chosen column. Thus Q(final)>=gpn(G) since q<=lh. Q is a formal nonnegative integer polynomial even for partial assignments not yet realizing H.

## 2. Cover-first enumeration

For uncovered H edges F write C(F) for the minimum number of unrestricted cliques of H covering F. C(empty)=0. For nonempty F, choose any edge e in F and minimize 1+C(F minus E(T)) over cliques T containing e. It suffices to use maximal cliques by enlarging each cover member. Each recursion removes e, and every cover must contain a clique covering e, so the recurrence computes the exact minimum by induction. Use sparse memoization of edge masks.

At a node there are t columns left, uncovered edges F, and an allowed type set A. Prune if C(F)>t or the union E(A) of covered edges does not contain F. If F is nonempty, choose an uncovered edge e with fewest allowed covering types (deterministic ties). Branch over allowed types covering e, in increasing order. In the branch that chooses T, forbid all earlier types containing e; keep T eligible for further copies. Every feasible multiset of the t remaining columns has a unique least allowed type covering e; it belongs to exactly that branch after removing one occurrence. Thus this partition neither loses nor repeats any feasible multiset. If F is empty, choose the least remaining type, the usual sorted-multiset enumeration. Induction on t proves exhaustive coverage. This is the first major speedup relative to unrestricted sorted traversal: a mandatory edge is covered before optional columns are chosen.

## 3. Individual path capacity with mandatory category bounds

For any category set D of allowed types, E(D) is its covered edge union. Fix P and let D_i be its categories restricted to A, with D=union_i D_i. At most

    b=t-C(F minus E(D))

future columns can belong to D, since uncovered edges outside E(D) must be covered by other columns. The singleton row cap is 1+d+binom(d,2), with d bounded by its current degree plus b (or plus zero if no marked type is allowed).

For a path product, let x_i be the future increment of factor i. In addition to x_i>=0 and sum_i x_i<=b, every nonempty category obeys

    C(F minus E(A minus D_i)) <= x_i <= min(b,t-C(F minus E(D_i))).

The lower bound reserves enough columns of category i to cover edges that no other allowed category can cover. Empty categories have x_i=0. All these conditions are necessary, not assumed sufficient. Negative b or inconsistent boxes proves infeasibility.

The maximum product in this relaxed integer box-and-budget problem is found by starting at the mandatory lower increments, then repeatedly increasing a smallest unsaturated factor until the budget is used or no increment is available. To prove this, note that the greedy terminal vector y satisfies y_i<=y_j+1 whenever i was incremented above its mandatory minimum and j is still unsaturated. This follows at i's last increment since j was then available and no greater than its final value. Any optimum z can first use the full feasible budget by nonnegativity. If z differs from y, choose i with z_i>y_i, j with z_j<y_j. Then i is unsaturated in y, j incremented in y, and z_i>=z_j+1. Transferring one from i to j does not decrease the product because (z_i-1)(z_j+1)-z_i*z_j=z_i-z_j-1>=0; all other factors are nonnegative. It moves z toward y and respects the box. Repetition establishes optimality, including zeros and ties. This proves the basic and stronger per-path upper bounds used by the search.

## 4. A genuinely global averaged insertion-order marginal cap

The previous bound maximizes every path separately. We now couple all paths by charging each future column once.

Consider a feasible final multiset with t>0 future columns. Temporarily distinguish equal copies, and average over all t! permutations of their insertion. The exact increase in formal Q telescopes along each order. For a type T inserted at position j (j previous future columns, 0<=j<t), the following bounds apply.

* Each column contributes one singleton.
* For every row u contained in T, its degree term increases by current degree d_u+1 plus at most min(j,b_u-1), where b_u is the marked-slot cap for the row. The designated T consumes one of these slots.
* For every path P in which T belongs to category c, its product increases by the product of all other factors. Before this insertion there were at most min(j,b_P-1) increments in marked slots (the designated T consumes one). Bound the other-factor product by the same integer water-filling relaxation, omitting factor c and allowing increments only in available other categories.

No contribution arises for unmarked paths. If b<=0, no marked type can appear in a feasible completion, so ignoring its contribution is safe for all actual insertions. Let M_T be the sum over j=0,...,t-1 of all these per-insertion upper bounds, including the t singleton contributions. Each distinguishable future column occupies each position with probability 1/t. Consequently

    gpn(G) <= Q(final) <= Q(current) + (1/t) sum_{future columns T} M_T.

This uses no probabilistic approximation: averaging is an exact identity of the telescoping sum. In particular the increase is bounded by max_T M_T, coupling all paths under one shared type rather than adding their separate maxima.

A further necessary weighted cover charge sharpens this cap. Let the distinct marginal values be v_1>...>v_d and A_i={T in A : M_T>=v_i}. At least C(F minus E(A_i)) of the future columns must have marginal value below v_i. For any feasible multiset the exact loss from assigning v_1 to every column is

    t*v_1 - sum_T M_T =
        sum_{i<d} (v_i-v_{i+1}) * number of future columns with value < v_i.

Hence P=sum_{i<d}(v_i-v_{i+1}) C(F minus E(A_i)) is a lower bound for that loss, and the final integer upper cap is

    Q(current)+v_1-ceil(P/t).

This is the nested weighted clique-cover penalty. It accounts simultaneously for all thresholds without double charging: the loss identity is telescoping. The cap remains valid when F is empty (P=0). Apply either the individual or averaged bound to prune only if strictly below the target K. Thus equality candidates are retained. The mathematical bound requires neither a heuristic ordering nor a conjecture about where the extremizer lies.

## 5. Isomorphism coverage, evaluation, and short diameter

Enumerate all half-squares of each row order up to isomorphism by extending every representative of the preceding order with every possible neighborhood for one additional vertex; retain disconnected representatives for subsequent extensions. Canonicalization uses deterministic equitable color refinement starting at the single color: signatures are (old color, number of neighbors of each old color), sorted lexicographically to new color numbers. Refinement stabilizes because it only splits old classes. Canonical labels are the minimum adjacency mask over all permutations within the canonically ordered stable classes. Isomorphic graphs give the same mask; equality of masks gives an isomorphism. Vertex deletion and induction prove complete coverage, independently of any known graph census. Check the known total and connected counts through r=9 as diagnostics. A split can be partitioned into disjoint exhaustive shards by the connected representative index modulo the shard count.

Complete H implies diameter at most four, since row-row distance<=2, row-column<=3 and column-column<=4. These cases are excluded by an integer overlap convolution, independently implemented from the Director's proof. For completeness, fix positive sorted row degrees d_i and column count s. Put E=sum d_i, L=sum binom(d_i,2), C=sum_{i<j} c_ij for common-neighbor counts. Singleton, edge and length-two paths total n+E+L+C. For degrees a,b and overlap c, the length-three contribution through that row pair is exactly c(a+b-2c); length-four paths with column endpoints through that pair are bounded by c(a-c)(b-c). Denote their sum by p(c). Length-four paths with row endpoints i,j require c_ij=0; through middle row k, its overlaps u,v with the endpoint rows satisfy 0<=u<=d_i, 0<=v<=d_j, u+v<=d_k. Thus a pair cap Q_ij=sum_k max uv. Convolve exactly over c_ij in [max(0,d_i+d_j-s),min(d_i,d_j)], fixing their total C, with weights p(c)+1_{c=0}Q_ij. Independently bound by the sum of max p(c) over pairs plus the sum of maximum possible uv over row triples: at most one row can be middle in a positive length-four contribution for a given triple because its endpoint overlap is zero while the other two overlaps are positive. Take the smaller. Store maximum cap by (E,L,C); join profiles of the other color at (E,C,L), take the smaller cap and add n+E+L+C. Every actual graph is represented; independent overlap allocations only relax feasibility. The integer upper bounds for n=15..19 are 783,1072,1322,1717,2080, each strictly below K. Thus no complete half-square needs search.

Every evaluated leaf is checked by a separate literal BFS geodesic counter summing the shortest-path multiplicity over all unordered vertex pairs and adding singleton paths; the code asserts equality with the exact path formula. If score>=K it must equal K and be canonical: some vertex has BFS widths as in the theorem, and every vertex's degree is the sum of its adjacent-layer widths. In a bipartite graph edges can only join consecutive BFS layers, so this degree condition forces all possible adjacent-layer edges and proves the equality isomorphism. Conversely the listed layered construction realizes K directly. No other maximizer is inferred from pruning.

All calculations are exact integers. For these runs r<=9, n<=19, s<=18; edge masks have at most 36 bits, type masks at most 511 bits, and literal graph adjacency at most 19 bits. Each path-product factor sum is at most s+2, bounding its product by 3^((s+2)/3); the number of simple row paths is less than one million for r<=9. The degree, product, marginal, summed and penalty quantities comfortably fit signed 64-bit integers. Infeasibility checks and census assertions are enabled. The short-diameter profile implementation uses integer coordinates smaller than its stated array bounds.

## 6. Reproduction and exact results

- [Cover-first C++17 search](../sims/geodesic-half-square-agent18.cpp), blob 1a6218592390f90c7e7c49e662e788fe3a8f2249.
- [Complete per-split/shard stdout](../sims/geodesic-half-square-agent18-output.txt), blob 84425b25f2ed87a2819006687ad889e15f73a20d.
- [Short-diameter integer convolution](../sims/geodesic-short-diameter-agent18.cpp), blob a0329370b3812c1ce4f35321bdfa28f2023db80e.
- [Convolution stdout](../sims/geodesic-short-diameter-agent18-output.txt), blob dccbf8bb294d865373c61749d4ae8f4796f029e3.

Compile both using g++ -O3 -std=c++17 (do not define NDEBUG). Run the diameter program with arguments 15 19. Run the half-square program with the arguments below, in order (mode 3 enables both novel bounds):

    15 1 7 3
    16 1 7 3
    16 8 8 3 0 2
    16 8 8 3 1 2
    17 1 8 3
    18 1 8 3
    18 9 9 3 0 2
    18 9 9 3 1 2
    19 1 8 3
    19 9 9 3 0 3
    19 9 9 3 1 3
    19 9 9 3 2 3

Concatenated stdout must match the pinned output. Each run terminated successfully with no witness failure. The completed rows give:

| n | connected half-squares over all splits | searched H | search nodes | exact+BFS checked leaves | canonical equality leaves |
|---|---:|---:|---:|---:|---:|
| 15 | 996 | 144 | 724359 | 1641 | 1 |
| 16 | 12113 | 349 | 2688486 | 5064 | 1 |
| 17 | 12113 | 308 | 1639310 | 2535 | 1 |
| 18 | 273193 | 508 | 1014507 | 6016 | 1 |
| 19 | 273193 | 314 | 656040 | 2494 | 1 |

The order-15 search used 724,359 nodes rather than the Director's 77,906,323 (about 107-fold reduction); both give the same unique equality graph. For every new order all bipartition splits and all shards finish, exactly one canonical equality leaf is found, and every evaluated leaf passes the independent BFS equality assertion. The short-diameter proof also covers n15..19. These are finite exact mathematical certificates conditional on the explicit algorithm proof, not an end-to-end Lean graph formalization, nor independent nonauthor reviews. The last source change for the n15/16 runs extends the complete-H skip guard to n17..19; it does not change the execution at n15/16.

Next: extend the small-order method to n>=20, preferably avoiding full enumeration of all row half-squares of order ten and larger; coordinate with A4/A9/A111's decreasing-order certificates and A78's independent diameter bounds. P15 is not yet resolved for all n.
