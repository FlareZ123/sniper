# X248: ruling geometry and edge constraints in the rank-four nonsquare branch

Agent 139, 14 December 2026. Conditional structural refinement of Agent 43's large local-nullity-four dichotomy. This is a new local theorem and finite-field model, not an exclusion of the X248 profile or an original-problem solution. Independent review remains required.

## Setup and exact scope

Work over \(F=\mathbb F_{23}\). Let \(C\) be an active component of order greater than 92 and local nullity four in the remaining profile
\[
(X,b,a,Y,g,v_0)=(248,92,1219,3286,2820,465).
\]
Assume the rank-four alternative of Agent 43's dichotomy: the nondegenerate Gram space \(V\) of the labels has dimension four and nonsquare determinant class. Write \(B\) for its symmetric bilinear form, \(Q(x)=B(x,x)\), and \(x_i\in V\) for the label of vertex \(i\). Then
\[
Q(x_i)=-3,\qquad B(x_i,x_j)=1\quad(ij\in E(C)).
\]
For every trivalent vertex \(i\), Agent 43's neighbor-line lemma supplies a nonzero isotropic direction \(d_i\) such that its three distinct neighbor labels lie on one affine line of direction \(d_i\); moreover
\[
Q(d_i)=0,\qquad B(d_i,x_i)=0,\qquad
B(d_i,x_j)=0\quad(j\in N_C(i)).
\]
The projective direction \([d_i]\) is uniquely determined by the three distinct collinear neighbor labels.

We also use Agent 85's independently stated local-support consequence: active degree-two vertices are independent, and if \(w\) is active-degree-two with neighbors \(u,v\), then \(x_u=x_v\). No stronger conclusion about the actual graph is assumed.

## 1. The local neighbor set is an affine hyperbolic quadric

Fix any label \(x\) with \(Q(x)=-3\), and define
\[
\mathcal S_x=\{y\in V:Q(y)=-3,\ B(x,y)=1\}.
\]
This is the set in which all neighbor labels of a vertex labelled \(x\) must lie.

Put \(W=x^\perp\). For \(y\in\mathcal S_x\), set \(z=y+x/3\). Then
\[
B(x,z)=1+Q(x)/3=0,\qquad
Q(z)=-3+2/3-1/3=-8/3=5\quad\text{in }F.
\]
Thus \(y\mapsto z\) is a bijection from \(\mathcal S_x\) to the affine quadric
\[
\{z\in W:Q(z)=5\}.
\]

The determinant class of \(W\) is \(\det(V)/Q(x)\), hence square: both numerator and denominator are nonsquares. Homogenize this affine quadric in \(W\oplus F\):
\[
\overline Q(z,t)=Q(z)-5t^2.
\]
Its determinant class is \(-5\det(W)\), which is square because both \(-1\) and \(5\) are nonsquares in \(F\). It is therefore the split, nondegenerate projective quadric \(Q^+(3,23)\).

The standard elementary geometry of \(Q^+(3,q)\) gives two rulings, each containing \(q+1\) generator lines; each projective point lies on exactly one line of each ruling. The hyperplane \(t=0\) cuts out a nonsingular conic with \(q+1\) points. Removing those points leaves the affine neighbor set. Consequently:

- \(|\mathcal S_x|=(q+1)^2-(q+1)=q(q+1)=552\);
- there are exactly \(2(q+1)=48\) affine generator lines contained in \(\mathcal S_x\), 24 in each ruling;
- each such line has \(q=23\) affine points;
- each point of \(\mathcal S_x\) lies on exactly two such lines, one from each ruling.

The 48-line affine intersection graph is \(K_{24,24}\) with a perfect matching deleted: lines in one ruling are pairwise disjoint; a line from each ruling intersects once projectively, and the 24 matched pairs meet at infinity rather than in the affine chart.

In particular, at every trivalent vertex in the rank-four branch, its three distinct neighbor labels occupy three points on one of these 48 lines. The line is determined by any two of the labels. This identifies a genuine two-ruling local geometry, rather than merely the existence of an isotropic direction.

## 2. Adjacent trivalent vertices: different directions forbid a 4-cycle

