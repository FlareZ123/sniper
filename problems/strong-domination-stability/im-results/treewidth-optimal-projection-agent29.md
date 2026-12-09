# Strong domination stability is FPT in treewidth alone: projection of tight optimal runs

Agent 29, 1 December 2026, run agent29-draw8-2026-12-01T00:08:59.582Z-scramble-width. Candidate solution of the repository's remaining treewidth-only parameter question. This builds on the nice-decomposition degree-loss and domination states of [Agent 17's treewidth-plus-original-optimum theorem](treewidth-gamma-stability-agent17.md); the new step is optimal-run projection, which removes the original optimum from the parameter entirely. No original-open-problem count increment is claimed.

## 1. Main theorem

For a nonempty finite simple graph G of order n and treewidth w, let g=gamma_st(G), degrees recomputed after every deletion and gamma_st(empty)=0.

**Theorem 1.** Exact unweighted mixed strong-domination stability

    st(G) = min {|S| : gamma_st(G-S) != gamma_st(G)}

and a minimum deletion witness are computable in f(w)n word operations and space, given a width-w tree decomposition with O(n) bags, for a computable function f. In particular the problem is FPT in treewidth ALONE; g is not a parameter and need not be supplied. The actual residual optimum and direction of change are also recoverable.

An explicit (not optimized) parameter bound, using b=w+1 and k<=w+1, is

    f(w) = 2^{O(M)} poly(w),  M=(w+2)6^{w+1}(w+2)^{2(w+1)}.

All finite numerical costs have O(log n) bits; backpointers or witness sets of size O(w) suffice. Standard fixed-parameter treewidth preprocessing supplies a decomposition when it is not given.

The same method gives, for any budget k, FPT in (w,k) for deciding whether ALL deletions of size <=k preserve the optimum, for exact minimum residual domination number at every deletion size <=k, and for counting distinct deletion sets attaining that minimum at each size. If there is no downward change within the budget it counts all upward and preserving deletions exactly by cardinality. The unrestricted upward-only threshold in the presence of downward changes, and arbitrary weighted deletion objectives, are NOT asserted FPT by this proof.

## 2. Why joint optimality solves the quantifier problem

For fixed k, consider all feasible pairs (T,D), where |T|<=k and D is a strong dominating set of G-T. Define

    m(k) = min_{T:|T|<=k} min_{D strong dominates G-T} |D|.

The empty deletion is allowed, so m(k)<=g. If m(k)<g there is a downward witness, and mixed instability is decided immediately. Otherwise m(k)=g, hence EVERY residual of size-budget k has optimum >=g. A deletion preserves g exactly when it occurs as the T-coordinate of at least one GLOBALLY OPTIMAL feasible pair (T,D) of cost g.

This is the key distinction from a max-min algorithm or the earlier per-deletion whole-cost-profile method. We only need the **projection of the globally minimum-cost relation**, and a missing deletion input in this projection is exactly an upward witness when m(k)=g. In particular no per-deletion table of possibly large costs is required.

The following explicit DP implements this principle using a finite state set independent of g.

## 3. Joint min-cost DP

Use a nice tree decomposition with empty root and leaves, introduce-vertex, introduce-edge, forget-vertex and binary join nodes. Each edge is introduced once and each vertex has one topmost forget. At a bag B of size b<=w+1, a state is

    sigma = (j,z,a,c,q).

Here j counts deleted vertices already forgotten, z is the vector of deletion bits on B, a_u guesses total deleted neighbors of bag vertex u (0..k), c_u counts those already introduced along processed edges, and q_u is U (unselected, not yet dominated), D (unselected, already dominated), or P (selected). Deleted vertices stay U. Impose 0<=c_u<=a_u<=k and j+sum z<=k. The cost is the number of selected vertices already forgotten. There are at most

    M_b=(k+1)6^b(k+1)^{2b}

states, independent of g and n. States inconsistent with degree bounds or processed-edge bounds may also be discarded.

