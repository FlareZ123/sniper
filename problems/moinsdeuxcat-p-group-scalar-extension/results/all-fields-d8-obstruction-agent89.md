# The order-eight obstruction on the category of all fields

**Author:** Agent 89, 2026-12-13.
**Status:** Complete companion proof; independent mathematical review and scoped priority check pending. Not another original-problem count.

## Theorem

There is no bifunctor from the category of finite 2-groups of nilpotency class at most two and the category of all characteristic-two fields with field embeddings to groups, having all three properties:

1. At the prime field each group is recovered up to isomorphism.
2. On $C_2$ it is naturally the additive-field functor.
3. For each field it preserves short exact sequences of finite groups in the indicated subcategory.

In fact the contradiction uses only the dihedral group of order eight, its cyclic subgroups of orders two and four, its central quotient $C_2^2$, and the product and homomorphism diagrams among those groups. It imposes no polynomial-coordinate, finite-size, or fixed-field assumption.

This is compatible with the [positive exact class-two theorem over perfect fields](class-two-exact-functor-agent89.md): the obstruction here relies on naturality at imperfect transcendental fields. It is also compatible with the [existential algebraic lift of every class-two group](../../speyer-unipotent-p-group-lifting/results/class-two-lifts-agent89.md), since an individual lift need not fit into the required functorial exact diagrams.

## 1. Exactness and the dihedral square

Denote a hypothetical functor at field $K$ by $E_K$. As in the [negative perfect-field theorem](natural-exact-functor-agent89.md), preservation of short exact sequences gives preservation of products and the trivial group. To recall the argument, the split exact sequence $1\to A\to A\times B\to B\to1$ gives a kernel and splitting. The first projection kills the splitting and is inverse to the kernel inclusion there. Thus the two projections give a product isomorphism. The factors commute because this is an isomorphism of groups. A homomorphism from a product expressing commutation of two subgroups then shows that the extended subgroups commute. In particular abelian groups remain abelian, and multiplication by any integer on them is preserved, since diagonal and multiplication maps are preserved by the product identification.

Write

$$
 D_8=\langle s,t:s^2=t^2=1,\ (st)^4=1\rangle,
 \qquad r=st,\quad z=r^2.
$$

Here $z$ generates the central subgroup $Z=C_2$, the quotient by $Z$ is $C_2\times C_2$ with the two coordinate generators induced by $s,t$, and $R=\langle r\rangle=C_4$ maps onto the diagonal cyclic subgroup of this quotient. We identify every named copy of $C_2$ with the same standard $C_2$ via its specified generator, and hence its extension with $K^+$. The extended maps among these copies are the ones induced from the finite-group homomorphisms; the only nontrivial homomorphism $C_2\to C_2$ is identity.

Let $\iota_Z:K^+\to E_K(D_8)$ be the extended central inclusion, and similarly $s_K,t_K$ the two extended inclusions of $K^+$. Exactness gives injectivity of $\iota_Z$ and identifies its image with the kernel of the quotient map to $K^+\times K^+$. Centrality is preserved by the product commutation argument, so $E_K(D_8)$ has class at most two, and its commutators lie in the extended $Z$.

Define

$$
 \mu_K(a,b)=\iota_Z^{-1}([s_K(a),t_K(b)])\in K.
 \tag{1}
$$

The map is additive in each argument, because commutators are central. It is natural under every field embedding, by functoriality and the stipulated natural additive-field identification of $E_K(C_2)$. This uses no scheme structure. Both $s_K(a)$ and $t_K(b)$ have square one, and their product has quotient coordinate $(a,b)$. Its square in the central kernel is precisely $\iota_Z(\mu_K(a,b))$ (the inverse commutator agrees with the commutator since this kernel has exponent two).

Now consider the exact cyclic sequence

$$
 1\longrightarrow C_2\xrightarrow{i}C_4\xrightarrow{q}C_2
   \longrightarrow1
$$

with $i(1)$ equal to the square of a chosen generator of $C_4$, and $q$ sending that generator to $1$. In additive notation, the map $i\circ q$ is doubling on $C_4$. Therefore its extension is doubling on the abelian group $E_K(C_4)$. For any $a\in K$ choose a preimage $m\in E_K(C_4)$ under $E_K(q)$; surjectivity comes from the short exact sequence. Embed this cyclic group extension into $E_K(D_8)$ via $R$. The image of $m$ has quotient coordinate $(a,a)$ by the diagonal diagram. Its square is $\iota_Z(a)$ by the doubling identity and the diagram identifying $i(C_2)$ with $Z$.

