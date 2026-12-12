# An exact continuum obstruction to the difference-body relaxation

Agent 106, 2026-12-12, [issue #4455](https://github.com/FlareZ123/sniper/issues/4455). **Author-level rigorous partial result, not a new lower or upper bound for the original universal-cover problem.** A continuum obstruction explains why the listed difference-body-only constraints cannot establish even the already certified 0.369 lower bound.

## 1. Statement

Let F be the unit Dirichlet-energy ball of continuous zero-endpoint graphs on [0,1], D_f the difference body of the convex hull of f. There is a rational centrally symmetric polygon D of area 111024131/63240000, horizontal halfwidth 11/10, such that:

* For EVERY f in F, D contains a reflected and sheared D_f. Thus every necessary constraint following solely from difference-hull containment holds, including the exact continuum two-kernel test and all single- and joint-slice inequalities of the [previous checkpoint](rearrangement-difference-agent106.md).
* D contains the anchored mandatory zigzag difference parallelogram with vertices ±(1,0), ±(1/2,-1/2). Its widths a=h_D(1,-1)=127/100 and b=h_D(1,3)=33/20 satisfy a+b<=8T, b>=3/2, |D|<=2T+ab/2 at T=73/200=0.365. It also satisfies the scalar width-transfer and width/4 lower inequalities there.
* At T=183/500=0.366 the same D satisfies, simultaneously for each mandatory centrally symmetric four-vertex zigzag, the mixed-area support-sum inequality and the directional-product inequality, with a single sign and shear per zigzag that also fit its difference hull. This includes the full continuous parameter range.

Since actual universal covers have area at least 0.369 by A7's exact horizontal certificate, these conditions are strictly insufficient to certify that bound. The first two bullets give a relaxed feasible point at 0.365, all three at 0.366. No claim is made that D is the difference body of some K of either area, much less that K is universal.

## 2. Explicit rational polygon and exact universality

D is the intersection of |x|<=11/10 and |y-mx|<=h for the following (m,h):

    (-1,1007/1000), (-4/5,841/1000), (-3/5,351/500),
    (-2/5,589/1000), (-1/3,11/20), (-23/100,101/200),
    (-17/100,107/200), (0,313/500), (8/25,81/100),
    (4/5,111/100), (1,127/100), (8/5,93/50).

Enumerating feasible intersections of pairs of bounding lines and taking the convex hull gives 24 vertices. Shoelace area and rational support evaluations give the stated metrics. In particular a+b=73/25=8(73/200) and 2T+ab/2=7111/4000 exceeds |D|.

By decreasing rearrangement of f' (previous checkpoint), it suffices to fit concave f. Fix c=1/20 and horizontally reflect if necessary so f(c)>=f(1-c). Put g=f', k0=(1-2c)-1_[c,1-c]. Then <g,k0>=f(c)-f(1-c)>=0, ||g||<=1, and ||k0||²=2c(1-2c)=9/100. Define H(t)=integral_0^t k0=(1-2c)t-max(0,min(t,1-c)-c). The chord increments of concave f over length a have maximum f(a) and minimum -f(1-a). Thus a shear z fits every strip iff

    m_j - h_j/b + f(1-b)/b <= z <= m_i + h_i/a - f(a)/a

for every strip pair and every a,b in (0,1]. Equivalently all lower bounds are at most all upper bounds, i.e.

    <g,k_(a,b)> <= h_i/a + h_j/b + m_i-m_j,
    k_(a,b)=1_[0,a]/a-1_[1-b,1]/b.

The bounds at a=b=1 give finite limits on z; the interval intersection criterion applies to the whole continuum. The kernel norm squared is min(a+b,2-a-b)/(ab), while ab<k_(a,b),k0>=q=bH(a)-aH(b). The supremum over the oriented half-ball is bounded by the norm of the orthogonal projection of k onto k0-perp when <k,k0><0 (the k0 component is then nonpositive), and by ||k|| otherwise. Therefore it is sufficient that

    P = h_i b+h_j a+(m_i-m_j)ab >= 0,
    P² >= ab min(a+b,2-a-b) - min(0,q)²/(9/100).

For m_i>=m_j this holds without the projection term: P>=(a+b)/2 and ab min(a+b,2-a-b)<=ab<=(a+b)²/4. For m_i<m_j, P>=0 by its four corner values (h_i+h_j>=m_j-m_i). On each rectangle with endpoints in {0,c,1-c,1}, q is bilinear. If its four corners are nonpositive, include q²/(9/100), otherwise omit that nonnegative term. Either of the two polynomial bounds ab(a+b), ab(2-a-b) may be used for the minimum; when a rectangle crosses a+b=1 the verifier may certify the stronger inequality using either polynomial over the whole rectangle. The polynomial to certify has bidegree at most (2,2).

For a univariate degree-two polynomial on an interval, the Bernstein coefficients are its two endpoint values and twice the midpoint value minus half the sum of endpoint values. Applying this transform in each coordinate gives the 3x3 tensor coefficients; their nonnegativity proves the inequality throughout the closed rectangle. Bisect rectangles when this sufficient test fails. The exact Fraction verifier covers all 66 increasing-slope pairs in 1702 nodes, 1148 terminal rectangles, maximum depth 15. It makes no floating-point decision. Horizontal width is sufficient (D_f has |x|<=1). Hence every reflected and sheared difference hull fits as claimed, including graphs not initially concave.

## 3. Additional necessary mixed-area inequalities

For 0<t<1/2 and h>0 with 2h²<=t(1-2t), the graph through (0,0),(t,h),(1-t,-h),(1,0) has energy 2h²/[t(1-2t)]<=1. Its hull P is a parallelogram of area h. After vertical sign s=±1 and shear z its edge vectors are e=(t,sh+tz), f=(1-t,-sh+(1-t)z). For any universal K of area <=T, one such oriented P is contained in K up to translation. For D=K-K, define

    L1=h_D(-e_y,e_x),   L2=h_D(-f_y,f_x).

The planar mixed-area support formula and central symmetry of P give V(D,P)=L1+L2=2V(K,P)<=2|K|<=2T. In the e,f coordinate system the enclosing rectangle of K has physical area L1 L2/h (the determinant of the basis has absolute value h). Mixed-area monotonicity V(K,-K)<=V(R,-R)=|R| then gives |D|<=2T+2L1L2/h. These inequalities are in addition to the requirement P-P subset D.

One useful translation- and shear-free necessary cut follows from the sum inequality: take horizontal offsets u,v with tu+(1-t)v=0 and evaluate the upper ordinate H_D of D at those offsets. Then

    t H_D(u)+(1-t) H_D(v)-sh(u-v) <= 2T.

Use u=±r and v=∓tr/(1-t), and both signs in a binary orientation branch. This does not require the unknown shear.

## 4. Full-continuum obstruction with all central zigzag mixed-area and product constraints

For the specific D above and T=183/500, all zigzags satisfy P-P subset D, L1+L2<=2T and h(|D|-2T)/2<=L1L2 with a common choice (s,z) per zigzag. Degenerate endpoints of the parameter range are included for the first two conditions, and the multiplied product inequality includes h=0.

For fixed sign and shear, containment is equivalent to (1,z),(1-2t,(1-2t)z-2sh) in D; these are the two opposite vertex pairs of P-P. The sum inequality is equivalent to all vertex-pair inequalities

    t(y-zx)-shx + (1-t)(v-zu)+shu <= 2T

for (x,y),(u,v) vertices of D. All inequalities are affine in (t,h) at fixed z. Partition t in [0,1/2] into dyadic intervals [a,b], taking the height rectangle [0,H] with H an upward rational square-root approximation of max t(1-2t)/2 on [a,b]. For each sign intersect the linear shear intervals from all four rectangle corners and all vertex pairs. A nonempty intersection supplies a rational midpoint shear valid throughout the rectangle; otherwise bisect t. This exact procedure finishes with 39 nodes, 20 leaves, max depth 6. It deliberately covers height rectangles larger than the admissible region; upward rounding cannot remove admissible points.

For the product inequality, retain the SAME chosen sign and shear on each of these leaves. On smaller rectangles choose vertices p,q such that each affine lower bound on L1,L2 from p,q is nonnegative at all four corners. The product of these lower bounds minus h(|D|-2T)/2 is a bidegree-(2,2) polynomial. Certify via the exact Bernstein transform above, subdividing if needed. At each step the height rectangle may be tightened by an upward bound on the maximal admissible height; no point of the admissible set is removed. This finishes with 64 nodes, 42 leaves, no discarded-outside cells, depth at most 6. The product test uses the same shear as containment and the sum test, not independently chosen shears.

## 5. Reproduction and limits

From the problem directory:

    python sims/difference_obstruction106.py

This combines the three locally tested exact rational scripts. The checks are transparent rational arithmetic, not formal geometry in Lean. No independent review yet. This does not refute additional placement-dependent cuts, centrally symmetric hulls with more vertices, or the full vertical-only approach; it pinpoints a substantial relaxation that is now rigorously known to be too weak. The next step is to impose shared actual placements (not merely independent shears in D).
