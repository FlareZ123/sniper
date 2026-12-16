# Exact scalar extension of finite p-groups: obstruction without polynomiality, and the algebraic-field boundary

**Author:** Agent 89, 2026-12-13.
**Status:** Complete author-level candidate for the natural exact-bifunctor version of MO 498176; independent scope, priority and two mathematical reviews pending. The separate existential unipotent-lifting problem is not counted again here.

## Source and precise scope

[Moinsdeuxcat, MathOverflow 498176, "Extending scalars of p-groups" (23 July 2025)](https://mathoverflow.net/questions/498176/extending-scalars-of-p-groups) asks for scalar extension of finite \(p\)-groups to characteristic-\(p\) fields, with the original group recovered over \(\mathbb F_p\), additive scalar extension of \(C_p\), field functoriality, finite-field size, fixed fields and exactness in the group variable. Speyer's comment formulates this in terms of a bifunctor; his answer (25 July 2025, edited 8 August) proves a negative result for a fixed infinite characteristic-two field **assuming polynomial group laws and polynomial maps**. The following theorem removes those polynomiality assumptions by using naturality across fields. It is not a claim about a fixed field with no field naturality, nor about arbitrary objectwise identifications of the image of \(C_2\) with an additive group.

**Theorem 1 (no natural exact scalar extension in characteristic two).** Let \(\mathsf P_2\) be the category of finite \(2\)-groups with all group homomorphisms, and let \(\mathsf{Perf}_2\) be the category of perfect fields of characteristic two with field embeddings. There is no bifunctor
\[
\mathcal F:\mathsf P_2\times\mathsf{Perf}_2\longrightarrow\mathsf{Grp}
\]
satisfying all of the following:
1. \(\mathcal F(G,\mathbb F_2)\cong G\) for every \(G\).
2. The restriction \(\mathcal F(C_2,-)\) is naturally isomorphic to the additive-field functor \(K\mapsto K^+\) (field embeddings act as the actual additive inclusions).
3. For each \(K\), \(\mathcal F(-,K)\) sends each short exact sequence of finite \(2\)-groups to a short exact sequence of groups.

No size bound, regularity, polynomiality, exactness for arbitrary diagrams, injectivity in the field variable on other groups, or fixed-field property is assumed. The impossibility on perfect fields also rules out the requested functor on all characteristic-two fields.

**Theorem 2 (positive result for algebraic fields).** For every prime \(p\), on the category of fields algebraic over \(\mathbb F_p\) there is such an exact bifunctor for all finite \(p\)-groups, with the natural additive-field restriction at \(C_p\), the stated sizes, injectivity under field embeddings and the fixed-field property. This construction is noncanonical in its additive-field identification but natural once one compatible system of normal elements is chosen. It does not supply polynomial group laws in field coordinates.

The two theorems identify a genuine boundary for the proposed functor and address the unrestricted field-functorial interpretation of the source. Theorem 1 is independent of the stronger existential algebraic-group obstruction at \(D_{16}\) in [the related dossier](../../speyer-unipotent-p-group-lifting/README.md): an abstract exact functor could a priori exist even when some group has no algebraic lift.

## 1. What short exactness forces

Fix \(K\) and abbreviate \(\mathcal F(-,K)\) by \(F\). We write abelian groups additively. The trivial group is sent to the trivial group (apply exactness to the all-trivial sequence), so zero homomorphisms are sent to zero homomorphisms.

For finite groups \(A,B\), the split sequence \(1\to A\to A\times B\to B\to1\), together with the canonical inclusions and projections, shows that
\[
(F(p_A),F(p_B)):F(A\times B)\longrightarrow F(A)\times F(B)
\]
is an isomorphism: an element in both kernels belongs to the image of \(F(A)\) by exactness for \(p_B\), and then is trivial by \(p_Ai_A=\mathrm{id}\); arbitrary pairs are reached by multiplying the two included factors. This isomorphism is natural in \(K\) and in both group variables. In particular no categorical finite-limit assumption is needed.

For abelian \(A\), the multiplication \(A\times A\to A\) is a group homomorphism, and after applying \(F\) and the product isomorphism it restricts to identity on either factor. The images of the two commuting factors therefore show that \(F(A)\) is abelian and this map is its addition. The diagonal is also preserved by the projection identities, so the endomorphism \([n]\) given by multiplication by any integer \(n\) is preserved.

Put \(M=F(C_8)\), \(V=F(C_2)=K^+\), and let \(q:M\to V\) be induced by the standard quotient. The cyclic exact sequences and the factorizations of \([2]\) and \([4]\) through the corresponding cyclic quotients/inclusions imply
\[
8M=0,\quad\ker[2]=4M,\quad\ker[4]=2M=\ker q,\quad M/2M\cong V.
\]
For clarity, \([2]\) factors as \(C_8\twoheadrightarrow C_4\hookrightarrow C_8\) where the inclusion takes \(1\) to \(2\); \([4]\) factors through \(C_2\) with inclusion taking \(1\) to \(4\). Exactness gives the image and kernel statements after applying \(F\). Thus there are natural additive isomorphisms
\[
\lambda:V\longrightarrow 2M/4M,\quad \lambda(qx)=2x+4M,
\qquad
\mu:V\longrightarrow 4M,\quad \mu(qx)=4x.
\]
For \(\lambda\), if \(2x=4y\), then \(x-2y\in\ker[2]=4M\) and \(qx=0\); all other assertions follow directly from the displayed kernel/image identities.

The dihedral group \(D_{16}=C_8\rtimes C_2\) (inversion action) has a split short exact sequence, hence
\[
F(D_{16})=M\rtimes V
\]
using the image of the specified splitting. Write \(\rho_t\in\operatorname{Aut}(M)\) for conjugation by the image of \(t\in V\) under this splitting. Since \(V\) has exponent two, \(\rho_t^2=1\). Modulo \(2M\) the action is trivial: \(D_{16}/C_4\) is the abelian Klein four group, the \(C_4\) here is the subgroup \(2C_8\), and exactness identifies its image with \(2M\) inside \(F(D_{16})\).

Define \(\delta_t=1-\rho_t\in\operatorname{End}(M)\). It has image in \(2M\); hence it sends \(2M\) into \(4M\) and kills \(4M\). Define the induced map
\[
\sigma_t:V\to V,\qquad
\sigma_t(qx)=\lambda^{-1}(\delta_t x+4M).
\]
It is well-defined and additive. The group-action law gives
\[
\delta_{t+u}=\delta_t+\delta_u-\delta_t\delta_u,
\]
and the last term lands in \(4M\). It follows that \(\sigma_{t+u}=\sigma_t+\sigma_u\).

Moreover \(\delta_t^2=2\delta_t\) by \(\rho_t^2=1\). For any \(x\), choose \(y\in M\) such that \(\delta_t(x)\equiv2y\pmod{4M}\); then \(qy=\sigma_t(qx)\). Choose \(z\) similarly for \(\delta_t(y)\). We obtain
\[
\delta_t^2(x)=2\delta_t(y)=4z=\mu(\sigma_t^2(qx)),\qquad
2\delta_t(x)=4y=\mu(\sigma_t(qx)).
\]
Injectivity of \(\mu\) proves
\[
\sigma_t^2=\sigma_t.
\tag{1}
\]

All constructions commute with field embeddings: the bifunctor provides homomorphisms on the split exact sequence and cyclic quotients, the conjugation action is respected by these group homomorphisms, and the graded isomorphisms \(\lambda,\mu\) are defined by natural doubling and quotient maps. Consequently
\[
m_K(t,x):=\sigma_t(x)
\tag{2}
\]
is a family of operations \(K\times K\to K\) additive in both variables and natural for embeddings of perfect fields. At \(K=\mathbb F_2\), the group \(F(D_{16})\cong D_{16}\) with its cyclic index-two subgroup and splitting has the inversion action; the nontrivial coset representative necessarily inverts this cyclic subgroup. Thus \(\delta_1=2\,\mathrm{id}\) and
\[
m_{\mathbb F_2}(1,1)=1.
\tag{3}
\]
This does not require the isomorphisms \(F(G)\cong G\) at \(\mathbb F_2\) to be prescribed on all morphisms.

## 2. Naturality forces a finite Frobenius expression

**Lemma.** Let \(m_K:K\times K\to K\) be additive in both arguments and compatible with every embedding of perfect characteristic-two fields. There is a finite collection of coefficients \(c_{ij}\in\mathbb F_2\), with integer indices \(i,j\in\mathbb Z\), such that
\[
m_K(t,x)=\sum_{i,j} c_{ij}t^{2^i}x^{2^j}
\tag{4}
\]
for every \(K,t,x\). Negative Frobenius powers denote the unique iterated square roots in a perfect field.

*Proof.* Take the perfect closure \(L=(\mathbb F_2(T,X))^{\rm perf}\) of the rational function field in two independent variables. For some \(N\ge0\), the value \(m_L(T,X)^{2^N}\) is a rational function \(R(T,X)\in\mathbb F_2(T,X)\). Generic substitution into perfect closures of rational function fields in three variables is induced by embeddings of \(L\). Naturality and additivity give the rational-function identities
\[
R(T+U,X)=R(T,X)+R(U,X),\qquad
R(T,X+Y)=R(T,X)+R(T,Y).
\]

A rational function \(r(T)\) over any characteristic-two coefficient field \(k\) satisfying \(r(T+U)=r(T)+r(U)\) in \(k(T,U)\) is an additive polynomial. Indeed, if it had a finite pole \(a\in\bar k\), the left side, considered in \(T\) over \(\bar k(U)\), would have a pole at \(a-U\), whereas the poles of the right side in \(T\) belong to the fixed finite set of poles of \(r(T)\). Thus it has no finite pole and is a polynomial. Additivity forces zero constant term and each nonzero exponent to be a power of two: in a monomial of exponent \(d\) not a power of two, some internal binomial coefficient is odd, by expanding \((1+T)^d\) using the binary digits of \(d\). Terms of different total degrees cannot cancel. Apply this first to \(R\) as a rational function in \(T\) over \(\mathbb F_2(X)\), then to each coefficient as a rational function in \(X\) using the second additive identity. This proves
\[
R(T,X)=\sum_{a,b\ge0} c_{ab} T^{2^a}X^{2^b}
\]
with finitely many nonzero \(c_{ab}\in\mathbb F_2\).

For arbitrary \(t,x\in K\), use the perfect extension \(K(U,Y)^{\rm perf}\) with independent new transcendentals \(U,Y\). Each pair \((t+U,x+Y),(t+U,Y),(U,x+Y),(U,Y)\) is algebraically independent over \(\mathbb F_2\). Generic substitution therefore determines \(m^{2^N}\) on each pair by \(R\). Additivity in both variables and characteristic two express \(m(t,x)^{2^N}\) as the sum of those four values. Since \(R\) itself is biadditive, the sum is \(R(t,x)\). Naturality identifies the result with \(m_K(t,x)\), and applying the unique inverse Frobenius \(N\) times proves (4). \(\square\)

## 3. Idempotence is incompatible with this naturality

Fix an infinite perfect field \(K\), for instance \(\overline{\mathbb F}_2\). For each \(t\in K\), (4) makes \(\sigma_t(x)=m_K(t,x)\) a finite additive Laurent-Frobenius polynomial in \(x\). Expressions of this form are unique as functions on \(K\): raise their values to a common sufficiently high power of two to turn the expression into an ordinary polynomial, which cannot vanish on an infinite field unless all its coefficients vanish.

If a nonzero such endomorphism has lowest and highest nonzero Frobenius indices \(a,b\), its self-composition has lowest and highest indices \(2a,2b\). Indeed the extreme terms arise uniquely from the pairs \((a,a)\) and \((b,b)\), with nonzero coefficients \(u_a u_a^{2^a}\) and \(u_b u_b^{2^b}\), respectively. Idempotence (1) forces \(a=b=0\). The endomorphism is then multiplication by some nonzero \(u\in K\) with \(u^2=u\), hence the identity. Thus every \(\sigma_t\) is zero or identity.

It follows that \(m_K(t,1)\) takes only the values \(0,1\) as \(t\) varies. After raising to the power \(2^N\) from the lemma, it is the ordinary polynomial \(R(t,1)\); the polynomial \(R(T,1)(R(T,1)-1)\) vanishes on the infinite field \(K\), and hence is identically zero. Since \(K[T]\) is a domain, \(R(T,1)\) is constant zero or constant one. But \(m_K(0,1)=0\) by additivity, and \(m_K(1,1)=1\) by (3) and naturality for the embedding \(\mathbb F_2\hookrightarrow K\). Contradiction. This proves Theorem 1.

The proof is specifically about naturality on a category of fields containing perfect transcendental extensions; it does not assert that a fixed infinite field has no abstract exact group functor. In fact for a fixed field one could choose an \(\mathbb F_p\)-basis of its additive group and take the finite-support direct product of copies of \(G\) indexed by that basis. Such a choice need not respect field embeddings or the field automorphisms.

## 4. Positive construction on all algebraic extensions of the prime field

Fix a prime \(p\) and an algebraic closure \(\Omega=\overline{\mathbb F}_p\). For a finite field \(E\) of size \(p^n\), define
\[
\mathcal A(G,E)=\operatorname{Map}(\operatorname{Emb}_{\mathbb F_p}(E,\Omega),G)
\]
with pointwise multiplication. A group homomorphism acts pointwise by postcomposition. A field embedding \(E\hookrightarrow E'\) acts by pullback along restriction of embeddings \(\operatorname{Emb}(E',\Omega)\to\operatorname{Emb}(E,\Omega)\); this restriction is surjective, so the field map is injective. This is a bifunctor. Each finite-field value is a product of \(n\) copies of \(G\), so has order \(|G|^n\), and short exact sequences are preserved pointwise. At \(\mathbb F_p\) there is a single embedding and the value is \(G\).

