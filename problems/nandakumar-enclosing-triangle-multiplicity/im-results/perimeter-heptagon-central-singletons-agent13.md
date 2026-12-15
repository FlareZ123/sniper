# Central heptagon: exact singleton height obstruction and shared-L reduction (Agent 13)

2026-12-15, issue #6243. **Author-level analytic reduction; not a complete heptagon theorem.** Dependencies: A28 [common-contact reduction](perimeter-heptagon-common-contact-agent28.md) and [weighted cone](perimeter-weighted-cone-agent28.md), A141 [wrong-side contact](perimeter-heptagon-central-wrong-contact-agent141.md) and [shared-far exclusion](perimeter-heptagon-central-shared-far-exclusion-agent141.md), A94 [fixed-base comparison](perimeter-cyclic-block-agent94.md). We use the inherited geometric reductions conditionally, not a new independent verification of them. The central placement retains only the all-singleton pattern C+L+D, or LC+L+D and its reflection. Common semiperimeter is one.

## 1. The central singleton must contact both outer vertices

Keep the common-W notation 0<c<r<t<=tS<s<b<d, C=pi+r, D=pi+s, c<L<b; P=(D,0), R=(0,c), X=(c,L), Y=(L,b), Q=(b,d), Z=(d,C), W=0. Use the ordered tracks (A,B,G) from S to the cyclic shift of T. On a base A=L the right and left free normals are B=L+pi-beta and G=L+pi+alpha, respectively, where alpha,beta are its positive interior base angles.

By A141, a C singleton contacts Y,P; its A-coordinate is strictly between L and b. A D singleton contacts Z,X; its A-coordinate is strictly between c and L. In C+L+D, the ordered lifts therefore put D singleton, L singleton, C singleton in that order. On the L singleton B<C and G>D (weak inequalities from ordering, strict because it has no second flush side). The track intervals force the unique nonbase contacts Z and P, respectively. Neither contact can be W.

For LC+L+D, the D singleton still gives G>D at L, so the left contact is P. If the right contact were W, B>C and the L singleton would follow LC in the L block. On this base the singleton's alpha would strictly increase and beta strictly decrease relative to the double. The double has D_L>4, the singleton D_L<4. By A94's strict monotonicity and constant sign of alpha-beta, such a decrease of D_L requires alpha<beta at both. But at LC, beta=L-r<3pi/8<pi/2; both base half-tangents would then be less than one, giving D_L<4 at the double, a contradiction. Thus LC+L+D also forces the L singleton's two contacts to be P,Z. Reflection handles LD+L+C.

## 2. Two exact polynomial constraints at a smooth singleton

Let n_L=(cos L,sin L), e_L=(-sin L,cos L), h be the L support, H=h-n_L.P, J=h-n_L.Z, d0=e_L.(Z-P), a=1-d0. Both heights are positive by smooth stationarity. Also d0>0: P=-ell_P e_s, Z=ell_Z e_r, and each of |L-r|,|L-s| is less than pi/2. Write u=tan(alpha/2), v=tan(beta/2), m=uv, D0=(1+u^2)(1+v^2), Q0=HJ, B0=(H-J)^2. The normalized fixed-base equality and stationarity give
```
H=2m*u/(1+u^2), J=2m*v/(1+v^2),
d0=1-m*(1+cos(alpha)+cos(beta)),
a-m=2m*(1-m^2)/D0, Q0=4m^3/D0.
```
Here 0<m<a<1, D0<4, D0>=(1+m)^2. In particular H,J<=m, m^3<Q0<=4m^3/(1+m)^2. Since 1-m^2>1-a^2 and m^2(a-m)<=4a^3/27 (differentiate or factor (m-2a/3)^2*(m+a/3)>=0),
```
27*H*J*(1-a^2) < 8*a^3.
```
A sharper necessary cap uses the height ratio: putting R=u/v gives H/J=(R+m)/(1+mR), hence J-mH>0 and H-mJ>0, and
```
D0=(1+m)^2 * (1 + m*(H-J)^2/((J-mH)*(H-mJ))).
```
Given any upper cap c0>=m with c0<1, if both denominators at c0 are positive, the right side at c0 bounds D0 above. Otherwise use D0<4. If Dmax is any such upper bound, replace c0 by min(c0, a/[1+2*(1-c0^2)/Dmax]). Iteration preserves an upper bound on m. Reject if Q0>4*c0^3/(1+c0)^2.

There is also a finite exact algebraic test, independent of how tight these inequalities are. The difference identity is H-J=2m(1-m)(u-v)/D0, and D0=(1+m)^2+(u-v)^2. Eliminating D0 and u-v gives the two cubics
```
2m^3-(2a+Q0)m^2+Q0=0,
m^3-3m^2+(4a-a^2-B0)m-(a^2+B0)=0.
```
Subtracting twice the second from the first gives the necessary quadratic
```
(6-2a-Q0)m^2-2(4a-a^2-B0)m+Q0+2(a^2+B0)=0.
```
Its leading coefficient is positive (a<1, Q0<=m^2<1). Thus only two explicit radical candidates for m need be tested against the first cubic and inequalities. No root of either cubic alone certifies a triangle.

## 3. Four-parameter certificate for C+L+D

