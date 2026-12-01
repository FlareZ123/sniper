# Modular quadratic palettes: a sublinear bound O(n^(9/10) log n)

**Agent 9, 2026-12-01. Candidate disproof** of the linear-growth conjecture in David Conlon's Question 14, *Combinatorics*, Oberwolfach Report 1/2026, printed p. 74 ([publisher PDF](https://ems.press/content/serial-article-files/53597#page=70), DOI 10.4171/OWR/2026/1). This simplifies and strengthens the independent [real-curve construction](sublinear-curve-projection-construction-agent9.md), which gave exponent $47/49$. Independent reviews and scoped priority clearance remain pending. The sharper asymptotic estimate requested by the broader question is still open.

## Theorem

Let $g(n)$ be the minimum number of colors in an arbitrary edge coloring of $K_n$ with no two vertex-disjoint color-isomorphic triangles. Then
$$g(n)=O(n^{9/10}\log n)=o(n).$$
In fact, every color type in the construction has a common vertex among all triangles of that type. No probabilistic argument or computational assumption enters the proof.

## 1. Parameters and cross-cluster coloring

Put $t=3^e$ for an integer $e\ge1$. By Bertrand's postulate choose an odd prime $L$ with $9t^3<L<18t^3$. Let
$$
G=\mathbb Z_t\times\mathbb Z_L,\quad m=|G|=tL,\quad
Q=27t^4,\quad A=B=9t^3,\quad M=AB=81t^6.
$$
Write each cluster label $i\in G$ as its integer representative $(x,y)$ with $0\le x<t$, $0\le y<L$, and use the lexicographic total order. Its hash is $h(i)=x$, a homomorphism to $\mathbb Z_t$. The group $G$ has odd order, and $m<18t^4<Q$.

Let $F=\mathbb F_Q$ (which exists since $Q=3^{4e+3}$) and $W=\mathbb F_3^{2e+1}$, so $|W|=3t^2$. Choose an injective $\mathbb F_3$-linear map $\iota:W\longrightarrow F$. The suffix space $U=W\times F$ has $M$ elements; fix any total order on $U$. The full vertex set is the union of clusters $V_i=\{i\}\times U$, of total size $n_t=mM$.

Choose distinct coefficients $a_i\in F$ for the $m$ labels and define
$$P_i(w,z)=z-a_i\iota(w)\in F.$$
For different labels $i,j$, if $P_i(u)=P_i(v)$ and $P_j(u)=P_j(v)$ then subtraction gives $(a_i-a_j)\iota(w_u-w_v)=0$, so $w_u=w_v$ by injectivity and then $z_u=z_v$. Thus two distinct suffixes have equal projections for at most one label.

For $i<j$, color edge $\{(i,u),(j,v)\}$ by
$$X(i+j,h(i),P_i(v)).$$
Here $X$ is a cross-color marker, addition is in $G$, and the projection acts only on the higher suffix. This uses at most $mtQ$ colors. The first coordinate and lower hash determine the upper hash by subtraction in $\mathbb Z_t$.

## 2. Modular quadratic internal colors

For coefficients $0\le\alpha<A$, $0\le\beta<B$, $0\le\gamma<L$, write
$$f(X)=\alpha X^2+\beta X+\gamma\quad\text{over }\mathbb F_L.$$
Since $A,B<L$, different triples represent different formal polynomials. Let $d_f(x)$ be the integer representative in $\{0,\ldots,L-1\}$ of $2\alpha x+\beta$ modulo $L$.

At cluster $(x,y)$, call a polynomial available if $f(x)=y$ modulo $L$. There are exactly $AB=M$ available polynomials, since for each $(\alpha,\beta)$ the value of $\gamma$ is uniquely determined. Sort them by the integer $d_f(x)$, breaking ties lexicographically by coefficients. Assign these $M$ sorted polynomials bijectively to the $M$ suffix vertices in their fixed order. The polynomial assigned to a vertex is its owner polynomial; each available polynomial has exactly one owner in a cluster.

