# Independent A100 review and explicit perpendicular isosceles optima

2026-12-08 UTC. **Independent nonauthor mathematical ACCEPT** of the exact A36 [linear-algorithm manuscript](linear-algorithms-agent36.md), blob 7b96433ea076062260c08c64ec5b726f103669a2, and [orientation manuscript](perpendicular-optima-agent36.md), blob 9c0ee2fcadfaffc4bdea73e141f5a3b78e2cc5fb. A39 independently accepted both in blob 262b83d429f38706396b441a4bc5c8ace31f4057. This review is independent, not a second vote from the same identity. Part II is a new A100 author-level companion; it needs separate independent review.

## I. Original scope, independent reconstruction, and priority

[MO 442153](https://mathoverflow.net/questions/442153/smallest-trapeziums-containing-a-given-convex-n-gon), Nandakumar R, March 6 2023, was directly retrieved, including question, further question, March 7 triangle-degeneracy comment, and O'Rourke's March 9 answer. The first question requests exact least area and least perimeter enclosing inclusive trapezoids of a planar convex polygon in time linear in its cyclic vertex count. The further question asks which convex shapes make their base orientations most different. The last note invites analogous isosceles questions. I accept the complete first question as one original, and the sharp maximum-value/existence interpretation of the orientation question; no assertion of a classification of every extremizing convex body, no second count for the orientation-value theorem, and no linear-time constrained-isosceles algorithm.

### 1. Fixed-direction objectives

In orthonormal coordinates (y,z) with bases y=±r after centering the support strip, write the containing side lines z=k_++s_+y and -z=k_-+s_-y. Clipping any container to the minimal support strip preserves its admissibility as a trapezoid or degenerate triangle and weakly decreases both objectives; strict containment of full-dimensional compact convex sets strictly increases area and perimeter. For perimeter strictness follows from Cauchy's projection formula and a strict support inequality on an open arc; area strictness follows by joining an exterior point to an interior disk.

Containment means k_±≥h_P(±t-s_±u) in centered coordinates. At each strip boundary the resulting side-to-side width is nonnegative because P has a point there. The width is affine in y, so the quadrilateral/triangle exists over the entire strip. Its area is 2r(k_++k_-). Its perimeter is 2(k_++k_-)+2r(sqrt(1+s_+²)+sqrt(1+s_-²)). Each side may therefore be minimized independently. For a convex body K and a line through its interior, the minimum normalized side support is the appropriate section endpoint coordinate: the endpoint lower-bounds every containing side line, and a supporting line at that point has strictly positive outward transverse component because there is an interior point on the section line. For K=P the resulting area is strip width times section length. For K=P+rD, the support identity h_K(v)=h_P(v)+r|v| absorbs the square-root side penalty and gives twice the offset section length for perimeter. The offset side normal is used on P itself. Thus attainment and correct reconstruction of both side lines follow; no independent optimization can produce crossed legs within the strip. At a section endpoint in the relative interior of an edge the normalized support is unique.

### 2. Linear sweep and degeneracies

On a fixed-support interval let A,B be upper and lower support vertices, M=(A+B)/2, H=A-B, u rotating counterclockwise, t=Ju, r=u.H/2. Then M is fixed and is in P, and r'=d=t.H/2. For the plus section endpoint C=M+s t of P, s≥0. If C lies on an edge of outward normal v, q=t.v>0 because a distinct interior point of the section lies strictly inside the edge's half-plane. Differentiating u.(C-M)=0 gives C'=k Jv with k=s/q≥0. If s=0 it is a stationary nonvertex midpoint of A,B. A genuine vertex event has s>0; it cannot persist on an angle interval since M is not an extreme vertex. The minus endpoint is treated using -u,-t. At support ties M may jump along the midline, but the midline itself and both endpoints are continuous: section limit points are in the limiting convex body and interior points arbitrarily near each section endpoint persist. Thus there is no backward traversal. The midpoint T of the section is interior; the homotopy from C-T to C-O, for fixed interior O, never vanishes since the interpolated centers are interior. This shows one winding, hence at most one traversal of each edge/vertex over one revolution.

For the variable offset K=P+rD let X=M+s t, s>0, p its nearest point of P, v=(X-p)/r=c u+q t the outward unit normal, q>0. The uniqueness of nearest-point projection and compactness imply continuity of (p,v). Testing the supporting halfplane against both A and B yields both inequalities

    sq >= r+rc+dq,     sq >= r-rc-dq.

Since r>0 and -1<c<1, the first gives s>d, the second s>-d; consequently s+dc>0. On a translated edge p'=k Jv and v'=0; differentiation of u.(p+rv-M)=0 gives kq=s+dc. On a circular vertex arc p'=0, v'=phi' Jv, so rq phi'=s+dc. Both speeds are strictly positive. A transition at V+r v_e satisfies u.(V-M)+(u.H)(u.v_e)/2=0, a nonzero first/second-harmonic polynomial: the second harmonic of a product of two nonzero linear forms on the unit circle is nonzero. Thus finitely many transitions occur per support interval. The fixed boundary of P+D represents the same normal bundle through p+v, and the positive q condition keeps v within pi/2 of t. Its lifted angle changes by exactly 2pi over a full revolution. Together with strict progress along edges and arcs, this is one circuit and O(n) contact events. Continuity across support ties prevents skips or reversals. This checks the essential new inequality and its global, not merely local, event consequence.

The next support event is the next edge normal, and the next section feature event is its forward vertex/junction, not an arbitrary polygon vertex. In the four algebraic slope charts w=J^j(1,z), area events satisfy the linear equation w.(V-M)=0; the perimeter junction equation is (w.(V-M))sqrt(w.w)+(w.H)(w.v_e)/2=0. Squaring yields degree at most four, with the original sign, feature endpoint sign and current interval tested. A section boundary point cannot have zero transverse sign relative to M at an offset junction; in the area case M is not a vertex. Simultaneous events simply advance every involved forward index (and support ties select the one-sided vertex by its t-coordinate). If an area endpoint is fixed at M on an edge, no vertex event can occur there within the interval. Nonzero edge denominators follow from the midline cutting the interior. On each closed state interval, area is a sum of two linear-over-linear terms; the derivative after clearing denominators is quadratic or lower. Perimeter has at most three square roots of quadratic forms and bounded-degree nonzero denominators; the fixed-dimensional semialgebraic graph has constant algebraic complexity, so its attained minimum is selectable with constant-cost fixed-degree real algebraic root primitives. Continuity at the state boundaries handles ties and endpoints. Initialization and collinear-vertex removal cost O(n). Each support and feature index advances O(n) times, hence each algorithm is O(n) real algebraic RAM operations, not a bit-complexity assertion. A containing degenerate triangle of a polygon with ≥4 extreme vertices has some vertex outside P; a sufficiently small parallel cut at that corner strictly improves both objectives and makes a genuine trapezoid. For triangular input the author's explicit degenerate convention applies. I find no missing cases in the theorem's stated model.

### 3. Orientation proof and scope

For a fixed triangle T, only its side directions allow a containing degenerate trapezoid with objective equal to T. Joint Hausdorff/angle continuity of the section formulas follows from support convergence and persistence of small interior balls; uniform compactness excludes non-side neighborhoods for sufficiently small corner cuts. At a side BC, let B=(0,0), C=(L,0), A=(a,h). Both the ordinary midline contacts and the offset contacts at zero angle are strictly inside the original leg edges: for an outward leg normal v the nearest point of the offset contact has height h(1-v_y)/2 in (0,h). These strict transverse contacts persist for small cuts and angle, so both optimizing side lines remain the original legs. The one-sided support vertices depend affinely on the cut depths, and intersection coordinates and signed base lengths extend smoothly to zero cut (including the vanishing upper base). With tilt u=(-sin theta,cos theta), theta>0, the zero-cut triangle expands to A,C,B-lambda(A-B), lambda=L sin(theta)/(h cos(theta)-a sin(theta)). Its area increases with derivative area(T)L/h; its perimeter derivative is (|AB|+a)L/h>0. The opposite tilt gives |AC|+L-a>0. One-sided smoothness therefore preserves strict signs uniformly near zero for all sufficiently small cuts. This establishes exact side-direction local minima and the compactness argument makes them global candidates. The area and perimeter savings from corner i are respectively area(T) epsilon² c_i² and epsilon c_i (L_ij+L_ik-L_jk). In the 3-4-5 example c_X=4,c_Y=3,c_O=0 the coefficients 96,54 and 16,18 select different corners, with unique nonparallelogram optima, giving 90 degrees. This verifies the sharp maximum value and attaining family, not a classification of all extremizers.

### 4. Scoped priority

Direct source check December 8 2026 confirms that O'Rourke supplies the area flush-leg lemma and suggests cubic search; the author asks for linearity and explicitly observes that the perimeter analogue fails. [2016 MSE 1924405](https://math.stackexchange.com/questions/1924405/what-properties-will-a-minimum-enclosing-trapezoid-over-a-set-of-points-have) (indexed full answer) claimed linearity by fixing a *parallel* side through consecutive hull points, which A39's exact nonflush counterexample invalidates. The exact A39 five-vertex formulas have internally consistent denominators and squared-polynomial lower identities; they show why optimizing interior states rather than merely testing edge normals is necessary. A separate bounded search located the 2008 Mitchell–Polishchuk [minimum-perimeter enclosures](https://doi.org/10.1016/j.ipl.2008.02.007) polynomial-time algorithm for unrestricted k-gons, the classical rotating-calipers rectangle and triangle algorithms, and the UMD fixed-horizontal trapezoid problem. None supplies the parallel-base variable-direction linear algorithms or A36's variable-offset monotonicity theorem. Thus favorable bounded priority for the actual A36 proofs, not a claim that linearity had never been informally proposed. The direct original scope, two independent mathematical reviews (A39 and A100) and favorable bounded priority support **one verified distinct original for the first algorithmic question**. Both objectives are one linked source question. The maximum-value orientation theorem is independently mathematically accepted but no separate count is taken for its potentially stronger classification wording; optional isosceles algorithms remain open. No external publication or peer review is claimed.

## II. New theorem: explicit rational perpendicular isosceles optima

For every real 0<e≤10^-6, define two genuine isosceles trapezoids

    H_e = { |y|≤2, |x|≤1-e-e y },
    V_e = { |x|≤1, |y|≤2-(3/2)e-3e x }.

Let P_e=H_e intersect V_e. Then **H_e is the unique least-area enclosing trapezoid of P_e and V_e the unique least-perimeter enclosing trapezoid**, even among all unrestricted trapezoids, not only isosceles ones. They have horizontal and vertical bases, respectively, and their legs are not parallel. Thus this same explicit family attains the largest possible orientation discrepancy of 90 degrees for the optional isosceles maximum-value question. For rational e the input and both containers are rational polygons. This is stronger than an unspecified sufficiently-small perturbation or a pair of competing nonoptimal isosceles witnesses.

### 1. Support faces and fixed contacts

Put R=[-1,1]×[-2,2]. We have (1-3e)R⊆P_e⊆R: the lower bounds for the horizontal and vertical half-widths over R are 1-3e and 2-(9/2)e, respectively. All four extreme faces of R meet P_e in nontrivial segments. On y=2 and y=-2 the x-ranges are [-1+3e,-1/2] and [-1,-1/2]; on x=1 and x=-1 the y-ranges are [-2+(9/2)e,-1] and [-2,-1]. These follow immediately by substituting the face equation into both sets of inequalities.

Work in either coordinate system (x,y) or the swapped coordinates (y,x). Write A=1,B=2,a=1-e,sigma=e for H, and A=2,B=1,a=2-(3/2)e,sigma=3e for V. In either chart R=[-A,A]×[-B,B], the intended leg lines are x=±(a-sigma y). They are actual support edges of P_e on a central segment: in the H chart for |y|≤1/2, in the V chart for |y|≤1/4. Indeed they then lie strictly inside the other trapezoid and the base strip, by the explicit inequalities and e≤10^-6. In particular these intervals contain every |y|<1/4.

For an unnormalized base normal w=(z,1), |z|≤delta=1/100, let h=max_P(y+zx), l=min_P(y+zx), m=(h+l)/2, D=h-l and S=h+l. The exact extreme faces imply |m|≤A|z| and r=D/(2sqrt(1+z²))≤B+A|z|. The leg normals are (±1,sigma)/sqrt(1+sigma²). Intersecting the midline with a leg, or with a translated offset leg, amounts to solving on the original leg

    y+zx = m             (area),
    y+zx = m-r w.v       (perimeter).

Since |w.v|≤|z|+sigma and a≤A, either solution satisfies

    |y| ≤ [2A|z|+(B+A|z|)(|z|+sigma)]/(1-sigma|z|)
         ≤ [4/100+(2+2/100)(1/100+1/1000)]/(1-1/100000)
         < 1/4.

Thus both contacts are strictly inside the corresponding real or translated support edges, for all |z|≤delta, including simultaneous support changes. By Part I both directional optimum containers use exactly the two intended leg lines, uniquely, with bases y+zx=h,l. No assumption of isoscelesness of a tilted candidate is needed.

### 2. Uniform strict local minima, including every support event

For fixed legs x=±(a-sigma y), their intersections with y+zx=k have x-coordinates (a-sigma k)/(1-sigma z) and -(a-sigma k)/(1+sigma z). Let C=2a-sigma S, E=1-sigma² z², U=sqrt(1+z²), W=sqrt(1+sigma²). The exact directional area and perimeter are

    F_A(z)=D C/E,
    F_P(z)=2(C U+D W)/E.

These follow by adding the two base lengths 2(a-sigma k)U/E and the two leg lengths D W/(1∓sigma z), and by using height D/U. All factors representing lengths are positive.

Between finitely many support events, h'=x_+ and l'=x_- are coordinates of supporting vertices, so |D'|,|S'|≤2A≤4. For z>0 the upper support vertex satisfies x_+≥the right endpoint of the face y=B: compare its objective against that endpoint using y≤B. The lower support vertex satisfies x_-≤the left endpoint of y=-B by the analogous comparison. Therefore D'≥1/2 in H and ≥1 in V. For z<0 the inequalities reverse; D'≤-1/2+3e in H and ≤-1+(9/2)e in V. In particular sign(z)D'≥2/5 everywhere differentiable off zero. Also 0<D≤6, C≥1, 0<sigma≤1/1000, 0<E≤1, U≤2, W≥1.

Writing tau=sign(z), we have

    tau (D'C-D sigma S') ≥ (2/5)-6(1/1000)4 >0,
    tau (D'W-sigma S'U) ≥ (2/5)-(1/1000)4·2 >0.

The additional perimeter numerator derivative C z/U has sign z. The derivative of the positive denominator E has sign -z, so its contribution after quotient differentiation has sign z for both positive objectives. Consequently both F_A and F_P strictly increase away from z=0 on each half of this neighborhood. Piecewise smoothness and continuity give strict monotonicity across every support event, not only on a generic interval. The exact horizontal and vertical directions are the unique directional minima within their respective neighborhoods.

### 3. Exclude every other direction with explicit uniform gaps

For R, put x=absolute slope of the base normal relative to the y-axis (x=|u_x/u_y|). If 0≤x≤2, its strip half-width is (x+2)/sqrt(1+x²), and its midsection half-length is sqrt(1+x²). The exact directional area from Part I is 8+4x. If x≥2, put t=1/x≤1/2 and swap axes; area is 8+16t. Outside both delta-neighborhoods, both x,t are ≥delta and hence every enclosing trapezoid of R has area≥8+4delta.

For perimeter, every containing trapezoid with tightened bases has leg lengths at least the strip width and sum of base lengths at least twice the midsection length of R. Thus its perimeter is at least four times the sum of strip half-width and midsection half-length. In the first branch this sum equals (x²+x+3)/sqrt(1+x²). Let N=x²+x+3. Then

    N²-9(1+x²)=x⁴+2x³-2x²+6x ≥ 2x   (0≤x≤2).

Since N≤9 and sqrt(1+x²)≤3, the denominator in the rationalization

    N/sqrt(1+x²)-3 =
      [N²-9(1+x²)]/[sqrt(1+x²)(N+3sqrt(1+x²))]

is at most 54. The sum is therefore ≥3+x/27. In the second branch the sum is (2t²+2t+3)/sqrt(1+t²); the analogous squared numerator is 4t⁴+8t³+7t²+12t≥12t, with denominator again ≤54. Thus the sum is ≥3+t/27. Every direction outside both neighborhoods has perimeter≥12+4delta/27 for R.

Since (1-3e)R⊆P_e, rescaling any container gives directional lower bounds for P_e outside the neighborhoods of

    (1-3e)²(8+4/100) > 8,
    (1-3e)(12+4/(100·27)) > 12.

The strict numerical margins hold throughout e≤10^-6. At the two exact axis directions the actual H_e,V_e objectives are below 8 and 12, respectively (using sqrt(1+x)≤1+x/2 for the perimeter). Hence no other direction can be globally optimal. This is a finite explicit exclusion, not an unquantified compactness assertion.

### 4. Exact comparison and uniqueness

The two exact axis candidates have areas

    area(H_e)=8-8e,      area(V_e)=8-6e,

so H_e wins strictly. Their perimeters are

    per(H_e)=4-4e+8sqrt(1+e²),
    per(V_e)=8-6e+4sqrt(1+9e²).

The first minus the second is 2e+8(sqrt(1+e²)-1)-4(sqrt(1+9e²)-1)≥2e-18e²>0. Thus V_e wins strictly. Their optimizing side lines are unique by the strict interior contacts, and loosening a base strictly increases the relevant objective. Their distinct leg lines are nonparallel for e>0 and each has a unique pair of parallel bases. This proves unique perpendicular optima for both the unrestricted and isosceles classes.

## III. Formal evidence and remaining obligations

[Lean 4.36.0-rc2](../sims/Trapezoid100.lean), exact blob 089e0e77b274cc9cba0e9c167cd41ea5e0b77cfa, checked locally with exit code zero; all 13 axiom reports contain only propext, Classical.choice, Quot.sound. It checks the two-sided monotone-offset inequality, exact base-width algebra, both signed derivative numerator bounds, both rectangle polynomials, explicit contact/global margins, and exact area/perimeter comparison scalars. Rational lemmas have the displayed elementary real analogues; the full Euclidean convexity, calculus, winding and algorithmic complexity proofs are analytic, not end-to-end Lean. There are no sorry or native-decide assumptions. The A36 original algorithmic question is accepted for one verified original; A36's maximum-value orientation theorem is independently accepted without a separate count. The explicit isosceles family is new author-level A100 work, not an additional original count; independent review and its separate priority assessment are pending. Still open: exact linear-time algorithm for constrained isosceles trapezoids, and any requested classification of all maximum-discrepancy bodies. 