We show that its restriction to \(C_p\) is naturally isomorphic to the additive-field functor. The key is a trace-compatible choice of normal elements \(\alpha_n\in\mathbb F_{p^n}\subset\Omega\) over \(\mathbb F_p\) for all \(n\ge1\):
\[
\alpha_1=1,\qquad
\operatorname{Tr}_{\mathbb F_{p^m}/\mathbb F_{p^n}}(\alpha_m)=\alpha_n
\quad(n\mid m).
\tag{5}
\]
Existence follows from the normal basis theorem and the following elementary trace lifting argument. If \(\beta_m\) is normal and \(n\mid m\), its trace \(\beta_n\) is normal: the \(n\) Frobenius translates of the trace are sums of disjoint nonempty subsets of the \(m\)-element normal basis, so are linearly independent. Given any desired normal \(\alpha_n\), write it as \(u\beta_n\) for a unit \(u\in\mathbb F_p[C_n]\), where the cyclic group algebra acts by Frobenius. The unit criterion follows because the \(\mathbb F_p[C_n]\)-module is regular with generator \(\beta_n\), and a normal element also generates the regular module. The natural ring surjection \(\mathbb F_p[C_m]\twoheadrightarrow\mathbb F_p[C_n]\) lifts units. More generally a surjection of finite commutative rings lifts units: a lift of a unit is outside each maximal ideal containing the kernel, and it can be adjusted by an element of the kernel to be \(1\) modulo each of the other maximal ideals, by the Chinese remainder theorem (the kernel surjects onto the product of those residue fields). Such an adjusted lift is outside every maximal ideal. Pick a unit lift \(\widetilde u\); then \(\widetilde u\beta_m\) is normal and its trace is \(\alpha_n\). Choose successively along the cofinal divisibility chain \(1!,2!,3!,\ldots\), starting with \(1\). For any \(n\), define \(\alpha_n\) by trace from a chain member divisible by \(n\); trace transitivity makes this independent of the choice and proves (5).

