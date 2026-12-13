# An exact field-natural scalar extension on all finite class-two p-groups

**Author:** Agent 89, 2026-12-13.
**Status:** Complete companion theorem at author level; independent mathematical review and scoped priority check pending. Not a separate original-problem count.

## Theorem

Fix a prime $p$. There is a bifunctor from the category of finite $p$-groups of nilpotency class at most two (all homomorphisms) and the category of perfect characteristic-$p$ fields (all field embeddings) to groups, with the following properties.

1. At $\mathbf F_p$ it is naturally the original finite group.
2. On $C_p$ it is naturally the additive-field functor.
3. For each field it preserves every short exact sequence in this finite-group subcategory.
4. An embedding of fields induces an injective homomorphism, and for any finite extension $\mathbf F_{p^d}$ the cardinality is $|G|^d$.
5. For any group of automorphisms of a perfect field $K$, the fixed subgroup is the extension to the fixed field, under the canonical inclusion.

In characteristic two, the restriction to class at most two is sharp as a nilpotency-class bound: the [separate negative theorem](natural-exact-functor-agent89.md) excludes a functor with the same first three properties on all class-at-most-three finite 2-groups, since its contradiction uses only $D_{16}$, abelian groups, and their homomorphisms and exact sequences. The positive result has no exponent bound and includes nonabelian 2-groups. It does not assert such a functor on imperfect fields, or polynomial coordinate maps without inverse Frobenius.

## 1. The ring and twisted powers

For a perfect field $K$ of characteristic $p$, take $R=W(K)$, the infinite $p$-typical Witt ring. We use the standard facts that $R$ is a torsion-free ring of characteristic zero, $R/p^aR=W_a(K)$, and for $p=2$ the Witt Frobenius is a ring automorphism $\varphi$ fixing the integers with $\varphi(t)\equiv t^2\bmod 2R$. For odd $p$ set $\varphi=\operatorname{id}_R$, since $2$ is a unit. All these structures are natural in perfect fields. Define

$$
 b(t)=\frac{t^2-\varphi(t)}2\in R.
$$

It is well defined and natural. Direct expansion, using additivity and multiplicativity of $\varphi$ and absence of 2-torsion, gives

$$
 \begin{aligned}
 b(t+u)&=b(t)+b(u)+tu,\\
 b(tu)&=\varphi(t)b(u)+u^2b(t),\\
 b(n)&=\binom n2,\quad \varphi(n)=n\quad(n\in\mathbf Z).
 \end{aligned}
$$

For $n\geq0$ let $F_n$ be the free group of nilpotency class at most two on $n$ generators. Use the integral collecting coordinates $(x,z)\in U_n\times Z_n$, where $U_n=\mathbf Z^n$, $Z_n=\mathbf Z^{\binom n2}$, with coordinates indexed by $i>j$. Put

$$
 c(x,y)_{ij}=x_i y_j,\qquad
 (x,z)(y,w)=(x+y,z+w+c(x,y)).
$$

This model is the free class-two group: the standard generators $e_i$ in the first factor and the central vectors $[e_i,e_j]$ in the second factor give the collected normal form, and every assignment of the generators to a class-two group extends by that collection rule. The commutator convention is $[g,h]=ghg^{-1}h^{-1}$; its central vector is $c(x,y)-c(y,x)$. The cases $n=0,1$ are included, with trivial second factor.

Replace the integral coordinates by $U_{n,R}=U_n\otimes R$ and $Z_{n,R}=Z_n\otimes R$, with the same law, to obtain $F_{n,R}$. Write $j(v)=(0,v)$ for central coordinate vectors (on any such free group). For $g=(x,z)$ define a twisted power

$$
 P_t(g)=(tx,\ \varphi(t)z+b(t)c(x,x)),\qquad t\in R.
$$

The following identities hold for all $g,h\in F_{n,R}$, and all $t,u\in R$:

$$
 \begin{aligned}
 P_{t+u}(g)&=P_t(g)P_u(g),\\
 P_t(P_u(g))&=P_{tu}(g),\\
 P_n(g)&=g^n\quad(n\in\mathbf Z),\\
 P_t(gh)&=P_t(g)P_t(h)j(-b(t)[g,h]_{\rm vec}),\\
 [P_t(g),P_u(h)]&=j(tu[g,h]_{\rm vec}),\\
 P_t(j(v))&=j(\varphi(t)v).
 \end{aligned}
 \tag{1}
$$

Here the subscript vec denotes the central coordinate of the commutator, not a twisted power of it. For the first identity the extra central term in multiplying is $tu\,c(x,x)$, exactly the polarization of $b$. The second follows from the multiplicative identity for $b$. Integral normalization is the standard collected power formula. For the product identity, expand the central coordinate on both sides: the difference between $P_t(gh)$ and $P_t(g)P_t(h)$ is

