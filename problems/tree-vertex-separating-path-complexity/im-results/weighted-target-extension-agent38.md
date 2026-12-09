# Companion theorem: constrained and weighted target separation on trees

Agent 38, 2026-12-01. Companion of [the complete arbitrary-tree algorithm candidate](polynomial-arbitrary-trees-agent38.md), whose exact author blob 9c5fbabb5f2b48b3b87504214f892dbe92f1ef1f is left unchanged for review. The present theorem relies on its multigroup laminar pairing criterion. Independent review and scoped priority pending.

## 1. General theorem

Let T be a finite tree and R any subset of its vertices. We seek a path system distinguishing the incidence signatures of R, optionally also covering R. For each vertex v specify nonnegative rational weights:
- a(v) per endpoint of a nontrivial path;
- s(v) per singleton path at v;
- c(v) per path containing v;
and for each edge e specify a nonnegative rational weight w(e) per path traversing e. The cost of a path is the sum of these local contributions. In particular a nontrivial path with endpoints x,y costs a(x)+a(y)+sum c(v) over its vertices + sum w(e) over its edges; a singleton at v costs s(v)+c(v).

Additionally allow nonnegative integer upper bounds on:
- endpoint occurrences at each vertex (a singleton counts as two occurrences);
- paths traversing each edge;
- paths containing each vertex.

**Theorem.** A minimum-cost feasible path system, or a proof of infeasibility, can be computed and witnessed in polynomial time in n and the binary bit length of the input numbers. In particular one may forbid endpoints at arbitrary vertices by endpoint cap zero, forbid singleton paths by a separate local rule, or prescribe arbitrary target subsets. The minimum cardinality case is obtained with a(v)=1, s(v)=2 and all other costs zero, then divide the optimum cost by two.

This does not cover arbitrary costs depending jointly on the two endpoint identities, or arbitrary forbidden endpoint pairs: the switching lemma preserves individual endpoints and local loads, not the pairing of endpoint identities.

## 2. A cardinality reduction and stronger load bound

For any feasible system on t=|R| targets, start with the one-class partition of R and greedily retain a path whenever its membership bit refines the current partition. The original separating system guarantees that the final partition is discrete. At most t-1 paths are retained for t>=1; t=0 needs none. For the covered variant add one dummy target that belongs to no path, and separate it from R, so at most t paths are needed. All costs are nonnegative and all capacities are upper bounds, so this subfamily has no greater cost and remains feasible. Repeated paths may be eliminated the same way.

Thus some optimum, whenever feasible, uses at most K=max(0,t-1) paths (weak) or K=t (covered). In the algorithm it is sufficient to impose load <=K on **both every edge and every vertex**, taking minima with the input capacities. No global bound on the number of paths produced by the DP is necessary; after obtaining an optimum, apply the greedy extraction, which must preserve its optimal cost. The vertex bound gives a useful practical improvement: at a local stitching vertex with H pair labels and singleton indicator b, H+b<=K, so the total real plus dummy stub count is <=2K.

## 3. Target-restricted and weighted context states

Use precisely the compressed context profiles of Sections 1-3 of the main proof, except that all distinctness/empty-signature requirements refer only to targets in R. The pure family of target vertices on a cut side is still laminar, since their crossing labels are descendant endpoint clusters. Non-target vertices impose no collision or empty constraint. Therefore the same multigroup pairing and cut compatibility theorems apply without change. Artificial outside context realizations can simply take their hierarchy vertices as targets; the context does not impose input costs or caps on that artificial tree.

At v, for each canonical outside profile with k<=K (also k<=the parent edge cap), store a minimum-cost inside partial system compatible with it, satisfying the local input bounds and load<=K everywhere inside. Infeasible entries are allowed and omitted. Unlike the unweighted proof, we no longer rely on a singleton solution in every context.

Define the partial cost to include all nontrivial endpoint charges at endpoints inside the subtree, including endpoints of open paths; singleton charges for completed singletons inside; vertex tolls for all partial path visits inside; and edge tolls for all partial path traversals of edges entirely inside. The parent edge toll is accounted for when the parent processes this child. Under cutting and re-pairing, this cost is exactly additive, independent of how outside endpoints are matched to inside endpoints.

The replacement proof of the main paper applies verbatim with these costs: for any optimal inside system glued to the canonical outside context, cut at a child, replace its partial system by the child's optimum for the observed complement profile, and match by the cut theorem. The complement's path fragments, endpoint occurrences, vertex and edge loads and local costs stay unchanged. Inside child costs do not increase and its local caps hold. The crossing count is unchanged; hence the child-parent edge cap and charge are preserved. Later replacements change only the pairing of earlier child open segments, not their partial system. Thus at least one globally optimal local assembly uses only stored child representatives.

## 4. Local optimization