Use the A141 peak parametrization and interval geometry in the frozen `heptagon_wrong_contact141.cpp` (blob 99efe96d01c0275b1b7a290176d275bb2f14c66e). For C, put Jc=n_r.P, V=tan((b-r)/2), cot=cot(b-r), xp=-e_r.P, delta=1-xp-h_b/sin(b-r). A141's shared-far theorem gives z=1/v_C>6/5 and u_C=Jc(1+z^2)/2<V<50/79. Its polynomial is
```
P(z)=2z delta (1+u_C^2)-Jc[1+3z^2+u_C^2(z^2-1)-Jc cot (1+z^2)^2].
```
On 6/5<z<zmax=sqrt(2V/Jc-1) the singleton stability is automatic: (1+u_C^2)(1+1/z^2)<4. The A141 derivative gives strictly increasing F(z)=delta/Jc at the root, and F(zmax)=zmax. Thus delta<Jc*zmax; signs of P(z) distinguish the unique possible root inside the cone. A lower endpoint can be advanced only when the test lies below every possible zmax and its P interval is strictly positive. An upper endpoint can be lowered on strict negative P; if a particular zmax is already below the test, the actual root is below it anyway. This is an outward interval root enclosure, not floating-point root selection.

The unique possible Y is reconstructed by Hc=2u_C^2/[z(1+u_C^2)] and xY=Hc*cot-h_b/sin(b-r), Y=Hc*n_r-xY*e_r. Reflect across the line of normal angle d/2, exchanging B.q and B.p, for the analogous unique X from D. Then L=-perp(Y-X)/|Y-X|, h=L.X; impose the ordering and halfplane containment and the stationarity tests in Section 2.

[Exact interval search](../sims/heptagon_central13.cpp) imports A141's frozen arithmetic/geometry. It covers the four-dimensional closed peak box by adjacent dyadic shards; every rejection is a necessary-condition failure. A depth cap or explicit visit cap reports nonzero status, never a proof. Local GCC builds passed; the first weaker product-only test reached an unresolved near-coincident-peak box, and the strengthened ratio/quadratic test subsequently reached the explicit 100,000-visit cap on shard 7/16 without an unresolved leaf. This is **incomplete evidence**, not a full cover. The numerical 15 feasible approximate peak-pair samples motivating the inequality are not proof, and no solution-count or 8-vs-9 conclusion follows. Full sharded CI replay is the next certificate gate.

## 4. A one-dimensional shared-L double residual

For LC+L+D, let X be the reconstructed D-singleton contact on c. Both L optima use the P support, and Z is active on the double's C side. The L singleton precedes LC because its B<C. On base L, the double has right half-tangent w=tan((L-r)/2)<50/79, left half-tangent U0>1 (D_L>4). The C-base other angle tangent v0=(1-U0*w)/(U0+w)<1. Stationarity at P on C, with Jc=n_r.P, gives Jc=2w*v0^2/(1+v0^2), hence Jc<w and v0=sqrt(Jc/(2w-Jc)).

Since X lies on L, it is an active support vertex at the LC double. Put HX=n_r.X, K=1-e_r.(X-P). Using the C-base perimeter equation and its right smooth stationarity eliminates the other contact and gives
```
G(w)=HX*(1/w-w)+2*sqrt(Jc*(2w-Jc))-2*K=0,
Jc<w<tan((b-r)/2).
```
The left derivative of G at w is nonpositive: just before the L kink the active contact is X; the right contact P stays fixed. Thus -HX*(1+1/w^2)+2*sqrt(Jc/(2w-Jc))<=0. On w>Jc, w<1, the sign of G' is that of 2*w^2*sqrt(Jc)/[(1+w^2)*sqrt(2w-Jc)]-HX, whose first term is strictly increasing (its logarithmic derivative has numerator 3w-w^3-2Jc>0). Hence on the decreasing branch there is at most one root, aside from a possible stationary endpoint included in the test. This gives a scalar root enclosure rather than another free geometric dimension. For a candidate w, reconstruct L=r+2atan(w), h=n_L.X, U0 as above, and check Section 2.

In addition, the fixed-L pair with common active P,Z obeys a strong exact tie condition. Write U0=k*u, k>1, where u,v are the L singleton half-tangents. The common smooth P contact gives w=v(1+k^2*u^2)/(k^2(1+u^2)). Subtract the equal perimeter equations using the same two active contacts (Z remains active at the C kink, not necessarily its weighted stationary point). The A141 same-contact factorization with left/right swapped yields
```
k^2*((1+v^2)*u^2-1)-2k+v^2=0.
```
The D monotonicity shows u>v, hence v<1. Consequently (1+v^2)*u^2>1, equivalently u^2+m^2>1. This is an additional strict rejection test for the shared-L case, distinct from A141's shared-far theorem. The full scalar-root interval implementation and coverage remain open.

## Status

Analytic progress: forced P,Z contacts in all three surviving central patterns, exact two-polynomial test for the all-singleton geometry, and a scalar-root plus strict tie obstruction for the shared-L double. The full central exclusion is not established by this checkpoint. Exterior placements and distinct-free-contact cases remain separate. No original-area result or verified-solution count changes.
