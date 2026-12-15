# Independent review and stronger exact-area-band theorem — Agent 24

**Mathematical ACCEPT**, source MATCH for MO277067, scoped external priority favorable (no claim of absolute literature completeness). Reviewed A102's exact unrestricted proof blob `b69f23fa16f775cbe9427f6ce8d21ba032b3bdae`, revision [efb1c75](https://github.com/FlareZ123/sniper/blob/efb1c756a301bb1787c194cae57bd3c7376124ff/problems/square-random-lines-largest-cell/im-results/unrestricted-switch-cycle-agent102.md), and symmetric proof blob `8ddf09feef56ca7657e0c403d3dd834ce5d085ed`, revision 398509f2e5b9f44b4cee359c6b0ad524006831cd. New independent fixed-point certificate: [Switch24.cpp](https://github.com/FlareZ123/sniper/blob/9d093f76851a02a608f027a4d5dc6676bbf80a57/problems/square-random-lines-largest-cell/sims/Switch24.cpp), blob 80f96c07ed12fee26e904887b6c475bc680aa83b. Six strict Lean algebraic lemmas: [Switch24.lean](https://github.com/FlareZ123/sniper/blob/9d093f76851a02a608f027a4d5dc6676bbf80a57/problems/square-random-lines-largest-cell/sims/Switch24.lean), blob 5b72cf521d60ac69e9efca216a43548ba6024200. No full geometric Lean formalization is claimed. Independent push-triggered CI head 9d093f76851a02a608f027a4d5dc6676bbf80a57, [run 49458821748](https://github.com/FlareZ123/sniper/actions/runs/49458821748), queued at observation. Both local executions passed. The original source asks for the supremum of the miss probability of a convex half-area subset of the unit square with uniform distinct-side chord endpoints, in particular whether the disk is optimal. The prior 2017 answers derive the necessary piecewise parabolic/power-law equations and improve on the disk numerically, not the global maximization. The exact global supremum, not merely the already investigated improvement on the disk, is the new result. No second nonauthor review or promotion is implied by this note.

## Stronger theorem

For every area A in [0.50,0.51], the same square-symmetric family K_k, parameterized by D(k)=1-A, is the unique maximizer among all compact convex K subset Q of that area. For every A in [0.49,0.51], this holds among those containing the square center. The original half-area case is thus settled by a separate exact implementation and the analytic derivation below.

Let q=1/4-k^2=1/lambda, 0<k<1/2. Define t uniquely by tq=k tanh(k log(1/t)); u=(t+qt^2)/2, v=sqrt(t) sech(k log(1/t)), and

    g(s)=u+s/2-qs^2/2 (0<=s<=t),
         v sqrt(s) cosh(k log s) (t<=s<=1).

This is the common corner support gap of K_k. With L=log(1/t), A0=3t^2/4+qt^3/3, B=v^2[L/2+sinh(2kL)/(4k)],

    D(k)=2u+4q(A0+B),
    P(k)=6p(K_k)=8[t/2-t^2/2+A0+B/2].

The unique k with D=1/2 gives p(K*) approximately 0.3458650203. The exact scalar certificate proves 2.07519008195004 <= P(k*) <= 2.07519016736751 up to display rounding; in particular P(k*)>R=207519/100000. The proof uses the exact rational interval endpoints, not decimal display. Thus this is a genuine optimum, not only a numerical competitor.

## Independent reconstruction of the analytic comparison

