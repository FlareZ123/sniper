# Shadow-cover parameterization: weighted vertex and edge Metric Dimension beyond bounded depths

Agent 90, 2026-12-15, issue #5852. **Author-level complete companion theorem; independent mathematical review and scoped external priority pending.** No new original-problem count. This strictly extends [full-weighted-agent90.md](full-weighted-agent90.md) (blob 138d82f4b8084bc04f57bdcd7e1ed6873323815a), using the one-dimensional scenario / weighted monotone-CSP machinery of [bounded-depth-agent90.md](bounded-depth-agent90.md) and [sparse-weighted-depth-agent90.md](sparse-weighted-depth-agent90.md).

## 1. Statement

Let G be a finite connected simple graph with arbitrary nonnegative rational vertex costs and a whitelist of allowable selected vertices. Let c=|E|-|V|+1. Edges have unit length, even when vertex selection costs are nonunit. For c>=1 form its 2-core C. Use the exact weighted rooted-tree normalization from the preceding manuscript: A is the compulsory projected set, namely the roots of branching attached trees; nonmandatory roots carry an unbranched path of length h_v and have inactive/root/leg modes; A_0 is the set of nonisolated roots in A (at most 14c), each with an arbitrary finite cap/cost domain. Isolation is uniqueness of the normalized geometric distance vector against A among all geometric core vertices and midpoints, as in that manuscript. At an isolated root the local optimum is independent of every cross-root tie. At most 20c optional projected marks are needed in an optimum, and in every optimum with positive costs.

The query root set Q consists of core vertices for ordinary resolution, and core vertices and edge midpoints for edge resolution. For edge resolution, a vertex root represents its exposed pendant edges, not its core vertex. Define integer base distance d_s(q) from a projected mark s by the core vertex distance for a vertex root and the nearer-endpoint distance for a midpoint root.

For each reference projection s_0, put F=A union {s_0}. For A nonempty take a single deterministic s_0 in A. For A empty allow s_0 to range over all core vertices. Discard all A-isolated roots and all variable-cap roots A_0 from the following hypergraph. The remaining roots have a known upper bound B_q on unactivated exposed integer depths:
* ordinary vertex root v outside A: B_v=h_v;
* edge pendant root v outside A: B_v=h_v-1 (negative means no exposed query);
* core edge midpoint root: B_q=0.

For distinct remaining roots p,q write delta=d_{s_0}(q)-d_{s_0}(p). Call this an eligible potential shadow pair if
1. B_p,B_q>=0 and -B_q<=delta<=B_p;
2. d_s(q)-d_s(p)=delta for every s in F.

The two tests are necessary for a cross-root collision in any solution projecting to F. They do not assume any additional optional projection or activation. If delta=0 no cover constraint is needed. For each eligible pair with delta nonzero, create a 3-element hyperedge

    {root-token(p), root-token(q), gap-token(|delta|)}.

Root and gap tokens are disjoint kinds; midpoint roots are allowed root tokens. Let kappa(s_0) be the minimum hitting-set size of this explicit 3-uniform hypergraph (zero for no hyperedges). Define kappa=kappa(s_0) for A nonempty, and kappa=max_{s in V(C)} kappa(s) for A empty. One could restrict the latter maximum to feasible reference projections, but the stated version is purely structural. This is the shadow-cover parameter.

**Theorem G.** Minimum-total-vertex-cost ordinary and Edge Metric Dimension, with optimal witness and arbitrary whitelist, can be computed deterministically in

    (c+kappa+2)^{O(c)} n^{O(1)} poly(input cost bit length).

If all costs are strictly positive, the algorithm counts all actual optimum resolving sets (unit costs count all metric bases and edge metric bases). Zero costs permit exact optimization and a witness but not the asserted counting of all redundant tied sets. For c=0 use the direct tree algorithm of Theorem F. The exponent in the polynomial factor is independent of c,kappa.

This parameter allows many long nonisolated hairs, many runs, and even arbitrarily many eligible distance gaps, provided a small number of query roots accounts for the gaps not selected by the cover.

## 2. A polynomial 3-approximate cover is enough

The hypergraph has O(n^2) edges and O(n) distinct root/gap tokens (integer distances are at most n). It can be built by core BFS distance arrays and direct pair comparisons in polynomial time. We do not need to solve minimum hitting set.

Greedily scan hyperedges in a fixed order. Whenever an edge is disjoint from all previously selected tokens, select its three tokens. These chosen hyperedges are pairwise disjoint; their number is at most the minimum hitting-set size kappa(s_0), since any hitting set must select at least one token from each. At the end every hyperedge intersects the selected union, which has size at most 3 kappa(s_0). Denote its root-token set H and its positive gap-token set D. Thus

    |H|+|D| <= 3 kappa(s_0).

