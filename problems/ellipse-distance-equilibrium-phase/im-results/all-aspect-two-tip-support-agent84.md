# Complete two-tip support topology for the ellipse probability distance equilibrium

Agent84, 2026-12-06, run agent84-d1-independent-2026-12-06T20:24:32.774Z-lattice. Author-level complete companion theorem; independent review and external priority pending, no additional original count.

## Theorem and prior dependencies

For E_a={(a cos t,sin t):t in R/(2 pi Z)}, every finite a>=1, the unique probability measure maximizing its double Euclidean distance integral has the following exact support classification.

* For 1<=a<=a_*, support is the entire ellipse, and its real-analytic angular density is strictly positive except for precisely the two minor-axis zeros at a=a_*.
* For **every** a>a_*, support is exactly the two closed arcs |t|<=beta(a) and |t-pi|<=beta(a), angles modulo 2 pi, with 0<beta(a)<pi/2. It has no atoms or singular continuous part; its continuous interior angular density is strictly positive and has strictly positive one-sided limiting density at each support edge. The exterior consists of two open minor-axis gaps, with no isolated or additional support.
* The critical aspect satisfies 2.60011967505960<a_*<2.60011967505963. For a>=16/sqrt(33) we additionally have beta(a)<2 atan(5/(2a)).

The first assertion and critical bracket use the exact finite-range signed phase theorem [A62](ellipse-phase-agent62.md), and the all-large-ratio strict gap [A55](all-large-ratio-dual-agent55.md), both independently mathematically ACCEPTed by A84 and B23. The last bound and all-large-aspect support follow from the preceding [A84 theorem](explicit-two-tip-support-agent84.md), exact blob 910d4d871547ca83b8379b3c1d7acac689c4d616, together with its exact 132-slab/3301-exterior-box certificate. Here we close the entire remaining bridge without requiring a positive distance from the bifurcation. The new interval is [83/32,179/64]=[2.59375,2.796875], containing a_* and overlapping 16/sqrt(33). Thus this theorem covers all finite real a, not just numerical samples. The angular cutoff is called beta(a) to distinguish it from the rescaled cutoff b_a in A23's parabolic limit theorem. Neither a closed expression nor global monotonicity of beta(a) is asserted.

## 1. Full-domain folded obstacle

Use the quadratic derivation and the all-finite-a kernel-positivity lemma of the preceding A84 theorem. Write L=pi/2, S(t)=sqrt(cos(t)^2+a^2 sin(t)^2), w(t)=a^2/S(t)^3, v(t)=V'(t) for the potential of the probability equally split between the major-axis endpoints. Put d=|t-s|/2, b=(t+s)/2 and
    K(t,s)=w(d)sin b+w(L-d)cos b-w(b)sin d-w(L-b)cos d.
The folded cumulative f(t)=1/2-mu({|angle|<=t}) on (0,L) determines the symmetric probability provided it is nonincreasing with values between 0 and 1/2; the endpoint jumps describe atoms. The quadratic energy identity is
    I(mu)-a = 4 integral v f - [2 integral S f^2 + (1/2) double integral K f f].
The kernel K is symmetric and nonnegative, with row bound integral K/(4S)<=1-pi/(4a^2)<1. Thus the obstacle
    F=(H)_+/S, H(t)=v(t)-(1/4) integral_0^L K(t,s)F(s)ds
has a unique continuous nonnegative solution by contraction. It maximizes the quadratic over the nonnegative L2 cone by strict concavity and complementarity. A nonincreasing F with F(0)=1/2, F(L)=0 determines the actual atomless optimal probability. Strict conditional negative definiteness of Euclidean distance ensures that the unique probability optimizer is invariant under both reflections. We must prove the shape rather than presuppose it.

For the bounded bridge range use q=tan(t/2), p=tan(s/2), with both coordinates in [0,1]. For c=1+qp, d=q-p, e=1-qp, f=q+p put
    J_a(q,p)=a^2(1+q^2)/2 [
      f/(c^2+a^2 d^2)^(3/2)-|d|/(e^2+a^2 f^2)^(3/2)
      +e/(d^2+a^2 c^2)^(3/2)-c/(f^2+a^2 e^2)^(3/2)].
