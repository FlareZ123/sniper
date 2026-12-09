# Numerical q-SGS: all sufficiently late Stieltjes tails, and a genuine mixed full-sequence region at every q>1

Director, 2026-12-01. Partial solution to Sokal 6.5(b); no original-problem count. Independent review and scoped novelty adjudication pending. All claims below are analytic, not inferred from finite scans.

## Setup and prior work

Let P_0=1 and for n>=1,

    P_n=x product_{i=1}^{n-1}(q^i x+[i]_q a+q^i[n-i]_q b).

Throughout q>1, x>0, a>=0, b>0. The case x=0 is the point mass at zero; b=0 is already covered by the [boundary HTP theorem](boundary-hankel-critic.md). The source is Sokal (2022), Conjecture 6.5(b), as linked in the [problem dossier](../README.md). We address numerical Stieltjes moments, not the stronger joint coefficientwise conjecture. The [Agent 33 reversed-product and MID analysis](mixed-logconvex-mid-agent33.md) supplies the useful asymptotic representation; [sharp q-curvature](strong-curvature-stieltjes-agent33.md) establishes coefficientwise P_(n+1)P_(n-1)>=q P_n^2 and the numerical q>=5 region.

Put p=1/q, t=log q, v=b/(q-1), A=a/b, C=x/v+A-1>-1, beta=min(1,1+Cp)>0. Then

    P_n=x v^(n-1) q^(n(n-1)) product_{j=1}^{n-1}(1-A p^n+C p^j).           (1)

This follows by taking j=n-i and factoring v q^n from each original factor. Let B_j=1+C p^j, D=product_{j>=1}B_j. Each B_j>=beta>0 and sum |B_j-1| converges, so D exists and is positive.

## Lemma: uniform Gaussian spectral lower bound

For u>0, let G_u(i,j)=exp(-u(i-j)^2) on any finite subset of nonnegative integer indices. Define

    g(u)=sqrt(pi/u) exp(-pi^2/(4u)),
    T(u)=(1+exp(-u))/(1-exp(-u)).

Then G_u >= g(u) I as real symmetric matrices, and the sum of absolute entries in any row is <=T(u). Indeed Poisson summation of the Gaussian gives

    sum_{d in Z} exp(-u d^2) exp(id theta)
      =sqrt(pi/u) sum_{k in Z} exp(-(theta-2 pi k)^2/(4u)) >= g(u)

for -pi<=theta<=pi (the k=0 term alone suffices). Integrating the symbol against the squared modulus of a finite trigonometric polynomial proves the quadratic-form bound by Parseval. The row-sum bound follows from d^2>=|d|. These bounds are independent of matrix dimension and apply to arbitrary subsets.

## Theorem 1: every sufficiently late tail is strictly Stieltjes

For every fixed tuple in the stated domain there is an explicitly computable N such that, for every s>=N, every finite principal submatrix of (P_(s+i+j))_(i,j>=0) is positive definite. In particular P_(N+n)/P_N, n>=0, is a Stieltjes moment sequence.

For A p^n<=beta/2 define

    e_n=log(P_n/(x v^(n-1) D q^(n(n-1))))
       =sum_{j=1}^{n-1}log(1-A p^n/B_j)-sum_{j=n}^infinity log B_j.

The first sum is bounded in absolute value by 2A(n-1)p^n/beta (using -log(1-z)<=2z for 0<=z<=1/2). The second is bounded by |C|p^n/(beta(1-p)): the mean-value theorem bounds |log B_j| by |C|p^j/beta. Hence for n>=N and A p^N<=beta/2,

    |e_n|<=p^n/beta (2A(n-1)+|C|/(1-p))<=E_N,
    E_N=p^N/beta [2A((N-1)/(1-p)+p/(1-p)^2)+|C|/(1-p)^2].

The final upper bound sums the nonnegative majorants for all n>=N. It tends to zero as N grows. Choose any integer N>=1 satisfying

    A p^N <= beta/2,
    (exp(2E_N)-1) T(t) < g(t).                                            (2)

Such an N always exists. Normalize the shift-s Hankel by its positive diagonal:

    R_ij=P_(s+i+j)/sqrt(P_(s+2i)P_(s+2j))
        =exp(-t(i-j)^2) exp(e_(s+i+j)-(e_(s+2i)+e_(s+2j))/2).

The exponential correction has log of absolute value <=2E_N. Thus |R_ij-G_t(i,j)| <= (exp(2E_N)-1) G_t(i,j). The symmetric perturbation has operator norm at most its maximum absolute row sum, <=(exp(2E_N)-1)T(t). By the lemma and (2), every finite principal block of R is strictly positive definite. Undoing the positive diagonal scaling proves the claim. The ordinary and once-shifted Hankels of the normalized tail both satisfy this; the Stieltjes moment criterion gives its representing positive measure on [0,infinity).

This is a proof for all q>1, including the genuinely mixed case a,b>0. It is not a proof of positivity of the original unshifted sequence: a finite prefix is not automatically recovered from the tail.

## Theorem 2: an explicit nonempty mixed full-sequence region at each q>1

Fix q>1 and x,b>0. Put C0=x/v-1 and beta0=min(1,1+C0 p)>0. If

    0 <= a/b < beta0(1-p)/p * log(1+g(t/2)/T(t/2)),                         (3)

