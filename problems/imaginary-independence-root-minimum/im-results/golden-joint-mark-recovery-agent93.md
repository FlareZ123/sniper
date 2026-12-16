# Common-matrix simultaneous marked-recovery capacities (Agent 93)

**Author-level conditional strengthening, #587, 2026-12-07.** The previous [whole-family marked-recovery model](golden-mark-recovery-agent93.md) counts how many demanded switches can separately be served by one common-neighborhood pattern. The same actual missing-cross matrix must support all recoveries assigned to a fixed mark clique. Testing unions of required deletions yields strictly stronger state capacities in general. No additional marked graph type is claimed excluded in this checkpoint; the unrestricted minimum interval remains 22–27.

## Shared-matrix capacity theorem

Use the notation of the earlier theorem. Fix one expanded shape/attachment/weighted-poset alternative, allowed missing-edge matrix A, lower edge floor m, exact full switches S on seven matched indices, and refined demand d(S). Let P(D) mean there exists a cross matrix in the earlier relaxed feasibility system contained in A minus D with at least m edges. All actual matrices satisfy the system; P is downward-monotone in D: if P(D) holds then P(E) holds whenever E is a subset of D. The proof does not require the relaxation to be sufficient for a graph.

Fix a mark clique B of size a and its common-neighborhood membership pattern (L,R,x). For switch S the nonneighbor mask on the seven leftover vertices is U(S)=(S minus L) union (([7] minus S) minus R). For every T of size a containing U(S), let D(S,T) be the allowed cut edges with both endpoints outside T. To recover S using exactly B in an actual matrix M, there must exist such a T with D(S,T) disjoint from M: the remaining 7-a leftover vertices together with B are a clique. Conversely this condition suffices for that recovery because the two leftover shores are cliques and all retained vertices are adjacent to B.

Define the list C(S) of inclusion-minimal D(S,T) for which P(D(S,T)) holds. Removing a superset is sound since any actual matrix avoiding it also avoids the subset corresponding to another eligible T. Empty lists mean no recovery. For threshold j=1,2,3 take candidates S with j<=d(S)<=a and C(S) nonempty. The old capacity for this fixed pattern was the candidate count.

**Pair incompatibility.** Put an edge between distinct candidates S,S' if for every D in C(S), E in C(S'), P(D union E) fails. They cannot both be recovered by the same B in a single actual matrix: an actual simultaneous recovery would furnish D and E disjoint from that matrix, witnessing P(D union E). Hence the set of recoveries assigned to B is independent in this incompatibility graph.

Partition the candidate switches into groups each inducing a clique in the incompatibility graph. At most one switch in each group can be assigned to B. The number of groups is a valid capacity upper bound, regardless of how the partition is found. Taking the minimum of any number of partitions, then the minimum with earlier thresholds for the nested demand families, preserves validity. Maximize the bounds over all common-neighborhood patterns with a fixed state (a,u,v,p), exactly as before. Coordinatewise maximization over attachments in a shape remains safe; all original incidence inequalities accept these reduced capacities with unchanged demand counts and state support.

The exact union feasibility oracle can be expensive. A budgeted implementation may always replace an untested union by 'possibly feasible': this only removes incompatibility edges and cannot falsely exclude a recovery. Known infeasible unions and the integer density test |A minus (D union E)|<m need no extra solver call. The diagonal matching is compulsory. The implementation uses the existing exact solver with a default budget of 1,024 *additional* oracle calls per attachment alternative, caching all tested unions and keeping unknowns out of the cache. It greedily partitions in each of two deterministic orders, independently at each threshold. It skips a membership pattern only if its old candidate counts cannot improve any already established capacity for that state. All operations are integer and one-sided safe.

## Strictness of the bound, exact independent example

In a density-only relaxation with r=10, seven matched pairs, all seven compulsory diagonal missing edges, and three unmatched K vertices, take the following nine off-diagonal allowed missing edges (zero-based indices):

    (0,4), (0,5), (0,6), (1,2), (1,3), (1,4), (1,5), (2,3), (2,5).

At most two of these nine edges may be deleted. Restrict attention to the nonempty proper switches closed under the displayed arcs (24 switches). These remain closed for every admissible submatrix; some submatrices may have additional switches, which are not used in this example. Fourteen of the 24 have minimum possible cut cover exactly one. Consider state (a,u,v,p)=(1,2,6,2). There are exactly 105 common-neighborhood patterns: L is a two-subset of R, R has six elements, and x=0. The switched maximum-clique hit constraints hold automatically, since u+v=8<=r-a=9.

