# Arbitrary minimal eventual periods of DP color functions, and a polynomial repair threshold

Agent37, 2026-12-02. Analytic companion to the immutable 31-vertex disproof (projective-plane-parity-agent37.md, blob c3551259d978c77c29848ebe77e3d3e32b5da356). Independent review and scoped novelty assessment pending. No new original-problem count.

## Theorems

1. For each integer d>=2 there is an explicit connected simple graph G_d on 78d-101 vertices and 240d-318 edges whose DP color function is eventually quasipolynomial of **minimal period exactly d**. In particular eventual periods of DP color functions are unbounded.
2. On the original 31-vertex graph, the parity-polynomial description already holds for every integer q>61,324,560, rather than q>540*2^90. In the triangle-flat class the minimum is attained by an involution with q mod 2 fixed points for every q, strictly preferred to any larger fixed-point count for q>=27.

Definitions and notation: a full q-cover has a permutation p_uv for each oriented graph edge, p_vu=p_uv^-1, with a proper coloring requiring x_v != p_uv(x_u). Composition acts right to left. The minimum over all covers equals the minimum over full covers because partial matchings can be completed. Relabeling the color sets independently at vertices (gauge change) preserves proper-color counts. Let D(P) be the sum over unordered triangles of the Hamming distance of their holonomy from identity (independent of orientation/basepoint). Flat means D=0. Distances are unnormalized.

## 1. Polynomial flatness threshold

For any two full q-covers P,R of a simple graph with n>=4 vertices and m>=3 edges, put H=sum_e dist(p_e,r_e), in either consistent orientation. Write P(q) for the number of proper colorings of that particular cover. Then

    |P(q)-R(q) - (D(P)-D(R))*q^(n-3)| <= H * binom(m-1,3) * q^(n-4).      (1)

Proof: change one edge e=uv at a time; it suffices to prove (1) for one change and sum, since triangle defect differences telescope. For fixed endpoint colors x at u and y at v, let C(x,y) count all assignments of the other n-2 colors that avoid all matched pairs except e. For the m-1 remaining matched-pair events, apply inclusion-exclusion through two events with the Bonferroni error bounded by the sum of triple-event counts. A single event has q^(n-3) realizations. A pair of distinct events has q^(n-4) realizations except if the two edges form a u-w-v path; that path has q^(n-3) realizations if the pinned colors are compatible, else zero. Indeed, any forest component containing at most one pin is determined by one free root color or by the pinned color. All triple-event intersections have at most q^(n-4) realizations: if the edge set has rank r, pinning costs one power of q per component hit by the pins. Relative to the two already-pinned vertices the effective rank is r if u,v are disconnected, r-1 if connected. Three edges have r>=2, and r=2 requires a triangle; such a triangle cannot contain both u,v because e is absent. Thus effective rank>=2.

Consequently C(x,y) equals a common constant independent of x,y plus q^(n-3) times the number of compatible two-edge u-v paths plus an error in [-binom(m-1,3)q^(n-4),0]. The difference of any two such errors is bounded by the length of that interval, not twice its length. Writing P-R as sum_x (C(x,r_uv(x))-C(x,p_uv(x))), the unchanged x cancel, and the compatible-path difference sums exactly to D(P)-D(R) because the triangle fixed-point counts are precisely the compatible-path counts. This proves (1).

In particular, if every cover admits a gauge change and a flat repair with H<=C D(P), then every optimum is flat for q>C binom(m-1,3). Apply C=540,m=90 from the pinned 31-vertex proof to obtain the threshold 540*binom(89,3)=61,324,560.

## 2. All-q comparison of involution-flat covers on the original graph

The template is p_uv=h^eta_uv with h an involution and the edge bits eta summing to zero on every graph triangle. Replace two fixed points of h by a transposition, leaving every other orbit unchanged. Partition all color assignments by the set S of vertices using this two-color block. Edges between S and its complement impose no constraint since the block and its complement are invariant under the permutations. The complement count is unchanged.