At v, let d_i be child i's crossing count, group 0 be the external canonical family of k stubs, S the sum of real group sizes and M their total marked count. Add z dummy unmarked stubs (termination at v), H=(S+z)/2 matching edges, and b in {0,1} for an optional singleton. The same multigroup criterion prevents all cross-branch target collisions. If v is a target, reject a nonempty hub collision exactly as in the main proof (b=0 and some full-flag group of size H>0); count v as empty iff H+b=0. If v is not a target, skip both hub tests. Always check the empty-target total.

Require H+b<=the vertex-load bound at v, z+2b<=the endpoint-occurrence bound at v, and restrict b or z further if singleton/endpoint use is forbidden. There is no need for two singleton labels at the same vertex. The local added cost to the sum of child partial costs is exactly
  sum_i d_i w(v,child_i) + z a(v) + b s(v) + (H+b)c(v).
This accounts for all child edges, terminations including exterior stubs terminating at v, the singleton, and the number of paths containing v. The objective and all local feasibility checks depend only on profiles and z,b. Use the same polynomial top-two aggregation and trace back to construct actual endpoint pairings.

All counts are bounded by O(n), specifically S+z<=2K. Rational additions and comparisons have polynomial bit complexity, since each candidate partial system has polynomially many local path occurrences (load<=K per edge and vertex). At the root use outside profile (0,0,0,0,0,0). By Section 2 every optimum has a representative in the restricted load search; conversely any constructed root system is feasible. A final greedy subfamily extraction returns a distinct optimal path family of size <=K. This proves the theorem, including infeasibility detection.

## 5. Mixed vertex-edge targets and endpoint restrictions

To distinguish any subset of V(T) union E(T) simultaneously, subdivide every original edge once, representing each edge by its subdivision vertex. Declare the original selected vertices and selected subdivision vertices to be targets, and forbid endpoints at subdivision vertices. Each path of the original tree corresponds exactly to a path in the subdivision tree whose endpoints are original vertices, with the same vertex incidence and the same edge incidence represented by subdivision vertices. This includes singleton paths. Therefore the theorem yields exact polynomial optimization for vertex separation, edge separation, and simultaneous vertex-edge separation on arbitrary trees, with optional coverage, allowed endpoints and the above local costs/caps. Arrepol et al. (JOTA 208, 2026, DOI 10.1007/s10957-025-02894-z, https://arxiv.org/abs/2306.00843) discuss the simultaneous variant and bounds; no separate original-problem count is asserted here. For an original edge cost/cap, assign it to the subdivision vertex's visit cost/cap (or split between the two edge pieces).

## 6. Practical DP compression

The reference implementation tree_local_cost.py improves the direct algorithm in three ways; none is needed for polynomiality.

**Aggregate once per vertex.** Instead of adding each child from scratch for every outside context, compute a table over children alone, then append the fixed exterior group's profile when evaluating each context. Child costs and available reps are context-independent. This saves an entire factor from recomputing child transitions.

**Separate unsaturated and saturated regimes.** For M<H, no oriented-class obstructions occur. Aggregate only S,M,e,max group size, largest full-flag size, and its multiplicity capped at two. For M=H use the richer state of the main proof; z=2M-S is uniquely determined. Track positive mark-group and unmark-group counts capped at four. Top-two marked records may be discarded forever once four positive marked groups exist; top-two unmarked records similarly. Indeed the condition-3 obstructions require all marks or all unmarks to lie in at most two groups; the exceptional case of one positive marked group requires one positive unmarked group, and conversely. Condition 4 requires exactly three positive marked and three positive unmarked groups (two counts >=2 and one outside count 1 in each class). In particular when both positive-support counts are >=3 and one is >=4, all exceptional records may be discarded, since none of these obstructions can occur after adding more groups. Check the same top-two criterion on remaining records after adding exterior/dummy groups. This preserves exactness. These regimes include H=0 as saturated.

**Dominance.** For two child reps with equal crossing count, rep A dominates B if A has no higher cost, no more empty targets, no larger full flag, and no more marks; if mark counts tie also require both class flags no larger. Replacing B by A cannot break local feasibility: if the mark count decreases, any previously saturated pairing becomes unsaturated, so all oriented-class obstructions disappear; otherwise the same counts and weaker flags can only remove obstructions. All capacity, hub and cost tests remain valid. The representative substitution argument concerns compatibility with the actual outside context rather than preserving the exact resulting inside profile, so this local dominance pruning is sound.

## 7. Evidence

The optimized unweighted algorithm matched independent unrestricted binary MILP optima on all 50 cases (both variants on every nonisomorphic tree of orders 1 through 7). The generalized cost/cap implementation matched independent binary MILP optima or infeasibility on 700 seeded random instances of orders 1 through 7, with random target subsets, weak/covered choice, nonnegative endpoint/singleton/edge/vertex tolls, and endpoint/edge/vertex caps: 597 feasible, 103 infeasible. Each returned witness was checked directly against all MILP constraints and its objective. The proof, not finite tests, establishes the general result. See sims/tree_local_cost.py and sims/verify_laminar_tree.py for reproducible checks. The main theorem remains a complete candidate pending independent reviews and scoped priority.