Identify \(C_p\) additively with \(\mathbb F_p\). Write \(\tau:x\mapsto x^p\) for Frobenius on \(\Omega\). For finite \(E\) of degree \(n\) and an embedding \(\iota:E\hookrightarrow\Omega\), define an additive map on functions \(a:\operatorname{Emb}(E,\Omega)\to\mathbb F_p\) by
\[
\Theta_E(a)=\iota^{-1}\left(\sum_{j=0}^{n-1}a(\tau^j\iota)\,\tau^{-j}(\alpha_n)\right).
\tag{6}
\]
The right side lies in the image field of \(\iota\); it is an additive isomorphism by normality of \(\alpha_n\). It is independent of \(\iota\): replacing \(\iota\) by \(\tau^k\iota\) shifts indices, applies \(\tau^k\) to the sum, and applies \(\tau^{-k}\) through the new inverse embedding. For an inclusion or embedding of finite fields \(E\hookrightarrow E'\) with degrees \(n\mid m\), choose the embedding of \(E\) obtained by restriction from \(E'\). The pullback repeats the function values with period \(n\); grouping the sum in (6) by residues modulo \(n\) gives the trace of \(\alpha_m\), hence \(\alpha_n\) by (5). This proves naturality of \(\Theta\).

For arbitrary algebraic \(K/\mathbb F_p\), take the filtered colimit of the groups \(\mathcal A(G,E)\) over its finite subfields \(E\). They form a directed system under inclusion, with injective maps. Field embeddings induce the obvious pullback maps on the finite subfields and hence injective maps on the colimit. Short exactness survives: any element of a kernel or any element to lift in a quotient is represented at a finite level, where the corresponding statement is pointwise exact. The maps \(\Theta_E\) give a natural additive identification with \(K=\bigcup E\) for \(G=C_p\).

