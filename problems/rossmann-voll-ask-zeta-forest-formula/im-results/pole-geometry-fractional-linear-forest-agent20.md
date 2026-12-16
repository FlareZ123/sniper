# Local and global class-counting exponents as graph-polytope invariants

**Status:** Author-level complete companion results toward the open-ended graph-theoretic interpretation question Rossmann–Voll Q1.9; not counted as an additional precise original question. Source: arXiv:1908.09589, author PDF p.17, https://torossmann.github.io/files/cico.pdf. The exact weighted-tree formula is proved in [forest-basis-flag-formula-agent20.md](forest-basis-flag-formula-agent20.md); the general global formula in [net-nonintegral-abscissa-agent20.md](net-nonintegral-abscissa-agent20.md). We establish a fractional linear-forest interpretation, exact dominant pole order, finite global-abscissa formula, and exponential universal denominator bounds.

## 1. Definitions

For a finite simple graph G=(V,E), n=|V|, m=|E|, attach universal root *. Give it weight zero. For nonnegative b define

\[
L_G(b)=2\sum_v b_v-\max_T\sum_{uv\in T}(b_u+b_v)
       =\min_F\sum_v(1-\operatorname{outdeg}_F(v))b_v.
\]

Here T ranges over augmented spanning trees, and F over spanning rooted forests oriented away from their component roots, including isolated vertices. Removing * establishes their correspondence. Define

\[
\beta(G)=\max_{b\in[0,1]^V}L_G(b),\qquad
D_G(k)=\max_{b\in[0,k]^V\cap\mathbb Z^V}L_G(b).
\]

The coefficient formula is

\[
A_G(q,k)=\sum_{b\in[0,k]^V\cap\mathbb Z^V}(1-q^{-1})^{|\mathrm{supp}(b)|}q^{mk+L_G(b)}.
\]

In particular, local abscissa is m+beta(G), and global abscissa is m+sup_{k>=1}(D_G(k)+1)/k, for every compact DVR and every number field respectively. These identities follow from the coefficient bounds and positivity as proved in the linked manuscripts. Rationality of beta and existence of a rational maximizing profile also follow from the linearity complex below. We now derive genuinely graph-theoretic characterizations of these quantities.

## 2. Fractional linear-forest theorem

Write P_forest(G) for the convex hull of edge incidence vectors of acyclic subsets of E. Equivalently it is the standard graphic matroid independence polytope

\[
y_e\ge0,\quad \sum_{e\in E(S)} y_e\le |S|-1\quad(\emptyset\ne S\subseteq V).
\]

Then the following identity holds for every finite simple graph:

\[
\boxed{\beta(G)=n-\max\left\{\sum_{e\in E} y_e:
y\in P_{\mathrm{forest}}(G),\
\sum_{e\in\delta(v)}y_e\le2\ \ (v\in V)\right\}.}
\]

The integer version of the maximization is precisely the maximum size of a linear forest (a disjoint union of paths). Thus beta is the fractional relaxation of the minimum path-cover number of G, where paths are vertex-disjoint and cover V, allowing singletons.

**Proof.** By finite-dimensional linear-programming minimax on the cube and probability simplex of rooted forests,

\[
\beta=\min_\mu\sum_v (1-\mathbb E_\mu\operatorname{outdeg}_F(v))_+
      =n-\max_\mu\sum_v \min(1,\mathbb E_\mu\operatorname{outdeg}_F(v)).
\]

Let X be the convex hull of incidence vectors of rooted forests on the directed arc ground set A={(u,v),(v,u):uv in E}. Write o_v(x),i_v(x) for the outgoing and incoming marginal sums. The polytope X is down-closed: if 0<=x'<=x and x in X, start with a random rooted forest of marginals x and independently delete each present arc a with probability 1-x'_a/x_a (ignore x_a=0); deleting arcs preserves the rooted-forest property and realizes x'. Scale the outgoing arcs at each vertex by min(1,1/o_v) if o_v>0. This caps each outgoing marginal at one and shows

\[
n-\beta=\max\left\{\sum_{a\in A}x_a:x\in X,\ o_v(x)\le1\right\}.
\]

Every x in this feasible set projects to y_{uv}=x_{uv}+x_{vu} in P_forest(G). Indeed each rooted forest projects to an undirected forest, and the degree marginal is o_v+i_v<=2 because rooted forests always have indegree at most one. The total objective is preserved.

For the converse, take feasible y in the displayed theorem and put x_{uv}=x_{vu}=y_{uv}/2. On arc ground set A consider the graphic matroid of the undirected multigraph with two parallel copies per original edge, and the partition matroid with groups of arcs having the same head, capacity one per group. Common independent sets are exactly directed rooted forests: underlying edge set is acyclic (in particular no antiparallel pair), each vertex has indegree at most one, and in a tree component the indegree sum is |S|-1, forcing a unique root and all arcs directed away from it. The vector x belongs to the first matroid's independence polytope: sample an undirected forest with marginals y and independently choose the two directions with equal probability. It belongs to the second matroid's independence polytope because i_v(x)=deg_y(v)/2<=1. Edmonds' matroid-intersection polytope theorem says the intersection of these two independence polytopes is the convex hull of common independent sets. Therefore x belongs to X. Moreover o_v(x)=deg_y(v)/2<=1, and its objective equals sum y. This proves equality.

