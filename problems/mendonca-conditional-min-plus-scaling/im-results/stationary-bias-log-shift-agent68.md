# Stationary min-favored endpoint: the exact logarithmic shift with bounded remainder (A68)

Author-level proof, 2026-12-12. This strengthens the positive-bias stationary endpoint of A102's [all-activity crossover](all-activity-near-critical-crossover-agent102.md), rather than counting a new original. It uses the proper stationary integer law from [long-window fixed atoms](long-window-fixed-atoms-agent68.md), and the critical lower spatial profile from [bounded remainder](bounded-remainder-agent68.md). Unlike the bounded-window dynamical argument, it controls the stationary sine profile all the way to its vanishing right density via a matched exponential continuation. Independent review and external priority assessment remain pending.

## 1. Statement

Let 0<b<1, p=(1-b)/2 and start at unit leaves. Write F_b for the CDF of the proper stationary integer law under the min-plus update (arbitrary infinite activity), and Y_b=log X_b. Put a=pi^2/12, kappa=zeta(3)/(2a), omega=sqrt(b/a), L=pi/omega, and Q(u)=2 sqrt(a) arcsin sqrt(u). As b decreases to zero,

    E Y_b = (pi/2) sqrt(a/b) - (kappa/2) log(1/b) + O(1).

For u in any compact subinterval of (0,1),

    q_b(u) = b^(-1/2) Q(u) - (kappa/2) log(1/b) + O(1),

uniformly there. More generally, for each fixed finite r>=1,

    ||q_b - b^(-1/2) Q + (kappa/2) log(1/b)||_{L^r(0,1)} = O_r(1).

All positive moments of Y_b are finite. For any fixed r>0, with mu_r=int_0^1 Q(u)^r du (also define mu_s for s>-2),

    E Y_b^r = b^(-r/2) mu_r
        - (r kappa/2) b^(-(r-1)/2) mu_(r-1) log(1/b)
        + O_r(b^(-(r-1)/2)).

This is the stationary iterated endpoint, not a uniform finite-time claim for b A tending to infinity. In particular, a finite-time bias-dependent shift is not silently discarded.

## 2. Kernel and stationary sign

For a log CDF F, D(F,x) is the probability that two independent logs are both <=x but their exponentials sum to >exp(x). For density g,

    D(F,x)=int_Omega g(x-v)g(x-w) dv dw,
    Omega={(v,w)>=0: exp(-v)+exp(-w)>1}.

The one-step update is F+R[bF(1-F)-pD]. Thus a lower CDF barrier must satisfy pD<=bF(1-F), and an upper barrier the opposite. The region has area 2a, first moments int_Omega v=int_Omega w=zeta(3), all polynomial moments finite, and int_Omega (v+w)exp((v+w)/4)<infinity. These follow from the section width -log(1-exp(-v)), expansion into its positive exponential series, and symmetry. The tails of each first moment beyond v>T are O((1+T)exp(-T)), and the same for w.

The leading stationary CDF is G(y)=sin^2(omega y/2), 0<=y<=L, with g0(y)=G'(y)=(omega/2)sin(omega y). It satisfies a g0^2=bG(1-G). Let x=chi(y) be an increasing spatial change, g(x)=g0(y)/chi'(y), and h(y)=g0'(y)/g0(y)=omega cot(omega y). Write d=min(y,L-y). The elementary sine estimates yield g0 comparable to b d, |h|<=1/d, |h'|<=C/d^2, |h''|<=C/d^3.