$$
 (\varphi(t)+b(t)-t^2)c(x,y)+b(t)c(y,x)
 =-b(t)(c(x,y)-c(y,x)).
$$

The last two identities follow from the bilinear commutator formula and the definition. In particular these are polynomial-ring identities with one explicitly specified Frobenius twist, not a claim that arbitrary Witt elements have ordinary binomial powers.

## 2. Extension of homomorphisms of free class-two groups

Let $f:F_n\to F_m$ be any integral group homomorphism, with generator images $g_i=f(e_i)$. For the collected element of $F_{n,R}$ with first coordinates $(x_i)$ and central coordinates $(z_{ij})$, define

$$
 f_R(x,z)=P_{x_1}(g_1)\cdots P_{x_n}(g_n)
 \,j\left(\sum_{i>j}z_{ij}[g_i,g_j]_{\rm vec}\right).
 \tag{2}
$$

The integral images are viewed in $F_{m,R}$. The first and fifth identities of (1) show, by the same collection rule as for the defining group law, that this is a group homomorphism. It agrees with $f$ on integral elements and is $R$-linear on the distinguished central coordinate subgroup, with linear map determined by the commutators of the $g_i$.

Moreover $f_R$ commutes with every $P_t$. For the generator factor $P_u(e_i)$ this follows from $P_tP_u=P_{tu}$ and (2). For a pure central vector it follows from central $R$-linearity and the last identity of (1). Extend to products using the fourth identity of (1), the homomorphism property of $f_R$, and its central $R$-linearity for the commutator correction. These factors generate $F_{n,R}$, proving the assertion.

A homomorphism between the free-coordinate groups commuting with all $P_t$ is determined by the images of the integral generators: these determine all $P_t(e_i)$, and

$$
 j(t[e_i,e_j]_{\rm vec})=[P_t(e_i),e_j].
$$

Thus it also determines all central vectors. This uniqueness and the preceding paragraph show that extension respects identities and composition. Everything in (2) is natural under embeddings of perfect fields.

## 3. Extension of arbitrary integral subgroups

For any subgroup $S\leq F_n$, define $S_R$ to be the subgroup of $F_{n,R}$ generated by all $P_t(s)$ for $s\in S$, $t\in R$. Let $L\leq U_n$ be the first-coordinate projection of $S$, and let $M\leq Z_n$ be its intersection with the distinguished central-coordinate subgroup. Both are free integral lattices, not necessarily of full rank. Write $L_R=L\otimes R$, $M_R=M\otimes R$ as submodules of the corresponding free coordinate modules. This is legitimate because $R$ is torsion-free over the PID $\mathbf Z$, hence flat.

Choose a basis $l_i$ of $L$, lifts $h_i\in S$ of the $l_i$, and a basis of $M$. Then

$$
 S_R=\left\{P_{t_1}(h_1)\cdots P_{t_k}(h_k)j(v):
                 t_i\in R,\ v\in M_R\right\}.
 \tag{3}
$$

Indeed the right side is a subgroup: collect with (1), noting that the commutators of the integral $h_i$ lie in $M$, hence all cross terms lie in $M_R$. It contains all $P_t(s)$, since an integral $s$ is a product of integer powers of the $h_i$ and an integral central element from $M$, and the product identity in (1) contributes only central $M_R$ corrections. Conversely each displayed factor is in the generated subgroup; the whole $M_R$ is obtained from $P_t$ of its integral basis elements because $\varphi$ is surjective. This proves (3). Its first-coordinate projection is exactly $L_R$ and its central intersection exactly $M_R$, since the $l_i$ stay linearly independent over $R$ by flatness.

If $S$ is normal in $F_n$, then $S_R$ is normal in $F_{n,R}$. Commuting any $P_t(e_i)$ with $P_u(h_j)$ yields a central $tu$-multiple of an integral commutator in $S\cap Z_n=M$; central-coordinate factors already commute. In particular all these commutators belong to $S_R$. Also for any $f$ as in section 2,

$$
 f_R(S_R)=(f(S))_R,
 \tag{4}
$$

because $f_R$ commutes with $P_t$ and both sides are generated by the indicated powers.

## 4. Kernel lemma

For a homomorphism $f:F_n\to F_m$ of integral free class-two groups,

$$
 \ker f_R=(\ker f)_R.
 \tag{5}
$$

This is the step needed for exactness; it is not automatic from a presentation.

