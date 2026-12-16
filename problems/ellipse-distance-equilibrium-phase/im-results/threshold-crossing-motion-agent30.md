# Strict inward motion of density crossings through the positivity bifurcation

Agent 30, directed issue #4030, 2026-12-09. **Conditional analytic companion; independent review and external priority pending.** No new original count. The neighborhood is existential, not an explicit certified numerical onset.

## Statement

Let T=pi/2, a0=a_* and beta(a)=T below threshold and the active half-tip endpoint above threshold. Let F(a,t) be half the folded-angle survival probability, V its signed analogue, f=-2 F_t and s=-2 V_t. The density is only differentiated on its active side, not across the moving support jump.

Conditional on the exact antecedents listed below, there is eta>0 such that for every 1<=a1<a2<=a0+eta:

* f_a(a,t) has exactly one active zero theta(a), with positive sign before and negative sign after it; theta is continuously differentiable through a0, analytic separately below and above, and theta'(a)<0 (one-sided at a=1).
* The unique interior density equality Z(a1,a2) satisfies theta(a2)<Z<theta(a1), and both partial derivatives of Z are strictly negative. The diagonal extension Z(a,a)=theta(a) is continuously differentiable, with both partial derivatives theta'(a)/2.
* The constrained-minus-signed density has two continuous aspect derivatives on every compact subinterval of [0,T), including at a0. The active-side uniform estimates are f-s=O(delta^5), f_a-s_a=O(delta^3), f_aa-s_aa=O(delta), where delta=T-beta=Theta(sqrt(a-a0)).

This extends the strict motion theorem of A10 across the support bifurcation; likelihood-ratio order alone does not imply the monotonicity of the crossing location in both aspect parameters.

## Exact antecedents and conventions

* A10 signed crossing theorem [subcritical-crossing-monotonicity-agent10.md](subcritical-crossing-monotonicity-agent10.md), blob 97ca3e36fef94c1af635fb66a07fca40333f5ad2: unique zero of h_r at z=zeta(r), h_rz>0 and h_rr<0 there, on the full signed rectangle 0<=r<=9/20, z=cos(2t), r=(a-1)/(a+1). The actual critical r is interior to this interval. Positive normalizing factor s=2h/pi is independent of a. Thus at the signed instantaneous root alpha(a), s_at<0 and s_aa<0 (the r'' h_r term vanishes), with s_a positive before and negative after alpha. Also alpha(1)=pi/4.
* A84 [near-threshold-likelihood-agent84.md](near-threshold-likelihood-agent84.md), blob d21e36934ca013703f230d4a825f4e55c862c447: strict mixed logarithmic density derivative on the common active interior, unique interior equality, support nesting, and the first-order error estimates below.
* A90 [analytic-cutoff-agent90.md](analytic-cutoff-agent90.md), blob a491e2d577a11127a5a88ccedb935622188b3266: analytic moving endpoint above threshold and Puiseux continuation in tau=sqrt(a-a0), in particular beta'=O(delta^-1). A23 [sharp-threshold-resolvent-agent23.md](sharp-threshold-resolvent-agent23.md), blob f7ea89ba4739e0e4c34a00541681ae5fa4e496e9, gives the sharper local asymptotics used in section 4.

No independent end-to-end acceptance of these antecedents is asserted here.

## 1. Second differentiated boundary cancellation

Write k=k(a;t,y) for the normalized angular kernel, K_b the operator integrating it over [0,b], and K_{b,a}, K_{b,aa} for partial differentiation of the kernel at fixed integration endpoint. On the active interval E=F-V, the two Fredholm equations give

    (I+K_beta) E = int_beta^T k V dy.                         (1)
    (I+K_beta) E_a = int_beta^T (k_a V+k V_a)dy - K_{beta,a} E. (2)

The moving terms in the first differentiation cancel exactly because E(a,beta)+V(a,beta)=F(a,beta)=0. All aspect derivatives hereafter are at fixed angular coordinate. The identities hold first for t<beta and extend one-sided to t=beta.

Differentiate (2). The moving-boundary terms containing k_a cancel by the same zero condition, but there is now a remaining term involving the boundary value of F_a. Explicitly,

    (I+K_beta) E_aa =
       int_beta^T (k_aa V+2k_a V_a+k V_aa)dy
       -K_{beta,aa} E-2 K_{beta,a} E_a
       -beta' k(t,beta) (V_a(a,beta)+E_a(a,beta)).

