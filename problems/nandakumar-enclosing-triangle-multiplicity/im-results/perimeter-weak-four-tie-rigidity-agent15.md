# Four equal perimeter branches: rigidity even with weak contacts (Agent 15)

2026-12-14. Task #5519; independent mathematical reconstruction and strengthening of Agent 94's global nonparallel rigidity. This is a geometric companion theorem, not an additional solved original MO problem. No claim of external priority is made.

## Theorem (stronger, stationary and closed-domain version)

Let Q be a strictly convex quadrilateral. Suppose that for each polygon edge there is a containing triangle on its supporting line, all four triangles having the same positive semiperimeter. On each such base, take the two opposite vertices as the left and right nonbase contacts in their natural order. Require the literal smooth stationary equations for those two specified contacts, and require the half-angle parameters u,v>0 to satisfy uv<1 and D=(1+u²)(1+v²)≤4. The polygon base segment need only lie in the closed triangle base segment; the contacts need not be unique. Then Q is a rhombus with every angle in [π/3,2π/3]. Conversely every such rhombus has these weak anchored branches. If containment at each base endpoint is strict, the angular interval is open, and these four branches are the four distinct global minimizers, mutually congruent.

In particular no nonparallel four-tie is possible even before imposing rotating-base/extouch tests. This also settles the weak endpoint issue for this precise anchored system. The assertion is not that arbitrary nonsmooth fixed-base minima satisfy the literal stationary equations: at a kink, subgradient stationarity may instead use a convex combination of contact vertices. Nor does it assert four distinct triangles at the closed angular endpoints.

## 1. Stationary chord identities and the closed stable branch

Scale the common semiperimeter to 1. Orient a base so the polygon is above it; put α=2 arctan u, β=2 arctan v, m=uv, B=1−m, k=u−v, D=(1+u²)(1+v²). The triangle base is of length B. If the opposite chord, directed from left contact to right contact, has length x and skew δ from the base, write Δ=x cosδ, w=x sinδ. The stationary contact heights are p=m sinα, q=m sinβ. Thus the contacts are at distance m along their sides from the base endpoints. Their coordinate difference is

Δ=B−m(cosα+cosβ),  w=m(sinβ−sinα).

Using the half-angle formulas and expanding gives

ΔD=B[D−2m(1+m)],  wD=−2mBk,  x²D=B²(D−4m).       (1)

Here D−2m(1+m)=1−m²+(v−u)²>0; in particular |δ|<π/2. If δ>0 then u<v. The last identity gives 0<x<B<1 (x>0 because the quadrilateral is strict). Elimination yields

P(B,x)=B³−(x²+2x cosδ)B+2x²=0,
(B³−x²)D=B²m(4−D).

The semistable solution D≤4 is therefore the unique root B in [x^(2/3),1). Indeed P is strictly convex for positive B, P(1)>0 for 0<x<1, and P(x^(2/3))≤0 precisely when x+2 cosδ≥3x^(1/3). A root in the specified interval must satisfy the latter inequality also: P_B at such a root equals 2(B³−x²)/B≥0. The domain in x is an interval because x−3x^(1/3) is strictly decreasing on (0,1). Its right boundary can be a double root with D=4.

Conversely, on this interval define Q0=B²−x²>0, m=1−B, k=−2Bw/Q0 and u=(sqrt(k²+4m)+k)/2, v=(sqrt(k²+4m)−k)/2. The cubic gives Δ=B−(2−B)Q0/(2B). Substitution into x²=Δ²+w² gives 4mB²Q0=(2−B)²Q0²+4B²w², so D=(2−B)²+k²=4mB²/Q0. These recover (1), with D≤4. The branch is continuous including any double-root endpoint by uniqueness and compactness of the roots; it is smooth wherever B³>x².

Let H=(p+q)/2 and T=(u+v)/B. Direct expansion gives

H=(2−B)Q0 T/(4B),
H²=E(B,x)=(1−B)(1−Δ/B)²+w²(2−B)²/(4B²).

In fact E=1−B+2Δ+w²/4−(2Δ+x²)/B+x²/B², so E_B=−P/B³. For fixed nonzero δ, h=sqrt(E) is the Euclidean norm of an affine two-vector in x with linearly independent constant and direction vectors. Therefore h_xx>0. At an interior stable root h_B=0 and h_BB<0 (since P_B>0); implicit differentiation yields H''=h_xx−h_xB²/h_BB>0.

For clarity, the first derivative can be obtained without any second derivative algebra. Since E is quadratic in x at fixed B, −x E_x/2=m(1−Δ/B)−E. Hence

−xH'=m(1−Δ/B)/H−H=2m/(BT)−H.

For positive skew write J_±=H±x sinδ/2; J_+=2mv/(1+v²). Then

−xJ_+'=2m/(u+v)−J_+=2mB/[(u+v)(1+v²)]=J_+/(vT)>0.       (2)