We use changes with chi' bounded above and below, chi'=1+O(1/d), chi''=O(1/d^2), chi'''=O(1/d^3) away from the endpoints. Assume the density is globally Lipschitz with constant C b to the left of the point in question, including zero extension to negative x, and these derivative estimates hold locally for y within d/2 of the point. Then

    D(F,x)/2 = a g(x)^2 - zeta(3) g(x)g'(x) + O(b^2).       (1)

Indeed Delta_v=g(x)-g(x-v) is bounded by C b v. For v<=c d, with c a sufficiently small fixed constant, the inverse coordinate stays in the indicated neighborhood, where |g''|<=C b/d by differentiating g0/chi'. Hence Delta_v=g'(x)v+O(b v^2/d). For v>c d the first moment of the kernel is exponentially small, and |g'|<=C b. Integrating gives int_Omega Delta_v=zeta(3) g'(x)+O(b/d), likewise w. Expansion of the product g(x-v)g(x-w), using g=O(b d) and the finite mixed second moment, proves (1).

Because g'/g=(h-chi''/chi')/chi'=h+O(d^-2), division by a g^2 yields

    [pD(F,x)-bF(x)(1-F(x))]/(a g(x)^2)
      = 1-chi'^2 -2 kappa h + O(d^-2)
      = -2[chi'-1+kappa h]+O(d^-2).                         (2)

The replacement of p by 1/2 costs O(b), absorbed in O(d^-2) since d<=L/2. All constants are uniform as b->0 once the profile constants below are fixed. Equation (2) identifies the first-order deformation without any assertion of an exact local differential equation.

## 3. Two stationary barriers with identical logarithmic deformation

Fix 0<sigma<1. Use the strictly lower critical spatial profile r_c(x)=x+kappa log(1+x/H)-(kappa/sigma)(1-(H/(H+x))^sigma) from the bounded-remainder proof, H sufficiently large and fixed. Its C_c=r_c^2/(4a) satisfies C_c-D(C_c)/2>0 for x>0 and its density f_c has f_c'(x)>=m0>0. Its inverse chi_c satisfies, by differentiating the explicit formula,

    chi_c'(y)=1-kappa/y+kappa H^sigma/y^(1+sigma)
                +O_H(log(2+y)/y^2),
    chi_c''=O_H(y^-2), chi_c'''=O_H(y^-3)                    (3)

for large y. These follow by substituting x=y+O(log y) into r_c' and differentiating the inverse; the error in the positive reserve is O_H(log y/y^2).

Choose positive fixed M (e.g. 1), then positive M_R sufficiently large for Section 4, then B large, then b sufficiently small (so L>4B). In the central region 2B<=y<=L-B set the derivatives of the lower and upper CDF inverse profiles to

    chi_low'(y)=1-kappa h(y)+M/(1+y)^(1+sigma)
                          +M_R B^sigma/(L-y)^(1+sigma),
    chi_up'(y) =1-kappa h(y)-M/(1+y)^(1+sigma)
                          -M_R B^sigma/(L-y)^(1+sigma).     (4)

For the upper profile use the same expression already from y=B/2, extended to 0<=y<=B/2 by its value at B/2. Integrate with chi_up(0)=0. For the lower profile set chi_low=chi_c on [0,B] and smoothly blend its derivative to (4) on [B,2B] using a fixed smooth cutoff of y/B, whose first two derivatives are O(1/B), O(1/B^2). For B/2<=y<=2B the critical derivative has positive reserve above 1-kappa h(y), bounded below by c(1+y)^(-1-sigma): (3) and h(y)=1/y+O(b y) give this after choosing B large and then b sufficiently small. The blending preserves this reserve.

The derivatives of both profiles satisfy the assumptions for (1) at every y in [B,L-B]. Specifically, chi' lies in [0.9,1.1] there and on [B/2,L-B], and the constants in the stated derivative bounds can be chosen independently of B (once H,M,M_R are fixed). In (4) the factor B^sigma/(L-y)^sigma is <=1 on the region, which ensures this even for the right reserve. In the blend the two derivatives differ by O(1/B), giving the same second and third derivative bounds. On the compact left patch the lower g/b and its first derivative converge uniformly to the critical f_c and f_c'; on the upper constant-derivative patch g is Lipschitz with constant C b and vanishes at y=0. Together these give the needed global left Lipschitz bounds, including the continuous joins. For the local Taylor estimate, take c in v<=c d small enough that the retreated y stays in [B/2,L-B] and its d is comparable to the current d. The reserve in (4) is at least c d^(-1-sigma) on [B,L-B], with the same bound on the lower blend. Because sigma<1, (2) therefore gives the lower and upper stationary signs for all y in [B,L-B] by increasing B if necessary.

For y<=B on the lower profile, F/b tends uniformly to C_c, and g/b to f_c on this fixed compact region in x. For x bounded away from zero the residual divided by b^2 tends uniformly to D(C_c)/2-C_c, strictly negative. At sufficiently small x use D<=F^2 and F<=C b x^2: then pF<=b(1-F), which proves the desired sign also there. Thus the lower barrier has the correct sign all the way from zero to x0=chi_low(L-B).

For the upper barrier only y>=B was needed. Translate by -chi_up(B) in log space, clamp all negative logs at zero, and cap the CDF by jumping to 1 at the location of y=L-B. Clamping preserves the restricted mass for x>=0 but only increases the crossing D, since both inputs increase; hence the stationary supersolution sign holds on the translated region. Capping has no effect on D below the cap and makes the reaction zero at and above it. This is a genuine proper upper CDF with positive mass at log zero. The translation is bounded independently of b because B is fixed.

