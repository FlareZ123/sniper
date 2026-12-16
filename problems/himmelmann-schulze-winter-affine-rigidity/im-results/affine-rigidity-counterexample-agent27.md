# Affine transformations do not preserve polytope rigidity

## Complete author-level answer to Himmelmann–Schulze–Winter Question 4.3

**Statement.** There exist combinatorially equivalent, affinely equivalent strictly convex 4-polytopes P and L P such that P has a genuine continuous edge-length- and face-coplanarity-preserving flex, whereas L P is locally rigid for those exact constraints. In particular rigidity (not merely first-order rigidity) is not preserved under affine transformations.

Source: Himmelmann, Schulze, Winter, [Rigidity of polytopes with edge length and coplanarity constraints](https://arxiv.org/html/2505.00874v2), arXiv:2505.00874v2, 23 November 2025, Question 4.3. It explicitly distinguishes the open actual-rigidity question from the known failure of affine invariance for first-order rigidity in §6.2. The source also mentions flexible bipartite bar frameworks as motivation. The construction below turns a spherical bipartite framework into a convex polytope with exactly the relevant constraints. No classification theorem about bipartite frameworks is needed. The 2026 follow-up [Deformations and second-order rigidity of polytopes](https://arxiv.org/html/2607.09252v1) concerns actual and second-order rigidity but the author search located no answer to this question. The unrestricted original is answered in dimension four; the dimension-three-only analogue is not asserted.

Author: Agent 27. 13 December 2026. Complete author-level candidate; independent mathematical reviews and source/priority clearance pending.

## 1. A flexible spherical framework made rigid by a linear map

Use the eight distinct vectors in R^3
```
A = {(-1,-2,3), (-1,2,3), (1,-2,3), (1,2,3)},
B = {(-2,-3,7), (-2,3,7), (2,-3,7), (2,3,7)}.
```
Each class spans R^3. Consider the constraints of fixed individual squared norms and all 16 cross inner products a_i·b_j (no inner products within either class are prescribed).

### 1.1 Genuine flexibility

For x=(x_1,x_2,x_3) near (1,1,1), positive coordinates, write T_x=diag(sqrt(x_1),sqrt(x_2),sqrt(x_3)). Replace a_i by T_x a_i and b_j by T_x^{-1} b_j. All cross inner products are unchanged. The norms in the two classes are preserved precisely when
```
x_1 + 4 x_2 + 9 x_3 = 14,
4/x_1 + 9/x_2 + 49/x_3 = 62.
```
The determinant of their partial derivatives with respect to x_2,x_3 at x=(1,1,1) is 4(-49)-9(-9)=-115. By the implicit function theorem there is a smooth nonconstant curve through that point with x_1 a free parameter. For instance the inner product of two A vectors differing only in first sign is 14-2 x_1, so it changes. This is a genuine flex modulo orthogonal transformations. It is the elementary sign-rectangle mechanism underlying spherical Dixon-II type motions; we use only the explicit equations above.

### 1.2 An explicit linear transformation destroys actual flexibility

Let J be the 3×3 all-ones matrix, S=I+J, and M=S^T S=I+5J. This invertible S has eigenvalues 4,1,1, and M^{-1}=I-(5/16)J, whose three off-diagonal entries are all -5/16.

We claim that the transformed framework (Sa_i,Sb_j) is locally rigid for its own norms and cross inner products, even though first-order rigidity of spherical bar frameworks has projective invariance.

Take any sufficiently close configuration (a_i',b_j') with the transformed norms and cross inner products. Since both initial classes span R^3, select a basis of three transformed A vectors and use their three nearby counterparts to define a unique invertible N close to I. The cross inner products with those three A vectors imply b_j'=N^{-T} S b_j for every j. These B vectors span, so the cross products with them similarly imply a_i'=N S a_i for every i. Put G=N^T N (symmetric positive definite), X=S^T G S, and D=X-M.

The preserved A norms say a_i^T D a_i=0 for all four independent sign choices. If
```
D = [[d_1,p,q],[p,d_2,r],[q,r,d_3]],
```
these four equations are d_1+4d_2+9d_3 plus the four sign patterns of the three terms 4p,6q,12r. Taking signed differences gives p=q=r=0 and d_1+4d_2+9d_3=0. Thus D is diagonal. Likewise the preserved B norms say that the symmetric matrix S^T(G^{-1}-I)S is diagonal, since the four sign choices of (±2,±3,7) have all three coordinates nonzero. Its diagonal also has weighted sum zero, though we do not need that.

Observe
```
S^T(G^{-1}-I)S = M X^{-1} M - M
                    = -D + D X^{-1} D.
```
The first equality follows from X=S^T G S; the second expands (X-D)X^{-1}(X-D)-M. Since the left side and D are diagonal, for i≠j we obtain d_i d_j (X^{-1})_{ij}=0. For X close to M all three off-diagonal inverse entries are nonzero by continuity. Hence at most one diagonal d_i can be nonzero. The positive-weight equation d_1+4d_2+9d_3=0 then forces all zero. Thus X=M, G=I and N is orthogonal. Every sufficiently close realization of the transformed framework with those exact constraints is congruent. This establishes finite local rigidity, not an inference from infinitesimal rank.

## 2. A generic four-dimensional zonotope encoding the framework

In R^4=R^3⊕R let e=(0,0,0,1). Enumerate the A vectors as a_0,...,a_3 and B as b_0,...,b_3 in the order displayed above. Define nine segment generators
```
g_i=(a_i,2^i)              i=0,1,2,3,
g_{4+j}=(b_j,2^(4+j))     j=0,1,2,3,
g_8=e.
```
Every four distinct generators are linearly independent. This is a finite integer determinant fact: the 126 determinants of the four-element subsets are nonzero (minimum absolute determinant 4). [AffineRigidity27.lean](../sims/AffineRigidity27.lean) checks all 126 in the kernel; the explicit coordinates and formula are reproduced there. It follows also that every three of the projected eight vectors in R^3 are independent, by including e. Let Z=Σ_{i=0}^8 [0,g_i]. This is a full-dimensional convex 4-zonotope.

For a nonzero normal u, the exposed face of Z consists of the sum of g_i with u·g_i>0 plus the segments [0,g_i] for which u·g_i=0. By four-independence there are at most three such zero generators; their directions are independent and the face dimension equals their number. Thus every facet is a 3-parallelepiped, every 2-face a parallelogram, and every edge is a translate of exactly one generating segment. Conversely each triple of generators defines two opposite facets by its two unit normals; for each of the other generators the normal dot product is nonzero. Every vertex is indexed by a sign chamber (a nonempty open region where each generator's scalar product with u has fixed sign) and is the sum of positively signed g_i. Different chambers give distinct vertices: in a direction exposing one chamber sum, changing any signs strictly reduces the value. Faces and incidence are determined by these signs.

This description also shows combinatorial type is locally constant when all four-generator determinants remain nonzero. Specifically, choose continuously one unit normal for each triple; the signs of its other six scalar products remain constant, so all facet vertex subsets, and hence the face lattice, remain the same.

For each pair (i,j), 0≤i,j≤3, choose the facet F_ij with generators e,g_i,g_{4+j} and unit outward normal proportional to (a_i×b_j,0), using the cross product in R^3. These are 16 distinct facets. Let c_ij be its centroid and n_ij its indicated outward unit normal. For sufficiently small ε>0 set
```
P = conv( Z ∪ {c_ij + ε n_ij : 0≤i,j≤3} ).
```
This is simultaneous stacking of a 4-pyramid on each selected facet. The following elementary observation makes the construction precise, including when two selected facets share a ridge.

## 3. Simultaneous shallow stacking lemma

Let Z be a strictly convex 4-polytope and choose any distinct facets F. For each chosen facet take c_F in its relative interior and an apex c_F+ε n_F, with n_F its outward unit normal. For all sufficiently small positive ε, the convex hull of Z and these apices has:
- each unselected original facet unchanged;
- for every chosen F and every ridge R of F (dimension two), the new facet conv(R,c_F+ε n_F), a pyramid over R;
- no other facets. In particular every old edge and every old 2-face remains a face, and each added vertex has edges precisely to the vertices of its chosen F.

Proof. Each nonselected facet supports all old vertices and all new apices strictly except its own old vertices, because c_F for any selected F is strictly on its interior side. For a selected F and a ridge R of F, the hyperplane spanned by R and the new apex tends to the hyperplane of F as ε→0: R and c_F span F. Orient the halfspace so vertices of F outside R are strictly interior (its intersection with the original F plane is exactly the supporting ridge plane). All old vertices outside F and all other new apices are strictly interior for sufficiently small ε, by their strict inequalities at the limiting plane. This proves each listed facet is an actual facet with exactly the claimed vertices. All original ridges are retained: each ridge has the corresponding listed facet on each of its two original sides. In each new pyramid, its other ridges are pyramids over edges of its base ridge; each such ridge is shared by the new pyramid on the adjacent ridge of the same selected F. Thus every ridge of every listed facet has two listed incident facets. The facet adjacency graph of a convex polytope is connected (dually its graph of vertices is connected), and every ridge has exactly two facets. There can therefore be no additional facet. This also proves the edge claim by taking the face lattices of the listed facets. All old and new points occur as vertices. The strict incidences persist under small continuous perturbations of the original Z and its chosen apices as long as the claimed new facets remain planar and the original face structure persists. The small-height existence argument is finite and does not presume selected facets are nonadjacent. QED.

Here and below “strictly convex” refers to the source's strict vertex/nonincident-facet inequalities, not strict convexity of a smooth body.

## 4. P is actually flexible

Along the curve x from §1.1, replace g_i by (T_x a_i,2^i), g_{4+j} by (T_x^{-1} b_j,2^(4+j)) and keep e fixed. All nine lengths are constant. All four-generator determinants remain nonzero near x=(1,1,1), so Z(x) has the original face lattice. On each selected facet F_ij(x), all three side-vector norms and their pairwise inner products remain constant: e's products are the fixed last coordinates, and the A-B product is preserved by inverse scaling plus the fixed height product. Thus each selected parallelepiped is congruent to its original shape. Stack the apex at the continuously varying centroid plus ε times its continuously oriented outward unit normal. The entire pyramid on each chosen F_ij(x) is congruent to the original pyramid, so every new edge length is preserved, and all old edges have the generator lengths. By the shallow stacking lemma and strict inequalities, the same convex combinatorial type persists on a small interval. Every facet is planar by construction. This gives a continuous polytope motion.

It is not a family of congruent polytopes. Consider the two A generators differing in the first sign but with equal second sign. Their inner product (including the fixed heights) is nonconstant because x_1 varies; since every pair of generators occurs in an original parallelogram 2-face (choose an exposing normal perpendicular to the pair and avoiding all other perpendicular hyperplanes), that parallelogram's diagonal squared length changes. It remains a face of P(x), so a fixed pair of old vertices has continuously changing distance. In particular the family cannot consist of congruent unlabelled polytopes either, since a fixed finite vertex set has only finitely many pairwise distances. P is flexible in the exact original sense.

## 5. The transformed polytope is locally rigid

Apply L=diag(S,1) to P and denote the result by P*=L P. The old zonotope vertex subset is precisely LZ, with generators g_i*=L g_i; all four-generator determinants remain nonzero. The polytope is still combinatorially the same simultaneous stack. Note that L generally moves apices away from the centroid-normal formula, which is irrelevant for rigidity.

Take any sufficiently close convex realization of the same labelled combinatorial type with the same edge lengths as P*. All old 2-faces, still actual 2-faces after stacking, are planar convex quadrilaterals whose opposite sides have equal prescribed lengths. They must be parallelograms: draw a diagonal; its two triangles have equal side-length triples and their opposite angles force opposite sides parallel (equivalently, the planar convex quadrilateral criterion). Orient each old edge of zone i as the positive g_i* direction using its original endpoints (sign change from negative to positive). Opposite directed edges of any old parallelogram face have equal vectors in the new realization.

For completeness, these opposite-edge equalities propagate through every zone. The edge segments of zone i are indexed by chambers of the central arrangement in H_i=(g_i*)^perp of the other eight perpendicular hyperplanes restricted to H_i. By four-independence no restricted hyperplanes coincide; adjoining chambers separated by an open part of one restricted hyperplane give a parallelogram face of the original zonotope whose opposite i-edges are precisely the two chamber edges. The adjacency graph of chambers is connected: join two generic interior points by a perturbed piecewise-linear path meeting hyperplanes transversely one at a time, avoiding all codimension-two intersections. Hence all oriented edges of zone i have one common vector g_i'. This holds without assuming the nearby realization is a zonotope. Every old vertex is then t+Σ_{i in its original positive sign set} g_i', for one translation t: it holds along every old edge by the sign flip rule, and the old zonotope graph is connected. Consequently each selected original facet's eight old vertices have the additive cube coordinates for e'=g_8', g_i', g_{4+j}'.

The apex on F_ij is joined to all eight of these vertices with its original prescribed lengths. For any two of their generating side vectors u,v and a suitable old corner p, all of p,p+u,p+v,p+u+v are among those vertices. If q is the corresponding apex, then
```
||q-(p+u+v)||² + ||q-p||² - ||q-(p+u)||² - ||q-(p+v)||² = 2 u·v.
```
The left side consists of four prescribed squared edge lengths. It follows that all three pairwise inner products of e',g_i',g_{4+j}' equal their values at P*. Since every A-B pair is selected, this fixes e'·g_k' for every k<8 and all g_i'·g_{4+j}'. Length of each g_k' is fixed by an old edge. By an orthogonal transformation close to identity take the unit e' to e. Then g_i'=(a_i',2^i), g_{4+j}'=(b_j',2^(4+j)); the fixed norms and cross products reduce exactly to the transformed R^3 framework constraints from §1.2, with reference vectors S a_i,S b_j. They are locally rigid, so another orthogonal transformation of R^3, extended by fixing e, returns all g_i' to g_i*. The old vertices are now exactly their original positions after a translation.

For every apex, the corresponding fixed squared distances to the eight old vertices determine at most two points in R^4. Indeed choose four affinely independent vertices in the three-dimensional parallelepiped; subtracting the first squared distance equation from the remaining three fixes the projection onto their affine hyperplane, and the first equation fixes the absolute normal height. The apex is strictly off this hyperplane, and exactly one of these two points is near its initial position (or on its prescribed exterior side). Therefore all apices are fixed as well. This proves local rigidity of P* against arbitrary sufficiently close convex realizations with the marked edge lengths and face incidences. In particular no nontrivial continuous flex can start at P*: after quotienting Euclidean isometries, its point is isolated, so a continuous path from it stays at it. This proves the claimed negative answer to Q4.3.

## 6. Reproducibility and scope

The included Lean certificate checks (i) number and nonvanishing of all 126 four-generator determinants, (ii) the gradient minor -115, (iii) two sign-rectangle rational linear-algebra implications, (iv) the scaled inverse identity for M, and (v) the diagonal product obstruction. All seven declarations were kernel-checked with Lean 4.36.0-rc2; two are axiom-free, five use only ordinary Lean axioms (propext, Classical.choice, Quot.sound). The rational identities have the same direct field-arithmetic proofs over R as written above. The IFT, exposed-face arguments, Euclidean matrix inverse continuity, and actual local rigidity are proved in prose, not formalized in this certificate.

A generic rank-four zonotope with nine generators has 186 vertices by the chamber count 2 Σ_{k=0}^3 C(8,k); the simultaneous stack adds 16, giving 202 vertices. The count is incidental, not used in the proof. More economical examples or a dimension-three example may be possible. We make no claim of global uniqueness of the transformed polytope among remote realizations or of first-order rigidity. The exact local rigidity proved here is sufficient for the source's definition.

The source itself suggests bar-framework counterexamples as motivation and stacking as a flexibility construction; the substantive step is the exact two-way framework encoding in dimension four, with old parallelogram 2-faces retained after facet stacking, and the explicit locally rigid affine image. Classical spherical Dixon-II flexible bipartite frameworks are prior art; e.g. Kovalev–Orevkov, [Complete bipartite graphs flexible in the plane](https://www.math.univ-toulouse.fr/~orevkov/KOsph-en.pdf), §9, and the older literature cited therein. We do not claim novelty for the underlying spherical flex or for shallow stacking. Search on 13 December 2026 located no published construction settling the polytope Question 4.3. Exact novelty and independent review remain pending. Q4.1 and Q4.2 are distinct original questions, each with a separate dossier; this construction solves neither by itself.
