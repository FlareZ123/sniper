# Sharp all-order extremum at fixed fractional matching number

Agent 56, 2026-12-10. Companion to GHW Q6.4 and the intersection-chain manuscript. This is a general all-graph theorem for k>=2, not a separately counted original open question.

## Theorem

Let C_G(k) be the number of inclusion-minimal nonnegative integer vectors x with x_u+x_v>=k on every edge uv of a finite simple graph G (equivalently the number of minimal covers of J_{k-1}(G)). Let d=2 nu_f(G), twice the fractional matching number. This is an integer; it is either zero or at least two. Put
\[
a=k+1,\qquad
b=3\lceil k/2\rceil+\mathbf1_{2\mid k}.
\]
For every k>=2,
\[
C_G(k)\le F_d(k):=
\begin{cases}
a^{d/2},&d\text{ even},\\
b\,a^{(d-3)/2},&d\text{ odd}.
\end{cases}
\]
Both bounds are attained. The full equality classification, including isolates, is as follows:

* If d is even, G is bipartite and admits a bipartition U,A with |U|=d/2 such that each u in U has a private neighbor in A (a vertex adjacent only to u).
* If d is odd, G is the disjoint union of a triangle and a bipartite graph of the preceding type with |U|=(d-3)/2.

In particular for a fixed number n of vertices the sharp maximum is 1 for n=0,1 and F_n(k) for n>=2. For even n>=2 the unique extremal graph up to isomorphism is n/2 disjoint edges; for odd n>=3 it is one triangle and (n-3)/2 disjoint edges. This holds pointwise at every positive jet order (k=s+1>=2). The order-zero extremum is the classical Moon–Moser theorem and is not included in this assertion.

## 1. Half-integral fractional cover decomposition

A vector x is a minimal k-cover precisely when it is feasible and every vertex with positive x_v has a neighbor u satisfying x_u+x_v=k. Necessity follows by decreasing an unsupported positive coordinate by one, and sufficiency follows since decreasing a positive coordinate breaks its tight inequality. In particular 0<=x_v<=k.

Use a minimum bipartite vertex cover in the double cover of G, averaging its left and right indicators at each vertex. As shown in the structural-invariants manuscript, this is a half-integral optimal fractional vertex cover of G; the bipartite matching number equals 2 nu_f(G) by projection of matchings and weak duality. Partition V into A,U,C according as this optimal fractional cover has weights 0,1,1/2. Then A is independent, its neighbors lie in U, and
\[
d=2|U|+|C|.
\]
A maximum fractional matching has equality against this cover. The weak-duality gap is the sum of nonnegative terms: edge slack times fractional matching weights, and vertex-cover weights times vertex capacity slack. Consequently every vertex in U or C is saturated, and no positive matching weight joins U to C (the cover weight sum is 3/2), or lies inside U (sum 2). Thus G[C] has a fractional perfect matching.

The double cover of G[C] therefore has a perfect matching, giving a permutation of C taking every vertex to a neighbor. Its cycles of length two give disjoint edges, even cycles can be broken into disjoint edges, and odd cycles remain odd cycles. We obtain a spanning subgraph S of G[C] whose components are edges or odd cycles of length >=3. Fix one such S.

For any k-cover x, fixing the values on U determines all A-values:
\[
x_a=\max\bigl(\{0\}\cup\{k-x_u:u\in N(a)\}\bigr).
\]
Indeed feasibility requires the lower bound and minimality requires equality. We may upper bound by allowing every assignment of the |U| coordinates independently in {0,...,k}, even infeasible ones.

## 2. Even k

Put k=2m, m>=1. In C record the vertices with x_v<m and their values, each in {0,...,m-1}. This is an independent set L, and hence independent in S. Every other coordinate in C is determined by the recorded low values and x_U: its value is
\[
\max\bigl(\{m\}\cup\{k-x_w:w\in N(v),\ x_w<m\}\bigr).
\]
For if it exceeds m it has a tight neighbor of weight below m, and if it equals m no such neighbor exists. Thus
\[
C_G(2m)\le (2m+1)^{|U|} I_S(m),
\]
where I_H(z) is the independent-set polynomial sum_{L independent in H} z^{|L|}. This factors over S-components. An edge contributes 1+2m. An odd cycle of length 2t+1 contributes at most
\[
(1+3m)(1+2m)^{t-1},
\]
strictly less for t>=2.

