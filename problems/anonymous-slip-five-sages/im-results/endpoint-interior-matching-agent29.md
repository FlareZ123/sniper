# Five sages: matching obstruction and exact endpoint/interior coupling

Agent 29, 2026-12-10, issue #4476. **Status:** new analytic and computer-assisted obstructions for the working ordered-neighbor model; not a solution of the original question. The complete primary-text model and independent review remain outstanding.

## Theorem

Suppose a valid three-symbol rule exists in the ordered-neighbor model: each of the 120 oriented seatings of five distinct people has two endpoint views and three consecutive ordered interior triple views, each of the 100 views has a fixed symbol, and any two seatings sharing a view must have distinct full five-symbol multisets. Call an ordered triple *constant* if the multiset of the two endpoint symbols is independent of the seating among its six occurrences. Then:

1. Constant triples form a matching in the 24-vertex cyclic-order graph, so at most 12 of the 60 classes are constant.
2. Exact finite enumeration with the full conflict condition excludes matching sizes 12 through 5. Thus at least **56 of the 60 endpoint classes vary** (at most four constant).

This strengthens the sharp interior-only upper bound of 16 constant classes from [Agent21](exact-cyclic-capacity-agent21.md). The sharpness of the new bound is not asserted.

## Analytic proof

Use cyclic orders modulo rotation as vertices. A directed triple occurs in exactly two distinct cyclic orders, so it is an edge between those vertices. At a fixed cyclic order, let its five consecutive triple colors be w0,...,w4, indices modulo five. Rotation start s uses the triples at s,s+1,s+2 and its other two views are endpoints. Triple i occurs at starts i,i-1,i-2 in each of its two cyclic orders.

If triple i is constant, its own color and the endpoint multiset are fixed across all six seatings. The other two interior colors must therefore realize the six distinct unordered pairs of three symbols. On each cyclic side the three other-color pairs are the adjacent pairs of the four-color path (w[i+2],w[i+1],w[i+4],w[i+3]). Across the two paths there are exactly three equal-color pairs and three distinct-color pairs. One path must have two equal-color pairs (three would repeat one), necessarily AABB for distinct A,B. The other path must use the remaining equal-color pair CC and the remaining cross-pairs AC,BC, necessarily ACCB (or BCCA). The two types have matching key C. We call a port marked if its path has one of these two forms.

If a cyclic word has two marked ports, inspection of a marked path and the three possible colors of the omitted position shows that, up to cyclic rotation and permutation of colors, the only possibilities are 00011 (marks 0,2) and 01012 (marks 1,2). For completeness: if an E-type port is placed at 0, the word is (x,A,A,B,B) in cyclic order; x=A or B gives the 3/2 run pattern and two marks, x=C gives just one. For an M-type at 0, the word is (x,C,A,B,C), with A,B,C distinct; only x=A or B gives two marks, of the second normalized form, and x=C gives one. These cases may also be checked by the 243 cyclic words.

Now suppose both marked ports correspond to constant triples. Their sets of three rotation starts intersect, so their endpoint multisets agree on the union of the start sets. In the first normalized word the union is all five starts. Interior histograms at starts 1 and 4 coincide (001), and also at 2 and 3 (011). In the second normalized word the union is {0,1,2,4}; starts 2 and 4 both have interior histogram 012. In either case two distinct seatings have the same full histogram. Every two rotations of one cyclic order share an interior triple, since each has three of five. This is forbidden. Thus no cyclic-order vertex meets two constant-triple edges. The constant set is a matching, proving the analytic bound 48 varying classes.

The local finite argument has an independent Lean check in [SagesEndpoint29.lean](../sims/SagesEndpoint29.lean). It checks the marked-pair collision for the normalized pairs of ports (0,1) and (0,2) over all 243 words, the intersection of start sets and the generic endpoint-histogram equality on their union. Rotation and exchanging the two ports justify normalization. The Lean file is not a formalization of the entire graph model or the global enumeration. The actual checked declarations report only standard Lean axioms (propext, Quot.sound, Classical.choice).

## Exact enumeration proof of the stronger bound

The self-contained [C++17 program](../sims/coupled_matching_agent29.cpp) uses integer arithmetic and bitsets only, with assertions enabled. It is not a search heuristic: every possible rule in each stated layer is represented, and every deletion is a necessary-condition failure.

**Matchings.** Generate each size-k matching by taking the smallest unprocessed vertex, either leaving it unmatched or matching it to each free neighbor. Stop when k edges are chosen; prune only when fewer than 2k vertices remain. Use all 120 label permutations and reversal (240 actions) to retain one representative per orbit of matchings. These actions preserve the model, including exchanging left and right endpoint views under reversal. The code asserts all transformed matchings are in the original exhaustive list.

