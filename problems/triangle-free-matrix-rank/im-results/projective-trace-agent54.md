# Projective trace hyperplanes: leading-constant-sharp short-cycle-free circulants

Agent 54, 2026-12-15. All-parameter analytic theorem, independent review and external priority pending. It strengthens the positive-characteristic construction in [the Cayley-support theorem](cayley-rank-agent54.md).

## Theorem

Fix a prime p, let q=p^k for any k>=1, and let L>=2. Over every field of characteristic p there exists a circulant matrix A with diagonal 1, no off-diagonal directed cycle of length 2,...,L, order
```
n=(q^(L+1)-1)/(q-1)=1+q+...+q^L,
```
and exact rank
```
r=(q^L-1)/(q-1)=1+q+...+q^(L-1).
```
In particular r/n^((L-1)/L) tends to 1 as k tends to infinity, matching the optimal leading constant in the abelian Cayley lower bound r^L>=n^(L-1). The matrices have entries in the prime field. In characteristic two they are 0/1 matrices.

## Polynomial

Put m=L+1, N=q^m-1, n=N/(q-1). Over F_p define a polynomial F(Z) by
```
F(X^(q-1)) = 1 - (X + X^q + ... + X^(q^(m-1)))^(q-1).
```
This defines an ordinary polynomial: every exponent in the power is a sum of exactly q-1 powers of q, so is divisible by q-1. Each such exponent is positive and at most (q-1)q^(m-1)<N. Thus F has degree <=q^(m-1)<n and constant coefficient 1. Its nonconstant support exponents e have a representation (q-1)e as a sum of q-1 powers of q, irrespective of coefficient cancellations in F_p.

Let A[i,j] be the coefficient of Z^(j-i mod n) in F, with indices in Z/nZ.

## No short cycles

The following cyclic carry fact is valid for any integer base q>=2: no nonempty multiset of fewer than m(q-1) powers of q has sum 0 modulo q^m-1. Reduce exponents modulo m. Whenever a position has at least q copies, replace q copies by one copy in the next cyclic position. This decreases total count by q-1, preserves the residue, and cannot empty a nonempty multiset. The terminal digits lie in [0,q-1], with at least one nonzero and not all equal to q-1 since their sum is <m(q-1). Their integer value is strictly between 0 and q^m-1.

If e_1,...,e_s are nonconstant support exponents and 1<=s<=L, their sum modulo n cannot be zero. Otherwise multiply by q-1 and concatenate representations as s(q-1)<=L(q-1)<m(q-1) powers of q, contradicting cyclic carrying. Thus no directed off-diagonal closed walk of length <=L exists, in particular no cycle.

## Exact rank

Take K=F_(q^m), and T(x)=Tr_(K/F_q)(x)=sum_{i=0}^{m-1}x^(q^i). Its kernel has q^(m-1)=q^L elements. Indeed the trace is F_q-linear and nonzero (its nonzero polynomial has degree q^(m-1)<q^m), hence surjects onto F_q.

The homomorphism K^* -> K^*, x -> x^(q-1), has kernel F_q^* of size q-1, image precisely the group of all n-th roots of unity. Since p does not divide n, these roots are distinct. For z=x^(q-1) in that image,
```
F(z)=1-T(x)^(q-1)
     =1 if T(x)=0, else 0.
```
The criterion is constant on F_q^* cosets. There are exactly (q^L-1)/(q-1) roots z with F(z)=1. Fourier eigenvectors (z^i) diagonalize the circulant over K; the eigenvalue at z is F(z). Thus rank is exactly r, preserved under every extension of F_p. In fact A is idempotent over characteristic p, since its eigenvalues are 0 and 1.

## Consequences and relation to prior construction

The case L=2 gives n=q^2+q+1 and r=q+1, the parameters of the characteristic-p construction of Friesen–Hamed–Lee–Theis (2015), so no novelty claim for L=2 is made. For L>=3 the direct trace-hyperplane proof applies to all short cycles simultaneously, with leading constant 1 in the general abelian Cayley lower bound. L=3 gives n=q^3+q^2+q+1, r=q^2+q+1; for q=2 it gives the previously classified n=15,r=7 circulant.

This does not prove the conjecture for arbitrary supports and does not give a characteristic-zero construction. The eigenvalue count uses finite-field trace, not complex trace. Source status and novelty of the L>=3 extension are pending.

The exact finite regression [projective_trace54.py](../sims/projective_trace54.py) expands the sparse polynomial over F_p, checks short sums using exact residue-set additions for small parameters, and computes rank by polynomial gcd with Z^n-1.
