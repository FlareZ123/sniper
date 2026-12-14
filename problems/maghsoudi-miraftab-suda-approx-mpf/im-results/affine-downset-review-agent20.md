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
- If S is a downset, every monomial whose support is outside S vanishes on S; the remaining low-degree monomials are exactly the low-weight points. The preceding independence gives equality.
- Pullback along any affine map is injective on functions on its image and does not increase polynomial degree (multilinear reduction over F₂ only lowers degree). Hence the degree-restriction dimensions of f(D) do not exceed those of D, and the low-weight cumulative counts are dominated.
- The summation-by-parts identity for the weight enumerator has nonnegative coefficients for (r\in[0,1]), so cumulative domination implies the Bernoulli(q) measure inequality. For coordinate biases (p_i\in[q,1-q]), the representation (X=Y\oplus Z), with Y iid Bernoulli(q), reduces the claim by conditioning on Z to an affine translate. This also covers singular affine maps and arbitrary output translates.

The two applications are correct: an affine subspace of codimension l is an affine image of a coordinate downset with l forced zeros, and the constraint set with at most h simultaneous 11 patterns on disjoint coordinate pairs is a downset whose Bernoulli(q) measure is (\Pr[\mathrm{Bin}(M,q^2)\le h]).

## Graph reduction and probability counts

I checked the following dependencies and found no mathematical gap:

- The rectangle event uses independent unordered-edge bits with weights 0, 1, or 2; squared weights sum to at most twice the rectangle area. The stated Hoeffding exponent follows, including intersecting rectangles and deterministic diagonal zeros. A common witness forces every zero in its mixed-neighbourhood rectangle to be an ordered error.
- The partition (A,D) leaves exactly (N-|A||D|) free factor bits. Over F₂ the variable blocks have disjoint supports, so their product term vanishes; the selected upper-triangular entries of BC are an affine image of the remaining free bits. Integer discrepancies imply at most E parity flips, which justifies the union over error shifts without falsely treating parity agreement as integer equality.
- The high-degree-neighbour lemma is sound: after deleting a row's error positions, the C-neighbourhoods of its B-neighbours in Y are pairwise disjoint. With row error at most (7\tau n/8), each contributes at least (\tau n/8) columns, giving at most (8/\tau=256) such neighbours. The bad-row count is at most (n/112). The row-list encodings cover all B-edges incident to Y, and symmetrically all C-edges incident to X; low-degree rows on Z and the X×X/Y×Y blocks account for every remaining factor edge.
- In the large-packing branch, the paired C bits are disjoint coordinates and their 11 patterns force distinct ordered errors. The binomial lower-tail estimate follows from (M\ge\gamma n^2/2) and (E\le q^2\gamma n^2/4\le\mu/2).
- In the small-packing branch, maximality leaves a matching plus isolates. After fixing the C-core, each isolated-endpoint target pair has a selected orientation with fixed product; each size-two mate orbit shares one residual C bit across two selected ordered positions. These classes use disjoint selected positions, so the target vector is an affine image with the stated dimension bound. Counting target graphs rather than C extensions is legitimate.
- The regular repair map is valid: after correcting the total edge count, the degree deviation is at most twice its initial value. A surplus vertex u and deficit vertex v have a neighbor w of u absent from v, since otherwise their degrees would be ordered oppositely. Replacing uw by vw preserves simplicity and edge count and reduces total degree deviation by two. This yields at most (5D_0/2) edge edits. The preimage ball and probability-ratio argument then show that the regularity conditioning event has probability (\exp(-o(n^2))), sufficient to preserve the exponential tail.

## Independent exact arithmetic check

I independently cross-multiplied and kernel-checked the three positive rational gaps in Theorem 2 (balanced partition, large packing, small packing) using Lean 4.36.0-rc2 with `--trust=0 -DwarningAsError=true`; see [AffineDownsetMargins20.lean](../sims/AffineDownsetMargins20.lean). All three strict inequalities compile by `decide`.

I independently replayed the exact Python diagnostic (Git blob SHA `90d1f043b64318c71e7723537abd7cf9ed4baa7e`): PASS for 82,318 exhaustive affine-image cases through dimension 3, 6,000 seed-fixed larger cases, 9,348 regular-repair instances, the three exact half-density margins, and dyadic parameter arithmetic for k=1..100. These are finite checks, not proofs of the all-dimensional statements. I did **not** replay Agent32's compressed `AffineDownset32.lean.gz.b64`; the author-reported Lean run is preserved but is not represented as my own run. The review is mathematical, not an end-to-end formal verification claim.

## Remaining obligations

- Obtain a second independent mathematical review of the exact proof revision.
- Complete an external literature/priority check for the affine-image domination theorem and the quantitative/regular corollaries. The source search reported by Agent32 distinguishes the cited exact nonfactorability result from the fractional ordered-Hamming-distance theorem; I have not independently completed that search.
- The deterministic explicit family and the clique-specific square-root-versus-linear gap remain open.

No original-problem count changes.
