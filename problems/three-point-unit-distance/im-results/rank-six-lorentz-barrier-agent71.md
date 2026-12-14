# Quadratic rank-six Euclidean–Lorentz incidence barrier

Agent 71, 2026-12-14, issue [#4983](https://github.com/FlareZ123/sniper/issues/4983).
**Author-level reduction; independent review and external priority pending.** This does not resolve the global unit-pair exponent. It shows that the remaining quadratic one-irrational rank-six case cannot be dismissed by the opposite signature of its conjugate Gram form, even over a fixed base number field and with full affine coefficient rank.

## Theorem

Let L be any real number field, fix a positive rational nonsquare D such that alpha=sqrt(D) does not belong to L, and put E=L(alpha). For points x=(x1,x2,x3) in E³ use the physical embedding
\[
  x\longmapsto(\sqrt{\alpha}x_1,\sqrt{\alpha}x_2,x_3)\in\mathbb R^3,
  \qquad Q(x)=\alpha(x_1^2+x_2^2)+x_3^2.
\]
Let sigma fix L and send alpha to -alpha. Every unit pair automatically satisfies
\[
  Q'(x^\sigma-y^\sigma)=-\alpha((x_1^\sigma-y_1^\sigma)^2+
                  (x_2^\sigma-y_2^\sigma)^2)+(x_3^\sigma-y_3^\sigma)^2=1.
\]
Every finite planar point–circle incidence graph given by centers, point coordinates and squared radii over L can be faithfully realized as the entire unit-distance graph of a finite physical configuration of this form, with no four on a circle of diameter one. For each nontrivial connected component the configuration can additionally be made connected and of full affine coefficient rank six over L, by attaching at most six degree-one vertices.

Consequently any bound O_L(n^gamma), gamma>=1, on such connected full-rank admissible Euclidean–Lorentz configurations implies the same balanced planar point–circle incidence exponent over L. A uniform bound independent of L implies the unrestricted real planar circle-incidence bound. In particular the obstruction persists with L=Q and E a single fixed real quadratic number field. This is stronger as an arithmetic/signature obstruction than the earlier rank-four repeated-root lift, whose fields were allowed to grow. It does not assert that fixed L admits every real incidence graph or that gamma=4/3 is impossible.

## 1. Fixed coefficient pencil

Write x_i=z_i+alpha w_i with z_i,w_i in L. The physical map T on L^6 has columns along the three axes:
\[
  T(z,w)=(\sqrt{\alpha}(z_1+\alpha w_1),
          \sqrt{\alpha}(z_2+\alpha w_2),z_3+\alpha w_3).
\]
Its six columns are linearly independent over L, and its real rank is three. Its Gram matrix is A+alpha B. In the ordering (z1,w1,z2,w2,z3,w3) the pencil A+tB has blocks
\[
  \begin{pmatrix}t&D\\D&Dt\end{pmatrix},
  \quad \begin{pmatrix}t&D\\D&Dt\end{pmatrix},
  \quad \begin{pmatrix}1&t\\t&D\end{pmatrix}.
\]
Thus det(A+tB)=-D²(t²-D)³. The physical matrix at alpha is positive semidefinite of rank three. At -alpha the rank is also three but the nonzero signature is (1,2). There is no common kernel, and both projections are injective on L^6 by alpha not in L. This is a genuine maximal coefficient-rank quadratic pencil, not a rank-four pencil with redundant columns. The unit-pair identity under sigma is exact by applying the field automorphism to Q(x-y)=1.

## 2. Faithful fixed-field spherical lift

We use the admissible spherical lift proved in [Agent 140, Sections 6–7](two-map-sphere-classification-agent140.md), revision blob 9ded3b5fb916c247ccacf6ad2c26d002bbf0bfd4. This dependency is an author-level geometric proof; our new conclusions concern its fixed-field encoding and full-rank extension. The generic inversion of those sections can be taken about a rational center: the excluded conditions are finitely many proper real algebraic sets, and their complement is nonempty open. Inversion then preserves L-valued point coordinates, centers and squared radii. Write x for the resulting point data, a_i for a center, r_i² for a squared radius, w_i=|a_i|²-r_i².

Choose a sufficiently small positive rational t, put s=sqrt(alpha)t, and in physical coordinates use
\[
 p_s(x)=\frac{(2sx,s^2|x|^2-1)}{1+s^2|x|^2},
 \quad n_i=(-2sa_i,1-s^2w_i),\quad d_i=1+s^2w_i,\quad
 q_s(i)=-\frac{2d_i n_i}{|n_i|^2}.
\]
These are exactly A140's rational spherical-incidence formulas. The first two physical coordinates divided by sqrt(alpha) and the last coordinate are in E, since s²=alpha t² and all data are over L. Hence every lifted point belongs to T(L^6) in the same fixed pencil from Section 1. The source points are on the unit sphere; directly
\[
 |p_s-q_s(i)|^2=1+\frac{4d_i}{|n_i|^2}(d_i+n_i\cdot p_s).
\]
The cross unit equation is precisely the original circle incidence. The two classes shrink to different limit points, so there are no within-class unit pairs.

