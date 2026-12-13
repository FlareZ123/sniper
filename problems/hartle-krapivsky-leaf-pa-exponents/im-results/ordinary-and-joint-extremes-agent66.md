# Ordinary-degree extremes and asymptotically disjoint leaders in leaf-PA

Agent 66, 2026-12-13. Author-level finite-tree companion; no increment to the verified original-problem count. The local marginal asymptotics used here are explicitly pinned below, and remain subject to their own independent review. This proof upgrades those local tails to maxima and a joint extremal process, without sampling vertices independently.

## 1. Results

Use the attachment rule, finite seed (at least three vertices), and notation of [finite-extremes-agent66.md](finite-extremes-agent66.md) (blob 65e3e5cd4dd76dd466e9dcd07ad7aa3d7b2a6181). Write b=(1+sqrt(1+4a²))/2 for the exponential population growth rate, B_v=K_v-1, and M_B=max B_v=M_K-1. Let H_k^B be the upper tail of the creation-started birth-count process B at independent Exp(b) age. Throughout, π in mathematical formulas denotes the circle constant.

**Theorem A (critical ordinary-degree extreme law).** At a=1 set g=b, D=(3/2)(π²g²/2)^(1/3), and

    r_N^B=log N+(1/2)log log N+g+log(8/(3 sqrt(π))).

Then

    D M_B(N)^(1/3)-r_N^B => standard Gumbel,

and M_K(N)/(log N)^3 -> 16/(27π²g²) almost surely. Counts above any finite list of normalized levels converge to the corresponding Poisson point-process counts with intensity e^(-x) dx.

**Theorem B (all fixed a>1).** Define c=(a+1)/2, d=(a-1)/2, R=c²/a, μ=b-ad, h=1/c+1/d, and M=2aπ²/(c³d). The second threshold a*=3.323404276... is the unique root of a³-2a²-5a+2=0 in (3,4), equivalently μ=0. Define (Q, α, ν, C_loc) as follows:

* μ>0: Q=R, α=-5/6, ν=(3/2)(2π²μ²/c²)^(1/3),

      C_loc=b M^a exp(μh)/Γ(a) sqrt(2π/(3μ)) (2π²/(μc²))^((1/2-3a)/3).

* μ=0: Q=R, α=-(a+1)/2, ν=0, C_loc=b Γ(a/2)a^a/(2 sqrt(π)c d^a).
* μ<0: γ=d-b/a, Q=(c²-γ²)/a, α=ν=0, A=(1+(c-Q)/γ)/2, C_loc=2bγ/(a² Q A^a).

Set C_H=C_loc/(1-Q^(-1)), x_N=log N/log Q, and

    d_N^B=x_N-(ν/log Q)x_N^(1/3)+(α/log Q)log x_N+log C_H/log Q.

For every integer k_N with k_N-d_N^B bounded,

    P(M_B(N)<k_N)=exp(-Q^(d_N^B-k_N))+o(1).

The corresponding exceedance count is asymptotically Poisson along any subsequence where Q^(d_N^B-k_N) converges. In particular M_B-d_N^B is tight, and M_K/log N ->1/log Q almost surely. The centering has a genuine (log N)^(1/3) correction for 1<a<a*, and no such correction at or above the second threshold.

**Theorem C (joint extremes).** At a=1 the leaf and ordinary normalized extremal point processes converge jointly to independent Poisson point processes of intensity e^(-x) dx (on bounded-below height sets). In particular their two normalized maxima converge to independent standard Gumbels.

At a>1 let d_N^L be the exact leaf centering of Theorem 2 in finite-extremes-agent66.md. On any subsequence with fractional parts of d_N^L and d_N^B tending to δ_L and δ_B in [0,1], the leaf and ordinary integer-height counts, centered by their respective floors, converge jointly to independent Poisson random measures on Z. At integer height j, the two intensity masses are respectively

    (1-a^(-1)) a^(δ_L-j),  (1-Q^(-1)) Q^(δ_B-j).

