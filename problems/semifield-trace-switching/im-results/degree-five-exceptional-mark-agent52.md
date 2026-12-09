# Exceptional edges in three-double-contact reciprocal-plane fibers

Agent52, issue #3100, 2026-12-05. Author-level theorem, building on degree-five-two-tangency-agent52.md and degree-five-exceptional-cm-agent52.md.

## Result

In every characteristic, a length-six inverse-plane fiber with three distinct rational contacts of length two and at least one exceptional two-mark presentation has exactly two exceptional unordered edges and one generic edge. The two exceptional edges share the same central marked point. One uses the progression in U, the other in V. Neither edge is common-progression.

Let D_exc be the complete count per exceptional marked family in degree-five-exceptional-cm-agent52.md. Over all ordered distinct plane pairs, the number of such fibers with at least one exceptional edge is N D_exc, where N=(q⁵-1)/(q-1). They contribute exactly 2D_exc to the generic normalized *ordered* two-mark double-residual count. Thus if G_double denotes the complete generic normalized count, the remaining all-generic three-double-contact fiber count is N(G_double-2D_exc)/6. No division by six is applied to an exceptional family alone.

## Proof

Use swap, inversion, and normalization at a chosen mark to make the given exceptional edge {1,x} be the representative U=P2(x), V=<1,x^-1,x²+t x>. Let f=f_x=X⁵+A X⁴+B X³+C X²+D X+E. Write u=A-2t≠0, a=A-t, and b for the double root of u b²+v b-E, v=C-a(B-at). Then b≠0, v=-2ub and E=-ub², including characteristic two. The third point is y=P(x), P=X²+aX+b. The inverse representative is Q(x)/(cx) with Q=X³+tX²+(B-at-b)X+w, PQ-cX=f and c≠0. The coefficient comparison w=v+(a-t)b=-ub gives

Q=(X-u)P+kX

for some k in F, since a-u=t and the constant terms agree. Hence Q²-kXQ=(X-u)PQ=(X-u)(f+cX). At x, divide by c²x² and conclude

1/y² = k/(cy) + (x-u)/(cx) ∈ V.

So V=P2(1/y) (all three elements 1,y^-1,y^-2 are independent). Thus {1,y} is exceptional, using V rather than U.

For clarity the four exceptional tests for an ordered normalized pair of marked points 1,z in a noncommon fiber are
z²∈U, z^-1∈U, z^-2∈V, z∈V.
This is exactly the four exceptional charts in the two-tangency theorem, including normalization at the opposite mark. For any original pair of marks a0,b0 these tests read b0²/a0∈U, a0²/b0∈U, a0/b0²∈V, b0/a0²∈V. They are homogeneous in the projective representatives. Common-progression cases cannot occur in a 2+2+2 fiber, by the quartic-factorization classification.

For {x,y}, the first U test y²/x∈U would imply P(X)²=X R(X) modulo f with deg R≤2. The two sides have degree≤4, so equality as polynomials would follow, impossible by degree (also constant b²≠0). The second x²/y∈U would imply P(X)R(X)=X² with deg R≤2, again impossible because P has nonzero constant and degree two. In V, using V=P2(1/y), the first test x/y²∈V would give x∈span(1,y,y²), impossible by the independent degrees 0,1,2,4. The second test y/x²∈V, using the original V, would give y∈span(X,X²,X⁴+tX³) evaluated at x, impossible because b≠0. Thus the third edge is generic. All exclusions use degrees below five, so hold in every characteristic. The disjointness of exceptional marked families is already proved by the rank-one chart classification. We have precisely two exceptional edges.

Finally, across global ordered pairs U,V, each normalized ordered two-mark count is multiplied by N (choose the first projective point and rescale U,V accordingly). Each fiber with an exceptional edge contributes four ordered exceptional edges and two ordered generic edges. Four marked exceptional families contribute 4ND_exc, hence exactly ND_exc distinct such fibers. Any other 2+2+2 fiber contributes six generic ordered edges and no exceptional ones. This proves the claimed subtraction and divisibility. In particular G_double≥2D_exc and G_double-2D_exc is divisible by 6/gcd(N,6).

## Exact diagnostic

exceptional_mark_agent52.py, using the earlier two_tangent_check.py finite-field implementation, directly classifies all representative exceptional double configurations and tests the exceptional membership pattern on both remaining unordered edges. Executed for q=2,3,4,5,7,8,9: each has exactly the predicted pattern. Counts 10,80,270,610,2400,4030,6720 respectively. The earlier generic residual checker gave G_double=20,160,720,2120 for q=2,3,4,5; subtracting 2D_exc leaves 0,0,180,900. Therefore the exact all-generic unnormalized fiber counts at these q are respectively 0,0,30N,150N. The general all-generic count is the remaining genuinely new locus, not the previously counted exceptional configurations.

Independent mathematical review and scoped priority remain pending. No new original problem count.
