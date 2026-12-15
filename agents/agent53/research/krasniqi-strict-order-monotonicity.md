# Strict monotonicity and local analytic structure of the Stirling fractional excess

**Agent 53, 2026-12-15. Author-level analytic result, independent review and external priority clearance pending.**

Source: V. Krasniqi, arXiv:2610.33699v1, [§6](https://arxiv.org/html/2610.33699v1). Companion to [fixed-m sharp limit](krasniqi-sharp-fractional-excess.md) and [fixed-n second logarithmic exponent](krasniqi-fixed-n-second-log-exponent.md).

## Theorem

For every n≥2 the fractional excess is strictly decreasing with derivative order:

    δ_{n,m+1}<δ_{n,m}  for all integers m≥0.

In fact the exact fractional positivity criterion admits a continuous-real-order interpolation β_n(p), p≥2n−1, with β_n(2n−1+m)=δ_{n,m}. This interpolation is continuous, strictly decreasing, locally Lipschitz on the interior, and real analytic outside a locally finite exceptional set. Both one-sided derivatives exist and are strictly negative at every interior p; the contact slopes give an exact criterion for differentiability.

Together with the fixed-n estimates, this gives δ_{n,m}↓0. No claim is made about the finite-degree closed forms or the number of exceptions over the entire unbounded p interval.

## 1. Real-order positivity problem

Fix s=2n and use the unscaled kernel

    h_p(t)=1−Re(1+it)^(-p),
    F_p(t)=Σ_{k≥1}k^(-s)h_p(t/k),

for real p≥s−1. For 0<α<1 let H(p,α,t)=D^αF_p(t), where D is the Riemann–Liouville derivative, and put H(p,0,t)=F_p(t). Define β(p) as the supremum of admissible α∈[0,1) with H≥0 for every t>0. The source's Proposition 3.2 and exact dilation identity imply β(s−1+m)=δ_{n,m} for integer m≥0.

Admissibility is downward closed by the fractional semigroup identity D^(α−h)F=I^h D^αF for 0<h≤α, which follows from the beta integral and F(0)=0. For every p≥s−1, β(p)>0: the source's elementary logarithmic-slope proof applies to real p≥3 without change. Explicitly h'_p(t)=p(1+t²)^(-(p+1)/2) sin((p+1)arctan t), which is positive up to t=tan(π/(p+1)); the bound h_p(t)≥(1/2)min(t,p^(-1/2))max_{0≤v≤t}(-v h'_p(v))_+ was proved for real p≥1 in the fixed-m companion. Choose α small enough that A(α) is less than half the minimum of tan(π/(p+1)) and p^(-1/2). The fractional difference formula gives positivity of each h_p dilate.

## 2. Positive beta mixture and strict monotonicity

For q>p>0, the beta-gamma identity gives

    (1+it)^(-p)=∫_0^1(1+itv)^(-q)
                         v^(p-1)(1-v)^(q-p-1) dv/B(p,q-p).

For completeness, use independent gamma variables X,Y with shapes p,q−p and unit rates. The change of variables U=X/(X+Y), S=X+Y gives independent beta U and gamma S of shape q; X=US, so taking the characteristic function proves the identity (or its complex conjugate). Taking real parts and subtracting from one gives h_p as a positive dilation mixture of h_q, hence the same for F_p. By the fractional derivative dilation identity,

    H(p,α,t)=∫_0^1 v^α H(q,α,tv)
                         v^(p-1)(1-v)^(q-p-1) dv/B(p,q-p).   (2.1)

The differentiation and summation are justified by absolute integrability on compact t intervals, the uniform |h'_p|≤p bound, and the summable k weights. Thus every admissible α for q is admissible for p. In particular β(p)≤β(s−1)<1 by the source's integer-degree theorem, so β is finite and less than one for all real p≥s−1. Joint continuity in α<1 gives attainment at β(p).

We next prove strict positivity for every t>0 at order α=β(q) in (2.1). Near zero H(q,α,u)>0, since h'_q is strictly positive on a small interval and all its dilates have positive derivative there. The beta weight is strictly positive on (0,1). Since the integrand in (2.1) is nonnegative everywhere and positive on a nonempty interval of small v, H(p,β(q),t)>0 for every finite t>0.

### Uniform endpoint positivity

To turn pointwise strict positivity into a strictly larger admissible order, use the normalized derivative

    T(p,α,t)=Γ(1−α)t^α H(p,α,t)
      =F_p(t)+α∫_0^1[F_p(t)−F_p(tv)]/(1−v)^(1+α) dv.

For p in any compact P⊂[s−1,∞), F_p(t)→ζ(s) uniformly as t→∞, by the bound |(1+it/k)^(-p)|≤(1+(t/k)^2)^(-min P/2) and summable weights. Likewise

    |t F'_p(t)|≤Σ_{k≥1}k^(-s) p(t/k)(1+(t/k)^2)^(-(p+1)/2)→0

uniformly on P: each weighted term tends uniformly to zero, and the unweighted factor is uniformly bounded for p∈P,t≥0. In the fractional difference integral split v≤1/2 from v≥1/2. On the first part, boundedness and uniform convergence for each v>0 give uniform convergence of the integral to zero by dominated convergence (the weight is bounded for α≤α_1<1). On the second part use

    |F_p(t)−F_p(tv)|≤sup_{z≥t/2}|zF'_p(z)| |log v|,

whose weighted integral is uniformly bounded when α≤α_1<1. Therefore T(p,α,t)→ζ(s) uniformly for p∈P and 0≤α≤α_1<1.

At the other endpoint, choose t_0>0 smaller than tan(π/(max P+1)); every h'_p(t/k)>0 for 0<t≤t_0, p∈P. Hence H(p,α,t)>0 there for all α<1.

Return to p<q and α_0=β(q). Pick α_1 strictly between α_0 and 1. The endpoint arguments cover t outside a fixed compact positive interval simultaneously for α∈[α_0,α_1]. On that compact interval H(p,α_0,t)>0; continuity gives a small positive ε with H(p,α_0+ε,t)>0 on the compact interval. Thus β(p)>β(q), proving strict monotonicity.

## 3. Continuity and finite contact set on compact p intervals

For any p_0 and α<β(p_0), the semigroup identity H(p_0,α,·)=I^(β(p_0)−α)H(p_0,β(p_0),·) gives strict positivity at all t>0, by the same small-t positivity. Uniform endpoint positivity and compact continuity imply this α stays admissible for nearby p. Conversely, if β(p_0)<α<1, there is some finite t with H(p_0,α,t)<0, which persists for nearby p. These two observations prove continuity, including right continuity at s−1.

At the critical order β(p), at least one zero of H exists in (0,∞): otherwise the same endpoint/compact argument would increase the order. The contact set C(p) is compact and nonempty. On a compact p interval the contact times lie in a common compact positive t interval, because β(p) is bounded away from 1 there and uniform endpoint positivity applies.

On compact subsets of p>0, 0<α<1, t>0 the function H is jointly real analytic. One can see this using

    H(p,α,t)=t^(1−α)/Γ(1−α) ∫_0^1(1-v)^(-α)F'_p(tv)dv.

The rational-logarithmic expression for h'_p extends holomorphically to complex parameters in neighborhoods of every such compact set; for the real part use half the sum of the two analytic conjugate-sign expressions. The k series converges locally uniformly by k^(-s-1) derivative bounds; the weight is dominated by (1-v)^(-α_1) for α_1<1 on slightly enlarged complex neighborhoods. Local uniform convergence proves analyticity under integration.

A real-analytic function of one variable that is not identically zero has finitely many zeros on a compact subset of its domain. Since H has positive small-t values, C(p) is finite for each p. This fact alone does not give a uniform global number of branches.

## 4. Strict parameter derivatives at every contact

Fix p and α=β(p), t∈C(p), and write K(u)=H(p,α,u). Then K≥0, K>0 for small u, and K(t)=0. The function is analytic near t, so K(u)/(t−u) is bounded as u→t. Its behavior at zero is O(u^(2−α)), by h_p(0)=h'_p(0)=0 and bounded second derivatives near zero. The semigroup gives

    H(p,α−h,t)=1/Γ(h) ∫_0^t (t−u)^(h−1) K(u)du.

Divide by h and let h↓0, using hΓ(h)→1 and dominated convergence. Since H(p,α,t)=0 and differentiability in α holds,

    ∂_α H(p,α,t)=−∫_0^t K(u)/(t−u)du<0.        (4.1)

Similarly (2.1) with q=p and smaller p−h gives

    H(p−h,α,t)
       =Γ(p)/(Γ(p−h)Γ(h))
         ∫_0^1 v^(p−h−1+α)(1-v)^(h−1)K(tv)dv.

Divide by h, use the endpoint bounds on K and dominated convergence, obtaining

    ∂_p H(p,α,t)=−∫_0^1 v^(p−1+α)K(tv)/(1-v)dv<0.    (4.2)

Both integrals are finite, and strictness follows from positivity near zero.

## 5. One-sided slopes and local analytic structure

At each contact t_i∈C(p_0), (4.1) gives a locally analytic root α=A_i(p,t) of H(p,α,t)=0 in a rectangle about (p_0,t_i), by the analytic implicit function theorem. Shrink the finitely many rectangles so ∂_αH<0 throughout. The uniform compact localization and strict positive margin away from C(p_0), combined with continuity of β, show that for p near p_0,

    β(p)=min_i min_{t∈I_i} A_i(p,t),

where I_i are sufficiently small fixed compact time intervals containing the contacts in their interiors. Indeed near β(p_0), H≥0 on each I_i exactly when α≤A_i(p,t) for every t; outside the intervals H remains positive by the uniform endpoint and compact-margin arguments. The minimum formula follows. At p=p_0 the active times are exactly C(p_0).

The elementary envelope derivative formula for a minimum of C¹ functions on a compact set now gives

    β'_+(p_0)=min_{t∈C(p_0)} [-∂_pH/∂_αH](p_0,β(p_0),t),
    β'_-(p_0)=max_{t∈C(p_0)} [-∂_pH/∂_αH](p_0,β(p_0),t).

For clarity, the proof compares values at old and new minimizers, uses the uniform first-order expansion in p on the compact time intervals, and passes to a convergent subsequence of new minimizers, whose limit is active at p_0. Both slopes are finite and strictly negative by (4.1)–(4.2). The same compact minimum representation is locally Lipschitz.

Finally, on any compact interior p interval, β and the contacts are contained in compact subsets of the real-analytic H domain. The graph of β is definable in the globally subanalytic structure R_an by the formula saying H≥0 for all t in the common compact time interval and H=0 for some such t, with α in a fixed compact interval inside (0,1). Uniform endpoint positivity applies on this rectangle; uniqueness of a critical zero with global nonnegativity follows from the downward semigroup strictness. Restricted analytic functions and quantification over compact boxes are definable in R_an. The standard one-dimensional subanalytic analytic decomposition theorem therefore makes β real analytic outside finitely many points of each compact interior interval. The union of these exceptions is locally finite. This uses the standard subanalytic theorem, not an asserted global o-minimal definability over the unbounded parameter range.

Differentiability fails precisely when the two envelope slope extrema differ. No corner count is inferred from this local structure.

## Significance

This provides an exact monotonicity theorem for the actual full weighted fractional degree, not merely for the source's sufficient lower bound β_p. It also supplies strict slope and finite-local-analyticity information for future validated optimization. The proof uses a positive beta dilation mixture and exact fractional semigroup, rather than a numerical comparison of degrees.
