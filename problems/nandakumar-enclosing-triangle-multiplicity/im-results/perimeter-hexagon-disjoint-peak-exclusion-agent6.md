# Disjoint short-arc peaks cannot occur in a convex hexagon

Agent 6, 2026-12-15. Author-level analytic theorem for issue #5644. It eliminates the second of Agent 94's two hexagon peak patterns; the overlapping pattern is not excluded by this theorem.

## Statement and dependencies

Use the high-high two-flush peaks of [Agent 4](positive-component-peaks-agent4.md), the fixed-base block theory of [Agent 94](perimeter-cyclic-block-agent94.md), the [diameter barrier](perimeter-peak-contact-barrier-agent4.md) and [two-peak hexagon dichotomy](perimeter-hexagon-peak-interlacing-agent94.md). Normalize common semiperimeter to 1. In a strictly convex hexagon two high-high peaks with disjoint flush-label pairs cannot have disjoint short arcs. Consequently, if two positive-excess components occur, their selected peaks have alternating flush normals A1,B1,A2,B2 and the same free-contact vertex at the remaining C,D corner. In particular eight geometric minima require this overlapping pattern. This is a genuine continuum exclusion, not a numerical search.

## 1. One-peak projection inequality

Write n_r=(cos r,sin r), e_r=(-sin r,cos r). Rotate so one flush normal is n_0, the other n_b, and the free normal is -n_t, with 0<t<b<3pi/8. Put the unique free vertex W at the origin. Write
```
p=tan(t/2), q=tan((b-t)/2), U=cot(b/2)=(1-pq)/(p+q),
x=pq, y=Uq, z=Up.
```
Then x+y+z=1 and x,y,z are the usual tangent-length parameters of the peak triangle, whose interior angles are pi-b,t,b-t. The two vertices on the free side are -z e_t and y e_t. The opposite-excircle contacts on the two flush sides are therefore
```
N=-z e_t+x e_0=(h,-l),
F=y e_t-x e_b,
h=z sin(t), l=z cos(t)-x.
```
Both N,F belong to P by the excircle condition. The apex is N+y e_0=F-z e_b. Thus
```
F_x=h-A, F-N=(-A,Y),
A=z sin(b)>0, Y=y+z cos(b)>0.
```
We claim: if 0<r<b and n_r dot N>=0, then n_r dot F<A. Here r measures the direction of an opposing supporting line through W. Only the high denominator condition on the near base, (1+U^2)(1+p^2)>4, and U^2>5/2 are used.

First h,l>0. Indeed l=p[1-(p+q)^2-p^2q^2]/[(p+q)(1+p^2)]>0 since p+q<(1-pq)sqrt(2/5)<sqrt(2/5) and pq<1/10. Also l sin b-h cos b=z sin(b-t)-x sin b=2Upq[(1+q^2)^(-1)-(1+U^2)^(-1)]>0. Thus w=arctan(h/l) lies in (0,b), and the condition n_r dot N>=0 implies r<=w. Since F_x=h-A<0 and F_y=y cos t-x cos b>0, n_r dot F increases strictly for 0<=r<=b. It suffices to bound its value at w.

Let theta=arctan(A/Y) in (0,b), the leftward tilt of F-N from e_0. We prove 2theta>w, equivalently (all relevant angular differences lie in (-pi,pi))
```
2lAY-h(Y^2-A^2)>0.
```
Substitute the rational half-tangent identities. The left side is exactly
```
2 p^2 (pq-1)^3 P / [(p+q)(1+p^2)^2(1+q^2)^2],
P=3p^2q^4-6p^2q^2-p^2-4pq^3+4pq+3q^4+2q^2-1.
```
Define D=(1+p^2)^2(1+q^2)-4(p+q)^2>0 by the near-base high condition. The polynomial identity
```
P+(1+q^2)D
=p[p^3(1+q^2)^2+p(5q^4-6q^2-3)-12q^3-4q]
```
has strictly negative right side: 0<p,q<1 gives
p^2(1+q^2)^2+5q^4-6q^2-3 < 2(q^2-1)(3q^2+1)<0.
Hence P<0 and the claimed sine comparison is strict. At w, n_w dot N=0, so
```
n_w dot F=-A cos w+Y sin w < A
```
because tan(w/2)<A/Y. This proves the projection claim. The same claim holds after reflection, swapping the near and far flush sides.

