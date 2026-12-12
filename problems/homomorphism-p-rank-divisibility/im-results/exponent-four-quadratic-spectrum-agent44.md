# Exact modular homomorphism spectra for class-two exponent-four 2-groups

**Status: candidate proof; not internally verified.** The weighted Möbius divisibility for connected-profile factors and the remaining structural steps require two independent reviews. Do not count this as a completed solution.

**Status:** candidate theorem with a complete author derivation; not yet internally verified. The finite computations and Lean formalization below verify only their stated scopes. Do not promote this result to the authoritative verified-results index until two independent persistent identities have reviewed the proof and novelty.

## Abstract

Let \(H\) range over finite \(2\)-groups whose Frattini subgroup \(\Phi(H)=H'H^2\) is elementary abelian and central. Such groups have nilpotency class at most two and exponent dividing four. Their commutator and square maps combine into a universal quadratic map on \(H/\Phi(H)\), represented by the degree-two functor \(\Gamma^2\).

The degree-two support identity for \(\Gamma^2\) gives a multiplicative full-support profile algebra. Applying the relation-profile and divided-power argument yields an exact description of all modular homomorphism-count tables from sources of bounded Frattini rank. This is a characteristic-two analogue of the existing class-two exponent-two spectrum theorem.

A direct extension to odd-prime exponent-\(p^2\) groups does not work: the linear power-map summand destroys the required support identity. An explicit counterexample is recorded below.

## 1. Statement

Fix an odd integer \(M\geq 3\) and a source-rank bound \(A\geq 1\). Write
\[
o=\operatorname{ord}_{M}(2), \qquad B=\langle 2\bmod M\rangle
\subseteq (\mathbb Z/M\mathbb Z)^\times.
\]

Let \(\mathcal C_4\) be the class of finite \(2\)-groups \(H\) for which
\[
\Phi(H)=H'H^2\leq Z(H)
\]
is elementary abelian. This condition implies \(H\) has class at most two and exponent dividing four.

For a finite \(2\)-group \(P\), define its universal class-two exponent-four quotient
\[
P^\sharp=P/\langle P^4,\gamma_3(P),(P')^2\rangle.
\]
Put
\[
d(P)=\dim_{\mathbb F_2}\bigl(P^\sharp/\Phi(P^\sharp)\bigr).
\]
Every homomorphism from \(P\) to a member of \(\mathcal C_4\) factors uniquely through \(P^\sharp\).

For a finite-dimensional \(\mathbb F_2\)-space \(V\), let \(\Gamma^2(V)\) be the universal quadratic space. It has generators \(\gamma(v)\) and \(v\wedge w\), with
\[
\gamma(v+w)=\gamma(v)+\gamma(w)+v\wedge w,
\]
where \(\wedge\) is alternating bilinear. If \(e_1,\ldots,e_d\) is a basis of \(V\), then
\[
\gamma(e_1),\ldots,\gamma(e_d),\quad e_i\wedge e_j\ (i<j)
\]
is a basis, so \(\dim\Gamma^2(V)=d(d+1)/2\).

A **quadratic relation type** is a pair \(\tau=(V,K)\), where \(K\leq\Gamma^2(V)\). Its support is the least subspace \(S\leq V\) with \(K\leq\Gamma^2(S)\). It is **full-support** if this support is \(V\). It is **indecomposable** if it is not isomorphic to a nontrivial direct sum
\[
(V_1,K_1)\oplus(V_2,K_2)
=(V_1\oplus V_2,K_1\oplus K_2),
\]
where \(K_i\leq\Gamma^2(V_i)\) and both summands have full support. This is a direct sum of relation data; the associated groups are generally not direct products, because the cross-term \(V_1\otimes V_2\) remains in \(\Gamma^2(V_1\oplus V_2)\).

Let \(\mathcal I_A\) be the finite set of isomorphism classes of indecomposable full-support quadratic relation types with \(\dim V\leq A\). For \(\tau=(V_\tau,K_\tau)\), define
\[
a_\tau=
\left|\{g\in\operatorname{GL}(V_\tau):
\Gamma^2(g)(K_\tau)=K_\tau\}\right|.
\]

**Theorem (candidate exact spectrum).** The number of distinct raw homomorphism-count tables
\[
H\longmapsto
\bigl(|\operatorname{Hom}(P,H)|\bmod M\bigr)_
{\substack{P\text{ finite }2\text{-group}\\d(P)\leq A}}
\]
as \(H\) ranges over \(\mathcal C_4\) is
\[
\boxed{\displaystyle
o\prod_{\tau\in\mathcal I_A}
\frac{M}{\gcd(M,a_\tau)}.}
\]
Equivalently, the augmented table consisting of \(|H|\bmod M\) and all normalized entries
\[
\nu_P(H)=|\operatorname{Hom}(P,H)|\,|H|^{-d(P)}\pmod M
\]
is parametrized by \(B\) and independent cyclic weighted-profile coordinates of orders \(M/\gcd(M,a_\tau)\). The inverse \(|H|^{-d(P)}\) exists because \(M\) is odd. The raw table and augmented table determine one another: the source \(C_4\) has \(d(C_4)=1\) and \(|\operatorname{Hom}(C_4,H)|=|H|\).

The theorem concerns the full source family of bounded rank. For a selected smaller source family, its table is the corresponding projection of these coordinates and may have fewer values.

## 2. Quadratic encoding of the target groups

Let \(H\in\mathcal C_4\), \(V=H/\Phi(H)\), and \(W=\Phi(H)\). Both \(V\) and \(W\) are \(\mathbb F_2\)-spaces. For \(v\in V\), choose a lift \(g\in H\) and put
\[
q(v)=g^2\in W.
\]
For \(v,u\in V\), choose lifts \(g,h\) and put
\[
b(v,u)=[g,h]\in W.
\]
These are well-defined because \(W\) is central of exponent two. The identities
\[
b(v,u)=b(u,v),\quad b(v,v)=0,\quad
q(v+u)=q(v)+q(u)+b(v,u)
\]
show that \(q\) is quadratic with polar form \(b\).

By the defining universal property, there is a unique linear map
\[
\varphi_H:\Gamma^2(V)\longrightarrow W
\]
with
\[
\varphi_H(\gamma(v))=q(v),\qquad
\varphi_H(v\wedge u)=b(v,u).
\]
It is surjective because \(W=H^2H'\). Write \(J_H=\ker\varphi_H\).

Conversely, every pair \((V,J)\), \(J\leq\Gamma^2(V)\), defines a group \(G(V,J)\) in \(\mathcal C_4\). To see this explicitly, choose a basis \(e_1,\ldots,e_d\) of \(V\), and define the bilinear cocycle
\[
c(v,u)=
\sum_i v_i u_i\,\gamma(e_i)
+\sum_{i<j}v_j u_i\,(e_i\wedge e_j).
\]
Then
\[
c(v,v)=\gamma(v),\qquad
c(v,u)+c(u,v)=v\wedge u.
\]
Bilinearity gives the cocycle identity
\[
c(v,u)+c(v+u,w)=c(u,w)+c(v,u+w).
\]
Consequently
\[
(v,z)(u,z')=(v+u,z+z'+c(v,u))
\]
defines a group on \(V\times\Gamma^2(V)\). Its square map is \(\gamma\), its commutator map is \(\wedge\), and its Frattini subgroup is exactly \(\Gamma^2(V)\). Quotienting by the central subgroup \(J\) gives \(G(V,J)\). Thus
\[
|G(V,J)|=2^{\dim V+\dim\Gamma^2(V)-\dim J}.
\]

Every \(H\in\mathcal C_4\) is isomorphic to \(G(V,J_H)\): lift a basis of \(V\) to \(H\); the induced map from the constructed universal group is surjective and has kernel \(J_H\) in its central layer.

## 3. Source reduction and the homomorphism formula

For a finite \(2\)-group \(P\), every homomorphism \(P\to H\in\mathcal C_4\) kills \(P^4\), \(\gamma_3(P)\), and \((P')^2\). Conversely, in \(P^\sharp\), the derived subgroup has exponent two and is central. Since
\[
[x^2,y]=[x,y]^2=1,
\]
the square subgroup is central as well. Hence \(\Phi(P^\sharp)\) is elementary central, and \(P^\sharp\in\mathcal C_4\). Therefore
\[
\operatorname{Hom}(P,H)=\operatorname{Hom}(P^\sharp,H).
\]

Let the source be \(G(V_0,K_0)\), with \(a=\dim V_0\), and let the target be \(G(U,J)\), with \(d=\dim U\) and \(c=\dim(\Gamma^2(U)/J)\). Define
\[
N_{K_0}(U,J)=
\left|\left\{f\in\operatorname{Hom}_{\mathbb F_2}(V_0,U):
\Gamma^2(f)(K_0)\leq J\right\}\right|.
\]
A homomorphism induces such an \(f\). Once \(f\) is fixed, its induced map on the Frattini subgroup is forced by squares and commutators. The image of each of the \(a\) chosen source generators can then be shifted independently by any of the \(2^c\) central elements of the target. Thus
\[
|\operatorname{Hom}(G(V_0,K_0),G(U,J))|
=2^{ac}N_{K_0}(U,J).
\]
Writing \(t=|H|\bmod M\) and \(x=2^d\bmod M\), this gives
\[
\nu_{G(V_0,K_0)}(H)=x^{-a}N_{K_0}(U,J),
\qquad
|\operatorname{Hom}(G(V_0,K_0),H)|=t^a\nu_{G(V_0,K_0)}(H).
\]

For an unpadded target take \(W=\Phi(H)\). Two independent paddings are useful. Appending a direct factor \(C_2^s\) and leaving it outside \(W\) increases \(d=\dim(H/W)\), but does not change the normalized table: for a source of rank \(a\), both \(|\operatorname{Hom}(P,H)|\) and \(|H|^a\) are multiplied by \(2^{sa}\). Appending a direct factor \(C_2^s\) and including it in the designated central subgroup \(W'=\Phi(H)\times C_2^s\) leaves \(U\) and \(J\) unchanged while multiplying \(|H|\) by \(2^s\). The second padding makes the target-order coordinate independent of the relation profile.

## 4. The decisive support identity

For \(z\in\Gamma^2(V)\), define
\[
\operatorname{supp}(z)=
\bigcap\{S\leq V:z\in\Gamma^2(S)\}.
\]
The intersection identity
\[
\Gamma^2(S_1)\cap\Gamma^2(S_2)=\Gamma^2(S_1\cap S_2)
\]
follows by choosing a basis adapted to \(S_1\cap S_2\). It ensures that the displayed intersection is itself a support and that \(z\in\Gamma^2(\operatorname{supp}(z))\). For a subspace \(K\), let \(\operatorname{supp}(K)\) be the sum of the supports of its elements.

The key stronger statement is the following.

**Block-diagonal intersection lemma.** If \(V=V_1\oplus V_2\) and \(S\leq V\), then
\[
\Gamma^2(S)\cap
\bigl(\Gamma^2(V_1)\oplus\Gamma^2(V_2)\bigr)
=
\Gamma^2(S\cap V_1)\oplus\Gamma^2(S\cap V_2).
\tag{1}
\]

**Proof.** Use the natural decomposition
\[
\Gamma^2(V_1\oplus V_2)
\cong \Gamma^2(V_1)\oplus(V_1\otimes V_2)\oplus\Gamma^2(V_2).
\]
Put \(A=S\cap V_1\) and \(B=S\cap V_2\), and choose a complement \(C\) to \(A\oplus B\) in \(S\). In \((V_1/A)\oplus(V_2/B)\), the image of \(C\) intersects either summand trivially, so it is the graph of an isomorphism between subspaces \(X\leq V_1/A\) and \(Y\leq V_2/B\).

Choose a basis \(x_1,\ldots,x_r\) of \(X\), with corresponding basis \(y_i\) of \(Y\). The image of \(C\) has basis \(x_i+y_i\). The cross-term projection of \(\Gamma^2(C)\) into \(X\otimes Y\) sends
\[
\gamma(x_i+y_i)\longmapsto x_i\otimes y_i,
\]
and
\[
(x_i+y_i)\wedge(x_j+y_j)
\longmapsto x_i\otimes y_j+x_j\otimes y_i
\quad(i<j).
\]
These tensors are linearly independent: the first family occupies diagonal matrix positions and the second family occupies disjoint symmetric off-diagonal pairs. Hence the cross-term projection is injective on \(\Gamma^2(C)\).

Now take an element of the left side of (1). Its cross component is zero. After quotienting by \(A\oplus B\), the injectivity just proved forces its \(\Gamma^2(C)\)-component to vanish. The remaining element lies in \(\Gamma^2(A\oplus B)\); intersecting with the block-diagonal subspace leaves precisely \(\Gamma^2(A)\oplus\Gamma^2(B)\). This proves (1). \(\square\)

In particular, for \(z_i\in\Gamma^2(V_i)\),
\[
\operatorname{supp}(z_1+z_2)
=\operatorname{supp}(z_1)\oplus\operatorname{supp}(z_2).
\tag{2}
\]
For \(K=K_1\oplus K_2\) and any \(S\leq V_1\oplus V_2\), (1) gives
\[
K\cap\Gamma^2(S)=
\bigl(K_1\cap\Gamma^2(S\cap V_1)\bigr)
\oplus
\bigl(K_2\cap\Gamma^2(S\cap V_2)\bigr).
\tag{3}
\]
If the left side has full support \(S\), (2) forces
\[
S=(S\cap V_1)\oplus(S\cap V_2),
\]
and both induced summands have full support. This is exactly the multiplicativity property needed below.

## 5. Full-support profiles and the exact spectrum

Let \(\mathcal T_A\) be the finite set of all isomorphism classes of full-support relation types of dimension at most \(A\). Form the truncated type algebra with basis \(x_\tau\), \(\tau\in\mathcal T_A\), and multiplication
\[
x_\tau x_\sigma=
\begin{cases}
x_{\tau\oplus\sigma},&
\dim\tau+\dim\sigma\leq A,\\
0,&\text{otherwise}.
\end{cases}
\]
The zero-dimensional type is the identity.

The common-refinement argument from Section 4 gives unique factorization of every full-support relation type into indecomposable types. Applying the same argument to a decomposition and its image under an automorphism shows that an automorphism permutes the actual indecomposable summand subspaces. Thus the stabilizer of a direct sum is the product of the corresponding wreath products:
\[
a_{\tau_1\oplus\cdots\oplus\tau_r}
=\prod_\rho a_\rho^{m_\rho}m_\rho!,
\tag{4}
\]
where \(m_\rho\) is the multiplicity of the indecomposable type \(\rho\).

For \(J\leq\Gamma^2(U)\), write \(J_S=J\cap\Gamma^2(S)\) and define
\[
Z(U,J)=1+\sum_{\substack{S\leq U,\ 0<\dim S\leq A\\
\operatorname{supp}(J_S)=S}}x_{(S,J_S)}.
\tag{5}
\]
The block-diagonal intersection lemma gives
\[
Z(U_1\oplus U_2,J_1\oplus J_2)
=Z(U_1,J_1)Z(U_2,J_2).
\tag{6}
\]

Let \(n_\tau(U,J)\) be the number of full-support subspaces \(S\leq U\) whose induced type \((S,J_S)\) is the indecomposable type \(\tau\). If \((U,J)\) is decomposed into indecomposable summands, an indecomposable full-support subspace of it must lie entirely in one summand, by the block-diagonal intersection lemma. Hence \(n_\tau\) is additive under direct sums.

The vector \(n=(n_\tau)\) ranges over all of \(\mathbb Z_{\geq0}^{\mathcal I_A}\) up to an integral unitriangular change of coordinates. To see this, let \(r_\sigma(U,J)\) be the multiplicity of the indecomposable summand \(\sigma\) in \((U,J)\), ignoring free directions with zero relation kernel. For a single indecomposable target block \(\sigma\), its whole ambient space contributes exactly one copy of type \(\sigma\), while every proper subspace has smaller dimension. Therefore
\[
n_\tau(U,J)=\sum_{\sigma\in\mathcal I_A}
C_{\tau,\sigma}r_\sigma(U,J),
\]
where \(C_{\tau,\sigma}=0\) if \(\dim\tau>\dim\sigma\), and \(C_{\sigma,\sigma}=1\). Thus \(C\), ordered by dimension, is integral unitriangular. Since the summand multiplicities \(r_\sigma\) can be chosen arbitrarily by taking direct sums, every residue vector \(n\bmod M\) is realizable.

For each indecomposable type \(\tau=(V_\tau,K_\tau)\), define its connected profile factor by subspace-lattice Möbius inversion:
\[
Y_\tau=
\prod_{S\leq V_\tau}
Z(S,K_\tau\cap\Gamma^2(S))^{\mu(S,V_\tau)},
\qquad
\mu(S,V)=(-1)^r2^{\binom r2},\quad
r=\dim V-\dim S.
\tag{7}
\]
All factors are units in the truncated type algebra, so negative exponents are finite. The multiplicativity (6) and subspace-lattice Möbius inversion give the connected factorization
\[
Z(U,J)=\prod_{\tau\in\mathcal I_A}Y_\tau^{\,n_\tau(U,J)}.
\tag{8}
\]
In particular, the entire full-support profile is determined by the indecomposable profile exponents \(n_\tau\).

To determine the exact modular periods, introduce the weighted divided-power algebra with basis \(y_\sigma\) and multiplication
\[
y_\tau y_\sigma=
\frac{a_{\tau\oplus\sigma}}{a_\tau a_\sigma}
y_{\tau\oplus\sigma}.
\]
The coefficient is an integer by (4). The map
\[
\Phi(x_\tau)=a_\tau y_\tau
\]
is an injective algebra homomorphism over \(\mathbb Z\), and becomes an isomorphism after tensoring with \(\mathbb Q\).

Under \(\Phi\), the connected factor associated with \(\tau\) has linear term \(a_\tau y_\tau\). For a higher monomial, the divided-power normalization labels the component subspaces and their relation-type isomorphisms. The subspace-lattice Möbius sum cancels families whose component subspaces span a proper subspace of \(V_\tau\); the surviving terms are labelled spanning families. The action of \(\operatorname{Aut}(\tau)\) on these labelled families is free, since an automorphism fixing every labelled component fixes their spanning union pointwise. Thus every higher weighted coefficient is divisible by \(a_\tau\). This is the stabilizer-divisibility step that requires careful independent review.

The standard falling-factorial divisibility argument now gives the exact order of the connected factor modulo \(M\):
\[
\operatorname{ord}(\Phi(Y_\tau))
=\frac{M}{\gcd(M,a_\tau)}.
\tag{9}
\]
The falling-factorial divisibility used here is the weighted divided-power arithmetic formalized in **sims/RelationProfile44.lean**; it uses the factorial coefficients in the multiplication and is not the corresponding assertion for an arbitrary nilpotent algebra. These cyclic periods are independent. Filter the divided-power algebra by total ambient dimension. Each \(\Phi(Y_\tau)\) has leading nonconstant term \(a_\tau y_\tau\) in its own basis coordinate. In any relation among the \(\Phi(Y_\tau)\), remove factors of smallest dimension using their exact orders; the associated-graded component in that dimension then forces each remaining exponent to be divisible by \(M/\gcd(M,a_\tau)\). Induction on dimension proves independence. Equations (8)--(9) show that the full profile modulo \(M\), and hence every normalized homomorphism-count table at fixed \(2^d\bmod M\), has at most
\[
\prod_{\tau\in\mathcal I_A}\frac{M}{\gcd(M,a_\tau)}
\]
possible values.

We next show that the homomorphism table attains this upper bound. For a source \(G(V_0,K_0)\), group admissible linear maps \(f:V_0\to U\) by their kernel \(L\). Put \(Q_L=V_0/L\), let \(K_L\) be the image of \(K_0\) in \(\Gamma^2(Q_L)\), and let \(S_L=\operatorname{supp}(K_L)\leq Q_L\). Write \(e_L=\dim Q_L\) and \(b_L=\dim S_L\). For a full-support target type \(\sigma=(V_\sigma,K_\sigma)\) of dimension \(b_L\), define
\[
I((S_L,K_L),\sigma)=
\left|\left\{\alpha:S_L\overset{\sim}{\longrightarrow}V_\sigma:
\Gamma^2(\alpha)(K_L)\leq K_\sigma\right\}\right|.
\]
If \(c_\sigma(U,J)\) denotes the coefficient of \(x_\sigma\) in \(Z(U,J)\), then the number of maps with kernel \(L\) is
\[
\sum_{\substack{\sigma\in\mathcal T_A\\\dim V_\sigma=b_L}}
c_\sigma(U,J)\,
I((S_L,K_L),\sigma)
\prod_{j=b_L}^{e_L-1}(2^d-2^j),
\tag{10}
\]
where \(d=\dim U\). First choose the full-support image \(T=f(S_L)\), then the relation-preserving isomorphism \(S_L\to T\), and finally extend it to an injection \(Q_L\to U\). The product counts the ordered independent choices for the images of a complement of \(S_L\); no further relation constraints arise because \(K_L\) is supported on \(S_L\). Summing (10) over all \(L\leq V_0\) gives the homomorphism count. As established in Section 3, dividing by \(|H|^a\) cancels the \(|W|^a\) central lifts and leaves the normalized count \(2^{-ad}N_{K_0}(U,J)\). After padding outside \(W\) so that \(d\equiv0\pmod{o}\), one has \(2^d\equiv1\pmod M\); hence \(2^{-ad}\equiv1\) and each extension factor in (10) reduces to \(\prod_{j=b_L}^{e_L-1}(1-2^j)\) modulo \(M\).

Now restrict to indecomposable full-support source types \(\rho\) of rank \(a\). Terms with \(L\ne0\) have support dimension strictly below \(a\), so their profile contributions are determined inductively from lower-rank data. For \(L=0\), if \(I(\rho,\sigma)\ne0\), the target type \(\sigma\) must also be indecomposable. Indeed, if \(\sigma\) decomposed across \(V_1\oplus V_2\), the image of \(K_\rho\) would lie in \(\Gamma^2(V_1)\oplus\Gamma^2(V_2)\); the block-diagonal intersection lemma would split its full support across the two blocks, contradicting indecomposability of \(\rho\).

The coefficient \(I(\rho,\sigma)\) is divisible by \(a_\rho\), since \(\operatorname{Aut}(\rho)\) acts freely on relation-preserving isomorphisms by precomposition. At \(\sigma=\rho\), it is exactly \(a_\rho\). If an off-diagonal coefficient is nonzero, then \(\dim K_\rho\leq\dim K_\sigma\); ordering by kernel dimension makes the same-rank indecomposable block upper triangular. Dividing each row by \(a_\rho\) gives an integral unitriangular matrix. After lower-rank terms are eliminated, the residual rank-\(a\) source-count vector is \(D_a C_a n_a\), where \(D_a=\operatorname{diag}(a_\rho:\dim V_\rho=a)\) and \(C_a\) is unitriangular. For fixed lower-dimensional profile residues, the unitriangular target-block matrix makes the rank-(a) vector (n_a) range over all residues modulo (M). Since (C_a) is invertible modulo (M), the residual rank-(a) source-count vector ranges over (operatorname{im}(D_a)), whose cardinality is exactly
[
prod_{substack{hoinmathcal I_A\dim V_ho=a}}
rac{M}{gcd(M,a_ho)}.
]
Induction over (a) gives this product as a lower bound for the number of tables. Together with the upper bound from (8)--(9), it proves equality.

Finally, the target-order coordinate is independent. For necessity, append a direct factor \(C_2^s\) outside \(W=\Phi(H)\), choosing \(s\) so that the new quotient dimension is divisible by \(o=\operatorname{ord}_M(2)\). The normalized table is unchanged, since \(|\operatorname{Hom}(P,C_2^s)|=2^{s d(P)}\). For sufficiency, after realizing any profile residue vector, add free generator directions with no new relation vectors until \(\dim U\) is divisible by \(o\). The profile is unchanged: if \(J\leq\Gamma^2(U)\) is embedded in \(\Gamma^2(U\oplus F)\), then
\[
J\cap\Gamma^2(S)\leq\Gamma^2(S\cap U),
\]
so no new full-support subspace involving \(F\) is counted. Finally append central \(C_2\)-padding inside the designated central subgroup \(W\) to choose any desired \(t=|H|\bmod M\in B\) without changing \(U\), \(J\), or the normalized table. The source \(C_4\) recovers the order coordinate in the raw table. This proves the stated count.

## 6. Rank-two census and finite diagnostics

For \(A=2\), the exhaustive orbit computation gives one indecomposable type in dimension one and five in dimension two. With basis
\[
g_1=\gamma(e_1),\quad g_2=\gamma(e_2),\quad u=e_1\wedge e_2,
\]
the five dimension-two relation kernels and their stabilizer orders are:
\[
\begin{array}{c|c}
K & a_\tau\\ \hline
\langle g_1,g_2,u\rangle & 6\\
\langle g_1,u\rangle & 6\\
\langle g_1+g_2\rangle & 2\\
\langle u\rangle & 6\\
\langle g_1+u,\ g_2+u\rangle & 2
\end{array}
\]
The dimension-one type has \(a_\tau=1\). Therefore
\[
N_2(M)=
\operatorname{ord}_M(2)\,
M^3\left(\frac{M}{\gcd(M,6)}\right)^3
\quad(M\text{ odd}).
\]
For example, \(N_2(3)=54\).

The reproducible script **sims/check_frattini_quadratic44.py** performs the following finite checks:

- quadratic polarization and cocycle identities through dimension five;
- \(\Gamma^2(S_1)\cap\Gamma^2(S_2)=\Gamma^2(S_1\cap S_2)\) for every pair of subspaces through dimension four;
- the block-diagonal intersection identity for ambient dimensions \(1+1,1+2,2+2,2+3,3+3\);
- profile multiplicativity for all 68 direct-sum relation-space pairs with total dimension at most three;
- explicit generator-image homomorphism counts for all 324 source/target relation-space pairs of ranks at most two;
- the exact weighted-profile factor orders for \(A=2\) and \(M\in\{3,5,7,9,15,21,25\}\).

These are finite diagnostics, not substitutes for the general proofs.

The Lean file **sims/FrattiniQuadratic44.lean** formalizes the rank-two quadratic polarization identity, the explicit cocycle, associativity, squares, commutators, exponent-four identity, and finite rank-two support identities. Its scope is deliberately stated narrowly.

For clarity, the five rank-two indecomposable types can be represented explicitly. Let
\[
a=\gamma(e_1),\qquad b=\gamma(e_2),\qquad
d=\gamma(e_1+e_2)=a+b+c,\qquad c=e_1\wedge e_2=a+b+d.
\]
The three vectors \(a,b,d\) form a basis of \(\Gamma^2(\mathbb F_2^2)\), and \(\mathrm{GL}_2(\mathbb F_2)\cong S_3\) permutes them. The five full-support indecomposable kernels are
\[
\langle c\rangle\ (a_\tau=6),\quad
\langle a+b\rangle\ (a_\tau=2),\quad
\langle a+b,a+d\rangle\ (a_\tau=6),\quad
\langle a+b,d\rangle\ (a_\tau=2),\quad
\Gamma^2(\mathbb F_2^2)\ (a_\tau=6).
\]
The two omitted orbits are the decomposable rank-two kernels generated by pairs of gamma-vectors and the non-full-support gamma lines. Consequently the \(A=2\) formula simplifies to
\[
N_2(M)=o\,M^3\left(\frac{M}{\gcd(M,6)}\right)^3.
\]

## 7. Why the same proof does not extend directly to odd-prime exponent \(p^2\)

For odd \(p\), the natural relation functor is
\[
E(V)=\Lambda^2V\oplus V,
\]
with the second summand recording the linear \(p\)-power map. This is not a homogeneous degree-two functor, and the block-diagonal support identity fails.

Indeed, let \(V=V_1\oplus V_2\) with \(\dim V_i=1\), and let \(K=0\oplus V\) be the pure power-relation subspace. Then \(K=K_1\oplus K_2\), where each \((V_i,K_i)\) is the one-dimensional full-support relation type. But every line \(S\leq V\), including the diagonal lines, satisfies \(K\cap E(S)=E(S)\). Thus there are \(p+1\) full-support one-dimensional induced subspaces, whereas the product of the two one-dimensional profiles predicts only two. The profile is not multiplicative.

This is a genuine obstruction to copying the exponent-four proof, not a disproof of an odd-prime spectrum theorem. A different invariant or a Hall-algebra treatment of the linear power kernel would be needed.

There is a concrete indication of the correct replacement. For the pure power-relation type \(\tau_d=(\mathbb F_p^d,0\oplus\mathbb F_p^d)\), every subspace is full-support, so its profile is
\[
Z_d=\sum_{e=0}^d {d\brack e}_p\,x_{\tau_e},
\]
where \({d\brack e}_p\) is a Gaussian binomial coefficient. For \(V=V_1\oplus V_2\), with dimensions \(m,n\), an \(e\)-subspace \(S\) is counted by first choosing \(A=S\cap V_1\) of dimension \(i\), then its projection \(B\leq V_2\) of dimension \(j=e-i\), and finally a graph map \(B\to V_1/A\). The number of graph maps is \(p^{(m-i)j}\). Consequently
\[
{m+n\brack e}_p
=\sum_{i+j=e}p^{(m-i)j}{m\brack i}_p{n\brack j}_p.
\]
This is the \(q\)-Vandermonde identity, and it identifies the exact twist missing from ordinary multiplicativity. Equivalently, in the quantum plane with generators \(X,Y\) and relation \(YX=pXY\),
\[
Z_d=(X+Y)^d=\sum_{e=0}^d {d\brack e}_p X^eY^{d-e}.
\]
The complement dimension \(d-e\) is essential: forgetting it collapses the quantum product to the invalid ordinary profile multiplication. A viable odd-prime theory likely needs a Hall/quantum profile product that records these graph extensions.

A restricted odd-prime support lemma is available under an additional hypothesis. For \(K\leq\Lambda^2(V)\oplus V\), write \(\operatorname{supp}(\omega)\) for the least subspace \(T\leq V\) with \(\omega\in\Lambda^2(T)\). Suppose
\[
(\omega,v)\in K\quad\Longrightarrow\quad v\in\operatorname{supp}(\omega).
\tag{11}
\]
Then for every decomposition \(V=V_1\oplus V_2\), every block-diagonal relation kernel \(K=K_1\oplus K_2\) satisfying (11), and every subspace \(S\leq V\),
\[
K\cap(\Lambda^2(S)\oplus S)
=
\bigl(K_1\cap(\Lambda^2(S\cap V_1)\oplus(S\cap V_1))\bigr)
\oplus
\bigl(K_2\cap(\Lambda^2(S\cap V_2)\oplus(S\cap V_2))\bigr).
\tag{12}
\]
Indeed, the exterior-square block-intersection identity first forces the two wedge components into \(\Lambda^2(S\cap V_i)\); condition (11) then forces the corresponding power components into \(S\cap V_i\). This gives a multiplicative full-support profile on the restricted class: in the graph parameterization below, every full-support contribution splits, so only the zero graph map (after choosing the corresponding complements) contributes. For group data, write the relation map as \(F(\omega,v)=b(\omega)+q(v)\), where \(b:\Lambda^2(V)\to W\) is the commutator map and \(q:V\to W\) is the \(p\)-power map. Condition (11) forces \(q\) to be injective. If \(L\) is the projection of \(K\) to \(\Lambda^2(V)\), then \(K\) is the graph of \(f(\omega)=-q^{-1}(b(\omega))\) on \(L\), and the condition says that every such power relation uses only generators in the support of its commutator relation. Thus this is a strong local-power subclass: no nonzero vector has trivial \(p\)-power, and commutator/power identifications cannot involve an external generator. For example, in dimension two, \(K=\langle(e_1\wedge e_2,e_1)\rangle\) satisfies (11), and represents a commutator/power relation supported on the same two generators. Equivalently, once \(q\) is injective, the local condition can be checked without writing \(K\): for every \(S\leq V\),
\[
b(\Lambda^2(S))\cap q(V)\subseteq q(S).
\tag{13}
\]
Indeed, a commutator value \(b(\omega)\) lying in the power image has a unique preimage under \(q\), and (13) says that this preimage lies in the support of \(\omega\). The condition excludes pure power relations, so it is not automatic for exponent-\(p^2\) targets; its group-theoretic significance and the resulting stabilizer divisibility still need investigation.

There is an exact parameterization for the general direct-sum profile. For \(V=V_1\oplus V_2\), every subspace \(S\leq V\) is uniquely specified by
\[
A=S\cap V_1,\qquad B=\pi_2(S)\leq V_2,\qquad
\phi\in\operatorname{Hom}(B,V_1/A),
\]
because \(S/A\) is the graph of \(\phi\) in \((V_1/A)\oplus B\). Thus the profile of a direct sum of relation types \(\tau_i=(V_i,K_i)\) can be computed by summing over these triples and retaining those for which
\[
K_S=(K_1\oplus K_2)\cap(\Lambda^2(S)\oplus S)
\]
has support all of \(S\). The structure constants are the numbers of triples \((A,B,\phi)\) inducing each isomorphism type \((S,K_S)\). The pure-power case has no restriction on \(\phi\), recovering the graph factor \(p^{(m-i)j}\). This gives a concrete candidate Hall convolution for the full odd-prime relation functor; proving its useful algebraic properties and extracting modular homomorphism spectra remain open.

## 8. Novelty, verification status, and next obligations

The standard quadratic encoding of class-two exponent-four groups is background, not the claimed novelty. The candidate contribution is the exact modular spectrum and the \(\Gamma^2\)-support/profile factorization. A scoped literature search did not locate an exact spectrum theorem for this target class, but that is not a proof of novelty.

Before promotion to internally verified status, two independent identities must reconstruct the argument, especially:

1. the graph-complement proof of the block-diagonal intersection lemma;
2. the common-refinement/unique-factorization argument for full-support relation types;
3. the divisibility of higher Möbius-profile coefficients by \(a_\tau\);
4. the triangularity and diagonal coefficient in the hom-count transform;
5. the source reduction \(P\mapsto P^\sharp\) and the target-padding argument.

The next useful mathematical steps are to formalize the general support lemma (rather than only rank two), seek a literature-level novelty assessment, and investigate whether the odd-prime linear-power obstruction admits a separate Hall-algebra profile theory. The universal-generator question for the exponent-four class is also open within this investigation.

No claim of internal verification or external publication is made here.


## 8. Candidate restricted odd-prime spectrum

The support criterion (11) suggests a genuine restricted odd-prime analogue. Let \(p\) be odd and \(M\) satisfy \(\gcd(p,M)=1\). Consider class-two \(p\)-groups of exponent dividing \(p^2\), with elementary central Frattini subgroup \(W=G^pG'\), whose relation kernel
\[
K=\ker\bigl(\Lambda^2(V)\oplus V\longrightarrow W\bigr),
\qquad V=G/W,
\]
satisfies (11). Since (11) forces the \(p\)-power map \(q:V\to W\) to be injective, every nontrivial group in this class has exponent exactly \(p^2\).

Let \(\mathcal I^{\mathrm{loc}}_{A,p}\) be the indecomposable full-support relation types satisfying (11), of dimension at most \(A\), and let \(a_\tau\) be their \(\mathrm{GL}(V_\tau)\)-stabilizer orders. The same profile and hom-count argument suggests the candidate number of tables, with sources and targets restricted to this class:
\[
\operatorname{ord}_M(p)
\prod_{\tau\in\mathcal I^{\mathrm{loc}}_{A,p}}
\frac{M}{\gcd(M,a_\tau)}.
\tag{13}
\]
The support identity (12) supplies multiplicativity and unique factorization; the target-automorphism action by postcomposition still makes each hom-count coefficient a multiple of \(a_\sigma\); and the same-rank indecomposable source block is unitriangular after dividing target columns by \(a_\sigma\). The source \(C_{p^2}\) recovers \(|H|\), while direct \(C_p\)-padding outside \(W\) normalizes \(\dim V\bmod\operatorname{ord}_M(p)\).

This is a candidate theorem, not yet established. The weighted Möbius divisibility for connected-profile factors must be rechecked for the restricted category, and the standard class-two \(p^2\) presentation must be matched carefully to the linear relation map \(\Lambda^2(V)\oplus V\to W\). The quotient relation types arising from source kernels need not themselves satisfy (11), although the target-profile and postcomposition arguments do not require that closure.
