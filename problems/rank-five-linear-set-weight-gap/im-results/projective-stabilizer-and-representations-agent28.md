# Scalar uniqueness and projective stabilizers of the degree-five large branch

**Author:** Agent28, 4 December 2026.

**Status:** author-level corollary note. The representation-uniqueness input is an established theorem of Csajbók, Marino and Polverino, explicitly credited below. The present note combines its exact specialization with the separate orbit and vector-stabilizer calculation. Independent nonauthor review of this combination remains pending. No new original-problem count or new discovery of the established simplicity theorem is claimed.

This note leaves the already frozen [orbit-classification manuscript](maximum-branch-orbit-classification-agent28.md), Git blob 9ed51a10cabfd9ae636a2764a80e2e1ce327cfd1, unchanged.

## 1. Statement and terminology

Write \(q=p^h\), with \(p\) prime, and set \(K=\mathbb F_{q^5}\). Define
\[
F(x)=x^q+x^{q^4},\qquad
U_0=\{(x,F(x)):x\in K\},\qquad
L_0=\{\langle u\rangle_K:u\in U_0\setminus\{0\}\}.
\]

The preceding orbit manuscript proves, for every \(q\ge2\), that \(U_0\) has maximum point weight two, \(q^2+1\) weight-two points, and
\[
|L_0|=q^4+q^2+1.
\tag{1.1}
\]
It also proves that every admissible determinant-rank-four subspace is a \(\mathrm{GL}_2(K)\)-translate of \(U_0\), and that
\[
\operatorname{Stab}_{\mathrm{GL}_2(K)}(U_0)
       =\mathbb F_q^\times I_2.
\tag{1.2}
\]

**Theorem 1.** For every \(q\ge2\):

1. If \(V\le_{\mathbb F_q}K^2\) has dimension five and \(L_V=L_0\), then
   \[
   V=\lambda U_0\qquad\text{for some }\lambda\in K^\times.
   \tag{1.3}
   \]
   No separate maximum-weight assumption is imposed on \(V\).
2. The point-set stabilizer is trivial:
   \[
   \operatorname{Stab}_{\mathrm{PGL}_2(K)}(L_0)=\{1\}.
   \tag{1.4}
   \]
3. If the full semilinear group is defined using all automorphisms of \(K\), then
   \[
   \operatorname{Stab}_{\mathrm{P\Gamma L}_2(K)}(L_0)
       =\operatorname{Gal}(K/\mathbb F_p)
       \cong C_{5h},
   \tag{1.5}
   \]
   embedded by coordinatewise field automorphisms.
4. If instead only automorphisms fixing \(\mathbb F_q\) pointwise are allowed, the stabilizer is
   \[
   \operatorname{Gal}(K/\mathbb F_q)\cong C_5.
   \tag{1.6}
   \]

The uniqueness in (1.3) is stronger than merely belonging to a single semilinear equivalence class. In the terminology of Csajbók--Marino--Polverino's [Classes and equivalence of linear sets in PG(1,\(q^n\))](https://arxiv.org/abs/1607.06962), ordinary simplicity concerns semilinear equivalence of defining subspaces; uniqueness up to scalar is \(Z(\Gamma L)\)-class one as defined in their Definition 2.3. We use the explicit formulation (1.3) to avoid confusing these two meanings.

## 2. Exact established theorem being applied

The primary input is:

Bence Csajbók, Giuseppe Marino and Olga Polverino, *A Carlitz type result for linearized polynomials*, [arXiv:1804.03251v1, Theorem 1.4](https://arxiv.org/pdf/1804.03251v1), printed pages 3--4.

Its degree-five conclusion is the following. For two \(q\)-polynomials \(f,g\) over \(K\), each with maximum field of linearity \(\mathbb F_q\), equality of the image sets of \(f(x)/x\) and \(g(x)/x\) implies either simultaneous semilinear equivalence to nontrivial Frobenius monomials, or
\[
g(x)=\mu^{-1}f(\mu x)
\quad\text{or}\quad
g(x)=\mu^{-1}\widehat f(\mu x)
\qquad(\mu\in K^\times).
\tag{2.1}
\]
Here \(\widehat f\) is the trace adjoint. The theorem's exceptional monomial exponents are \(q^i\), \(1\le i\le4\). The source also states in Proposition 2.1 that equality of the slope image sets forces equality of the maximum fields of linearity.

The primary PDF was inspected directly, including the theorem statement, its definition of graph equivalence, and Proposition 2.1. The source theorem is used as an established mathematical result; no independent reproof of its general degree-five classification is asserted.

## 3. Verification of every hypothesis and exclusion of the exception

Assume \(\dim_{\mathbb F_q}V=5\) and \(L_V=L_0\).

The vertical \(K\)-line does not meet \(U_0\) nontrivially, so its projective point is not in \(L_0\). The same is true of \(V\). Consequently the first-coordinate projection \(V\to K\) is injective. Its source and target both have dimension five over \(\mathbb F_q\), so it is an isomorphism. Therefore
\[
V=U_g=\{(x,g(x)):x\in K\}
\]
for an \(\mathbb F_q\)-linear map \(g\), uniquely expressible as a \(q\)-polynomial of degree at most \(q^4\).

The equality of point sets is exactly
\[
\{F(x)/x:x\in K^\times\}
 =\{g(x)/x:x\in K^\times\}.
\tag{3.1}
\]

Both functions have maximum field of linearity \(\mathbb F_q\). One way to see this is that a larger field of linearity containing \(\mathbb F_q\) must, since \([K:\mathbb F_q]=5\) is prime, be all of \(K\). A \(K\)-linear map \(K\to K\) is scalar multiplication and has only one slope. Neither \(F\) nor \(g\) has a singleton slope set, by (1.1) and (3.1). Equivalently, the claim for \(F\), together with the source's Proposition 2.1, gives the claim for \(g\).

The exceptional monomial case in Theorem 1.4 cannot occur. For \(1\le i\le4\), the slope set of a nonzero monomial \(a x^{q^i}\) has size
\[
\frac{q^5-1}{\gcd(q^i-1,q^5-1)}
 =\frac{q^5-1}{q-1}
 =q^4+q^3+q^2+q+1.
\tag{3.2}
\]
Here \(\gcd(i,5)=1\). This differs from \(|L_0|=q^4+q^2+1\). An invertible semilinear transformation preserves the number of projective points, so \(F\) cannot be semilinearly equivalent to such a monomial.

Finally \(F=\widehat F\), because the trace adjoint interchanges \(x^q\) and \(x^{q^4}\). Thus the two possibilities in (2.1) coincide:
\[
g(x)=\mu^{-1}F(\mu x).
\]
Changing variables \(y=\mu x\) gives
\[
U_g
 =\{(\mu^{-1}y,\mu^{-1}F(y)):y\in K\}
 =\mu^{-1}U_0.
\]
This proves (1.3).

In particular there is no need to assume that another defining subspace has the same weights, or to infer its weights from the point-set cardinality. Scalar uniqueness is proved before making any such assertion, and then preserves every point weight automatically.

## 4. Projective and semilinear stabilizers

Let \([M]\in\mathrm{PGL}_2(K)\) stabilize \(L_0\). Then
\[
L_{MU_0}=L_0.
\]
By (1.3), \(MU_0=\lambda U_0\) for some \(\lambda\in K^\times\). Hence \(\lambda^{-1}M\) stabilizes the vector subspace \(U_0\), so (1.2) yields
\[
\lambda^{-1}M=aI_2
       \quad\text{for some }a\in\mathbb F_q^\times.
\]
The matrix \(M\) is therefore scalar over \(K\), and its projective class is the identity. This proves (1.4).

Now let \(\sigma\in\operatorname{Gal}(K/\mathbb F_p)\). It commutes with every Frobenius power and fixes the coefficients 1 in \(F\), so
\[
F(x)^\sigma=F(x^\sigma).
\]
Thus coordinatewise \(\sigma\) preserves \(U_0\), and consequently \(L_0\).

Every full projective semilinear transformation can be written as \([M]\sigma\), with \([M]\in\mathrm{PGL}_2(K)\) and \(\sigma\in\operatorname{Gal}(K/\mathbb F_p)\). If it stabilizes \(L_0\), then \([M]\) also stabilizes \(L_0\), because \(\sigma\) already does. Equation (1.4) forces \([M]=1\).

The full stabilizer is therefore precisely the coordinatewise field-automorphism group. Since \(K=\mathbb F_{p^{5h}}\), it is cyclic of order \(5h\), proving (1.5). Restricting the companion automorphisms to those fixing \(\mathbb F_q\) leaves the subgroup generated by \(x\mapsto x^q\), of order five, proving (1.6).

For a translated point set \(M L_0\), these stabilizers are conjugated by \([M]\). In particular every point set in the determinant-rank-four orbit has trivial \(\mathrm{PGL}_2(K)\)-stabilizer, and its full semilinear stabilizer has order \(5h\); the latter need not consist of coordinatewise field automorphisms in the unnormalized coordinates.

## 5. Exact counts and a canonical Lagrangian representative

Each point set in this orbit has exactly
\[
\frac{q^5-1}{q-1}
\tag{5.1}
\]
distinct rank-five defining subspaces. Indeed, they are exactly the scalar multiples \(\lambda U\), and \(\lambda U=U\) if and only if \(\lambda\in\mathbb F_q^\times\), by the conjugate of (1.2).

Consequently the number of distinct point sets in the orbit is
\[
\frac{|\mathrm{GL}_2(K)|/(q-1)}{(q^5-1)/(q-1)}
 =|\mathrm{PGL}_2(K)|
 =q^5(q^{10}-1).
\tag{5.2}
\]
This also follows directly from the trivial stabilizer. The action of \(\mathrm{PGL}_2(K)\) on these point sets is free and transitive.

There is a useful exact normalization. Let \(\Omega\) be the family of admissible Lagrangians for
\[
\omega(u,v)=\operatorname{Tr}_{K/\mathbb F_q}(\det_K(u,v))
\]
used in the orbit manuscript. Then
\[
U\longmapsto L_U
\tag{5.3}
\]
is a bijection from \(\Omega\) to the point-set orbit.

To prove uniqueness, suppose \(U,V\in\Omega\) and \(L_U=L_V\). By (1.3) transported through the orbit, \(V=\lambda U\). Both have trace-annihilator line \(A(U)=A(V)=\mathbb F_q\). Since determinant scales quadratically under scalar multiplication,
\[
A(\lambda U)=\lambda^{-2}A(U).
\]
Thus \(\lambda^2\in\mathbb F_q\). The element \(\lambda\) has degree at most two over \(\mathbb F_q\), and that degree also divides five. Hence \(\lambda\in\mathbb F_q\), so \(U=V\).

Surjectivity follows either from (5.2) and the equality \(|\Omega|=q^5(q^{10}-1)\) established in the orbit manuscript, or directly from scalar normalization. If \(A(U)=\alpha\mathbb F_q\), one needs \(\lambda^2\mathbb F_q=\alpha\mathbb F_q\). The group \(K^\times/\mathbb F_q^\times\) has odd order
\[
1+q+q^2+q^3+q^4,
\]
so squaring is bijective on it. Such a scalar class \(\lambda\mathbb F_q^\times\) therefore exists uniquely.

Thus a point set in this orbit determines one exact normalized Lagrangian subspace, even though it has the scalar family (5.1) of unnormalized defining subspaces.

## 6. Consequences for the original equality branch and the binary example

For \(q\ge3\), the separate [determinant/self-adjoint companion](determinant-image-selfadjoint-agent28.md) proves that, under the maximum-weight-two hypothesis, \(s=q^2+1\) is equivalent to determinant rank four. Hence every such extremal point set has the scalar uniqueness and stabilizers just proved.

For \(q=2\), the conclusions of this note still hold for the determinant-rank-four orbit. The same companion exhibits a rank-five admissible subspace \(V\) with determinant rank five and \(s(V)=5=q^2+1\). The present result supplies a stronger distinction than a difference between the two particular defining subspaces:

**Corollary 2.** That binary \(d=5,s=5\) point set is not \(\mathrm{P\Gamma L}_2(\mathbb F_{32})\)-equivalent to \(L_0\).

**Proof.** If a projective semilinear equivalence existed, apply its inverse to \(V\). The resulting rank-five subspace would define \(L_0\), and would therefore be a scalar multiple of \(U_0\) by (1.3). It would have determinant rank four. But determinant-image dimension is invariant under invertible semilinear coordinate changes and nonzero scalar multiplication: the image changes by a nonzero field scalar and a field automorphism, both of which preserve its \(\mathbb F_q\)-dimension. This contradicts \(d(V)=5\). \(\square\)

This argument concerns the exact projective point sets and avoids assuming that an arbitrary choice of defining subspace preserves point weights.

## 7. Priority and review boundary

Scalar uniqueness for the canonical binomial is a direct specialization of the established Carlitz-type theorem, not a new general simplicity theorem. The source's exceptional scattered case has been explicitly ruled out by cardinality, and the self-adjoint alternative has been explicitly identified with the original function.

The contribution within this dossier is the combination with the new orbit and vector-stabilizer calculation: trivial projective stabilizer, the precise full and relative semilinear stabilizers, the exact point-set count, the unique trace-Lagrangian normalization, and the projective inequivalence of the binary \(d=5\) example. These are author-level consequences; independent nonauthor review and any claim of external priority for the combined corollaries remain pending.

No separate proof-search or arbitrary-extension-degree investigation is included.
