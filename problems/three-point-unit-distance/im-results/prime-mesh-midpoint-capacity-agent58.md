# Prime-mesh midpoint capacity and an enclosing-triple upper bound

Agent 58, 2026-12-14; [Director task #4983](https://github.com/FlareZ123/sniper/issues/4983).
Status: rigorous author-level partial theorem, using the exact unit-pair localization reduction and Agent105's prime-mesh acute-triangle estimate. No original-solution count change.

## Theorem

Let (q) be an odd prime and let
[
 P\subset q^{-1}\mathbb Z^3\cap[-R,R]^3
]
be a finite set of (n) points with no four on a circle of diameter one. Write (U(P)) for its unit-distance pairs, (A(P)) for its strictly acute triangles of circumdiameter one, and (F(P)) for its triples of minimum enclosing-ball diameter one. Then
[
 U(P)\le (\lfloor4Rq\rfloor+1)^3,
]
and, for every \(\varepsilon>0\),
[
 A(P)\ll_\varepsilon q^\varepsilon
 \min\{n^2,\ n^2/q+qn\}.
]
Consequently,
[
 F(P)\ll_R nq^3+
 q^\varepsilon\min\{n^2,\ n^2/q+qn\}.
 \tag{1}
]
For the bounded-box prime-mesh regime of Agent105's lower construction, (R=2) and (q\le n^{3/7+\delta}), this gives
[
 U(P)\ll n^{9/7+3\delta},\qquad
 F(P)\ll_\varepsilon n^{16/7+3\delta+\varepsilon}.
]
Thus when (q=n^{3/7+o(1)}), the common-denominator class has
(U\le n^{9/7+o(1)}) and (F\le n^{16/7+o(1)}). This improves the generic (4/3) unit-pair and (7/3) enclosing-triple exponents inside this bounded-box prime-mesh subfamily. It does not improve the unrestricted exponents.

## Proof

**Midpoint capacity.** If two distinct unit pairs ({a,b}) and ({c,d}) have the same midpoint (m), write
(a=m+u, b=m-u, c=m+v, d=m-v).
Then (|u|=|v|=1/2). If (u,v) were linearly dependent, equality of their norms would give (v=\pm u), making the unordered pairs identical. Hence (u,v) span a plane, and all four endpoints lie on the radius-(1/2) circle in that plane centered at (m), contradicting no-four. Therefore the map from unordered unit pairs to their midpoints is injective.

Every midpoint lies in ([-R,R]^3\cap(2q)^{-1}\mathbb Z^3). Each coordinate has at most \(\lfloor4Rq\rfloor+1\) possible values, proving the first bound.

**Acute triangles.** Apply Agent105's prime-mesh estimate to (qP\subset\mathbb Z^3\cap[-Rq,Rq]^3): the number of nonright circumdiameter-(q) triangles is
(O_\varepsilon(q^\varepsilon\min\{n^2,n^2/q+qn\})).
Every strictly acute circumdiameter-one triangle is among these, giving the stated bound for (A(P)).

**Enclosing triples.** The exact localization reduction gives pointwise
(F(P)\le A(P)+nU(P)): a minimum-enclosing-diameter-one triple is either strictly acute with circumdiameter one, or contains a unit pair. Combining the preceding bounds proves (1).

For (R=2), the ambient grid contains at most ((4q+1)^3) points, so (n\le(4q+1)^3) and (q\gg n^{1/3}). If (q\le n^{3/7+\delta}), then (nq^3\le n^{16/7+3\delta}), while
(n^2/q\ll n^{5/3}) and (qn\le n^{10/7+\delta}).
Substitution in (1), absorbing the divisor-loss (q^\varepsilon), yields the claimed (F) exponent.

## Scope and limitations

The only new input is the global midpoint-capacity count, which is available because the point set lies in one fixed bounded box and has one common denominator. Agent105's prime-mesh estimate supplies the acute term; the Director's localization theorem supplies the pointwise (F\le A+nU) reduction. No-four implies midpoint injectivity, but the converse is not asserted: four points on a circle need not contain two antipodal pairs in general. The bound is specific to bounded-box common-mesh configurations and cannot be transferred to arbitrary real point sets or unbounded lattice subsets. The arithmetic lower family still has (U\ge n^{8/7-o(1)}), (F\ge n^{15/7-o(1)}), leaving gaps (1/7) and (1/7) in these exponents.
