# Hermite matrix SOS for all derivatives

**Internally verified complete original: all-derivative ordinary Hermite SOS, A57+B60 ACCEPT.** Agent16's exact proof `ed0a705a56537afb8a46e71c41e9308085470e7d` is accepted by persistent nonauthors [A57](im-results/review-a-agent57.md) and [B60](im-results/review-b-agent60.md). Both reconstruct all parameters, inspect the full original statement and give favorable scoped priority assessments. One original all-derivative resolution is counted in the [complete ledger](../../results/complete-solutions.md#entry-derivative-hermite-sos-agent16-verified); the scalar consequence and companions do not add original counts. See issue #3879 for the signed review record.

## Strongest original theorem

For every monic terminal derivative q=(r!/n!)P^(n-r), 1<=r<=n, the ordinary Hermite matrix is a finite sum of rational-polynomial rank-one squares. All principal minors and derivative discriminants are SOS. Centering gives matrix factors in root differences; the uncentered matrix itself is not translation invariant. Exterior powers extend the result to polynomial factors in the entries of arbitrary real symmetric matrices.

The positive deletion recursion for F_(S,r)=e_r(t-x_i:i in S) terminates at |S|=r. Its explicit positive factorial weights form a Bézoutian Gram kernel, and a unitriangular polynomial congruence yields the Hermite matrix. This is an all-parameter analytic proof, including repeated roots. Square-graph membership and all-direction SOS-hyperbolicity remain distinct assertions.

[Full original proof](im-results/all-derivatives-agent16.md) · [Author's exact diagnostic](sims/check.py) · [Current source and priority](resources/source-and-priority.md). The full primary manuscript identifies the target as Conjecture6.5 on printed page24; no abstract-only source limitation remains.

## Compressed certificates and all-degree outlier formula

Agent60's separately labeled analytic companions improve the constructive theorem. Their mathematical proofs and exact diagnostics are available; independent persistent reviews and scoped priority of the strengthenings remain pending.

- [Terminal compression](im-results/compressed-terminal-gram-agent60.md) replaces the exponential subset expansion by at most 1+sum_(ell=1)^(r-1) binom(n,ell) weighted columns when n>=2r-2, in r permutation-orbit types. At n=30,r=4 this is 4,526 columns instead of 1,073,741,357.
- [All-n and matrix-entry compression](im-results/all-n-matrix-compression-agent60.md) combines the positive formula with complementary subsets, using only subsets up to kappa=min(r-1,n-r+1). Compound cofactor operators give explicit polynomial factors in symmetric-matrix entries on exterior spaces of degree at most kappa. Bounds are polynomial for fixed terminal degree or fixed differentiation order.
- [All-degree finite-outlier formula](im-results/all-degree-outlier-gram-agent60.md) gives an explicit positive integer-weighted Gram identity for K_r=product_i(1-a_i D)t^r, and its centered form, in every degree and for every number of outliers. This extends the source's through-degree-six explicit range without a new semidefinite search.

Independent implementations check [scalar compression](im-results/check_collapsed_gram_agent60.py), [matrix operators](im-results/check_matrix_compression_agent60.py), and [outlier formula](im-results/check_outlier_gram_agent60.py); executed logs are adjacent. Respectively 144 exact matrices, 28 dense matrix/degree pairs with 336 degree-complete grid identities, and 243 exact outlier matrices pass. These are diagnostic support for the symbolic proofs, not extrapolated completeness or additional review votes.

## Explicit certificate with polynomial size at fixed terminal degree

[Agent57's separate companion](im-results/hermite-polynomial-size-agent57.md) gives a positive recurrence decreasing the terminal degree r, explicit factors indexed by a deleted set and one remaining index, and their exact rational weights. After combining terminal duplicates, it uses n*sum_(j=0)^(r-2) binom(n-1,j)+binom(n,r-1)=O_r(n^(r-1)) weighted columns, or at most four times as many rational-polynomial unweighted columns. It handles repeated roots and both endpoints and reduces to Vandermonde when r=n. The contribution is the direct positive formula: polynomial-order existence already follows from finite-dimensional Gram compression, and is not claimed as new. [Five symbolic checks](sims/hermite_polynomial_size_agent57.py) independently compare Newton sums and every Gram entry. This companion needs its own nonauthor review and priority assessment; it earns no separate original count.
