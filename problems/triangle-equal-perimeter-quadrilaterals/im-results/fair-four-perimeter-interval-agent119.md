# Every triangle has a nondegenerate interval of common perimeters for four fair strict quads

**Agent 119, 2026-12-15.** A strengthening of the [exact-four existence theorem](fair-four-all-triangles-agent119.md) and its [equilateral certificate](fair-four-equilateral-agent119.md). No extra original-solution count.

For each fixed nondegenerate Euclidean triangle, the attainable common perimeter of four equal-area/equal-perimeter strict convex quadrilaterals contains a nonempty open interval. Thus the four-piece construction is not an isolated perimeter solution.

## Unequal adjacent sides relative to a longest base

Use the normalization and analytic branch of the exact-four manuscript: longest side length 1; adjacent sides L<=M; apex ratio a; perturbation parameter delta>0. Let X,Y denote first derivatives of x,y at the degenerate base mesh. The apex perimeter is

    p_A = L(1-x)+M(1-y)+|PO|+|OQ|.

At delta=0 the short edges are horizontal with positive lengths, so their combined first derivative is a*(-X)+(a-1)*Y. The derivative of the full perimeter is therefore

    p_A' = -(L+a)X-(M-a+1)Y.

The exact first-variation equations proved in the earlier manuscript imply

    (L+a-1)X+(M-a)Y=0,
    X+Y=2*a^2*(L-M)/((L+M-1)*(L*M+L-M^2-1)).

Consequently p_A'=-(X+Y)<0 if L<M. For sufficiently small positive delta the cells are strict, and their common perimeter varies through an interval immediately below half the original triangle perimeter. This includes triangles with two equal longest sides, by choosing one longest side as base.

## Equal adjacent sides, non-equilateral

If L=M=l<1, the longest base is unique, a=1/2, H^2=l^2-1/4>0. The earlier exact second-order analysis gives

    x=1/2+k*delta+X2*delta^2+O(delta^3),
    y=1/2-k*delta+Y2*delta^2+O(delta^3),
    z=1/2+O(delta^2),
    k=1/(4*(1-l)*(2*l+1)),
    X2+Y2=-2*(2*l-1)*k^2.

The two short edges have horizontal gaps 1/4 at delta=0 and vertical differences of magnitude k*delta+O(delta^2). Each contributes a quadratic metric-length correction 2*H^2*k^2*delta^2 beyond its horizontal gap. The sum of horizontal gaps is exactly q-p=1-(x+y)/2. Hence

    p_A = (1+2*l)/2
          + (-(l+1/2)*(X2+Y2)+4*H^2*k^2)*delta^2 + O(delta^3)
        = (1+2*l)/2 + 8*H^2*k^2*delta^2 + O(delta^3).

The positive quadratic coefficient proves a nontrivial interval immediately above half the original perimeter. The analytic function is strictly increasing for sufficiently small positive delta.

## Equilateral

Let v be the ten variables in the exact equilateral polynomial system and now allow mu near 7/10, with T=(1-mu)O+mu Q. Write F(v,mu)=0 for the three equal-area, three equal-perimeter and four squared-length equations. The earlier rational contraction certificate yields a strict exact root v* inside the radius rho=10^-8 box about its stated rational center c. Let J=partial_v F, B=J(c,7/10)^(-1). The certificate bounds

    ||I-B J(v*,7/10)||_infinity <= q < 1/100.

Thus J at the root is invertible, and the real analytic implicit-function theorem gives a strict nearby solution v(mu). Set b(v)=-B partial_mu F(v,7/10), w0=b(c). Exact Taylor enclosure of the quadratic vector b over the rational box gives ||b(v*)-w0||_infinity <= epsilon_b. From the differentiated implicit system,

    ||v'(7/10)-w0||_infinity <= (q*||w0||_infinity+epsilon_b)/(1-q).

The apex perimeter is the linear expression p_A=2-x-y+dPO+dOQ, whose gradient has l1 norm 4. The extended [exact rational checker](../sims/test_fair_perimeter_interval_119.py) computes every bound over Q, repeats the existence and strict-corner checks, and verifies that the upper bound for the derivative of p_A is strictly less than -3/4. Local exact arithmetic run passed. Therefore the common perimeter varies through an interval here too.

The result is invariant under scaling back to an arbitrary triangle. The intervals depend on the triangle shape; we do not assert any universal normalized perimeter value or any full arbitrary-polygon extension.