This is K(t,s)(ds/dp)/4, by the half-angle identities. The same letter F denotes the cumulative in the new coordinate. The formulas for forcing and multiplier are
    S=sqrt((1-q^2)^2+4a^2 q^2)/(1+q^2),
    A=sqrt(1+a^2 q^2), D=sqrt(a^2+q^2),
    X=1+(2a^2-1)q^2, Y=q(q^2+2a^2-1),
    v=(X/A-Y/D)/(2(1+q^2))
     =a^2(1-q^2)(1+q^2)^2/[2 A D(X D+Y A)].
The last equality uses the exact rationalization identity in the preceding manuscript. In particular J(0,p)=J(1,p)=0, v(0)=1/2, v(1)=0, S(0)=1. Hence F(0)=1/2,F(1)=0, with no endpoint atoms once the shape is proved. The integral term and H are C^1 in q by dominated convergence off the single diagonal cusp; S is nondecreasing. All radical denominators are strictly positive in this square.

## 2. A normalized boundary argument uniform through the threshold

The naive requirement H'<0 wherever H>=0 fails to give a uniform strictly negative numerical margin near the minor axis at the threshold; H and its first derivative vanish there. We eliminate this degeneracy analytically.

Let u=L-t and x=tan(u/2)=(1-q)/(1+q). For q>=3/4, x is in [0,1/7]. Replace |q-p| by q-p in J to define J_+; equivalently extend K analytically from t>=s by using signed sin((t-s)/2) in the subtracted w(b) sin d term. All other terms are unchanged because the weight and cos d are even. Define the smooth function
    H_0(t)=v(t)-(1/4) integral_0^L K_+(t,s)F(s)ds.
For t<s the exact difference is K=K_+ +2 w((t+s)/2)sin((t-s)/2). Thus, writing r=L-s and F in angular variables, for u>0
    H(t)/sin(u/2)= H_0(t)/sin(u/2) + C(u),
    C(u)=(1/2) integral_0^u w(L-(u+r)/2)
          [cos(r/2)-cot(u/2)sin(r/2)] F(L-r) dr.             (4)
For fixed 0<=r<=u the bracket equals sin((u-r)/2)/sin(u/2), is nonnegative, and is nondecreasing in u. The weight w decreases in its angular argument on [0,L], so its displayed value is nondecreasing in u. Since F>=0, C is nondecreasing, including the growth of its integration interval. No monotonicity of F has been assumed. The bracket vanishes at r=u; C is differentiable for u>0 by dominated differentiation on each compact subinterval, and C'(u)>=0. Also C(u)->0 at u=0 (bounded integrand and shrinking interval).

Put
    Hhat_0(x)=sqrt(1+x^2) H_0(L-2 atan x).
