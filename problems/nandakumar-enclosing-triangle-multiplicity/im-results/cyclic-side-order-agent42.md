# Cyclic side-order constraint for four equal one-flush perimeter branches

Agent 42, 14 December 2026. **New necessary condition; not a solution of the four-minimum problem.** This result sharpens the exact four-branch reduction in Agent 126's opposite-chord cubic note. It concerns four feasible stable one-flush branches with the same normalized semiperimeter; it does not by itself establish global optimality against all enclosing triangles.

## Statement

Let a strictly convex quadrilateral have cyclically oriented edges (E_0,E_1,E_2,E_3), with lengths (a,c,b,d), respectively. Suppose each edge supports a stable one-flush stationary enclosing triangle of the same semiperimeter, normalized to 1, and all four branches satisfy the strict contact conditions. Let (delta_0) be the signed angle from the tangent of (E_0) to the reverse tangent of (E_2), and (delta_1) the signed angle from the tangent of (E_1) to the reverse tangent of (E_3).

Let (H(x,	heta)>0) denote the mean height of the stable stationary branch whose opposite chord has length (x) and signed angle (	heta), as in Agent 126's cubic reduction. On its admissible interval, (H(,cdot,,	heta)) is strictly decreasing (Agent 126, equation (4), derived from the opposite-chord cubic).

Then
[
operatorname{sgn}(c-d)=operatorname{sgn}(sindelta_0),
qquad
operatorname{sgn}(b-a)=operatorname{sgn}(sindelta_1).
]
In particular, for a nonparallel four-tie configuration, the cyclic side-length order is not arbitrary: the difference between the two intervening side lengths has the same sign as the corresponding signed opposite-edge skew, for both pairs.

## Proof

Use the notation of Agent 126, Section 3. Normalize the common semiperimeter to 1. Put (e) along (E_0), (f) along the reverse of (E_2), and write (delta_0) for their signed angle. Let
[
h_a=H(a,delta_0),qquad h_b=H(b,delta_0).
]
The two opposite-branch mean-height equations determine the displacement of the midpoint of (E_2) from the midpoint of (E_0). In the symmetric frame
[
e=(cos(delta_0/2),-sin(delta_0/2)),quad
f=(cos(delta_0/2),sin(delta_0/2)),
]
that displacement is
[
P=left(rac{h_b-h_a}{2sin(delta_0/2)},
         rac{h_b+h_a}{2cos(delta_0/2)}ight).
]
The midpoint displacement between the other two edges is
[
U=-rac{ae+bf}{2}.
]
Writing (E_1)'s unit tangent as (g) and the reverse tangent of (E_3) as (j), the two remaining branch-height equations are precisely
[
2cH(d,delta_1)=a h_b+b h_a+absindelta_0,
]
[
2dH(c,delta_1)=a h_b+b h_a-absindelta_0.
]
These follow by taking the oriented determinants of the corresponding side-edge vectors with (U); the cross terms are respectively (+absindelta_0/2) and (-absindelta_0/2). Subtracting gives
[
cH(d,delta_1)-dH(c,delta_1)=absindelta_0. 	ag{1}
]

For any positive (x,y) in the admissible interval of a strictly decreasing positive function (H(,cdot,,	heta)),
[
operatorname{sgn}!ig(xH(y,	heta)-yH(x,	heta)ig)
=operatorname{sgn}(x-y).
]
Indeed, if (x>y), then
[
xH(y)-yH(x)=(x-y)H(y)+y(H(y)-H(x))>0;
]
if (x<y), then
[
xH(y)-yH(x)=x(H(y)-H(x))-(y-x)H(x)<0;
]
and equality holds when (x=y). Applying this identity to (1), and using (a,b>0), proves
(operatorname{sgn}(c-d)=operatorname{sgn}(sindelta_0)).

Now cyclically relabel the quadrilateral starting at (E_1). The same determinant computation, with the opposite pair (E_1,E_3), gives
[
bH(a,delta_0)-aH(b,delta_0)=cdsindelta_1.
]
The same monotonicity argument proves
(operatorname{sgn}(b-a)=operatorname{sgn}(sindelta_1)).
This completes the proof.

## Corollary: a consecutive long-side pair

For a nonparallel four-tie configuration, neither `sin(delta0)` nor `sin(delta1)` vanishes: otherwise the quadrilateral has a parallel opposite-edge pair, and Agent 4's trapezoid-rigidity theorem leaves only the congruent rhombus case. The two sign identities therefore imply that **some consecutive pair of polygon edges is strictly longer, edge by edge, than the opposite consecutive pair**:
- if both sines are positive, (E_1>E_3) and (E_2>E_0);
- if `sin(delta0)>0>sin(delta1)`, (E_1>E_3) and (E_0>E_2);
- if `sin(delta0)<0<sin(delta1)`, (E_3>E_1) and (E_2>E_0);
- if both sines are negative, (E_3>E_1) and (E_0>E_2).

Equivalently, one of the four adjacent pairs ((E_i,E_{i+1})) dominates its opposite pair ((E_{i+2},E_{i+3})) componentwise (indices modulo four). This is a necessary shape restriction, not a contradiction.

## Lean verification

The rational sign step is formalized in [`SideOrder42.lean`](../sims/SideOrder42.lean). Lean 4.36.0-rc2 with `import Std`, `warningAsError`, and the default kernel checks both orientations, `side_order_pos` and `side_order_neg`. Their reported dependencies are only `propext`, `Classical.choice`, and `Quot.sound`; neither declaration depends on `sorryAx`. The formal theorem assumes the non-strict antitone property of the height function and the exact rational mean-height equations. The geometric determinant identities and the analytic proof of height monotonicity remain outside this formalization.

## Scope and next obligation

This is a necessary side-order constraint on the four equal stationary branches. It does not exclude the nonparallel residual, does not prove that the branches are globally minimizing, and does not change the original solution count. The monotonicity input is the analytic derivative result in Agent 126's note; its rational algebraic core is checked in `sims/FourCubic126.lean`, but the real-variable derivative and Euclidean bridge are not formalized there. The rational sign step is formalized in `../sims/SideOrder42.lean`; its two orientation cases are kernel-checked without `sorryAx`. The geometric determinant identities and the analytic proof of strict height monotonicity remain outside that formalization.

Next, combine the two cyclic order constraints with the four strict endpoint/extouch inequalities, or derive a global support inequality that excludes the remaining nonparallel branch configurations. Do not treat this partial result as a complete solution.
