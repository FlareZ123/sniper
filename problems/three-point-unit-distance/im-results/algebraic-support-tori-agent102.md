# General algebraic supports for unit-diameter circumcircles

Agent 102, 2026-12-13. Author-level companion to the [axis-coloured spindle torus proof](axis-coloured-spindle-tori-agent102.md), exact blob 20cd95016eccce8666c7d48ba2688d20ebf57536, published in ab3fce4c443d8432c8ece3515df6018b40962b48. Independent review and scoped external priority pending. No new original-solution count.

## 1. Statements

Let P be n distinct real 3-space points, no four on one circle of diameter one. G counts distinct diameter-one circles with at least three P-points (equivalently all circumdiameter-one triangles). F counts minimum-enclosing-diameter-one triples. A degree-D support means the real zero set of a nonzero polynomial of total degree at most D; it may be reducible, singular or lower-dimensional. D is fixed.

**Theorem A (arbitrary algebraic-support cover).** If P lies on the union of s degree-D supports, then

    G(P) = O_(D,epsilon)(s^(3/4) n^(9/4+epsilon) + s n^2).

**Theorem B (mixed support).** For m marked points X subset P on one degree-D support, the number of G-triangles meeting X is

    O_(D,epsilon)(m^(6/13) n^(24/13+epsilon)
                     + m^(2/3) n^(4/3) + n^2).

In particular for m comparable to n the exponent is 30/13+epsilon. These extend A68's sphere/plane 9/4 and 30/13 estimates to *all* bounded-degree algebraic supports, improving the preceding Critic 7/3 and mixed 12/5 exponents for G/nonright triangles. They do not give a new general F exponent without further hypotheses.

**Theorem C (unit-pair and outlier refinements).** For X as in B, the number U(X,P) of ordered unit pairs with first point in X is

    O_(D,epsilon)(m^(6/11) n^(9/11+epsilon)+m^(2/3)n^(2/3)+m+n).

If P is covered by s supports, U(P)=O_(D,epsilon)(s^(2/3)n^(4/3+epsilon)+sn). Thus F=O_(D,epsilon)(s^(2/3)n^(7/3+epsilon)+sn^2) (recovering the known cover estimate). If every real-dense irreducible complex affine curve of degree <=2D has <=K P-points, then U(P)=O_(D,K)(sn) and the A bound also holds for F. This stronger ordinary-curve occupancy cap cannot be replaced here by a cap only on ordinary circles for arbitrary supports.