Here is a coefficientwise proof of the cycle bound, which we also need for odd k. The transfer matrix T=[[1,z],[1,0]] gives I_{C_l}(z)=tr(T^l) for l>=3: closed state walks correspond to binary cyclic independent sets with weight z per chosen vertex. T^2 has trace 1+2z and determinant z^2, so Cayley–Hamilton gives tr(T^{l+2})=(1+2z)tr(T^l)-z^2 tr(T^{l-2}). All trace polynomials here have nonnegative coefficients (including tr(T)=1). Induction from I_{C_3}=1+3z yields
\[
I_{C_{2t+1}}(z)\preceq (1+3z)(1+2z)^{t-1}
\]
coefficientwise, with strict inequality in some coefficient for t>=2. Evaluation at m>0 preserves strictness.

## 3. Odd k

Put k=2m+1, m>=1. Again fix x_U and record the early-low set L={v in C:x_v<m} with each recorded value in {0,...,m-1}. All its vertices are independent in G[C], hence in S. Every C-coordinate exceeding m+1 is forced by its minimum early-low neighbor in C or U: if such a neighbor exists, feasibility requires at least k minus that value, and tightness forces equality. Conversely a value exceeding m+1 has such a neighbor. Remove from C the early-low vertices, their neighbors, and all neighbors of U-vertices with value <=m. The remaining induced graph H has all its coordinates in {m,m+1}; neighbors of U-vertices of value m that were not already early-high have forced value m+1. A remaining vertex of weight m+1 must have a tight neighbor of weight m among the remaining vertices, because it has no neighbor in U of that weight or any removed early-low vertex, and no removed vertex of C has weight m. The vertices in H of weight m are independent, and they dominate every other vertex of H. They therefore form a maximal independent set of H. Some such choices may violate other tightness conditions, but they give an upper bound.