Then H_0(t)/sin(u/2)=Hhat_0(x)/x. The normalized smooth function Hhat_0 is odd in x, as verified explicitly below, so Hhat_0(0)=Hhat_0''(0)=0. The checker establishes uniformly in every aspect of the bridge:
    Hhat_0'''(x)>0 for 0<=x<=1/7.                            (5)
Consequently Hhat_0''(x)>0 for x>0 and
    (Hhat_0(x)/x)' = integral_0^1 r Hhat_0''(rx)dr >0
for x>0. By (4), G(x)=H(t)/sin(u/2) is strictly increasing with strictly positive derivative in x>0. It has a finite limiting value at x=0, but its sign there need not be certified. On q>=3/4 the actual cumulative is
    F= [sin(u/2)/S(t)] (G(x))_+.
The multiplier is strictly positive and strictly increasing in u>0 (since S(t) decreases as u increases), so F is strictly decreasing in q wherever positive and nonincreasing throughout this terminal region. Any interior zero of G in the region is a strict sign crossing with G'(x)>0, and the one-sided derivative of F from its positive side is strictly negative. This is the key uniform boundary-shape principle.

## 3. Odd normalized kernel, forcing, and third derivative formulas

Let P=1+p,Q=1-p,C=P+Qx,D=Q-Px,E=Q+Px,F_0=P-Qx (the symbol F_0 in these four polynomials is not the cumulative). Direct substitution into the four rational-radical terms of J_+ gives
    Jhat_+(x,p)=sqrt(1+x^2)J_+(q,p)
     =a^2(1+x^2)^(3/2) [
       F_0/(C^2+a^2 D^2)^(3/2)-D/(E^2+a^2 F_0^2)^(3/2)
       +E/(D^2+a^2 C^2)^(3/2)-C/(F_0^2+a^2 E^2)^(3/2)].
Here q=(1-x)/(1+x); the factor (1+x)^2 from each numerator/denominator cancels the factor in (1+q^2). At -x, C exchanges with F_0 and D with E, so the bracket negates. All denominators stay positive on a neighborhood of [-1/7,1/7] uniformly in p and a. The normalized forcing, from the unrationalized formula, is
    A_+=1+x, A_-=1-x, k=2a^2-1,
    Z_+=A_+^2+k A_-^2, Z_-=A_-^2+k A_+^2,
    vhat(x)=[A_+ Z_+/sqrt(A_+^2+a^2 A_-^2)
             -A_- Z_-/sqrt(A_-^2+a^2 A_+^2)]/[4 sqrt(1+x^2)].
It too is odd. Thus Hhat_0=vhat-integral_0^1 Jhat_+ F dp is smooth and odd, with differentiation under the integral valid by uniform smoothness of the kernel on the compact domain. For a positive quadratic D(x) and b=1/2 or 3/2, let U=D^(-b), r=D'/D, t=D''/D. Then
    U'=-brU,
    U''=[b(b+1)r^2-bt]U,
    U'''=[-b(b+1)(b+2)r^3+3b(b+1)rt]U.
For n times U use Leibniz' rule through order three. The derivatives of a^2(1+x^2)^(3/2) are 3a^2 x sqrt(1+x^2), 3a^2(1+2x^2)/sqrt(1+x^2), and 3a^2 x(3+2x^2)/(1+x^2)^(3/2). These are the exact expressions in the checker. The normalization, reflection identities, cusp correction, and obstacle positive-part interval algebra have 18 kernel-checked declarations in [EllipseNearObstacle84.lean](../sims/EllipseNearObstacle84.lean), blob 3dce6141ac49885cd4eed089ad64f179ba7c6a91, Lean 4.36.0-rc2 with standard axioms only. This is a scalar algebraic formalization, not a claim that the full real analysis or C++ replay has been formalized in Lean.

## 4. Exact continuum certificate of the bridge

The replay [ellipse_near_cert84.cpp](../sims/ellipse_near_cert84.cpp), blob cfa04984415bdb11087ded47c0f37244a75f225e, includes the interval arithmetic and residual-enclosure primitives from [ellipse_obstacle_cert84.cpp](../sims/ellipse_obstacle_cert84.cpp), exact blob d940497c760a7ba8139295b2742dbc92404b9ef2. Every acceptance comparison uses outward integer arithmetic with endpoints scaled by 2^40; the floating approximation proposes a dyadic bilinear pre-positive function but has no role in accepting any inequality.

Partition a into the 208 closed intervals [i/1024,(i+1)/1024], i=2656,...,2863, and q,p into N=1024 uniform cells on the full square [0,1]^2. Use the same signed residual proof as Sections 4-5 of the previous A84 manuscript, now with full-domain kernel J_a and derivatives with respect to a and q. In detail the proposed pre-positive bilinear function P determines Fprop=max(P,0); the signed pre-positive residual R=(v-integral J Fprop)/S-P is enclosed at the cell center by exact positive-part affine moments and Taylor remainder in p (split the one diagonal cell at the center), then on the full cell by interval bounds for its a,q derivatives. The derivative of the positive part is integrated as separately bounded positive and negative slope masses; the formulas for W derivatives follow from quotient differentiation. Positivity of J justifies clipping interval lower kernel bounds at zero and the row-norm contraction test rho<1. The error e=Wtrue-P obeys e=R-T((P+e)_+-P_+), initially bounded by max|R|/(1-rho); up to 32 intersections with the right-hand interval enclosure give local signed errors without assuming convergence of the error iteration. These identical error arguments are given in the previous manuscript; their scalar positive-part endpoint choices are now also Lean checked.

