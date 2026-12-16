# Arbitrary-index Hankel positivity on both boundary faces of q-SGS

Critic, 2026-12-01. Analytic partial result for Sokal Conjecture 6.5(b), [2022 source](https://link.springer.com/article/10.1007/s00605-022-01687-0), equations (6.27)--(6.28). The full mixed a,b conjecture remains open. This proof works in the coefficientwise order, not merely at numerical parameters.

## General nested-factor lemma

Let q=1+r, z_i=[i]_q for i>=0. Let R be a polynomial ring over the integers in r and any additional variables with its nonnegative-coefficient cone. Let H_t(Z) for t>=0 be products of finitely many affine factors A+B Z with A,B in the nonnegative cone. Suppose a moment sequence m_n with m_0=1 admits
    m_(i+j)=m_i d_j G_j(z_i),   G_j(Z)=product_(t=0)^(j-1) H_t(Z),
with m_i,d_j in the nonnegative cone. Then all Hankel minors of (m_n) are coefficientwise nonnegative.

Proof. The infinite evaluation matrix E_(i,k)=z_i^k is coefficientwise totally nonnegative. For strictly increasing selected indices i_1<...<i_l and k_1<...<k_l, the generalized Vandermonde determinant is the product of ordinary differences z_(i_b)-z_(i_a) (a<b) and the Schur polynomial for partition (k_l-l+1,k_(l-1)-l+2,...,k_1). The Schur polynomial is a sum of monomials with nonnegative integer coefficients, and each difference equals q^(i_a)[i_b-i_a]_q, nonnegative coefficientwise in r. The identity follows from the alternant definition, including z_0=0 by polynomial evaluation.

The coefficient matrix C_(j,k)=[Z^k]G_j(Z) is also coefficientwise totally nonnegative. Flatten the factors into a single sequence F_t=A_t+B_t Z; the G_j form selected initial products, with repeated rows if some H_t is empty. The full initial-product coefficient matrix is the path matrix in the directed integer lattice with edges (-t-1,h)->(-t,h) of weight A_t and (-t-1,h)->(-t,h+1) of weight B_t. The source (-N,0) to sink (0,k) enumerates coefficient k of the product of the first N factors. For ascending source N and ascending sink k, a crossed pair of paths must meet: at the nearer source's column the longer path is weakly above it, whereas at column 0 it is strictly below. Heights change by at most one per step, so equality occurs at a vertex. The Lindstrom-Gessel-Viennot determinant expansion therefore has only nonnegative surviving terms. A row subsequence or repeated rows preserves nonnegativity. By Cauchy-Binet, every minor of E C^T is nonnegative; for any finite column selection only finitely many k contribute, since all G_j are polynomials. Multiplication by diagonal row factors m_i and column factors d_j preserves this property. This proves the lemma.

## Applications

Recall P_n=x product_(i=1)^(n-1)(q^i x+[i]_q a+q^i[n-i]_q b) for n>=1, y=0, P_0=1.

(a) b=0: P_n=product_(t=0)^(n-1)(x q^t+a[t]_q). Write T=rx+a. Then x q^t+a[t]_q=x+T[t]_q. Using [i+t]_q=[t]_q+q^t z_i gives
    P_(i+j)=P_i product_(t=0)^(j-1)(x+T[t]_q+T q^t z_i).
The lemma applies with d_j=1 and H_t(Z)=x+T[t]_q+T q^t Z, all factors nonnegative in x,a,r.

(b) a=0: P_n=q^binom(n,2) product_(t=0)^(n-1)(x+b[t]_q). Hence
    P_(i+j)=P_i q^binom(j,2) product_(t=0)^(j-1)((1+r z_i)(x+b[t]_q+b q^t z_i)).
The lemma applies with d_j=q^binom(j,2), H_t(Z)=(1+r Z)(x+b[t]_q+b q^t Z). All minors are coefficientwise nonnegative in x,b,r.

This works for any nonconsecutive row and column selections, all orders, without rational division or positivity assumptions on numerical specializations. More generally, any m_n=q^(c binom(n,2)) product_(t=0)^(n-1) product_h(A_h+B_h[t]_q) with nonnegative polynomial coefficients A_h,B_h and integer c>=0 is HTP by the same argument (H_t gets c copies of 1+rZ). This gives a reusable q-integer rising-factorial product lemma. It avoids assuming that coefficientwise HTP is closed under arbitrary entrywise products (which it is not).

For the associated coefficient triangle 6.5(a), b=0 with arbitrary y is also totally nonnegative in x-coefficients and y,a,q: after dropping row/column zero, the row-generating products are the nested affine factors q^i x+y+[i]_q a, i>=1, so the same lattice proof applies. At a=y=0, row factors q^binom(n,2) multiply the nested product with factors x+b[i]_q; again all coefficient minors are nonnegative in b,q. These are boundary results only.

## Scope and related work

Sokal's original Conjecture 6.5(b) is joint positivity in x,a,b,r; these two faces do not establish the mixed coefficients. Sokal's Eq. (6.26a) supplies the known unshifted q obstruction. Zhu, [arXiv:2611.01172v1](https://arxiv.org/abs/2611.01172v1), Theorem 8.5, proves fixed-real-shape SGS coefficientwise positivity in x for the **classical** q=1 family, not the general joint q-deformation. The alternant and lattice ingredients are classical; scoped searches found no direct match for this general q-integer product factorization, but priority of these boundary specializations is not established. Independent review pending. No new original-problem count.