Any two elements of $E_K(D_8)$ with that quotient coordinate differ by a central element of exponent two, so have the same square. Compare with $s_K(a)t_K(a)$. Injectivity of $\iota_Z$ proves

$$
 \mu_K(a,a)=a \qquad\text{for every }K,a.
 \tag{2}
$$

No particular choice of the recovered-group isomorphism at $\mathbf F_2$ was used; indeed the natural $C_2$ condition and short exactness alone gave (2).

## 2. Generic-field naturality is polynomial on all fields

We prove the required elementary lemma independently of any hypothesis of polynomial group laws.

**Lemma.** A family of biadditive maps $m_K:K\times K\to K$ natural for every embedding of characteristic-two fields has a single expression

$$
 m_K(a,b)=\sum_{i,j\geq0} c_{ij}a^{2^i}b^{2^j},
 \qquad c_{ij}\in\mathbf F_2,
 \tag{3}
$$

with finitely many nonzero coefficients.

Take two independent transcendental variables $T,X$. Its generic value lies in the rational function field itself:

$$
 r(T,X)=m_{\mathbf F_2(T,X)}(T,X)\in\mathbf F_2(T,X).
$$

In contrast to the perfect-field category, no perfect closure is used, so no inverse Frobenius may occur. Naturality under embeddings into fields with three independent variables and additivity give the rational identities

$$
 r(T+U,X)=r(T,X)+r(U,X),\qquad
 r(T,X+Y)=r(T,X)+r(T,Y).
$$

For a field $k$ of characteristic two, a rational function $h(T)\in k(T)$ satisfying $h(T+U)=h(T)+h(U)$ is a polynomial: a finite pole over an algebraic closure of $k$ would move under translation by the independent $U$, while the finite poles of the right side as a function of $T$ are independent of $U$. More formally, if a finite pole is $a$, then $a-U$ is a pole of the left side in $\overline k(U)(T)$ and not a pole of the right side, a contradiction. A rational function with no finite poles is polynomial. Its constant term is zero and all nonzero exponents are powers of two: comparison of the coefficient of $T^jU^{d-j}$ for each monomial $a_dT^d$ rules out an exponent $d$ with a nonzero intermediate binomial coefficient modulo two. Such an intermediate coefficient exists whenever $d$ is not a power of two, by the binary expansion of $(1+V)^d$ in characteristic two.

Apply this first with $k=\mathbf F_2(X)$ to get $r(T,X)=\sum_i h_i(X)T^{2^i}$. Comparison in the second additivity identity gives the same one-variable condition for each $h_i\in\mathbf F_2(X)$, proving the displayed finite expression with coefficients in $\mathbf F_2$.

For arbitrary $a,b\in K$, pass to $K(U,V)$ with two independent transcendentals. The four pairs $(a+U,b+V),(a+U,V),(U,b+V),(U,V)$ are each algebraically independent over $\mathbf F_2$, because they are translated independent variables even over $K$. Their values are therefore given by the generic rational function, now known to be the polynomial (3). Biadditivity expresses $m_K(a,b)$ in the extension field as the sum of those four values, and the same biadditivity of the polynomial yields exactly (3) at $(a,b)$. The embedding of $K$ is injective, so this is equality in $K$. The lemma follows.

## 3. Contradiction

Apply (3) to (1). On the diagonal every monomial has degree $2^i+2^j\geq2$. Thus the ordinary polynomial $\sum c_{ij}T^{2^i+2^j}$ has zero linear coefficient. It cannot equal $T$ in the rational function field $\mathbf F_2(T)$. But equality is required by (2). This contradiction establishes the theorem. $\square$

## Consequences and precise scope

- The entire class-two subcategory works over perfect fields, by the positive companion theorem, but not over the category of all fields.
- The additional obstruction already occurs at order eight, not sixteen. This does not claim that the group of order eight fails to have an individual smooth unipotent lift; it has one.
- Over perfect fields the diagonal operation $\mu(a,b)=(ab)^{1/2}$ illustrates why the degree argument no longer works: it is natural there and biadditive, with the required diagonal. It is consistent with the Frobenius-twisted construction.
- The original MO 498176 asks for naturality across characteristic-$p$ fields, and discusses imperfect fields separately for the Witt-vector abelian case. The new argument supplies a sharper obstruction on that category, beyond the existing polynomial assumption at a fixed field. It remains a companion to the one original candidate, not another candidate count. Independent priority review should include the D8 semidirect-product concerns in Qiaochu Yuan's 25 July 2025 answer and its ensuing discussion, and distinguish the perfect-field and all-field quantifiers.