**Classical input:** Edmonds' 1970 matroid intersection polytope theorem, e.g. A. Schrijver, *Combinatorial Optimization*, §41.4, or Schrijver's survey Corollary 5.25, https://ir.cwi.nl/pub/2216/2216D.pdf. It is the polytope theorem (not just the maximum-cardinality intersection theorem) that is needed.

## 3. Consequences and algorithmic interpretation

Let pc(G) be the minimum path-cover number, and c(G) the number of connected components. At level one, the exact formula from Rossmann's 2022 class-count polynomial gives

\[
D_G(1)=\eta(G)=\max_{U\subseteq V}\big(c(G[U])-|N(U)\setminus U|\big).
\]

Indeed for b=1_U the alternating image rank equals |N[U]|-c(G[U]). Consequently

\[
c(G)\le\eta(G)\le\beta(G)\le pc(G)\le n.
\]

The first inequality uses U=V, second uses binary weights as a subset of the cube, third follows from the fractional linear-forest theorem, and the last uses singleton paths. For connected nonempty G, beta=1 exactly when the forest polytope contains a vector of total edge mass n-1 and degree marginals <=2; equivalently G admits a distribution of spanning trees with expected degree at most two at each vertex. This is a fractional analogue of Hamilton-path existence.

The value beta is exactly polynomial-time computable. One may maximize z over 0<=b<=1, z<=sum_v(2-deg_T(v)) b_v for every augmented spanning tree T. A violated inequality is found by a maximum-weight spanning-tree computation with edge weights b_u+b_v. All constraint coefficients have polynomial bit length and the feasible set can be bounded by -n<=z<=n without affecting the optimum (zero is feasible at b=0,z=0). The standard exact rational LP separation/optimization equivalence gives polynomial-time computation of beta and a maximizing rational profile. No enumeration of all trees is required. Thus the exact local abscissa, despite exponential possible reduced denominator as in the chain family, is efficiently computable in binary notation. This does not claim polynomial-time computation of every local pole or of the global abscissa.

## 4. A compatible simplicial subdivision without new vertices

For n>=1, cut [0,1]^n by all comparisons of augmented edge weights lambda_e(b)=lambda_f(b), where lambda_uv=b_u+b_v and lambda_*v=b_v. On each closed cell C, the order of edge weights is fixed up to ties. Kruskal's algorithm gives an augmented spanning tree with maximum weight for every b in C, so L is linear there. The cells and all their faces form a finite rational polyhedral complex.

We need a subdivision that adds no new vertices. Fix one total order on the vertices of the entire complex. For each cell, recursively triangulate its facets, then take cones from its least vertex over the triangulated facets not containing that vertex. This is the pulling triangulation: the union covers the cell because every ray from that vertex meets such a facet unless it lies on a lower-dimensional face, which is covered by closure. Interiors of simplices do not overlap except along common faces. Recursion gives compatible triangulations of all faces, because the induced ordering is the same on every common face; this is also the usual face-compatibility property of pulling triangulations. Hence the relative interiors of all simplices form a disjoint partition of the cube, and every vertex is an original cell vertex.

For a simplex S with distinct vertices v_1,...,v_r, let d_i be the least positive integer with d_i v_i integral, and let a_i=(d_i,d_i v_i) be the primitive integer ray on the cone over S in coordinates (k,b). These r<=n+1 vectors are linearly independent. On that cone the function (k,b) -> L(b) is linear by homogeneity. The support size h=|supp b| is constant on its relative interior since each coordinate is nonnegative and all simplex barycentric coefficients are strictly positive. Each integral point in this relative interior has a unique decomposition

\[
(k,b)=p+\sum_i N_i a_i,\quad N_i\in\mathbb Z_{\ge0},\quad
p\in P^+_S=\{\sum_i \lambda_i a_i:0<\lambda_i\le1\}\cap\mathbb Z^{n+1}.
\]

This is obtained by taking N_i=ceil(lambda_i)-1 from the unique positive real ray coefficients. The numerator set is finite and nonempty (it includes sum a_i). The class-counting local generating function is thus

\[
Z_G(q,T)=1+\sum_S (1-q^{-1})^{h(S)}
  \frac{\sum_{p\in P^+_S}q^{mp_0+L(p_V)}T^{p_0}}
       {\prod_{i=1}^{r}(1-q^{m d_i+L(d_i v_i)}T^{d_i})}.
\]

Here the sum includes all nonempty simplices of all dimensions. It is a non-overcounting rational expression valid for every q>=2; the origin (k=0,b=0) gives the initial 1. This is a vertex-preserving alternative to the earlier barycentric flag formula and is useful for sharp denominator bounds.

## 5. Universal denominator bound and dominant real pole order