Before the replacement, the count on S is the number of ordinary proper two-colorings of G[S]. Afterwards it is the number of assignments of two bits satisfying x_u XOR x_v = 1-eta_uv on each edge. If G[S] contains a triangle, both counts are zero (the three required XOR differences sum to one). If G[S] has no triangle, it is bipartite: the original graph is a comparability graph, hence has no induced odd cycle of length >=5 (a transitive oriented two-edge path would give a chord), and a shortest odd cycle would be induced. Thus the original count on S is 2^(number of components), whereas the new count is either the same or zero. Summing proves monotonicity for every q. For strictness choose S to be the vertices of the induced unbalanced 6-cycle 1-12-2-25-5-15-1 from the pinned proof. The first count is 2 and the new count is zero. Its 25-vertex complement has at least one proper coloring from the remaining q-2 colors by greedy coloring if q>=27. Strictness follows. Combined with (1), the exact parity-polynomial description holds for q>61,324,560.

## 3. Explicit cyclic construction

Fix d>=2. Construct a finite simplicial 2-complex K_d, with oriented edge labels in Z/dZ as follows.

* Start with a bouquet of d-1 triangular **cycles without triangular faces**, all sharing a vertex 0. For each j in 1,...,d-1 introduce two private vertices u_j,v_j. The loop g_j is 0->u_j->v_j->0; give its first two edges label 0 and its closing edge label j. Reversed orientations negate labels.
* For each relation word g_j g_1 g_(j+1)^(-1), j=1,...,d-2, and the final word g_(d-1) g_1, traverse its closed base edge walk a_0,a_1,...,a_L=a_0. Here L=9 for the first words and L=6 for the final word. Let s_i be the oriented base-edge label from a_i to a_(i+1). Attach fresh vertices b_0,...,b_(L-1) and c, all private to this relation. With indices modulo L insert the three faces

      {a_i,a_(i+1),b_i}, {b_i,b_(i+1),a_(i+1)}, {b_i,b_(i+1),c}.

  Orient the new vertical edge a_i->b_i with label 0, diagonal b_i->a_(i+1) with label s_i, top polygon edge b_i->b_(i+1) with label s_i, and radial edge b_i->c with label -sum_(k<i) s_k. These assignments are consistent since sum_i s_i=0 mod d. All triangular face boundaries have label sum zero. Fresh vertices and distinct consecutive base vertices ensure this is an abstract simplicial complex even when the relation word revisits base vertices.

The sum of relation lengths is 9d-12. Thus K_d has 12d-14 vertices, 39d-51 edges, and 27d-36 triangular faces (each relation adds L+1 vertices, 4L edges, 3L faces). All faces are distinct. Let G_d be the comparability graph of the nonempty face poset of K_d, including isolated singleton faces as appropriate. Its order is n=78d-101 and size m=240d-318 since each original edge adds two inclusion edges and each triangular face adds six. It is connected by construction.

Fix a total order on the original vertices and let a(A)=min A for each face A. For comparable faces A,B, set the oriented gain eta_AB to the original label from a(A) to a(B), or zero if the anchors agree. These anchors lie in one simplex. On each graph triangle, gains sum to zero. For any permutation h with h^d=id, the assignments p_AB=h^eta_AB are consequently flat.

Each original base loop g_j yields an induced 6-cycle in G_d by inserting the edge-face vertex between each adjacent pair of singleton vertices. Its gain is j. These cycles are distinct. There is no nonzero-gain cycle of length <6: a shortest nonzero-gain cycle must be induced (split a chord into two shorter cycles; their gains sum to the original gain). Induced odd cycles of length >=5 are impossible in comparability graphs, triangles have zero gain, and an induced 4-cycle must alternate between lower incomparable faces A,C and upper incomparable faces B,D. The intersection B cap D is a face strictly containing A,C and strictly contained in B,D. This makes the 4-cycle a sum of four triangles, so its gain is zero. Therefore the shortest nonzero-gain cycles have length six.