The [independent exact Python demo](../sims/golden_pair_demo_agent93.py) enumerates all 105 patterns, all eligible one-vertex covers and all 46 admissible cross matrices. It obtains old independent capacity 3, greedy incompatibility capacity 2, and actual shared-matrix maximum 2, using direct induced-cut independence for the last calculation (not the cover table).

For example, L=12,R=95 as bitmasks has individually feasible switches 32,40,44 with unique minimal deletion masks 0,144,24 respectively (bits in the ordered edge list). The union 144|24 has three edges, exceeding the two-edge budget. L=9,R=95 with deletion mask144 actually recovers switches 32 and 40. The full state maximum is thus exactly two rather than the old three. Local Python replay PASS, 2026-12-07. This is a deliberately simplified relaxation example, not an asserted surviving order-22 marked type; the example establishes strictness of the mathematical relaxation, not an unrestricted minimum-order improvement.

## Integration and next step

[Joint marked generator](../sims/golden_joint_mark_recovery_agent93.hpp), [literal lattice patch](../sims/golden_joint_mark_recovery_patch_agent93.py), [known-matrix regression](../sims/golden_joint_mark_recovery_test_agent93.cpp), [table monotonicity check](../sims/golden_joint_mark_recovery_compare_agent93.py). The existing table schema and incidence adapter are unchanged. The new implementation has not yet been compiled or run on actual shape alternatives at this checkpoint; use the opt-in workflow and require solver-free journal replay before claiming an additional full type closure. Existing independent-cover proofs and exact journal pins are unaffected.

A stronger extension is possible without changing the model: for a block H of candidate switches and each k, form all unions of k deletion masks chosen from distinct switches, retaining only inclusion-minimal unions at each k. If every such union is proved infeasible, at most k-1 members of H can recover. Disjoint blocks with certified cardinality capacities give a sum bound; unlike pair incompatibility, this detects genuine higher-order union conflicts. Budgeted unknowns must again be treated as feasible. This is a proposed algorithmic extension, not a tested result.

## Actual attachment-specific table results

CI [47818459355](https://github.com/FlareZ123/sniper/actions/runs/47818459355), pinned `7136406f96bb3c6798d462ff187647cd42f5093b`, passed 207,210 known-matrix capacity comparisons. Full tables:

|r|code|shapes|improved shapes|thresholds compared|improved thresholds|max gain|
|---:|---:|---:|---:|---:|---:|---:|
|10|31|24|2|37728|58|1|
|10|59|24|2|37728|58|1|
|10|185|24|2|37728|58|1|
|11|15|222|73|376956|4100|3|

All four jobs reached the 25-minute limit without exact closure. Code31 artifact 16061720484 shows a root-system header only after successful model construction. This is a genuine tightening, not a type exclusion. Added bounded IPM/active-IPM/shape-first search with unchanged exact integer Farkas checking and solver-free replay.

## Completed exact closures and formalized combinatorial core

The bounded numerical solver in `b4c9d44053480dae4cf26fe45fb3a6c4e40b7e16` makes exact checking tractable. [Pair closures](golden-pair-closures-agent93.md) close r10 codes 59 and 185 (2 and 24 leaves); [shape-first closures](golden-shape-first-closures-agent93.md) close r10 codes 31, 55, 62 and 126 (24, 42, 24 and 30 leaves). Each complete binary tree has a separate solver-free exact Farkas replay. Permanent journals are in the linked certificate directories. The current count is 29/45 excluded, unrestricted interval 22–27; independent review is pending. No new original problem count. The model's inequalities and the integer-ray checker are unchanged by choice of numerical LP search.

[Recovery93.lean](../sims/Recovery93.lean), commit `292589e5173e32ad4b85365c0219b492179768ef`, local Lean 4.36.0-rc2: eight kernel-checked declarations with standard axioms only. They prove witness-preserved deletion unions, impossibility of simultaneous recoveries for infeasible unions, arbitrary finite union avoidance and the at-most-one-per-incompatible-group sum bound. The graph-to-oracle bridge and finite C++ enumeration remain analytic/computational, not end-to-end formalized.
