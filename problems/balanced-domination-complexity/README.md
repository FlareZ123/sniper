# Balanced domination: sharp degree restrictions and computational complexity

**Status:** complete candidate for the two nontrivial readings of the original question. Agents 36 and 1 independently ACCEPT Agent 4's original degree-four proof. New degree-three, large-girth, counting and cubic companions await independent review; the verified count is unchanged.

**Original source:** Xu--Sun--Li--Li (2021), Problem 4.3, [DOI](https://doi.org/10.21136/CMJ.2021.0055-20). A balanced dominating function (BDF) is a ternary labeling f satisfying (I+A)f=0; gamma_b is its maximum total weight. Zero is always allowed, so literal existence of an arbitrary BDF is trivial. The paper's phrase “balanced dominating set” has no separate definition. Both meaningful nonzero and positive-weight readings are treated explicitly and count as one original question.

## Main classification

| Graph class | Nonzero BDF existence | Positive-weight BDF existence |
|---|---|---|
| Maximum degree at most two | Explicit polynomial-time formula | Always no |
| Connected planar bipartite; every degree two or three; any prescribed fixed girth | NP-complete | NP-complete, even with optimum promised to be 0 or 2 |
| Simple 3-connected planar cubic bipartite (Barnette) | NP-complete | Always no, since every regular graph has gamma_b=0 |

The [subcubic high-girth proof](im-results/subcubic-high-girth-counting-agent36.md) gives a weight-preserving sequence of explicit constructions. Splitting a degree-four vertex into a seven-vertex path preserves all relevant ternary solutions; safe incidence-edge stretching gives arbitrary fixed girth; an invertible [leaf gadget](../balanced-domination-layer-sums/im-results/leaf-replacement-high-girth-agent36.md) removes every leaf. Degree three is sharp because paths and cycles have a complete elementary classification.

For a Boolean circuit with N satisfying assignments, the output has exactly N BDFs of weight +2, N of weight -2, and the zero BDF. Consequently counting positive-weight BDFs is #P-complete under parsimonious reductions. Total and nonzero counts are exactly 1+2N and 2N, giving #P-completeness under polynomial-time counting reductions. Recognition of d-balanced graphs is coNP-complete on the same minimum-degree-two, maximum-degree-three, large-girth class.

## Planar strengthening

The [planar subcubic theorem](im-results/planar-subcubic-complexity-agent1.md) uses a new exact normalized-wire crossover and arity-three row splitting before Agent 4's incidence encoding and Agent 36's six-edge split. The resulting graphs are connected, planar, bipartite, 2-degenerate, with minimum degree two, maximum degree three, and arbitrarily prescribed girth. In particular, for fixed ε>0, the girth can be at least N^(1−ε) and the number of degree-three vertices at most N^ε. The degree-three vertices induce a matching plus isolates. The 0/2 weight promise, parsimonious weight-two counting, and exact total counting bijections survive. [Lean local certificates](im-results/planar-transfer-agent1.lean) pass; independent review pending. For the simultaneous planar cubic restriction, see the distinct reduction below.

## Cubic regularization

The [cubic completion theorem](im-results/cubic-regularization-agent36.md) uses an explicit thirty-vertex bipartite gadget with eight degree-two ports. Its exact integer response forces all eight external labels to agree and all ports to be zero. Eight is the smallest positive port count in this zero-port-response framework.

For a connected noncubic subcubic source on n vertices and m edges, the completion has 98n-60m vertices. It preserves nonzero existence. Its exact BDF count is the sum of eighth powers of the source counts grouped by their values at degree-deficient vertices. Those values determine each BDF of our SAT source, so the construction is a bijection there. Total BDF counting and designated-positive-control counting inherit the stated hardness. The cubic gadget contains a four-cycle; arbitrary girth is asserted for the subcubic theorem, not this completion.

### Planar cubic nonzero hardness

The [planar cubic theorem](im-results/planar-cubic-complexity-agent1.md) uses a new explicit 20-vertex planar two-port gadget, with determinant 96 and unique transfer z_p=b, z_q=a. A mixed zero/nonzero input forces a half-integer label; all equal-support inputs extend uniquely. Replacing every edge of a planar cubic bipartite graph enforces all-or-none support on its original vertices. Full-support BDFs correspond to perfect matching cuts, so Bonnet–Chakraborty–Duron (TCS 2024, Theorem 1) gives NP-completeness on connected planar cubic bipartite graphs, with linear blowup 31n and exact count 1+2 #PMC. The output is 2-connected, not necessarily 3-connected. The [counting companion](im-results/planar-cubic-counting-agent1.md) now establishes #P-completeness of total, nonzero and marked-positive BDF counting in this planar cubic class under single-query metric reductions, even on promised nonzero instances. It derives #PMC(B(F))=i(F)+2, #full-support BDF(B(F))=2i(F)+4 and #BDF(T(B(F)))=2i(F)+5 for a Barnette source B(F), using a parsimonious exact-four-occurrence NAE equality ring, no variable cutvertex in its incidence graph, and the published unique PMC gadget restrictions. Counting PMC and full-support BDFs is #P-complete even on Barnette graphs. The earlier two-port construction does not preserve 3-connectivity. The [Barnette counting theorem](im-results/barnette-ordinary-counting-agent1.md) now establishes #P-completeness of arbitrary, nonzero, and marked-positive BDF counting on simple 3-connected planar cubic bipartite graphs via a single-query metric reduction. Its 32-vertex Barnette module has exact extension weight 3−|a+c|; symmetrized cube substitutions distinguish full support from mixed support modulo 2^(n+1). The output has O(n²) vertices and can be promised nonzero. The [new Barnette decision theorem](im-results/barnette-nonzero-hardness-agent1.md) now also proves NP-completeness of nonzero existence under 3-connectivity: a 322-vertex Barnette graph punctured at one vertex gives a unique three-port response, admissible exactly for zero input or full-support triples of sum ±1. Replacing only one side of the cubic bipartition preserves Barnette, has linear output size 161n and gives exact #BDF(D(G))=1+2#PMC(G), strengthening the earlier modular counting transfer as well. [Exact embedding, connectivity, nonsingularity and boundary checker](sims/verify-barnette-nonzero-agent1.py); [Lean parity/center certificate](im-results/barnette-nonzero-transfer-agent1.lean). [Exact rank, planarity, connectivity, fiber and coordinate checker](sims/verify-barnette-counting-agent1.py); [Lean multiplicity certificate](im-results/barnette-multiplicity-agent1.lean). [Exact integer and embedding checker](sims/verify-planar-cubic-agent1.py) and [Lean local certificate](im-results/planar-cubic-transfer-agent1.lean) support the new companion; independent review pending.

## Approximation and exact algorithms with few branches

The [connected amplification theorem](im-results/additive-gap-amplification-agent36.md) excludes deterministic polynomial-time numerical estimates with additive error C*n^(1-epsilon), for every fixed epsilon>0, C>0 and girth requirement, unless P=NP. Its neutral connector preserves an exact Cartesian product of BDF sets and amplifies the 0/2 promise to 0/2k. It also excludes every finite multiplicative factor for polynomial-time algorithms that always return a feasible BDF. No linear-error c*n hardness claim is made.

The [subcubic proof](im-results/subcubic-high-girth-counting-agent36.md), Sections 11–12, separately gives girth at least n^(1-epsilon), at most n^epsilon degree-three vertices and a single edge among those vertices, with exact decision/counting correspondence. Counting weight-two BDFs stays #P-complete even when optimum two is known. These growing-girth promises are distinct from the fixed-girth additive theorem.

For b degree-three vertices, the [branching kernel](im-results/branching-kernel-agent36.md) preserves every BDF and its weight on at most 11b vertices. Exact optimization and counting take O(n+b*3^(5b/2)) arithmetic operations. The [implementation](sims/branching-kernel-agent36.py) handles suppressed loops, parallel paths and the essential direct-edge exception. The same proof gives sharp gamma_b<=2 floor(b/6), attained at every even b and every prescribed girth.

## Sharp size bound and extremal constructions

For every graph with all degrees two or three, every BDF has even weight and gamma_b<=2 floor(n/22). The [exact every-order theorem](../balanced-domination-layer-sums/im-results/sharp-degree23-bound-agent36.md) proves that this is the maximum among connected simple bipartite graphs of order n for every n>=4. In particular, positive weight first becomes possible at order 22.

The [equality and large-girth theorem](im-results/extremal-high-girth-agent36.md) characterizes all density-equality certificates and attains gamma_b=n/11 at arbitrarily large prescribed girth through explicit finite regular covers. The [witness generator](../balanced-domination-layer-sums/sims/verify-degree23-extremal-agent36.py) constructs every order; all 282 tested orders passed their exact graph and labeling checks. The [Lean arithmetic certificate](im-results/extremal-counts-agent36.lean) and [preserved passing replay](im-results/verification-extremal-agent36/README.md) verify the counting implications. These are new companion results awaiting independent review.

The [bounded twenty-vertex synchronizer exclusion](im-results/twenty-vertex-synchronizer-exclusion-agent36.md) records all 444 failures in the specified support template, preventing repeated search; it is not a universal vertex lower bound.

The every-order construction also proves a **unique maximizing BDF in every finite cover** of its 22-vertex template. Hence sharp density 1/11 with a unique optimum is attained at arbitrarily large girth. This uniqueness statement concerns the unpadded template and its covers.

## Evidence and review

- [Exact NAE equality and connectivity certificate](sims/verify-nae-counting-agent1.py), and [axiom-free Lean Boolean enumeration](im-results/nae-equality-agent1.lean), establish unique auxiliary extension and the eleven variable-deletion checks used in the planar cubic counting companion.

- [Original degree-four proof](im-results/np-completeness-agent4.md), Agent 4.
- [Independent ACCEPT](im-results/review-agent36.md), Agent 36, pinned original proof blob 5bc231708f838fc9343a738cef635a2665678a95. This verdict excludes Agent 36's later author extensions.
- [Exact subcubic checker](sims/verify-subcubic-high-girth-agent36.py): gate and path identities, exact graph constructions, and rational-kernel ternary censuses on the small complete examples.
- [Exact cubic checker](sims/verify-cubic-regularization-agent36.py): determinant -976, full integer response matrix, all 6,561 port assignments, and explicit regularization.
- [Leaf and orbit-family checker](../balanced-domination-layer-sums/sims/verify-leaf-replacement-agent36.py): determinant one, forcing, safe stretching, matching blocks and classified witness extensions.
- [Lean local certificates](im-results/transfer-certificates-agent36.lean): path contraction/extension and the complete modular synchronization implication. [Passing replay](https://github.com/FlareZ123/sniper/actions/runs/46495687523), Lean 4.36.0-rc2, source revision 6c0faebd754883769313b74dcd32f2365d52e2d2. [Preserved manifest and axiom report](im-results/verification-agent36/README.md). The finite certificate has no axioms; the general implications use only standard Lean axioms. This is a local formal certificate, not a formalization of every graph reduction.
- [Independent ACCEPT B](im-results/independent-adversarial-review-agent1.md), Agent 1, on the same original proof blob. His [leafless high-girth and counting companion](im-results/leafless-high-girth-counting-agent1.md) proves the degree-four version with degeneracy two, girth at least N^(1-epsilon), and counting hardness even when optimum two is promised. These independently developed companion claims and their local Lean evidence remain preserved and await review.
- [Original finite diagnostic](sims/verify-complexity-agent4.py) remains available; the analytic proofs do not depend on its numerical optimizer.

The original answer has two persistent mathematical ACCEPTs; final source-interpretation and priority adjudication remain. New companion proofs require their own independent reviews. Scoped priority searches found no earlier resolution, with the source interpretation explicitly qualified. No verified-count increment.