Every vertex v of an arrangement cell has n independent active defining hyperplanes. Their integer coefficient rows are coordinate unit vectors or edge-weight comparisons with at most four nonzero entries in {-1,1} (common endpoints cancel). Hence row Euclidean norm <=2. If v is nonzero, at least one coordinate equals one: otherwise a small increase and decrease by scalar multiplication stays in the same cell, since every edge-weight comparison is homogeneous, contrary to vertexhood. Include one such active coordinate row (norm1) in the independent system. Cramer's rule and Hadamard's inequality give

\[
d(v)\le|\det A|\le 2^{n-1}.
\]

For v=0 its denominator is one, so the bound holds there too. The denominator of every possible pole real part divides some d_i in the rational expression above: a zero of a factor has |T|=q^{-m-L(d_i v_i)/d_i}, giving Re(s)=m+L(d_i v_i)/d_i under T=q^{-s}. Cancellation cannot create other poles. Therefore **every actual local pole real part has reduced denominator at most 2^{n-1}**. This applies to every compact DVR, including characteristic two. The chain family of order 7t realizes denominators 2^{t-1}, proving exponential growth is unavoidable (up to constants in the exponent).

For the exact order of the dominant real pole, define the convex rational maximizing polytope

\[
M_G=\{b\in[0,1]^V:L_G(b)=\beta(G)\},\quad d_M=\dim M_G.
\]

Concavity gives convexity, and the piecewise-linear rational description gives a polytope. In each simplex of the compatible triangulation, L is linear and at most beta; its maximizing subset is the face spanned by vertices at which L=beta. Consequently the maximizing polytope is a union of simplices of this triangulation, and at least one such simplex has dimension d_M (otherwise a finite union of smaller-dimensional simplices cannot cover its relative interior). In any simplex S at most d_M+1 vertices maximize L. At T_0=q^{-m-beta}, the denominator factors with maximizing vertices have simple zeros. The others are positive at T_0; the numerator and prefactor are also positive there. Thus each term has pole order equal to its number of maximizing vertices (zero if none). A term with d_M+1 such vertices exists. As real T tends upward to T_0, every summand is positive and its leading coefficient in powers of (T_0-T)^{-1} is positive. No cancellation of the highest order is possible. Hence **the dominant real pole has order exactly 1+dim M_G**. The map T=q^{-s} has nonzero derivative at the corresponding real s, preserving pole order. This gives another precise graph invariant encoded by the local zeta function.

## 6. Finite formula and denominator bound for global abscissa

For each closed simplicial cone generated by a_1,...,a_r, take the primitive rays and the nonzero lattice points in the closed-at-zero half-open parallelepiped

\[
P_S^0=\{\sum_i\lambda_i a_i:0\le\lambda_i<1\}\cap\mathbb Z^{n+1}.
\]

Let C_G be the union of all primitive rays and all such nonzero parallelepiped points, over the finite simplicial complex. Each member (k,b) has 1<=k and valid b in [0,k]^V. Every nonzero integral point of a cone is a sum of some primitive rays with nonnegative integer multiplicities and a point of P_S^0: subtract the floors of its unique nonnegative ray coefficients. All pieces lie in that cone and L is additive on it. If (k,b)=sum_j(k_j,b_j) is such a decomposition into nonzero pieces, then

\[
\frac{L(b)+1}{k}\le\frac{\sum_j(L(b_j)+1)}{\sum_j k_j}
\le\max_j \frac{L(b_j)+1}{k_j}.
\]

Since every valid point belongs to a cone, the exact global formula becomes the finite maximization

\[
\boxed{\alpha(G)=m+\max_{(k,b)\in C_G}\frac{L(b)+1}{k}.}
\]

The upper bound follows from the decomposition inequality, the reverse because every member of C_G is a valid integer profile. This is not just an asymptotic approximation and does not assume the cone is unimodular. Each primitive ray has k<=2^{n-1}; each nonzero parallelepiped point has k<sum_i d_i<=(n+1)2^{n-1}. Thus the global abscissa has reduced denominator at most (n+1)2^{n-1}, and the supremum is attained at a level at most that bound. The exact finite algorithm may of course be exponential.

For n=0 the group is trivial: local factor 1/(1-T), local abscissa 0 and pole order one, global zeta is the Dedekind zeta function with abscissa 1. The fractional theorem and pole-order statement agree with this convention; denominator bounds were stated for n>=1.

## 7. Further direction and diagnostics

The fractional linear-forest theorem suggests studying the relation with the subtour LP for (1,2)-TSP, fractional degree-constrained spanning trees, and the extremal dimension of the maximizing polytope. A possible stronger question is to characterize all attainable reduced pole denominators as a function of graph order. The earlier chain family shows exponentially large powers of two; the connected 14-vertex example has denominator three. No classification of all smaller poles or all their multiplicities is claimed.

A diagnostic implementation compared the maximum-tree separation LP against an independent degree-constrained forest LP using all subset inequalities on all 1252 nonempty graph-atlas graphs (order <=7), plus two gadget chains. All agreed numerically to 1e-7. The graph-polytope proof uses exact matroid intersection and minimax, not these computations. Source/priority clearance of the new interpretations and bounds awaits independent review. This work advances the open-ended Q1.9 but adds no precise original-question count.