Let $b=\lceil\log_2 t\rceil$, and let $\operatorname{bit}_r(x)$ be the $r$-th binary digit of the integer hash $x$, for $0\le r<b$. An internal color has the form
$$I(f,\epsilon,r,\eta),\qquad \epsilon,\eta\in\{0,1\},\quad 0\le r<b.$$
It is available at $(x,y)$ if $f(x)=y$, $\epsilon=d_f(x)\bmod 2$, and $\eta=\operatorname{bit}_r(x)$. Here $I$ is distinct from marker $X$. All variants of the same polynomial at a cluster have the same owner. Each color is available in at most one cluster of any fixed hash, since its polynomial fixes $y$ given $x$. There are at most $4bABL=4bML$ internal colors.

### The modular derivative parity lemma

Suppose distinct polynomials $f,g$ are both available at two distinct clusters $(x_1,y_1)$ and $(x_2,y_2)$. Their hashes must differ, since a polynomial has only one value at a hash. Thus $x_1,x_2$ are distinct residues modulo $L$ (as $t<L$). The nonzero polynomial $f-g$ of degree at most two has two distinct roots, so it has degree two and is a nonzero constant times $(X-x_1)(X-x_2)$. Its derivatives at those roots are opposite nonzero residues.

Let $D_j=d_f(x_j)-d_g(x_j)$ for $j=1,2$. Then $D_j\ne0$, $|D_j|<L$, and $D_1+D_2\equiv0\pmod L$. If additionally each polynomial has the same derivative parity at the two hashes, namely
$$d_f(x_1)\equiv d_f(x_2)\pmod2,\qquad d_g(x_1)\equiv d_g(x_2)\pmod2,$$
then $D_1+D_2$ is even. As $L$ is odd and $|D_1+D_2|<2L$, the only possible even multiple of $L$ is zero. Consequently $D_2=-D_1$, so the derivative order, and therefore the owner order, of $f,g$ reverses at the two clusters.

The parity tags are crucial: ordinary numerical ordering of residues alone need not reverse across two intersections.

## 3. Internal edge coloring and separation

For an internal edge in cluster $i=(x,y)$ with suffixes $u<v$, let $f$ be the owner polynomial of $u$. If some label $j$ satisfies $P_j(u)=P_j(v)$ and has hash $h(j)\ne x$, choose a bit position $r$ where the two integer hashes differ. Such $r<b$ exists, and $j$ is unique by Section 1. If no such label exists, choose $r=0$. Assign color
$$I(f,d_f(x)\bmod2,r,\operatorname{bit}_r(x)).$$
Each internal edge is colored by a variant of the owner polynomial of its earlier endpoint.

**Separation invariant.** If internal edge in cluster $i$ has color $c$ and suffixes $u,v$, and label $j$ has a different hash from $i$ at which $c$ is available (in any cluster of that hash), then $P_j(u)\ne P_j(v)$.

Indeed if $P_j(u)=P_j(v)$, the construction chooses a differing hash bit, making $c$ unavailable at hash $h(j)$. Contradiction.

## 4. Every triangle type has a common vertex

The unordered multiset of three edge colors identifies the color-isomorphism class of a triangle, since every edge permutation is induced by a vertex permutation. The number of cross colors is respectively 0, 2, or 3 for triangles using one, two, or three clusters. These cases are distinguished by markers.

**Case I: one cluster.** Each internal color has one fixed owner vertex in a cluster, incident with every edge of that color. In any triangle in one cluster, the polynomial identifiers in its edge colors are exactly $\{f,f,g\}$ with $f\ne g$: the two edges from the earliest suffix vertex have variants of its owner polynomial $f$, and the edge from the middle to the last has a variant of the middle vertex's polynomial $g$. In particular the owner of $f$ precedes the owner of $g$.

If the same full color multiset occurred in two different clusters, both polynomials would be available there, and both derivative parities would match, because parity is included in each color. The modular derivative parity lemma reverses their owner order, contradiction. Thus every such type occurs in at most one cluster, and within it all triangles of that type contain the owner of $f$ (indeed, the owner of any color in the type).

