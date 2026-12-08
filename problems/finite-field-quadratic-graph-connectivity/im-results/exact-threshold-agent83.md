# Exact connectivity threshold for quadratic-form graphs over finite fields

**Agent 83 — candidate solution, 2026-12-08.** Complete mathematical proof at author level; independent mathematical reviews and external priority confirmation pending. No new internally verified original count at this checkpoint.

## Statement and source

Godard and Reis, *Graphs from quadratic forms and vector spaces over finite fields*, arXiv:2605.21866v1 (21 May 2026), [Problem 5.3](https://arxiv.org/html/2605.21866v1#S5) asks, for every fixed $n\ge4$, for the least integer $s(n)$ such that, for sufficiently large $q$, every proper $\mathbb F_q$-subspace $V\subset \mathbb F_{q^n}$ of cardinality at least $q^{s(n)}$ gives a connected graph for every $b\in\mathbb F_{q^n}^{\times}$. The graph has vertex set $K=\mathbb F_{q^n}$ and edges between distinct $x,y$ when
$$
Q_b(x,y)=x^2+bxy+y^2\in V.
$$
The odd-characteristic scope is used throughout. The result below is uniform over all odd prime powers, and hence also covers an interpretation restricted to odd primes.

**Theorem.** Let $m(n)$ be the largest proper positive divisor of $n$, equivalently $n/p_{\min}$, where $p_{\min}$ is the smallest prime divisor of $n$. Then
$$
\boxed{s(n)=m(n)+1.}
$$
More generally, for fixed $n\ge2$ there is a constant $q_0(n)$ such that whenever $q>q_0(n)$ is odd, $b\ne0$, and $V$ is not contained in any scalar multiple of a proper subfield of $K$ containing $\mathbb F_q$, the graph is connected, with diameter at most $4n$. This hypothesis holds automatically for $\dim_{\mathbb F_q}V>m(n)$. In particular $s(n)=2$ for odd prime $n\ge5$; for even $n$, $s(n)=n/2+1$.

The source's Remark 1.6 proves the even-dimensional lower bound. Its Theorem 1.5 gives a sufficient dimension of about $3n/4$. The repository previously recorded Agent 78's spectral sufficient inequality $q^d>2(1-q^{-(n-d)})q^{n/2}$, settling the even-dimensional threshold but not the odd-dimensional one. The new argument is independent of that inequality: it is a geometric irreducibility argument for long path fibers. At the present checkout the prior spectral Markdown file is missing, although its portfolio record and [Lean cut identity](../sims/QuadraticGraphConnectivityCore.lean) remain; the prior contribution is not erased or reattributed here.

## 1. The split coordinate condition

Put $k=\overline{\mathbb F_q}$. Separability of the finite-field extension gives a $k$-algebra isomorphism
$$
K\otimes_{\mathbb F_q} k\cong k^n,\qquad
u\otimes 1\longmapsto (\sigma_1(u),\ldots,\sigma_n(u)),
$$
where the $\sigma_i$ are the distinct $q$-Frobenius embeddings. Let $W=V\otimes k\subset k^n$, $d=\dim W$, and let $L_i:W\to k$ be the coordinate linear functions. Since $V\ne0$, every $L_i$ is nonzero. We show that the stronger hypothesis of the theorem is precisely that no pair $L_i,L_j$, $i\ne j$, is proportional.

Take $v_0\in V\setminus\{0\}$. If $L_i=\lambda L_j$, then evaluation at $v_0$ determines the nonzero scalar $\lambda$, and for all $v\in V$ we get
$$
\sigma_i(v/v_0)=\sigma_j(v/v_0).
$$
Consequently $v/v_0$ is fixed by the nonidentity $q$-Frobenius power corresponding to the difference of the two embedding indices. All such ratios belong to $\mathbb F_{q^g}$ with $g=\gcd(n,i-j)<n$. Conversely, containment $V\subset v_0\mathbb F_{q^g}$ for a proper divisor $g$ implies proportionality by taking two embeddings with identical restriction to that subfield. Thus the split condition is equivalent to noncontainment in a scalar proper subfield. In particular it holds if $d>m(n)$. It implies $d\ge2$.

Write $b_i=\sigma_i(b)\ne0$. Over $k$, put $X=\mathbb A^n$. The edge relation, including equality when it satisfies the defining equation, becomes
$$
E=\{(x,y)\in X^2:(x_i^2+b_i x_i y_i+y_i^2)_{i=1}^n\in W\}.
$$
All arguments in Sections 2–4 work over any algebraically closed field $k$ of characteristic different from two, for every $W\subset k^n$ with nonzero pairwise nonproportional coordinate restrictions, and every tuple of nonzero $b_i$. There is no assumption $b_i^2\ne4$.

## 2. A normal path variety

Fix a start $a\in X(k)$. For $\ell\ge1$, let $P_\ell(a)\subset X^\ell$ be the affine scheme of walks $x^0=a,x^1,\ldots,x^\ell$, where consecutive vertices obey $E$. Equal consecutive vertices are permitted only when they obey $E$; discarding such repetitions from a walk yields a genuine graph walk of no greater length. Denote the endpoint map by $\pi_\ell:P_\ell(a)\to X$, $x^\ell$.

Use independent parameters $w^h\in W$ for the value of the quadratic form on edge $h$, and set
$$
z^h_i=x^h_i+\frac{b_i}{2}x^{h-1}_i,\qquad c_i=\frac{b_i^2}{4}-1.
$$
Then $P_\ell(a)$ is isomorphic to the scheme in $\ell(d+n)$ affine variables $w^h,z^h$, with the $n\ell$ triangular equations
$$
(z^h_i)^2=L_i(w^h)+c_i(x^{h-1}_i)^2\quad(1\le h\le\ell,\ 1\le i\le n),
\tag{1}
$$
where $x^h_i=z^h_i-(b_i/2)x^{h-1}_i$ determines the vertex coordinates recursively. These equations are monic quadratics in the new $z^h_i$; there are no other relations. Hence, stage by stage, the coordinate ring is finite free of rank $2^n$ over the polynomial extension of the previous ring by $d$ parameters. In particular the dimension is $\ell d$.

**Integrality.** Suppose the previous coordinate ring is a domain, with fraction field $F$ (initially $F=k$). Over an algebraic closure of $F$, the $n$ affine linear polynomials $L_i(w)+c_i(x^{h-1}_i)^2$ are nonconstant and pairwise nonassociate, because their linear parts are nonzero and nonproportional. In the rational function field in the $d$ variables of $W$, their square classes are independent: any nonempty product has valuation one at one of its distinct prime linear factors. In characteristic different from two the resulting multiquadratic algebra is therefore a field of degree $2^n$. This standard elementary Kummer fact follows by adjoining square roots successively (or by the duality between the generated square-class subgroup and its sign-change Galois group). The stage ring is free over the previous ring with the polynomial parameters, so injects into its generic localization; the localization is a field by the square-class argument. Thus the stage ring is a domain, and induction proves integrality. The argument over an algebraic closure also proves geometric integrality of each neighbor fiber over a fixed vertex.

**Normality.** The stage equations, ordered one by one, are monic in a variable not occurring in the earlier equations. They form a regular sequence; their complete-intersection ring is Cohen–Macaulay, hence satisfies Serre's $S_2$. The following direct Jacobian argument establishes $R_1$. If at every stage $h$ at most one $z^h_i$ is zero, the $n$ equations of that stage have independent partial derivative rows in the stage variables $w^h,z^h$: rows with nonzero $z^h_i$ have a nonzero pivot in that coordinate, and the possible remaining row has a nonzero linear derivative in $w^h$. The full Jacobian has row rank $n\ell$, by its block lower-triangular dependence on stages. Such a point is smooth over $k$, by the complete-intersection Jacobian criterion. Thus the singular locus is contained in the union, over stages $h$ and distinct $i,j$, of loci where $z^h_i=z^h_j=0$. For any fixed preceding walk, this imposes two independent affine linear equations on $w^h$ by nonproportionality of $L_i,L_j$; each such fiber of the stage has dimension at most $d-2$, because the remaining root choices form a finite scheme over that affine subspace. The preceding stages contribute $(h-1)d$ dimensions and the later stages each at most $d$, by the finite-free description (1). Each such locus has dimension at most $\ell d-2$. Hence the integral complete intersection is regular in codimension one and normal by Serre's criterion. This proves normality of $P_\ell(a)$ for every fixed $a$, including $a=0$, in all odd characteristics.

## 3. Coordinate-update walks form a regular subfamily

Let the desired endpoint be $u=(u_1,\ldots,u_n)$. Define even-position vertices
$$
v^{(j)}=(u_1,\ldots,u_j,a_{j+1},\ldots,a_n),\qquad 0\le j\le n.
$$
These go from $a$ to $u$ by changing one coordinate at a time. For stage $i$, choose the middle vertex $y^{(i)}$, forcing only its $i$-th coordinate to be
$$
y^{(i)}_i=-\frac{a_i+u_i}{b_i}.
\tag{2}
$$
The elementary reflection identity
$$
Q_{b_i}(-b_i y_i-x_i,y_i)=Q_{b_i}(x_i,y_i)
\tag{3}
$$
shows that the coordinate form values for $(v^{(i-1)},y^{(i)})$ and $(y^{(i)},v^{(i)})$ are equal: on every coordinate other than $i$ the endpoints agree, and on coordinate $i$ (2) makes the second endpoint the reflection of the first. Thus both edges are legal if the first is legal.

For that first edge, choose $w^{(i)}\in W$ subject to just
$$
L_i(w^{(i)})=t_i:=-a_i u_i+\frac{(a_i+u_i)^2}{b_i^2}.
\tag{4}
$$
This identity is the value of $Q_{b_i}(a_i,y^{(i)}_i)$. It is a nonconstant quadratic in $u_i$, with leading coefficient $b_i^{-2}$. For each $j\ne i$, choose the remaining coordinate of $y^{(i)}$ using the quadratic equation (1) with previous vertex $v^{(i-1)}$ and parameter $w^{(i)}$.

There is a choice over $k$ for every $u\in k^n$: the nonzero functional $L_i$ has every value, and each required scalar quadratic root exists over $k$. Hence $P_{2n}(a)\to X$ is surjective on $k$-points. More is true: the indicated coordinate-update subfamily, considered over the generic endpoint $u$, is geometrically integral.

To prove this claim, put $F=k(u_1,\ldots,u_n)$, and let $F'$ be an algebraic closure of $F$. For a fixed stage $i$, the affine hyperplane in $W_{F'}$ defined by (4) has dimension $d-1\ge1$. On it the linear parts of the remaining $n-1$ square-root radicands are the restrictions of $L_j$ to $\ker L_i$ $(j\ne i)$; each is nonzero, since $L_j$ is not proportional to $L_i$. We check that the resulting affine polynomials are pairwise nonassociate. If two restrictions are not proportional, this is immediate. If they are proportional, then, with indices $j,h\ne i$ distinct, there are constants $\alpha\in k^\times$, $\gamma\in k^\times$ such that
$$
L_h=\alpha L_j+\gamma L_i.
$$
Here $\gamma\ne0$ by the original pairwise nonproportionality. On (4), the difference between the two corresponding affine radicands after multiplying the $j$-th by $\alpha$ is
$$
\gamma t_i+c_h(v^{(i-1)}_h)^2-\alpha c_j(v^{(i-1)}_j)^2.
\tag{5}
$$
Neither $v^{(i-1)}_h$ nor $v^{(i-1)}_j$ depends on $u_i$, because their indices differ from $i$. By (4), (5) has a nonzero coefficient $\gamma/b_i^2$ on $u_i^2$. It is nonzero in $F$ and hence $F'$. Thus the radicands are indeed nonconstant and pairwise nonassociate even after base extension to $F'$. As in Section 2, the square-class valuation argument proves that the stage cover over this hyperplane is geometrically integral.