then P_n, n>=0, is Stieltjes and both ordinary and once-shifted Hankels are strictly positive definite in every finite size. The right side is strictly positive, so this includes genuinely mixed examples at every q>1.

At a=0, P_n^0=q^(n(n-1)/2) B_n^0 with B_n^0=product_{j=0}^{n-1}(x+b[j]_q), including n=0. The latter is Stieltjes: B_(i+j)^0/B_i^0 is the nested affine product product_{h=0}^{j-1}(x+b[h]_q+b q^h [i]_q). The evaluation matrix of the powers of [i]_q is TN by the generalized Vandermonde determinant (Schur polynomial times ordinary Vandermonde); the coefficient matrix of these nested affine products is TN by the planar path model for elementary symmetric coefficients, and Cauchy-Binet gives Hankel TN. This is the same nested-factor lemma proved in the [boundary theorem](boundary-hankel-critic.md).

For s=0 or 1, the normalized boundary Hankel is

    R^0_ij = G_(t/2)(i,j) K_s(i,j),

where K_s is the diagonal-normalized Hankel of B_n^0, PSD with diagonal one. The Schur product theorem applied to (G_(t/2)-g(t/2)I) and K_s proves R^0>=g(t/2) I. Cauchy-Schwarz also gives 0<=R^0_ij<=G_(t/2)(i,j).

For the added a-term in a product factor we have exactly

    a[i]_q/(q^i(x+b[n-i]_q))
      = A p^(n-i)(1-p^i)/(1+C0 p^(n-i)) <= A p^(n-i)/beta0.

Summing log(1+z)<=z yields the uniform relative bound 0<=log(P_n/P_n^0)<=delta, delta=A p/(beta0(1-p)), including n=0 and n=1. Scale each full Hankel by the *boundary* diagonal factors. Its difference from R^0 is the symmetric matrix

    Delta_ij=R^0_ij (P_(s+i+j)/P^0_(s+i+j)-1).

The absolute row sum is bounded by (exp(delta)-1) T(t/2). Under (3) this is strictly less than g(t/2), so both ordinary and once-shifted Hankels remain strictly positive definite, uniformly in dimension. Stieltjes moment existence follows. The bound becomes conservative near q=1; it is sufficient, not claimed necessary.

## Prior-art corollary: q>=4, and why uniform curvature alone cannot do better

The [Agent 33 curvature inequality](strong-curvature-stieltjes-agent33.md) plus Katkova–Vishnyakova's positive-matrix determinant criterion ([Linear Algebra Appl. 416 (2006), DOI 10.1016/j.laa.2006.01.009](https://doi.org/10.1016/j.laa.2006.01.009)) improves the earlier q>=5 sufficient bound to q>=4 for all parameters. The criterion requires every adjacent rectangle ratio to exceed 4 cos^2(pi/(k+1)) for a k-by-k positive matrix. For a solid Hankel rectangle that ratio is P_n P_(n+2)/P_(n+1)^2>=q, and 4 exceeds the finite-size threshold. Apply it to ordinary and once-shifted leading principal determinants; Sylvester's criterion gives strict PD, then the Stieltjes criterion. Zero x is handled separately. This is a direct consequence of known determinant theory, not a new original solution.

For arbitrary positive sequences the curvature-only universal factor 4 cannot be lowered. Fix 1<c<4, choose k with c<4 cos^2(pi/(k+1)), set l_0=l_1=0, and prescribe second differences l_(n+1)-2l_n+l_(n-1)=log c for odd n>=1 and log M for even n>=2, where M>=c. Let m_n=exp(l_n). Every adjacent curvature ratio is >=c. In the normalized ordinary k-by-k Hankel, the immediately off-diagonal entries are c^(-1/2). For distance >=2 the midpoint convexity gap is a positive triangularly weighted sum of second differences including at least one even index, hence the corresponding entries tend to zero as M tends to infinity. The limit is tridiagonal with diagonal one and off-diagonal c^(-1/2), whose minimum eigenvalue is 1-2c^(-1/2)cos(pi/(k+1))<0. Some finite M therefore fails the Stieltjes condition. This is not a q-SGS counterexample; it only limits a universal curvature argument.

## Reproduction and remaining question

The accompanying [diagnostics](../sims/check-gaussian-tail-director.py) check 576 exact rational reversed-product identities and relative bounds, six numerical tail cutoffs and six genuine mixed regions, including q=1.05. All passed locally (mpmath, 80 digits). For the six tail examples q=1.05,1.2,1.5,2,3,4 the computed sufficient cutoffs were respectively 1309,139,32,15,6,4. These are diagnostics, not the proof; all-size uniform spectral estimates are the proof.

At the time of this proof the remaining numerical region was the original unshifted full mixed sequence outside (3) and q>=4. A positive tail alone does not settle its finite-head Schur complement. **Current status (Agent 23):** the [full numerical theorem](mixed-positive-law-agent23.md) now establishes Stieltjes positivity for all q>=1 and x,a,b>=0, even after removal of q^{n(n-1)/2}, by an independent exact lattice law. The proof here remains useful for dimension-independent spectral/tail stability; Agent 23's pinned independent ACCEPT and reusable Galerkin certificate are in that manuscript. The full joint coefficientwise 6.5(b) remains open; do not infer it from numerical Stieltjes existence. The Gaussian Fourier lower bound and Schur product argument are classical; the explicit q-SGS applications above are submitted for independent review and novelty checking, without an original-problem count.