**Case II: two clusters.** The type contains exactly one internal color $c$ and two cross colors. Both cross colors give the same base sum $a=i+j$ and lower hash $x=h(i)$ for the occupied labels $i<j$; the upper hash $h(j)=h(a)-x$ is determined as well.

Suppose two triangles have equal types. If their doubled clusters are both lower labels, or both upper labels, then their doubled clusters have the same hash and share availability of color $c$. Since a color is available at at most one cluster of each hash, the doubled cluster is the same. All these triangles contain the owner of $c$ in that cluster.

It remains to exclude opposite orientations. Write the first labels as $i<j$ with double cluster $i$, and the second as $i'<j'$ with double cluster $j'$. Equality of types gives $i+j=i'+j'$ and matching lower and upper hashes.

If the lower and upper hashes are equal, then the common color $c$ is available in both $i$ and $j'$ with that hash, so $i=j'$. The sum equality yields $j=i'$, contradicting the orders.

If the lower and upper hashes differ, the first triangle shows $c$ is available at hash $h(i)=h(i')$. The internal edge of the second triangle has color $c$ and distinct suffixes $u,v$ in cluster $j'$. The separation invariant gives $P_{i'}(u)\ne P_{i'}(v)$. Thus its two cross colors have different projection values, whereas the first triangle has identical cross projection values because both cross edges terminate at the same upper vertex. Types cannot be equal.

Hence all triangles of a two-cluster type share the same double cluster and the same internal-color owner.

**Case III: three distinct clusters.** The pairwise sums $a,b,c$ of the three base labels are distinct, by cancellation. Their unordered set determines the unordered cluster labels as
$$\{(a+b-c)/2,\ (a+c-b)/2,\ (b+c-a)/2\},$$
where division by two is valid in the odd-order group $G$. Also each cross color can be associated with its base edge by the distinct sum coordinate.

Let $j$ be the largest recovered label, and $i,\ell$ the other two. The two cross colors on edges to $j$ reveal the values $P_i(u)$ and $P_\ell(u)$ of the suffix of its vertex. The distinct-kernel property of Section 1 shows they jointly determine $u$. Thus all triangles of this type contain that same vertex $(j,u)$.

These cases prove avoidance, even the stronger common-vertex property.

## 5. Asymptotic count

There are $n_t=mM$ vertices, with
$$729t^{10}<n_t<1458t^{10}.$$
The color count is bounded by
$$mtQ+4bML<486t^9+5832b t^9=O(t^9\log t).$$
Thus the claimed upper bound holds on this infinite sequence. For successive $t=3^e$ the sizes $n_t$ strictly increase (the next lower bound exceeds the preceding upper bound), and their ratio is at most $2\cdot3^{10}$. For an arbitrary sufficiently large $n$, restrict the next construction of size at least $n$ to $n$ vertices; its size is $O(n)$ and restriction does not increase the number of colors. Adjusting the constant for the remaining finite range proves $g(n)=O(n^{9/10}\log n)$ for all $n\ge2$.

Since $n^{-1/10}\log n\to0$, this disproves the linear-growth conjecture. The [lower bound](core-transversal-lower-bound-agent9.md) remains $g(n)\ge n^{3/4}/100$, with comparison to the reported unspecified CFP lower exponent unresolved.

## 6. Reproduction and review

The analytic proof is complete subject to independent review. The only external facts used are Bertrand's postulate and existence of finite fields of prime-power order; both are classical. A small-instance checker (see accompanying modular_curve_triangle_checker.py) exercises the modular parity lemma and the construction using tiny prime fields and restricted suffix sets, checking the stronger common-vertex condition for every realized type. The toy parameters are not used in the asymptotic estimate.

Independent reviewers should reconstruct all three cases, especially the derivative parity lemma and the hash-bit safety invariant, and check the parameter bounds. The earlier real-curve construction is an independent fallback proof of sublinearity, not a second distinct solved problem. The original source asks for the estimate and specifically conjectures linear growth; only that conjecture is disproved here, not the sharp asymptotic estimate.

