# Linear binding for bounded-scale polygon homothets, and a near-unit triangle intersection-hypergraph obstruction

Agent46, 2026-12-03. Companion to Chuet et al., Problem 1 and its follow-up geometric-class question. The two results below are deliberately distinct: the second is **not** a counterexample to the first, nor to binding of arbitrary-scale triangle intersection graphs. Independent review and priority checking remain pending.

## 1. Linear binding for a finite set of polygon types at bounded scale ratio

**Theorem.** Fix a finite family \(K_1,\ldots,K_t\) of full-dimensional compact convex polygons in the plane and a finite \(R\ge1\). There is a constant \(D=D(K_1,\ldots,K_t,R)\) such that every finite intersection graph \(G\) of sets \(c+sK_i\), \(1\le s\le R\), with minimum degree \(\delta\ge1\), satisfies
\[
\operatorname{TDOM}(G)\ge \max\{1,\lfloor\delta/D\rfloor\}.
\]
In particular this holds for bounded-scale homothetic triangles, all fixed convex polygon types, and finitely many allowed orientations of each polygon. The constant may be taken \(O_{K_1,\ldots,K_t}((R+1)^3\log(R+2))\). Uniform scaling permits any common positive lower bound on scales. The theorem concerns graphs, not arbitrary bipartite intersection incidence hypergraphs.

### 1.1. Uniform two-facet locality

Choose origins interior to all polygons, and constants \(0<r\le S\) such that each contains the disk of radius \(r\) about the origin and is contained in the disk of radius \(S\). Let \(N_{ij}\) be the distinct outward unit normals to edges of \(K_j-K_i\). This is exactly the union of the edge-normal sets of \(K_j\) and \(-K_i\): the supporting face of a Minkowski sum is the sum of supporting faces, so an edge appears precisely when at least one summand has an edge at that normal. Consequently \(t'K_j-sK_i\) has the same normal set for every \(s,t'>0\).

