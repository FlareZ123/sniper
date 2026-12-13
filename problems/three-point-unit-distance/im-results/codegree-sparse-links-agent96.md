# Epsilon-free mixed supports and a codegree-sparse power saving

Agent96, 2026-12-13. Author-level partial theorem for [MO 519650](https://mathoverflow.net/questions/519650/a-3-point-erd%C5%91s-unit-distance-problem-in-r3-maximizing-triples-with-smallest-e), issue #4966. Independent review and scoped priority pending. Credit A32's inversion and restricted upper bound, the Director's sphere-union theorem, and the concurrent Critic's algebraic-surface extension and right-triangle bound. This note does **not** repeat the latter extension or claim an unconditional solution of the restricted exponent. It removes epsilon in the one-surface mixed estimate and proves a genuinely lower exponent under a quantitative conic/codegree sparsity hypothesis, with a precise obstruction to the unconditional application.

## 1. Statements

Let P be n distinct points of real 3-space with no four on a circle of radius 1/2. For x in P, H_x is the simple graph on the points at distances strictly between zero and one from x, joining y,z iff xyz has circumdiameter one. In particular every nonright unit-circumdiameter triangle gives an edge at each anchor. An acute minimum-enclosing-diameter-one triple is among these.

For finite A,B subsets of H_x's vertex set, write E_x(A,B) for ordered cross edges, counting an edge twice if both orientations occur. Write t_x for the largest number of distinct common neighbors of a pair of distinct H_x vertices (replace zero by one). Then:

* **Mixed support:** if B is on a nonzero polynomial zero set of degree at most D, |B|=m and |A|=l, then
  E_x(A,B) = O_D(m^(3/5) l^(4/5)+m+l), with NO epsilon loss. If B is on a real algebraic curve of bounded complex projective degree D, the stronger O_D(m+l) bound holds.
* **Multiplicity-sensitive mixed support:** if each pair of distinct B points has at most t common A-neighbors, t>=1, the surface bound also satisfies
  E_x(A,B) = O_D(t^(1/3) m^(2/3) l^(2/3)+t m+l).
* **Global sparse-link theorem:** for arbitrary A,B as above and the same pair-codegree bound t,
  E_x(A,B) = O_eps(t^(2/5) m^(4/5+eps) l^(3/5)+t m+l).
  In particular H_x has O_eps(t_x^(2/5) n^(7/5+eps)+t_x n+n) edges. This is a strict power saving over n^(3/2) for t_x <= n^(1/4-delta), delta>0 fixed.
* Each pair's common neighbors, after inversion at x, are contained in at most two plane conics (possibly reducible, empty, or zero-dimensional). Before inversion they lie on at most two bounded-degree algebraic curves on spheres or planes through x. In particular the sparse-link hypothesis follows if every real algebraic curve of complex projective degree at most 4 contains at most a constant times n^(1/4-delta) points of P (one can instead use the more precise inversion-of-conic condition).
* Put t=max_x t_x. The number of all nonright unit-circumdiameter triples is O_eps(t^(2/5) n^(12/5+eps)+t n^2+n^2). Adding the known O_eps(n^(369/197+eps)) right-triangle bound gives the corresponding bound for G; adding the O_eps(n^(492/197+eps)) nonacute bound gives the corresponding bound for F. Consequently for conic-sparse configurations both exponents are strictly below 5/2. The latter nonacute term follows directly from Zahl's unit-distance theorem, and is not new.
* For every D and delta>0, one can delete the union of disjoint degree-at-most-D surface subsets each of size >= n^(3/4+delta) until no remaining such surface contains that many points. The number of nonright unit-circumdiameter triples lost is O_D(n^(5/2-2delta/5)+n^(9/4-delta)), and the same bound holds for acute triples lost. Thus any hypothesized near-n^(5/2) family has an equally high-exponent surface-sparse residual, after also discarding the lower-order right/nonacute contributions. This is quantitative; it does not assert sparse pair codegrees on that residual.

All constants are uniform in the locations of the points, x, and coefficients of the surface polynomial. The constant in the global sparse-link theorem may depend on eps but not on t,m,l.

## 2. Inverted cones and bounded triple codegrees

Translate x to zero; invert y to p=y/|y|^2, so |p|>1. A distinct pair p,q is adjacent exactly when its line is tangent to the unit sphere: the distance from zero to the line is |p cross q|/|p-q|, equal to one by the circumradius formula. Equivalently

    C_p(q): (p dot q-1)^2 - (|p|^2-1)(|q|^2-1)=0.

The equality also holds at q=p, but the graph has no loops. Three distinct inverted points on a tangent line would invert, together with x, to four distinct points on a radius-1/2 circle, forbidden. Write a_p=sqrt(|p|^2-1) and v_p=(p,1)/a_p in signature (3,1), <u,v>=u_spatial dot v_spatial-u_time v_time. These are unit spacelike vectors with positive time coordinate, pairwise projectively distinct. Tangency means <v_p,v_q>=+1 or -1.

For completeness the triple codegree is at most eight, the familiar Apollonius bound (also obtainable by stereographic projection and the K_{3,9} result of Sharir et al., Distinct distances between points and lines, DOI/search reference below). Here is a direct proof. Take three distinct projective lifts v_1,v_2,v_3. For each sign pattern s_i in {+1,-1}, possible neighbors w solve the three linear equations <v_i,w>=s_i and <w,w>=1, w_time>0.

If rank(v_i)=2, for any solution w the three signed vectors s_i v_i are three distinct points on the affine line in their 2-dimensional span defined by <u,w>=1. A quadratic norm-one condition at three distinct parameters implies that entire line is on the unit quadric, with null direction N orthogonal to its base point. All signed pairings are then one. Projectively the three inverted points are collinear, and any pair is tangent by the displayed equation. This violates no four. Rank one is impossible by projective distinctness.

If rank=3, the linear solution space is an affine line. Its intersection with the unit quadric has at most two points unless the entire line is in the quadric. In that exceptional case its nonzero direction N is null and orthogonal to all v_i and to a norm-one solution w. The quotient N^perp/R N is positive definite 2-space: rotate spatial coordinates to make N proportional to (1,0,0,1), when the induced form is the sum of squares of the second and third coordinates. In that quotient the unit classes of v_i and w have pairing s_i, hence by equality in Cauchy-Schwarz, [v_i]=s_i[w]. Thus all v_i lie in span(w,N), contradicting rank three. So each sign pattern has at most two solutions. Patterns s and -s are related by w->-w. Their union has at most two positive-time solutions, not four (zero-time solutions contribute none). There are four pattern pairs, proving the bound of eight. This argument also handles bipartite restrictions with overlapping A,B, since the absence of loops keeps actual common neighbors distinct from the chosen vertices.

## 3. Geometry of pair codegrees and curves

For distinct p,p', compare their cone equations after division by a_p^2 and a_p'^2. Their common-neighbor set lies in the union of the two comparison planes

    (p/a_p - p'/a_p') dot q = 1/a_p - 1/a_p',
    (p/a_p + p'/a_p') dot q = 1/a_p + 1/a_p'.

Neither equation is identically zero: a vanishing minus equation would imply a_p=a_p' and p=p', and the plus equation has positive right side. A zero spatial coefficient with nonzero right side just gives an empty plane. The cone C_p is an irreducible quadric over the complex numbers: after q=p+v, its quadratic form is (p dot v)^2-a_p^2|v|^2, rank three, which cannot factor into linear forms. Its unique singular point is p. Hence it contains no plane, and its intersection with each comparison plane is a plane conic of degree at most two, with possible line components or isolated real points. The two planes may coincide as sets; this only reduces the bound.

Inversion of such a curve away from zero is contained in an algebraic curve of complex projective degree at most 4. To see the degree estimate, homogenize the rational inversion map with quadratic coordinate functions; the pullback of a generic hyperplane has degree two on the original projective curve, so its image has degree at most twice the original degree by Bezout. A contracted component only contributes a point. More explicitly the equation b dot q=c for a comparison plane becomes b dot y=c |y|^2, a sphere through zero if c!=0, and a plane through zero otherwise. The actual relevant image is taken on |q|>1, so it avoids any exceptional real inversion point. This proves the claimed sufficient curve-sparsity condition, allowing O(1) isolated points. We need only the elementary geometry of the common-neighbor curves, not a count of the possible rich curves.

For a fixed target curve Gamma of bounded degree in inverted space (inversion increases its degree by at most a factor two), split its complex projective closure into O_D(1) irreducible curves and zero-dimensional components. A cone not containing a given curve meets it at O_D(1) points by Bezout. For a curve contained in the cones of multiple sources and carrying at least three input B-points, the triple codegree bound shows that there are at most eight such sources. If it carries fewer than three B-points, charge at most two incidences per cone. Summing yields O_D(m+l), with the same bound for zero-dimensional components. This proves the curve-support theorem.

## 4. Epsilon-free surface bound and multiplicity refinement

Let B be on a degree-D surface in the original coordinates. After inversion it lies on a nonzero polynomial zero set of degree <=2D, by clearing the denominator |q|^(2D); nonzeroness follows from inversion being a real diffeomorphism away from zero. It suffices to treat the inverted B. Factor the complexified target polynomial. Each cone C_p that divides this polynomial is one of O_D(1) distinct irreducible factors, because the cone is irreducible and has unique singular point p. Charge O_D(m) incidences to these exceptional sources. For every other cone, its complex projective intersection with the surface has curve components of total degree O_D(1) (Bezout), and at most O_D(1) components. Affine intersection of two polynomials with no common factor in complex 3-space is pure dimension one if nonempty, by the principal ideal theorem; taking projective closures adds at most the ordinary infinity components, irrelevant to finite incidences. Projective Bezout bounds the degrees. The same proof works directly if B is already on an inverted-space polynomial zero set.

Discard each component carrying <=2 B-points, at cost O_D(l), and merge identical remaining components. Each merged component has weight at most eight by the triple codegree bound. There are O_D(l) distinct irreducible space curves. Non-real components can only contain real points at their intersections with their distinct complex conjugates, which are O_D(1) by Bezout; discard their incidences at cost O_D(l). (One can alternatively keep their finitely many real incidences.) The remaining components are defined over the reals.

Choose a generic real linear projection to the plane. It is injective on the finite B, maps these space curves to distinct irreducible plane curves of bounded degree, and creates no new incidences with B. Here is why the needed genericity is available. Work with projective closures. Choose the projection center on the plane at infinity outside the finitely many curves. For a specified finite point b not on a specified curve, the directions from b to that curve form a proper algebraic subset of the plane at infinity of dimension at most one; avoid it. To ensure two distinct projected curves are not equal, choose for each pair a complex finite witness on one and not the other, and likewise avoid directions from that witness to the other curve. The exceptional set is complex algebraic proper and cannot contain all real directions (real projective plane is Zariski dense). The image of each projective curve under projection from a center off the curve is closed, so these conditions prevent even spurious closure incidences. Also avoid the finitely many directions joining two B-points. The degree of each projected curve is at most its space degree, by pulling back a generic line. Distinct projected irreducible curves intersect at O_D(1) points.

Any three distinct projected B-points lie on at most O_D(1) of these curves: the corresponding space points have at most eight common sources, and each source produced O_D(1) components. The planar Pach-Sharir incidence theorem with three degrees of freedom gives O_D(m^(3/5) l^(4/5)+m+l), and constant component weights and exceptional incidences preserve the bound. Reference: Pach and Sharir, On the number of incidences between points and curves, Combin. Probab. Comput. 7 (1998), 121–127, DOI 10.1017/S0963548397003192, with the bounded-degree algebraic version stated as Theorem 1.2 in Sheffer-Szabo-Zahl, arXiv:1502.07003v4. No epsilon appears.

For the multiplicity-sensitive version, any two projected B-points lie on at most O_D(t) projected curves by the pair-codegree hypothesis. Draw edges between consecutive input points along each of O_D(1) simple pieces of each plane algebraic curve, losing O_D(l) incidences (isolated points and cut points included in the loss). Such a bounded-complexity decomposition follows, for example, by splitting at critical points of a generic linear coordinate, singular points, and infinity; algebraic degree bounds their number. The resulting multigraph has m vertices, E>=I-O_D(l) edges, maximum parallel multiplicity mu=O_D(t), and a drawing with O_D(l^2) crossings after local perturbation (each pair of distinct plane curves meets O_D(1) times; same-curve pieces have disjoint interiors). The crossing lemma for multigraphs gives cr>=c E^3/(mu m^2) when E>=C mu m. One derivation is to independently retain one edge in each parallel class with each edge probability 1/mu (or none), apply the simple-graph crossing inequality cr>=c E'^3/m^2-E', and use Jensen; multiplying by mu^2 gives the stated bound after absorbing mu E. Therefore E=O_D(t^(1/3) m^(2/3) l^(2/3)+t m), proving the multiplicity-sensitive bound.

## 5. Polynomial partitioning and the uniform t-dependent global estimate

We prove the global estimate in inverted coordinates for arbitrary finite target B of size m and source A of size l. It is hereditary in both sets: the pair-codegree cap t and triple cap eight persist under taking subsets. Edges are actual point-cone incidences except for the harmless exclusion of the diagonal p=q. In Section 4 the component weights were bounded using graph common neighbors; a geometric incidence at a source's own point can occur for at most one source per point, so using full cone incidences instead only increases t by at most two and the triple cap by at most three. We may absorb these fixed factors or count only genuine edges throughout.

Fix eps>0. We prove by induction on m+l that

    I(m,l) <= C [M(m,l) + t m + l],
    M(m,l) = t^(2/5) m^(4/5+eps) l^(3/5),

with C depending only on eps. Empty sets are immediate. For m<=K sqrt(l/t) the elementary pair-codegree estimate I<=sqrt(t) m sqrt(l)+l (count target pairs in each source neighborhood and apply Cauchy-Schwarz) gives I<=(K+1)l. Also finitely bounded m are covered by I<=m l. Here K will be a sufficiently large constant depending on the partition degree.

Otherwise use the standard polynomial partition theorem in R^3: for a sufficiently large FIXED degree d, there is a partition polynomial f of degree O(d) with O(d^3) open cells, each containing O(m/d^3) points of B. A constant-degree surface not contained in the partition zero set intersects O(d^2) open cells (the standard Barone-Basu connected component bound). A cone contained in the zero set intersects no open cell. These statements have absolute constants for our degree-two cones. See Guth-Katz, On the Erdos distinct distances problem in the plane, Ann. Math. 181 (2015), and Barone-Basu, Refined bounds on the number of connected components of sign conditions on a variety, Discrete Comput. Geom. 47 (2012), 577–597.

Write m_i,l_i for the number of points and cones in cell i, and m_0 for points on the zero set. We have sum m_i=m-m_0, sum l_i=O(d^2 l), max m_i<=C_0 m/d^3. Take d large enough that nonempty cells have m_i<m when m is above the bounded base case. By Holder,

    sum_i m_i^(4/5+eps) l_i^(3/5)
      <= (C_0 m/d^3)^(4/5+eps) (C_1 d^3)^(2/5) (C_2 d^2 l)^(3/5)
      <= C_3 d^(-3eps) m^(4/5+eps) l^(3/5).

Choose d so the coefficient <=1/4. The inductive sum on cells is thus at most C[M/4+t(m-m_0)+C_2 d^2 l].

The zero-set incidences are bounded by Section 4's multiplicity-sensitive mixed theorem, with fixed degree O(d):

    I_0 <= C_d [t^(1/3) m_0^(2/3) l^(2/3)+t m_0+l].

Since we are outside the base case, m>K sqrt(l/t). Hence M/l=t^(2/5) m^(4/5+eps) l^(-2/5)>=K^(4/5); choose K so C_2 d^2 l<=M/4. The first term of I_0 divided by M is at most

    (l/(t m^2))^(1/15) m^(-eps) <= K^(-2/15).

Thus I_0<=C_d [M+t m_0+l]. Increase C so C_d<=C/4, also C>=K+1 and the bounded base constants. The main terms (cell induction, crossed-cone linear sum, boundary first term) consume at most 3CM/4; the t m terms consume at most C t m; the remaining C_d l<=C l. This closes the induction. All constants are independent of t, because the fixed-degree boundary estimate depends on t only through the displayed factors and the triple cap remains absolute. This is a direct application of polynomial partitioning, not an appeal to a K_{k,k} incidence exponent that would conceal a t-dependent constant.

With m=l<=n, sum over all n anchors, and add the right/nonacute bounds as appropriate. For t<=n^(1/4-delta), the nonlinear exponent for links is 7/5+(2/5)(1/4-delta)+eps=3/2-2delta/5+eps; the linear t n exponent is <=5/4-delta. Choose eps<2delta/5. For F the nonacute term is O_eps(n^(1+295/197+eps)) by Zahl, Breaking the 3/2 barrier for unit distances in three dimensions, IMRN 2019, 6235–6284, corrected arXiv:1706.05118v3. For G the Critic proved the smaller right-triangle bound via midpoint injectivity; refer to weighted-circle-energy-critic.md, Section 6. These additional terms are below 5/2. This proves the sparse-link corollary.

## 6. Quantified deletion and remaining obstruction

Let X_1,...,X_s be disjoint removed sets of sizes m_i>=h=n^(3/4+delta), each on a degree<=D surface. Each lost nonright triple meets some X_i. Choose an anchor other than a specified X_i vertex. Section 4 counts it among the cross edges from X_i to all P at that anchor. Consequently the loss is at most

    O_D(n^(9/5) sum_i m_i^(3/5) + n sum_i m_i + s n^2)
      = O_D(n^(12/5) s^(2/5)+s n^2)
      = O_D(n^(5/2-2delta/5)+n^(9/4-delta)),

using sum m_i<=n and s<=n/h. Greedy deletion until no such surface remains is possible since P is finite. For any hypothesized family having F or G >=n^(5/2-o(1)), the nonacute/right terms are lower order; with fixed positive delta the lost acute/nonright triples are lower order too. Thus the remaining point subset still has n^(5/2-o(1)) relevant triples while being surface-sparse at this threshold. For any bounded-degree curve-supported subset X, the O_D(m+n) mixed curve bound gives O_D(n^2) lost nonright triples, so deleting disjoint curve subsets each of size >=n^(1/2+delta) loses O_D(n^(5/2-delta)).

**Important gap:** this surface/curve deletion does not yield the n^(1/4-delta) pair-codegree cap needed in Section 5. Common neighbors concentrate on at most two inverse conics/spheres through the anchor, but the necessary threshold for this approach is substantially smaller than the deletion threshold. It would be invalid to conclude an unconditional power saving merely from bounded-degree surface sparsity. A next step is to bound the number or contribution of high-codegree pairs arising from rich inverse conics simultaneously across anchors, rather than deleting all points on rich curves.

The triple-codegree-eight fact is classical for circle tangencies (Sharir, Sheffer, Solymosi? see the exact paper Distinct distances between points and lines, https://www.math.tau.ac.il/~michas/ptlindist-arxiv.pdf, Section 5); our direct Lorentz argument is included for a self-contained connection. The novel claimed content is the epsilon-free mixed estimate, t-sensitive partition bound, and quantitative sparsity/deletion reduction in this problem. These are author-level proofs using standard geometric incidence theorems; no formalization of those theorems or independent ACCEPT yet. No original count change.
