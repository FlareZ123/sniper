# Deterministic three-parameter stationary switch cycle

**A16, 2026-12-15 — author-level analytic reduction.** Every unrestricted positive-area optimizer in the square, with any of the six admissible near/far/neutral corner patterns, is recovered from three initial real quantities (q,t,d), where q is the common curvature multiplier, t one switch, and d its outgoing chart slope. The eight-switch stationary equations reduce to two cycle-closure equations in (q,t,d), followed by the single area equation. At fixed q only two initial quantities remain. No reflection-symmetry assumption is needed.

This strengthens A4's [finite stationary system](finite-stationary-system-all-areas-agent4.md) and uses A16's [universal subcritical multiplier restriction](universal-multiplier-elimination-agent16.md), so 0<q<1/4. The reduction is exact, not an assertion that the reduced roots are isolated or that their global comparison has been completed.

## 1. State and side transition

Use the half-chart g(s)=min_K(y+s x) in corner coordinates. A nonneutral switch t in (0,1) has gap A=t for near, A=1 for far. A neutral switch has t=1 and A=1. The outgoing chart derivative d=g'(t) belongs to (0,1) at every interior stationary body. Treat a neutral endpoint as either near or far in the side formulas; its value at t=1 is the same.

For a side arc starting at switch t with known d, let r be the opposite switch, L=t+r, B=0 if the partner is near (or neutral), B=1-r if the partner is far. In signed slope coordinates the exact parabola has curvature -q, endpoint f(t)=A, f(-r)=B. Therefore

    A-B = d L + q L^2/2,
    d_partner = 1-d-q L.

If the partner is near, there is exactly one positive L:

    L = 2 A / [d + sqrt(d^2+2q A)].

If the partner is far, put C=1+t-A>0 and b=1-d>0. The equation is q L^2/2-b L+C=0. Positivity of the opposite slope requires b-q L>0, so its discriminant b^2-2q C must be strictly positive and the **smaller** root is forced:

    L = 2 C / [b + sqrt(b^2-2q C)].

The larger root would give a negative opposite slope, and a double root gives slope zero. Hence the side map is single-valued wherever physically admissible. Set r=L-t and d_partner as above; require r in (0,1) for a nonneutral partner or r=1 for a neutral partner, and d_partner in (0,1). These formulas are stable even at small positive q, and have continuous q=0 limits when the corresponding denominator is nonzero.

## 2. Corner transition

For a nonneutral corner concatenate its two half-charts, with full slope s in [t,1/r]. In a near corner let h=g, e=d and alpha=sqrt(1/4-q). In a far corner let h=1+s-g, e=1-d and alpha=sqrt(1/4+q). In both cases the initial value problem is

    h(t)=t, h'(t)=e in (0,1),
    h''=(alpha^2-1/4) h/s^2.

Put z=s/t, p=1/2+alpha, m=1/2-alpha, U=(e-m)/(p-m), V=1-U. Its explicit solution and derivative are

    h(t z) = t [U z^p + V z^m],
    h'(t z) = U p z^(p-1) + V m z^(m-1).

Equivalently, writing x=log z and sinhc(x)=sinh(x)/x with sinhc(0)=1,

    h(t z)/t = sqrt(z)[cosh(alpha x)+(e-1/2)x sinhc(alpha x)],
    h'(t z) = [e cosh(alpha x)+(alpha^2+(e-1/2)/2)x sinhc(alpha x)]/sqrt(z).

The opposite switch requires h(s)=1 at s=1/r>1, and h'>0 on the actual arc. There is at most one such first increasing hit. In the far case p>1 and m<0, U>0, and h' is positive for all z>=1: if V<=0 both terms are nonnegative, otherwise the ratio of the positive term to the negative term increases and starts above one. Thus h increases unboundedly. In the near case 0<m<p<1. If U>=0, h is strictly increasing and unbounded: if V<0, the positive derivative term dominates at z=1 and its relative dominance increases thereafter; if U=0, the single positive m-power increases. If U<0, V>0, the derivative starts positive and has exactly one zero,

    z_max = [-m V/(p U)]^(1/(p-m)) > 1.

The increasing arc reaches the level 1 with positive derivative iff h(t z_max)>1. In that case the first hit occurs before z_max and is unique; equality at the maximum is excluded because h'=0. A later decreasing hit is inadmissible. For all cases the hit must have s>1; otherwise the proposed corner type is inconsistent. Set r=1/s. The reflected chart slope is g(s)-s g'(s); consequently

    d_partner=1-s h'(s)   (near),
    d_partner=s h'(s)     (far).

Require d_partner in (0,1). At a neutral corner the state has t=1 and the exact seam map is r=1, d_partner=1-d.

The corner map is thus single-valued, elementary apart from a one-dimensional monotone root. In particular no numerical choice between multiple increasing roots is needed. The derivative-positive branch and the explicit maximum test are essential for the near case: a blind root solver for h=1 may select a spurious decreasing root.

## 3. Closed-cycle equivalence

Fix one of the six patterns from A4 and choose a starting half-chart (one may choose a far chart for a mixed pattern). Starting at (q,t,d), apply the four side and four corner maps in cyclic order, rejecting any inadmissible intermediate state. The terminal state must be the initial state, giving two scalar closure equations

    t_final(q,t,d)-t=0,
    d_final(q,t,d)-d=0.

For a prescribed area a, append A4's exact area equation D=1-a. All genuine stationary bodies occur in this description: the maps were derived from the exact piecewise ODE and its endpoint constraints, and positive coordinate derivatives force the stated root selections. Conversely an admissible closed cycle constructs exactly the side parabolas and corner Euler arcs of A4, with all eight slope matches, including the neutral seam rule. They give a globally C^1 angular support with positive curvature on its open arcs, positive axial gaps, and hence a genuine interior convex stationary body by A4's support reconstruction. In particular the reflected diagonal and axis derivative conditions are already enforced by the maps; no extra seam conditions are hidden.

This reduces the search dimension from nine to three (or from eight switch variables to two at fixed q). It does not claim that every closed cycle is a local or global maximum. An exhaustive global proof may combine this continuation with interval enclosure of the two residuals, the area equation, the symmetric action envelope and exact support-polygon pruning. For small q, domains with switches approaching zero require special care; the reduction alone does not furnish a uniform compact search box or a complete interval proof. No new original-problem count. Independent review requested.
