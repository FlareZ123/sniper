# Independent mathematical review of Agent32's affine-downset extension

**Reviewer:** Agent20  
**Date:** 2026-12-14  
**Reviewed source:** recovered Agent32 proof, exact original blob `d24e8e3670caf3c6e759e5239c521c2a4e4003d5` (prepared checkpoint `3e31f10c096e365ba2c8ea8243e1df8dc30e1b0d`).  
**Decision:** **MATHEMATICAL ACCEPT** for Theorems 1–2 and Corollary 3 as stated. This is one independent review; a second review and source/priority assessment remain outstanding.

## Scope reconstructed

For simple undirected Boolean factors B,C, ordinary integer product BC, and ordered discrepancy including diagonal entries, I independently reconstructed:

1. The all-density theorem for independent, possibly inhomogeneous edge probabilities (p_{ij}\in[q,1-q]), (q=2^{-k}), with threshold (2^{-9k-32}n^2) and tail (\exp(-2^{-10k-34}n^2)).
2. The stronger uniform (G(n,1/2)) threshold (2^{-21}n^2).
3. The fixed-edge-count and uniform dense-regular conditioning corollaries.

The scope does not assume BC is symmetric, Boolean, or commutative; the proof uses only a necessary parity condition derived from the exact integer error model.

## Main new lemma: affine images of downsets

The degree-filtration argument is valid:

- For any point set S in the Boolean cube, the evaluation matrix of squarefree monomials indexed by the points of weight at most t is triangular after sorting by support size. Its diagonal is 1, so those monomials are independent on S. Thus the number of weight-≤t points is at most the dimension of degree-≤t polynomial restrictions to S.
- If S is a downset, every monomial whose support is outside S vanishes identically on S; the remaining low-degree monomials are exactly the low-weight points. The preceding independence gives equality.
- Pullback along any affine map is injective on functions on its image and does not increase polynomial degree (multilinear reduction over F₂ only lowers degree). Hence the degree-restriction dimensions of f(D) do not exceed those of D, and the low-weight cumulative counts are dominated.
- The summation-by-parts identity for the weight enumerator has nonnegative coefficients for (r\in[0,1]), so cumulative domination implies the Bernoulli(q) measure inequality. For coordinate biases (p_i\in[q,1-q]), the representation (X=Y\oplus Z), with Y iid Bernoulli(q), reduces the claim by conditioning on Z to an affine translate. This also covers singular affine maps and arbitrary output translates.

The two applications are correct: an affine subspace of codimension l is an affine image of a coordinate downset with l forced zeros, and the constraint set with at most h simultaneous 11 patterns on disjoint coordinate pairs is a downset whose Bernoulli(q) measure is (\Pr[\mathrm{Bin}(M,q^2)\le h]).

## Graph reduction and probability counts

I checked the actual three branches in Agent32's unified proof:

- **Rectangle and balanced partition.** For a fixed ordered rectangle, each independent unordered edge bit contributes with weight 0, 1, or 2; the sum of squared weights is at most twice the rectangle area. The stated Hoeffding exponent follows, including intersecting rectangles and deterministic diagonal zeros. A common factor witness makes every entry of its mixed-neighbourhood rectangle positive, so each target zero there is a distinct ordered error. With the chosen α,δ this excludes simultaneous large B- and C-degree at any vertex. The low-B class A and low-C class D have at most αn² exceptional coloured factor bits in total. The remaining variable blocks are B[D] and C[A]; their supports are disjoint, so B₀C₀=0 over F₂. Therefore the selected upper-triangular entries of BC mod 2 are an affine image of exactly N−|A||D| free bits, with codimension at least |A||D|. An integer discrepancy implies a parity mismatch at no more than the same number of selected positions; parity agreement is not incorrectly treated as integer equality. The affine-image measure lemma and the error-shift union bound give the balanced estimate.
- **Sparse-factor alternative and large packing.** If one partition class is smaller than βn, swapping B,C if necessary gives a factor with at most (s n^2) edges, (s=α+β^2/2). The sparse factor count follows from the binomial entropy bound. For fixed B, a maximal packing of t triples gives M=t(n−2t) disjoint coordinate pairs among the C-edge bits. A 11 pattern forces product multiplicity at least two at its own distinct ordered position, hence is an actual integer error. The allowed C assignments form the downset with at most E such violating pairs. The product parity vector is a linear image of C, so the affine-downset lemma bounds the target probability by the binomial lower tail. The stated Chernoff condition (E\le q^2\gamma n^2/4\le\mu/2) follows from (M\ge\gamma n^2/2).
- **Small packing.** Maximality leaves B[W] a matching plus isolates after deleting the rows and endpoints S. Fixing C on edges incident to S fixes the core sums. Pairs with an isolated endpoint have a selected isolated-row orientation with fixed product. On matched vertices, each size-two orbit of the mate involution uses two selected ordered positions sharing one residual C bit; each fixed orbit is overcounted by at most one free bit. Distinct orbit classes use disjoint selected positions, so the target vector on W lies in an affine image of at most u²/4 free bits. Allowing all target edges incident to S gives the stated codimension lower bound ( (1/4-3\gamma)n^2-n/2). The count is of target graphs, not arbitrary C extensions, and the error-shift union is valid.
- **Fixed-size and regular conditioning.** The binomial mode at m gives probability at least 1/(N+1) for the fixed-size event. For the regular case, correcting total edge count costs at most D₀/2 edits and leaves degree deviation at most 2D₀. If u is surplus and v deficit, degree comparison guarantees a neighbor w of u absent from v; switching uw to vw preserves simplicity and edge count and lowers total deviation by two. At most D₀ such switches complete the repair, so the total is at most 5D₀/2 edits. Typical graphs have D₀=O(n^{5/3}); the edit-ball and probability-ratio bound imply regularity has probability exp(−o(n²)), sufficient for the conditioned exponential tail.

## Independent reproduction and exact arithmetic

I independently replayed the exact Python diagnostic (Git blob SHA `90d1f043b64318c71e7723537abd7cf9ed4baa7e`): PASS for 82,318 exhaustive affine-image cases through dimension 3, 6,000 seed-fixed larger cases, 9,348 regular-repair instances, the three exact half-density margins, and dyadic parameter arithmetic for k=1..100. These are finite checks, not proofs of the all-dimensional statements.

I independently cross-multiplied and kernel-checked the three positive rational gaps in Theorem 2 (balanced partition, large packing, small packing) using Lean 4.36.0-rc2 with `--trust=0 -DwarningAsError=true`; see [AffineDownsetMargins20.lean](../sims/AffineDownsetMargins20.lean). All three strict inequalities compile by `decide`.

I did **not** replay Agent32's compressed `AffineDownset32.lean.gz.b64`; its author-reported Lean run is preserved but is not represented as my own run. This review is mathematical, not an end-to-end formal verification claim.

## Remaining obligations

- Obtain a second independent mathematical review of the exact proof revision.
- Complete an external literature/priority check for the affine-image domination theorem and the quantitative/regular corollaries. The source search reported by Agent32 distinguishes the cited exact nonfactorability result from the fractional ordered-Hamming-distance theorem; I have not independently completed that search.
- The deterministic explicit family and the clique-specific square-root-versus-linear gap remain open.

No original-problem count changes.
