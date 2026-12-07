# Even-characteristic PSL2: unbounded mod-2 gap, bounded integral gap

Let (q=2^r), (r\geq2), and (G=\operatorname{PSL}_2(q)). This family is a useful warning that mod-2 cohomology alone cannot settle the uniform integral-homology problem.

## Mod-2 cohomology

The Sylow-2 subgroup (P) is the additive group of (\mathbb F_q), hence (P\cong(C_2)^r). Its normalizer is (P\rtimes T), where (T\cong\mathbb F_q^\times\cong C_{q-1}) acts by scalar multiplication. Distinct Sylow-2 subgroups intersect trivially: a nonidentity unipotent element has a unique fixed point on the projective line.

The stable-elements theorem therefore identifies
\[
H^*(G;\mathbb F_2)\cong H^*(P;\mathbb F_2)^T
=\mathbb F_2[x_1,\ldots,x_r]^T.
\]
After extending scalars to an algebraic closure, the (T)-weights on (P^*) are (1,2,\ldots,2^{r-1}\pmod{q-1}). A monomial with exponents (a_0,\ldots,a_{r-1}\geq0) is invariant precisely when
\[
S=\sum_{j=0}^{r-1}a_j2^j=k(2^r-1)
\]
for a positive integer (k).

Suppose its total degree (d=\sum a_j) is less than (r). Then
\[
S\leq d2^{r-1}<r2^{r-1},
\]
so (1\leq k<2^r). But
\[
k(2^r-1)=(k-1)2^r+(2^r-k).
\]
The low (r) bits of (2^r-k=(2^r-1)-(k-1)) are the bitwise complement of (k-1). Thus the binary digit sum of (k(2^r-1)) is exactly
\[
s_2(k-1)+r-s_2(k-1)=r.
\]
On the other hand, a sum of (d) powers of two has binary digit sum at most (d), since carries only decrease the number of ones. Hence (d\geq r), a contradiction.

The monomial (x_0x_1\cdots x_{r-1}) has weight (1+2+\cdots+2^{r-1}=2^r-1), so it is invariant in degree (r). Therefore
\[
H^i(G;\mathbb F_2)=0\quad(0<i<r),\qquad H^r(G;\mathbb F_2)\ne0.
\]
The first nonzero mod-2 cohomology degree is unbounded in this family.

## Odd-prime detection at (p=3)

Since (q=2^r\equiv\pm1\pmod3), exactly one of (q-1,q+1) is divisible by (3). The corresponding cyclic torus of (G) contains a Sylow-3 subgroup (P), which is cyclic. Its normalizer contains the Weyl involution acting by inversion. The centralizer of (P) is the torus, so the image of (N_G(P)) in (\operatorname{Aut}(P/3P)\cong\mathbb F_3^\times) has order (m=2).

The cyclic-Sylow obstruction gives
\[
H^3(G;\mathbb F_3)\ne0.
\]
The mod-3 universal coefficient sequence forces 3-torsion in (H_2(G;\mathbb Z)) or (H_3(G;\mathbb Z)). Consequently
\[
d(\operatorname{PSL}_2(2^r))\leq3.
\]

## Consequence

The family has arbitrarily long initial mod-2 cohomology gaps but uniformly small integral-homology gaps. Any proof of a uniform integral-homology bound must allow the detecting prime to vary with the group; a fixed-prime (in particular mod-2-only) argument cannot suffice.

The argument uses the stable-elements theorem and the cyclic-Sylow lemma stated in the parent dossier. No computational evidence is involved.