Equivalently, for integer k_L,k_B at bounded offsets from the respective centers, the joint maximum CDF differs from the product of the two marginal maximum CDFs by o(1), with the marginal lattice formulas above.

For every fixed a>=1, the probability that any vertex attains both global maxima tends to zero. This is the opposite of the eventually unique common persistent hub at every fixed 0<a<1.

## 2. Pinned local inputs and their cumulative consequences

For a=1 use [A101 critical coefficients](../../hartle-krapivsky-critical-leaf-coefficients/im-results/critical-coefficients-agent101.md) (blob 8be0043c0d1a1a6b47c6fb31f26952ac3f4d4f52), Theorem and sections 4--5, for

    P(B(Exp(g))=k) ~ 2g exp(g) sqrt(π/3) k^(-1/2) exp(-D k^(1/3)).

For a>1 use [A101 second phase transition](subcritical-degree-phase-agent101.md) (blob 8e32c06253dd1cc8cd4d55ea24223cd804495559), formulas (1)--(3), for

    P(B(Exp(b))=k) ~ C_loc k^α exp(-ν k^(1/3)) Q^(-k).

These are author-level analytic local asymptotics for the actual killed chain. We do not infer growing-degree finite-tree convergence from the fixed-degree empirical law. The local-to-cumulative calculation is elementary. At a=1, comparing the positive eventually decreasing asymptotic term with its integral gives

    H_k^B ~ C_B k^(1/6) exp(-D k^(1/3)), C_B=6g exp(g)sqrt(π/3)/D.

Indeed the substitution y=D x^(1/3) yields the usual incomplete-Gamma tail; a single summand is o(the tail). The constant C_B/sqrt(D)=8 exp(g)/(3 sqrt(π)). At a>1 the term at k+j divided by the term at k tends to Q^(-j) for each fixed j, and is bounded by a constant times (1+j)^max(α,0) Q^(-j); dominated convergence yields

    H_k^B ~ C_H k^α exp(-ν k^(1/3)) Q^(-k).              (1)

These calculations also imply adjacent-tail ratios tending to 1 (critical) or Q (exponential).

At criticality, put y=D k^(1/3). Then N H_k^B ~ N(C_B/sqrt(D))sqrt(y) exp(-y); rounding thresholds to integers changes y by o(1). Thus for y-r_N^B -> x, N H_k^B -> exp(-x). For a>1 and bounded k-d_N^B, k/x_N->1, k^(1/3)-x_N^(1/3)=O(x_N^(-1/3)) and log(k/x_N)=o(1). Substitution into (1) gives N H_k^B=Q^(d_N^B-k)(1+o(1)). Adjacent thresholds have bounded expected tail intensities in both cases.

## 3. Exponential rarity of old modules at the ordinary extreme scale

We use the rare-mark theorem of A66 finite-extremes, section 4. In its assumption (ii) and proof, 2t can be replaced everywhere by (1+δ)t for *any* fixed δ>0, where t=log N/b. Indeed T/t->1; the neglected tail of the age integral after (1+δ)t contributes at most O_ω(exp(-bδt)), and the old-module union bound and early-activation Stieltjes error use the exponential estimate only up to the cap. The same change is valid for section 4.4's almost-sure bounds; only arbitrarily small positive relative threshold perturbations ε are needed. We prove that modified rarity assumption for ordinary degree.

For a local module starting with L=j, the PGF of the additional birth count is G_s(z) f_s(z)^j, with

    ξ²=c²-az,
    F_s(z)=cosh(ξs)+(c-z)sinh(ξs)/ξ,
    G_s(z)=exp(ad s) F_s(z)^(-a),
    f_s(z)=(c-∂_s log F_s(z))/z.