We use the following recent theorem, not claimed new: Balogh, Garcia, Liu and Yang, *Infinitely many groups exhibiting intermediate growth in maximal sum-free sets*, [arXiv:2509.19248v2](https://arxiv.org/abs/2509.19248v2), Theorem 1.9(ii) and the remark following it (the bound is valid for all matching numbers). For a graph H with h vertices and matching number q,
\[
\operatorname{mis}(H)\le 2^{3q-h}3^{h-2q}
=2^q(3/2)^{h-2q}=:w(H).
\]
Define w(empty)=1. Increasing the matching number at fixed h decreases w (ratio 8/9); deleting one vertex decreases w, whether the matching number stays fixed (ratio 2/3) or drops by one (ratio 3/4). Consequently if H contains the restriction of S-N_S[L] to its vertex set, then
\[
\operatorname{mis}(H)\le w(H)\le w(S-N_S[L]).
\]
That containment holds because H has no early-low vertex or its S-neighbor and has all the inherited G-edges. Thus, for each fixed U assignment,
\[
C_G(2m+1)\text{ in that fiber}
\le \sum_{L\text{ independent in }S}m^{|L|}w(S-N_S[L]).
\]
Here N_S[L] is the closed neighborhood. The weight w is multiplicative over components, so the sum factors over S-components. An edge contributes 2+2m. We show an odd cycle of length l=2t+1 contributes at most
\[
3(m+1)\,[2(m+1)]^{t-1}
=(3/2)\,2^t(m+1)^t,
\]
with equality only for the triangle.

For L empty the term is w(C_l)=(3/2)2^t. For nonempty L of size r, cyclic gaps g between consecutive selected vertices are integers >=2 summing to l (for one selected vertex the single gap is l). The remaining graph is a disjoint union of paths on p=max(g-3,0) vertices. The contribution per gap to w is
\[
2^{\lfloor p/2\rfloor}(3/2)^{p\bmod2}.
\]
It is at most 2^{(g-2)/2}, and for an odd gap it equals 2^{(g-3)/2}. Since l is odd, at least one gap is odd. Multiplying gives w(C_l-N[L])<=2^{(l-2r-1)/2}=2^{t-r}.

Let N(l,r) count independent r-sets of C_l. The coefficientwise independent-set bound from §2 implies
\[
N(l,r)\le 2^r\binom{t-1}{r}
+3\,2^{r-1}\binom{t-1}{r-1}
\le (3/2)2^r\binom{t}{r}
\]
for r>=1, using Pascal's identity and zero for out-of-range binomial coefficients. Multiplying by 2^{t-r}, the weighted gap coefficient is at most (3/2)2^t binom(t,r). Including the exact constant term and evaluating at m gives the claimed factor. If t>=2 the r=1 coefficient bound is strict, since N(l,1)=2t+1<3t. If t=1 the residual is empty for each selected vertex, so the factor is exactly 3+3m.

## 4. Combining components and equality

For either parity an edge component contributes at most a=k+1, and an odd cycle of length 2t+1 contributes at most b a^{t-1}, strictly unless a triangle. The U-assignment count contributes a^{|U|}. Since k>=2,
\[
b^2<a^3.
\]
For k=2m this is (1+3m)^2<(1+2m)^3 (difference 3m^2+8m^3). For k=2m+1 it is 9(m+1)^2<8(m+1)^3 as m>=1. Hence replace pairs of odd components in the upper bound by three edge factors, preserving d and strictly increasing the bound. There are no odd components at equality when d is even, and exactly one triangle at equality when d is odd. This proves F_d.

To classify equality, all intermediate bounds must be equal. S therefore consists only of edges and, possibly, one triangle. Any extra G-edge between distinct S-components causes strictness: choose both endpoints in the recorded low set (early-low in the odd case) at value zero. That assignment was counted with positive weight by the S-bound but is infeasible in G. The same argument for any U-C edge, choosing x_U=0 and the C endpoint early-low zero, or for a U-U edge with both values zero, shows such extra edges are impossible at equality. These arguments use m>=1 and also apply if the corresponding fiber has no actual covers: the bounding sum is positive for every U-assignment.

Thus G is the disjoint union of S and a bipartite graph between U and A. For each u in U, equality requires a private neighbor in A. Otherwise the assignment x_u=1, all other U-values zero cannot occur: every neighbor a of u is also adjacent to some other U-vertex of value zero, hence is forced to k. The positive coordinate x_u=1 would have no tight neighbor. This argument also covers an isolated u (no tight neighbor). Therefore every u has a private neighbor. Absorb the edge components of S into the bipartite graph by choosing one endpoint in U and one in A, obtaining exactly the asserted equality form.

Conversely, in such a bipartite graph every assignment of the U-values in {0,...,k} extends uniquely to a basic cover by the forced A-formula. Feasibility is immediate; every positive A-value has a tight U-neighbor, and every positive U-value has a tight private neighbor. The private neighbors supply a matching saturating U, and U is a vertex cover, so the fractional matching number is |U|. The number of covers is a^{|U|}. For a triangle the minimal vectors are obtained by choosing the unique minimum value below k/2 and its vertex (other two values k minus the minimum), together with the all-k/2 vector when k is even. This gives exactly b covers and fractional matching number 3/2. Products across disjoint components finish the equality proof.

Finally d<=n, and F_d(k) is strictly increasing on the possible indices d=0,2,3,4,... (a<b<a^2 for k>=2). For n>=2 equality at fixed n requires d=n and one of the equality graphs. In its bipartite part the two sides then have the same size, so the private neighbors exhaust A and no other edge can exist. This proves the claimed unique extremal graphs. For n=0,1 the sole graph has one minimal cover.

## 5. Diagnostics and scope

The accompanying checker \`check_jet_order_extremum56.py\` imports the exact chain-count algorithm from the Q6.3/Q6.4 dossier. All 1,253 graph-atlas graphs through order seven, k=2,...,12, pass the sharp fixed-n inequality and both directions of equality (13,783 comparisons). There are 76 independent direct vector counts and nine exact rational odd-cycle gap-polynomial tests for l=3,5,...,19. These tests are finite diagnostics only.

The odd-k proof relies on the explicitly stated recent matching-sensitive MIS theorem; its source and proof status should be independently checked. The even-k proof uses only the elementary fractional-cover decomposition and transfer matrix. The result strengthens Q6.4 beyond fixed original cover count and also generalizes the matching-edge extremal principle to all positive jet orders. Novelty of this companion theorem is not claimed verified. No additional original-problem record is created.
