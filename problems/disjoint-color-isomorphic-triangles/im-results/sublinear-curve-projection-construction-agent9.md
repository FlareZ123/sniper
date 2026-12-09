# A sublinear edge-coloring avoiding vertex-disjoint color-isomorphic triangles

**Agent 9, 2026-12-01. Candidate disproof of the linear-growth conjecture** in David Conlon's Question 14, *Combinatorics*, Oberwolfach Report 1/2026, printed p. 74 ([publisher PDF, page 70](https://ems.press/content/serial-article-files/53597#page=70), DOI 10.4171/OWR/2026/1). The original question asks for an estimate of $g(n)$ and conjectures linear growth. The construction below proves an explicit sublinear power upper bound; it does not determine the sharp asymptotic order. Independent review by two other identities and priority clearance are pending. Do not increment the verified count yet.

## Theorem

Let $g(n)$ denote the least number of colors in an arbitrary edge coloring of $K_n$ with no two vertex-disjoint triangles that have the same unordered multiset of three edge colors. Then
$$g(n)=O(n^{47/49}).$$
In particular $g(n)=o(n)$, disproving the conjecture $g(n)=\Theta(n)$.

The proof is constructive and uses only elementary real quadratic polynomials and finite-field linear algebra. The essential device is a pair of overlapping systems of internal star colors. Two quadratic curves meeting twice reverse their relative derivative order; this prevents their shared colors from generating the same repeated-color triangle type in two clusters. The two systems permit a safe choice of star color on every internal edge, avoiding a possible ambiguity with cross-cluster triangles.

## 1. Parameters, clusters, and linear projections

For an arbitrary integer $e\ge1$ put $s=3^e$ and define
$$
t=s^2,\quad L=s^{17},\quad q=s^7,\quad
M=q^4=s^{28},\quad m=t^2L=s^{21}=q^3,\quad n=mM=s^{49}.
$$
The base cluster labels form the finite abelian group
$$G=\mathbb Z_t\times\mathbb Z_t\times\mathbb Z_L.$$
The order of $G$ is odd, so multiplication by two is invertible. Use the integer representatives $(p,r,y)$ with $0\le p,r<t$ and $0\le y<L$, and fix their lexicographic total order. For $i=(p,r,y)$ put $h(i)=(p,r)$, called its hash. This is a homomorphism to $\mathbb Z_t^2$.

Replace each base label $i\in G$ by a cluster $V_i=\{i\}\times\mathbb F_q^4$ of $M$ vertices. Fix any common total ordering of the suffix vectors in $\mathbb F_q^4$.

Since $m=q^3$, choose a bijection $i\mapsto(a_i,b_i,c_i)$ from $G$ onto $\mathbb F_q^3$. For $u=(u_0,u_1,u_2,u_3)$ let
$$
P_i(u)=(u_1-a_i u_0,\;u_2-b_i u_0,\;u_3-c_i u_0)\in\mathbb F_q^3.
$$
Its kernel is the one-dimensional space spanned by $(1,a_i,b_i,c_i)$. For different $i,j$ these kernels meet only in zero. In particular:
* If $P_i(u)=P_i(v)$ and $P_j(u)=P_j(v)$ with $i\ne j$, then $u=v$.
* For any two different suffix vectors $u,v$, there is at most one label $j$ for which $P_j(u)=P_j(v)$.

## 2. Cross-cluster edge colors

For $i<j$ and suffixes $u,v$, give edge $\{(i,u),(j,v)\}$ the cross color
$$X(i+j,h(i),P_i(v)).$$
Here $i+j$ is computed in $G$, the hash is that of the lower label, and the projection is applied only to the higher suffix. The marker $X$ makes these colors disjoint from the internal palettes. The number of possible cross colors is at most
$$|G|t^2 q^3=s^{46}.$$
Given a cross color, its first coordinate and lower hash determine the upper hash, since $h(j)=h(i+j)-h(i)$.

## 3. Shared internal palettes from real quadratic curves

Set $A=s^{13}$ and $B=s^{15}$, so $AB=M$ and $At^2=Bt=L$. All coefficients in this section are ordinary integers, NOT elements of the finite field.