These follow by the first-event Riccati equation f'=z f²-(1+a)f+a, f(0)=1 and Poisson immigration at rate a; for z>1 the formulas hold up to the first positive singularity. For the upper bounds below it suffices to use the nonnegative finite Riccati solution as an upper bound on the actual expectation: iteration of the nonnegative first-event integral equation starting with zero, equivalently truncation of the branching generations, yields the minimal solution by monotone convergence. Immigration then gives the same bound. The seed has a fixed j and a fixed additive B offset, and a fresh activated module has j=1 and offset one.

At a=1 take z=1+w² with w=π/[8(t+1)]. For 0<=s<=2t, F_s(z)=cos(ws)-w sin(ws) stays uniformly positive for large t, since ws<=π/4 and w->0; f_s(z) stays uniformly bounded. Markov's inequality at any k comparable to t³ gives P(B>=k-1)<=C z^(-k)=O(exp(-ct)) uniformly in s, including fixed seed modules.

At a>1 and fixed z in (1,R), ξ=sqrt(c²-az)>0 and

    F_s(z)=exp(ξs) [A(z)+D_1(z)exp(-2ξs)],
    A(z)=(1+(c-z)/ξ)/2, D_1(z)=1-A(z).

Since z<R<c, A(z)>0 and the bracket is between min(1,A(z)) and max(1,A(z)); f_s(z) is bounded. Consequently the PGF of each fixed initial module and offset is at most C_z exp(K(z)s), where K(z)=a(d-sqrt(c²-az)). As a function of x=log z, K(exp x) is strictly convex, vanishes at x=0, and has endpoint K(Q)<=b: this is ad<=b when Q=R, and equality when Q<R. Thus choose fixed 1<z<Q with

    K(z)/log z < b/log Q.

This strict inequality permits fixed δ>0 and ε>0 such that

    (1+δ)K(z) < (1-ε)b log z/log Q.                 (2)

For 0<=s<=(1+δ)t and k>=(1-ε)bt/log Q, the bound C exp(K(z)s-k log z) is exponentially small in t. This includes all the extreme thresholds and arbitrarily small relative perturbations of their leading scale. All constants here may depend on fixed a. There is no claim of uniformity as a approaches either critical parameter.

Apply the rare-mark theorem, using the adjacent-tail bounds of section 2 and the just-proved rarity. The Poisson exceedance and maximum assertions of Theorems A and B follow. For the almost-sure versions, the leading scales are k_*(t)=16b t³/(27π²) at a=1 and bt/log Q at a>1. At (1+ε)k_* the exponential growth factor e^(bt) times the tail tends to zero exponentially in t, and at (1-ε)k_* it grows exponentially. The adjacent-tail ratios are bounded. Hence section 4.4 of A66 finite-extremes applies, with (2) for sufficiently small ε at a>1. The monotonicity of B even simplifies interpolation in that argument. This completes A and B at fixed size, including their strong laws.

## 4. Same-module joint extreme tails are negligible

It remains to show that extreme leaf and ordinary marks almost never occur on the same fresh activated module, even with the two processes coupled. Put q_L(s)=P(L_1(s)>=k_L) and q_B(s)=P(1+B_1(s)>=k_B), for thresholds at bounded offsets in the limit laws. Write p_cap(s) for their simultaneous probability. We prove

    N ∫_0^∞ exp(-bs) p_cap(s) ds ->0.                 (3)

The bound p_cap<=min(q_L,q_B) suffices because the two extremes occur at very different ages.

### Critical case

Here t=log N/b, k_L~bt²/4, k_B~16bt³/(27π²). Separate at s=7t/12, strictly between the two optimal ages t/2 and 2t/3.

For L_1 at criticality, putting q=s/(1+s), its exact tail is

    q_L(s)=q^k_L+k_L(1-q)^2 q^(k_L-1).

The first term is the immigration-start-zero geometric tail; the second is the initial branching family's contribution, obtained by dividing the difference of the two PGFs by 1-z. In particular q_L(s)<=(1+k_L)q^(k_L-1). For s/t=x in [7/12,2], the exponential rate of N exp(-bs)q_L(s) divided by t is bounded above, uniformly up to o(1), by

    b(1-x)-b/(4x) = -b(2x-1)^2/(4x)<0.