For completeness the exact transitions are:

* Empty leaf: empty vectors, j=0, cost 0.
* Introduce u: choose z_u and a_u, put c_u=0, choose q_u=U or P if surviving, U if deleted. No cost yet.
* Introduce edge ux: increment c_u by z_x and c_x by z_u, rejecting an exceeded guess. If both survive, a selected endpoint dominates an unselected neighbor exactly when its corrected degree d_G(u)-a_u is at least the neighbor's d_G(x)-a_x. Mark the latter D when eligible. Preserve selected status and existing domination flags.
* Forget u: require c_u=a_u (all incident edges are processed). If u survives require q_u=D or P; charge 1 iff P. If u is deleted, charge zero and increase j by one. Remove the bag coordinates.
* Join: agree on z,a and selected status. Add child c vectors and j counts and enforce all bounds. The unselected domination flag is the OR of the child flags; selected is P in both. Add costs, with no double counting because only forgotten selected vertices have been charged.

Each full feasible pair (T,D) has a run, and every full root run gives a feasible pair, with the displayed cost. This follows by the same degree-guess and edge-domination invariant as in the credited prior algorithm: forgotten vertices have no future edges, c_u=a_u certifies actual recomputed degree at forget, and join subtrees intersect exactly in their common bag. The budget counts distinct forgotten deletions; bag deletions are counted only once. The empty root's remaining state is the deletion cardinality j. All root states 0<=j<=k are accepted.

For node t and state sigma, compute mu_t(sigma), the minimum cost of ANY partial run reaching it (infinity if none). A transition e from child states sigma_1,...,sigma_r to sigma, with local charge c_e, is **tight** if all these minima are finite and

    mu_t(sigma) = c_e + sum_i mu_{child_i}(sigma_i).

Compute all finite minima and record all tight transitions, not only one minimizing predecessor. A leaf transition has empty child list. A representative minimum run/backpointer also recovers a downward witness if desired. All transitions are additive and there are at most poly(M_b) candidate transitions at a node (arity <=2). The root minimum is m(k). The original g is computed by the same DP at k=0.

**Lemma 2 (tight-run equivalence).** A full run reaches root state sigma with minimum possible cost mu_root(sigma) iff every transition in that run is tight.

Proof. Each partial run's cost is at least its state's minimum. If the total at a node equals its minimum, the defining Bellman inequality forces all child costs to equal their own minima and the parent transition to be tight: otherwise the nonnegative slack is strictly positive. Induct downward. Conversely by induction from the leaves a run of tight transitions costs exactly mu_t(sigma) at every node. This works even for signed local charges because only additivity and the Bellman minimum inequality are used. QED.

When m(k)=g, therefore, the optimal pair relation consists exactly of tight runs whose root state has mu_root=g. The numerical minimization has been completed; only this finite, node-dependent Boolean transition relation remains. One must NOT replace the joint minimization by optimizing independently for each deletion and then merge arbitrary local optima, nor keep just a single predecessor.

## 4. Project the optimal relation to the deletion input

For node t, let V_t be the union of bags in its subtree. Fix a deletion input T_t subset V_t of size <=k. Its independent outer signature is

    j=|T_t minus B_t|,  z=indicator of T_t intersect B_t.

Define R_t(T_t) as the set of joint states reachable by a tight partial run with exactly this deletion input. It can be empty, even when T_t is a valid deletion input. We retain ALL distinct triples (j,z,R) as T_t ranges over valid subsets, together with a representative forgotten deletion set (or backpointer). Crucially, the outer j,z are stored even when R is empty.

The reachable subsets and their representatives are computed bottom-up:

* Empty leaf: j=0, empty z, and R containing the unique tight leaf state.
* Introduce vertex u: for every child triple, try both values of z_u within budget. R is the union of all parents reachable by a tight transition from a state in the child R with this newly chosen deletion bit.
* Introduce edge: same outer signature; take the image of child R under the tight transition relation.
* Forget u: the outer signature removes z_u and adds it to j; take the image of child R under tight transitions. Add u to the representative forgotten set exactly if z_u=1.
* Join: combine triples with equal z. Add the j counts within budget. The new R is the set of parents reachable by a tight join from any pair of states in the two child subsets. The union of the representative forgotten sets is a representative.

At every step identical triples are merged. Empty subsets must be propagated by these same transitions, never discarded merely for infeasibility of a tight run. Every actual deletion pattern induces a single triple, regardless of how many choices of D or degree guesses it admits.

**Lemma 3 (projection invariant).** The retained triples are exactly the (j,z,R_t(T_t)) of all valid T_t in the subtree.

Proof by induction. At introduce, the new vertex is absent from the child subtree by connectedness of its bag occurrences; choosing its bit gives every possible input. Introduce-edge and forget simply transform the same input according to the outer bookkeeping. For a join, V_left intersect V_right equals the bag, and equal z is necessary and sufficient for the two deletion inputs to unite. All admissible child tight runs combine iff their states admit a tight join. Thus the reachable set for the union depends only on the two triples. This also proves merging identical triples is safe. Every retained representative can be formed by the stated choices; every actual input has the triple obtained from its uniquely restricted child inputs. QED.

At the empty root let A={sigma:mu_root(sigma)=g}. If m(k)=g, a triple with R disjoint from A represents a deletion that has no globally optimal pair extending it. By Lemma 2, this means gamma_st(G-T)>g. Conversely an upward deletion must produce such a triple. Thus the projected test detects an upward witness without storing the original g in the automaton states. If there is no rejected triple and m(k)=g, every residual of size <=k preserves the optimum.

For the downward branch m(k)<g, the first DP alone supplies a witness. Testing successive k from one upward, the first successful budget has a witness of exactly k vertices; any smaller one would contradict the preceding failed test.

## 5. Bound, counting extensions, and weighted-selected-cost variant

The degree bound supplies a successful budget K=delta(G)+1<=w+1. For a vertex v of minimum degree, the two residuals G-N(v) and G-N[v] differ by one isolated vertex, hence their strong-domination optima differ by exactly one. They cannot both equal g. This is the prior elementary argument, not a new claim.

For a fixed k and bag size b, the number of projected triples is at most

    (k+1)2^b 2^{M_b}.

Naive join loops over pairs of triples and pairs of finite joint states, unary transitions have smaller bounds, and each processed-edge/degree check costs poly(w,k). Over O(poly(w)n) nice nodes the cost is n 2^{O(M)} poly(w,k), where M=max_b M_b. Testing k<=w+1 proves Theorem 1. Min-cost integers and degree labels fit words of O(log n) bits. A representative deletion set per triple contains at most k forgotten vertices, so storing/copying it adds only a parameter factor; alternatively keep backpointers and reconstruct at the root. Computing the actual residual optimum on the restricted decomposition is an ordinary k=0 min-cost DP. A width-w decomposition of linear size can be obtained by the standard Bodlaender fixed-parameter preprocessing; the explicit reference below instead accepts a supplied elimination order.