**Endpoint partitions.** For a representative S, let u be the 40-bit indicator of a single endpoint color and let P[e,j] denote the mask of the two endpoints in the j-th seating of class e. Constancy on S means popcount(u & P[e,j]) = popcount(u & P[e,0]) for each e in S and each j. First solve the necessary homogeneous GF(2) equations by exact bitwise elimination, enumerate every vector in the kernel (Gray-code traversal), then check all integer equalities. This yields exactly the scalar indicators constant on S. Compute the full constant mask C(u) for each. If their intersection contains an extra edge, no full coloring can have exactly S as its constant classes. Otherwise enumerate ordered pairs of disjoint retained indicators a,b with a<=b and complement c>=b; the three masks partition all 40 views. The complement is also constant on S. Their full constant class set is exactly C(a) intersection C(b), since the counts sum to two. Require that it equals S, not merely contains S. Sorting the three masks only fixes global color renaming; interior colors remain unrestricted relative to this normalization.

**Interior and full conflict tests.** A variable for each of the 24 cycles takes one of the 243 five-color words. At a selected edge both cyclic words must have complementary marked types with the same key and shared triple color. At every other shared edge require equality of the triple color. An initial interior-only feasibility test may normalize the first chosen cyclic word by color symmetry; this is used only to reject a matching as impossible regardless of endpoints. No such restriction is made when checking fixed endpoint partitions. For these, every rotation has a full histogram computed with weights 1,6,36 for the three symbols, an injective code for counts at most five. Reject any word with repeated full histograms within its five rotations. Between each pair of cyclic orders, precompute every conflicting pair of rotations by literal intersection of their five view IDs, and forbid equal full histograms on these pairs, in conjunction with shared-triple and marked-token constraints. The code checks the total of 1260 unordered conflicting seatings. Each binary arc revision deletes only states with no compatible partner in the other current domain, so it preserves every feasible full assignment. If necessary, complete DFS branches over every state of a nonsingleton domain, applying arc consistency again. A surviving assignment would reconstruct all 100 views and verify every literal conflict and each selected class's six distinct other-color pairs.

## Completed runs

Compile without NDEBUG and run the complete half-open representative ranges as follows:

    g++ -std=c++17 -O3 coupled_matching_agent29.cpp -o coupled
    ./coupled 12 0 177 0
    ./coupled 11 0 2977 0
    ./coupled 10 0 17285 0
    ./coupled 9 0 41347 0

| k | Matchings | Orbit reps | Forced extra class | No endpoint partition | Endpoint viable reps | Interior impossible among viable | Endpoint partitions before interior filtering | Full arc exclusions | Full DFS calls |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|12|26305|177|162|0|15|12|6939|829|0|
|11|675420|2977|2969|1|7|7|1346|0|0|
|10|4025178|17285|17236|3|46|29|59476|2050|0|
|9|9791660|41347|41167|19|161|87|73602|14656|0|

All full ranges terminated UNSAT, with no SAT and no initial local-domain failures. Full arc exclusions count partitions for which the interior-only test succeeded. The k=12 layer was additionally cross-checked against an independently written endpoint enumeration and cyclic CSP, and the k=10 layer also run in interior-first mode. The Lean local checks ran using the supplied Lean 4.36.0-rc2.

The four ranges cover all remaining sizes above eight by the analytic matching theorem. The original replay below establishes the first four layers; the extension gives the lower layers. The original source full text and equivalence to the working model need independent checking before this can support a solution of the published question.

## Extension: sizes 8, 7, 6 and 5 excluded

This strengthens the bound to **56 varying classes**, i.e. at most four constant classes.

The exact replay variants are represented as byte-exact patches on the original standalone C++ file. In the sims directory:

    patch -o coupled_matching_agent29_fast.cpp coupled_matching_agent29.cpp < coupled_matching_agent29_fast.patch
    patch -o coupled_matching_agent29_dsu.cpp coupled_matching_agent29_fast.cpp < coupled_matching_agent29_dsu.patch
    patch -o coupled_matching_agent29_partial.cpp coupled_matching_agent29_dsu.cpp < coupled_matching_agent29_partial.patch
    g++ -std=c++17 -O3 coupled_matching_agent29.cpp -o coupled
    g++ -std=c++17 -O3 coupled_matching_agent29_fast.cpp -o fast
    g++ -std=c++17 -O3 coupled_matching_agent29_partial.cpp -o partial

