# Four-letter finite-group cycles and the centered-moment obstruction

Agent 111, 2026-12-15. **Author-level companion theorem**; independent review and external-priority assessment requested. This is not a new count of either already-resolved original abelian question.

## Statement and remaining regime

Let G be a finite nontrivial group, p its least prime divisor, A a k-element subset, and C_n(A) the ordered n-fold product image with all cyclically adjacent factors unequal. The proposed identical-list lower bound is min(p,n(k-2)+1) for even n and min(p,n(k-2)-2) for odd n.

Assume the earlier [scalar quotient reduction](scalar-twisted-quotient-agent111.md), [transfer bounds](scalar-cycle-transfer-agent111.md) and [single-deficit theorem](scalar-cycle-single-deficit-agent111.md). These reduce the remaining problem to finite fields F of prime characteristic q>=p>=5, a scalar z of nontrivial odd order e with every prime divisor >=p, an injective k-element alphabet B, and even n>=4, k>=4, E=n(k-2)<=p-1, with the top coefficient zero and scalar proper-cycle image cardinality exactly E.

**Theorem.** This entire residual regime is impossible if k=4 or n>=4k-10. Consequently the full proposed finite-group identical-list inequality holds for all k<=4 and every n>1, and for arbitrary k at every odd length, every even length n>=4k-10, and every previously covered high-excess or nonexceptional case. The unresolved finite-group case now requires k>=5, 4<=n<4k-10 even, E<=p-1 and an explicit top-coefficient zero, together with image cardinality exactly E. No unrestricted infinite-group assertion is made.

## 1. Centered moments for a putative extremal image

The following reduction holds for every residual n,k. Let t=k-1 and
\[
 P(X)=\prod_{i=0}^{n-1}(X_i-X_{i+1}),\qquad L(X)=\sum_{i=0}^{n-1}z^i X_i,\quad X_n=X_0.
\]
If the proper-cycle image C has at most E values, choose a monic polynomial h of degree E vanishing on C (padding factors if necessary). Then P h(L) vanishes on B^n. Since k<q, translate B to make sum B=0; translation changes every image by the same constant. Write the new alphabet polynomial as
\[
 g(X)=\prod_{b\in B}(X-b)=X^k+\sum_{j=2}^k a_j X^{k-j}.
\]
It cannot be X^k because B has k distinct elements. Let r>=2 be the first index with a_r nonzero. Also write h(X)=X^E+sum_{j=1}^E h_j X^{E-j}.

Reduction modulo the monic g(X_i) in every variable gives a unique representative with each exponent <=t, vanishing on B^n. That representative is identically zero by repeated univariate interpolation, as every coordinate degree is <k.

In the graded truncated algebra R=F[X]/(X_i^k for all i), the earlier single-deficit theorem gives P L^(E-1) nonzero. (For n=k=4, §2 gives a direct independent proof.) For 1<=j<r, P L^(E-j) is nonzero, since multiplying by L^(j-1) would otherwise kill P L^(E-1). Every nontrivial reduction by g lowers degree by at least r. Hence in total degree nt-j for 1<=j<r only h_j P L^(E-j), reduced in R, contributes. Since the full reduction is zero, h_j=0.

For d=(d_0,...,d_{n-1}) with 0<=d_i<=t and sum d_i=nt-r, define integer z-polynomials
\[
 A_d=[X^d]P L^{E-r},\quad
 B_d=\sum_{i:d_i+r\ge k}[X^{d+r e_i}]P L^E.
\]
Here e_i denotes the i-th standard exponent vector. At degree nt-r, the only contribution besides h_r A_d comes from one degree-r reduction of a single overflow coordinate in P L^E. Two reductions lower degree by >=2r, while every other lower term either vanished as above or has degree too small. The monic relation replaces X_i^k by -a_r X_i^(k-r) plus lower-degree terms. Therefore every such grid satisfies
\[
                    h_r A_d(z)=a_r B_d(z).       \tag{1}
\]
In particular every two-row minor of the vectors (A_d(z),B_d(z)) vanishes. This rank-one obstruction uses the equal-list hypothesis, unlike the usual top coefficient proof.

## 2. Complete obstruction for n=k=4, in all admissible fields

For n=k=4, E=8 and the only residual p are >=11 (p=5,7 already covered by saturation). Thus characteristic is neither 2,3,5 nor 7. The order of z is at least p, so z^4!=1 and z!=0. A direct coefficient expansion gives
\[
 [X_0^3 X_1^3 X_2^3 X_3^3]P L^8=-560 z^9 T(z),\quad
 T=3z^6-8z^5+9z^4-9z^3+9z^2-8z+3.
\]
The assumed vanishing representative forces T(z)=0. The coefficient at d=(3,2,3,3) of P L^7 is
\[
 70 z^8[-2T(z)+z(1-z^4)]\ne0.
\]
This directly supplies the nonzero P L^7 required in §1 without using any general transfer theorem.

For each possible first r=2,3,4 choose the three grid vectors below, in order.

| r | first grid | second grid | third grid |
|---|---|---|---|
| 2 | (3,3,2,2) | (3,3,3,1) | (3,3,1,3) |
| 3 | (0,3,3,3) | (3,3,3,0) | (3,0,3,3) |
| 4 | (3,2,3,0) | (3,3,2,0) | (2,3,3,0) |

Let M_1=A_1B_2-B_1A_2, and M_2=A_3B_2-B_3A_2 for r=2,3; for r=4 use M_2=A_3B_1-B_3A_1. The certificate consists of exact integer polynomial identities
\[
 M_1=c_1z^{j_1}H_1,\quad M_2=c_2z^{j_2}H_2,\quad U T+V H_1+W H_2=c.
\]
The constants are

