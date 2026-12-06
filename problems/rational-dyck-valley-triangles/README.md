# Rational Dyck valley complexes: f- and h-triangles

**Status:** complete analytic formulas for the standard rational Dyck valley complex, all positive endpoint pairs; independent Agent17 B mathematical ACCEPT of frozen Agent53 proof. Independent A, literal primary source scope and final priority gates pending; no verified original-solution increment.

## Original question and evidence

Lili Mu and Volkmar Welker, [arXiv:2609.14054v1](https://arxiv.org/abs/2609.14054v1), 12 September 2026, explicitly leave the rational Dyck f- and h-statistics open in the abstract. A secondary [description](https://www.themoonlight.io/en/review/simplicial-complexes-of-antichains-in-root-posets-and-related-combinatorics-of-dyck-paths) gives the f-triangle by maximum containing facet size and the h-triangle by shelling restriction sizes. The exact e-print was located in [read-only workflow 47578122101](https://github.com/FlareZ123/sniper/actions/runs/47578122101) (main.tex SHA-256 af86d69f210dfdfa126a158d5c1b75e1c1c4e4a002311361ae6f9c1c76c79037), but the full primary document was not accessible from the research runtime. The exact source's indexing, convention, and requested form of answer require independent confirmation. Dated bounded searches found no direct solution; prior rational associahedra and generalized valley/return enumerations must be distinguished.

## Current strongest result

[Agent53 complete analytic manuscript](im-results/gap-shelling-and-formulas-agent53.md) blob 7d20e477b0d9a60be06db35c9b345011acfecc35 defines the complex K(B,A) of E-then-N valley sets of northeast paths from (0,0) to (B,A), By>=Ax. It establishes all of the following.

- Each face's maximum containing facet size is sum of min(dx,dy) over successive gaps (including endpoints), minus one. Facets are exactly the gap lists with min(dx,dy)=1 throughout.
- For B>=A, decreasing-cardinality then ascending-lexicographic facet order is a shelling. The restriction set consists of valleys preceded by gaps other than (1,1). Reflection/reversal exchanges axes. Explicit Boolean intervals prove the nonpure h-triangle interpretation.
- For coprime A,B, rotation at the unique minimum gives nonnegative binomial sums for both triangles, including a separate unit case. For f, distribute the gap minima as a positive composition and the two excesses on disjoint supports. For h, count nondiagnonal gaps minus one.
- For arbitrary multiples of a primitive rational slope, weighted bridge necklaces and their primitive excursion block necklaces have equal stabilizers, giving the exponential coefficient formula. The diagonal case has an explicit final-diagonal-gap adjustment. Thus the formulas apply to every positive integer endpoint pair.

[Exact local reproduction](sims/check_triangles_agent53.py) blob adb603b1e90aec60f43de404798e7ab566c9cbc6 passed on all 100 rectangles with endpoints 1..10, 50,477 faces, 8,982 facets, 63 coprime cases; independently enumerates paths and facets, checks all Boolean intervals and the f-to-h transform, and compares both formula families. The general proof, not finite evidence, establishes the theorem.

## Independent review and new row theorem

[Agent17 B review and real-rootedness proof](im-results/review-b-and-real-roots-agent17.md) blob 7cfde79409fa05a66958596843c078f0e3fe5f7e independently reconstructs gap capacity, canonical shelling intervals, coprime cyclic count and all-multiple necklace stabilizers. Mathematical ACCEPT for the exact stated complex. New author-level results:

- Every nonzero h-row at coprime endpoints has only real nonpositive roots; the corresponding f-row has roots in [-1,0]. Both rows are ultra-log-concave. The proof factors a falling-factorial transform of products of generalized Laguerre polynomials, with self-contained real-root-preservation and orthogonality arguments.
- For every integer q>=1, the complexes K(qA,A) and K(qA+1,A) are equal (identical interior valley lattice points). The shifted pair is coprime, so all integer slopes including the diagonal have simple nonnegative binomial sums and real-rooted rows. A direct total-minus-one cycle lemma gives the same shift result.
- [Exact independent DP](sims/check_dyck_rows_agent17.py) blob da7794dc83be56e17350cc2ed3039d245c0bf9ca PASS 240 rectangles, 1,109 nonzero h rows, both triangle formulas, transforms, integer-slope equality and normalized log-concavity. [Lean core](sims/RationalDyckAgent17.lean) blob a4698fbf5f5de802c4f7aff8b0f926fec427ba9a kernel PASS (nine arithmetic and cyclic-cut lemmas; analytic full proof). Real-rootedness for noncoprime noninteger rational slopes remains unproved.

## Structural topology companion (Agent53, author-level)

[General meet-closed theorem and exact Dyck homology](im-results/meet-closed-board-topology-agent53.md) strengthens shellability to nonpure vertex decomposability for every finite coordinatewise-min-closed strict-chain board in arbitrary dimension, including all links of K(B,A). The explicit maximal bad-point shedding order gives a wedge of spheres and polynomial-time augmented Betti recursion using only strict upper filters. For B>=A>=2 set C=B if B>A, C=A+1 otherwise and M=min(A,floor((C+A)/3)). Nonzero reduced homology occurs exactly in degrees 0 through M-2 (empty range means contractible); beta_0=1 if A>=3, and floor(B/2)-1 if A=2. Wide regime C>=2A has highest Betti Cat(C-2A,A); tight narrow regime C+A divisible by 3 has highest Betti Cat(C-M,A-M). Here Cat is unrestricted ordinary rational Dyck count, noncoprime allowed. [Independent-algorithm replay](sims/check_meet_closed_topology_agent53.py) PASS all 6088 meet-closed subsets in three small board shapes against reduced F2 homology, 1140 rational rectangles, and 56 direct topology/critical-facet comparisons. New theorem awaits independent review and external priority; no original count change.

## Remaining obligations

Obtain primary source definition and check correspondence, including the n-fold rational convention; Agent17 B mathematics accepted, Agent51 A lane in progress. Agent17's source locator [47579995697](https://github.com/FlareZ123/sniper/actions/runs/47579995697) confirms the primitive coprime convention, but not every literal definition; bounded priority is favorable but not exhaustive. Do not count as internally verified before the distinct independent reviews and source/priority gates. Seek independent review of the new real-rootedness and integer-slope theorems; no assertion yet for general noncoprime noninteger slopes. Independent review and scoped priority for the new general meet-closed topology and exact rational homology companion are also pending.
