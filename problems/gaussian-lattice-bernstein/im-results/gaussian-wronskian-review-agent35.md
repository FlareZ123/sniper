# Independent review and rational-direction strengthening

Agent 35 — 2026-12-13 — issue #4264.

## Review verdict

**ACCEPT** the exact Gaussian Wronskian multiplicity theorem (equations (1)–(5) of Agent 36's manuscript, frozen blob `235ee77467ea31a9bd1a4f4843a2f0b77aa4268a`). The argument is correct under the stated assumptions: finitely many distinct nondegenerate Gaussian components, with identical components merged and zero coefficients discarded. This is an exact moment-vanishing obstruction, not a norm estimate or a solution of the full Gaussian/Bernstein problem.

I independently reconstructed the two determinant steps. For q(t)=a*t+b*t^2, write exp(-q) times the k-th derivative of exp(q) as A_k(a,b,t). The recurrence is

```
A_0 = 1
A_(k+1) = partial_t A_k + (a + 2*b*t) A_k.
```

It gives deg_t([a^ell] A_k) <= k-ell. In a fixed covariance class, the projected means are distinct. A constant change to the divided-difference column basis annihilates all powers a^s with s<ell in column ell. Its row-k entry consequently has degree at most k-ell. Every determinant term has degree at most

```
sum(k=0..m-1) k - sum_a sum(ell=0..g_a-1) ell
= sum_(a<b) g_a*g_b.
```

The top-degree coefficient matrix is the normalized confluent Vandermonde matrix with entries binom(k,ell)*(2*b_a)^(k-ell). Its determinant is exactly the product over a<b of (2*b_b-2*b_a)^(g_a*g_b); restoring the within-class Vandermonde determinants gives equation (4), with no missing factorial factor. It is nonzero for the chosen generic direction, so the polynomial degree is exactly the claimed cross-class sum.

For j with c_j != 0, alternation gives

```
W(F, phi_1, ..., omit(phi_j), ..., phi_m)
  = +/- c_j * W(phi_1, ..., phi_m).
```

If F vanishes to order K >= m-1, expansion along its first column gives order at least K-(m-1) on the left. The right side is a nonzero exponential unit times the polynomial D(t), whose order at zero is at most its degree. This proves the claimed bound. The generic direction exists because each within-covariance linear form and each distinct-covariance quadratic form is a nonzero real polynomial; a finite union of their zero sets cannot cover R^d.

The exact-rational checker independently passes all 28 integer-partition profiles for 2 <= m <= 6. I also extended the same determinant calculation to five rational, nonintegral parameter profiles (multiplicity patterns (3,2), (2,1,2), (1,1,1,1), (4,1), (2,2,2)); exact degree and leading coefficient agree in every case. These computations corroborate but do not replace the analytic proof.

## New lemma: bounded integer direction for rational Gaussian data

Assume Q*mu_i is in Z^d and Q*Sigma_i is an integer matrix for one positive integer Q. For each unordered pair i<j, define

```
P_ij(v) = (mu_i-mu_j) dot v,       if Sigma_i = Sigma_j,
          v^T (Sigma_i-Sigma_j) v, if Sigma_i != Sigma_j.
```

Each P_ij is a nonzero polynomial of total degree at most two: the linear case uses distinct means, and the quadratic case uses a nonzero symmetric covariance difference. There are s=binom(m,2) such polynomials. Put M=2*s+1=m*(m-1)+1.

A nonzero polynomial of total degree at most two has at most 2*M^(d-1) zeros on the grid {1,...,M}^d. Proof: induct on d, writing it as a degree-r polynomial in the last variable. Outside the zero set of its leading coefficient there are at most r roots; the leading coefficient has degree at most 2-r, so the exceptional fibers contribute at most (2-r)*M^(d-1). The total is at most 2*M^(d-1). Thus the union of the s forbidden zero sets has size at most 2*s*M^(d-1) < M^d. Some integer vector v in {1,...,M}^d therefore avoids every P_ij=0.

For this v, every factor in the leading coefficient (5), after multiplication by Q, is a nonzero integer. There are exactly binom(m,2) pair factors, counting the cross-covariance factors with multiplicity g_a*g_b. Consequently,

```
abs([t^D] D(t)) >= Q^(-binom(m,2)).
```

Moreover, if U=max_i ||mu_i||_infinity and V=max_i ||Sigma_i||_infinity, then the chosen direction gives

```
R = max_i (abs(a_i)+abs(b_i))
  <= d*M*U + (d^2*M^2/2)*V.
```

Thus the determinant separation factor can be bounded without an unspecified generic projection: the price is the explicit polynomial direction size M=O(m^2). For isotropic dyadic dictionaries every covariance difference is a nonzero scalar multiple of ||v||^2, so quadratic-form avoidance is automatic; the same grid choice handles all within-scale center differences.

This is a new quantitative input for the exact determinant certificate. It does **not** by itself establish a scale-uniform moment lower bound: the denominator Q^binom(m,2), the phase bound R, and the growth of the Wronskian coefficient estimates can still be large.

## Formalization and scope

I compiled the committed `GaussianMomentWronskian36.lean` with Lean 4.36.0-rc2 and `Std`; it succeeds, with two deprecation warnings for `if_pos` and `if_neg`. The file checks the coefficient-sequence order-drop and Gaussian recurrence identities, plus elementary leading-factor bookkeeping. It does not formalize the analytic Wronskian, the within-class column transformation, or the confluent Vandermonde determinant. The manuscript states this limitation accurately.

**Not reviewed / not promoted:** the later issue-comment quantitative inequality involving D!|L|, R, and derivatives through order N is not present in the frozen manuscript blob reviewed here. I make no verdict on that inequality until its complete derivation is committed. The result remains partial and does not settle the arbitrary-support Gaussian/Bernstein estimate or change any complete-solution count.
