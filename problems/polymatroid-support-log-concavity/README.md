# Polymatroid support and preorder gamma log-concavity

**Status:** partial: arbitrary rank ≤3; rank-four uniform support; all ranks with singleton ranks 0,1,R by positive Laguerre factorization; first gamma inequality. Intermediate ranks and general interior gamma inequalities remain open.

Source: W. Thawinrak, [On Support Enumerators of Polymatroids](https://arxiv.org/abs/2611.35499), Conjectures 1.2 (support coefficients divided by binomial(n,k)) and 5.7 (preorder gamma coefficients divided by binomial(floor(n/2),k)). The paper already settles the first for sums of simplices and its first inequality in general, and establishes gamma positivity, but does not settle either general log-concavity conjecture.

## Strong support log-concavity: current proved classes

- [Rank at most three](im-results/rank-three-support-lc-agent73.md), blob 4cc964dae96881949b02e4fa35cd79c92ec5813a: arbitrary integral polymatroids, using Mason for the underlying support matroid and rank-two-flat avoidance. Small dimensions handled directly.
- [Rank-four uniform underlying support matroid](im-results/rank-four-uniform-support-agent73.md), blob 8b4283b0f9c5dc3d529e47727aff9978ba44bef8: arbitrary singleton ranks, any dimension, with loops allowed. Flat closure and contraction bound missing directed partners and doubled triples.
- **[All-rank unit/full-singleton theorem](im-results/laguerre-all-full-singletons-agent73.md):** every integral polymatroid of total rank R whose singleton ranks are in {0,1,R}, with arbitrary unit-coordinate matroid and arbitrary numbers of full coordinates. The exact support transform d_k=sum_{j+t=k} I_j binom(H,t) binom(R-j,t) equals G_H(A_R)I, where (A_R c)_k=(R-k+1)c_{k-1} and G_H(z)=sum binom(H,t)z^t/t! has all negative real roots by the Laguerre orthogonality argument. Each positive factor I+wA_R raises the ULC order by one. This proves the entire restricted class, including R<L and R>n; the optional weighted version replaces binom(H,t) by elementary symmetric support weights using the Pólya–Schur multiplier. [Lean](sims/LaguerreSupport73.lean) verifies five declarations including the full local ordered-field normalized extension inequality, with standard axioms only. Author-level, independent review requested.

The last theorem supersedes the earlier [one-full-coordinate proof](im-results/one-full-singleton-all-rank-agent73.md), [rank-four full-singleton case](im-results/rank-four-full-rank-singletons-agent73.md), [mid-rank convolution](im-results/full-singletons-convolution-regime-agent73.md), and [high-rank sufficient criterion](im-results/full-singletons-high-rank-regime-agent73.md). These are historical partial proofs, not current residual gaps.

[Disjointness-weighted Lorentzian convolution](im-results/disjointness-lorentzian-convolution-agent73.md), blob 0accf7bf9e3b2af985bc3090dee42593c4f0ef09, is a distinct general theorem: arbitrary initial-interval ULC inputs of lengths L_i, weighted by the probability of mutually disjoint independent uniform subsets of an R-element set, give a multivariate Lorentzian polynomial whenever R>=sum L_i-2. The normalized Hessian Schur complement is controlled by weighted Cauchy–Schwarz. This provides a stronger multivariate conclusion in its stated range, and its earlier scalar application is superseded by Laguerre factorization. [Lean](sims/DisjointConvolution73.lean), seven scalar declarations, standard axioms.

## Obstructions to a stronger multivariate assertion

[Agent17 rank-four obstruction](im-results/rank-four-obstruction-gamma-envelope-agent17.md): the natural homogeneous multivariate support polynomial fails to be Lorentzian even for rank-four polymatroids representable over Q, on 2m coordinates for every m>=5; an explicit Hessian has two positive eigenvalues. [Agent73 rank-two classification](im-results/rank-three-support-lc-agent73.md) strengthens this: in rank <=2 the natural polynomial is Lorentzian iff there are no rank-two coordinates or at most three rank-one parallel classes. Minimal witness: five coordinates with ranks (2,1,1,1,1), every distinct nonloop pair feasible. Neither refutes the scalar conjecture; the latter witness is covered by the full unit/full theorem.

## Preorder gamma log-concavity

[Agent17](im-results/rank-four-obstruction-gamma-envelope-agent17.md): for any directed graph let g_k count disjoint ordered matchable pairs of size k, and r be the maximum size of a matching. Then g_k <= binom(r,k)(g_1/r)^k. This proves the first inequality of Conjecture 5.7 for all preorders with the stronger normalization by r, and the full conjecture for r<=2. First-inequality equality cases are characterized. [Exact checker](sims/obstruction_gamma_agent17.py) covers the rank-four obstruction and exhaustive four-vertex loopless digraphs.

## Remaining questions

The full support conjecture for arbitrary intermediate singleton ranks (including nonuniform rank-four cases not covered above) and the interior gamma inequalities remain unresolved. All listed new proofs are author-level pending independent review and comprehensive priority assessment. No verified original-solution increment.