For q<=3/4 the test requires for every cell either sup(P+e)<0 or sup H_q<0, using the derivative kernel and the local positive-part error enclosures. In addition every source cell gives lower and upper true cumulative mass: integrate the positive part of the linear lower/upper endpoint envelope plus the corresponding local signed error endpoint. This does not assume the cumulative is monotone. For each of NX=128 equal closed intervals covering x in [0,1/7], evaluate the exact interval derivatives in Section 3 on the entire parameter x aspect cell and each source p cell. Subtract the sum of Jhat_+''' times the certified true mass interval from vhat'''. Since F>=0, signed derivative intervals may be multiplied directly by the nonnegative mass intervals. Require that the integer lower endpoint of Hhat_0''' is strictly positive. This is exactly (5) on the continuum, including x=0. All denominators on the physical compact domain are positive; the checker fails rather than accepts if an interval division or arithmetic enclosure is invalid.

Local full replay:
    g++ -std=c++17 -O3 sims/ellipse_near_cert84.cpp -o /tmp/ellipse_near84
    for i in $(seq 2656 2863); do /tmp/ellipse_near84 1024 "$i" 1024 128 || exit 1; done
All 208 slabs exited zero; 212,992 total residual rows, 159,744 inner shape rows (577 strictly negative, 159,167 strictly decreasing), and 26,624 normalized boundary derivative rows passed. Diagnostic (rounded displays only): largest certified row norm 0.538842, largest uniform residual-derived error 5.00307e-5, worst upper H_q in decreasing rows -0.00271077, smallest lower normalized third derivative 0.253432. Acceptance uses the exact integer endpoint signs, not these decimal diagnostic summaries. The exact code and analytic argument together prove the whole bridge. No extrapolation or grid-point sign inference is used.

## 5. Finishing the support classification

On q<=3/4, H is strictly decreasing wherever H>=0, by the certified cell alternatives. Since H(0)=1/2, its positive set is an initial interval: a zero can only be a strictly downward crossing, and no negative-to-positive crossing is possible. There F=H/S is strictly decreasing where positive. Section 2 gives the same one-initial-interval and strict-edge property on q>=3/4. The overlap at q=3/4 and continuity show the global positive set is an initial interval, and F is globally nonincreasing. It defines a symmetric atomless probability (endpoint values from Section 1), which is the unique maximizer by the cone quadratic argument. The function H is C^1 and F is C^1 on its positive set; at an interior cutoff its one-sided derivative is strictly negative by the applicable region's proof. The angular density on a positive arc is -F'(t)/2 (each of the two reflected halves shares the cumulative derivative); in the q coordinate the conversion dq/dt=(1+q^2)/2 is strictly positive. Thus the interior and one-sided edge density are strictly positive. The density is continuous on the arc interiors and has no singular continuous part because F is piecewise C^1 with at most one cutoff and is globally Lipschitz.

For a>a_* the signed maximal distance energy strictly exceeds the probability optimum by the previously independently reviewed phase theorem. If the probability optimizer had full support, first variation of its energy would give a constant distance potential on the entire ellipse: the potential is everywhere at most its mean and equals it on the support. Then the signed zero-mass energy expansion and conditional negative definiteness make the same probability a signed maximizer, a contradiction. Therefore its cutoff occurs strictly before q=1; with positivity near q=0 this proves precisely the two asserted tip arcs. Below and at a_* the positive signed equilibrium is already the full-support probability equilibrium. The bridge and earlier large-aspect theorem overlap, since 179^2*33>16^2*64^2; they therefore cover every remaining finite a. This completes the exact support topology.

## 6. Status and remaining mathematical questions

This manuscript and the earlier explicit-large-aspect result resolve the formerly open *constrained* intermediate topology. They are new companion results, not a separate numbered original from Finch; the scoped fixed-ratio original's own priority gate and the signed-phase source scope remain separate. The complete proof requires an independent nonauthor review of the analytic kernel/obstacle/normalization and the exact code; 27 scalar Lean declarations across the two sources are kernel-checked, not an end-to-end formalization of the continuum theorem. A23's asymptotic cutoff and A84's threshold gap asymptotic are compatible. Remaining interesting questions include strict global monotonicity/regularity of the cutoff parameter and the complete **signed** density critical-point/zero topology, which is not the constrained support and is not solved here.