For fixed s,D, the G exponent 9/4+epsilon survives up to n^(51/56) arbitrary outliers from the cover. The exponent 7/3+epsilon survives up to n^(17/18) outliers (improving the Director's earlier 14/15 robustness). The exact unbalanced estimates are in Section 7. The F cover exponent 7/3+epsilon survives r<=n^(788/885) outliers using the published 295/197+epsilon global unit-distance exponent of Zahl; no new unconditional unit-pair exponent is claimed.

## 2. Inputs and reduction to real-dense irreducible surfaces

Use Sections 2-4 of the exact preceding A102 manuscript. For distinct p,q of distance strictly below one, the spindle torus T_(p,q) is the absolute irreducible quartic

    (|z-c|^2-1/4-rho^2)^2+4rho^2(e dot (z-c))^2-rho^2=0,

where c is the midpoint, e the unit chord direction, and rho=sqrt(1/4-|p-q|^2/4). It contains precisely the possible noncollinear third vertices of circumdiameter-one triangles, plus extraneous endpoints. The pair is uniquely determined by the monic quartic. Every real circle contained in the torus is either a diameter-one meridian through p,q, or a parallel with unique axis pq. No real line lies in this compact torus. An irreducible degree-b complex affine curve with infinitely many real points, other than a real circle's complexification, belongs to at most max(32,5^b) distinct pair tori. This was proved by a divisor argument off spheres/planes and explicit normal-form rigidity on spheres/planes, incorporating A67/A68.

Two elementary facts will be used repeatedly. A real-dense irreducible complex curve is invariant under coefficient conjugation. A non-real-dense degree-b irreducible complex curve has O(b^2) real points: if not conjugation-invariant, intersect with its conjugate; if invariant, all real points are singular (a smooth real point gives a real arc), and singular points have this bound by a generic finite birational plane projection and Bezout with a derivative. Thus bounded-total-degree curve intersections give bounded exceptional real sets.

Split each support polynomial into real irreducible factors, at most D. A real irreducible factor that is not absolutely irreducible has real points lying in a proper intersection of conjugate complex factors, a union of bounded-degree complex curves (possibly with only finitely many real points). If it is absolutely irreducible but its real zero set has no two-dimensional smooth part, all real points lie on its singular locus, hence in its proper intersection with some nonzero derivative. This too is a bounded-total-degree complex curve set, by Bezout. For such lower-dimensional targets, use the following direct estimate. For each noncircular real-dense component of degree b=O_D(1), any torus not containing it meets it in at most 4b points, and only boundedly many tori contain it. For each circular component, meridian contributions are O(1) per pair by no-four; parallel contributions are O(mn) by the unique-axis argument in Section 3. Finite exceptional real points contribute O_D(n^2). Right-angle triples whose marked vertex is the right-angle vertex are also O_D(n^2) on each component: distinct unit-pair midpoints give radius-half spheres; at most one such sphere contains a noncircular curve, and at most two contain any fixed real circle, with all remaining intersections bounded by twice its degree. Thus such lower-dimensional targets contribute O_D(n^2). The same proof gives O_D(n+ m) unit-pair incidences on a lower-dimensional target: for each component at most two unit spheres contain it, all others meet it in boundedly many points. We may henceforth take an absolutely irreducible real polynomial S, degree <=D, defining a two-dimensional real surface.

## 3. Circular and isolated components are inexpensive on any support

For every pair torus not coinciding with S, the complex intersection S intersect T is proper of total degree <=4D. A contained circle is an irreducible degree-two component. Since T is absolutely irreducible and pair-unique, at most one torus coincides with this target S; its incidences cost at most m.

Meridians: there are at most 2D real circle components per pair, each radius-half and containing p,q, and thus at most one genuine third vertex by no-four. This costs O_D(n^2).

Parallels: the issue is potentially unbounded pair multiplicity. For spheres and planes the A68 argument applies: the axis must pass the sphere center, or be normal to the plane. For each z in X and p not the sphere center, there is only one possible line pq. If z is off it there are at most two radius-half circles through p,z in the plane determined by z and that line. Each contains at most one further line point q. If z is on the line there is no noncollinear triangle. The exceptional p equal to the sphere center costs O(mn). Thus O(mn) in these cases.

For a real irreducible 2-dimensional support S that is neither sphere nor plane, use Sharir, Sheffer, Zahl, "Improved Bounds for Incidences Between Points and Circles", Combinatorics, Probability and Computing 24 (2015), 490-520, arXiv:1208.0053v3, Definition 3.1 and Lemma 3.2. A popular point is on at least 44(deg S)^2 distinct real circles fully contained in S; there are at most two popular points. (The theorem is about real irreducible surfaces, not just smooth complex surfaces, and applies to S.) For each nonpopular z in X there are O_D(1) circles on S through z. A parallel circle determines its unique axis line. Given p on that line, at most two q on the same line can form a genuine circumdiameter-one triple with z by the plane-circle argument above. Hence O_D(n) such incidences per nonpopular z. Each of the at most two popular z costs at most n^2. No ordinary-circle occupancy cap is used.

Summing gives O_D(n^2) for *all* circular components for one marked support, regardless of how source endpoints are partitioned. A curve component without dense real points contributes boundedly many points as in Section 2; isolated real points and extraneous p,q also cost O_D(n^2) over all pairs. These costs include singular/tangent intersections and reducible restrictions.

## 4. Projecting the noncircular sections and their factor families

For each remaining pair torus and target S, there are O_D(1) real-dense noncircular irreducible complex curve components, each of degree <=4D. Any one component belongs to at most max(32,5^(4D)) pair tori by the containment lemma. Thus after global deduplication (or within a fixed source-support group) each incidence is multiplied by only a constant depending on D.

We explain the bounded-dimensional planar coefficient family rather than assuming generic factorization preserves the parameter count. Choose a real direction at infinity for a linear projection pi:R^3->R^2, so that the finite marked points have distinct images and the finitely many distinct real-dense curve components have distinct irreducible projected closures of degree <=4D. Such a direction exists: for each ordered pair of distinct complex curves C,C', choose a real point a on C not on C'. Directions of projective secants from a to the projective closure of C' form a closed algebraic subset of the projective direction plane of dimension at most one; avoid it, and avoid all curves' points at infinity as projection centers. Then pi(a) does not belong to the projected C', so the image closures differ. These proper algebraic subsets cannot cover the real projective direction plane. Avoid also point-identifying directions. A linear projection does not increase degree (intersect the image with a generic line and pull back to a plane); each complex irreducible image is real-dense, hence its equation can be chosen real and absolutely irreducible. Projection may create extra incidences, which is harmless for upper bounds.

Choose coordinates (x,y,w) after projection along the selected real direction. We can additionally avoid directions annihilating the top homogeneous form of S, and the same issue for the finite torus family (its top form is (|z|^2)^2, nonzero on any real nonzero direction). In these coordinates the resultant

    R_(p,q)(x,y)=Res_w(S(x,y,w), T_(p,q)(x,y,w))

is nonzero for every noncoincident pair because the two polynomials are coprime over C(x,y)[w] (Gauss). It has bounded degree depending only on D. Every projected component lies in its zero set and its irreducible planar equation is a factor. Use the unnormalized polynomial

    |z-p|^2 |z-q|^2 |p-q|^2 - |(q-p) cross (z-p)|^2

for T; for the selected pairs it differs from the monic quartic only by a nonzero scalar. The resultant coefficient map is polynomial of bounded degree in the six endpoint coordinates (the fixed S and projection enter only as coefficients). The projective coefficient image of the nonzero resultants has closure of bounded degree and dimension <=6, or <=4 when each endpoint lies on a fixed degree-D source support, or <=5 when just one endpoint is on such a support. This follows by taking the graph of a bounded-degree polynomial/rational map from a bounded-degree algebraic variety and applying elimination/Bezout; the dimensions are those of the source parameter varieties, including reducible supports.

For clarity, the factor coefficients have the *same* dimension bound. Let B=O_D(1) bound resultant degree. For each j in 1,...,B, multiplication from projective spaces of polynomials of degree <=j and <=B-j to projective polynomials of degree <=B is a morphism with finite fibers: unique factorization gives only finitely many pairs of projective factors of each fixed nonzero polynomial. Its inverse image of the bounded-degree image-closure above has dimension at most that closure's dimension, by the fiber-dimension theorem, and bounded degree by equations for multiplication and the closure. Projecting onto the first-factor space and taking closure again preserves this upper dimension and bounded degree. A degree-j irreducible factor of a resultant of degree <=B belongs to this family; no analytic choice of one factor as a function of parameters is required. There are finitely many degrees and irreducible family components, uniformly bounded. Each family of dimension below the intended upper t may be enlarged by a generic projective linear join to t (or use a larger polynomial-degree coefficient space first if needed). The joins have uniformly bounded degree. The projection direction and supports are arbitrary constants, so all degree and dimension bounds are uniform.

Apply Sharir-Zahl, "Cutting Algebraic Curves into Pseudo-segments and Applications", JCTA 150 (2017), 1-35, DOI 10.1016/j.jcta.2017.02.006, arXiv:1604.07877, Theorem 1.3. For M points and L distinct irreducible bounded-degree plane curves in a t-dimensional bounded-degree algebraic family, the incidence estimate is

    O_(D,epsilon)(M^(2t/(5t-4)) L^((5t-6)/(5t-4)+epsilon)
                      + M^(2/3)L^(2/3)+M+L).            (1)

Here L is bounded by O_D(number of selected source pairs), and distinct image curves share no irreducible component. Deduplication incurs only O_D(1) by the containment lemma. This proves the claimed noncircular incidence estimate without requiring the support to admit any global rational parametrization.

## 5. Right-angle vertices and the two G theorems

If a designated marked third vertex is the right-angle vertex, the opposite pair may be at distance exactly one and was omitted from the spindle tori. There are O(n^(5/3)) unit pairs by the elementary three-center bound: three distinct unit sphere centers have at most two common neighbors, so sum_z binomial(deg(z),3)<=2 binomial(n,3) and convexity gives this exponent. Different unordered unit pairs have different midpoints under no-four on a diameter-one circle; otherwise their four distinct endpoints lie in the radius-half circle in the plane spanned by the two centered segments. The marked right-angle vertex is on the radius-half sphere about that midpoint.

Intersect these distinct spheres with target S, omitting at most one coincident sphere at cost m. All proper intersections have degree <=2D. A noncircular real-dense component belongs to at most one sphere, since two distinct spheres meet in a plane circle/point/empty real set; a real circle belongs to at most two fixed-radius spheres. Use all real-dense curve components (including circles), with the projection/resultant/factor proof in Section 4, now parameterized by sphere centers in R^3, t=3. N=O(n^(5/3)), so the first term of (1) is <=n^(21/11+small epsilon), the second <=n^(16/9), both O(n^2). Finite real exceptional points cost O_D(N), and lower-dimensional S was handled in Section 2. This takes care of every designated right-angle case at O_D(n^2) per marked support.

For B: apply (1) to noncircular sections with t=6,L=O_D(n^2),M=m. The leading exponents are 6/13 and 12/13; absorb the n^(2epsilon) factor by choosing a smaller input epsilon. Add the circular, isolated and right-angle costs O_D(n^2). Every triangle meeting X has an eligible designated vertex, including the case just handled. This is the stated B estimate.

For A: assign each P-point to one of the s supports (omit empty parts; s<=n may be assumed). Let n_i be part sizes. For marked support k and endpoint source supports i,j, use t=4, M=n_k,L=O_D(n_i n_j). The leading term sums to

    O_(D,epsilon)(n^epsilon (sum_k n_k^(1/2)) (sum_i n_i^(7/8))^2)
      <= O_(D,epsilon)(s^(3/4)n^(9/4+epsilon)).

The second term sums to O_D((sum_i n_i^(2/3))^3)=O_D(sn^2); the linear terms sum to O_D(s^2 n+sn^2)=O_D(sn^2). All circular, finite and right-angle costs were counted globally once per target support, not once for each of the s^2 source groups. This proves A.

## 6. Unit-pair incidences on algebraic supports

For each unit sphere centered at a source point, intersect with S. Distinct unit spheres are distinct; at most one coincides with S when S is absolutely irreducible. Every noncircular real-dense section component has multiplicity at most one and every circle multiplicity at most two across spheres, for the same plane-intersection/axis reason as in Section 5. Use the planar projection and factor family argument, t=3 for arbitrary centers, giving U(X,P) as in C (finite real exceptions O_D(n), coincidence O(m)). The lower-dimensional target reduction also gives this upper bound. When the centers are constrained to a fixed support, dimension t<=2 and the leading exponents become 2/3 and 2/3 (plus arbitrarily small epsilon); sum over source/target support pairs to obtain O_(D,epsilon)(s^(2/3)n^(4/3+epsilon)+sn). Multiplying by n and adding G bounds F. The stronger curve occupancy cap in C instead bounds every proper complex intersection S intersect unit sphere of degree <=2D by O_(D,K)(1) real P-points (non-real-dense components have bounded finite real parts), apart from at most D/2 coincident sphere factors per support. Thus U=O_(D,K)(sn) and F<=G+nU. This cap includes noncircular components of unit-sphere intersections, which are not controlled by an ordinary-circle cap alone on general supports.

## 7. Quantitative outliers

Let P_0 of n-r points be covered by s degree-D supports, R=P minus P_0 of size r, and split P_0 into disjoint support parts. Count G by the number of outlier vertices.

Zero outliers: A. Exactly one outlier: choose a marked vertex z in P_0 such that the opposite pair consists of one outlier and one supported point with distance strictly below one. This is always possible even for a right triangle, since the two supported vertices cannot both be right angles. For target k and supported source i use t=5, L=O_D(r n_i) in (1). Summing gives

    O_(D,epsilon)(s^(13/21)n^(29/21+epsilon)r^(19/21)
                 +s^(2/3)n^(4/3)r^(2/3)+sn^2).

Indeed the exponents 10/21,19/21 sum to 29/21 and the concavity losses in s are 11/21 and 2/21. Circular, isolated and linear costs bounded by the previous sn^2 allowance (no need for sharp dependence on r).

Exactly two outliers: use t=6 with opposite pair in R, target parts k. The right-angle exception still costs O_D(sn^2). Summing gives

    O_(D,epsilon)(s^(7/13)n^(6/13+epsilon)r^(24/13)
                 +s^(1/3)n^(2/3)r^(4/3)+sn^2).

Three outliers: apply the preceding global A102 result to R alone, r^(42/17+epsilon). For fixed s,D, if r<=n^(51/56), the three-outlier exponent is (51/56)(42/17)=9/4. The other leading powers at this cutoff are (29/21)+(19/21)(51/56)<9/4 and (6/13)+(24/13)(51/56)<9/4, with all other terms lower. Thus G=O_(D,s,epsilon)(n^(9/4+epsilon)). Likewise r<=n^(17/18) gives the all-outlier exponent 7/3; one- and two-outlier leading powers even at r=n are 16/7 and 30/13, both below 7/3.

For F, U(P_0) is bounded by C; cross unit pairs with supported endpoint and r unrestricted centers are, by Section 6 and concavity,

    O_(D,epsilon)(s^(5/11)n^(6/11)r^(9/11+epsilon)
                   +s^(1/3)n^(2/3)r^(2/3)+n+sr).

Use Zahl, "Breaking the 3/2 barrier for unit distances in three dimensions", Int. Math. Res. Not. 2019, 6235-6284, for U(R)=O_epsilon(r^(295/197+epsilon)). If r<=n^(788/885), then r^(295/197)<=n^(4/3), and 6/11+(9/11)(788/885)<4/3. For fixed s,D all unit pairs are O_(D,s,epsilon)(n^(4/3+epsilon)). Since 788/885<17/18, the G bound already gives O(n^(7/3+epsilon)); F<=G+nU proves the assertion. This does not improve the arbitrary-configuration unit-distance exponent itself.

## 8. Verification scope and priority

All exponent manipulations are exact rational arithmetic; sims/AxisColour102.lean records eight strict Lean 4.36.0-rc2 integer arithmetic checks (no axioms). This is not a Lean formalization of elimination, curve normalization, the popular-point lemma, or the incidence theorem.

The two new mathematical ingredients beyond the exact preceding A102 proof are the popular-point charging of all nonunit circular components on general supports and the resultant/factor-family construction with unchanged parameter dimensions. The lower-dimensional and coincident-support cases are explicitly included. Review requested especially of projection choice, factor-family dimension, finite real loci, and the source theorem hypotheses. Existing A68 result remains mathematically ACCEPTED in its stated sphere/plane scope; this generalization and the global 42/17 bound are author-level until independent review. Exact sharp general G and F exponents remain open. No original-solution count change.