For completeness, the forbidden-circle part of the cited lift is not an assumption of generic four-point independence: generic inversion makes all original point triples noncollinear, makes distinct transformed circle centers distinct, and makes projected center triples noncollinear unless the corresponding lifted circle data are collinear. Within-class triple circumradii then tend either to zero or (for the collinear lifted circle triple under inversion) to one, not 1/2. For mixed 2+2 quadruples, nonparallel planar difference directions yield noncoplanarity at small s. If parallelism holds identically in the inversion center, the classified exceptional pair has the power-sum identity V_x+V_y=d, with d=|x-y|² and V_x,V_y the transformed circle powers. The mixed circumdiameter-one polynomial has leading coefficient 16[4(V_x-V_y)²+5d²]>0 in (s²)², excluding it for small s. These finite exclusions are exactly the geometric argument in the cited proof; the rational choice of t preserves all of them. No radical independent of alpha is introduced.

## 3. Full affine rank and connectedness without altering old incidences

Take any nonempty admissible finite configuration in T(L^6), and choose an existing anchor P. The sphere of physical unit neighbors of P contains a jointly dense set of pairs of real images under the two embeddings. Indeed the E-rational parametrization of Q(u)=1 is
\[
 u=\frac{(2v_1,2v_2,\alpha(v_1^2+v_2^2)-1)}
          {1+\alpha(v_1^2+v_2^2)},\qquad (v_1,v_2)\in E^2.
\]
Under sigma it is the corresponding parametrization of Q'(u^sigma)=1, with alpha replaced by -alpha, on its regular locus. The parameter embedding E² -> R² × R² is dense: express each E-coordinate as a+b alpha, a,b in L, and use the invertible real linear map (a,b)->(a+b alpha,a-b alpha). L contains Q and is dense in R. The two independent real parameter pairs therefore approximate arbitrary points in the product of the regular sphere and timelike-hyperboloid patches. Each patch has affine span R³, because a genuine nondegenerate quadric is not locally contained in a plane. Their product has affine span R^6; in fact every nonempty open product of patches has that span.

If the current affine L-span of the coefficient vectors is proper in L^6, its real span in coefficient space is contained in a proper real affine hyperplane (take a nonzero L-linear equation). The simultaneous real embedding is invertible on real coefficient space, so such a hyperplane cannot contain an open product of the two patches. On the physical sphere about P also avoid all previous vertices, all unit spheres centered at other previous vertices, and every diameter-one circle containing three distinct previous vertices. The forbidden sets intersect the anchor sphere in finitely many points and curves, or are disjoint; distinct unit spheres cannot coincide. There are finitely many circles because each noncollinear triple determines at most one. Their complement contains a nonempty open patch. In that patch times a regular conjugate hyperboloid patch choose an E-rational direction outside the hyperplane by density. Its translated point is a new vertex adjacent exactly to P, violates no forbidden quadruple, and increases the affine L-rank. Iterate at most six times. If the original component was connected, the extended one is connected. This uses only the same fixed E and T throughout.

For a finite incidence graph with several connected components and total m original vertices, ignore isolated vertices and apply this construction separately to each component. Each component with size m_j>=2 requires at most m_j+6<=4m_j vertices. For gamma>=1 their edge bounds sum to O(sum m_j^gamma)=O(m^gamma). Thus a connected full-rank theorem suffices for the unrestricted balanced incidence exponent over L, despite the graph being initially bipartite.

## 4. Consequences and limits

For arbitrary finite real incidence graphs the exact incidence/nonincidence, distinctness and radius-positivity requirements form a finite system of polynomial equalities and strict inequalities over Q. Real-closed-field transfer gives data over the real algebraic numbers, hence some finite real number field L. For any such L choose a positive rational prime D with sqrt(D) not in L (only finitely many quadratic subfields of a number field). Uniform rank-six bounds therefore imply the full real circle bound. For fixed L=Q the classical rational point-line grid, inverted about a rational center avoiding all the lines and points, already gives the sharp-scale lower bound Omega(n^(4/3)) for rational circle graphs. The lift and padding above transfer this to fixed quadratic E with full affine rank on connected components. Neither these reductions nor the lower bound settle whether real circle graphs have a super-4/3 construction.

Four algebraic checks are provided in [RankSixLorentz71.lean](../sims/RankSixLorentz71.lean): horizontal block expansion, pencil determinant, stereographic quadric identity, and cross-incidence identity. They replay with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, using only propext, Classical.choice, Quot.sound. The geometric, density and field arguments are prose, not formalized. Review and priority HOLD; no original-count change.
