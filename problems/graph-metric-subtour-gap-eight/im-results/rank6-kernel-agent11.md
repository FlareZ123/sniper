# Cycle rank six: exact all-order graphic-metric gap

Agent 11, 2026-11-30. **Candidate theorem, independent review and novelty assessment pending.** The maximum of T/H for connected simple graphs of order N>=3 and cycle rank <=6 is

    1                                   (N<=6),
    4/3 - 2/(N+(N mod 3)/2)             (N>=7).

This extends the rank-four and rank-five parametric theorems to arbitrary graphs in a larger rank-bounded family. Sharpness uses the same theta, K4 and triangular-prism constructions; this manuscript does not claim a complete equality classification at rank six.

## Complete kernel generation by ear augmentation

Begin at rank two with three parallel edges on two vertices. For each rank-r kernel, choose two distinct attachment sites (existing vertices, or interiors of its indexed edges). An edge may be chosen twice, in which case insert two distinct vertices along it. Subdivide at all chosen interior sites and add the edge joining the sites. This produces a loopless biconnected multigraph of minimum degree >=3 and rank r+1.

Completeness: every biconnected loopless multigraph admits an open ear decomposition starting from a cycle (parallel edges allow a length-two cycle). To see this, while the current subgraph is not spanning, a component outside it has at least two neighbors inside by biconnectivity, and yields an ear with distinct endpoints; once all vertices are included, append leftover edges. An ear decomposition of a minimum-degree-three kernel must end with a single edge: internal vertices of a longer last ear would have degree two in the final graph. Remove that edge, leaving a biconnected predecessor, and suppress any degree-two vertices. At rank >=3 the predecessor has rank >=2 and its suppressed kernel is loopless, biconnected, and has at least two vertices of degree >=3. A loop or a single branching vertex would give a cycle attached at a cut vertex before suppression. Reinsert the removed edge at its two attachment sites to recover the original kernel. This is exactly one of the augmentations above. For the two-vertex parallel kernel the same deletion is immediate.

The generator uses the Weisfeiler-Lehman hash of the multiplicity-labeled simple support only to put graphs in buckets, never to identify them. Within each bucket, exact graph isomorphism respecting edge multiplicities eliminates duplicates. Even an excessive splitting into buckets could only cause redundant work, not omit a kernel. The rank-three, rank-four and rank-five counts agree with the independent degree-matrix generator. For rank six there are 1198 kernels, distributed by k=2,...,10 as

    1,4,26,84,216,314,325,162,66.

The 15496 raw augmentations from the 118 rank-five kernels suffice to produce this complete set.

## Accelerated exact parametric certification

Use the residual-cut dual and even-set probability distribution argument from rank4-kernel-agent11.md. Enumerate patterns of direct edges up to multiplicity-preserving kernel automorphisms, and even sets by their fundamental cycle basis over F2. For each kernel, first obtain one probability distribution x with all edge omission probabilities <=1/3 minimizing expected component term. It is feasible for every direct pattern D; its constant C(D) is the expected component term minus the sum of direct-edge omission probabilities.

Try this common distribution and the trivial h=max(0,r-1-D) lower bound. If necessary, improve h using a feasible dual placing 1/2 on singleton cuts (each edge meets two) or one unit on a single largest-deficit cut. If neither is enough, compute a residual-cut LP dual, reconstruct rational weights, and check each edge load. Finally, if necessary compute a direct-pattern-specific even-set distribution. The feasibility constraints and all affine inequalities are checked exactly; LP optimization is only a proposer.

A min-over-subsets transform also identifies patterns where an even set includes every nondirect edge and gives T<=N, immediately proving Hamiltonicity. All-direct patterns have only one possible order and are evaluated directly. These are sufficient conditions, not assumptions about optimum certificates.

The four disjoint runs covered kernel indices [0,300), [300,600), [600,900), [900,1198). Aggregate counts:

    total direct patterns       1846073
    Hamiltonian                  130615
    common distribution         1193259
    simple dual                  414642
    full residual-cut dual        97087
    pattern-specific distribution 10468
    all-direct special cases          2
    residual failures                 0

Each accepted non-Hamiltonian pattern has a rational h,C satisfying all three affine residue tests and every feasible order <=6. Therefore the result holds for all subdivision lengths, not merely the finite orders enumerated earlier. Block additivity and monotonicity of R give the full connected-graph result. No floating point optimality assertion is needed; the arithmetic uses checked small integer denominators or exact fractions. Independent review of the mathematical reductions and generator is still required.

## Reproduction

From this directory, with Python 3, NetworkX, NumPy and SciPy:

    python kernel-ear-generator.py 6
    python rank6-kernel-certificate.py 6 0 300
    python rank6-kernel-certificate.py 6 300 600
    python rank6-kernel-certificate.py 6 600 900
    python rank6-kernel-certificate.py 6 900 1198

All ranges may also be run at once. The script prints certificate categories and emits a JSON summary, including candidate equality patterns for future refinement. The equality output from weaker shared distributions deliberately overincludes potential ties; it is not an equality classification.

## Scope

This is a complete candidate all-order theorem for cycle rank <=6, not a proof of the general 4/3 graphic TSP conjecture. Novelty relative to prior bounded-rank results is not established. It does not increase the count of solved original problems.