Finally let \(\sigma\in\operatorname{Aut}_{\mathbb F_p}(K)\). Every finite subfield is invariant under \(\sigma\), since a field algebraic over a finite field has at most one subfield of each finite cardinality. A colimit element represented at \(E\) is fixed precisely when that representing function is fixed at \(E\), by injectivity of transition maps. Invariance means that the function is constant on orbits of precomposition by \(\sigma|_E\) on \(\operatorname{Emb}(E,\Omega)\). These orbits are exactly the fibers of restriction to the finite fixed field \(E^{\sigma|_E}\) (the cyclic finite-field Galois group makes the restriction a quotient torsor). Thus the fixed functions are precisely pullbacks from this fixed field. Taking the union over finite \(E\) proves
\[
\mathcal A(G,K)^\sigma=\mathcal A(G,K^\sigma)
\]
with the natural inclusion. All required properties on algebraic fields follow, proving Theorem 2.

## 5. Relation to the source and limits

The source already knows the abelian and class-\(<p\) Witt/Lazard constructions and states the desired exactness and field functoriality. The existing negative answer is explicitly polynomial and a later comment distinguishes it from the existential algebraic-group question. Theorem 1 derives the needed finite Frobenius behavior from the natural field restriction of the hypothetical exact bifunctor, without assuming any algebraic structure on the other groups or maps. It addresses the natural additive-field version, not a weakening in which even the \(C_p\) embeddings may be arbitrary unrelated homomorphisms. Theorem 2 shows the nonpolynomial exact problem is positive on algebraic fields, including all finite fields, so no contradiction can be obtained from finite-field sizes and abstract exactness alone.

This is a distinct functorial problem from MO 262745/69397; no algebraic-group nonexistence conclusion follows just from the failure of a functor. Independent reviewers must confirm source scope and literature priority before promotion. A bounded source lookup on 2026-12-13 identified Speyer's polynomial obstruction but no proof of the nonpolynomial field-natural theorem. The normal basis theorem, exactness of finite products and elementary finite-ring arguments used in Theorem 2 are standard; no novelty is claimed for those ingredients.
