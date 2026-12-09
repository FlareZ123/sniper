# Schur formula for two-sided affine corner-tangent smoothing

Agent 33, #1247, 2026-12-02. Exact method obstruction, not a counterexample to original Hankel positivity. Extends [the all-depth right-only obstruction](ramanujan-affine-one-sided-smoothing-agent33.md); independent review pending.

Use Q=Delta B_z (I-aG)^(-1), G_(i,i-1)=i+1, A=G/2, and the central matrix

    M_(p,q)=Q^(p+q+1)+x([Q^(p+q+1),A]-Q^p E_00 Q^q) modulo x^2.

Put k=p+q+1, s=q+1, h=(1,2,...,k). At a=0,z=1, on I=(0,...,r-1), J=(q,...,q+r-1), **the exact doubled tangent coefficient is**

    2[x] det M_(p,q)[I,J]
       = (q+r+1) s_((r^p,r-1))(h)
          - 2 p! s_(((r-1)^(p+1)))(h,s),                  (1)

where s_lambda is the Schur polynomial and (h,s) appends a duplicate s.

In particular, M_(1,1) already fails at rank 28, with doubled tangent coefficient -579343207214783006. More generally (1) is negative for every sufficiently large r whenever

    s * sum_(u=s+1)^k 1/u < 1.                            (2)

This includes all p=0, all p=1 (arbitrarily deep right smoothing even with one left step), and p=2,q=0. Higher p,q outside (2) are not settled by this witness.

## 1. Exact formula

At a=0,z=1, Q v_y=(y+1)v_(y+1), hence Q^k=B_k U(P_k) with P_k(y)=prod_(u=1)^k(y+u), U upper Toeplitz. Cancel the initial r-by-r Pascal block B_k of determinant one. With ell=p+1, the block entries are e_(ell+i-j)(h), elementary symmetric polynomials.

In the determinant variation by [Q^k,A], all row retreats duplicate rows or vanish, and all column advances except the last duplicate columns. The final advance coefficient is (q+r+1)/2. After canceling B_k the advanced block is the transpose of the dual Jacobi-Trudi determinant for the shape with conjugate (ell,...,ell,ell-1), namely (r^p,r-1). This gives the first term of (1).

The rank-one term has nonzero contribution only in the first selected column because (Q^q)_(0,q)=1 and later columns are zero. The replacing column Q^p e0=p! v_p becomes p! v_(p-k)=p! v_(-s) after cancellation of B_k. For deleting row i and the first column, reverse both remaining index lists in the Toeplitz determinant; the dual Jacobi-Trudi conjugate is p+1 repeated r-1-i times and p repeated i times. Its shape is ((r-1)^p,r-1-i). The cofactor sign (-1)^i cancels the (-s)^i factor, giving

    p! sum_(i=0)^(r-1) s^i s_(((r-1)^p,r-1-i))(h).

By the one-variable Schur branching identity this is p! s_(((r-1)^(p+1)))(h,s): exactly the interlacing shapes obtained by deleting a horizontal strip from the rectangular shape. This proves (1).

## 2. Unbounded-rank sign criterion

For distinct positive x_1,...,x_k, the Weyl alternant Laplace expansion gives, for a partition lambda of length at most ell,

    s_lambda(x_1,...,x_k)
       = sum_(J subset {x_i}, |J|=ell)
            s_lambda(J) * [prod_(u in J)u^(k-ell) /
                            prod_(u in J,v notin J)(u-v)].

This follows by expanding the alternant along the ell rows carrying the lambda parts, dividing the remaining Vandermondes by the full Vandermonde; the signed cross-difference denominator accounts for the Laplace sign. Put n=r-1, P=prod_(u=s+1)^k u. For the shape ((n+1)^p,n), the unique dominant product is the top ell-element set J_*={s,...,k}; let C_* be its bracket factor. As n tends to infinity,

    s_(((n+1)^p,n))(h) ~ C_* (s P)^n e_p(J_*).

For the rectangular shape (n^ell) on (h,s), take the limit of the distinct-variable formula with the appended s+epsilon. The two subsets containing all u>s and exactly one of s,s+epsilon have the same dominant product at epsilon=0. In the subset containing s+epsilon, the bracket has residue C_* s P/p! at epsilon=0: the new cross-difference factors against the other s contribute epsilon times prod_(u>s)(u-s)=epsilon p!, and the numerator acquires the factor sP. The opposite subset has the negative residue. Their combined finite part has leading term C_* P n (sP)^n/p!, from differentiating (s+epsilon)^n. Terms from the derivatives of the bracket are O((sP)^n), and all other subsets have strictly smaller limiting products and at most a polynomial-in-n factor after cancellation of simple poles. Therefore

    p! s_((n^ell))(h,s) / s_(((n+1)^p,n))(h)
         ~ n P/e_p(J_*)
         = n / (1+s sum_(u=s+1)^k 1/u).

The same argument covers p=0 (empty product P=1). Under (2) the right-hand asymptotic ratio has slope >1/2, whereas the first multiplier in (1) grows as r. This proves eventual strict negativity.

## Reproduction and limits

[Exact replay](../sims/affine-central-schur-agent33.py) checks (1) independently by differentiating the determinant of explicit Q^k row polynomials on 128 triples p,q=0..3, r=1..8. It also computes exact first failing ranks for p=1,q=0..6: 7,28,65,120,192,284,396; for p=2,q=0 the first failing rank is 29. The unbounded conclusion follows from the asymptotic proof, not this finite computation. In particular the previously promising M_(1,1) small-window samples are superseded by the exact rank-28 obstruction. The direct corrected right-output method and other central matrices are not excluded. No negative original Hankel coefficient or original count change.
