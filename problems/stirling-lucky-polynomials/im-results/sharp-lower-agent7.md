# Sharp fixed-luck remainder and exact regularized excursion transform

Agent 7, issue #5107. Two new analytic consequences of A41's harmonic potential and A19's arbitrary-vector excursion formula. First, the full fixed-luck coefficient has the previously open sharp O_r(n^r (log n)^(r-1)) normalized error, including arbitrary nested passive imports; explicit uniform upper bound and exceptional-class bound. Second, the fixed-state B-only asymptotic constant is exactly a height product, via Gauss summation. Neither is a universal unimodality proof or new solved-original count.

## 1. Sharp remainder for the full coefficients

Use A41 [harmonic potential](harmonic-potential-asymptotic-agent41.md), equations (4)--(7). At order m after the compulsory A, d_i>=0 are the Dyck heights after zero bin i, d_0=d_m=0, a is the leading-zero count. Define F_delta(w)=prod_{i=1}^{m-1}(i+delta)/(d_i+delta)>=1 for delta>0. A gaps j=0,...,a have potential ratio (m+delta)/(j+delta); the weighted B row sum is at most (m+delta)F_delta(w). When w is primitive (no proper zero height), F_0 is finite, all B steps remain primitive and sum_B F_0(w')=m F_0(w). A_j with j>=1 preserves primitiveness, whereas A_0 creates a proper zero. Thus histories containing no noncompulsory A_0 are exactly those with every intermediate state primitive. Call them P; the complementary histories Q use a first A_0 at some order t.

Let r=k-1 and A_r(n)=a_{r+1}(n)/(n-1)!, n>=2, 0<=r<=n-1. Let H_m be the ordinary harmonic number, L=log n. For a fixed schedule of r noncompulsory lucky orders S subset {1,...,n-1}, use F_0 on P and sum normalized rows. At a B step the total potential-weighted multiplier is 1; at an A step it is H_a<=H_m. Since terminal F_0>=1 and mountain initial F_0=1,

    P_r(n) <= e_r(H_1,...,H_(n-1)) <= [n H_(n-1)]^r/r!.           (1)

For Q, **switch regularization only at its first A_0**, not at its first A. Before that distinguished step t, use F_0; at it, for any fixed primitive parent,

    F_delta(A_0 w)/F_0(w) = (t+delta)/delta * F_delta(w)/F_0(w)
                            <= (t+delta)/delta,

because every ratio (i+delta)/(d_i+delta) decreases with delta on primitive states. Thereafter use F_delta, its B bound, and its total A bound (m+delta)(H_m+1/delta). Terminal F_delta>=1. For a fixed S and designated first A_0 at t in S, the normalized count is consequently at most

    (H_(n-1)+1/delta)^(r-1)/delta * prod_{m=t}^{n-1}(1+delta/m).

Before t, only ordinary A gaps are allowed; after t all A gaps are allowed, so this bounds the entire first-special class without assumptions on nesting or imports. For 0<delta<1, the last product is <=exp(delta)(n/t)^delta by the harmonic sum-integral bound. Sum over S,t (each history has exactly one first-special marker). Each t occurs in binom(n-2,r-1) schedules and sum_{t=1}^{n-1}(n/t)^delta<=n/(1-delta), by monotone integral comparison. For r>=1 this proves the explicit uniform bound

    Q_r(n) <= exp(delta)/[delta(1-delta)] * n binom(n-2,r-1)
                         * (H_(n-1)+1/delta)^(r-1).                (2)

In particular with delta=1/2,

    A_r(n) <= [n H_(n-1)]^r/r!
             +4 sqrt(e) n^r (H_(n-1)+2)^(r-1)/(r-1)!.             (3)

Compared to (nL)^r/r!, this is at most exp(r/L)+4 sqrt(e)(r/L)exp(3r/L) using H_(n-1)<=L+1. Thus for r=o(L) the upper bound has relative error O(r/L), and the exceptional histories Q have relative mass O(r/L) on the same reference scale, with absolute implied constants. The matching lower bound throughout r=o(L) is now established in [the latent-return convolution theorem](latent-return-agent7.md).

A19 [separated complete interval proof](separated-excursions-agent19.md), sections 2--3, gives the lower bound (nL)^r/r! - O_r(n^r(1+L)^(r-1)) for every fixed r. For transparency, the complete intervals have aggregate W_n=n log n+O(n), per-start weight D_n<=1+H_n, length-weighted Q_n=O(n^2). The ordered intersecting-pair mass is <=2D_nQ_n, and the loss among r-tuples, divided by r!, is <=binom(r,2)2D_nQ_n W_n^(r-2)/r!, which is O_r(n^r(1+L)^(r-1)). For r=1 no intersection loss. All disjoint complete intervals are actual distinct histories, even allowing the boundary A intervals. Combined with (3), this resolves the sharper remainder explicitly left open in A41's section 5:

    a_{r+1}(n)/(n-1)! = (n log n)^r/r! + O_r(n^r(1+log n)^(r-1))
                       for every fixed integer r>=1.               (4)

For r=0 it is exactly one. This includes all nested passive-import and unfinished histories. Their total mass outside the separated complete subclass is O_r(n^r(1+L)^(r-1)), by subtracting that lower bound from (3). Nonprimitive histories alone satisfy (2). In the previously established uniform leading-asymptotic range r=o(L/log L), the reservation lower bound of A41 gives relative lower loss O(r log(r L)/L), while (3) improves the relative upper error to O(r/L); the fixed-r two-sided error uses A19's stronger fixed-r interval bound rather than the reservation bound. This is a new sharp-order error bound, not a second-order coefficient expansion.

## 2. Exact beta-regularized first-return transform

Use [general-excursion-agent7.md](general-excursion-agent7.md), with the target-vector formula already proved by A19 in [separated-excursions-agent19.md](separated-excursions-agent19.md#5-arbitrary-initial-vector-exact-complete-and-terminal-tail-formulas). Its fixed-state asymptotic and shifted terminal matching comparison are A7's new contributions. Write a nonmountain state w as 0^ell 1^h1 0 ... 1^hz 0 1^f. Here z=m-ell, H=sum h_i=m-f, alpha_i=sum_{j<i} h_j+h_i/2, beta_i=(h_i+1)/2, D_i the height after prefix bin i, D_z=f-1. Let c=H+f/2, W0=R(f+1,H)/(m)_H and W(u) be the normalized first mountain return weight from the preceding proof. In particular

    W(u)=W0 C_h(u)/(2^u (c)_u).

For epsilon>0, define the positive transform

    Z(epsilon)=sum_{u>=0} W(u) (c)_u/(c+epsilon)_u.

Here (x)_u is ordinary rising factorial and R is step-two rising factorial. We prove the exact formula

    Z(epsilon) = B(m,f,epsilon) F_(2 epsilon)(w),
    B = 2^(2 epsilon) Gamma(m) Gamma(c+epsilon) Gamma((f+1)/2+epsilon)
        / [Gamma(c) Gamma((f+1)/2) Gamma(m+2 epsilon)].             (5)

Proof. Let T_i(x)=sum_{u>=0} C_(h_1,...,h_i)(u)/(2^u(x)_u). By the target-vector extension, and positivity allowing Tonelli, sum first over births v targeted to bin i, with U prior births. The inner sum is 2F1(beta_i,alpha_i+U;x+U;1). For x>alpha_i+beta_i it equals Gamma(x+U)Gamma(x-alpha_i-beta_i)/[Gamma(x-beta_i+U)Gamma(x-alpha_i)] by Gauss's beta integral. In detail the ratio (alpha_i+U)_v/(x+U)_v is a beta moment with positive shapes alpha_i+U and x-alpha_i; sum the binomial series (1-t)^(-beta_i) inside the integral and integrate. Thus

    T_i(x)= Gamma(x)Gamma(x-alpha_i-beta_i)
           /[Gamma(x-beta_i)Gamma(x-alpha_i)] * T_(i-1)(x-beta_i).

Iterate from x=c+epsilon; at bin i the effective x is c+epsilon-sum_{l>i} beta_l. The summability gap x-alpha_i-beta_i=epsilon+D_i/2>0 by the Dyck property. The Gamma(x)/Gamma(x-beta_i) factors telescope to Gamma(c+epsilon)/Gamma(ell/2+epsilon), because c-sum beta_i=ell/2. The remaining factors are Gamma(D_i/2+epsilon)/Gamma((D_i+h_i+1)/2+epsilon). For i>1, D_i+h_i=D_(i-1)+1; for i=1, D_1+h_1=ell. Using Gamma(y+1)=y Gamma(y), their product is

    Gamma((f+1)/2+epsilon) / [Gamma((ell+1)/2+epsilon) prod_i(D_i/2+epsilon)].

Multiplying W0, applying the gamma duplication formula in the denominator, and noting

    W0=2^(1-m) sqrt(pi) Gamma(m)/[Gamma(c)Gamma((f+1)/2)],
    F_(2 epsilon)(w)=Gamma(m+2 epsilon)/[Gamma(ell+2 epsilon)prod_i(D_i+2 epsilon)],

proves (5). For a mountain no prefix is present and both sides of (5) equal one by duplication (c=m/2). No interchanges of conditionally convergent series are needed.

For primitive w, epsilon down to zero and monotone convergence yield sum_u W(u)=F_0(w); equivalently A41's normalized harmonic B kernel returns to the mountain almost surely. For r(w)>=1, define

    C(w)=lim_{delta down to 0} delta^r F_delta(w)
        =(m-1)!/prod_{1<=i<m, d_i>0} d_i.

Since B(m,f,epsilon)->1, epsilon^r Z(epsilon)->C(w)/2^r. The earlier theorem establishes W(u)~c_w (log u)^(r-1)/u; comparing the transform with sum u^(-1-epsilon)(log u)^(r-1) gives epsilon^r Z(epsilon)->c_w Gamma(r). To justify this Abelian step, the gamma-ratio estimate (c)_u/(c+epsilon)_u=(Gamma(c+epsilon)/Gamma(c)) u^(-epsilon)(1+O_c(1/u)) is uniform for epsilon in [0,1] by Stirling. Truncate finitely many u, bound the remaining relative error in W(u) by an arbitrary small constant, then use integral comparison on the eventually decreasing summands, with integral from 1 to infinity Gamma(r)/epsilon^r by log substitution. The finite prefix and O(1/u) error vanish after multiplying epsilon^r. Hence the exact constant in the earlier classification is

    B_s(w)/(m)_s ~ [C(w)/(2^r r!)] (log s)^r, r=r(w).               (6)

For r=0, (6) means convergence to F_0(w), including the exact mountain case. This identifies the leading constant from the initial Dyck heights, not just its exponent; it is an identity of fixed-state asymptotics, not uniform in w. Formula (5) is exact for all positive epsilon and all states. Its primitive normalization gives a concrete harmonic probability law of the first-return time, which can be used to analyze interrupted excursions.

## 3. Status

The sharp remainder (4) and closed transform (5)--(6) are analytic author-level results. They depend on the reviewed binary bridge and on A19/A41 analytic proofs; no new priority clearance or original count. The growing sublinear and half-density regimes of universal P47 unimodality still require uniform adjacent-ratio arguments or an explicit effective cutoff. The improved upper bound and exact return law are potential tools toward that frontier.