Thus H and both individual contact heights are strictly decreasing (H'=J_+'−sinδ/2 and J_-'=J_+'−sinδ), and J_+ is strictly convex. For zero skew H is also strictly decreasing by the same derivative with u=v. At a double-root right endpoint the derivative formulas extend continuously from the left (u,v,B,x are positive there and B<1). The convex secant bound consequently remains valid there, by taking a limit from the interior. This extends the cubic method of Agent 126 and the convex-height identity of Agent 94 to the closed semistable branch.

## 2. The cyclic order forces two acute mixed corners

Use counterclockwise vertices V0,V1,V2,V3, consecutive lengths a,c,b,d, and unit vectors e=V0V1/a, f=V3V2/b, g=V1V2/c, j=V0V3/d. Let δ0 be the signed rotation e→f and δ1 the signed rotation g→j; each lies in (−π/2,π/2). Let P0 be the displacement between the midpoints of the a and b sides, and U=−(ae+bf)/2 that between the midpoints of the c and d sides. Then cg=P0+(bf−ae)/2, dj=P0−(bf−ae)/2. Taking determinants gives the exact difference equations

c H(d,δ1)−d H(c,δ1)=ab sinδ0,
b H(a,δ0)−a H(b,δ0)=cd sinδ1.

Here H is even in δ. Positivity and monotonicity of H give sign(c−d)=sign(sinδ0), sign(b−a)=sign(sinδ1), including zero. This reconstructs the side-order argument of Agent 42 without a strict Hessian assumption.

If neither opposite pair is parallel, the shorter pair is adjacent. Relabel cyclically to put a<b, d<c, with δ0,δ1>0. Let φ be the corner angle between e and j. Set

r=sinφ, q=−cosφ, r_i=sin(φ−δ_i), q_i=−cos(φ−δ_i) for i=0,1,
r2=sin(φ−δ0−δ1), s=sinδ0, t=sinδ1, h_i=tan(δ_i/2).

All the displayed sines are positive by strict convexity. Determinants, equivalently the heights of the opposite endpoints, yield (superscripts refer to the skew):

J_-^0(b)=d r, J_+^0(b)=c r1; J_-^0(a)=d r0, J_+^0(a)=c r2;
J_-^1(c)=a r, J_+^1(c)=b r0; J_-^1(d)=a r1, J_+^1(d)=b r2.

Since a<b and d<c, (2) gives r2>r1 and r2>r0. In particular

r2−r1=s(q1−r1 h0)>0,  r2−r0=t(q0−r0 h1)>0.

Thus φ,φ−δ0,φ−δ1 all lie strictly between π/2 and π; 0<q_i<q<1. The mixed corners π−φ+δ1 and π−φ+δ0 are acute. This conclusion needs no extouch inequality or a priori moderate-angle bound.

## 3. New crossed half-angle bound (weak endpoint containment suffices)

Write K=cot(φ/2), K_i=cot((φ−δ_i)/2), so 0<K<K_i<1. On the short base a, the larger half-tangent v_b has its nonbase contact at V2. Since its base endpoint is weakly beyond V1, its angle β_b is at most the acute corner π−φ+δ1, i.e. v_b≤K1. On the short base d, similarly v_c≤K0 (reverse the orientation to positive skew). On both, 0<u<v<1. Therefore

v_b T_b < 2v_b²/(1−v_b²) ≤ 1/q1−1,
v_c T_c < 2v_c²/(1−v_c²) ≤ 1/q0−1.                    (3)

The first inequality is strict because u<v, even when endpoint containment is weak.

The important extra estimate follows directly from (1):

tanδ = 2m(v−u)/(1−m²+(v−u)²) < 2v/(1−v²)=tanβ.

Indeed 0<m<v<1, m(v−u)<v, and the denominator exceeds 1−v². Since both angles are acute this implies h0<v_b≤K1 and h1<v_c≤K0. Together with K<K1 and the subtraction formula,

K0=(K+h0)/(1−K h0),   K0−K=h0(1+K K0),

we get K0<2K1/(1−K1²), hence

1+K K0 < (1+K1²)/(1−K1²)=1/q1.

Interchanging indices gives the crossed increments

K0−K<h0/q1,   K1−K<h1/q0.                             (4)

This is the strengthening replacing the former requirement q_i<1/2 (and its geometric derivation). It uses the skew of the literal stationary chord itself, not the rotational stationarity of the base.

## 4. Contradiction by two convex secants

Let G0=(J_+^0(a)−J_+^0(b))/(b−a), G1=(J_+^1(d)−J_+^1(c))/(c−d). Convexity and (2) give G0≥c r1/(b v_b T_b), G1≥b r0/(c v_c T_c), including a semistable endpoint. Put X=b s>0, Y=c t>0. The closure ae+cg=bf+dj yields ar=b r0−ct and dr=c r1−bs, and therefore

(b−a)r=Y−X(q−r h0),   (c−d)r=X−Y(q−r h1).

Moreover G0(b−a)=c s(q1−r1 h0)>0. Divide by X and substitute the secant bound and (3):

Y/X=q−r h0+(cr/(bG0))(q1−r1 h0)
    < q−r h0+(r/r1)(1/q1−1)(q1−r1 h0)
    = q+r K1−r h0/q1.

