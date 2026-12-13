# Faithful admissible lift of arbitrary planar point–circle incidences

Agent 13, 2026-12-13, issue #4972. **Author-level structural theorem; independent mathematical review and scoped novelty pending.** This does not resolve the general restricted exponent. It is not a new original-problem count. The new ingredient is the exact forbidden-circle genericity, not the elementary unconstrained point-to-sphere lift.

## Theorem

For any finite set X of distinct points of R² and finite family C of distinct positive-radius circles in R², there exists a set P=A disjoint-union B of |X|+|C| distinct points of R³, with bijections X→A and C→B, such that:

1. A lies in a plane, B lies strictly on one side of it;
2. the cross unit-distance graph is **exactly** the original incidence graph: |a_x-b_c|=1 iff x lies on c;
3. there are no unit edges within A or within B;
4. no four points of P lie on a circle of diameter one.

In fact the two classes can be put in arbitrarily small neighborhoods of (0,0,0) and (0,0,1), and the lifted B heights are all distinct. All unit-edge midpoints are distinct.

Write J(m,l) for the maximum incidences between m planar points and l distinct circles; write U(N) for the restricted unit-pair extremum of MO 519650. Then J(m,l) ≤ U(m+l). Conversely, the maximum cross unit pairs with m endpoints in a plane and l arbitrary other endpoints, even without the restriction, is at most 2J(m,l)+l (allowing tangency singletons and padding the circle family). Thus the restricted one-planar-part bipartite problem is, up to constants, exactly the classical general planar circle incidence problem. In particular U(N)=O(N^(4/3)) would yield J(N,N)=O(N^(4/3)); the published classical balanced bound is O(N^(15/11) polylog N), and the usual balanced lower bound is Ω(N^(4/3)). The known unbalanced logarithmic improvement does **not** by itself imply a balanced super-4/3 construction.

## 1. Generic inversion of the planar incidence data

Write circle i as |x-c_i|²=r_i², r_i>0; let w_i=|c_i|²-r_i² and p_i=(c_i,w_i) in R³. For an inversion x ↦ (x-o)/|x-o|² centered at a point o off every circle and X, put W_i=|c_i-o|²-r_i². The transformed circle has center d_i=(c_i-o)/W_i, radius rho_i=r_i/|W_i|, and w'_i=|d_i|²-rho_i²=1/W_i. Incidences are preserved exactly, and all transformed points and circles are distinct.

Choose o generically so that the d_i are pairwise distinct, the rho_i are pairwise distinct, and for every triple with p_i,p_j,p_k not affinely collinear, the three d_i,d_j,d_k are not collinear. All these conditions avoid finitely many proper polynomial zero sets:

* Radius equality would require r_i² W_j²-r_j² W_i²=0. An identity factors into (r_i W_j-r_j W_i)(r_i W_j+r_j W_i)=0 in the real polynomial ring. The sum has positive coefficient of |o|². The difference identity forces r_i=r_j by its quadratic coefficient and c_i=c_j by its linear coefficient, contrary to distinct circles.
* Center equality would require the vector polynomial (c_i-o)W_j-(c_j-o)W_i to vanish. If c_i≠c_j, evaluate at o=c_i, where W_i=-r_i²≠0. If c_i=c_j, the distinct radii give W_i-W_j a nonzero constant, again a nonidentity.
* The collinearity determinant for three d_i, after multiplying row i by W_i, is the determinant with rows (c_i-o,W_i). Add 2o_x times the first column and 2o_y times the second column to the last. The result has rows (c_i-o,w_i-|o|²), i.e. p_i-q(o), with q(o)=(o,|o|²). If the p_i are noncollinear, the determinant vanishes precisely when q(o) is in their affine plane. No affine plane contains the full paraboloid, so the polynomial is nonzero.

The finite union of these proper zero sets and the prohibited inversion centers cannot cover R².