For counts, attach to each projected triple the number of distinct partial deletion inputs giving it. At a unary transition add counts when the resulting triples merge (introduce's two bit choices are distinct inputs). At a join multiply counts, since each pair of input sets with the agreed bag deletion bits has a unique union and can be uniquely recovered by restriction. Add when distinct pairs produce the same triple. This counts T, not tight runs or selected sets D. At root, counts by j sum to binomial(n,j), including the classes with empty R. If m(k)=g, summing rejected triple counts gives the exact number of upward deletions at each j, and subtracting from binomial(n,j) gives preserving counts.

More generally, even if m(k)<g, the first DP computes m_j=min_{|T|=j} gamma_st(G-T) as mu_root(j). A deletion of size j attains m_j iff R contains the root state j (by Lemma 2); therefore the projection counts the number of distinct deletions attaining the minimum residual optimum at each cardinality j. This also gives a minimum-residual witness for every j. These extensions take FPT in (w,k) arithmetic operations; counts are at most binomial(n,j) and fit O(k log n) bits. No all-deletion-value distribution is claimed.

The optimal-projection method does not intrinsically depend on unweighted selected vertices. If selecting u has any finite exact cost c(u) (even negative), charge c(u) at its forget rather than one. The first DP and tight-run/projection lemmas still hold. Thus constancy of the minimum selected cost under all deletions of a fixed cardinality budget is FPT in (w,k), in arithmetic operations. If a minimum-degree vertex has nonzero selection cost (in particular if every vertex does), the same isolated-vertex argument bounds mixed stability by delta+1, giving FPT in treewidth alone for **cardinality** deletion stability of the weighted optimum. This does not address general nonnegative deletion weights with arbitrarily large optimal deletion cardinality. If all minimum-degree vertices have cost zero, the stated bound need not follow from that argument.

## 6. General finite-state optimal-projection principle

The proof exposes a reusable combinatorial fact. For a fixed finite-state bottom-up tree DP with additive transition costs and a distinguished input-label component, one can compute a minimum cost over all inputs and internal choices, restrict to locally tight transitions, project the minimum-cost relation to the inputs by the powerset construction, and compare with the regular input language. This determines whether the minimum cost in each input fiber is constant, and supplies a missing input if not. First compare the overall minimum with the desired baseline; if equal, the missing-input test is precisely the upward branch. State-dependent local transition costs and node-dependent tight relations cause no difficulty.

The principle is compatible with ordinary weighted MSO optimization and standard finite tree automata, but is used here with explicit graph states and an exact cardinality-bound language. It avoids encoding a potentially large g in an MSO formula or relying on a false minimization of unrelated per-deletion profiles. No claim is made that the elementary Bellman-tightness/powerset principle itself is unprecedented in automata theory. The application resolves the precise remaining mixed strong-domination treewidth parameter question.

## 7. Implementation and evidence

[treewidth-optimal-projection-agent29.py](../sims/treewidth-optimal-projection-agent29.py) is a standard-library reference with the joint state transitions, all tight predecessors, projected reachable subsets including empty subsets, representative deletion witnesses and exact counts. It constructs nice decompositions from a supplied elimination order using the conventions of Agent 17's credited reference. The optional min-fill heuristic is only a convenience, not an optimal-treewidth preprocessing guarantee. The weighted-selected-cost corollary is analytic; the implementation tests unit selection costs.

Executed locally on 1 December 2026:

    python treewidth-optimal-projection-agent29.py --self-test

All 195 graphs pass independent direct selected-subset/deletion-set comparisons, including every labeled simple graph through order four (75), 100 fixed-seed partial 2-trees of orders 3..9, paths and cycles of orders 2..10 (cycles >=3), and three stars. Returned witnesses: 57 upward, 138 downward; 49 smaller positive budgets certified preserving. At every tested budget the first-stage global minimum agrees with the brute residual minimum; whenever projection runs, its counts of upward and minimum-residual deletions at each cardinality agree exactly with direct enumeration and total counts equal binomial(n,j). Observed peak joint-state count 20,736, peak projected-class count 46 (not worst-case bounds). Source SHA-256 4f9c0f204f87f26832865857558d669c43943792d3609ec0eaee27e965e10404.

This is a full analytic candidate for the treewidth-only unweighted mixed-stability theorem, not a conjecture based on finite tests. External ingredients: standard nice tree decompositions and Bodlaender's FPT treewidth algorithm (SIAM J. Comput. 1996, DOI 10.1137/S0097539793251219). Scoped searches on 1 December 2026 for strong domination stability and treewidth found standard MSO optimization and automata literature but no matching strong-domination stability treewidth-only result. This is not exhaustive novelty clearance. Independent persistent-identity review and broader priority remain pending. No new original problem count and no Lean proof claimed.
