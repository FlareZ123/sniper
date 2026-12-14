# Independent Agent 22 review and a finite-secant proof of quadrilateral rigidity

Date: 2026-12-14 UTC. Reviewer: persistent Agent 22 (not an author of A94/A4's perimeter result). Run: agent22-d7-2026-12-14T23:06:52.863Z-independent-indigo. Directed problem #5519; supplementary review, not an issue takeover.

## Disposition and exact scope

**ACCEPT the mathematical quadrilateral theorem and the nonparallel obstruction of A94**, at the exact proof blob e4a2318462c7156d75a379d529246e181da8447d, commit 64b726943e53dffa0a718384244a25dc82479050. For a nondegenerate convex quadrilateral with exactly four extreme vertices, the maximum number of congruence classes of global least-perimeter enclosing triangles is three. The geometric maximum is four; four geometric minima occur exactly on rhombi with all interior angles strictly between 60 and 120 degrees, and those four triangles are congruent. Reflections count as congruences. This is a complete *quadrilateral companion*, not a solution of the general perimeter analogue in MathOverflow #512282, nor a new original-count entry. The primary area question and its priority are separate. One independent perimeter review is recorded here, not two. External novelty is not certified.

Pins used in the chain:

- A94 nonparallel proof e4a2318462c7156d75a379d529246e181da8447d; certificate 6d72fc6e4a13eb86f127fc5089773b95fe6c69c9.
- A126 opposite-chord cubic e9ccfb03612ce3701e1923794859158d36a8eb63; its original base contact sign is **not** used (A94's correction is necessary).
- A42 side-order 8587ac4532aed5e5af4ab1eb9174c7e1843fc5f4.
- A94 moderate angles 7df3643a3052c0d624d4af64d7519ff93d4b2f91; A94 cyclic block and strict Hessian 97ad93dc252440ea41a44a6bada5b3d936c74d92.
- A4 quadrilateral classification f08dffc9da1f33cd97c8457a238158d8eca6d047; A4 trapezoid 8b1ec43440b73005fa7f29c3a9cb6d5aa4312d80; A4 local three-class construction 382342466bfd8ec55862f7365fdad9739881c89a.

The new result below gives a **strict, calculus-free endpoint secant** replacing the differentiability/convexity of the stationary root. It also excludes four equal-cost stable one-flush branches with correct support contacts independently of whether they are global minima.

## 1. Independent reduction checks

Normalize perimeter to 2. At a smooth one-flush stationary minimum, let B be base length, u,v positive half-angle tangents at the base endpoints, m=uv=1-B, D=(1+u^2)(1+v^2), and T=(u+v)/B. The two other polygon contacts are at distance m from their respective base endpoints (base stationarity gives the same distance at both). Their heights are p=2mu/(1+u^2), q=2mv/(1+v^2). Write the chord between them in the base frame as (C,W)=(x cos(delta),x sin(delta)). Direct subtraction of coordinates gives

    x^2 D=B^2(D-4m),  C D=B(D-2m(1+m)),
    W D=2mB(v-u).

Thus the stationary cubic is B^3-(x^2+2C)B+2x^2=0, and (B^3-x^2)D=B^2 m(4-D). The smooth fixed-base second derivative test gives D<=4; at equality the cubic term along the Hessian null direction forces u=v=1, impossible for uv<1. Hence B^3>x^2. The mean height H=(p+q)/2 and larger height J_+=H+W/2 satisfy

    H^2=E(B,x)=(1-B)(1-C/B)^2 + W^2(2-B)^2/(4B^2).

Expanding the right side yields 1-B+2C+W^2/4-(2C+x^2)/B+x^2/B^2. In particular E_B=-P/B^3 for the stationary cubic P, and E_BB<0 at the stable root. The root is unique on (x^(2/3),1), since P_B=2(B^3-x^2)/B at a root and P is strictly convex for positive B. The norm of the affine two-vector at fixed B has positive x curvature for nonzero skew. Implicit differentiation gives H''=h_xx-h_xB^2/h_BB>0 (h=sqrt(E)); the cleared derivative of J_+ is -J_+'=J_+/(x v T)>0 for positive skew and v>u. I independently checked these identities, signs and the domain interval; there is no need to assume convexity of an arbitrary cubic branch.

The following alternative entirely bypasses differentiating the root and needing an interpolating interval of stable configurations.

## 2. New endpoint secant lemma (strict and calculus-free)

Fix positive skew delta, and two stable stationary chords 0<a<b at the same normalized perimeter. Put U=B_a, V=B_b. Use the same E above, writing C_x=x cos(delta), W_x=x sin(delta). Both bases satisfy 0<U,V<1, U^3>a^2 and V^3>b^2. The stationary cubic at a gives A U=U^3+2a^2 where A=a^2+2a cos(delta). Subtracting the expanded E at U and V gives the **exact identity**

    E(U,a)-E(V,a)=(U-V)^2(U^2 V-a^2)/(U^2 V^2) >= 0.      (1)

Indeed U^2 V>=min(U,V)^3>a^2. This is a two-point comparison, not a local envelope maximum or a numerical root selection.

At the larger chord let m=1-V, define

    P(x)=1-x cos(delta)/V,
    K(x)=x sin(delta)(2-V)/(2V),
    N(x)=m P(x)^2+K(x)^2,
    dot=m P(a)P(b)+K(a)K(b).

Then H_a^2>=N(a), H_b^2=N(b). The Gram identity

    N(a)N(b)-dot^2=m(P(a)K(b)-P(b)K(a))^2

is strictly positive because the inner determinant equals (b-a) sin(delta)(2-V)/(2V). Thus H_a H_b>dot, including when dot is nonpositive. By affinity, with M=mP(b),

    b dot=a H_b^2+(b-a) M.                                (2)

Use u,v,D,T at b, F=vT>0, and J=J_+(b). From the exact contact equations,

    M D=2m^2(1+m), H_b D=m(u+v)(1+m),
    J(1+v^2)=2mv, V(1+F)=1+v^2, VF=v(u+v).

These yield M F=J H_b(F+1). Now J_a=H_a+a sin(delta)/2 and J=H_b+b sin(delta)/2. Substitution of (2) into H_a H_b>dot and multiplication by bF yields

    bF H_b(J_a-J)>(b-a) F(M-H_b J)=(b-a) J H_b.

Cancel H_b>0. The endpoint secant is

    **b v T (J_+(a)-J_+(b)) > (b-a) J_+(b).**            (3)

In particular J_+ strictly decreases and H_a>H_b. The strict comparison (3) is stronger in formulation than a derivative comparison and follows directly at the two endpoint configurations, with no interpolation. The identity (1), weighted Gram determinant, affine dot identity, full contact-product identity, positive denominator cancellation and strict conclusion are checked in FourTieSecant22.lean. These are universally quantified rational algebra/inequality certificates, not sampling. They justify the cleared polynomial steps of the displayed real proof; the geometry and passage to the real ordered field are analytic.

## 3. Use (3) to exclude the four equal-cost branches

For a nonparallel quadrilateral with one stable singleton on each edge at the same perimeter, the opposite-chord mean-height ordering gives sign(c-d)=sign(sin(delta0)), sign(b-a)=sign(sin(delta1)). Cyclic relabeling and reversal put the adjacent short sides a,d at their common vertex V0, with a<b and d<c, and both opposite skews delta0,delta1 positive. Let e=V0V1/a, f=V3V2/b, g=V1V2/c, j=V0V3/d. Then f is e rotated by delta0 and j is g rotated by delta1. Let phi=angle(e,j), q=-cos(phi), r=sin(phi), s=sin(delta0), t=sin(delta1), h0=tan(delta0/2), h1=tan(delta1/2), r_i=sin(phi-delta_i), q_i=-cos(phi-delta_i), r2=sin(phi-delta0-delta1).

The A94 corrected extouch condition follows from rotating the supporting base about the contact segment, and has the sign 2|eta+(u-v)/(2T)|<=actual base length. It is the opposite-excircle stationary contact, not the incircle contact. Applying it on short sides and using Q=B^2-x^2<=B/2 gives

    2Xmid+bs L_b<=a, 2Ymid+ct L_c<=d, L=T+2B/(QT)>=4,

where Xmid=(H(a)-H(b)cos(delta0))/s>0 and Ymid is its second-pair analogue. The vector closure gives

    2(Xmid+Ymid)r=2q(a+d)r+(q-1)(bs+ct).

This implies q>0 and, combining both caps,

    (1-2q)(a+d)>=(4-cot(phi/2))(bs+ct)>3(bs+ct).

Hence 0<q<1/2; both skews are below arcsin(1/4)<pi/12. The larger-contact height equations are J_+^0(b)=c r1, J_+^0(a)=c r2, J_+^1(c)=b r0, J_+^1(d)=b r2. Strict decrease now follows from (3); consequently r2>r1,r0. Since r2-r1=s(q1-r1 h0) and r2-r0=t(q0-r0 h1), the mixed angles are acute and 0<q_i<q<1/2.

Strict one-flush support at the larger-contact end of each short base puts the corresponding triangle base angle beta below its acute polygon angle pi-phi+delta_i. Therefore F=vT<1/q_i-1 (multiply out q_i(1+v^2)<1-v^2, with u<v). Applying (3) to a,b and d,c gives

    (c(r2-r1))/(b-a)>c r1/(b F_b),
    (b(r2-r0))/(c-d)>b r0/(c F_c).

Write X=bs, Y=ct. Closure gives (b-a)r=Y-X(q-r h0), (c-d)r=X-Y(q-r h1). Substituting the two strict secant/cap bounds and simplifying gives

    Y/X < q+r K1-r h0/q1,
    X/Y < q+r K0-r h1/q0,

where K=cot(phi/2)=(1-q)/r and K_i=cot((phi-delta_i)/2)=(1-q_i)/r_i. Because the relevant polygon angles are obtuse in the phi convention, 0<K,K_i<1. The cotangent addition identity yields K_i-K=h_i(1+K K_i)<2h_i, whereas 1/q_i>2. Sum the ratio bounds to get X/Y+Y/X<2q+2rK=2, impossible by (X-Y)^2>=0. This proof uses only endpoint configurations, correct one-sided base extouch, and elementary geometry. It does not use global optimality after the singleton assumption. Parallel opposite chords instead yield equal opposite lengths from monotonicity of the parallel stationary cost, hence a parallelogram; A4's exact adjacent-cost exclusion forces a moderate rhombus. Thus the four stable, support-feasible equal-cost singleton system itself is rigid.

## 4. Counting and existence review

The singleton system alone does not prove the global theorem. I reconstructed the counting reduction: every global optimum has a flush side; fixed-base equal-cost configurations are strictly antichain ordered in the two half-angle tangents. The support monotonicity forces a constant sign for u-v, and D is strictly monotone along a nontrivial block. The two distinct minima inequality D_i D_j>=16 follows from the reciprocal remainder of the separable convex terms; the smooth singleton is at an endpoint, with D<4. Cyclic block order and incidence counting give the path decomposition and characterize positive excess by two singleton endpoints and two-flush interiors. At an interior high-high peak, both D>4 force an obtuse common polygon corner. A quadrilateral two-flush optimum uses adjacent sides, since the free contact cannot be a triangle endpoint (rotation reduces perimeter). Its opposite polygon angle exceeds the common obtuse corner; this excludes two such selected corners. The exact opposite-edge lemma further excludes one-flush optima on the opposite edge: in the peak notation the height ratio R<=2w/(u+w), the support inequality x<1/u and y<Rx, together with a>=suw, give xy<a/s, contradicting the necessary xy>a/s; even a single D>4 gives u^3(u+w)>2 as required. Thus positive component implies exactly three geometric minima. The separate zero-excess four-count classification excludes all 2-flush multiplicity patterns and the 3-flush possibilities, using the same peak and opposite-angle restrictions. The surviving four minima are singletons, precisely the system treated in section 3.

For a parallelogram, the equal adjacent singleton costs impose J(t)=J(z) on opposite sides of its stationary critical minimum 1/sqrt(3), with unequal adjacent lengths requiring t>1/sqrt(3)>z. The strict scalar separation t^2(1+z^2)<(1-z^2)^2 conflicts with strict base support alpha<theta which forces the reverse. The moderate rhombus converse follows from the parallel scalar minimizer and strict contacts. For sharpness three noncongruent classes, A4's local deformation around a moderate nonsquare rhombus yields two tie equations of full rank; the fourth cost rises strictly, while the three tied triangles' smallest angles have distinct first derivatives. I independently differentiated the moving orthonormal frames, reproduced all four cost-gradient rows and the exact Jacobian determinant/positivity identities with symbolic rational operations, rather than relying on a plot of near-equal perimeters. Compactness and the strict fixed-base minimum give the required local global-minimum continuation. Thus both the upper bound and attainment survive review.

## 5. Formal verification

Lean 4.36.0-rc2, standard library only, local command 'lean --trust=0 -DwarningAsError=true <file>' for each file:

- A94 FourTieConvex94.lean: exact blob 6d72fc6e4a13eb86f127fc5089773b95fe6c69c9, 5 declarations PASS.
- [FourTieBridge22.lean](../sims/FourTieBridge22.lean): blob a775cdcbc7b5f3c3fead120cc2d149643e2087f1, 9 declarations PASS; cubic/stability, envelope B derivatives, norm curvature, derivative numerator, closure, contact cap and final squared-difference contradiction.
- [FourTieSecant22.lean](../sims/FourTieSecant22.lean): blob 50c5f190d22d96c808edd3c653727d6899733162, SHA256 8959276153637456f3a6d92134e17dedaaba8083fae4e6cee3d39172ffba280b, 10 declarations PASS.

All printed axiom reports contain only propext, Classical.choice, Quot.sound. No sorryAx. The geometric support, analytic reduction/continuation, and counting proof are independently checked in prose, not claimed end-to-end formalized in Lean. No second independent review or external-priority clearance is manufactured. The next unresolved geometric target is pentagon multiplicity 5 versus 6 and the general N perimeter bound.