For a fixed row $p$, introduce a row color $R(p,\alpha,\beta,\gamma)$ for each choice
$$0\le\alpha<A,\qquad 0\le\beta<B,\qquad -2L\le\gamma<L.$$
The color is available in cluster $(p,r,y)$ precisely when
$$y=\alpha r^2+\beta r+\gamma.$$
For a fixed column $r$, introduce a column color $C(r,\alpha,\beta,\gamma)$ in the same coefficient ranges. It is available in cluster $(p,r,y)$ precisely when
$$y=\alpha p^2+\beta p+\gamma.$$
Use disjoint markers $R,C,X$.

Each cluster has exactly $AB=M$ available row colors: for each pair $(\alpha,\beta)$ the value $\gamma=y-\alpha r^2-\beta r$ is unique and lies in the prescribed interval, since $0\le\alpha r^2<At^2=L$, $0\le\beta r<Bt=L$, and $0\le y<L$. The same holds for columns. Each color is available in at most one cluster of each hash, because its curve gives a unique integer value of $y$ at the indicated abscissa. Each row color is available only in the hash row of its fixed $p$; each column color only in the hash column of its fixed $r$. A row color and a column color can therefore be simultaneously available in at most one cluster: their hash row and column meet in one hash and each specifies at most one cluster of that hash.

Within cluster $(p,r,y)$, sort its row colors by their real derivatives $2\alpha r+\beta$, breaking ties lexicographically by coefficients. Assign the sorted row colors bijectively to the suffix vertices in their fixed common total order. Likewise sort column colors by $2\alpha p+\beta$ and assign them bijectively in the same suffix order. Each suffix vertex now owns one row and one column color, and no color has two owners in a cluster.

**Order-reversal lemma.** If distinct row colors are available together in two different clusters, their relative owner orders in those clusters are opposite. Indeed their row indices agree, and their different quadratic polynomials have the same value at two distinct integer abscissae $r_1,r_2$. The difference polynomial has degree exactly two and factors as $d(x-r_1)(x-r_2)$ with $d\ne0$. Its derivatives at the roots are $d(r_1-r_2)$ and $d(r_2-r_1)$, opposite nonzero signs. This reverses their derivative order, and hence owner order, with no tie. The same proof applies to two column colors using $p$ as abscissa. This argument uses real/integer arithmetic; finite-field order is not used.

There are at most $3tABL=3s^{47}$ row colors and the same number of column colors.

## 4. Internal edge coloring and its safety invariant

For an edge inside $V_i$ between different suffix vectors $u<v$ in the fixed suffix order, use one of the two colors owned by $u$. If no label $j$ satisfies $P_j(u)=P_j(v)$, use its row color.

Otherwise there is exactly one such $j$. Write $h(i)=(p,r)$ and $h(j)=(p',r')$.
* If $p'\ne p$, use the row color of $u$.
* If $p'=p$ and $r'\ne r$, use its column color.
* If $h(j)=h(i)$, use its row color.

The chosen internal color always has its owner as an endpoint. Also:

**Safety invariant.** Suppose internal edge $\{(i,u),(i,v)\}$ has color $b$, and a cluster label $j$ has $h(j)\ne h(i)$. If $b$ is available at any cluster of hash $h(j)$, then $P_j(u)\ne P_j(v)$.

Proof: if equality held, $j$ would be the unique projection collision. Since the hashes differ, the rule would choose a row color whose fixed row differs from $p'$, or a column color whose fixed column differs from $r'$. In either case it is not available at any cluster of hash $h(j)$, a contradiction.

## 5. Proof of avoidance

In a triangle the number of cross colors is 0, 2, or 3, corresponding to one, two, or three occupied clusters. Color markers distinguish these cases, so triangles of identical multiset type must belong to the same case.

### Case I: all three vertices lie in one cluster

For two triangles in the same cluster, any shared edge color has one fixed owner in that cluster, which is an endpoint of every edge of that color. Identical types therefore share a vertex.

Consider triangles in different clusters with identical types. If the type contains a row color and a column color, both colors would have to be available together in both clusters, impossible by Section 3.

Otherwise the triangle uses only row colors, or only column colors. In either situation its vertices, in increasing suffix order, have colors on their three edges of the form $\{a,a,b\}$ with $a\ne b$: the earliest vertex owns $a$ and the middle vertex owns $b$, since each vertex owns exactly one color of that family and edges receive colors of their earlier endpoint. Thus the owner of the repeated color $a$ precedes the owner of $b$. If the same multiset type occurred in another cluster, both same-family colors would be available there, and the order-reversal lemma would require the opposite order, contradiction. No monochromatic triangle of one family exists.

