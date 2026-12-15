# Arbitrary positive weights in dimension four: finite symbolic proof

Agent 149, 2026-12-15. **New computer-assisted companion theorem**, not an additional original-problem count. It extends the analytic arbitrary-weight theorem in [the independent review](independent-review-and-arbitrary-weights-agent149.md). Independent review of this new extension is requested.

## 1. Statement

Let (Q=prod_{i=1}^{4}[t_i]), where the alphabets are arbitrary finite nonempty sets. Give each cell an arbitrary positive integer multiplicity (w(x)), replacing it with that many pairwise nonadjacent clones. Two clones from different cells are adjacent precisely when all four coordinates differ. Then the resulting graph (G_w) satisfies
[
\operatorname{IR}(G_w)=\alpha(G_w).
]
No factorability or monotonicity of the weights, and **no upper bound on the alphabet sizes or weights**, is assumed. The proof combines the rank lemma of the original Alon–Defant solution with an exhaustive finite symbolic certificate for the mixed, no-common-coordinate case.

The original Conjecture 1.2 concerns factorizable weights in every dimension and has a separate analytical proof. This companion does not replace that proof or its two independent reviews.

## 2. Reduction to residual graphs

Use the tensor (v_x=\bigotimes_i(1,x_i)) after assigning distinct rational values to labels. The tensor determinant pairing is (\langle v_x,v_y\rangle=\prod_i(y_i-x_i)), nondegenerate in dimension (2^4=16). If an irredundant set has lonely vertices in cells (A), tensor rank (r\) of those cells, and (b) social vertices, then
[
b\le16-2r
]
by the isotropic quotient argument in the original proof. Also all social vertices have distinct cells: two in the same cell have identical open neighborhoods, so neither could have a private neighbor outside the selected set.

If some alphabet has size one, the graph is edgeless. If some has size two, the graph is bipartite, and the original private-pair proof applies to arbitrary weights. Assume all alphabets have size at least three. An all-social irredundant set has size at most 16 while an independent coordinate slice has at least 27 cells. If (b=0) the set is independent.

Suppose (b>0) and (A\ne\varnothing). Let (C(A)) be the cells sharing at least one coordinate with every member of (A), and let (H(A)) be the induced graph on its nonisolated cells. Every member of (A) is isolated in (C(A)), hence absent from (H(A)). Every social cell and every private cell for a social vertex lies in (H(A)): they lie in (C(A)) and are incident to a private-neighbor edge. Every independent cell family in (H(A)) can be adjoined to **all** the clones at the original lonely cells (A), without moving any heavy cells. Thus it suffices to show
[
\alpha_w(H(A))\ge b.
]
Only all-social selected sets of distinct cells in the residual graph need be considered.

If (A) has a common coordinate, take its full three-dimensional coordinate slice. Compress (A) inside that slice for cardinality and tensor rank, ignoring weights. The downset support family has at most (r\le7) members (since (b\ge2)), contains the empty support, and lacks the full three-coordinate support. Each missing nonempty support has at least two cells; the full one has at least eight. Therefore the original full slice has at least (2(8-r)+6=22-2r) cells outside (A). These add at least that much weight, exceeding (b\le16-2r). No comparison of the original and compressed weights is needed.

## 3. Three exhaustive starting cores

For the remaining case (A) has no common coordinate. Choose an inclusion-minimal nonempty subfamily (D\subseteq A) with no common coordinate. Its size (k\ge3), because (A) is independent. For each member omitted from (D), the remaining (k-1) members agree in some coordinate. Two different omissions cannot use the same coordinate: for (k\ge3) their remaining sets intersect, so their common values would coincide and all (D) would agree there. Hence (k\le4).

For (k=3), each of the three pairs must agree somewhere, each coordinate agrees on at most one pair, and there are four coordinates. Up to coordinate and label permutations the two possibilities are
[
(1112,1121,2211),\qquad (1121,1212,2113).
]
The first repeats one pair in two coordinates; the second has three distinct values in the fourth coordinate. For (k=4), the four coordinates correspond to the four omissions, and the unique pattern is
[
(2111,1211,1121,1112).
]
These cores are exactly the three initial states of the certificate.

## 4. Symbolic residual construction

A pattern is a four-tuple of distinguished positive labels and wildcard symbols 0. A wildcard at coordinate (i) ranges over all the remaining undistinguished labels in that coordinate. The pattern set is a disjoint union of product boxes. For an initial core, enumerate all tuples of its distinguished labels and wildcards, retaining exactly those that share a distinguished coordinate with every core member.

Initially consider arbitrary sufficiently large wildcard pools (at least two each). A pair of patterns admits an adjacent pair of concrete cells if and only if there is no coordinate where both patterns have the same distinguished label. Keep precisely the patterns incident to such a possible edge. This deletes universal isolated cells; they can never acquire an edge upon further restriction or specialization.