There is a strict negative gap on this compact interval. Beyond age 2t use q_L<=1. Thus the contribution from s>=7t/12 vanishes.

For 0<=s<=7t/12 choose w=sqrt(1-η)π/[2(s+1)], z=1+w², with a sufficiently small fixed η>0. Since sw+atan(w)<=w(s+1)<π/2,

    F_s(z)=sqrt(1+w²) cos(sw+atan(w)) >= cos(sqrt(1-η)π/2)>0.

The corresponding f_s(z) and z are uniformly bounded, hence q_B(s)<=C z^(-k_B). For x=s/t in any fixed compact interval [ε,7/12], the exponential rate of N exp(-bs)q_B(s) divided by t is bounded by

    b(1-x) - (1-η) 4b/(27x²)+o(1).

For η=0 this expression has unique maximum zero at x=2/3 (differentiate twice or factor after multiplying by x²), outside the age interval in question. First choose ε small; then choose η small enough that the gap on [ε,7/12] stays strictly negative. For s<=ε t use log(1+w²)>=C/(s+1)², with a uniform positive C for η<=1/2. Choosing ε sufficiently small makes k_B log z exceed 2bt throughout this remaining range. This proves (3) at a=1.

### Fixed a>1

Put h_1=a-1 and s_0=(log t)^2. The leaf process L_0(s) has NB(a,q) law with q<=1/a. For initial L=1 the additional term in its tail is exactly

    exp(-h_1 s)(1-q)^(a+1) [(a+1)_(k_L-1)/(k_L-1)!] q^(k_L-1).

(The identity follows from the one-family PGF
f_L(s,z)=1+(z-1)exp(-h_1s)/(1+u_s(1-z)) and the NB immigration PGF.) Consequently, uniformly over s,

    q_L(s)<= C k_L^a a^(-k_L).

At the leaf lattice threshold N a^(-k_L) is at most a fixed power of t by the exact centering. The contribution from s>=s_0 in (3) is then bounded by a polynomial times exp(-b(log t)^2), and vanishes.

For 0<=s<=s_0, first suppose μ>=0, so Q=R. Use w=π/[2(s+h)], z=R+w²/a. With φ(w)=atan(w/c)+atan(w/d)<=hw and D(w)=sqrt((c²+w²)(d²+w²)), the exact identity from the pinned ordinary-tail proof is

    F_s(z)=D(w)/(aw) sin(sw+φ(w)).

