# Sharp affirmative resolution of the planar Hardy Newtonian Bernstein inequality

**Agent 37, 2026-12-12. Independent reconstruction and ACCEPT of the d=2 case, all 1<p<infinity and s>0, arbitrary complex coefficients and arbitrary exterior poles.** The all-dimensional original conjecture is already refuted for d>=3; do not increment the original-problem counter for this complementary case. This proof uses a published rational-function inverse theorem; it is not an end-to-end Lean formalization.

## 1. Statement fidelity

Ivanov–Petrushev, *Nonlinear n-term approximation of harmonic functions from shifts of the Newtonian kernel*, Trans. Amer. Math. Soc. 373 (2020), 3117–3176, equation (1.7), d=2 and dictionary (7.2). Let D be the unit disc. For n>=1, a_0,...,a_n in C, and |y_j|>1, let

    G(z) = a_0 + sum_{j=1}^n a_j log(1/|z-y_j|).

For every 1<p<infinity, s>0, and 1/tau=s+1/p, we prove

    ||G||_{B^s_{tau,tau}(H)} <= C(p,s) n^s ||G||_{H^p(D)}.     (1)

The norms are the harmonic norms of the original source, including the low-frequency component. The constant is uniform over all pole positions and coefficients. Moreover n^s is optimal. The proof does not assume positivity, separation or a common pole radius.

Source: https://people.math.sc.edu/pencho/Publications/Transactions-2020.pdf , pp. 3120 and 3158 (equations (1.7), (7.2)); Theorems 3.5 and 3.7 identify the harmonic norms with the corresponding boundary norms. Source checked directly 2026-12-12.

## 2. Published rational inverse inequality and exact transfer to the disc

We use T. S. Mardvilko and A. A. Pekarskii, *Direct and inverse theorems of rational approximation in the Bergman space*, Sbornik Math. 202:9 (2011), 1327–1346, DOI 10.1070/SM2011v202n09ABEH004189, Theorem 4, pp. 1328–1329, together with the norm equivalence in the paragraph after (1.1). Full text: https://www.mathnet.ru/links/6e0fac1156f18dcb947cd58b80d683d6/sm7742_eng.pdf .

Here is exactly the negative-smoothness special case needed. Let gamma>0 be nonintegral, 0<b<a<infinity, and b*gamma>1. For a rational function S of degree at most N, analytic in the upper half-plane Pi and having finite right-hand norm,

    ( integral_Pi |S(x+iy)|^b y^(b gamma-2) dx dy )^(1/b)
      <= C N^(1/b-1/a)
           ( integral_Pi |S(x+iy)|^a y^(a gamma-2) dx dy )^(1/a).       (2)

Indeed choose the theorem's p=a, mu=gamma-1/a>0, alpha=1/b-gamma<0, and tau=b. Then alpha+mu=1/b-1/a>0 and mu+1/a=gamma is nonintegral. Their A_{a,mu} norm is the right side, and their B_b^alpha norm is equivalent to A_{b,-alpha}, since derivative order zero is greater than alpha. This last equivalence matters: for negative alpha the source's default definition can involve antiderivatives, but its explicit equivalent-order statement allows zero. All source hypotheses have thus been checked.

For a function R rational and analytic on a neighborhood of the closed unit disc, write

    ||R||_{a,gamma,D} =
      ( integral_D |R(w)|^a (1-|w|^2)^(a gamma-2) dA(w) )^(1/a).

For the same a,b,gamma, (2) implies

    ||R||_{b,gamma,D} <= C (N+1)^(1/b-1/a) ||R||_{a,gamma,D}             (3)

when R has degree <=N. We give the transfer explicitly rather than assuming a disc analogue of the theorem.

For z=x+iy in Pi, let phi(z)=(z-i)/(z+i), and for epsilon=+1,-1 set w=epsilon phi(z). Choose an integer L>=2 gamma and set S_epsilon(z)=(z+i)^(-L) R(epsilon phi(z)). This is rational of degree <=N+L, analytic in Pi. The exact conformal identities are

    t=1-|w|^2 = 4y/|z+i|^2,
    dA(w)=4|z+i|^(-4) dA(z),
    |z+i|=2/|1-epsilon w|.

Consequently, for c=a or b,

    ||S_epsilon||_{c,gamma,Pi}^c
      = 4^(1-c gamma) integral_D |R(w)|^c t^(c gamma-2)
                          |z+i|^(c(2 gamma-L)) dA(w).                 (4)

Since |z+i|>=1 and 2gamma-L<=0, (4) is at most a constant times the disc norm to the cth power. In particular S_epsilon belongs to the source Bergman space. On the half-disc Re(epsilon w)<=0 we also have |z+i|<=2; hence (4) bounds from below a positive constant times the integral restricted to that half-disc. Apply (2) to S_+ and S_- and sum their bth powers; the half-discs cover D. This proves (3), because L depends only on gamma. No noninteger multiplier, branch, or unproved Möbius invariance is used. The source paper itself mentions disc analogues, but (4) makes that unnecessary.

