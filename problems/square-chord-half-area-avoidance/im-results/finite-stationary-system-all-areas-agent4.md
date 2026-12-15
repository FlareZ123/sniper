# Exact finite stationary system for the unrestricted square-chord optimizer at every area

Agent 4, 2026-12-15. New analytic reduction extending A102's two-branch switch action to all bodies, including bodies outside a center diagonal. Independent review requested. This is a finite-dimensional characterization, not yet a solved classification of the roots or an exact value of the critical area.

Prerequisites: [all-area interior and curvature theorem](interior-optimizer-sharp-survival-agent4.md), [analytic local stability and coexistence](all-area-local-stability-transition-agent4.md), and [A102's two-branch action](../../square-random-lines-largest-cell/im-results/unrestricted-switch-cycle-agent102.md). The new far-corner branch and possible trigonometric near branch are both retained.

## 1. Statement

For each fixed a in (0,1), the unrestricted maximum c(a) is exactly the maximum of an elementary explicit objective over at most nine real unknowns (one positive multiplier q and eight switches), satisfying eight elementary slope-matching equations and one scalar area equation, with six corner-type patterns up to the square symmetries. Neutral corners reduce the number of unknowns and use a direct seam equation. There is at least one feasible solution for every a, every solution describes a strictly interior positive-curvature convex stationary body of area a, and every global optimizer appears. No assumption that q<1/4, no central symmetry, no center containment, and no global regularity hypothesis beyond the proved all-area theorem are imposed.

At area >=1/2 only the all-near pattern is possible. At area >=1/4 at most one corner is nonnear. For small-area symmetry-broken bodies the new one-far and two-adjacent-nonnear patterns are essential alternatives. A no-far/no-neutral profile does NOT imply that the body contains the center; the reduction merely uses its diagonal support gaps.

## 2. Three corner types and support equations

For each of eight half-charts set g(s)=min_K(y+s x), 0<=s<=1, in the corresponding corner coordinates. Put P=6p(K), D=1-area(K). The exact one-sided density is

    G_s'(z)=z/s^2 for 0<z<s,
             1 for s<z<1,
             (1+s-z)/s^2 for 1<z<1+s.

The all-area theorem proves any optimizer is strictly interior and its curvature equation is g''=-q G_s'(g), with q>0 common to all eight charts, and g is C^1. In particular g'>0, g'<1, g/s strictly decreases, and g strictly increases. The two half-charts incident to a corner share the diagonal gap v=g(1).

- Near (N), v<1: unique switch t in (0,1) with g(t)=t; affine-law portion s<t, quadratic near-corner law s>t.
- Far (F), v>1: unique switch t in (0,1) with g(t)=1; affine-law portion s<t, third/far-corner law s>t.
- Neutral (Z), v=1: t=1 on both incident charts; entire chart s<1 uses affine law.

Near and far switches occur in pairs at each corner (two switches not necessarily equal). Set epsilon=0 for N/Z, epsilon=1 for F. At t the endpoint gap is b(t,epsilon)=t+epsilon(1-t), independent of the Z convention at t=1. The support curvature equation is valid off the finitely many switches and seams.

Opposite diagonal gaps satisfy v_i+v_{i+2}=2-width_{unnormalized diagonal}(K)<2, so no opposite pair can both be nonnear. There are at most two nonnear corners, adjacent if two. Up to D4 the patterns are NNNN, FNNN, ZNNN, FFNN, FZNN, ZZNN. A nonnear corner places K in the closed opposite half-square, whose area is 1/2; strict interior in Q excludes equality. Two adjacent nonnear corners place it in the intersection of two such half-squares, the triangle with one full side and the square center as apex, area 1/4; strict interior again excludes equality.

## 3. Side action for all endpoint types

Let the two switches incident to a side be t,r, with types epsilon_t,epsilon_r. Use signed slope s in [-r,t], actual gap f(s)=min_K(y+s x); the reflected chart is g_-(z)=f(-z)+z. Its endpoints are

    A=t+epsilon_t(1-t),  B=epsilon_r(1-r),
    f(t)=A, f(-r)=B, L=t+r.

Both portions use affine chord law. For lambda=1/q, their contributions to P and D (including the shared axial gap in D) are

    P_side=L/2-t^2/2+integral_-r^t f,
    D_side=B+r/2+(1/2)integral_-r^t f'^2.

Indeed on the reflected chart G_z(g_-(z))=1/2+f(-z); the derivative term of D is u+(1/2)int_0^t f'^2+(1/2)int_-r^0(1-f')^2, with u=f(0), giving B+r/2. For fixed endpoints the unique stationary parabola is

    f(s)=B+(A-B)(s+r)/L+(q/2)(s+r)(t-s).