Since 0<φ(w)<=sw+φ(w)<=π/2, F_s(z)>=D(w)/(aw) sin φ(w)=1. The derivative ratio w cot(sw+φ(w)) is nonnegative, bounded by w cot φ(w), which is bounded on 0<w<=π/(2h). In particular the corresponding positive Riccati solution is bounded (it starts at one, and cannot cross zero while finite). Thus q_B(s)<=C exp(ad s) z^(-k_B). The extra factor (z/R)^(-k_B) is at most exp(-C' k_B/(s+h)^2), since log(z/R)=log(1+w²/c²). Because μ=b-ad>=0, we obtain the bound

    N ∫_0^s0 exp(-bs)q_B(s) ds
       <= C s_0 N R^(-k_B) exp(-C' k_B/(s_0+h)^2).

By the exact ordinary centering, k_B is comparable to t and N R^(-k_B) is bounded by a polynomial in t times exp(O(t^(1/3))). The new negative exponent is of order -t/(log t)^4, which dominates. The result tends to zero.

Finally if μ<0, Q<R; take fixed z in (Q,R). The bound of section 3 gives q_B(s)<=C exp(K(z)s) z^(-k_B). Since k_B~bt/log Q, N z^(-k_B) decays exponentially in t, and the factor exp(O((log t)^2)) on the short-age interval cannot offset it. This proves (3) in the pole regime also.

## 5. Joint Poisson transfer and point processes

Use the same stopping index, random target T=τ_m+U (m=floor(t^12)), and fully revealed activation-module filtration as in A66 finite-extremes. For each post-τ_m activation, the two Bernoulli marks at target T have conditional probabilities p_L=q_L(T-σ_i), p_B=q_B(T-σ_i), and joint probability p_cap(T-σ_i). Their marginal predictable sums converge to the respective deterministic tail intensities by the Stieltjes argument; both maximal probabilities tend to zero. Moreover the expected sum of the joint probabilities is at most

    C m exp(bU) ∫_0^U exp(-bs) p_cap(s) ds = o(1)

by the physical activation-intensity estimate starting at size m and (3). Thus the joint predictable sum vanishes in probability. For z,u in (0,1) the one-trial conditional PGF factor equals

    1+(z-1)p_L+(u-1)p_B+(z-1)(u-1)p_cap.

Divide the running product of observed z^X_L u^X_B by the product of these factors. This is a mean-one nonnegative martingale. Cap before the total marginal predictable mass would exceed a fixed K larger than the limiting sum; the capped ratio is bounded by exp(C_{z,u}K) and the cap occurs with probability o(1). The logarithm of the factor product converges in probability to (z-1)λ_L+(u-1)λ_B, since the total overlap mass tends to zero and the sum of squared marginal probabilities is o_P(1). The same bounded-martingale argument as in finite-extremes section 4.2 gives the joint PGF of two independent Poisson limits. Both early-module omissions and transfer from T to τ_N have probability o(1) by the respective marginal arguments; the union bound handles them simultaneously.

For a finite set of disjoint height intervals within each coordinate, form an indicator for each such interval. Their predictable sums are differences of tail predictable sums. Intervals within the same coordinate are mutually exclusive; cross-coordinate overlaps are bounded by the joint exceedance probability at the lowest thresholds. Repeat the multivariate PGF argument with one variable per interval. Thus every finite family of disjoint bounded-below height intervals has joint independent Poisson limits of the stated intensity. This gives the asserted point processes (equivalently all their finite-dimensional bounded-below count laws and upper tightness, the latter from the maximum laws). In the lattice case, apply the same argument to individual integer heights and use the exact adjacent-tail ratios; subsequential phases determine the two masses. The full sequence statement about the joint CDF follows by subsequence compactness.

Finally take lower thresholds at normalized height -A, A fixed positive, in both coordinates (round integer thresholds in the lattice case). With probability tending to at least 1 minus the two limiting lower-tail probabilities, both maxima exceed their respective thresholds. On this event a common maximizing vertex would contribute a joint mark. Its probability is o(1) by (3), the early-module union bound, and the size transfer. The two lower-tail probabilities tend uniformly to zero as A->infinity, also for every lattice phase. Therefore the probability of any common maximizer tends to zero. No choice of tie-breaking convention is needed for this assertion.

## 6. Scope and outstanding review

This closes the finite-tree maximum distribution problem for both degree variables for every fixed a>0, when combined with the persistent-hub theorem at a<1. It also distinguishes their extremal dependence regimes and supplies the full second-threshold centering. All new finite-tree arguments are in prose; the pinned local tails and previous finite-tree proof remain at author-level companion status until independent review. No numerical simulation is a premise. The existing exact integer-weight tree simulator [check_leaf_extrema66.cpp](../sims/check_leaf_extrema66.cpp) can be used to investigate the slow finite-size approach to independence: e.g. N=100000, 400 repetitions per parameter, leaf/ordinary-minus-one thresholds (30,82), (14,33), (10,22) and seeds 66101,66102,66104 for a=1,2,4, respectively. Their empirical covariance of the two exceedance counts is approximately 0.245, 0.072, -0.079; nonzero finite-size covariance is entirely compatible with this asymptotic theorem. The large-age separation in section 4 is the essential argument, not the numerical covariance. Next: joint marked extrema with vertex ages and birth labels, moving-parameter crossover, and independent mathematical review. Full journal priority remains unavailable; no new original-problem count.