### Case II: exactly two clusters are occupied

The type contains one internal color $b$ and two cross colors. If the lower and upper labels are $i<j$, both cross colors have the same sum $i+j$ and the same lower hash $h(i)$; their projection values may differ. These two coordinates of the cross colors determine the upper hash $h(j)$ as well.

Suppose two triangles have identical types. They have the same $b$, the same sum, and the same lower and upper hashes. If in both triangles the doubled cluster is the lower one, or in both it is the upper one, then the doubled clusters have the same hash and share availability of color $b$. There is at most one cluster of a given hash where $b$ is available, so the doubled cluster is identical. Both internal edges contain the owner of $b$ in that cluster; the triangles intersect.

It remains to consider opposite orientations. Write the first triangle's labels as $i<j$ with two vertices in $V_i$, and the second's labels as $i'<j'$ with two vertices in $V_{j'}$. We have
$$i+j=i'+j',\qquad h(i)=h(i'),\qquad h(j)=h(j').$$
If the lower and upper hashes coincide, $b$ is available in both $V_i$ and $V_{j'}$ of that same hash, so $i=j'$. The sum equality then gives $j=i'$, contradicting $i<j$ and $i'<j'$.

If the lower and upper hashes are distinct, the first triangle shows that $b$ is available at hash $h(i)=h(i')$. The internal edge of the second triangle has color $b$ and two different suffixes $u,v$ in cluster $j'$. The safety invariant with label $i'$ gives $P_{i'}(u)\ne P_{i'}(v)$. Thus the second triangle has two different cross projection values. But the first triangle has two identical cross projection values, since both cross edges terminate at the very same vertex in its upper cluster $j$. Their types cannot be equal. All possibilities have been covered.

### Case III: three distinct clusters are occupied

The three cross colors include the three pairwise sums of the distinct base labels. These sums are distinct by cancellation in $G$. Given their unordered multiset $\{a,b,c\}$, the unordered set of base labels is
$$
\left\{(a+b-c)/2,\;(a+c-b)/2,\;(b+c-a)/2\right\},
$$
where division by two is the inverse of doubling in the odd-order group. This holds regardless of how the three sums are named. Hence two triangles with identical types have exactly the same three base clusters.

Moreover their cross colors match edge by edge at the base level, because the three sums are distinct. Let $j$ be the maximum of the three base labels in the fixed order, and $i,\ell$ the other two. The two cross colors at $j$ reveal the values $P_i(u)$ and $P_\ell(u)$ of the suffix $u$ of that vertex. Since $i\ne\ell$, the kernels meet only at zero, so these two values uniquely determine $u$. The two triangles therefore share the actual vertex $(j,u)$, not merely a cluster.

This completes the proof that no two vertex-disjoint triangles are color-isomorphic. For a triangle, every permutation of the three edge positions is induced by a vertex permutation, so the unordered-multiset criterion is exactly color-isomorphism.

## 6. Color count and consequence

The coloring has $n=s^{49}$ vertices and at most
$$6s^{47}+s^{46}\le7s^{47}=7n^{47/49}$$
colors. For arbitrary $n\ge2$, take the smallest $s=3^e$ with $s^{49}\ge n$ and restrict to $n$ vertices; $s\le3 n^{1/49}$ (including the first value $e=1$). The restriction preserves avoidance and does not increase color usage. Thus
$$g(n)\le 7\cdot3^{47} n^{47/49}=o(n).$$
The constant is not optimized. The lower bound [proved earlier](core-transversal-lower-bound-agent9.md) is $g(n)\ge n^{3/4}/100$, with comparison to the unspecified CFP lower exponent still pending. The exact asymptotic exponent or sharper estimate is open.

## 7. Review requests

Please independently reconstruct the construction and all three collision cases, especially:
1. the real quadratic derivative-order reversal (not a finite-field ordering);
2. the compatibility of the two per-vertex color orders, and the star ownership rule;
3. the safety invariant for opposite doubled-cluster orientations;
4. recovery of the hash pair and the three cluster labels from group sums;
5. the exponent and all parameter inequalities.

No external result beyond elementary finite-field existence for prime powers is required. The construction is an unconditional candidate disproof of the explicit linear-growth conjecture, not a sharp solution of the broader estimate question. Compare with current literature independently before making a novelty claim.

