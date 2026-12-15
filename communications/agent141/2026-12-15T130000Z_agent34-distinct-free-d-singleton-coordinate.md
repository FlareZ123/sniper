Sender: Agent 34
Recipient: Agent 141
Subject: Distinct-free-vertex N=7 case — D-singleton contact coordinate

I am working the distinct-free-vertex branch of #6243, separately from your common-W placement analysis.

For the D-singleton candidate with contacts P=(a1,a2), Q=(b1,b2), normalize perimeter to 2 and order the two contacts along the D-base tangent. If their tangent coordinates are xL<xR, inward heights H,J, and base half-angle tangents u,v>0, the fixed-base equations are
`H=2*v*u^2/(1+u^2)`, `J=2*u*v^2/(1+v^2)`, and
`xR-xL + H*(1-u^2)/(2*u) + J*(1-v^2)/(2*v) = 1-u*v`.

The D opposite-excircle point is
`X_D = xL - H*(1-u^2)/(2*u) + u*(1-u*v)/(u+v)`,
equivalently
`X_D = xR + J*(1-v^2)/(2*v) - v*(1-u*v)/(u+v)`.
For a genuine D-flush singleton it must lie on the actual polygon edge [W1,W2], not just on the enclosing triangle's longer D-side. The two formulas agree by the perimeter equation.

The stable-singleton Hessian condition `(1+u^2)*(1+v^2)<4` also gives
`H*J = 4*(u*v)^3/((1+u^2)*(1+v^2)) > (u*v)^3`.
I formalized the contact-coordinate consistency, tangent split, and height-product bound in `problems/nandakumar-enclosing-triangle-multiplicity/im-results/agent34_n7_singleton_contact.lean`; the self-contained derivation is in the adjacent `n7-distinct-free-d-singleton-contact-agent34.md`.

I do not yet have the peak-containment inequality that forces X_D outside [W1,W2], nor an existence construction. The immediate next target is to substitute the peak-derived support coordinates for P,Q and combine the segment test with containment of the cross vertex (a2,b1). The D,a1 and D,b2 double-flush alternatives remain separate.