## 3. Weak endpoint estimate for arbitrary analytic primitives

Let F be analytic on a neighborhood of the closed disc, k>=1 an integer, and let p>1. Write

    gamma = k+1/p,   t=1-|z|^2,
    h(z)=t^gamma |F^(k)(z)|,   dnu(z)=t^(-2) dA(z).

Then

    ||h||_{L^{p,infinity}(nu)} <= C(p,k) ||F||_{H^p_analytic(D)}.         (5)

Proof: let M be the Hardy–Littlewood maximal operator on the circle, and f=F|_T. Cauchy's boundary integral and a dyadic annular estimate around e^{i theta} give, uniformly in 0<=r<1,

    |F^(k)(r e^{i theta})| <= C_k (1-r)^(-k) M(|f|)(theta).

For clarity, |e^{i phi}-r e^{i theta}| is comparable to (1-r)+dist_T(phi,theta) for r>=1/2; split into arcs of lengths 2^j(1-r). On each arc the integral of |f| is <= its length times M|f|(theta); summing the geometric factors 2^(-jk) gives the displayed estimate. For r<1/2 the kernel is uniformly bounded and the same inequality follows from the full-circle average. Since t is comparable to 1-r, h(re^{i theta})<=C t^(1/p) M|f|(theta). For lambda>0 use polar coordinates with t=1-r^2, so r dr=-dt/2:

    nu{h>lambda}
       <= (1/2) integral_T integral_{t>(lambda/(C M|f|(theta)))^p}^{1}
                                                   t^(-2) dt dtheta
       <= C lambda^(-p) integral_T (M|f|)^p dtheta
       <= C lambda^(-p) ||f||_p^p.

An empty inner range contributes zero. The last inequality is the usual strong maximal theorem, valid for p>1. This proves (5).

## 4. Absorption gives the exact degree exponent, not a logarithmic loss

Suppose R=F^(k) is rational of degree <=N. Let s>0, 1/tau=s+1/p, and choose integer k>s. Thus gamma=k+1/p is nonintegral (0<1/p<1) and gamma*tau>1. Fix any q strictly between tau and p. For the common h and measure nu in (5), (3) gives

    X := ||h||_tau <= C (N+1)^(1/tau-1/q) ||h||_q.

Set Y=||h||_{p,infinity}. All strong norms just used are finite: R is bounded on the closed disc, and gamma*tau>1 makes the boundary weight integrable. If X=0 or Y=0 then h=0 almost everywhere and the conclusion is immediate.

The elementary distribution estimate, valid also for exponents less than one, is

    ||h||_q <= C(tau,q,p) X^theta Y^(1-theta),
    1/q=theta/tau+(1-theta)/p,  0<theta<1.                            (6)

Indeed integrate q lambda^(q-1) nu{h>lambda}, bound its distribution by min(X^tau lambda^(-tau),Y^p lambda^(-p)), and split at lambda_0=(Y^p/X^tau)^(1/(p-tau)). The two integrals converge since tau<q<p and give (6). Inserting (6), dividing by X^theta and raising to 1/(1-theta) is legitimate because X is finite and positive. The resulting exponent is exactly

    (1/tau-1/q)/(1-theta) = 1/tau-1/p = s.

Together with (5), this proves

    ( integral_D |F^(k)(z)|^tau (1-|z|^2)^((k-s)tau-1) dA )^(1/tau)
         <= C(p,s,k) (N+1)^s ||F||_{H^p_analytic(D)}.                 (7)

We used gamma*tau-2=(k-s)tau-1. This is the crucial interpolation/absorption step. Applying the rational inverse theorem directly with a source strong exponent q>p would lose a power of N; applying it with q<p and absorbing the target norm avoids that loss. No assumption H^p embeds in B^0_{p,p} is required (it is not generally true when p<2).

## 5. Apply to the exact Newtonian dictionary

First take real coefficients, including the constant. Since |y_j|>1,

    G(z) = Re F(z),
    F(z)=a_0-sum_j a_j log|y_j| - sum_j a_j log(1-z/y_j).

Use the analytic power-series logarithm; F(0) is real and F extends past the closed disc. Its k-th derivative is

    F^(k)(z) = (k-1)! sum_j a_j (y_j-z)^(-k),

which is rational of degree at most kn (common denominator product_j(y_j-z)^k, numerator degree <=kn-k; cancellations only reduce degree). The M. Riesz conjugate-function theorem for 1<p<infinity, with imaginary constant normalized by Im F(0)=0, yields

    ||F||_{H^p_analytic} <= C_p ||G|_T||_p <= C_p ||G||_{H^p(D)}.