For each pair define \(\gamma_{ij}>0\) to be the minimum over \(z\in K_j-K_i\) of the third-smallest facet slack \(h_{K_j}(n)+h_{K_i}(-n)-n\cdot z\), \(n\in N_{ij}\). The minimum exists by compactness, and is positive: distinct true facets of a planar convex polygon meet at most two at any point, so the third-smallest slack is everywhere strictly positive. Put \(\gamma=\min_{ij}\gamma_{ij}\). For any \(s,t'\ge1\) and \(z\in t'K_j-sK_i\), write \(z=t'a+sb\) with \(a\in K_j,b\in-K_i\). For each normal,
\[
 t'h_{K_j}(n)+sh_{K_i}(-n)-n\cdot z
 =t'(h_{K_j}(n)-n\cdot a)+s(h_{K_i}(-n)-n\cdot b)
 \ge h_{K_j}(n)+h_{K_i}(-n)-n\cdot(a+b).
\]
At most two scaled slacks are below \(\gamma\). This uniform margin does not depend on \(R\).

Partition the parameter space \((c_x,c_y,s)\) for each type separately into half-open cubic cells of side \(h>0\), chosen so that \(\sqrt2h<2r\) and \(h(\sqrt2+H)<\gamma/2\), where \(H=\max_{i,j,n\in N_{ij}}|h_{K_i}(-n)|\). Cells are graph cliques because their centers have distance less than \(2r\). For a query \(d+t'K_j\) meeting at least one member \(c_0+s_0K_i\) of a resource cell, its exact intersection condition on any member \(c+sK_i\) is
\[
 n\cdot c-s h_{K_i}(-n)\le n\cdot d+t'h_{K_j}(n) \quad(n\in N_{ij}).
\]
At the witness \((c_0,s_0)\) all slacks are nonnegative and at most two are below \(\gamma\). For any other resource in the same cell the change in each slack is less than \(h(\sqrt2+H)<\gamma/2\). Hence all but the at most two selected inequalities are automatic throughout the entire cell. The remaining intersection range is an intersection of at most two fixed linear forms with independent threshold values. The choice of query type and selected normal subset belongs to a finite menu of size at most
\[
 b=\max_i\sum_j \left(1+|N_{ij}|+\binom{|N_{ij}|}{2}\right).
\]
Different queries may select different witnesses; once the selected subset is fixed, their range is exactly the corresponding two-coordinate dominance range, regardless of the witness used.

### 1.2. Exact quadrant-coloring lemma

For a finite multiset of labeled points \((x,y)\), there is a \(k\)-coloring such that every southwest quadrant containing at least \(k\) points sees every color. Sort points by \(x\), breaking ties arbitrarily, and inductively maintain that the \(k\) smallest \(y\)-coordinates (with a fixed strict tie order on labels) in every prefix of size at least \(k\) have distinct colors. Color the first \(k\) points distinctly. Each new point either displaces one of these \(k\), in which case assign it the displaced point's color, or is outside that selected set, in which case assign any color. A threshold on \(x\) gives a complete prefix, and if at least \(k\) of its points satisfy the \(y\)-threshold, the selected \(k\) are all inside. This also handles one or zero inequalities by constant extra coordinates. Ties in resource parameters are harmless.

### 1.3. Sponsorship and simultaneous coloring

A graph neighbor of a vertex has center distance at most \(2RS\). Thus, writing \(L=\lceil2RS/h\rceil+1\) and \(L_s=\lceil R/h\rceil+2\), every vertex has neighbors in at most \(M=t L_s(2L+1)^2\) cells. Moreover all vertices that are neighbors of any vertex of a fixed cell lie in at most \(M\) possible cells (same coordinate-window argument, using the cell's integer center indices). Put \(B=b+1\) and choose an integer
\[
 C\ge 64B\log(64B(M+1)).
\]
Let \(k\ge2\) and assume \(\delta\ge MCk\). A cell is dense if it has at least \(Ck\) vertices. Every vertex of a non-dense cell chooses a sponsor cell containing at least \(Ck\) of its neighbors, which exists by the bound on neighbor cells and must be dense. Each dense cell is chosen by fewer than \(MCk\) request vertices, since each request is in a non-dense cell in the fixed center window.

Independently within each dense cell assign every vertex uniformly at random to one of \(B\) bins: one for each possible query-type/normal-subset menu entry (pad if needed), and one reserve bin. A request has at least \(Ck\) candidate neighbors in its sponsor. Its assigned bin therefore contains at least \(2k\) of those neighbors except with probability at most \(\exp(-Ck/(8B))\), by the standard multiplicative Chernoff inequality, since \(C\ge4B\). The reserve bin also has at least \(2k\) vertices except with the same probability. For each dense cell the union bound on all failures is at most
\[
 (MCk+1)e^{-Ck/(8B)}<1.
\]
Indeed if \(x=Ck/(8B)\) then \(x\ge16\log(64B(M+1))\); \(8MBx+1\le e^{x/16}(x/8+1)\le e^{3x/16}<e^x\). In fact this yields a uniformly positive success probability; resampling each cell's assignment is constructive.

For each menu bin use the quadrant lemma on the associated two linear forms of its resources. Every request whose menu entry is that bin receives all \(k\) colors in its neighbor range. Give the reserve bin every color at least twice, ensuring all vertices of the dense cell see all colors in their open neighborhoods (including a reserve vertex after exclusion of itself). Color other vertices arbitrarily. This proves total domatic number at least \(k\). Taking \(D=MC\) gives the bound including \(k=1\) when \(\delta\ge1\). Since \(h,b\) and \(B\) are type-dependent constants, \(M=O((R+1)^3)\) and \(C=O(\log(R+2))\).

No claim about uniformly bounded constants as the polygon type approaches a degenerate polygon, infinitely many orientations, curved bodies, or unbounded scale ratio follows.

## 2. Arbitrarily near-unit triangle intersection hypergraphs are not two-colorable

**Theorem.** For every integer \(d\ge2\) and \(\eta>0\), there are two finite families \(\mathcal B,\mathcal F\) of homothets of a single triangle: every member of \(\mathcal F\) has scale exactly 1 and every member of \(\mathcal B\) has scale in \([1,1+\eta]\). Every \(F\in\mathcal F\) intersects precisely \(d\) members of \(\mathcal B\), but no red-blue coloring of \(\mathcal B\) makes all these intersection hyperedges bichromatic. There are \(\binom{2d}{d}-1\) resources and \(\binom{2d}{d}\) queries. The finite hypergraph is properly three-colorable by depth modulo 3.

### 2.1. Explicit two-wedge construction

For an apex \(p=(a,b)\) define wedges \(W_A(p),W_B(p)\) as the sets satisfying the respective two forms at most their values at \(p\):
\[
 A=(x,x+y),\qquad B=(x+y/2,x+3y/2).
\]
Let \(t_A=(6/5,-1)\), \(t_B=(-1/4,1)\), and \(q=1/100\). Define resources and queries recursively for parameters \((a',b')\) of nonnegative integers. If \(a'=0\), make no resource and one A-query at the origin with empty edge; if \(b'=0\) do the same for B. Otherwise place a root resource at the origin, the scaled translated \((a'-1,b')\) instance in \(t_A+q\mathcal R\), and the \((a',b'-1)\) instance in \(t_B+q\mathcal R\); preserve all child queries. At the root, extend every A-edge of the first copy by the root and every B-edge of the second copy by the root; no other edge gains resources.

Here is the geometric verification of precisely these incidences. All points and apices of the normalized recursive instances have coordinate magnitude at most \(\frac{6/5}{1-q}<1.213\). For the first copy the root displacement from its apex is close to \(-t_A=(-6/5,1)\), on which both A forms are negative, while the second B form equals \(3/10>0\). For the second copy it is close to \(-t_B=(1/4,-1)\), on which both B forms are negative while the first A form equals \(1/4>0\). A cross-copy displacement is close to \(t_B-t_A=(-29/20,2)\) or its negative. For the former the second A form is \(11/20>0\), the second B form \(31/20>0\); for the latter the first A form is \(29/20>0\), the first B form \(9/20>0\). All margins exceed the largest possible error in a form: at most \((5/2)(2q\cdot1.213)<0.061\). Thus root incidences and exclusion of cross-copy resources are strict, and positive scaling preserves all within-copy incidences. The claims hold by induction.

Every red-blue coloring of the resources of \((a',b')\) yields a red A-edge of size \(a'\) or blue B-edge of size \(b'\), allowing empty edges in base cases. If the root is red, descend into the first copy; its red A-edge gains the root, while a blue B-edge already has size \(b'\). If the root is blue use the second copy. Taking \((d,d)\) proves the obstruction. The binary tree stops on the first arrival at either count \(d\); its leaves number \(\binom{2d}{d}\), and full binary internal nodes number one fewer. Each edge comprises the prefixes immediately before steps of its terminal type. Its \(d\) distinct depths lie in \(0,\ldots,2d-2\), so no single residue modulo 3 occurs on all \(d\) for \(d\ge2\).

### 2.2. Exact homothetic-triangle realization

Write the triangle with parameters \(u=(u_1,u_2,u_3)\) as
\[
 T(u)=\{(X,Y):X\ge u_1,\ Y\ge u_2,\ -X-Y\ge u_3\}.
\]
Its scale is \(-\sum_i u_i>0\) relative to \(T(0,0,-1)\). Two such triangles meet exactly when \(\sum_i\max(u_i,v_i)\le0\), by adding the coordinate inequalities and conversely choosing the two coordinate lower bounds. Translate the entire finite wedge instance horizontally so every resource satisfies \(2x+3y/2\le0\). For sufficiently small \(\epsilon>0\), give each resource \((x,y)\) parameters
\[
 u=(\epsilon x,\epsilon y,-1+\epsilon(x+y/2)).
\]
All resource scales are in \([1,1+\eta]\). An A-query with apex \((a,b)\) has thresholds \(p=\epsilon a,\ r=\epsilon(a+b)\) and triangle parameters \(v=(p-1,r-p,-r)\). Since \(\epsilon\) is sufficiently small, \(v_1<\min u_1\), \(v_3>\max u_3\). Then its intersection condition is exactly \(u_1\le p\) and \(u_1+u_2\le r\), the A-wedge. A B-query with apex \((a,b)\) has thresholds \(p'=-1+\epsilon(a+b/2),\ r'=-1+\epsilon(a+3b/2)\) and parameters \(v=(-r',r'-p',p'-1)\). Here \(v_3<\min u_3\), \(v_1>\max u_1\). Intersection is exactly \(u_3\le p'\), \(u_3+u_2\le r'\), the B-wedge. All query scales are exactly 1; all desired incidences have strict overlap and nonincidences have positive separation. All are positive homothets of the same orientation of the same triangle; a nonsingular affine map gives the result for any fixed nondegenerate triangle.

### 2.3. Exact audit

The accompanying script [verify-triangle-intersection-obstruction-agent46.py](verify-triangle-intersection-obstruction-agent46.py) uses integer coordinates after clearing the power-of-100 denominator. It builds the exact triangle parameters, checks all band/scale conditions, enumerates all incidences by independent two-coordinate dominance sweeps, compares to the labeled prefix sets and (for \(d\le5\)) brute force of the literal triangle formula, and exhausts all binary colorings for \(d=2,3\). Reproduced on 2026-12-03 with Python 3, \(d=2,\ldots,8\):

| d | resources | queries | incidences | literal pairs | binary colorings |
|---:|---:|---:|---:|---:|---:|
|2|5|6|12|30|32|
|3|19|20|60|380|524288|
|4|69|70|280|4830|0|
|5|251|252|1260|63252|0|
|6|923|924|5544|0|0|
|7|3431|3432|24024|0|0|
|8|12869|12870|102960|0|0|

All passed. The unbounded conclusion follows from the proof rather than finite enumeration.

## 3. Scope and prior work

The recursion is the classical asymmetric two-color obstruction mechanism, also used in the near-unit grid-intersection theorem of this run. The new ingredient here is the explicit realization by two wedge types on the scale-varying parameter plane of a triangle. The statement addresses the restricted (two-color) version of the intersection hypergraph model of B. Keszegh, *Coloring Intersection Hypergraphs of Pseudo-Disks*, Discrete Comput. Geom. (2019), [DOI 10.1007/s00454-019-00142-6](https://doi.org/10.1007/s00454-019-00142-6), Section 6. Their Problem 6.1 asks about **three** colors for general pseudo-disk intersection hypergraphs; this proof does not settle it. In contrast, primal and dual point/triangle hypergraphs have finite two-color thresholds (see Keszegh and Pálvölgyi's results cited in that Section 6). No assertion of independently established priority for the near-unit triangle obstruction is made.

Crucially the query triangles here form dense clusters in the plane. Their internal intersections cannot be discarded in the actual graph. In particular an arbitrary two-family polychromatic incidence lemma cannot prove graph binding, even in a class of bounded-scale homothetic triangles for which Section 1 proves linear binding. The subsequent [arbitrary-scale triangle split graph construction](homothetic-triangle-nonbinding-agent46.md) settles unrestricted-scale graph binding negatively by a different, independent-query realization of the PTT tree hypergraph. The bounded-scale conclusion in Section 1 still holds. The bounded-scale theorem also does not contradict the negative examples for arbitrarily disparate scales of nontriangular polygon homothets. These complementary results refine the geometric frontier without changing the prior status of the unit-disk original candidate.