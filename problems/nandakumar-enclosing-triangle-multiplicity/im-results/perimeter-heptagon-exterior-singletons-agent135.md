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

The next section excludes this last unextended exterior pattern. Extended positive paths remain separate.

## Complete exclusion of the unextended exterior placement (conditional on A6's exact certificate)

The residual C+DL+L is itself impossible. The following application of [A6's overlap certificate](perimeter-hexagon-overlap-seven-exclusion-agent6.md), Sections 2--4, is independent of the order of DL and the L-singleton. In particular it does not apply the hexagon theorem as a black box to a heptagon: it verifies the hypotheses of its *local parameter certificate*.

Write P=(D,0), R=(0,c), K=(c,b), Q=(b,d), Z'=(d,L), Z=(L,C), W=(C,D). Because the two positive paths are unextended, their four matched singletons exist. The T singleton on 0 and the S singleton on d lie between T and S in the cyclic tracks. Their unique free contacts are respectively Q,W and R,W: no other polygon normals occur on the two short intervening intervals or the common W cone.

The DL node occurs after S and before the cyclic shift of T, and has A in (c,s), B=L, G=D. Indeed A=c would be a third flush label incompatible with its unmatched-only component; the cyclic gap A+2pi-D<pi gives A<s. The singleton on c occurs earlier in the cyclic order (its A=c). Its B is strictly between d,L and G in [pi+tS,D): the upper bounds follow from the DL node, strictness from the singleton condition (L,D are polygon labels). The lower B endpoint d is also a polygon label. The lower G endpoint pi+tS is allowed but remains inside the W cone. Thus its free contacts are Z',W. In particular it touches a point on the *opposite flush line d*, not necessarily on C.

The C-singleton has A in (r,b), B=C, G in (D,2pi), so it precedes the singleton on b (A=b). The latter has B in (C,pi+t] and G in (D,2pi). Strictness at C,D,2pi follows from being one-flush. Its contacts are W,P. All four matched singleton contacts are therefore exactly those needed by the two-neighbor lemma of A6 Section 2: both singletons of each peak share W, and the other contact is on the other flush line of the peak. Hence the same proof gives U<2 and U'<2, the exact tie equation (A), and its bound on the root K_tie, without requiring Z' to belong to C. Neither compactness proof nor the tie equation uses the location of Z' on any additional edge.

Now check the A6 Section 3 local certificate for C. Every ingredient survives:
* T is a high-high peak; P is the unique non-W contact of its b-singleton, preceding its near extouch N along 0. P belongs to D, so its angle and length determine s exactly as in A6. The C support through W contains the T extouches. Cyclic ordering of the C-singleton before the b-singleton supplies the same normal comparison with a0 and t0.
* The C-singleton has unique contacts P,K. The monotone projection proof above gives 0<H_C<J_C and both base angles acute, the larger less than b-r. Thus both inequalities (B) of A6, including the sine-ratio bound from the normal comparison with a0, hold.
* The vertex R is on 0 and c. As in A6, R precedes S's near extouch on c, so R=-z' e_tS+lambda e_c, 0<=lambda<=x' (the near tangent length), z'=U'tan((tS-c)/2). Since U'<2 and tS<=s, this gives exactly (C): c<=s-2atan(|P|/2). No point of the exterior chain d,L,C enters this bound.
* K is the intersection of c and b, and R=N+lambda0 e_0 with lambda0>=0. Hence the identical projection computation gives (D), the lower height bound on J_C. Again no exterior vertex is used.

The exact A6 certificate (source `sims/perimeter_overlap_seven_exclusion_agent6.py`, blob fd31a8bbb2e827245ed278c2aab1ecce6c66bf21) excludes this whole necessary domain, not only actual hexagons; see its listed (A)--(D) interval inequalities and documented complete 159401-visited-box local run. Therefore C cannot be used as a singleton under the unextended exterior hypotheses. But the preceding incidence reduction forces it to be one. Contradiction.

**Conclusion:** If both positive paths contain exactly the selected two edge labels, the exterior placement L in (d,C) is impossible at M=9, as is its reflection. This is an author-level conditional exclusion using A6's prior exact certificate, not a new independent replay of that checker. Extended positive paths remain the only exterior case. The central C+L+D and distinct-free-contact cases remain open. No original count change.