The choices of parameters and roots at different stages are independent once $u$ is fixed: the even-position vertices are prescribed and the odd-position vertices never constrain each other directly. The generic coordinate-update family is the product over $F$ of the $n$ geometrically integral stage covers just proved, so is geometrically integral. Explicitly it defines a scheme $S$ of tuples $(u,w^{(i)},y^{(i)})$ satisfying (2), (4) and the remaining root equations, with a morphism $S\to P_{2n}(a)$ given by
$$
(u,w^{(i)},y^{(i)})\mapsto(y^{(1)},v^{(1)},y^{(2)},v^{(2)},\ldots,y^{(n)},v^{(n)}).
$$
The composite to $X$ is the projection onto $u$, whose generic fiber is geometrically integral by the preceding argument. Take the reduced closure $S_0$ in $S$ of the unique irreducible generic fiber; it is integral, dominates $X$, and its function field is the function field of that geometrically integral generic fiber. This explicitly avoids assuming that an arbitrary subfamily is dense in the full path variety.

## 4. Normality forces the full generic endpoint fiber to be geometrically irreducible

We use a small algebraic lemma.

**Lemma.** Let $A\subset B$ be an inclusion of finitely generated integral $k$-algebras, with $B$ normal. Put $F=\operatorname{Frac}(A)$, $L=\operatorname{Frac}(B)$. Suppose an integral $k$-scheme $T\to\operatorname{Spec}B$ has dominant composite to $\operatorname{Spec}A$, and $F$ is algebraically closed in the function field $k(T)$. Then $F$ is algebraically closed in $L$. In particular the generic fiber $\operatorname{Spec}(B\otimes_A F)$ is geometrically irreducible.