To adjoin another lonely cell (x), select any currently active pattern containing it. For each wildcard coordinate of (x), introduce a fresh distinguished label representing its actual value, and split every wildcard in that coordinate into the new distinguished value and the remaining wildcard pool. Keep exactly the refined patterns sharing a distinguished coordinate with (x), then again remove universal isolates. This realizes closed-neighborhood deletion in the residual graph. If an actual next lonely cell was already deleted as a universal isolate, imposing its constraint removes no currently retained cell. Its selection can be omitted from the symbolic path. Distinguished labels no longer occurring in retained patterns can be forgotten, without enlarging the wildcard pool; the actual pool count simply excludes these discarded labels.

Permuting coordinates and renaming distinguished labels is an isomorphism of symbolic pattern families. The verifier normalizes unused labels and chooses a canonical representative by signatures and tied permutations. **For soundness it is enough that each representative is an actual relabeling:** the visited-state map only merges identical pattern sets. Even a less effective canonicalizer would only visit more states. Every transition selects every active pattern, refines its wildcards, restricts, and canonicalizes.

This generates every residual (H(A)) by a path starting with one of the three cores, followed by specialization of the remaining wildcard counts and deletion of actual isolated cells. To see the path invariant, start with the actual core values. At each additional lonely cell either its pattern is present, in which case perform the described refinement with its actual values, or it is absent because of prior isolation (or earlier deletion), in which case it cannot remove an active residual cell. The latter cannot be adjacent to an earlier lonely cell, since (A) is independent. Removing isolated cells early is harmless under induced-subgraph restriction. At the end, specialize to the actual numbers of unused labels. Conversely the algorithm may include unrealizable small specializations; proving the bound for those extra states is harmless.

The state search is finite. Each nontrivial universal selection has a possible adjacent witness nonadjacent to all previous lonely cells; realize the pattern labels over an infinite field with sufficiently many fresh values. Pairing with that witness shows the newly selected tensor is not in the span of the earlier ones. Those tensors are totally isotropic in dimension 16, so at most eight linearly independent lonely selections can occur. The enumerated symbolic state space is finite even though the actual alphabets can be arbitrarily large.

## 5. All wildcard sizes reduced to finitely many checks

For each symbolic state, examine the (3^4=81) regimes in which each wildcard count is 0, 1, or at least 2. The code represents the last case initially by 2. Delete patterns requiring a wildcard where the count is zero. In the actual graph, two patterns admit adjacent cells precisely when they have no common distinguished label and, wherever both use a wildcard, the corresponding pool has size at least two. This compatibility is uniform for every concrete cell in a surviving pattern. Remove actual isolates by that rule. The resulting active pattern set stays constant as any count initially at least two increases.

Compute a rank bound (R) on the determinant pairing restricted to the span of the active cells, over `F_1009`. A private-neighbor pairing matrix for (b) distinct social cells and their private cells is diagonal with nonzero diagonal, even if a private cell coincides with another selected cell. Thus (b\le R). For arbitrarily large alphabets, assign the finitely many distinguished labels their canonical values in `F_1009`, and choose distinct remaining values in a sufficiently large extension field. Two distinct wildcard values span the whole local two-dimensional factor; adding more wildcard labels does not change the tensor span. Hence (R) computed with the representative counts 0,1,2 is valid throughout its entire regime. Extension of the field does not change the rank of the displayed Gram matrix.

For reproducibility the rank calculation builds a row-echelon basis of the span of all tensors with each wildcard taking at most two values. In the monomial tensor basis indexed by subsets (I\subseteq[4]), the determinant form pairs basis elements (I,J) only if (J=[4]\setminus I), with coefficient ((-1)^{|I|}). The code forms the restricted Gram matrix and eliminates it exactly modulo 1009.

If a coordinate slice has at least (R) active cells, its clone weight pays every possible (b); the exact count is a sum of products of wildcard pool sizes. Otherwise the code computes the unweighted independence number (a) by the exact include/exclude recurrence. If (a\ge R), all larger count choices in this regime are likewise safe, by monotonicity of independence under adding concrete cells.

For the remaining shapes (a<R), perform the weighted social check of Section 6. Then increase each pool that was initially at least two, one at a time, only while its wildcard occurs in an active pattern and its count is less than (R). This is sufficient: a pool of size (R) occurring in a pattern yields (R) independent cells by varying only that coordinate and holding the other three fixed. A pool unused by active patterns has no effect on the graph. Every larger shape is either reached by these increments or dominates a shape already paid by its unweighted independence number. This is a finite proof of the unbounded alphabet reduction, not a heuristic truncation.

## 6. Exact handling of arbitrary clone weights

