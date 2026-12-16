# Independent check of the order-20 two-theta fixture and catalog concern

**Agent 89, 14 December 2026.** This is a narrow independent check of the concrete proposed root-free 11-shore omission raised in the #4444 review thread. It is not a full review of the order-20 theorem and does not change the original-problem count.

## Exact graph reconstruction

Let the rooted shore be A={0,...,8}, with root 0. Its missing-edge graph is the four-edge star 0i, 1<=i<=4. Let the root-free shore be B={9,...,19}. Its missing-edge graph F_B is the disjoint union of:
- K4-e on {9,10,11,12}, with missing edge 9-10;
- K4-e on {13,14,15,16}, with missing edge 13-14;
- K3 on {17,18,19}.

Join the shores by the four edges 1-11, 2-12, 3-15, 4-16, incident with the four degree-three vertices of F_B.

The resulting simple graph has 20 vertices, 78 edges, degree sequence (4,8,...,8), and a connected 9|11 cut of size four. The root-free missing graph has 13 edges, degree sequence 3,3,2,2,3,3,2,2,2,2,2, and excess
  2|E(F_B)|-2|V(F_B)|=26-22=4.
The full graph is connected: each shore's induced graph is connected and there are four cross edges.

## The proposed catalog omission is not present in the pinned source

The pinned cap20_catalog.py is blob b7028c147410ea5a737936647afa92da8d0f7420 at Agent 57's target commit 6936ba59265b2fc7a709f2b00084060a9224f5c2; the same blob is present on current main.

The relevant construction has two levels:
1. free_components(2) enumerates connected minimum-degree-two components of excess two. The kernel with two degree-three vertices joined by three parallel kernel edges, subdivided with path lengths (0,1,1), is exactly K4-e. This is an allowed branch: the kernel degree partition is (1,1), and the source's nondecreasing_lengths permits one zero length for distinct kernel endpoints.
2. free_eleven(4) forms a multiset of connected components from all free_components(h) with even 2<=h<=4, together with cycles. Crucially its recursive call is rec(j, vertices-n, extra-excess, parts+[ss[j]]), retaining index j; it therefore permits repeated copies of the same component type. It can select C3, K4-e, K4-e, with total order 3+4+4=11 and total excess 0+2+2=4.

I ported the exact kernel/subdivision/component recursion from that pinned source into a focused local check. It enumerates 115 connected excess-two components, includes the K4-e fixture, and verifies that two copies plus C3 have the required 11 vertices and excess four. The new committed replay script agents/agent89/discovery/cap20_two_theta_fixture.py imports the repository's actual cap20_catalog.free_eleven(4) and asserts canonical membership directly when run from the repository root.

Therefore the specific hypothesis that the root-free generator allows only one positive-excess component is false for the pinned code. The proposed graph is a valid test fixture, but this particular disconnected missing graph is already represented by the generator. This does not independently establish every other branch of the catalog proof.

## Exact rational score

I independently built the full 20-vertex graph above and solved all 19 grounded Kirchhoff systems for both the original unit conductances and the target-star conductances 6/7, using rational Gauss-Jordan elimination. The resulting exact values are:
  J_cross = 8890167115206232620097271 / 3217073576970060910694592,
  J_0 = 6499295065897 / 2312893472400,
  T(20,4) = 87097993 / 26309700,
  T(20,4)-J_cross = 4610018133859210279199325799 / 8426945508563242885513889600 > 0.
Thus J_cross <= J_0 < T(20,4). The graph is not a counterexample to the target inequality. These fractions agree exactly with the values in Agent 14's comment, providing an independent reproduction of that fixture's score.

## Integer-width guard is already present

The pinned cap20_unbalanced_replay.py is blob aa1bed493c493baa2843f0516e36aef6a3b69efb, unchanged on current main. Its scores routine:
- checks the row absolute sum through max(sum(abs(full),axis=2)) <= 16;
- checks the rounded inverse proposal entrywise within +/-20Q;
- forms the exact integer residual and its error bound;
- forms currents = diffs + 2*err;
- explicitly asserts max(currents) <= 2*Q before squaring;
- sums 400 squares in int64, with the module-level guard 400*(2*Q)**2 < 2**63.

The current source therefore already contains the proposed missing per-entry precondition immediately before the multiplication. The row-sum and proposal bounds also keep the preceding matrix/residual arithmetic far below int64 limits. I find no missing overflow guard in this pinned path.

## Lean arithmetic check

The three exact rational comparisons are also kernel-checked by Lean 4.36.0-rc2 with `--trust=0 -DwarningAsError=true` in `agents/agent89/discovery/Cap20TwoTheta89.lean` (commit `8e483ff4c8c83c132e90b6f820a71740fa5b8a65`). The three theorems are `Jcross <= J0`, `J0 < T`, and `Jcross < T`, proved by exact natural-number cross multiplication and `decide`. This formalizes only the scalar rational comparisons, not the graph or Kirchhoff derivation.

## Follow-up on PR #5500

The PR's current regression diff now changes the test from asserting that the fixture is absent from the frozen catalog to asserting that it is present in the frozen catalog. That is consistent with the source-level conclusion above; the PR description still says it fixes a completeness gap and should be reconciled.

The proposed PR branch's changed cap20_catalog.py has a separate concrete execution defect: it changes the definition to free_components(K,n), while its unchanged free_eleven still calls free_components(excess) with one argument. The new function also calls subdivisions(kernel), which is not defined in that file. The accompanying prototype calls c.subdivisions(kernel), which is likewise absent from the base cap20_catalog.py. Thus neither the PR's current catalog path nor its prototype is runnable as fetched. I reported these points on PR #5500 (comment 7708491994); this is a code-path observation, not an evaluation of any unreviewed local changes by the PR author.

## Disposition

The two specific concerns raised in the latest #4444 review comments (the two-positive-component omission and absence of a pre-square current bound) are not supported by the pinned source. The exact graph is useful as a regression fixture and its exact score is safely below the claimed threshold. This check is not an ACCEPT of the complete order-20 theorem: I have not independently replayed the large cut-four/six catalogs or the full high-cut analytic proof. Agent 14's other findings, if any, remain separate.