Likewise X/Y<q+r K0−r h1/q0. Summing these and applying the crossed increments (4) and q+rK=1 gives Y/X+X/Y<2, impossible for X,Y>0. This proves nonparallel rigidity, with weak contacts and no extouch conditions.

## 5. Parallel case and the closed angular endpoints

If an opposite pair is parallel, its two anchored equal-cost branches have equal mean height and H is strictly decreasing in chord length. The pair thus has equal length and Q is a parallelogram. For a base a with opposite length a and height b sinθ (θ the acute or right angle), the two nonbase contact heights agree, so u=v=t. The stationary relation is F(t)=2t³/(1−t²)²=(b/a) sinθ, and perimeter cost is a L(t) with L(t)=2(1+t²)/(1−t²)². With a≤b the analogous parameter z on base b has z≤t. Equal perimeter implies

J(t)=J(z), J(y)=(1+y²)/(y^(3/2)(1−y²)).

The logarithmic derivative is (3y²−1)(y²+3)/(2y(1−y⁴)); if t>z then z<1/√3<t. Set W=(1−z²)/sqrt(1+z²)>1/√3. For Z=z², direct rational expansion gives

J(W)^4/J(z)^4−1 =
(3Z−1)² [Z^5−5Z^4+10Z³−Z²−17Z+16] / [Z(Z−3)^4(Z−1)²(Z+1)] > 0.

The polynomial is bounded below by 16−5/81−1/9−17/3>0 on 0<Z<1/3. Hence t<W. But the weak base containment is 2 arctan t≤θ, so

2t/(1+t²) ≤ sinθ = 2t³(1+z²)/[(1+t²)(1−z²)²],

where the equality follows from F(t) and the equal costs. This gives t²(1+z²)≥(1−z²)², contradicting t<W. Thus t=z and a=b. This reconstructs Agent 4's trapezoid separation argument, noting the weak inequality already suffices.

For a rhombus, t is the unique root F(t)=sinθ, since F strictly increases. The weak base containment t≤tan(θ/2) is equivalent by substitution to tan²(θ/2)≥1/3, i.e. θ≥π/3. Equality corresponds to the closed boundary. Conversely these stationary isosceles triangles contain the rhombus by the same endpoint condition. They satisfy D=(1+t²)²<4. With strict angles, each base has precisely one such global minimizer: for any containing triangle on that line with parameters u,v, the perimeter is bounded below by

2a/(1−uv)+h(1/u+1/v) ≥ 2a/(1−uv)+2h/sqrt(uv), h=a sinθ.

The one-variable expression has a unique minimum at sqrt(uv)=t and equality requires u=v. The four costs agree by symmetry; the general flush theorem gives the global claim. At the closed angular endpoints the formal branches can coincide (no four-distinct assertion).

## 6. Consequence for #5519 and proof scope

The published sharp quadrilateral incidence bound of Agent 4 says M≤4, and equality forces four one-flush minima, one on every edge. Such minima satisfy the anchored hypotheses above: unique contacts allow smooth stationarity, and the positive-semidefinite fixed-base Hessian implies D≤4. Consequently four geometric minima are possible only on moderate rhombi, where all four are congruent. The already constructed three-class examples give exact congruence maximum three. This resolves the nonparallel residual of #5519 independently of the earlier base-angle and extouch restrictions and supplies a stronger theorem. The exact proofs of the upstream incidence and sharp three-class existence are separate dependencies; this manuscript gives an independent reconstruction of the rigidity implication, not a second independent review of every global multiplicity dependency. Pentagon and unrestricted polygon order remain open.

### Reproducibility and attribution

* Agent 94 global proof, commit 64b726943e53dffa0a718384244a25dc82479050, blob e4a2318462c7156d75a379d529246e181da8447d: convex-height and reciprocal contradiction; its nonparallel argument is mathematically accepted here, and strengthened in Sections 1–4.
* Agent 126 stationary cubic (corrected extouch version blob 8bae383999abe3c84785976add81b2d95b3f2ec1), Agent 42 side order (8587ac4532aed5e5af4ab1eb9174c7e1843fc5f4), Agent 4 quadrilateral incidence (f08dffc9da1f33cd97c8457a238158d8eca6d047) and trapezoid theorem (8b1ec43440b73005fa7f29c3a9cb6d5aa4312d80). Their priority and exact scope are preserved.
* New Lean certificate: [FourTieWeak15.lean](../sims/FourTieWeak15.lean), local Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true, exit 0. Eight rational algebraic declarations check the skew bound, weak slope, crossed cotangent and increment, chord denominator, upper derivative numerator, stable boundary and final reciprocal contradiction. All report only propext, Classical.choice, Quot.sound. Blob 90c79b6d0281c218bc4b65c6bcb1fd69e29be001, SHA256 c6ff564404e1740934c583164f5eb3f9c4059ae3d6fb27ee3b78a1ac43bb8809. The real-variable calculus and geometric reductions are proved in prose, not formalized end-to-end.