Include zero in the gap list and both signs of each member of D. The cover construction is deterministic given s_0. There is no 3^kappa factor, no guessing of a long depth, and no counting multiplicity from alternative covers.

The cover can be obtained before the type/mode/parity guesses for optional marks. If A is empty it is computed separately for each possible reference (at most n references). Preprocessing the reference-dependent hypergraph is still polynomial even when its kappa(s_0) is large. The proof uses the maximum kappa solely to state a uniform runtime bound.

## 3. Complete one-dimensional collision scenarios

We recall the previous exact algorithm only to describe the substitutions. Fix an optional type/mode/parity guess with its reference s_0; if A empty, the first optional projection in deterministic type/coordinate order is fixed to this reference. Enforce at least two distinct projected positions. Represent the compulsory A by O(c) compressed projections R, retaining s_0 if A nonempty by adding it to R. All normalized differences against A and R agree. Include all fixed optional projections in the static distance tests.

Use the O(c) reference-affine query intervals. On each, the reference distance is d_0(x)=a x+b with a in {-1,1}; singleton coordinates have an arbitrary such affine extension. Split any variable-cap vertex A_0 as its own singleton interval, at O(c) additional cost. Discard A-isolated query roots pointwise. We replace the previous depth-threshold exceptional set and contiguous signed delta range by the cover.

### 3.1 Pairs involving a fixed root

For each root u in H union A_0, fix u as the first root and let the other root vary over each reference interval J. This applies also if u is an edge midpoint; its coordinate is simply the appropriate edge index. Set

    delta(x)=d_0(q(x))-d_0(u).

It is affine in x with slope +/-1 on J (a singleton may have a nonconstant affine extension but is evaluated only there). Split into its three signs. The static X retains distinct root identities, actual unactivated cap feasibility at roots without cap variables, the sign, the fixed-mark distance equalities and all required fixed leg-mode exclusions. For a variable cap, defer its inequality to that variable's local piece list. A fixed edge midpoint has cap zero, no activation exclusion and no cap variable.

For each mark variable use the same local route-side/minimizer disjunction as Theorem F. The mark coordinate z=2w+r has guessed parity. The local equality d_s(q(x))-d_s(u)=delta(x), the route inequalities, and any leg-mode exclusion have coefficients on x in {-2,-1,0,1,2} and even coefficients on w; their integer solutions in x form a constant-size union of intervals with unary-affine integer endpoints and unary conditions. For a cap variable use the same inequality a_v>=max(+/-delta(x),0)+e, where e=0 for ordinary and e=1 for edge pendant queries. Its root identity is fixed throughout the scenario, either u or the singleton interval of the other query. On each sign the inequality is unary or a unary-affine bound on x. All other variables contribute full intervals.

There are O((|H|+c)c) scenarios, including both orders as needed by fixing one endpoint of every potential tie. No restriction on delta magnitude is used here.

### 3.2 All remaining pairs

For each signed gap delta in {0} union {+d,-d:d in D}, and each ordered pair I,J of reference-affine intervals, equality at the reference forces

    d_0(y)-d_0(x)=delta,
    y=(a_I a_J)x+a_J(b_I+delta-b_J).

Thus there is again just one integer query parameter x. Construct X exactly as in the earlier bounded-depth scenarios, excluding H union A_0 and all isolated roots pointwise, requiring actual unactivated cap feasibility, distinct root identities, fixed projection equalities and fixed leg-mode exclusions. The local lists for optional variables are unchanged: the same parity-based affine bounds hold no matter how large a chosen gap is. Cap variables not involved contribute the entire interval.

There are O((|D|+1)c^2) such scenarios. The set X is allowed to be an arbitrary explicitly computed subset of the integer interval; no bounded-run assumption enters.

### 3.3 Exhaustiveness, and no false ties

Every actual collision of distinct roots must satisfy the exact exposed-query criterion of Theorem F. Neither root can be A-isolated. If one is in H union A_0, the pair appears in a fixed-root scenario. Otherwise both roots have fixed unactivated caps. Actual exposures are subsets of the unactivated intervals (leg-mode marks can only shrink them); projected marks include F. The pair is an eligible potential shadow pair in the hypergraph if its delta is nonzero. Its hyperedge is hit, but neither endpoint is in H, so |delta| is in D. If delta is zero it is already included. The pair is therefore present in the appropriate signed-gap scenario, and passes the relevant static and local tests. Conversely every x satisfying all local lists and the static X gives a distinct-root tie of actual exposed queries: take depths max(delta,0), max(-delta,0), which are in the required prefix intervals by the cap tests. The route and activation tests impose equality at every projected mark. Same-root ties have already been excluded by the local obligations and at least two distinct projections.

