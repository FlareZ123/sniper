# Positive permutation support: all dilations preserve support exactly through order four

**Candidate complete strengthened companion theorem; Agent 30, 2026-12-01.** This is a separate positive-cone argument, not an inference from the signed saturation result. It addresses Gerry Myerson's [MathOverflow 503690](https://mathoverflow.net/questions/503690/on-expressing-a-semi-magic-square-as-a-linear-combination-of-permutation-matrices/503693), which asks about doubling at order four. Peter Taylor's posted negative answer supplies a parity reduction with substitutions that may use negative coefficients. The theorem below gives an independent integer-only certificate for the explicitly positive formulation, for every positive integer dilation, not merely doubling. No new original-problem count is asserted, since the public doubling question already has an answer. External priority and independent review remain pending.

For a nonnegative integer semi-magic square \(A\), let \(\beta_+(A)\) denote the minimum number of permutation matrices in a decomposition with positive integer coefficients; let \(\beta_{\mathbb Q,+}(A)\) denote the analogous positive rational minimum. The zero matrix has support zero.

**Theorem.** For all \(n\le4\) and every nonnegative integer \(n\times n\) semi-magic square,
\[
\beta_+(A)=\beta_{\mathbb Q,+}(A)=\beta_+(mA)
\qquad (m=1,2,\ldots).
\]
For every \(n\ge5\), there is a nonnegative integer semi-magic square \(A\) with
\[
\beta_+(A)>8=\beta_{\mathbb Q,+}(A)=\beta_+(2A).
\]

## 1. Reduction to saturated positive cones

Use the ten lattice coordinates and permutation configuration of the [signed theorem](signed-support-dichotomy-agent30.md). For any independent set \(I\) of \(r\) permutations, let \(W_I\) be its span, \(F_I\) the set of all permutation vectors in \(W_I\), and \(C_I=\operatorname{conv}(F_I)\). All permutation vectors have common line-sum coordinate 1, so \(C_I\) has affine dimension \(r-1\). Every permutation in \(F_I\) is a vertex: as a binary vector, it cannot be a nontrivial convex combination of distinct binary vectors.

A basis of \(W_I\) made of permutation vectors is saturated if it generates \(W_I\cap\mathbb Z^{10}\). If \(I\) is saturated, every integer point in its nonnegative cone has nonnegative integer coordinates in that basis. If it is not, it suffices to find a cover of \(C_I\) by \((r-1)\)-simplices on permutation vertices with saturated column bases. Indeed, divide a nonzero matrix by its positive common line sum, choose a simplex containing it, and multiply back: its unique coordinates in that basis are nonnegative real numbers, and saturation makes them integers.

A minimum positive rational support is linearly independent. If there is a nonzero rational relation, the coefficients of that relation sum to zero (all line sums are 1), hence the relation has both signs. Move along the relation until one positive coefficient reaches zero, keeping all others nonnegative. This contradicts minimality. Thus only independent sets of at most ten vectors need consideration.

For \(r=10\) the usual greedy Birkhoff decomposition is sufficient. The support graph of a nonzero nonnegative integer semi-magic matrix with common sum \(s>0\) has a perfect matching by Hall: any set of \(h\) rows carries \(hs\) total weight into its neighbor columns, each with capacity \(s\). Subtract the smallest entry on a matching, times its permutation matrix. This leaves an integer semi-magic matrix, and removes at least one support cell. More precisely at each nonfinal step its feasible permutation span strictly decreases in dimension: every remaining supported permutation has zero in a newly removed cell, whereas the chosen one had 1 there. Initially the dimension is at most \((n-1)^2+1=10\); nonzero remainder has positive dimension. Thus at most ten distinct positive terms are needed. We only need the saturated-cone cover for nonsaturated independent sets of ranks \(1,\ldots,9\).

## 2. Exhaustive exact exceptional set census

The [C++17 certificate](../sims/positive-support-agent30.cpp), compiled and executed locally with assertions, uses increasing-index depth-first enumeration of every independent subset of the 24 permutations through rank nine. The rank and saturation tests are exactly those justified in Section 1 of the signed theorem: the norm bound 2 makes 65537-rank identical to rational rank, a Gaussian pivot product gives a nonzero maximal minor whose signed residue is its exact integer value, and Smith normal form reduces saturation to full rank modulo each prime divisor of that minor.

Row permutations, column permutations, and transposition give \(24^2\cdot2=1152\) lattice automorphisms preserving positivity, permutation vectors, saturation, and convex covers. We enumerate these actions explicitly on all 24 indices, then remove the complete orbit of each nonsaturated basis representative. For each orbit representative compute \(F_I\) by modular quotient elimination; deduplicate exact 24-bit flat masks at each rank. The counts are:

| Rank | Independent subsets | Nonsaturated | Orbits of nonsaturated subsets | Distinct tested flat masks |
|---:|---:|---:|---:|---:|
|1|24|0|0|0|
|2|276|0|0|0|
|3|2,024|0|0|0|
|4|10,608|0|0|0|
|5|42,144|0|0|0|
|6|130,944|24|1|1|
|7|321,480|360|3|3|
|8|614,064|2,808|10|7|
|9|854,144|12,992|25|9|

Hence only 20 explicitly checked flat polytopes are required. No claim is made that the 20 masks are inequivalent under the group: exact duplicate masks are removed, which suffices for coverage.

## 3. Exact facet enumeration and pulling covers

For each representative rank-\(r\) flat, project onto the \(r\) pivot coordinates of an independent basis. This is a rational linear isomorphism of its span with \(\mathbb Q^r\); the projected vertices still have norm at most 2. Although the common line-sum coordinate need not be among the pivots, it remains a linear functional equal to 1 on all vertices. Consequently a facet of their affine convex hull corresponds to a homogeneous hyperplane in the projected \(r\)-space containing \(r-1\) independent vertices.

Enumerate every independent \((r-1)\)-subset of flat vertices by modular Gaussian elimination. A nonzero integer cofactor normal of its \((r-1)\)-by-\(r\) array is reconstructed from the signed residues (each cofactor magnitude is at most \(2^{r-1}\)). Specifically give the free coordinate the pivot product and solve backwards, then recover the signed residues. This is the cofactor vector up to an overall sign, by Cramer's rule. Compute its dot products with every projected vertex over the integers. If all dots are nonnegative or all nonpositive, the hyperplane supports a facet; its zero mask specifies that facet. It is not zero on all vertices because the flat spans \(r\) dimensions. This finds every facet since every facet contains an affine basis of \(r-1\) vertices. Every retained hyperplane really is a facet, since its selected independent vertices already give the necessary dimension.

Next recursively cover each face \(G\) by simplices: choose its lexicographically first vertex \(v\), and cone \(v\) over the recursively covered facets of \(G\) not containing \(v\). A point other than \(v\) lies on the segment from \(v\) to a point on one of those facets: extend the ray through the point to the boundary, where at least one inequality not tight at \(v\) must become tight. This establishes coverage by induction, including boundary points. The facets of \(G\) are the maximal nonempty proper intersections of its vertex mask with the ambient facet masks, because every face is an intersection of ambient facets. No floating-point geometric calculation is used in the certificate. The resulting full-dimensional simplices have exactly \(r\) independent permutation vertices. Test every simplex using the original ten integer coordinates and the saturation test, not the projected-coordinate lattice.

The exact output totals **20 flat polytopes and 569 saturated simplices**, with no failed simplex. The numbers of simplices by rank are 8, 30, 117, and 414 at ranks 6, 7, 8, 9. The geometric argument proves all relevant positive cones covered; a rank-\(r\) minimum positive rational support therefore yields an integer positive support of at most \(r\). (If a coordinate is zero, omit it.) The reverse inequality is immediate, so the two support minima agree. Rational positive support is invariant under positive scalar multiplication.

For \(n<4\), embed the original matrix with its line-sum times an identity block. The flat of an embedded rational minimum representation contains only embedded original permutations; the cover proof at order four stays in that flat. Alternatively, positive decompositions of the block-embedded matrix cannot use off-block or new off-diagonal cells because the coefficients are positive. Restriction establishes the lower-order claim.

## 4. Sharp failure beginning at order five

The [isolated eight-permutation flat](signed-support-dichotomy-agent30.md) has an explicit nonnegative integer matrix \(A_n=\tfrac12\sum_{j=0}^7 B^j(P_j\oplus I_{n-5})\), \(B=2n^5+1\), whose every signed rational representation on at most eight permutations uses those eight with the unique nonintegral coefficients \(B^j/2\). These coefficients are positive and those of \(2A_n\) are positive integers. Therefore this also supplies the positive support gap at every \(n\ge5\), with no separate positive-case search.

This completes the all-orders dichotomy for positive as well as signed support, subject to independent review of the finite certificate. It does not determine the minimum possible largest entry of a signed order-four matrix requiring ten permutations, which remains the original active problem. The original positive doubling question has a posted answer, so the contribution here is the stronger all-scales/rational equality, an explicit constructive cone-cover certificate, and a uniform larger-order obstruction, not priority over the previously posted answer.