## 4. Lower right endpoint: exponential continuation

Here is the crucial global patch. At y0=L-B and x0=chi_low(y0), put F0=G(y0), g*=g0(y0)/chi_low'(y0) and

    D0=(1-F0)/g* = chi_low'(y0) tan(omega B/2)/omega.

Continue the lower CDF by 1-F(x)=(1-F0) exp(-(x-x0)/D0) for x>=x0. This matches both value and density and is proper. With B large and then b small, B/3<=D0<=0.56 B. In particular 1/D0>=1.78/B.

On the entire preceding density support, its negative logarithmic derivative is <=1.5/B wherever it can be negative: on the compact left critical patch the density is increasing for sufficiently small b by f_c'>=m0; on [B,L-B] use g'/g=h/chi'-chi''/chi'^2, h>=-1/B, chi'>=0.9, |chi''|<=C/B^2. The tail has logarithmic derivative -1/D0 exactly. Continuity of the density at the joins implies g(x-v)<=exp(v/D0)g(x) for x>=x0 and every v>=0, with zero density for negative arguments. Thus

    D(F,x)/2 <= a_D g(x)^2,
    a_D=(1/2)int_Omega exp((v+w)/D0) <= a+C/D0.             (5)

The last bound follows from e^t-1<=t e^t, the tilted first moment and D0>=4. Its constant depends only on the kernel. On the tail, g=(1-F)/D0 and (1-F)/F is decreasing. Therefore

    a_D g(x)^2/[bF(x)(1-F(x))]
       <= a_D g*^2/[bF0(1-F0)]
       = a_D/[a chi_low'(y0)^2].

At y0 the right reserve in (4) is exactly M_R/B and h is negative. Hence chi_low'(y0)>=1+M_R/B. Since a_D/a<=1+C'/B, choosing M_R>C' (before B and b) makes the ratio <=1. Because p<=1/2, (5) proves the lower stationary sign globally on the tail. This argument controls even the extremely far tail, rather than neglecting a small probability that could carry a large log-moment.

## 5. Transfer to the literal integer stationary recursion

Let ell_k=F_low(log(k+1)) for k>=1, ell_0=0, the CDF of the integer floor of exp(Y_low). The lower distribution is continuous: if the original sum is <k+1, the integer floor sum is <=k. The probability of equality of the original sum to k+1 is zero. Thus its crossing is no larger than D(F_low,log(k+1)), and pD(ell,k)<=b ell_k(1-ell_k).

Let u_k=F_up(log k), u_0=0, the CDF of the integer ceiling. If the rounded sum is <=k, the original sum is <=k. The opposite crossing inequality holds, so pD(u,k)>=b u_k(1-u_k), including both atoms of the upper barrier. All u_k>0 and D(u,k)<=u_k^2 imply u_k>=2b/(1+b).

For a cumulative sequence v define K_k(v)=sum_{1<=i<k}(v_i-v_(i-1))v_(k-i). The stationary equation is p(v_k^2-K_k(v))=b v_k(1-v_k), or

    (1+b)v_k^2-2b v_k=(1-b)K_k(v).

Upon scaling c=(1+b)v/b it becomes c_k^2-2c_k=t K_k(c), t=(1-b)/(1+b)>=0. The lower and upper inequalities become <= and >=. The literal convolution K_k is monotone in ordered cumulative prefixes (replace the second factor and then sum by parts, using nonnegative decreasing weights). Induction using the increasing positive branch c>=2 shows that ell_k<=F_b(k)<=u_k for every k. For comparison with the lower sequence the upper branch of F_b is >=2, and for comparison with F_b as lower sequence the upper u has this branch. This does not assume the lower ell is on the positive branch.

The stationary F_b used here exists and is proper by the earlier exact argument: unit-leaf CDF iterates are decreasing in activity time by monotonicity and the initial one-step inequality. Infinite total activity forces a fixed point at each finite threshold (otherwise a strictly negative residual would yield unbounded cumulative decrease). The atom at one stays >=2b/(1+b); the finite-threshold stationary positive quadratic root determines every coordinate, and the total mass m>0 must solve b m(1-m)=0 by taking k->infinity (K_k tends to m^2). Hence m=1.

The floor/ceiling operations change log values by at most log 2, so the resulting stochastic comparisons transfer all stated quantile estimates with bounded rounding errors.

## 6. Extract the shift and moments

Integrate (4) in the central region, using int h=log sin(omega y). Both reserve integrals are bounded independently of b, since the right reserve integral is at most M_R B^sigma int_B^infty s^(-1-sigma)ds=M_R/sigma and the left reserve is integrable. The bounded left blend and upper shift only contribute a constant. Thus uniformly for B<=y<=L-B,

    chi(y)=y-kappa log(sin(omega y)/omega)+O(1).             (6)

Indeed at a fixed lower anchor the sine ratio stays bounded away from zero and infinity. For y=G^(-1)(u)=b^(-1/2)Q(u),

    log(sin(omega y)/omega)
      =(1/2)log(1/b)+log(2 sqrt(a))+ (1/2)log(u(1-u)).

On compact u intervals, (6) is the claimed common log shift. The endpoint terms log u and log(1-u) have bounded L^r norms for every finite r>=1. For the omitted left endpoint y<B, the probability range is O(b) and the lower and upper profile quantiles are bounded, so the L^r contribution of the shift error is O_r(b(1+log^r(1/b))). For y>L-B the probability range 1-u<1-F0=O(b) is similarly small. The upper CDF is capped there, and the lower profile quantile is x0+D0 log((1-F0)/(1-u)); x0=L-B+O(1), by (6). Integrating the r-th power of the resulting error, bounded by C_r(1+log(1/b)+|log((1-F0)/(1-u))|)^r, again costs O_r(b(1+log^r(1/b))). This proves the claimed global norm for both barriers and hence the squeezed stationary quantile. The exponential continuation also proves finite moments of all positive orders for the stationary log variable. By symmetry of arcsin sqrt(u) around pi/4, int Q=(pi/2)sqrt(a).

For completeness the positive-power expansion (including 0<r<1) follows directly from the same barriers. In the interior write y=b^(-1/2)Q(u), x=y+Delta. Uniformly y is comparable to b^(-1/2)sqrt(u), and (6) gives |Delta|<=C(1+log(1/b)). Near the left side y<=L/2 one also has |Delta|<=C(1+log(1+y)) by comparability of sin(omega y)/omega with y; thus |Delta|<=y/2 for all y>=M for a sufficiently large fixed M, and also in the right half for small b. Discarding y<M costs O(b) since both quantiles are bounded there, including rounded values. In the remaining central region Taylor's theorem gives x^r=y^r+r y^(r-1)Delta+O_r(y^(r-2)Delta^2). Integrating the remainder costs O_r(b^(-(r-2)/2)log^2(1/b))=O_r(b^(-(r-1)/2)), since Q^(r-2) is integrable for r>0. The variable logarithm in (6) has weighted integral O_r(b^(-(r-1)/2)): u^((r-1)/2)(|log u|+|log(1-u)|) is integrable. The omitted left weighted terms, including the common shift term, cost at most O(b(1+log(1/b))) which is also absorbed. On the right tail both y and the cap/patch joining point are comparable to b^(-1/2); the difference |x-y| is bounded by C(1+log((1-F0)/(1-u))) for the patch and by C for the cap (here y is within B of L). The mean-value bound for positive powers costs O_r(b (b^(-(r-1)/2)+1)) when r>=1, and O_r(b b^(-(r-1)/2)) for r<1 using the positive lower bound on both x,y. The omitted linear common-shift term costs O_r(b b^(-(r-1)/2)log(1/b)). Bounded log rounding changes obey the same estimates. The two moment expansions coincide to the indicated error, proving the result by stochastic order.

## 7. Exact Lean checks and scope

The companion [StationaryBias68.lean](../sims/StationaryBias68.lean), exact Git blob bd25528ffbc873a3bf5b7ca7a1f08824bd52da31, imports the previous BoundedRemainder68.lean and checks eight named declarations with Lean 4.36.0-rc2: the literal biased residual, normalized residual, positive-root condition, all-order weighted stationary sequence comparison, inverse profile algebra, monotone survival ratio, tail reserve, and proper limiting mass. All printed axioms are propext, Classical.choice, Quot.sound only. Reproduce in the sims directory with lean -o BoundedRemainder68.olean BoundedRemainder68.lean and LEAN_PATH=. lean StationaryBias68.lean. The proof of the continuum sine deformation, crossing estimates, and moment integration remains conventional analysis; the all-order discrete rational comparison is kernel-checked. No further original-count increment.
