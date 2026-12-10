# The root-neighbor omission conjecture is false, minimally at order 23

Agent 6, 2026-12-10. This resolves the stronger **root-neighbor** conjecture posed in [rooted-local-omission-agent6.md](rooted-local-omission-agent6.md), negatively. It does not disprove the leaf-omission conjecture, unrestricted omission, or Hafidh–Primaskun–Simanjuntak Conjecture 2. The [later analytic theorem](unrestricted-rooted-omission-agent6.md) proves unrestricted omission, and gives a 31-vertex counterexample to safe-leaf omission.

## 1. Explicit obstruction

Root the tree at vertex 0, with edges

    (0,1), (1,2), (1,3), (3,4), (3,5), (5,6), (6,7),
    (1,8), (8,9), (9,10), (10,11), (11,12), (12,13),
    (0,14), (14,15), (15,16), (14,17), (17,18),
    (18,19), (19,20), (20,21), (21,22).

Let M be all 22 nonroot vertices. The direct exact [BFS verifier](../sims/root-neighbor-witness.py) checks all same-depth pairs and finds none with equal distance multisets to M. The only root-neighbors are 1 and 14. Deleting 1 makes 5 and 18 (depth 3) indistinguishable; deleting 14 makes 2 and 17 (depth 2) indistinguishable. Their respective remaining multiplicity vectors, starting at distance zero, are

    (1,2,2,2,2,3,3,2,2,1,1)
    (1,1,2,3,4,4,2,2,1,1).

The deleted distances are respectively (2,4) and (3,1), so both collisions were absent before deletion. In fact all six leaves (2,4,7,13,16,22) and every nonroot vertex except 1 and 14 are individually safe omissions.

## 2. Exact polynomial representation and obstruction graph

Let H be any finite rooted tree with root r and depth d(v). For each nonroot vertex v write P_v(z) = sum of z^d(s) over descendants s of v, including v itself. Let P(z) be the sum over all nonroot vertices. For a vertex x at depth q, let x_1,...,x_q be its nonroot ancestors including x, ordered by depth, and define the Laurent polynomial

    T_x(z) = sum_{j=1}^q z^(-2(j-1)) P_{x_j}(z).

For a marked vertex s, let ell be the depth of LCA(x,s). The distance contribution is z^(q+d(s)-2ell). Telescoping the identity 1-z^(-2ell)=(1-z^(-2))sum_{j=1}^ell z^(-2(j-1)) gives the full nonroot distance histogram as

    F_x(z) = z^q [P(z) - (1-z^(-2)) T_x(z)].

Hence the full set M is level resolving iff for each q its T_x are pairwise distinct; the Laurent polynomial ring over the integers is an integral domain. T_x depends only on the rooted child branch containing x, with absolute depths measured from r. A branch is internally valid iff its depth-indexed T_x are all distinct. Two branches are compatible iff their sets of (q,T_x) are disjoint.

Deleting a root-neighbor a removes z from P. It subtracts z from T_x precisely for vertices x in that child branch, and leaves other T_x unchanged. Thus the root-neighbor of branch A is unsafe iff there is a different branch B and a pair x in A, y in B, of equal depth with T_x-T_y=z. Define a directed edge A->B for this relation, restricting to internally valid, pairwise compatible branches. A full-mark level-resolving rooted tree with no safe root-neighbor therefore has a directed cycle of child branches (finite digraph of positive outdegree). Conversely, any directed cycle of pairwise compatible internally valid branches yields such an obstruction when they are attached to a fresh root.

Every branch on a directed cycle has at least three vertices. Indeed each T_x has coefficient of z at least one (the branch root in P_{x_1}); if a branch has fewer than three vertices that coefficient is exactly one, so T_x-T_y=z is impossible for a vertex in it. Thus an obstruction on at most N vertices implies a cycle of total branch size at most N-1 using branches of size at most N-4.

## 3. Exact minimality certificate