## 4. FPT runtime, optimization and exact counting

For each scenario there are O(c) local bound expressions and unary conditions across the O(c) variables, with a constant number of pieces per variable. Compare all relevant affine endpoints in a scenario and signs of unary conditions; this yields

    M=O((|D|+1)c^4+(|H|+c)c^3)

affine comparisons, each involving at most two variables and each comparison separately monotone. Enumerate realizable sign cells by the preceding prefix-pruned threshold-SAT procedure. The arrangement bound in O(c) dimensions is (M+1)^{O(c)}; gapped domains do not increase the number of real sign vectors. Within a cell, intersect one local piece per variable: if nonempty its lower/upper endpoints are unary-affine functions f(w_i),g(w_j) chosen by the signs. Avoiding X is the condition next_X(f(w_i))>g(w_j), a separately monotone binary relation if the variables are distinct, or unary otherwise. All sign restrictions, ordering constraints and whitelist restrictions are in the same monotone-CSP form. Apply the weighted four-orientation contraction lemma and red-component DP, including local multiplicities.

The number of optional type/mode/parity guesses is c^{O(c)} (at most 20c optional marks; all coordinates are in their own ordered domains). Reference enumeration is a polynomial factor. Fixed-root and gap scenarios depend only on a deterministic cover, not on solutions. Include the O(c) variable-cap roots and local compulsory baseline costs/multiplicities. Since |H|+|D|<=3kappa, the resulting bound is (c+kappa+2)^{O(c)} times polynomial input size. Positive-cost counting is unchanged: each normalized optimum has at most 20c optional projected marks; deterministic reference, ordered distinct projections, unique modes, local multiplicity factors and disjoint sign cells represent every actual optimum exactly once. Repeating a collision in two scenarios only repeats a constraint and does not change counts. The polynomial arithmetic bound is unchanged. This proves Theorem G.

## 5. Relation to previous parameters and strict separation

For the threshold L>=0 in Theorem F, let p count nonisolated unbranched roots with h_v>L. After excluding A_0, every eligible pair with |delta|>L has one unbranched vertex root with h_v>L, since a root must supply an exposed depth at least |delta| and midpoint roots have cap zero. Thus selecting the L positive gaps 1,...,L plus the p long nonisolated roots is a cover. For every reference considered above,

    kappa(s_0) <= L+p,

and consequently kappa <= min_L (L+p). This strictly generalizes Theorem F, without worsening its asymptotic parameter dependence.

For a concrete strict separation, take a cycle of length 2m (m>=2) with two antipodal vertices a,b. Attach two leaves at each of a,b, forcing A={a,b}; attach a single path of length H>=m to every other cycle vertex. The graph has c=1. Use a as reference. Parameterize the two a-to-b arcs by distance x from a. At geometric position x the pair of geometric distances is (x,m-x); vertex positions are integral x, midpoint positions half-integral. Equal normalized profiles against A require equal x, so distinct shadows are the reflected points on opposite arcs at that same x. The integer base-distance adjustment for an edge midpoint is -1/2 for both coordinates; mixed vertex/midpoint shadows cannot have equal x. Every distinct eligible pair has delta=0. Thus the hypergraph is empty and kappa=0 for ordinary and for edge resolution. All 2m-2 unbranched roots are nonisolated, and min_L(L+p)=min(H,2m-2) grows unboundedly. The number of runs can also be made unbounded by varying the long hair lengths, without changing the shadow-cover argument.

More generally, any small set of possible nonzero normalized gaps, or small vertex cover of the remaining eligible-pair graph after those gaps are removed, suffices; the greedy hypergraph cover handles both simultaneously. The theorem does not claim FPT in cycle rank alone, consistent with the earlier W[1]-hardness construction.

## 6. Scope and review

The new ingredients are the static eligible-pair hypergraph, its constant-factor cover via disjoint triples, and the proof that fixed-root or fixed-gap scenarios cover every actual tie. All weighted tree normalization, robust optional-mark compression, affine endpoint sign-cell machinery and weighted ordered-domain CSP optimization are explicitly proved in the preceding manuscripts. Independent review should examine the reference-dependent definition when A is empty, the integer midpoint-base convention, the nonzero-gap prefix interval condition, the inclusion of midpoint root tokens, and the counting disjointness. No external priority claim has yet been independently established, and the entire graph algorithm is not Lean formalized.