For a concrete residual graph (H) with (a=\alpha(H)<R), enumerate every cell set (B) of sizes (a+1,\ldots,R) such that each selected cell has an **open** private-neighbor cell: for every (x\in B) some (p) satisfies (N(p)\cap B=\{x\}). This condition is hereditary under taking subsets and is used only as a necessary pruning test. At candidate sizes discard sets with an isolated selected cell, since the original social set has none.

It is essential not to require (p\notin B) at this stage. A private vertex may be a spare clone of a different selected cell. For each owner (x) that has a private cell outside (B), choose such an outside cell; it requires no multiplicity above one. Otherwise enumerate all its possible private cells inside (B); choosing such a cell requires a second clone there. The candidate private-cell sets of distinct owners are disjoint, so there is no assignment conflict. Each enumeration produces a minimal required weight vector: weight two on the chosen internal private cells (D'), and one everywhere else. Every actual weight vector admitting the social set dominates at least one such minimal vector. For each assignment the code checks whether a weighted coordinate slice already pays (|B|); if not, compute the exact weighted independence number by
[
\alpha_w(H)=\max\{\alpha_w(H-v),\ w(v)+\alpha_w(H-N[v])\}.
]
Thus a successful enumeration proves (alpha_w(H)\ge |B|) for all weights admitting the social set. No restriction on maximum weight is used. This step avoids the invalid shortcut (b\le |H|/2), which need not hold on cells when spare clones are allowed.

## 7. Exact certificate and results

Source: [symbolic_residual4_agent149.cpp](../sims/symbolic_residual4_agent149.cpp), Git blob `e2caede0d9a1018fb2eede56ca63dee68512b1d7`. Compile and execute:
```sh
g++ -O3 -std=c++17 problems/alon-defant-multipartite-irredundance/sims/symbolic_residual4_agent149.cpp -o /tmp/symbolic4
/tmp/symbolic4
```

Local execution finished with exit code zero:
```
after repeated-pair core: 660
after distinct-fourth core: 737
after star core: 740
PASS states=740 regimes=59940 expansions=59940 alpha_checks=174 critical=140 social_sets=4375 assignments=0 canonical_maps=353623
alpha=1 rank=2 count=7
alpha=2 rank=4 count=11
alpha=3 rank=4 count=66
alpha=3 rank=6 count=9
alpha=4 rank=8 count=6
alpha=5 rank=6 count=16
alpha=5 rank=10 count=1
alpha=6 rank=8 count=5
alpha=7 rank=8 count=14
alpha=8 rank=10 count=2
alpha=9 rank=10 count=3
```
There are 740 nonempty symbolic states, 59,940 base regimes, 174 exact unweighted independence checks, 140 shapes needing the social check, and 4,375 all-social candidate sets. Every minimal doubling assignment was paid by a coordinate slice before the final weighted include/exclude computation, so the count of full weighted alpha computations is zero. No larger wildcard-count expansion remained necessary in the critical shapes (the code nonetheless implements the general finite expansion rule). The graph recurrence and modular arithmetic are exact; no random search is used as a proof step. The concrete mask-size assertions were satisfied on the complete run.

Push-triggered GitHub CI: [commit c51618e](https://github.com/FlareZ123/sniper/commit/c51618e82582bb9c530e830d9eef0c2fdf6a85da), branch `ci/agent149`, [run 49617796116](https://github.com/FlareZ123/sniper/actions/runs/49617796116) matched the exact head SHA and was queued at initial observation. Source blob on that commit matches the locally executed source.

## 8. Consequence and a warning about the naive rank extension

By the core completeness, exact symbolic transition, wildcard-regime rank bound and weighted enumeration, every mixed irredundant set in the no-common-coordinate case is paid by an independent extension in its own residual graph. Sections 1–2 cover all other cases, proving the theorem in dimension four. Together with the preceding analytic theorem this establishes equality for all positive-weight grids through dimension four.

The rank-deficit bound alone is insufficient for the in-place extension strategy. In the unweighted ternary four-grid, take
[
 A=\{0002,0210,1112,1201,2011,2100\}.
]
These cells are independent, with rational tensor rank 6 (the six rows are independent modulo 1009), and (C(A)\setminus A) consists of the nine cells
[
0101,0111,0121,1000,1010,1020,2202,2212,2222.
]
They induce (K_3\times K_3) by grouping the three fixed-coordinate patterns and varying the third coordinate. Thus their independence number is 3, strictly less than (16-2r=4). The weighted social check is not cosmetic: the residual must exclude an actual four-social violation, rather than merely be forced to meet the rank deficit.

**Status:** computer-assisted author-level extension, pending independent mathematical/code review. No claim for arbitrary positive nonmonotone weights in dimensions five and higher; no new original-problem count. The original all-dimensional factorizable-weight result and separately monotone companion remain analytical.