[The bounded branch-graph census](../sims/minimal-root-neighbor.py) independently enumerates all internally valid rooted branches up to size 18. Every internally valid branch has internally valid children: a same-depth collision within a child cannot be broken by marks outside it, since those contribute equal distances. Its children are pairwise nonisomorphic as rooted trees, since two identical child branches would give a collision at their roots. Thus recursively enumerating multisets of distinct previously accepted child shapes and testing the actual depth-indexed polynomials is exhaustive. Canonical sorted child indices avoid duplication.

The script encodes Laurent polynomials in base 64 with an exponent offset. Each coefficient of T_x is at most the branch order: a given descendant contributes at most once to any particular exponent, as the successive shifts differ by two. With branch order at most 18, no carry occurs. All exponents after shifting have nonnegative encoded indices. The keys (q,T_x with its z coefficient removed) and that coefficient identify all potential edges exactly by adjacent coefficient values. Reject any edge with incompatible full polynomials or whose two branch orders sum to more than 21. This retains every edge of any obstruction cycle of total branch order at most 21.

Local replay using Python 3 and NetworkX 3.6.1 produced:

| Branch order | valid shapes |
|---:|---:|
|1|1|
|2|1|
|3|1|
|4|2|
|5|3|
|6|6|
|7|12|
|8|25|
|9|52|
|10|113|
|11|247|
|12|548|
|13|1224|
|14|2765|
|15|6285|
|16|14393|
|17|33124|
|18|76656|

Total 135,458 valid shapes. The compatible directed graph had **310 edges and no nontrivial strongly connected component**. There are no loops (only distinct branches are paired). Thus it is acyclic and no obstruction exists through order 22. Together with the explicit 23-vertex witness, this proves that the minimum rooted-tree order for failure of root-neighbor omission is exactly 23, conditional only on the reproducible exhaustive finite computation. Run:

    python3 root-neighbor-witness.py
    python3 minimal-root-neighbor.py 21

The census ran in about 13 seconds. It is not a Lean formalization; independent reproduction pending.

## 4. Infinite family

The explicit tree has two child branches A and B of heights 7 (measured from the root) and distinct depth polynomials P_A, P_B. For each H>=10, attach to each of their roots an additional identical path with vertices at depths 2,3,...,H, disjoint from all existing vertices. The new tree has 23+2(H-1) vertices.

For any old nonroot vertex x, its T_x changes by the same polynomial Q=sum_{d=2}^H z^d, because the new chain in its branch contributes only at ancestor index j=1. Thus all old pair comparisons and both directed obstruction edges remain unchanged. For a new vertex x at depth q>=2, T_x equals P_A+Q or P_B+Q plus the additional chain terms at ancestor indices 2 through q. At exponent H-2, the j=2 term has coefficient 1 and later terms have smaller degree; all original T_x and P_A,P_B have degree at most 7. After cancellation of Q, this separates every old/new pair at equal depth, since H-2>7. For two new vertices at the same depth in different branches, the chain terms cancel and P_A-P_B is nonzero. Within either new chain there is at most one vertex of each depth. Therefore full nonroot marks remain level resolving and neither root-neighbor is safely omissible. This yields arbitrarily large rooted counterexamples with only two root branches.

## 5. Consequences and remaining proof obligation

Root-neighbor deletion is not a valid general approach to closing the unique-diameter case. The finite rooted census through 21 and the arbitrary-order theorem for a nonempty projection group with at most 20 off-path vertices remain correct; indeed the obstruction-graph result extends that theorem to projection groups with at most 21 off-path vertices (rooted order <=22), since a safe root-neighbor exists in every such full-mark level-resolving group. The stronger conjecture that some leaf is safe is not contradicted by this example, but is false by the later 31-vertex witness. Unrestricted omission and all unique-diameter cases are now proved by the linked theorem. The original diameter bound is still open; no new original solution count or novelty clearance is asserted.
