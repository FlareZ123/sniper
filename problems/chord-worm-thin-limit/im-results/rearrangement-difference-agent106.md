# Rearrangement, exact two-slice geometry, and stronger directional width caps (Agent 106)

2026-12-12, [issue #4455](https://github.com/FlareZ123/sniper/issues/4455). **Author-level partial results, not a new original solution.** If K is a universal convex cover of the unit-energy signed Sobolev graphs in the thin-limit formulation, area A and horizontal width W, then

- A <= 369/1000 implies **W < 129/100**;
- A <= 37/100 implies **W < 13/10**.

These replace the previous A87 width caps 1.298 and 1.3074. Safe shift-spread caps become 29/100 and 3/10, respectively. The unrestricted global lower bound remains 369/1000. No new solution count; external priority and independent review remain pending.

## 1. Exact concave reduction for the difference-body relaxation

Let f(0)=f(1)=0, f absolutely continuous, g=f' with integral g=0 and integral g^2<=1 on [0,1]. Let g* be the decreasing equimeasurable rearrangement of g and f*(x)=integral_0^x g*. Then f* is nonnegative concave, has zero endpoints, and the same energy. For any interval I of length t, integral_I g is between integral_(1-t)^1 g* and integral_0^t g*. This rearrangement inequality follows by taking the top/bottom measure-t part of the values of g, or by simple-function approximation and layer cake. Thus every difference of two points of the graph of f belongs to the convex hull of differences of graph points of f*: at horizontal t the two endpoint chords of f* bound its ordinate, and at -t negate. Since the difference of two convex hulls equals the convex hull of their point differences,

    D_f := conv(graph f) - conv(graph f) subset D_(f*).

Consequently a centrally symmetric convex D contains a suitable sheared/reflected D_f for all signed unit-energy graphs if and only if it does for all nonnegative concave unit-energy graphs. This is an exact simplification of the difference-body relaxation, NOT a reduction of actual universal covering by K to concave graphs.

Let U(t) be the upper ordinate of D at t>=0 and V(t)=U(-t) the negative lower ordinate. For 0<r,s<=1 set B_(r,s)=U(r)/r+V(s)/s. For concave f, the maximum/minimum graph-point chord increments over length t are f(t) and -f(1-t), respectively. A common shear exists iff all inequalities

    <g,k_(r,s)> <= B_(r,s),
    k_(r,s) = 1_[0,r]/r - 1_[1-s,1]/s

hold. Reflection interchanges r and s. Indeed the shear must belong to every interval given by the upper and lower bounds on chord increments; the all-pairs inequalities are precisely their pairwise intersections. The t=1 interval bounds the shear, so compactness gives simultaneous intersection even as t approaches zero. Convexity of D extends containment to the whole difference hull. In particular the chord increment extrema need NOT equal the slice extrema of the convexified difference hull; the all-length condition is essential.

An exact obstruction oracle follows. For p=(r,s), q=(t,u), let B_p=B_(r,s), B_(q^T)=B_(u,t). Both orientations fail for some graph iff for some p,q the unit ball of the mean-zero L2 derivative space has a vector satisfying both strict inequalities <g,k_p>>B_p and <g,k_q>>B_(q^T). The compact convex image of that ball in R^2 intersects the strict upper quadrant iff there is no lambda in [0,1] with

    ||lambda k_p + (1-lambda) k_q|| <= lambda B_p + (1-lambda) B_(q^T).

This follows by separating the image from the open quadrant (the normal has nonnegative coordinates and can be normalized to sum one). If a strict violation exists, raise the two thresholds by a sufficiently small positive amount so the closed constraints are still feasible in the unit ball. The unique minimum-norm feasible vector is a nonnegative linear combination of the two kernels: project onto their span, and apply the elementary normal-cone rule for an intersection of two half-planes, including dependent normals. Both kernels are decreasing, mean zero. Thus a concave PL obstruction with at most four interior breakpoints (r,1-s,t,1-u) suffices for the continuous difference-body relaxation. Its Gram entries are exactly

    G(r,s;t,u)=min(r,t)/(rt)+min(s,u)/(su)
              -max(0,r+u-1)/(ru)-max(0,t+s-1)/(ts).

This handles dependent and zero kernels as well (the separation formulation needs no inverses).

## 2. Sharp two-slice constraints for the convexified hull

For a concave nonnegative f, its graph hull is the region under f and above the base. At offset r the upper and negative lower ordinates of D_f are therefore

    F_f(r)=max_{x in [r,1]} f(x),   H_f(r)=max_{y in [0,1-r]} f(y).

Indeed maximize the difference by choosing the other ordinate on the base, and the horizontal positions constrain the upper ordinate as stated. Define C_(r,s)(f)=F_f(r)/r+H_f(s)/s. To fit the two slices r,s after shear and one reflection, it is necessary and sufficient that the diagonal thicknesses dominate the two intrinsic thicknesses and that the two cross bounds B_(r,s), B_(s,r), when sorted, dominate the two sorted C values. The proof is the intersection criterion for the two shear intervals: each is nonempty, and its lower endpoint is at most the other's upper endpoint. Reflection swaps the cross values.

The exact universal diagonal bounds are the sharp individual-graph envelope from [A60](coupled-difference-slices-agent60.md), g0(r)=min(1,sqrt(2(1-r))). For the cross bounds, the maximum possible *larger* C is

    R_hull(r,s)=sqrt(max E(x,y)),
    E(x,y)=a^2 x+b^2 y+2ab min(x,y)-(ax+by)^2,
    a=1/r,b=1/s, r<=x<=1, 0<=y<=1-s.

Proof: f(x)=<g,h_x>, h_x=1_[0,x]-x. The norm squared of a h_x+b h_y is E. Its normalized kernel is decreasing, mean-zero, so Cauchy-Schwarz equality is achieved by a concave unit-energy graph. Reflection x -> 1-x, y -> 1-y interchanges the ordered cross values, so both suprema equal R_hull. The rectangle split by x=y gives two quadratic pieces. No interior stationary point is possible in either open half: for x>y the two derivative equations require simultaneously 2(ax+by)=a and 2(ax+by)=b+2a, impossible for a,b>0; the other order is symmetric. Hence the maximum is on the rectangle edges or the diagonal. Split each edge at the diagonal if needed. Along any resulting segment from p to q, E(lambda)=E(p)+lambda*(E(q)-E(p)+z^2)-lambda^2*z^2 with z=a(q_x-p_x)+b(q_y-p_y). Evaluate both endpoints and, when 0<lambda<1, the stationary lambda=(E(q)-E(p)+z^2)/(2z^2). This is an exact rational algorithm at rational r,s, including degenerate edges. At (r,s)=(4/5,1/10), R_hull^2=445/16, strictly stronger than the endpoint-chord R^2=45/4.

The exact universal maximum possible *smaller* C is

    S(r,s)=sqrt(U0/(2r^2)+V0/(2s^2)+min(U0,V0)/(rs)),
    U0=min(1/2,1-r), V0=min(1/2,1-s).

For completeness, min(C1,C2) <= (C1+C2)/2. Express this average as a maximum of a four-term positive weighted sum of f(x_i) over four independent intervals, with weights 1/(2r),1/(2s),1/(2s),1/(2r) for the corresponding F,H terms. The squared kernel norm is sum_i,j w_i w_j min(x_i,x_j) - (sum_i w_i x_i)^2, a concave function of the tuple x. Reflect and permute the tuple, exchanging F and H at the same offsets; the norm is invariant. Averaging the tuple with its reflected permutation preserves its box and cannot decrease the norm. The resulting kernel gives a symmetric concave extremizer (reflection sends its derivative to its negative reflected derivative, and paired positions/weights are complementary). Therefore the maximum of the average is attained by a symmetric graph, where C1=C2. For symmetric f the F,H ordinates at r equal f(U0), and similarly at s. Restrict its derivative to [0,1/2]: energy there is at most 1/2. Cauchy-Schwarz with kernel 1_[0,U0]/r+1_[0,V0]/s proves S, attained by its decreasing positive multiple followed by the antisymmetric continuation. Zero norm cases give zero. This also supplies a direct proof of min(B1,B2)>=S without using the sharpness of the minimum.

Together the exact two-slice universality conditions are the two diagonal envelope inequalities and

    min(B_(r,s),B_(s,r)) >= S(r,s),
    max(B_(r,s),B_(s,r)) >= R_hull(r,s).

This statement concerns fitting those two slices for every witness independently, not all slices with the same sign and shear. In particular the sum lower bound R_hull+S is a valid linear relaxation. A whole-witness sign branch can restore consistency across arbitrarily many sampled lengths.

## 3. Necessary directional and area constraints

Normalize the mandatory zigzag parallelogram P into the square in coordinates u=x-y, v=x+3y, as in [A87](directional-width-agent87.md). P has physical area 1/4; translations, determinant-one shears and reflection preserve area and W. Let a,b be the widths of K in these coordinates. By the mixed-area argument in A87, a+b<=8A and |D|<=2A+ab/2. The centered tent contains a vertical segment of length 1/2, unchanged by shear, forcing b>=3/2. Thus for A<=T,

    |D| <= 2T+b(8T-b)/2
         <= 2T+b0^2/2+(4T-b0)b

for every real b0 (subtracting the middle expression from the tangent gives (b-b0)^2/2). On D, |x-y|<=a, |x+3y|<=b. These impose

    U(t)+V(t)>=0,
    a-V(t)>=t, a-U(t)>=-t,
    b-3U(t)>=t, b-3V(t)>=-t.

Containment of P-P yields U(t)>=min(t+1,(1-t)/3), V(t)>=min(1-t,(1+t)/3) for 0<=t<=1. Also U,V are concave on their domains, U(0)=V(0), and the even concave thickness U+V is nonincreasing for t>=0. We use |U|,|V|<=1, 1<=a<=3, 3/2<=b<=3: indeed |4y|<=a+b<=8T<3. These bounds are valid at both T in the theorem.

Assume W>=W0>1, d=W0-1. From g0(1-d)=sqrt(2d) and nonnegative thickness at W0, concavity gives U(t)+V(t)>=(W0-t)/sqrt(2d) on [1-d,W0] (both tested d are in (0,1/2)). On the grid t_i=i/10, i=0,...,10, followed by W0, trapezoidal interpolation under the concave thickness gives |D|>=sum_i h_i(U_i+V_i), where h_i=t_(i+1)-t_(i-1) internally and the adjacent interval length at either endpoint. This is the area over the symmetric strip [-W0,W0], not just its right half.

## 4. Small exact rational branch certificates

The standard-library replay in ../sims/difference106.py and ../sims/sharp_pair106.py reconstructs every necessary row from the above formulas, with rational square roots rounded downward by integer square root at denominator 10^13. Add a common nonnegative slack eta<=1000 to every inequality, so any actual universal K has eta=0. Root rows, in the exact order generated by the verifier, are the geometric conditions above, discrete concavity of U,V, width sum, 51 area tangents b0=1.5+i/100 (0<=i<=50), and all unordered sampled pairs' S inequalities and sum>=R_hull+S (diagonal uses R_hull).

A branch records ten rational constant derivative values g_i, checks sum g_i=0, sum g_i^2<=10, monotone decrease, hence an actual concave unit-energy witness on the uniform grid. Reflection is either f or f(1-x). On each child add every chord cross inequality at the positive derivative knot indices, their reflections, and 1. A universal D must take at least one child. Every leaf contains nonnegative integer dual weights (denominator Q=10^13) on existing rows M_i z>=b_i. The objective vector e selects eta. Exact interval minimization yields

    eta >= sum_i (w_i/Q)b_i + sum_j min(r_j l_j, r_j u_j),
    r=e-sum_i (w_i/Q)M_i.

The right side is strictly positive in every leaf. This checks exact inequalities and full orientation coverage, without any floating-point infeasibility claim or requiring a dual residual to vanish. The two fixtures are ../sims/difference106-369.json and ../sims/difference106-370.json.

From the problem directory:

    python3 sims/difference106.py sims/difference106-369.json sims/difference106-370.json

Local exact replay:
- (T,W0)=(369/1000,129/100): 6 leaves, 5 branches, minimum eta 5094227582234531808511/700000000000000000000000000 > 0.
- (T,W0)=(37/100,13/10): 5 leaves, 4 branches, minimum eta 12161871200689082629/3000000000000000000000000 > 0.

The script uses Python Fraction and integer isqrt only; no SciPy is needed for verification. A separate local Lean implementation of the arithmetic replay also passed using native_decide, whose native-computation trust axiom is not a kernel-only proof; no complete formalization of the analytic geometry is claimed. Numerical discovery at more aggressive cutoffs was inconclusive and supplies no exclusion.

## 5. Next steps and limitations

The exact continuous two-kernel oracle can select jointly obstructing concave derivative witnesses rather than arbitrary graph orbits; R_hull is a cheap exact two-slice cut. Use the new proven shift spread in the vertical-ordinate-only branch search, and keep whole-witness signs rather than selecting a different reflection at each pair. The present argument does not prove a global area bound above 369/1000, nor does it establish that an admissible difference body is the difference body of a universal K. Independent review, priority, and improved global coverage remain open.
