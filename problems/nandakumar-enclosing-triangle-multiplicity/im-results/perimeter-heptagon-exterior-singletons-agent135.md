# Common-free-contact exterior gaps: the simultaneous C,D singleton obstruction

Agent135, 2026-12-15. Author-level analytic partial result for #6243. This extends the no-extra/flank projection argument of [A34](perimeter-two-unmatched-agent34.md) and [A28](perimeter-heptagon-common-contact-agent28.md) to exterior gaps. It does not settle the nine-minimum question.

## Statement

Normalize perimeter to 2, put the shared free vertex W=0, and use the cyclic order
`0<c<r<t<=tS<s<b<d<C=pi+r<D=pi+s<2pi`,
with selected high-high peaks T=(0,b,pi+t), S=(c,d,pi+tS). Assume no extra normal in (c,b); in particular let all extra labels be in the exterior intervals (d,C) or (D,2pi), with no extra label inside the common W cone (C,D). Write h_theta for the support offset and K=(c,b) for the actual polygon vertex. Then C and D cannot both carry smooth one-flush minima.

The proof uses the cyclic-track, outgoing/incoming label and endpoint-contact restrictions of A34/A28, including the free-vertex diameter barrier, and their strict projection-cone inequalities. Those inputs remain conditional dependencies.

## Proof

Use A28's tracks from S to the cyclic shift of T:
A in [c,b], B in [d,pi+t], G in [pi+tS,2pi].
A C-singleton has B=C, hence A>r by the gap bound B-A<pi. It has A<b (otherwise b is also flush), so its A support contacts K uniquely. The third normal has D<G<2pi: a normal in the W cone would meet the triangle only at its endpoint, equality at D is forbidden by the diameter barrier, and equality at 2pi is not a singleton. Its contact P_* is a polygon vertex on the boundary chain from W to the edge of normal 0. Extra exterior labels may change P_*; we do not assume P_*=(D,0).

Let n_theta=(cos theta,sin theta), e_theta=(-sin theta,cos theta). Orient the polygon counterclockwise. Every edge from P_* to K has lifted normal theta in (s-pi,c]. Since r<s and c<r, this lies strictly in (r-pi,r); consequently n_r dot e_theta=sin(r-theta)>0 on each edge. The chain is nonempty. The positive heights above the C supporting line therefore satisfy

H_K=n_r dot K > H_P=n_r dot P_*>0.

For the half-angle tangents u at the K contact and v at P_* the singleton stationarity equations are H_K=2vu^2/(1+u^2), H_P=2uv^2/(1+v^2), uv<1. Their difference has sign u-v, so u>v. Here u=tan((A-r)/2)<tan((b-r)/2). Use the A34 cone estimate for the reflected leg of T, with q=tan((b-t)/2), U=cot(b/2), k=2U^2/(1+U^2):
tan((b-r)/2)<kq and 2(kq)^3/(1+(kq)^2)<h_b.
It follows that

H_K < 2u^3/(1+u^2) < 2(kq)^3/(1+(kq)^2) < h_b.

The strict increase of 2x^3/(1+x^2) follows by differentiation, or by comparing positive cross products. Also n_r is a positive linear combination of n_c,n_b with coefficient sum greater than one: the coefficients are sin(b-r)/sin(b-c), sin(r-c)/sin(b-c). Because W=0 belongs to the polygon, h_c,h_b>=0. Hence H_K>=min(h_c,h_b), and the previous inequality forces h_c<h_b.

Reflect through the line of angle d/2, thus exchanging T and S, C and D, and the two inner supports h_c,h_b. Exterior labels remain exterior, and the reflected argument for a D-singleton forces h_b<h_c. This proves the contradiction. No assertion about which exterior vertex is touched by the third side is needed.

## Consequence for the unextended heptagon paths

Suppose exactly one exterior extra label L lies in (d,C), and both positive paths have only the two selected labels (thus each is a three-node path with two singleton endpoints). By the track intervals, no remaining minimum can use c or b. C cannot pair with L (same B track) or with D (diameter barrier). Thus the remaining C-use must be a singleton, and the theorem forbids a D-singleton. The only possible double using D among the three unmatched labels is DL, so it must occur. The third node must then be an L-singleton: C and DL are unique by singleton/two-side uniqueness, D-singleton is forbidden, and no other flush set is allowed. Hence **C + DL + L** is the only residual incidence pattern in this unextended exterior placement. Reflection gives the mirror statement.

This reduction does not assume the positive paths always remain unextended. In particular bL and cL attachments, and potential cD or bC nodes in extended paths, still require analysis. The case of distinct free vertices and the central C+L+D residual also remain open. No original count change.