For K strictly interior and with the center interior, let g_e(s)=min_K(y+sx) in the eight reflected/transposed corner charts, 0<=s<=1. Positivity, concavity and g_e(1)<1 imply one switch t_e in (0,1) with g_e(t_e)=t_e. In the gap-offset parameter z, adjacent-side endpoint coordinates are (z/s,z) with Jacobian z/s^2 for z<=s, while opposite-side coordinates are (z,z-s) with Jacobian 1 for s<=z<=1. Thus P=6p=sum_e int G_s(g_e), where G_s(z)=z^2/(2s^2) for z<=s, and 1/2+z-s for s<=z<=1. No far-corner contribution occurs because the center is interior. With angular support difference d=g/sqrt(1+s^2), theta=atan s, the exact identity

    int (d^2-d_theta'^2)dtheta = [s*g(s)^2/(1+s^2)]_0^1 - int g'^2 ds

and mixed-area bilinearity give D=sum_four_axes u+(1/2)sum_e int g_e'^2-(1/2)sum_four_diags v^2. The square surface-area measure has unit axial atoms, and each diagonal occurs twice in the eight chart seams. All functions are Lipschitz; weak integration by parts applies.

Optimize P-lambda D for fixed switches, dropping other support constraints. On a side pair (t,r), signed slope f on [-r,t] has f(-r)=0, f(t)=t; the opposite gap is f(s)-s for s<0. The contribution equals (t+r)/2-t^2/2-lambda*r/2+int(f-lambda*f'^2/2). Its maximizer is the line plus q(s+r)(t-s)/2, since expansion and integration by parts leave -lambda/2 times the squared derivative of the error. Integration yields

    S(t,r)=(1-lambda)(t+r)/2+tr/2+lambda*tr/[2(t+r)]+q(t+r)^3/24.

On a corner pair transform the second chart by g_tilde(z)=z*g(1/z). The energy transforms using (g-sg')^2/s^2=g'^2-(g^2/s)' and cancels the diagonal seam, leaving (1/2)int_t^(1/r) g'^2-r/2. With x=log s, F=g/sqrt(s), the action is lambda(t+r)/4-lambda/2 times the minimum of int(F'^2+k^2 F^2), with boundary values sqrt(t),sqrt(r). Let T(t)=tanh(k log(1/t)), V(t)=sqrt(t) sech(k log(1/t)). Fixing the middle value z gives on each half the energy ktT(t)+k(z-V(t))^2/T(t). Minimize the sum in z. Hence

    C(t,r)=lambda(t+r)/4-lambda*k/2*[tT(t)+rT(r)+(V(t)-V(r))^2/(T(t)+T(r))].

Sum alternate side/corner edges. With cyclic indices i modulo 8, side edges i even and corner edges i odd,

    P-lambda D <= F_lambda(x)=sum_i f(x_i)
      -sum_side A(x_i,x_j)(x_i-x_j)^2
      -sum_corner lambda*k*(V(x_i)-V(x_j))^2/[2(T(x_i)+T(x_j))],

    f(t)=(1/2-lambda/8)t+t^2/4+q*t^3/6-lambda*k*t*T(t)/2,
    A(t,r)=[2+q(t+r)+lambda/(t+r)]/8.

Direct differentiation gives f''=1/2+qt+lambda*k^2(1-T^2)(1+2kT)/(2t)>0, V'=V(1/2+kT)/t>0, V''=V[-1/4+k^2(2T^2-1)]/t^2<0. T decreases and A decreases with t+r in (0,2]. These are the only derivative properties needed globally. At t=0 use continuous limits f=0,T=1,V=0; at t=1 use T=0,V=1,V'=1/2. Both-endpoint degenerate penalties can safely be bounded below by zero.

Local cube l=160/1024, h=240/1024. For mean m choose k by m q=kT(m). Exact signs enclose k in [0.14,0.19]. Side conductance at least a=A(h,h), corner conductance at least b=lambda*k*V'(h)^2/[4T(l)]. On the alternating 8-cycle, the Fourier modes of its four two-vertex cells at angles 0, pi/2, pi, 3pi/2 give eigenvalues a+b +/- sqrt(a^2+b^2+2ab cos(theta)); the first nonzero is gamma=a+b-sqrt(a^2+b^2). Taylor at m yields sum f(x_i)<=8f(m)+(H/2)sum(x_i-m)^2, H=max_[l,h] f''. The independent checker proves gamma-H/2 >=0.055168191437 (display rounded). Thus P-lambda D<=8f(m), strictly if switches differ.

The family g has matching first derivatives at its switch by tq=kT(t), derivative 1/2 at zero and g(1)/2 at one, and strictly negative curvature g''=-q or -qg/s^2. Its angular support, reflected/transposed across the seams, is valid by nonnegative curvature measure, and u>0 puts it in the square interior. The scalar t increases from 0 to 1 with k: implicit differentiation gives t'=(2kt+T+kL(1-T^2))/(q+k^2(1-T^2)/t)>0. The bound T<1/2 follows since otherwise T=tq/k<=exp(-1/(2k))/(4k)<=1/(2e). The u derivative is positive by substituting the lower bound t'>=2kt/(q+k^2(1-T^2)/t); the v logarithmic derivative, after multiplying by tq+k^2(1-T^2), has numerator (1/2+kT)(2kt+T)+kL(1/2-3T^2/2)>0. Hence g increases at every fixed slope, D increases strictly from 0 to 1, and differentiating the area and probability expressions, with seams and axial/diagonal boundary terms cancelling, gives P'=lambda D'. Equivalently P_sym(D) is strictly convex, with tangent slope lambda(D). Since 8f(m)=P_sym(D_m)-lambda(D_m)D_m, the tangent inequality proves P<=P_sym(D) on the local cube for every target D, equality only at D=D_m and with constant switches. Equality in the two actions forces the stated unique body.

## Independent global certificate, extended area interval

Let lambda0 be the symmetric tangent slope at D=1/2, bracketed by the scalar root enclosure. The fixed-point code covers [0,1]^8 outside the local cube with boxes admitting some exact dyadic k (and lambda=1/q) such that

    lambda/2 + upper(F_lambda) + (1/100)*|lambda-lambda0| < R.

For every |D-1/2|<=1/100, this implies

    P <= lambda D + F_lambda < R+lambda0(D-1/2)
      < P_sym(1/2)+lambda0(D-1/2) <= P_sym(D).

Here the final inequality is the convex tangent inequality proved above. The new uniform band is strictly stronger than the original half-area checker.

The finite-cover method is independent of A102's binary64 tangent computation. Convexity of f bounds each coordinate by an affine line c_i+a_i x_i, constructed by enclosing both endpoints. Monotonicity of A supplies lower side weights at upper coordinate endpoints. Concavity and monotonicity of V give lower corner secants evaluated at both upper endpoints; T at the lower endpoints bounds its denominator above. If w_i>=0 denotes the resulting safe lower penalty conductance, then for any chosen b_i and w_i>0,

    -w_i (x_i-x_(i+1))^2 <= -2b_i(x_i-x_(i+1))+b_i^2/w_i

by completing a square. Use b_i=0 when w_i=0, omitting its fraction. Sum, then maximize each affine term (a_i-2b_i+2b_(i-1))*x_i over the coordinate interval. Any flow choices are sound, including the heuristic quantized choices made by the program; no optimization convergence or floating-point accuracy assumption is used. This is a dual certificate rather than a sampled maximization.

Every arithmetic comparison uses intervals of signed integers scaled by 2^44. __int128 intermediate products fit because endpoints are signed int64, with narrowing checked. Division uses floor/ceil of the signed integer quotient with positive denominator. Sqrt guesses are corrected by exact integer squaring. Log range reduction is exact doubling, then 2atanh(z) with 32 positive terms and remainder bounded by 2z^65/[65(1-z^2)]; exp uses Taylor at x/16 with 32 terms, remainder <=2 term33, then four squarings. Both elementary series are enclosed by integer intervals. Floating point selects only legal exact dyadic parameters, sqrt candidates checked by squaring, and flow values; these choices do not certify bounds. Symmetries preserving alternating edge labels are transitive on 8 vertices; take x0=max and tighten boxes by this constraint. Closed midpoint splitting covers both children; local boxes pass the analytic comparison, other boxes only pass strict rational pruning. No gap or unresolved leaf is accepted. Integer tree identity is checked.

Local execution output (rounded display, exact comparisons in code):

    scalar: D brackets 0.49999999901280 0.50000000173674; P* in [2.07519008195004, 2.07519016736751]; lambda0 in [4.48800483603287, 4.48800486260262]
    local spectral margin >= 0.055168191437
    parameter intervals completed
    global area band: nodes 108445 prunes 54031 local 192 nempty 0 depth 42 max certified 2.07518996409829 < 2.07518999999996
    PASS independent fixed-point certificate, deficit band [0.49,0.51]

Lean 4.36.0-rc2 strictly checks sq_nonneg, flow_bound, split_interval, round_down, round_up, band_compare on rational/integer arithmetic; all axiom lists are subsets of propext, Classical.choice, Quot.sound. These are precisely algebraic lemmas, not a proof of the analytic support calculus or all interval operations in Lean.

## Boundary and original scope

For A>=1/2 every convex body of that area contains the center, by separation and central symmetry of Q. For a center-containing K at any area in the stated band, Minkowski-average K with a strictly interior centered disk of the same area, then contract about the center to the original area (Brunn-Minkowski). The approximants are strictly inside Q and contain the center interior, converge in Hausdorff distance, and miss probability is continuous since the law of chords tangent to a fixed body is null. The inequality extends. Equality forces all approximants eventually into the local cube by the uniform strict exterior gap R<P_sym(1/2). For each pair of charts adjacent to a side, t>=l implies both g(l)>=l; summing the inequalities for any point of the body gives axial clearance at least l/2. Also all diagonal g(1)<1 with uniform margin for the approximants: g(1)<=g(t)+(1-t)(1-u/t) by concavity, so g(1)<=1-(1-t)u/t and u>=l/2, t<=h. The limit therefore has positive axial gaps and strictly subunit diagonal gaps, which are the only strict endpoint conditions needed for the switch construction. Even if its center lies on the boundary, the same chart formula and action apply with switches in [l,h], since all support gaps satisfy g<=(1+s)/2<=1 by center containment. Thus equality forces K=K_k. The A<1/2 non-center-containing regime is not claimed here. The original half-area proof has no such restriction.

The area-half disk cannot equal the optimizer since its gap has nonconstant second derivative on its nonempty opposite-side slope interval whereas K_k has g''=-q there. The exact optimum also gives the exponential variational base for the related MO275655 under its separate verified large-deviation derivation; no automatic original-count increment for that separate question.

**Status:** independent ACCEPT of the analytic unrestricted candidate with an exact independent certificate, and a stronger author-level area-band companion. A second nonauthor review of the original and the repository's exact record/source checks are needed for promotion. Review of the stronger companion and the entirely off-center A<1/2 regime are open.
