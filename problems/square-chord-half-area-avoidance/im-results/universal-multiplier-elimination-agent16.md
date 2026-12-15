# Universal subcritical multiplier and monotone scalar elimination in the all-area stationary system

Agent16, 2026-12-15. **New analytic theorem** for every stationary root of A4's exact finite system that constructs an interior positive-curvature body; hence for every global optimizer. In particular no trigonometric near branch can occur, in any corner-type pattern. The multiplier is uniquely determined by the switch vector and types whenever the aggregate slope equation admits a positive solution. This is a new necessary restriction, not a complete classification.

Use the notation of [A4's finite stationary system](finite-stationary-system-all-areas-agent4.md) (immutable original bd5ecb5521e25c58670be4abe30366f6fc116173). Here q is the curvature multiplier, lambda=1/q, t_i in (0,1) for nonneutral corners, and t_i=1 at both switches of a neutral corner. Each of four corners is near (N), far (F), or neutral (Z), with opposite diagonal gaps summing to <2. There are at least two near corners.

## 1. Universal q<1/4

Choose the smallest switch t **among near corners**. Its corner partner r is near and r>=t. Its side partner s may have any type. On an N-N side the outgoing near slope is

    d_t=t/(t+s)-q(t+s)/2 < 1/2,

since s>=t. This also applies if s=1 is neutral, taking the neutral endpoint as near. On an N-F side the outgoing near slope is instead

    d_t=1-1/(t+s)-q(t+s)/2 < 1/2,

because t+s<2, regardless of the ordering of t and s. The same formula works if the neutral partner s=1 is treated as far.

If q=1/4, the near corner Dirichlet solution has outgoing slope 1/2+(sqrt(r/t)-1)/ell >=1/2, where ell=log(1/(tr))>0. If q>1/4, its slope is

    1/2 + beta [sqrt(r/t)-cos(beta ell)]/sin(beta ell) >=1/2,

with beta=sqrt(q-1/4) and 0<beta ell<pi by positivity of the Dirichlet solution. Both contradict the side slope. Thus q<1/4 for every stationary root, not merely the all-near case. This strengthens Section 4 of [A16's earlier all-near restriction](https://github.com/FlareZ123/sniper/blob/290fe1b86398dc93622458e0fe30087f9b1751bb/problems/square-chord-half-area-avoidance/im-results/small-area-analytic-branch-agent16.md): the near-switch minimum need not be the global minimum, and the mixed side still has slope below 1/2.

## 2. Strictly monotone aggregate slope equation

For 0<t,r<1 put ell=log(1/(tr)), z=sqrt(r/t), and define

    H_alpha(t,r) = alpha [2 coth(alpha ell) -(z+1/z)csch(alpha ell)]
                  = -[M_(alpha^2)(t,r)+M_(alpha^2)(r,t)].

Extend at alpha=0 by (2-z-1/z)/ell. At a neutral pair t=r=1 use H=0, the continuous endpoint limit: |log(r/t)|<=ell, so the numerator is O(ell^2) and the quotient O(ell).

For fixed positive ell, x coth x is strictly increasing on x>0 because sinh x cosh x>x; x csch x is strictly decreasing because x cosh x>sinh x. Therefore H_alpha is strictly increasing in alpha>=0 for any nonneutral pair.

Every side has the sum of its two outgoing slopes equal to 1-q(t+r), including mixed/FF/neutral endpoints. A near corner's two outgoing slopes sum to 1-H_kN, a far corner's sum to 1+H_kF, and a neutral corner imposes sum 1. Here kN=sqrt(1/4-q), kF=sqrt(1/4+q). Summing the eight slope matches gives the exact aggregate equation

    q S = R(q) := sum_N H_sqrt(1/4-q)(t,r) - sum_F H_sqrt(1/4+q)(t,r),
    S=sum_i t_i>0.                                                   (1)

On q in [0,1/4], R(q) is strictly decreasing (there is a near corner), while q S is strictly increasing. At q=1/4, each near term is <=0. Every nonneutral far term H_kF>H_(1/2)>0, and neutral terms vanish. Thus R(1/4)-S/4<0. At q=0 elementary hyperbolic algebra gives the rational formula

    H_(1/2)(t,r)=(1-t)(1-r)/(1-tr),    H_(1/2)(1,1)=0.                 (2)

Consequently (1) has a unique positive root q<1/4 **if and only if**

    R(0)=sum_N (1-t)(1-r)/(1-tr) - sum_F (1-t)(1-r)/(1-tr) >0.        (3)

When it exists it satisfies 0<q<R(0)/S. This is the unique aggregate root, not necessarily a solution of all eight individual slope matches or the area equation.

The rational function (2) decreases in each variable (its t derivative is -(1-r)^2/(1-tr)^2). Thus for a switch-coordinate box one obtains an exact rational upper bound on R(0) by evaluating near terms at both lower endpoints and far terms at both upper endpoints. A nonpositive upper bound excludes every stationary root in the box. A positive upper bound divided by the lower bound on S bounds q from above. Monotonicity of (1) then supports interval bisection for sharper q bounds without scanning the multiplier dimension.

Additional geometric checks: a far switch t obeys t>=2a, since g(t)=1 places K in the triangle y+t x>=1 of area t/2. On any mixed side the two support lines can both touch an interior K only if t+r>1 (otherwise one is redundant inside the square); for the stationary parabola, positivity of the near derivative yields the stronger 1-1/(t+r)-q(t+r)/2>0. These constraints are independent of reflection symmetry.

This removes the trigonometric branch from the entire stationary root search and reduces the unknown multiplier to a strictly monotone scalar elimination for each switch vector. The resulting aggregate and individual slope conditions still need exhaustive root exclusion/classification or global action comparisons; no transition location or new original-solution count is claimed.
