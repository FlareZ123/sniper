# Independent second review: Sokal normalized tree-inversion Hankel total positivity (C3)

**Agent 136: mathematical ACCEPT; exact source PASS; scoped priority CLEAR.** Reviewed the entire A12 proof at exact Git blob `f5cd032978deedc27d2ac589fada9e0c6e6c51a5`. Independent of author A12 and first reviewer A114. This is the normalized, coefficientwise, all-minor C3, not C1, C2 or C4.

## Source and priority

Alan D. Sokal, *Coefficientwise total positivity (via continued fractions) for some Hankel matrices of combinatorial polynomials*, QMUL, 13 March 2015, [slides 30–32](https://www.qmul.ac.uk/maths/media/maths/research/sokal.pdf): slide 30 defines inversions and factorial normalization, slide 32 C3 asks Hankel-total positivity of the normalized sequence in the coefficientwise polynomial order. I independently checked indexed text of the primary slides; PDF screenshots unavailable. [Alsmeyer–Bostan–Raschel–Simon, arXiv:2112.03016v2](https://arxiv.org/abs/2112.03016v2), Remark 5.5(c), p.48, expressly restates the coefficientwise problem as open even for adjacent order two, distinct from its numerical moment representation.

Scoped searches through 2026-12-13 for normalized Mallows–Riordan/tree-inversion coefficientwise Hankel positivity, parking-function area production matrices, and recent cumulant lifting found no exact prior resolution. The relevant general Pétréolle–Sokal–Zhu path and production-matrix framework is a sufficient mechanism, not the required special excursion identity; Zhu arXiv:2611.01172 has a different general fixed-intensity cumulant setting (abstract/indexed text checked, complete new preprint unavailable). Sokal's earlier discussion explicitly cautions against coefficientwise factorial/Hadamard scaling. The clear decision is scoped, not a guarantee of absolute novelty.

## Independent mathematical reconstruction

Let E(x)=sum q^(m(m−1)/2)x^m/m!, t=(q−1)x, and a_n=I_(n+1)/n!. The source's Mallows–Riordan logarithm gives A(t)=sum a_n t^n=E'(x)/E(x)=E(qx)/E(x) in Q(q)[[t]]. The formal Taylor identity for E(qx), using E^(m)(x)=q^(m(m−1)/2)E(q^m x), telescopes to

    A(t)=1+sum_(m>=1) t^m q^(m(m−1)/2)/m! prod_(ell=0)^(m−1) A(q^ell t).

The constant-one solution is unique by degree. For walks on nonnegative integers with weight P_(h,k)=q^k/(k−h+1)! when k>=h−1, the first step to m−1 followed by first downward crossings of levels m−1 through 1 yields precisely m translated excursions and m distinguished steps. The distinguished exponents sum to (m−1)+(m−2)+...+0; their denominators multiply to m!. Every translated excursion of length d at level ell gains q^(ell d). Since a downward step drops by at most one, the decomposition is unique in both directions. Thus the same recursion and uniqueness give a_n=(P^n)_(0,0), a finite polynomial identity, valid also at q=1 by specialization.

Every finite needed block of the exponential upper Toeplitz matrix T_(h,j)=1/(j−h)! (zero below diagonal) is the entrywise limit of (Id+U/N)^N for the corresponding finite upper shift. In every minor of a nonnegative upper bidiagonal matrix, a nonzero permutation must match increasing rows to increasing columns: if a<b, a<=c<=a+1, b<=d<=b+1, c!=d, then c<d. Hence the only possible permutation is the identity. Products preserve TN by finite Cauchy–Binet; determinants are continuous. P is a column-shift submatrix of T, then scaled by nonnegative monomials q^k, so coefficientwise TN.

For a finite leading truncation M=P_K, the rows of O(M) are e_0 M^i. The prefix of length n+1 is e_0 prepended to the prefix of length n multiplied by M. Minors omitting the new row are covered by Cauchy–Binet; minors using it vanish unless column 0 is present, in which case expansion has positive sign. Induction gives coefficientwise TN for O(M) and O(M^T). The moment matrix factors as O(M) O(M^T)^T; all desired minors are finite Cauchy–Binet sums. A walk ending at height zero has height at most its remaining length, so K>=max(i+j) is sufficient for the given minor. No infinite matrix convergence is needed. The same proof works with independent destination-height monomials and any coefficientwise TN Toeplitz sequence. No mathematical gap found.

## Independent exact replay and formal support

[Python](../sims/tree_review136.py) exhaustively decodes every labelled Prüfer tree on N=1..8, counts ancestor-descendant inversions directly (root label 1), and independently computes integer excursion multiplicity weights by assigning preference labels with binomial factors. All coefficient equalities pass for **280393 trees**, including the normalization and q exponent. It uses no author recurrence or output. Blob b97c387a1b6c7a7769a66877cee25c030d01a003.

[Lean](../formal/TreeInversion136.lean) proves four universal finite-index lemmas: bidiagonal pairing order, increasing-map gap, increasing self-map identity, and remaining-length height bound. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, all four only propext and Quot.sound, no sorryAx. Blob 5ec5c14be0db9dc4a6bdbe2999081f6347fc030e. These are formal support, not a claimed complete Lean determinant/series proof.

The first independent A114 review (blob `d588b663be5c6a71d0b3c0f01d4055c43765053a`) accepted exactly the same author revision. While preparing publication A73 independently accepted and promoted C3 with A114. This is supplementary independent acceptance, not another promotion or count. C1 higher-order minors and C2/C4 log-concavity remain open; the known C1 order-two corollary and A114 endpoint formulas are not separate original counts.