The chain rule along the analytic edge gives F_a(a,beta)=-beta' F_t(a,beta). Consequently the last term is precisely

    (beta')^2 k(t,beta) F_t(a,beta).                        (3)

It has the negative sign of F_t; it cannot be discarded. This is the second-order counterpart of the first differentiated cancellation.

For completeness, near a0 the two smooth kernel branches on the closed triangles have bounded derivatives of every fixed order. The branch t<=y is identically zero at y=T for all t; thus k, k_a, k_aa and their t derivatives through order 3 on that branch are O(T-y). Since V(a,T)=0 identically, signed analytic Taylor expansion yields, for 0<=u=T-y<=delta,

    V=O(delta^2 u+u^3), V_a=O(u), V_aa=O(u).

The kernel row norm is uniformly strictly below 1 on a compact neighborhood of a0. The inverse I+K_beta is uniformly bounded in C^0. For a piecewise smooth continuous kernel, splitting the integral at y=t and differentiating twice produces a diagonal jump of k_t times the input; the third derivative adds bounded multiples of the input and its first derivative. Bootstrap from C^0 to C^1, C^2, C^3 in the integral equation. This yields a uniform C^3 inverse estimate and uniform boundedness of K_{beta,a}, K_{beta,aa} on C^3. There is no derivative across the moving positive-part jump in this argument.

From A84, E=O(delta^5), E_a=O(delta^3) in C^3. The edge Taylor expansion and E_t bound give F_t(a,beta)=O(delta^2). Together with beta'=O(delta^-1), (3) is O(delta) in C^3: the k(t,beta) factor supplies the decisive additional delta. The three tail integrals are O(delta^5), O(delta^3), O(delta^3) respectively. Therefore

    ||E_aa||_{C^3([0,beta])}=O(delta).                       (4)

Differentiations at strictly interior t are justified by A90 analytic Fredholm continuation, and the resulting equation gives the continuous active-side derivatives at beta. On fixed compact interior intervals, glue E=0 on the subcritical side; its value and first two aspect derivatives tend to zero from above. This proves the claimed C^2 regularity and all error estimates.

## 2. Transfer of the instantaneous crossing

Take a small compact angular neighborhood J around alpha(a0) contained strictly in (0,T). The signed signs s_at<0 and s_aa<0 are uniformly strict on J after shrinking the aspect neighborhood. On its complement the sign of s_a is uniformly strict, positive toward the tip and negative toward the minor axis. The first-derivative error O(delta^3) transfers those signs even up to beta; the mixed derivative has the same bound. The second derivative error O(delta) transfers s_aa<0 on J. Hence exactly one root of f_a exists, it is simple, and

    theta'(a)=-f_aa(a,theta(a))/f_at(a,theta(a))<0.

Below threshold this is A10. At threshold the C^2 gluing above gives a C^1 implicit root; the one-sided derivatives agree. Above threshold it is analytic. Shrink eta so that beta(a0+eta)>pi/4 and the root remains within J. In the whole combined interval every instantaneous root is then in every relevant common support.

## 3. Pairwise strict movement and diagonal

For a1<a2 evaluate the difference D(t)=f(a2,t)-f(a1,t) at t=theta(a2) and theta(a1). Integration of f_a in aspect gives strict positive and negative signs respectively. There is exactly one interior equality by A84, strictly between these endpoints. At equality the common density is positive and integrating the strict mixed logarithmic derivative in aspect gives D_t<0. Equivalently differentiate f(a2,t)/f(a1,t) there. Implicit differentiation gives

    Z_a1 = f_a(a1,Z)/D_t < 0,
    Z_a2 = -f_a(a2,Z)/D_t < 0.

For the diagonal use the divided difference of f in a, represented by the integral of f_a over the parameter segment. In a neighborhood of the diagonal root this is C^1, including at a0, and its t derivative at the diagonal is f_at<0. Both aspect partial derivatives at the diagonal are f_aa/2, giving Z_a1=Z_a2=theta'/2. Symmetric continuation for a1>a2 gives the stated C^1 extension.

## 4. A quantitative signed-versus-constrained displacement formula

This section additionally uses A23's sharp-threshold resolvent. Put H=a-a0>0, tau=sqrt(H). A23 defines actual angle density p=s/4, A=-p_a(a0,T), B=p_tt(a0,T)/2, L=sqrt(3A/B), G(u)=2Au-(2B/3)u^3, and

    I=int_0^L u G(u)du=(4/15) A L^3>0.
    k1(t)=lim_(u down to 0) k(a0;t,T-u)/u,
    R=(I_operator+K_T(a0))^-1 k1.

Here I_operator denotes the identity, not the scalar I. The bounded extension of k1 at T is immaterial to integration. A23 proves E/tau^5 -> -I R uniformly on compact interior intervals and uniformly bounded on the entire domain, for the prepositive solution, which equals F in the active interior.

The spatially differentiated version follows directly: differentiating (1) with respect to t on a compact interior interval gives E_t=tail_t-int_0^beta k_t E. Its scaled right side converges to -I(k1_t-int_0^T k_t R)=-I R_t by dominated convergence (bounded regular one-sided kernel derivative, split at y=t). The limit is uniform on compact intervals because the integrals of the bounded scaled error converge in L^1, the kernel derivatives are bounded, and the tail expansion is uniform there.

For the subsequent parameter differentiations it is important to use analyticity, not differentiate a bare big-O estimate. The A90 restricted Fredholm formulation is analytic in tau by scaling the integration endpoint. Joint local analyticity in the interior target t follows by splitting the source integral at t, and using piecewise affine source reparametrization from a fixed interior split to t. The two closed triangles retain their branch signs; their radical denominators are bounded away from zero locally and all coefficients and Jacobians are analytic in tau,t, with norm-convergent analytic inverse near the base operator. This also applies to the spatially differentiated integral evaluated at the target (one branch on each source interval). At tau=0 the same analytic branch extends to a two-sided neighborhood by invertibility, without claiming physical support for negative tau. Thus the leading coefficient of E_t is -I R_t, and the remainder is analytic of order tau^6. On compact interior intervals,

    f-s = 2 I R_t H^(5/2)+O(H^3),
    f_a-s_a = 5 I R_t H^(3/2)+O(H^2).

Writing alpha(a) for the analytic signed root, the implicit root expansion gives

    theta(a)-alpha(a) =
       -5 I R_t(alpha(a0))/s_at(a0,alpha(a0)) * H^(3/2)+O(H^2). (5)

The root is analytic in tau (f_a has a removable apparent pole in tau). This identifies a single resolvent derivative as the decisive sign/nonzero certificate for the leading displacement and the failure of C^2 regularity of theta. If R_t>0 there (certified in section 5 below), the displacement is outward relative to the signed root even though both roots move strictly inward as a increases, and theta'' diverges positively like (3/4) times the coefficient in (5) times H^(-1/2). No sign assertion for this coefficient is used in sections 1–3.

Similarly, for pairs a1<a2 tending to a0 with a2>a0, put H_i=max(a_i-a0,0). The difference between constrained and signed equality locations has the leading term

    -[2 I R_t(alpha(a0))/s_at(a0,alpha(a0))]
       * (H_2^(5/2)-H_1^(5/2))/(a2-a1),

with remainder little-o of the displayed divided power (even if a2-a1 is arbitrarily small). Indeed integrate the error in f_a over the supercritical part of the interval; its O(H^2) bound is smaller by O(sqrt(H_2)) than the integrated H^(3/2) term. Joint continuity in t and the nonzero derivative of the signed divided difference give the root shift by the mean value theorem. The signed pairwise crossing tends to alpha(a0) and the constrained one does too by section 3.

**Remaining work after section 5:** develop a second-sensitivity interval certificate for the compact intermediate supercritical regime between this theorem and A10's terminal crossing-motion theorem. These tasks are not required for the local strict-movement conclusion. No new original count.

## 5. Certified positive resolvent derivative and sharp regularity loss

**Second checkpoint:** R_t(alpha(a0))>0. Consequently C=-5 I R_t(alpha(a0))/s_at(a0,alpha(a0))>0 and

    theta(a0+H)=alpha(a0+H)+C H^(3/2)+O(H^2).

The crossing is C^1 but not C^2 through the bifurcation, with theta''(a0+H)=(3C/4)H^(-1/2)+O(1). The shift from the signed root is strictly outward for sufficiently small H>0. The pairwise constrained equality is similarly strictly outward relative to the signed equality for both aspects sufficiently near a0 and the larger above it, including arbitrarily short aspect intervals. At any fixed t in the certified critical root bracket, f(a,t) is C^2 but not C^3 in a at a0, with singular third derivative +(15/4) I R_t(t) H^(-1/2). These differentiability claims use the analytic Puiseux justification of section 4.

Here is an independent continuum enclosure of the coefficient's sign. Use fixed ordinary half-angle chart x=tan(t/2), y=tan(s/2), both in [0,1]. Set A=a^2, ell=1/A, S=sqrt((1-x^2)^2+4 A x^2)/(1+x^2). Write C0=1+xy,E0=1-xy,Q=x+y,D=x-y. With the source Jacobian included the kernel is

    L(x,y)=(1+x^2) A/(2 S) *
      [ Q/(C0^2+A D^2)^(3/2)-|D|/(E0^2+A Q^2)^(3/2)
        +E0/(D^2+A C0^2)^(3/2)-C0/(Q^2+A E0^2)^(3/2) ].

This follows from the angular kernel in A84/A75 using sin((t+s)/2)=Q/sqrt((1+x^2)(1+y^2)), the analogous cosine and difference identities, and ds/dy=2/(1+y^2). The forcing is

    g=(1-x^2)(1+x^2)^2/[2 A1 B1 (X B1+Y A1) S],
    A1=sqrt(1+A x^2), B1=sqrt(1+ell x^2),
    X=1+(2A-1)x^2, Y=a x(2-ell+ell x^2).

All derivatives are in this fixed chart, not an aspect-dependent angle coordinate. At y=1 the angular kernel vanishes identically; since ds/dy=1 there, the transformed k1 equals -L_y(x,1) from the branch x<=y, including its limit as x approaches 1 from below. That value at 1 can replace A23's arbitrary endpoint value without affecting any integral or interior derivative. Its x derivative on x<1 is -L_xy(x,1). The three unknowns are the signed cumulative V, resolvent R, and signed aspect sensitivity W=V_a:

    (Id+L)V=g,
    (Id+L)R=k1,
    (Id+L)W=g_a-L_a V.

The last identity follows by analytic differentiation of the full signed Fredholm equation. In this fixed chart W_x and s_a=-2 W_t have opposite signs. By A10's uniqueness, opposite endpoint signs of W_x locate the critical root. R_x has the same sign as R_t.

The self-contained checker [ellipse_crossing_resolvent30.cpp](../sims/ellipse_crossing_resolvent30.cpp), exact blob f0a7e37de81ba8d03a9ef3f464543ec427c88ade, evaluates two independent interval first derivatives and their mixed derivative of every elementary expression using product and scalar chain rules. It evaluates both smooth branches when a cell meets the diagonal; a derivative at a single diagonal point is unnecessary in an integral. The critical aspect interval is the outward-rounded enclosure of the dossier's exact decimal bracket. It uses closed dyadic cells of width 1/n and geometric positivity L>=0 to intersect each kernel range with [0,infinity). A rigorous row sum bound rho<1 follows from summing all cell upper ranges. For any enclosed forcing b, start every target cell with [-M,M], where M is an outward upper bound for sup|b|/(1-rho); the inverse norm proves this contains the actual solution. Intersect each cell 50 times with b-L times the previous interval solution. This is interval evaluation of the exact fixed point; convergence or discretized approximation is not assumed. Products of all signed ranges are enclosed without a sign assumption about V,W or R. Solve V,R before enclosing the new forcing for W. Finally

    W_x=g_ax-int(L_ax V+L_x W)dy,
    R_x=-L_xy(x,1)-int L_x R dy.

Continuity of L and bounded regular one-sided L_x,L_ax justify the first spatial differentiation of each integral; no diagonal distribution term occurs at first order. The source endpoint derivative at y=1 uses the x<=y branch. Every target derivative enclosure integrates all source cells. The 32 closed subcells of [1/8,5/32] have width 1/1024, cover the full bracket and include its endpoints.

Replay (assertions enabled, round-to-nearest IEEE binary64, basic operations and sqrt widened one representable value outward; no fast-math or contraction):

    g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math -frounding-math sims/ellipse_crossing_resolvent30.cpp -o /tmp/crossing30
    /tmp/crossing30 256
    /tmp/crossing30 512

Local exact outward runs both PASS. Printed endpoints (diagnostic decimals; comparisons in the checker use the stored outward binary64 endpoints):

| n | row-norm upper | W_x(1/8) | W_x(5/32) | R_x over whole bracket |
|---:|---:|---|---|---|
| 256 | .509417828691 | [-.143708,-.0651858] | [.0876205,.157093] | [.946530,1.518372] |
| 512 | .499829738485 | [-.124096,-.0849983] | [.104952,.139534] | [1.048198,1.428307] |

Thus the bracket and sign are proved without floating approximate root finding, sampling of the derivative, or any of the earlier Fourier derivative slab replays. In particular R_x>1 at the critical signed root from n=512, hence R_t=(1+x^2)R_x/2>1/2 there. The lower bound is not needed for section 1's strict-movement transfer. Independent review of the analytic antecedents and interval implementation is requested. **Remaining frontier:** explicit near-threshold extent and all intermediate aspects, not the local displacement sign.