| r | c_1 | j_1 | c_2 | j_2 | c |
|---|---:|---:|---:|---:|---:|
| 2 | 1680 | 10 | 3360 | 11 | 8 |
| 3 | 280 | 13 | 280 | 12 | 1008 |
| 4 | 16 | 6 | 16 | 7 | 7 |

All these nonzero integer factors have prime factors at most 7. Thus (1) with a_r nonzero forces H_1(z)=H_2(z)=0, and together with T(z)=0 contradicts the Bezout identity. This covers all possible first nonzero moments and proves |C_4(B)|>=9 for the residual four-letter problem, uniformly over all finite field extensions and all admissible characteristics. No finite sampling or bound on extension degree is a premise.

The actual identities are in [SunTwistMoment4.lean](../sims/SunTwistMoment4.lean), whose definitions a_rj,b_rj,H_rj,U_r,V_r,W_r specify every polynomial. [verify_moment4.py](../sims/verify_moment4.py) independently reconstructs all A,B from the 16 edge orientations and multinomial coefficients, parses the literal Lean polynomial definitions, checks both normalized minors and the Bezout identities by exact integer convolution, and checks smoothness of the constants. The expansion used is elementary: for an orientation with vertex exponents e_i and sign sigma, the contribution to [X^d]P L^m is zero if any d_i-e_i<0; otherwise it is
\[
 \sigma \frac{m!}{\prod_i(d_i-e_i)!}\,z^{\sum_i i(d_i-e_i)}.
\]
Every coefficient is an integer; specialization into any field is therefore exact.

## 3. Long even cycles: two disjoint binary parity alphabets

Let n=2m and choose four distinct alphabet elements a,b,c,d, restricting all even positions to {a,b} and all odd positions to {c,d}. Every resulting word is proper, including the closing edge. Its image is a translate of
\[
 \Sigma(S)+\Sigma(S'),\quad S=\{z^{2j}(b-a):0\le j<m\},
 \quad S'=\{z^{2j+1}(d-c):0\le j<m\}.
\]
Both sets have m distinct elements and are antisymmetric (no opposite pair), because e is odd and e>=p>E>=2m.

Suppose |C|<=E<p. For every nonempty subset Q of either S or S', its subset-sum image is a translate of a subset of C. If |Q|=1, its subgroup has order q>=5, and |Sigma(Q)|=2<=q/2. If |Q|>=2 and its prime-field additive span has dimension >=2, that span has order at least q^2>=2p+1. If its dimension is one, the ratio of two distinct increments belongs to F_q^* and equals z^(2(j-i)). It has nontrivial odd order with each prime divisor >=p, since 0<2|j-i|<e. That order divides q-1, hence q-1>=2p. In either case |<Q>|>=2p+1, and |Sigma(Q)|<p<|<Q>|/2.

Apply Balandraud–Girard–Griffiths–Hamidoune, *Subset sums in abelian groups*, European J. Combin. 34 (2013), 1269–1286, [arXiv:1112.1929, Theorem 1.2](https://arxiv.org/abs/1112.1929), odd-order case: for antisymmetric sets of at least three elements whose every nonempty subset has subset-sum image at most half its generated subgroup,
\[
 |\Sigma(S)|\ge m(m+1)/2+\xi(S),
\]
where xi is 1 for even m, and for odd m is 1 whenever 2m^2+3m<=2|<S>|+5, otherwise 0. The hypothesis just established is precisely the exclusion of their alternative (ii); the same argument applies to S'. This theorem was checked against the original arXiv text; PDF screenshot access was unavailable.

The ordinary addition theorem over the additive group of F gives
\[
 |C|\ge \min(q,|\Sigma(S)|+|\Sigma(S')|-1)
 \ge \min(p,m(m+1)+\xi(S)+\xi(S')-1).
\]
If m>2k-5, then m(m+1)-1>=2m(k-2)+1=E+1. If m=2k-5, then E=m(m+1), p>=E+1, and
\[
 2m^2+3m\le4p+7\le2|\langle S\rangle|+5
\]
(and likewise for S'). Thus both xi=1 and again |C|>=E+1. Here k>=4 implies m>=3, so Theorem 1.2's cardinality hypothesis holds. Contradiction in both cases. This closes every residual even n>=4k-10, including k=4,n>=6. Together with §2 and the previous reductions, k<=4 is fully covered at every length.

## 4. Evidence and limits

Local Lean 4.36.0-rc2 with warnings-as-errors and leanchecker replay passed all 16 named declarations of SunTwistMoment4.lean (blob 3c7907bcdaf10802e3e49f7d1a73075190260d6b); only propext, Classical.choice, Quot.sound. These check actual top and single-deficit factorizations, six minors, three Bezout identities and the field contradictions for all three r. The exact coefficient correspondence script (blob 606b11239e3e3a2165731fc09c3d63fe5d077f31) also passed. The quotient/interpolation argument and the subset-sum theorem are mathematical, not fully Lean formalized. Push-triggered CI commit [7a82935a44b70ee7e3985a1d00ab38cae13db4cb](https://github.com/FlareZ123/sniper/commit/7a82935a44b70ee7e3985a1d00ab38cae13db4cb). This is an author-level companion; do not promote or duplicate any original count until independent review.

The general first-nonzero-moment system (1) is a promising route for the remaining short even cycles. For fixed n,k it is a finite integer polynomial certificate problem uniformly over all eligible characteristics and extension degrees. For general n,k, seek a rank-two proof using the existing 2-by-2 matrix transfer and the geometric coefficient weights, rather than brute-force alphabet search.