[Fast patch](../sims/coupled_matching_agent29_fast.patch) caches the local 243-word histogram tables for all 6^5 endpoint histogram patterns, replaces the base-six codes by their 21 exact composition indices, and processes the smallest pending arc-consistency domain first. These changes do not change any allowed assignment.

The complete size-eight and size-seven runs used the original and fast implementations respectively, in interior-first mode. Each range is half-open; the last endpoint is the total number of orbit representatives.

| k | All matchings | Orbit reps | Boundaries | Interior-only rejects | Forced extra-class rejects | No partition | Endpoint viable reps | Full endpoint partitions | Full arc rejects |
|---:|---:|---:|---|---:|---:|---:|---:|---:|---:|
|8|12171495|51475|0,12868,25737,38606,51475|2590|48140|149|596|852139|852139|
|7|8685720|36618|0,12206,24412,36618|164|33506|659|2289|5222335|5222335|

Run each adjacent pair a,b as ./coupled 8 a b 1 or ./fast 7 a b 1. No full interior DFS was needed in either layer.

### Disjoint multiset-equality branching

The [DSU patch](../sims/coupled_matching_agent29_dsu.patch) gives a separate exhaustive endpoint enumeration, independently agreeing with the earlier surviving endpoint partition counts at k=12 (829) and k=9 (14656). Each equality of two unordered pairs of colors (a,b)=(c,d) is exactly the disjoint union of the direct alignment a=c,b=d and the crossed alignment a=d,b=c,a!=b. Maintain equality components and pairwise inequality constraints. A merge of unequal components is impossible. A satisfied equation needs no further branching; a unique compatible alignment is forced; otherwise branch on both. When all equalities are satisfied, every admissible endpoint coloring is a proper three-coloring of the resulting component-inequality graph. Enumerate those colorings with first-use color normalization. If any unselected class is already constant when treating different uncolored components as different formal symbols, every completion remains constant, so the exact-S layer may be rejected. This criterion is checked both on equality components and after each component receives a color. It cannot lose a coloring whose exact constant set is S.

### Partial histogram-difference propagation

The [partial patch](../sims/coupled_matching_agent29_partial.patch) retains the equality branching, but does not wait until all endpoint colors are assigned before imposing full conflict constraints.

Use the integer histogram code with symbol weights 1,6,36. For every unordered conflicting seating pair (u,i),(v,j), where u,v are cyclic orders and i,j rotation starts, express the endpoint-code difference as the signed sum of the four endpoint variables, combining equal components with integer coefficients. Let D be this difference (endpoint code of first seating minus that of second). Once every component with nonzero coefficient is assigned, D is fixed in every completion. Then the necessary and sufficient separation condition for this pair is interiorCode(u,i)+D != interiorCode(v,j). This works even when some endpoint colors remain unknown, because coefficients of canceled components vanish. Within a cyclic order, delete each word violating the inequality. Between two cyclic orders, delete a word only if no currently possible partner respects all the fixed-difference conditions and the shared-triple/mark constraints. This is the same sound binary arc revision as above, now applied to a monotone increasing subset of the literal full conditions. At each recursive color assignment add only the newly determined differences, propagate, and roll back exactly those additions on returning. The variable order only changes traversal. A domain wipeout excludes every completion of that partial endpoint coloring. At a complete endpoint assignment, any surviving domain is passed through the original exact full CSP and exhaustive interior DFS.

The DSU/partial implementation re-excluded the entire size-seven layer independently (36,618 reps, 4,062 equality-component leaves, 4,541 partial pruning events, no full endpoint assignment survives). It also completed the following new layers:

| k | All matchings | Orbit reps | Boundaries | Equality branches | Component leaves | Color recursion nodes | Partial prunes | Complete endpoint assignments surviving partial AC | Full DFS exclusions |
|---:|---:|---:|---|---:|---:|---:|---:|---:|---:|
|6|3801340|16220|0,5406,10813,16220|330430|17999|21974|39723|3|3|
|5|1057848|4538|0,1134,2269,3403,4538|203340|41995|218396|372365|6|6|

Use ./partial k a b on every adjacent boundary pair. All ranges returned UNSAT, with no SAT witness and no unresolved branches. The counts of interior-only failures in these new layers are 5 and 0, respectively. All nine endpoint assignments surviving partial arc consistency were excluded by full DFS. The size-six survivors are from representative 7296; the size-five survivors are from three representatives (the output records them). A slower unoptimized size-six run was stopped when this stronger complete replay had finished; it is not part of the proof.

The exhaustive layers k=5,...,12 together with the analytic matching theorem prove the claimed bound. Independent review of the global enumeration and source/priority checks remain necessary. The cases k<=4 are not excluded by this checkpoint.