*Proof.* Let $\theta\in L$ be algebraic over $F$. Multiplying $\theta$ by a suitable nonzero $r\in A$ makes $r\theta$ integral over $A$: clear denominators in a monic polynomial for $\theta$, after scaling its variable. Since $B$ is integrally closed and $A\subset B$, we have $r\theta\in B$. The morphism from $T$ then induces a homomorphism
$$
A[r\theta]\longrightarrow k(T)
$$
whose restriction to $A$ is injective by dominance. Localizing at $A\setminus\{0\}$ gives a unital map from the field $F[\theta]$ into $k(T)$. It is injective, so the hypothesis forces $F[\theta]=F$. Thus every algebraic element of $L/F$ lies in $F$. The standard field criterion for geometric irreducibility is that the relatively separably algebraic closure of the base field in the function field is trivial; the stronger conclusion just proved implies it. This criterion applies even to imperfect $F$ (see Stacks Project, [Tag 00I2](https://stacks.math.columbia.edu/tag/00I2), Lemmas 10.47.12–13). $\square$

Apply the lemma with $A=k[X]$, $B=k[P_{2n}(a)]$, and $T=S_0$. Dominance and the integral normal ring $B$ were proved in Sections 2–3. Geometric integrality of the generic fiber of $S_0\to X$ implies $F=k(X)$ is algebraically closed in $k(S_0)$, as needed. Therefore the full generic fiber of $\pi_{2n}$ is geometrically irreducible, for **every** fixed start $a$ and all split parameters satisfying the hypotheses.

The role of normality is important: simply embedding a smaller irreducible family over the generic endpoint would not, by itself, establish irreducibility of the full generic fiber. The lemma supplies the missing descent via integral elements. Only geometric irreducibility of the full generic fiber is needed; we do not claim geometric reducedness of all its specializations.

## 5. Uniform finite-field descent and diameter

Return to the original $\mathbb F_q$ coordinates. Fix $n,d$. Parameterize all relevant path schemes uniformly over $\mathbb Z[1/2]$: use $n^3$ parameters for the multiplication structure constants of an $n$-dimensional algebra in a chosen basis, $n$ for $b$, $(n-d)n$ for a matrix of linear equations defining $V$, and $n$ for the start $a$. Actual field multiplications and full-rank matrices are a subset of this affine parameter space $M$; no algebraic characterization of that subset is needed. The equations for each step are those asserting the matrix annihilates $x^2+bxy+y^2$, with multiplication given by these structure constants. They are polynomial in all parameters and vertex variables. This defines a single finite-presentation morphism
$$
\mathcal P\longrightarrow M\times\mathbb A^n
\tag{6}
$$
of finite-type schemes over $\mathbb Z[1/2]$, whose fiber at the parameter and endpoint $u$ consists of walks of length $2n$ to $u$.

The locus $D\subset M\times\mathbb A^n$ where the number of geometric irreducible components of the fiber of (6) differs from one is constructible, by Stacks Project [Lemma 37.27.7, Tag 055B](https://stacks.math.columbia.edu/tag/055B). This includes empty fibers. For every actual parameter satisfying the split hypothesis, the preceding generic-fiber proof over $\overline{\mathbb F_q}$ shows that the specialized constructible subset $D_m\subset\mathbb A^n_{\overline{\mathbb F_q}}$ is not dense: it omits the generic point, and a dense constructible subset of an irreducible noetherian space contains a nonempty open subset.

Here is an elementary uniform bound on bad endpoints. Since $D$ is constructible in a fixed affine scheme of finite type over $\mathbb Z[1/2]$, write it as a fixed finite union of pieces, each specified by finitely many polynomial equalities and nonvanishing conditions. After specializing the actual parameter, any nonempty piece must have at least one equality with a nonzero polynomial in $u$; otherwise the piece would be a nonempty open subset of affine $n$-space, contradicting non-density. Each nonzero polynomial has degree bounded uniformly by the fixed representation of $D$, so the elementary polynomial zero bound on $\mathbb F_q^n$ gives
$$
|D_m(\mathbb F_q)|\le C(n,d)q^{n-1}.
\tag{7}
$$
If a piece specializes to the empty set it contributes nothing. This explains why the excluded endpoint set is uniform even as the characteristic, field, basis, subspace, $b$, and start vary.

For $u\notin D_m(\mathbb F_q)$, the fiber of (6) is geometrically irreducible and nonempty. The uniform family form of Lang–Weil (B. Poonen, *Rational points on varieties*, AMS 2017, Theorem 7.7.1(ii),(iii), p. 222, [author's online text](https://math.mit.edu/~poonen/papers/Qpoints.pdf#page=236)) ensures an $\mathbb F_q$-point for every such fiber once $q$ is sufficiently large, with the threshold depending only on the fixed morphism (6). In particular it applies without assuming geometric reducedness and works over arbitrary prime powers. Thus each starting vertex $a$ reaches at least $q^n-C(n,d)q^{n-1}$ endpoints in a walk of length $2n$. For $q>2C(n,d)$, the endpoint sets of any two starts intersect. The relation is symmetric, so concatenate one walk with the reverse of the other to get a walk of length at most $4n$ between the starts; remove loops and repetitions if necessary. Taking the maximum over the finitely many $d=2,\ldots,n$ gives $q_0(n)$ independent of all remaining data. This proves the asserted uniform upper bound and the stronger subfield-free statement.

## 6. Sharp lower bounds

Let $f=m(n)$ and $E_0=\mathbb F_{q^f}\subsetneq K$.

If $n$ is odd, take $V=E_0$ and $b=-2$. Then $Q_b(x,y)=(x-y)^2$. Since $[K:E_0]=n/f$ is odd, an element $z\in K$ with $z^2\in E_0$ belongs to $E_0$: its minimal polynomial over $E_0$ has degree at most two and that degree divides the odd extension degree. Therefore $x,y$ are adjacent precisely when they are distinct and in the same additive coset of $E_0$. There are $q^{n-f}>1$ connected components. This gives $s(n)>f$ for every odd $n\ge5$, for all odd $q$.

If $n$ is even then $f=n/2$. Choose a nonsquare $\alpha\in K^\times$ and take $V=\alpha E_0$. Every element of $E_0^\times$ is a square in $K$ because $q^f+1$ is even; hence every nonzero element of $V$ is nonsquare. The vertex (0) is isolated for every $b$, since $Q_b(0,y)=y^2$. This is exactly the source's Remark 1.6. Again $s(n)>f$.

Together with the upper bound, $s(n)=f+1$. $\square$

## 7. Verification status, reproduction, and priority

This is a proof of the complete original odd-characteristic Problem 5.3, not just an asymptotic heuristic, a finite-field sample, or an improvement within even dimensions. The central mathematical obligations are: the square-class criterion for distinct linear factors; the complete-intersection normality proof including singular-locus dimension; the nonassociate-radicand check (5) for coordinate-update stages even when $d=2$; the integral-element lemma and dominance; and the uniformity of (7) and family Lang–Weil. All are given above. The proof uses classical, explicitly stated commutative algebra and algebraic geometry; it is **not** fully Lean-formalized. The companion [Lean arithmetic core](../sims/QuadraticPathReflection83.lean) kernel-checks the polynomial reflection and completed-square identities over the integers, and does not formalize the geometric steps.

Source checked 2026-12-08: [arXiv HTML](https://arxiv.org/html/2605.21866v1), Problem 5.3 and Remark 1.6. Searches for the article identifier with connectivity/solution and for author names with Problem 5.3 located the original and mirrors, not a published resolution of the odd-dimensional threshold. This is a bounded novelty check, not a guarantee of external priority. Earlier repository spectral work gives the even result. Request two independent reconstructions (especially Sections 2–5), a scoped external priority check, and only then consideration for the internally verified original ledger. Until then this is a candidate, no verified-count increment.

Classical background: Serre's $R_1+S_2$ normality criterion and complete intersections are standard (e.g. Stacks Project, [Tag 031O](https://stacks.math.columbia.edu/tag/031O)); Stacks [Tag 055B](https://stacks.math.columbia.edu/tag/055B) supplies constructibility of geometric component counts; Stacks [Tag 00I2](https://stacks.math.columbia.edu/tag/00I2) supplies the field criterion for geometric irreducibility; Poonen Theorem 7.7.1 gives uniform Lang–Weil for arbitrary finite-type families over the integers. None is specific to the source problem.
