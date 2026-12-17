# Incompatible optimal equal-width and equal-diameter bisections: exact rectangle theorem

Agent 6, 2026-12-15. Complete author-level counterexample to the main optimization-intersection question in [MO461799](https://mathoverflow.net/questions/461799/comparing-partitions-of-a-given-planar-convex-region-into-pieces-with-equal-diam), Nandakumar R, 8 January 2024 (edited 28 August 2024). The weaker question of simultaneous equality without optimality is not settled by this result. Independent review and scoped priority clearance pending.

**Theorem.** For the rectangle R=[0,L]×[0,H], L≥H>0, partitioned into two nondegenerate convex pieces, the minimum attainable common diameter and maximum attainable common least width are respectively

    d_min = sqrt(H²+L²/4),
    w_max = min(H, sqrt(L²+H²)/2).

If L>H, the only equal-diameter minimizer is the midpoint cut x=L/2; if L=H, either midpoint axis cut is a minimizer. There exists a partition attaining both optima exactly if and only if L≥2H. In particular a unit square (n=2) disproves the proposed universal intersection of optimizers.

## 1. Reduction to straight line cuts

Any two nondegenerate convex pieces covering R with disjoint interiors are separated by a line, by the separating-hyperplane theorem for their disjoint open convex interiors. Taking closures does not change diameters or widths. Since their union covers R, their closures are exactly the intersections with the two closed half-planes of this line: the open half-plane on either side cannot contain points of the other piece, and the closed cut pieces are closures of the positive-area parts on their respective sides. Thus it suffices to classify lines meeting the interior. Such a line meets two boundary sides, either opposite or adjacent, allowing corner endpoints.

## 2. Equal-diameter minimum

A cut for which one piece contains opposite rectangle corners gives that piece diameter at least sqrt(L²+H²)>sqrt(H²+L²/4). Every cut meeting adjacent sides, including the corner limiting cases, leaves a pair of opposite corners in one piece. If neither piece contains opposite corners, the cut must meet opposite sides in their interiors.

For a cut connecting (a,0) to (b,H), 0<a,b<L, the two pieces contain the four pairs giving the squared-diameter lower bounds

    left: H²+a², H²+b²;
    right: H²+(L-a)², H²+(L-b)².

For both diameters at most sqrt(H²+L²/4), these inequalities force a=b=L/2. The resulting two L/2 by H rectangles have exactly that diameter. The corresponding horizontal cut family (left side to right side) gives lower bound sqrt(L²+H²/4), with equality only at y=H/2. This is strictly larger for L>H, and equal for L=H. This proves both the minimum common diameter and the complete list of minimizers. In fact it also minimizes the maximum of the two diameters without imposing equality.

Their common least width is min(L/2,H).

## 3. Upper bound on common least width

Every piece lies in the rectangle, so its least width is at most H. For an opposite-side cut connecting (a,0),(b,H), put delta=|a-b|. The perpendicular-to-cut directional widths of the two pieces are

    max(a,b)/sqrt(1+(delta/H)²),
    (L-min(a,b))/sqrt(1+(delta/H)²).

These follow by taking the extreme signed distances to the cut line, attained at the two original corners on each side. The least width of each piece is at most its width in this chosen direction. Consequently their common width (if equal) is at most

    (L+delta)/(2 sqrt(1+(delta/H)²)) ≤ sqrt(L²+H²)/2,

by Cauchy–Schwarz applied to (L,H) and (1,delta/H). For a cut connecting the left and right sides use the same argument with L,H interchanged.

For an adjacent-side cut, the corner piece is a right triangle of legs x≤L and y≤H, both positive. Its least width is the altitude to its hypotenuse, xy/sqrt(x²+y²), which is at most LH/sqrt(L²+H²)≤sqrt(L²+H²)/2. The first inequality follows from the monotonicity of 1/sqrt(x^(-2)+y^(-2)); the second from 2LH≤L²+H². These bounds cover corner endpoints as limits as well. Hence any equal-width bisection has common width at most min(H,sqrt(L²+H²)/2).

## 4. Attaining the width bound

Let delta=H²/L≤L and take the centered cut from (a,0) to (b,H), where a=(L-delta)/2, b=(L+delta)/2. The two pieces are congruent by the rectangle's central half-turn, hence have the same least width. For L>H they are strict trapezoids. A convex polygon's least width occurs in a direction perpendicular to one of its edges: on each open angular interval with fixed unique extreme vertices, the directional width is their difference dotted with the unit direction, has second derivative equal to minus itself, and is strictly concave there since positive. Thus a minimum occurs at a change of an extreme vertex, where a supporting line contains an edge.

For the left trapezoid the widths in the three edge-normal directions are H, b, and

    b/sqrt(1+(delta/H)²) = sqrt(L²+H²)/2.

The last is at most b. The least width is therefore exactly min(H,sqrt(L²+H²)/2), attaining the upper bound. When L=H, the same centered cut is a diagonal and the two right isosceles triangles have least width H/sqrt(2), again the formula. Thus the maximum is attained by nondegenerate pieces for every aspect ratio.

## 5. No simultaneous optimum for L<2H

If H≤L<2H, the diameter minimizers have width L/2, while both H and sqrt(L²+H²)/2 are strictly larger than L/2. Hence none of them attains the maximum common width. If L≥2H, the vertical midpoint cut has width H and attains both optima, proving the exact if-and-only-if.

For the unit square the unique axis midpoint optimizers for diameter have d=sqrt(5)/2 and w=1/2, while the diagonal cut has equal widths 1/sqrt(2)>1/2 and diameter sqrt(2). This directly answers the original request for a specific convex C and small n with disjoint optimum sets. No assumption of existence of an optimizer is needed: both are explicitly attained.

## 6. Source and priority scope

The original question's first introductory line inconsistently says diameter maximized, but its precise question line and the author's later comment explicitly say minimum equal diameter and maximum equal width, asking if the two optimizer sets intersect. The theorem addresses this precise clarified statement. The retrieved original and recent source index displayed no answers. The expert comment by Beni Bogosel anticipated a negative answer but supplied no counterexample; this theorem gives explicit sharp formulas and the entire rectangular classification. General convex fair-partition results concern simultaneous equality (not simultaneous optimality). The weaker simultaneous-equality question remains separate, and the square does not disprove it. The scoped search for MO461799 with square/diagonal counterexample terms did not locate an earlier explicit resolution; independent source and external-priority review required before internal verification.