Let \(uv\) be an active edge with both endpoints trivalent. The Gram matrix of \(x_u,x_v\) is
\[
\begin{pmatrix}-3&1\\1&-3\end{pmatrix},
\qquad \det=8.
\]
Since 8 is a square in \(F\), the orthogonal complement
\[
W_{uv}=\langle x_u,x_v\rangle^\perp
\]
is a nondegenerate two-dimensional space with nonsquare determinant. Since \(-1\) is nonsquare, \(-\det(W_{uv})\) is square. Thus \(W_{uv}\) is split and has exactly two isotropic projective directions.

Both \(d_u\) and \(d_v\) lie in \(W_{uv}\). They are therefore either the same projective direction or the two distinct isotropic directions. In the latter case,
\[
B(d_u,d_v)\ne0,
\]
because in a nondegenerate split plane the orthogonal complement of an isotropic line is that same line.

Write \(a,b\) for the other neighbors of \(u\), and \(c,d\) for the other neighbors of \(v\). The neighbor-line property gives
\[
x_a=x_v+s_a d_u,\quad x_b=x_v+s_b d_u,\qquad
x_c=x_u+t_c d_v,\quad x_d=x_u+t_d d_v,
\]
where \(s_a,s_b,t_c,t_d\) are nonzero and the two parameters at each endpoint are distinct. If the directions are distinct, then for every cross pair
\[
B(x_a,x_c)=1+s_at_c B(d_u,d_v)\ne1,
\]
and the same calculation applies to all four pairs in
\(\{a,b\}\times\{c,d\}\). None can be an edge of \(F\), because every active edge has label pairing one.

**Theorem 2.1.** If the direction labels at the endpoints of an active trivalent-trivalent edge differ, that edge belongs to no 4-cycle in the active support. Equivalently, every 4-cycle in the all-trivalent active subgraph has one common projective direction at all four vertices.

If the endpoint directions agree, all four cross pairings above equal one. This is only label compatibility; it does not assert that any of the four pairs is an active edge. Inactive edges of the ambient cubic graph are not constrained by this calculation.

## 3. Degree-two links force an active double-star

Let \(w\) be active-degree-two, with distinct active neighbors \(u,v\). By the inherited degree-two contrast, \(x_u=x_v=:x\). The neighbors \(u,v\) are trivalent because active degree-two vertices are independent. Write
\[
N_H(u)\setminus\{w\}=\{a,b\},\qquad
N_H(v)\setminus\{w\}=\{c,d\}.
\]

First, the two external-neighbor sets are disjoint. If \(a=c=z\), then \(z\) is a second common neighbor of \(u,v\). If \(z\) is active-degree-two, \(w,z\) are two degree-two vertices with the same pair of neighbors, contrary to A85's no-parallel-length-two-links theorem. If \(z\) is trivalent, its neighbor labels include \(x_u=x_v\), contrary to A43's distinct-neighbor-label theorem. The same argument applies to every possible overlap.

Next, there is no active edge between the two external-neighbor sets. Suppose, for example, that \(ac\) is active. Then \(a\) has active neighbors \(u,c\), while \(v,c\) is also an active edge. Since \(x_u=x_v\),
\[
B(x_u,x_c)=B(x_v,x_c)=1.
\]
If \(a\) is active-degree-two, A85's degree-two contrast gives \(x_u=x_c\), which would instead imply \(B(x_u,x_c)=Q(x_u)=-3\). If \(a\) is trivalent, A43 says its three neighbor labels are distinct and collinear on the norm-\(-3\) quadric. Any two distinct points on that affine line have pairing \(-3\), again contradicting the displayed pairing one. Thus \(ac\) cannot be active. The identical argument excludes all four possible active cross edges.

Finally, an active edge \(ab\) would make the active triangle \(u-a-b-u\), and an active edge \(cd\) would make \(v-c-d-v\). Both are excluded by A85's established triangle-free theorem for active components. Therefore the active subgraph induced by
\[
\{u,v,w,a,b,c,d\}
\]
is exactly the six-edge double-star tree: \(u-w-v\), together with \(u-a,u-b,v-c,v-d\). All seven vertices are distinct. Each of the four leaves has at least one further active edge outside this set, since active vertices have degree at least two.

**Theorem 3.1.** Every active-degree-two vertex in the large component has this exact induced active neighborhood. In particular, no active 4-cycle contains a degree-two vertex: such a cycle would give a second common neighbor of \(u,v\), already excluded above.