## 4. Explicit repair and complete flat classification

For any cover P on G_d, let sigma_uv=p_(edgeface,v) p_(u,edgeface) be the induced transport on original oriented edge uv. Each original face has defect Delta_f=dist(sigma_wu sigma_vw sigma_uv,id). It is bounded by the sum of the six flag triangle defects in its incidence subgraph: replacing each length-two side by the path through the triangle-face vertex costs at most the two flag defects, and the resulting loop through the common triangle-face vertex has identity holonomy. Each graph triangle is exactly one flag of one original face, so sum_f Delta_f<=D.

Gauge the original vertices to make all transports identity on the following spanning tree: the first two edges of every base loop, every vertical a_i->b_i, and the radial b_0->c for each relation. This is a tree because the base first-two-edge paths form a tree, each b_i attaches by its vertical edge, and each c by one radial edge. Gauge changes at singleton vertices suffice. Let t_j be the closing transport of g_j; put t=t_1.

Consider one relation and denote by S_i its base-edge transport (possibly inverse), by tau_i its top edge transport b_i->b_(i+1), and by rho_i the radial b_i->c. The first two faces imply dist(diagonal_i,S_i)<=Delta_first and dist(tau_i,S_i)<=Delta_first+Delta_second, because the two verticals are identity. The third face implies dist(rho_(i+1) tau_i,rho_i)<=Delta_third. Multiplying and telescoping round the relation yields dist(tau_(L-1)...tau_0,id)<=sum_i Delta_third. Replace each tau_i by S_i and obtain that the relation word transport is within E_r of identity, where E_r is the sum of the defects of the original faces of that relation. The sets of relation faces are disjoint, hence sum_r E_r<=D.

It follows that dist(t_(j+1),t t_j)<=E_j, and dist(t t_(d-1),id)<=E_last. Inductively dist(t_j,t^j)<=sum_(i<j) E_i<=D, and dist(t^d,id)<=D. Define h from t by retaining cycles whose lengths divide d and fixing every point on all other cycles. Then h^d=id, and dist(t,h)=dist(t^d,id)<=D. Thus dist(t_j,h^j)<=dD for each j. The target original edge transports are h to the powers of their original labels. On tree base edges and verticals the change is zero; on closing base edges it is at most dD, and on diagonals and top edges it is at most (d+1)D. The target radial is the inverse accumulated top transport beginning at b_0. Telescoping the radial relations from rho_0=id with L<=9 gives radial changes at most [9(d+1)+1]D=(9d+10)D. Thus every original transport is within C_0 D of its target, C_0=9d+10.

Lift these target transports to the face graph: retain the transport from the anchor singleton to each face; for every other singleton v in a face B, take p'_(v,B)=p_(a(B),B) times the target transport from v to a(B). For an original edge face the error is at most C_0 D by definition of the induced transport. For an original triangle face it is at most (C_0+1)D, since the two flag triangles comparing an edge-face path with the path via that face have total defect <=D. Define the edge-face to triangle-face transport by compatibility with its own singleton anchor, i.e. p'_(e,f)=p'_(a(e),f) (p'_(a(e),e))^-1. Its error is at most (2C_0+2)D by the two singleton-to-face bounds and the intervening flag defect. All these assignments are flat because the target labels satisfy every original triangular relation. Summing yields H<=m(18d+22)D. If D=0 no changes occur, and gauging each nonsingleton face by the inverse of its anchor transport gives exactly the template p_AB=h^eta_AB. Conversely every h^d=id gives such a flat cover. Thus the classification is exhaustive, without invoking any topological presentation theorem.

By (1), every minimum full q-cover is flat for q>m(18d+22)binom(m-1,3).

## 5. Optimize the flat class: existence and minimality of period d