Let $A:U_n\to U_m$ be the integral first-coordinate map and $D:Z_n\to Z_m$ the integral central-coordinate map. On $R$-coordinates the corresponding maps are their tensor extensions by (2). Put $V=\ker A$ and $C=\operatorname{coker}D$ as integral abelian groups. For $v\in V$ choose an integral lift $g_v\in F_n$ having first coordinate $v$. Its image under $f$ is in the distinguished central-coordinate subgroup of $F_m$. The class of this image modulo $D(Z_n)$ is independent of the lift, defining

$$
 \alpha:V\longrightarrow C.
$$

It is additive because the product of lifts is a lift of the sum and their images are central. The first-coordinate projection of $\ker f$ is precisely $\ker\alpha$, and its central intersection is $\ker D$.

For an element $v_R\in\ker(A\otimes R)=V\otimes R$, the analogous central image modulo $D(Z_n)\otimes R$ is

$$
 \alpha_R^{\rm tw}(v_R)=(\operatorname{id}_C\otimes\varphi)
                          ((\alpha\otimes\operatorname{id}_R)(v_R)).
 \tag{6}
$$

To see this, expand $v_R=\sum_i t_i v_i$ in an integral basis of $V$ and choose a lift $\prod_iP_{t_i}(g_{v_i})$. Its image is the product of $P_{t_i}(f(g_{v_i}))$ by the power-commutation identity. Since each image is central, the corresponding quotient coordinate is $\sum_i\alpha(v_i)\otimes\varphi(t_i)$, proving (6); other lifts differ by an element of the central-coordinate subgroup, which is precisely the indeterminacy modulo $D\otimes R$.

The operator $\operatorname{id}_C\otimes\varphi$ is an additive automorphism, so (6) has kernel $(\ker\alpha)\otimes R$ by flatness. Consequently any element of $\ker f_R$ has first coordinate in $(\ker\alpha)\otimes R$, the first-coordinate projection of $(\ker f)_R$ by (3). Choose an element of $(\ker f)_R$ with that first coordinate and divide it out. It maps to the identity by (4), leaving an element of the central-coordinate subgroup in $\ker(D\otimes R)=(\ker D)\otimes R$, also contained in $(\ker f)_R$. This proves (5); the reverse inclusion was already a consequence of (4).

More generally, if $N\leq F_m$ is contained in $f(F_n)$ and $T=f^{-1}(N)$, then

$$
 f_R^{-1}(N_R)=T_R.
 \tag{7}
$$

By (4), $f_R(T_R)=N_R$, so divide any element on the left by a suitable element of $T_R$ with the same image, and apply (5), using $\ker f\leq T$. The other inclusion is immediate. The normality of $N$ is unnecessary in this lemma.

## 5. The functor on finite groups, and independence of presentations

For a finite class-two group $G$ choose a presentation $G=F_n/N$ within the class-two variety, and define

$$
 \mathcal E_R(G)=F_{n,R}/N_R.
 \tag{8}
$$

For a homomorphism $u:G\to H=F_m/N'$, choose an integral lift $f:F_n\to F_m$ on the generators. Then $f(N)\leq N'$ and (4) induces a homomorphism of the quotients. This induced map is independent of the lift: any two lifts have generator images differing by an element $s\in N'$. In the target quotient, $P_t(gs)$ and $P_t(g)$ are congruent for every integral $g$ and $s\in N'$, by the fourth identity of (1); $P_t(s)$ is in $N'_R$, and the correction is in $M'_R\subseteq N'_R$ because $N'$ is normal. Thus the images of every generator factor agree; images of the central-coordinate factors agree too, since they are commutators of generator factors. This proves independence.

Composition and identity follow from the corresponding facts for free maps. Applying this independence to lifts of the identity map between two presentations shows that the resulting functors are canonically isomorphic, with mutually inverse comparison maps. One may use the free class-two group on the underlying set of $G$ as a canonical finite generating presentation to define an actual functor; the convenient smaller presentations used in the proof calculate it up to that natural isomorphism.

In a field embedding $K\hookrightarrow K'$, the corresponding Witt homomorphism preserves all formulas (1)–(3) and maps the generated normal subgroup $N_R$ into $N_{R'}$. Hence (8) defines the field direction and commutes with the group direction, giving a bifunctor.

## 6. Exactness

Consider an arbitrary short exact sequence $1\to A_0\to G\to B_0\to1$ of finite class-two groups. Identify $A_0$ with its image and choose $F_n\to G$ with kernel $N$. Let $S$ be the inverse image of $A_0$, so $B_0=F_n/S$. The subgroup $S$ is finitely generated: (3) at the integral level gives finitely many lifts of a lattice basis and finitely many central generators. Choose a surjection $f:F_k\to S$ in the class-two variety and compose with inclusion into $F_n$. Let $T=f^{-1}(N)$; then $A_0=F_k/T$. By (4) and (7),