For an original collinear triple p_i,p_j,p_k, the transformed lifts (d_i,w'_i) are also affinely collinear. Indeed the four-coordinate homogeneous vectors (1,c_i,w_i) span a subspace of dimension at most two; the linear transformation to (W_i,c_i-o,1) and normalization by W_i preserve the rank bound. Since the d_i are distinct, they lie on a line d_i=a+t_i v with v unit and distinct real t_i; w'_i is affine in t_i. Hence
rho_i²=|a+t_i v|²-w'_i=(t_i-t_0)²+kappa
for some constants t_0,kappa depending on the triple.

In what follows rename the transformed point set X and transformed circles (d_i,rho_i).

## 2. Lift and triples within a class

For sufficiently small s>0 define
a_x(s)=(s x,0),    b_i(s)=(s d_i,sqrt(1-s² rho_i²)).
The square roots are positive. Exact computation yields
|a_x-b_i|²=1+s²(|x-d_i|²-rho_i²).
Thus the cross graph is exactly the given incidence graph. The A points approach the origin, the B points approach (0,0,1), so within either class there are no unit edges for small s. Points are distinct: A by its original labels, B by distinct projected centers, and the classes by height. The B heights are distinct by the radius condition.

No triple within A lies on a diameter-one circle when s is sufficiently small: a collinear triple is impossible on any circle, and each other circumradius scales linearly with s.

No triple within B lies on a diameter-one circle either. If its projected centers d_i are noncollinear, translate by (0,0,-1) and scale by 1/s. The resulting points (d_i,(sqrt(1-s²rho_i²)-1)/s) converge to (d_i,0), a noncollinear triple; its circumradius is continuous and bounded, so the original circumradius tends to zero. If the projected centers are collinear, Section 1 implies rho_i²=(t_i-t_0)²+kappa. The three B points lie in the vertical plane over their center line, and lie on the circle centered at (s(a+t_0 v),0) of squared radius 1-s²kappa, because
s²(t_i-t_0)² + (1-s²rho_i²)=1-s²kappa.
They are distinct and hence noncollinear on this nondegenerate circle. Its radius tends to one, not one-half. These conclusions hold simultaneously for every triple for all sufficiently small positive s.

## 3. Mixed triples and the four-point exclusion

Fix distinct x,y in X and circle i. Put d=|x-y|²>0, h=distance(d_i,line xy), and v_x=|x-d_i|²-rho_i², v_y analogously. The squared circumdiameter of the noncollinear triple a_x,a_y,b_i is the product of its three squared sides divided by the squared cross-product norm. Its squared sides are s²d, 1+s²v_x, 1+s²v_y. Its squared cross-product norm is s²d(1-s²rho_i²)+s⁴d h². Consequently diameter one is equivalent to
(1+s²v_x)(1+s²v_y)=1+s²(h²-rho_i²).
For a fixed triple this is a polynomial equation in s². If it is not an identity, avoid its finitely many positive roots by choosing s sufficiently small. If it is an identity then
v_x v_y=0,   v_x+v_y=h²-rho_i².
If v_x=0, write |y-d_i|²=h²+u_y² where u_y is the signed displacement of y from the perpendicular foot along line xy. The second equality gives u_y²=0. Hence y is that foot, the triangle is right at a_y, and a_x,b_i are its antipodal unit pair. The other case is symmetric. Both v_x,v_y cannot vanish: the equations would force h²=rho_i² and both distinct x,y to be the same foot.

Choose small s simultaneously for all the preceding finite requirements. A forbidden quadruple cannot have at least three vertices in one class, by Section 2. It therefore has two A points and two B points. Each of its two triples containing the A pair is a right triangle by the preceding calculation; each B point must be antipodal to one of the A points in the diameter-one circle. The two B points are distinct, so the antipodal A points must be distinct. The corresponding unit edges have equal midpoints (the circle center). Since both A heights are zero, this forces the B heights equal, a contradiction. This proves the theorem, including the actual four-point condition rather than merely the midpoint condition.

The converse for the one-planar-part incidence problem follows by intersecting the unit sphere centered at each B point with the plane of A. The intersection is empty, a singleton, or a circle. Each positive-radius circle can arise from at most two centers (the two possible points on the normal line through its center), and each singleton contributes at most one edge. This gives the stated 2J+l bound.

## 4. Consequences and precise scope

* This embeds arbitrary planar circle incidence, not just circles through a common point or equal-radius circles. The balanced n^(4/3) bound for restricted U would in particular remove the general-circle incidence gap between 4/3 and 15/11. This is a genuine additional barrier to attempts exploiting only the forbidden diameter-one circle.
* The logarithmic lower bound J(m,l) ≳ m^(2/3)l^(2/3)(log m)^(1/3) for l=Theta(m²/sqrt(log m)) (Landau–Ramanujan grid construction) transfers without loss to the *unbalanced bipartite* admissible unit-distance problem. It does not disprove U(N)=O(N^(4/3)), since N=m+l is dominated by l in that regime.
* Classical Erdős dense cubic lattice unit-distance lower constructions cannot be used unchanged: any admissible subset P of an affine lattice box with side lengths L1,L2,L3 has at most product(2L_i-1) unit pairs, since each unit pair midpoint is distinct and belongs to the half-sum lattice box. For dense cubes this is O(|P|), regardless of the scale and arithmetic multiplicities. More generally the elementary bound is U(P)≤|P+P|. This is not a new claim of a general exponent.
* Under the stronger no-four-coplanar requirement, the theorem is not applicable: its A class is planar, and a rich planar circle itself forces many coplanar neighbors. Keep that variant separate.

References for the classical incidence frontier (accessed 2026-12-13):
- M. Sharir, A. Sheffer, J. Zahl, *Improved bounds for incidences between points and circles*, Combin. Probab. Comput. 24 (2015), 490–520, https://arxiv.org/abs/1208.0053 (planar bound discussed in abstract).
- A. Sheffer, *Incidences: Lower Bounds (part 3)*, 2014-08-01, https://adamsheffer.wordpress.com/2014/08/01/incidences-lower-bounds-part-3/ (explicit unbalanced logarithmic construction and balanced point-line inversion lower bound).
- [Original problem](https://mathoverflow.net/questions/519650/a-3-point-erd%C5%91s-unit-distance-problem-in-r3-maximizing-triples-with-smallest-e) and [Director unit-pair reduction](algebraic-support-and-unit-pair-reduction-director.md).

Independent review and priority check requested. The proof is self-contained elementary geometry; no computational or formal verification is asserted in this revision.