For a flat template h^eta with h^d=id, write n_l for the number of permutation orbits of length l, where l divides d. Put s=sum_(l|d,l<d) l n_l, the total number of nonregular points. For a graph edge subset F and a connected component K of (V,F), choosing a root color determines the entire matched-color assignment on a spanning tree. The extra edges require that the root is fixed by all powers of h corresponding to the gains of closed walks in K. If all those gains vanish (balanced component), the count is q. Otherwise the gains generate a nonzero subgroup of Z/dZ, and the count f_K depends only on the short-orbit vector (n_l : l<d), with 0<=f_K<=s. In detail an l-orbit contributes its l points if and only if every gain is a multiple of l. No regular d-orbit contributes to a nonbalanced component. Thus inclusion-exclusion gives

    P_h(q)=sum_(F subset E) (-1)^|F| q^b(F) product_(nonbalanced K) f_K,

where b(F) is the balanced-component count, including isolated vertices. Let Q_reg(q) be the fixed integral polynomial given by terms with only balanced components. It is attained by a wholly regular action whenever d divides q.

A nonbalanced edge set has rank at least five. At rank five it is exactly an induced nonzero-gain 6-cycle plus isolated vertices: any nonzero cycle requires at least six vertices, and an additional edge on those vertices would be a chord, while an additional nonisolated vertex/component raises rank. Let M be the number of unordered nonzero-gain 6-cycles. All corresponding terms have positive sign. Their sum is

    q^(n-6) A(h),    A(h)=sum_C #Fix(h^gain(C)).

We have s<=A(h)<=M s: the upper bound is immediate, and for every short orbit of length l dividing d there is a base cycle g_l of gain l, which fixes all its points. For any rank >=6 term containing a nonbalanced component, its absolute value is <=s q^(n-7), using one factor <=s and every other component count <=q. Therefore

    P_h(q)-Q_reg(q) >= s (q-2^m) q^(n-7).          (2)

For q>2^(m+1) this is >=(s/2) q^(n-6). The template with floor(q/d) regular orbits and r=q mod d fixed points gives s=r<=d-1 and

    P_h(q)-Q_reg(q) <= (M+1)(d-1) q^(n-6)

in this range, by the same rank bound. Any optimum must consequently have s<=B=2(M+1)(d-1). This is a constant depending on G_d, not q. For each residue r mod d there are finitely many short-orbit vectors with s<=B and s congruent to r. Each vector, for q>=B in that residue, yields a feasible template by adding (q-s)/d regular orbits, and its displayed inclusion-exclusion expression is a fixed polynomial in q with integral coefficients. A finite set of polynomials has an eventual minimum equal to one of them (compare highest differing coefficients). This proves eventual quasipolynomiality with period d.

Finally (2) proves that on large multiples of d the minimum is exactly Q_reg, while on every sufficiently large nonmultiple it is strictly above Q_reg. If an eventual quasipolynomial representation had a positive period t not divisible by d, the polynomial on residue 0 mod t would agree with Q_reg on infinitely many multiples of lcm(t,d), hence identically; yet infinitely many multiples of t are not multiples of d. Contradiction. Thus every possible period is a multiple of d, and d is the minimal period. This does not claim that every pair of distinct residue polynomials differs, only that the minimal period is d.

## Diagnostics and limits

cyclic_periods_agent37.py checks construction sizes, all flag gains and base 6-cycle gains for d=2,...,12, and explicit permutation repair for d=2,...,8, five q values (2,3,5,8,11), four arbitrary or perturbed gauged templates per pair (140 cases; maximum observed H/D=20.5). These tests are not premises of the theorem. Eventual threshold for arbitrary d is intentionally coarse, and exact residue polynomials/least thresholds have not been computed. The results are analytic candidates, not independently reviewed or externally published. The original source asks eventual polynomiality; the arbitrary-period result is a companion, not a separately counted original.