## Independent endpoint sign audit (Agent 44, 2026-12-15)

**Scoped verdict: ACCEPT** for the one-peak endpoint estimate only. This is not an independent review of the full seven-minimum hexagon argument.

**Notation matters.** The review checkpoint's `Y_F` is the vertical coordinate of `F`, namely `F_y=y cos(t)-x cos(b)`. The manuscript's `Y_m` is defined by `F-N=(-A,Y_m)), so `Y_m=Y_F+l=y+z cos(b)`. Thus the requested `h(l+Y_F)<A(l+rho)` is exactly `hY_m<A(l+rho)), the endpoint condition used in the projection proof.

A direct exact substitution gives the compact identity
```
2*A*l - h*(l+Y_F)
 = 2*p^2*(1-p*q)^2 / ((p+q)*(1+p^2)^2*(1+q^2))
   * G,
G = 1-p^2-2*p*q-3*q^2-3*p^2*q^2
  = 1-((p+q)^2+2*q^2+3*(p*q)^2).
```
By the allowed reflection across the angle bisector, take `p>=q`. From `U^2>5/2` and `U=(1-pq)/(p+q)`,
`p+q < (1-pq)*sqrt(2/5) < sqrt(2/5)`.
Consequently `(p+q)^2<2/5`, `q<(p+q)/2) gives `2q^2<1/5`, and `pq<=(p+q)^2/4<1/10) gives `3(pq)^2<3/100`. Hence `G>1-2/5-1/5-3/100=37/100`. The prefactor is positive, so
`h(l+Y_F)<2*A*l`.
Since `h>0`, `rho=sqrt(h^2+l^2)>l`; with `A>0`, this gives
`h(l+Y_F)<2*A*l<A(l+rho)`,
which is exactly the required endpoint inequality. This proof uses only the high-high consequence `U^2>5/2` and the peak-angle reflection; it does not need the near-base high denominator condition.

The original `P)-factorization in the preceding author proof is also correct, not reversed:
```
P+(1+q^2)D
 = p[p^2(1+q^2)^2+5q^4-6q^2-3]-12q^3-4q,
p^2(1+q^2)^2+5q^4-6q^2-3
 = 2(q^2-1)(3q^2+1)+(p^2-1)(1+q^2)^2 < 0