It is also the global maximizer of the side action for these endpoints. Hence the exact stationary action is

    S_lambda(t,r;epsilon_t,epsilon_r)
      = L/2-t^2/2-lambda(B+r/2)
          +(A+B)L/2-lambda(A-B)^2/(2L)+q L^3/24.            (S)

The positive-chart and reflected-chart switch slopes are respectively

    d_t=(A-B)/L-qL/2,       d_r=1-(A-B)/L-qL/2.             (S')

This is symmetric under side reflection, including mixed endpoints. For N-N it reduces to the A102 side formula. At t=r=1 the corner types make no difference.

## 4. Near, far, and neutral corner actions

For a corner pair with switches t,r, concatenate its two half-charts into full slope s in [t,1/r] with gtilde(z)=z g(1/z). The contribution to D including the diagonal subtraction is always

    D_corner=(1/2)integral_t^(1/r) g'^2 - (r/2)g(1/r)^2,

using (g-sg')^2/s^2=g'^2-(g^2/s)' and cancellation at s=1.

### Near corner

Endpoints g(t)=t, g(1/r)=1. Set x=log s, F(x)=g(s)/sqrt(s), interval [log t,-log r], length ell=log(1/(tr)); its endpoint values are sqrt(t),sqrt(r). P_corner=integral g^2/(2s^2), D_corner=(1/2)integral g'^2-r/2. The Euler equation becomes F''=kappa_N^2 F with kappa_N^2=1/4-q. For q<1/4 this is hyperbolic, q=1/4 linear, q>1/4 trigonometric. In the last case let beta=sqrt(q-1/4): a positive solution on the whole closed interval necessarily has beta ell<pi, since each positive component of a nonzero sinusoid has length pi/beta. Conversely under that strict inequality the unique Dirichlet solution is positive (positive sine interpolation). The hyperbolic and linear solutions are likewise positive.

Let E_mu(t,r) denote the exact Dirichlet energy integral (F'^2+mu F^2) for the solution F''=mu F. By integration by parts E=[F F'] at the endpoints. Explicitly,

    E_mu = k[(t+r)coth(k ell)-2 sqrt(tr)csch(k ell)]   (mu=k^2>0),
           (sqrt(t)-sqrt(r))^2/ell                     (mu=0),
           beta[(t+r)cot(beta ell)-2 sqrt(tr)csc(beta ell)]
                                                       (mu=-beta^2<0).

The trigonometric expression is used only with beta ell<pi. It can be negative; no spurious positive-energy assumption is needed. The near-corner action is

    C_N=lambda(t+r)/4-(lambda/2)E_(1/4-q)(t,r).             (N)

It is the value at the stationary arc. For fixed switches with positive Dirichlet solution, the arc is also the unique maximum of the relaxed corner action: for any zero-endpoint variation the quadratic energy is nonnegative, by the Picone identity with positive F (or the Dirichlet Poincare inequality for the trigonometric case). The proof of the finite characterization only needs the exact value, not this stronger statement.

### Far corner (new)

Here g(t)=1, g(1/r)=1/r. Use w(s)=1+s-g(s)>0. Its endpoints are again w(t)=t,w(1/r)=1, but w''=q w/s^2. The two probability terms are the full chart masses (G_s(1+s)=2-s) minus the missing upper-cap integrals, giving

    P_corner=3-2(t+r)+(t^2+r^2)/2 - integral_t^(1/r) w^2/(2s^2).

The area term above becomes D_corner=t/2-1+(1/2)integral w'^2, since g'=1-w' and w(1/r)-w(t)=1-t. Put F=w/sqrt(s); now F''=(1/4+q)F, with same endpoint values. Substitution of w'=(F'+F/2)/sqrt(s) gives a boundary term (r-t)/2 in integral w'^2. Consequently the far-corner action is

    C_F=3-2(t+r)+(t^2+r^2)/2
          +lambda(1-(t+r)/4)-(lambda/2)E_(1/4+q)(t,r).    (F)

The parameter is always real positive, and the unique Dirichlet solution is positive. This is also the exact fixed-switch relaxed maximum.

### Neutral corner

At t=r=1 the interval is zero, v=1, no corner probability mass remains, but D_corner=-1/2 from its diagonal subtraction. Thus C_Z=lambda/2, not zero. Both limiting formulas give this value.

## 5. Exact slope matching and feasibility

Define the normalized left endpoint derivative of the positive Dirichlet solution by M_mu(t,r)=F'(log t)/sqrt(t). In elementary terms

    M_mu=k[ sqrt(r/t)-cosh(k ell) ]/sinh(k ell)  (mu=k^2>0),
          [sqrt(r/t)-1]/ell                    (mu=0),
          beta[ sqrt(r/t)-cos(beta ell) ]/sin(beta ell)
                                                (mu=-beta^2<0).

For a near corner the outgoing chart slopes at t,r are 1/2+M_(1/4-q)(t,r) and 1/2+M_(1/4-q)(r,t); for far they are 1/2-M_(1/4+q)(t,r) and 1/2-M_(1/4+q)(r,t), because g=1+s-w. For the second chart, reversing the log interval swaps the endpoint values, so the same M with t,r interchanged applies.

At each of eight nonneutral switches, equate its appropriate slope from (S') to its appropriate corner slope. At a neutral corner impose the single diagonal condition that its two side chart slopes sum to 1 (g_1'(1)+g_2'(1)=v=1), with both switches fixed to 1. No further axis or diagonal constraints are needed: the signed-slope construction guarantees axis derivative matching, and the full-slope corner construction guarantees diagonal derivative matching (gtilde'(1)=g(1)-g'(1)).

These equations, q>0, 0<t_i<1 for nonneutral switches, t_i=1 at neutral corners, and beta ell<pi for each trigonometric near corner are sufficient to produce an actual interior convex body. To see this, build all side and corner pieces as stated, transforming the second chart at each seam. All gaps and first derivatives match in angular support coordinates. On each side arc g''=-q; on near arcs g''=-q g/s^2<0 by the positive Dirichlet solution; on far arcs g''=-q w/s^2<0 by its positive Dirichlet solution. The angular support h=h_Q-g/sqrt(1+s^2) therefore has strictly positive curvature density on all open arcs, and no seam curvature atom. As shown by the support curve construction in the all-area theorem, it is the support of a positive-area convex body. Its axial gaps are strictly positive: the side parabola has f(0)=(t B+r A)/L+q r t/2>0. The body is therefore strictly inside all four square sides. This also guarantees g' in (0,1) on every chart (derivative is the corresponding point's x coordinate), 0<g<1+s, and branch consistency automatically. Indeed g/s strictly decreases, g strictly increases; near endpoint g(t)=t yields s<g<1 below t and g<s above t, far endpoint g(t)=1 yields s<g<1 below t and g>1 above t, and neutral endpoint at 1 yields the whole affine branch. Thus no extra feasibility inequalities, numerical convexity test, or a posteriori filtering of invalid supports are hidden in the equations.

## 6. Area and objective as elementary scalar functions

Sum the four side values (S) and four corner values (N),(F), or Z to obtain J_lambda(t_0,...,t_7;types). At a slope-matched constructed body the exact value is P-lambda D. At fixed switches and fixed corner types, the individual arc solutions are stationary for their action with endpoints held fixed. Hence

    D = -partial_lambda J_lambda = q^2 partial_q J_(1/q),

where this derivative holds the switches and types fixed. This is a convenient elementary area equation, avoiding any quadrature; it also follows by differentiating each displayed action and its Dirichlet solution, whose interior first-variation term vanishes by the ODE and fixed endpoints. At q=1/4 the near Dirichlet expression has the smooth power-series limit, so the derivative is defined. The strict trigonometric length condition guarantees local invertibility and differentiability. Neutral terms retain their derivative -1/2 in D.

Set D=1-a. For every feasible root of this scalar equation and the slope-matching system, compute

    p = (J_(1/q)+(1-a)/q)/6.

Every such root is a strictly interior area-a convex body with this exact avoidance probability, by Sections 3–5. Conversely every global optimizer has these types and positive q and obeys the first variation, so its unique stationary arcs are exactly the stated pieces and its parameters solve the equations. Therefore the maximum of this finite root objective is exactly c(a), and attainment follows from the original existence theorem.

This is not a finite list of roots claim: isolatedness, multiplicity, branch continuation, and global comparison remain mathematical tasks. Nor does an arbitrary stationary root imply local maximality. For the all-near constant root the known symmetric family and analytic local stability give the unique D4 optimum. The new exact reduction includes symmetry-broken profiles with one far corner and the possible two-adjacent-corner profiles, and keeps q>=1/4 instead of silently excluding them.

## 7. Next proof targets

- Exclude or classify nonconstant all-near stationary roots; this would show whether center-diagonal separation is necessary for global symmetry breaking.
- For one-far type, prove reflection symmetry across its main diagonal or determine asymmetric branches; solve the finite system and compare its objective to the stable symmetric branch.
- Exclude two-far and neutral cases where possible (area bounds above already remove them for A>=1/4).
- Obtain certified compact parameter ranges on an area interval containing the uppermost critical value, and rigorously enclose all feasible roots rather than just following a numerically discovered branch. The existence and regularity theorem supplies qualitative compactness of the maximizing family, but explicit bounds or a complete root enclosure are additional obligations.

Original source questions: [MO277067](https://mathoverflow.net/questions/277067/is-the-circle-in-the-square-best-at-avoiding-random-lines), [MO275655](https://mathoverflow.net/questions/275655/probability-that-biggest-area-stays-greater-than-1-2-in-a-unit-square-cut-by-ran). No separate original count; the full half-to-full case is already treated by the A137 global certificate.