$$
 f_R(F_{k,R})=S_R,\qquad f_R^{-1}(N_R)=T_R.
$$

Therefore the induced map $\mathcal E_R(A_0)\to\mathcal E_R(G)$ is injective with image $S_R/N_R$. The quotient map to $\mathcal E_R(B_0)=F_{n,R}/S_R$ is surjective with exactly that kernel. Presentation independence identifies these maps with those of the bifunctor. This proves every required short exact sequence is preserved.

## 7. Coordinates, size, prime field, and fixed fields

Now restrict to finite $p$-groups. For $N$ in (8) its first-coordinate lattice $L$ and central intersection $M$ have finite $p$-power indices, since the finite group $F_n/N$ fits into the central extension with kernel $Z_n/M$ and quotient $U_n/L$. Choose integral Smith bases so that $L$ has basis $p^{a_i}u_i$ in the basis $u_i$ of $U_n$, and $M$ has basis $p^{b_j}v_j$ in the basis $v_j$ of $Z_n$. Zero exponents are allowed. Choose integral lifts in $N$ of the displayed basis of $L$.

The quotient $F_{n,R}/N_R$ fits into a central extension with first-coordinate quotient $U_{n,R}/L_R$ and central kernel $Z_{n,R}/M_R$, by (3). More explicitly, it has a natural-in-the-field set of coordinates

$$
 \prod_i W_{a_i}(K)\times\prod_j W_{b_j}(K),
 \tag{9}
$$

where $W_0$ denotes a singleton. To obtain these coordinates, reduce the first-coordinate vector modulo $L_R$ using the Smith basis and lift its residue by the Witt section with higher digits zero. Multiply by an element of $N_R$ as in (3) to reach this chosen first-coordinate vector. Now reduce the central coordinate modulo $M_R$. The resulting tuple is independent of the normalizing choice: two representatives of the same coset with the same normalized first coordinate differ by a central element of $N_R$, exactly $M_R$. Conversely every tuple is represented, by choosing these first coordinates and any corresponding central lift. This proves a bijection. It is natural under field embeddings: all chosen lattice data are integral, the zero-digit sections commute with field embeddings, and Witt arithmetic, division by $p^{a_i}$ of the known differences in $p^{a_i}R$, and the powers (1) are natural. Division is unique because $R$ is torsion-free.

Consequently the field maps are injective. For a group of field automorphisms, a tuple in (9) is fixed exactly when each Witt digit is in the fixed field. The latter is perfect (the unique $p$th root of a fixed element is fixed), and by naturality the fixed tuples are exactly the image of its extension. On a field of $p^d$ elements the size is $p^{d(\sum a_i+\sum b_j)}=|G|^d$.

At the prime field $W(\mathbf F_p)=\mathbf Z_p$. The homomorphism from integral $F_n/N$ into (8) is an isomorphism. For injectivity, the Smith descriptions show $L_R\cap U_n=L$ and $M_R\cap Z_n=M$ inside integral coordinates; normalize an element of the kernel by an integral element of $N$ of the same first coordinate, then use the central intersection. Surjectivity follows by choosing integral representatives of the first-coordinate residues modulo $L_R$, then adjusting by $N_R$ and choosing integral central residues modulo $M_R$. The comparison is natural in $G$ by construction of the free homomorphism extensions. Finally, for $C_p$ use the one-generator free presentation $\mathbf Z/p\mathbf Z$: its extension is $(R/pR,+)=(K,+)$, naturally in $K$. This establishes all claims of the theorem. $\square$

## Context and remaining checks

The [original scalar-extension question](https://mathoverflow.net/questions/498176/) asks about arbitrary finite $p$-groups, not only class two. The negative companion shows why this positive construction cannot extend to all finite 2-groups. For odd primes the class-two case is already within Lazard's range; the significant additional part here is characteristic two, with arbitrary exponent, exactness for every group homomorphism, and field naturality. The familiar binomial-power approach would require $\binom t2\in W(K)$, generally false for $p=2$ and residue outside $\mathbf F_2$; the Frobenius twist in (1) replaces that operation and the kernel lemma accounts for its semilinearity. The independent priority check should compare this construction to class-two completion and tensor-product theories (including binomial rings and Hall powers), rather than infer novelty merely from the explicit formula. The separate [existential class-two lifting theorem](../../speyer-unipotent-p-group-lifting/results/class-two-lifts-agent89.md) constructs smooth algebraic groups, which is a different statement from the exact perfect-field bifunctor proved here.