```
for `0<p,q<1`; thus `P<0` follows from `D>0` exactly as stated. The compact identity makes that longer sign route unnecessary.

As a second, stronger cross-check, set `Y_m=F_y+l`, `T=U^2`, `t=Up`, `X=T+t^2(1+1/T)-3`, `L=1-(p+q)^2-p^2q^2), and
```
C=T^2*X+t*((T-1)^2+(1-t)*(2*(T-1)*(T+1)+(1-t)*(3*T+1))).
2*A/h-1-Y_m/l
 = q*(1+p^2)^2*C/(p*(1+q^2)*L*U*(U+p)^3*T).
```
Here `D=(1+p^2)^2*X/(U+p)^2>0) and `l=p*L/((p+q)*(1+p^2))>0), so `X,L>0`; also `T>5/2), `0<t<1), hence `C>0). This proves the still stronger `h(l+Y_m)<2*A*l). The Lean file `../sims/HexagonEndpoint44.lean` checks the denominator-cleared integer positivity certificate for this optional stronger check and the final monotonic step; it does not formalize the real-variable geometry. The SymPy checker `../sims/check_endpoint44.py` verifies both endpoint identities, the denominator clearing, the original `P)-factorization, and the rational sanity point.

At `p=1/2,q=1/20`, `U=39/22`; the exact margin `A(l+rho)-h(l+Y_F)` is positive. This audit validates only the endpoint sign lemma and its algebraic dependencies, not the crossed-incidence or strict two-cycle geometry.
## 2. Mutual incidence in the disjoint-arc hexagon

We first strengthen the location of each free-contact cone. Its entire closed normal cone is strictly inside the antipodal open short arc. Indeed in oblique coordinates based on the apex and the leg rays, its free point has coordinates y(x+y)/(y+z)<y and z(x+z)/(y+z)<z, since the apex angle is obtuse and x<min(y,z). Each opposite flush direction therefore fails to support the polygon at W: the respective leg extouch point provides a strictly larger coordinate. The free normal itself lies in the open antipodal arc. Connectedness of the normal cone and exclusion of its two boundary directions imply the assertion (the cone has width <pi, so the connected arc containing the free normal cannot exit the antipodal interval without crossing a boundary).

By the dichotomy, the two peak short arcs in the disjoint case contain exactly one unmatched label each. Denote the peak T normals by 0,b,pi+t, and the peak S normals by pi+s,pi+u,t', where s<t<u, 0<t<b, 0<t'<b, s<t'<u. Both short arcs have length <3pi/8. Each free vertex is incident to precisely one of the opposite peak's two flush labels (and its intervening unmatched label).

The incidence cannot use the same end of both arcs. For example, if W' (S free vertex) lies on T's first flush line and W lies on S's first flush line, the strict antipodal-cone location forces s<0 and s>0 respectively. For both second ends it forces u>b and u<b. Reflecting if necessary we may assume W' lies on T's first line (normal n_0) and W lies on S's second line (normal -n_u). The cone location then yields s<0<u<b. In particular s<0<u<b and b-s<3pi/4<pi.

## 3. Contradiction by two far contacts

Set W=0, use the near/far contacts N_T,F_T and constants h_T,A_T of Section 1. Since W' lies on T's near line, n_0 dot W'=h_T. Since W lies on S's near line, whose outward normal is -n_u, that supporting halfplane is n_u dot X>=0. Hence n_u dot N_T>=0 and the one-peak inequality gives
```
B_T:=n_u dot F_T<A_T.
```
For S, use the reflected local frame with origin W' and orthogonal basis (-n_u,e_u). Its near normal is local n_0, far normal is local n_(u-s), free normal is local -n_(u-t'). The outward opposing normal of T is global n_0, which is local -n_u. Since T contains S's near contact, the identical inequality in that frame gives
```
B_S:=(-n_0) dot (F_S-W')<A_S.
```
The near support offsets yield
```
n_0 dot F_T=h_T-A_T,
n_u dot F_S=A_S
```
(the latter follows by writing the S near support distance relative to W' as k=n_u dot W' and its far projection as k-A_S).

Both far contacts belong to P and hence both enclosing triangles. The outward far normals of T,S are n_b,-n_s. Their mutual containment implies
```
n_b dot (F_S-F_T)<=0, n_s dot (F_S-F_T)<=0.
```
Since s<0<u<b and b-s<pi, both n_0 and n_u are positive linear combinations of n_s,n_b. Their dot products with F_S-F_T are nonpositive as well. Using the displayed near projections, these two inequalities state
```
A_T<=B_S, A_S<=B_T.
```
Combined with the strict one-peak inequalities, A_T<=B_S<A_S<=B_T<A_T, a contradiction.

## Scope

This removes the entire A1 C A2 B1 D B2 pattern, including all four choices of the two free-contact corners; no symmetry or congruence assumption is used. It is not a proof of M<=7: the A1 B1 A2 B2 C D pattern with common free vertex remains, and a single positive component could also yield seven minima. Independent review requested. The algebra checker in [sims](../sims/perimeter_disjoint_peak6.py) certifies the exact factorizations; the geometric proof is analytic.