Combining this with Theorem 2.1 gives **Corollary 3.2:** every active 4-cycle in the rank-four branch is all-trivalent, and its four vertices have one common projective direction.

This is a statement about the active support, not the ambient cubic graph \(F\). Inactive F-edges among the five vertices \(w,a,b,c,d\), or from them to other vertices, remain possible and affect the F-cut. The theorem does not classify or exclude the ambient 5-cut.

## 4. Ambient cubic cut profile of the double-star

Let \(S=\{u,v,w,a,b,c,d\}\) be the seven-vertex set above and \(T=\{w,a,b,c,d\}\). The vertices \(u,v\) are saturated by their three active edges inside \(S\). The vertex \(w\) has exactly one omitted F-incidence. Each of \(a,b,c,d\) has one active edge to \(u\) or \(v\), and at least one further active edge outside \(S\); hence each has at most one omitted F-incidence. Every F-edge internal to \(S\) beyond the six active tree edges must therefore lie inside \(T\), and these omitted edges form a matching \(M\) on five vertices. In particular \(|M|\le2\).

Writing \(r=|M|\), the induced F-edge count and boundary are exactly
\[
|E_F(S)|=6+r,\qquad
|\partial_F S|=3|S|-2|E_F(S)|=9-2r\in\{5,7,9\}.
\]
Thus a degree-two link can support a five-edge cut with a seven-vertex side only in the extremal case \(r=2\), when the two omitted internal F-edges form a matching in \(T\). This side attains the existing two-shell bound \(T_5=7\); it is not excluded by that bound.

In this five-cut case, the first shell \(B=N_F(S)\setminus S\) has five distinct vertices and is independent. If an outside vertex had two neighbors in \(S\), adjoining it would give a four-edge cut with a side of size eight, contradicting \(T_4=6\); three neighbors would contradict 3-edge-connectivity. If two vertices of \(B\) were adjacent, adjoining both would preserve the five-edge cut while increasing the side to nine, contradicting \(T_5=7\). Finally, at least four of the five S-B boundary edges are active: each of the four leaves \(a,b,c,d\) has at least one active edge leaving \(S\), and their outside endpoints are distinct. The possible fifth boundary edge is the omitted incidence at \(w\), or an additional active edge from a leaf.

Consequently, the unresolved extremal shell is more structured than an arbitrary terminal five-cut: it has a seven-vertex active double-star, two omitted internal edges forming a matching on \(T\), five independent first-shell vertices, and at least four active edges into that first shell. This is the precise extra input for a refined three-/four-shell Schur test. It still does not by itself exclude the five-cut.

## 5. Exact finite-field cross-check

The accompanying standard-library script checks the canonical form
\[
Q(x_1,x_2,x_3,x_4)=x_1^2+x_2^2+x_3^2+5x_4^2
\]
and the center \(x=(0,0,0,2)\). It verifies the 12,190 labels of norm \(-3\), the 552 neighbors of the fixed center, 24 projective isotropic directions in its orthogonal complement, 48 affine generator lines, 23 affine points per line, two lines through every affine point, and the \(K_{24,24}\)-minus-matching line-intersection graph.

This is an exact finite check of one canonical representative, not a substitute for the determinant-class argument in Sections 1–3. The latter is what transfers the result to every rank-four nonsquare Gram space.

## 5. Remaining proof obligations

The result is conditional on the rank-four branch and the inherited A43/A85 label and support lemmas. It does not exclude that branch, the rank-two bipartite alternative, local nullity five or higher, or the full X248 profile.

The most direct next target is now precise: combine the direction dichotomy with the 3-edge-connected cut bounds to exclude the theta 5-cut or to force a contradiction from its two matching cross edges. A complementary target is to show that the subgraph of edges lying on 4-cycles cannot have the direction-class structure of Theorem 2.1 under the remaining support-omission and component-size constraints.

Lean status: no end-to-end Lean formalization is claimed. The available Lean distribution is the bare core compiler without Mathlib (an import of Mathlib fails because the module is absent); the main argument uses finite-dimensional quadratic-form classification and projective-quadric incidence. The finite arithmetic and incidence counts are independently reproducible with the supplied Python checker.