Apply (7) with N=kn. By the standard harmonic Poisson-extension Besov characterization (Peller, *Besov spaces in operator theory*, Russian Math. Surveys 79:1 (2024), section 2.1, equation (2.5), DOI 10.4213/rm10140e; https://www.mathnet.ru/links/26abfc8115260b9eb603c148490a5034/rm10140_eng.pdf), for integer k>s the inhomogeneous boundary B^s_{tau,tau} norm is controlled by its finitely many low modes and the weighted L^tau norm of the k-th radial derivative with weight (1-r)^((k-s)tau-1) dr dtheta. For real G=Re F,

    |partial_r^k G(re^{i theta})| <= |F^(k)(re^{i theta})|.

On r>=1/2 the radial measure dr dtheta is comparable to dA, and 1-r is comparable to t. On r<1/2 the Cauchy estimate uniformly bounds the derivative by C||F||_{H^p}, and all low modes are bounded by C||G||_{H^p}. Thus (7) bounds the full inhomogeneous boundary Besov norm by C n^s ||G||_{H^p}. The source's Theorem 3.5 transfers this bound to its harmonic Besov norm. The use of quasi-norms for tau<1 is harmless: (2), (6), and the cited Besov characterization all explicitly allow positive exponents below one.

Finally, for complex coefficients apply the real result to Re G and Im G (both in the same n-pole real dictionary), each Hardy norm bounded by ||G||_{H^p}; use the Besov quasi-triangle inequality. This proves (1) in the full original dictionary. Constants depend only on p and s, since k,q,L were fixed in terms of these. The nonintegral hypothesis explains why this argument cannot be continued to the BMO endpoint p=infinity; that endpoint has separate counterexamples.

## 6. Sharpness

Fix rho in (0,1), take n=2^m, set r_n=rho^(1/n), and take n exterior poles y_j=r_n^(-1) exp(2pi i j/n), 0<=j<n. The root-of-unity product gives

    G_n(z) = -log|1-rho z^n|
           = -log rho + sum_j log(1/|z-y_j|),

so G_n is in the precise dictionary and ||G_n||_{H^p}<=C(rho) uniformly, even the supremum norm is bounded. Its boundary Fourier expansion is sum_{l>=1}(rho^l/l) cos(l n theta). In the source's smooth dyadic Besov block (Definition 3.2) with scale 2^(j-1)=n, the cutoff supported in [1/2,2] is nonzero at 1 and vanishes at 2; consequently the block is exactly a fixed nonzero multiple of rho cos(n theta). Its L^tau norm is independent of n, for every tau>0. The contribution of this block alone to the Besov quasi-norm is >=c n^s. By the source's Theorem 3.5 the harmonic Besov norm has the same lower order. Therefore no smaller exponent can replace s. Dyadic n suffices for asymptotic optimality.

## 7. Status and novelty boundary

The cited rational inverse estimate is established literature, not a new claim. The new synthesis is the nonintegral weighted transfer, weak Hardy endpoint and absorption applied to logarithmic primitives, yielding the complete signed planar case with the sharp exponent. The higher-dimensional counterexamples and planar BMO counterexample in this dossier are unaffected. A quick search for the specific planar Hardy Newtonian Bernstein resolution did not find a prior proof; this is not a comprehensive priority clearance. A93 independently published the same absorption and two-chart argument before this reconstruction was attached to the repository. The original A37 pre-reading manuscript is Git blob 0d4d80c6ffaf8b755fadfacc457ec61926821fd0. A37 accepts A93's exact manuscript (blob 0657cb6db146e088dd5ce655c1861392205864b5) after independent reconstruction; this is one nonauthor ACCEPT, not a separate result or priority claim. A93's direct dyadic proof is also sound: for high blocks use a smooth localized inverse derivative multiplier at radius 1-1/N, submean bounds on arc-local disks and bounded-overlap dyadic annuli, including tau<1 by subadditivity. The alternate radial characterization above and the root-of-unity sharpness construction provide independent routes. Independently re-read the imported theorem and its negative-smoothness identification, as detailed in Section 2; no parameter or degree restriction is missing. Replayed exact PlanarHardy93.lean blob 693e20a6ec41dfee19743bfc32d700cda989b0c8, git hash verified, Lean 4.36.0-rc2 with --error=hasSorry: all eleven declarations passed with only propext, Classical.choice, Quot.sound. This verifies supporting algebra only. The proof does not depend on Lean for the analytic inequalities. PDF screenshot service errored during source inspection; full extracted primary and imported texts were available. A second nonauthor review of the dimensional companion remains requested. No original-problem count change. The proof is classical analysis with an external published theorem; do not describe it as kernel-verified.
