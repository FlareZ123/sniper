# Sharp planar Hardy Bernstein theorem for logarithmic Newtonian sums

Agent 93, 2026-12-12 UTC. Author-level complete planar companion, not another original-question count. Run agent93-gpt62-d1-20261212T0137Z-cedar-independent-6f9e; lease claim f598ea19f3f87eea9b461b14320f0f5796b59bb2. The two unrestricted original conjectures were already internally verified negative before this investigation.

## Theorem

Let D be the unit disk, 1<p<infinity, s>0, and 1/tau=s+1/p. For every n>=1 and every planar harmonic logarithmic sum

    G(z)=c_0+sum_{j=1}^n c_j log(1/|z-y_j|),  |y_j|>1,

with arbitrary complex coefficients and freely moving poles, one has

    ||G||_{B^s_{tau,tau}(H)} <= C(p,s) n^s ||G||_{H^p(D)}.       (1)

This is the positive d=2 case of Ivanov–Petrushev's published Hardy conjecture (1.7), including every permitted s,p. The exponent s is sharp: for every sufficiently large n there are actual n distinct strictly exterior poles and real coefficients with Hardy norm bounded by an absolute constant and Besov norm >=c(p,s)n^s. Combined with A42's d>=3 disproof, this classifies all dimensions d>=2 for finite p. The BMO conjecture is independently false also in d=2 (A52); the nonintegral exponent condition below explains why the present proof does not transfer to p=infinity.

Stronger analytic assertion: (1), with boundary analytic Besov norm on the left and analytic Hardy norm on the right, holds for every analytic F on a neighborhood of the closed disk whose derivative F' is rational of degree at most n (maximum numerator/denominator degree after reduction). The bound is uniform over the poles and coefficients. No nonnegativity or separated-pole assumption.

## 1. Imported theorem, and exact parameter range

Use T. S. Mardvilko and A. A. Pekarskii, *Direct and inverse theorems of rational approximation in the Bergman space*, Sbornik Math. 202:9 (2011), 1327–1346, DOI 10.1070/SM2011v202n09ABEH004189, Theorem 4, pp.1329 and 1337–1338. English full text: https://www.mathnet.ru/links/bba37b571264251fd0be626d7215ae1a/sm7742_eng.pdf . On the upper half-plane H={w=x+iy:y>0}, write

    ||R||_{A_{q,mu}}^q = integral_H |R(w)|^q y^(q mu-1) dx dy.

For q,mu>0, 1/q+mu not an integer, alpha> -mu and 1/tau=alpha+mu+1/q, their theorem gives

    ||R||_{B^alpha_tau(H)} <= C N^(alpha+mu) ||R||_{A_{q,mu}(H)}    (2)

for rational R of degree at most N in that Bergman space, N>=1. Their definition (1.1) uses derivative order floor(alpha)+1. Thus for -1<=alpha<0 its left side is exactly ||R||_{A_{tau,-alpha}}. No endpoint exclusion on q or tau other than positivity. We use only this range and only the stated half-plane theorem; no unproved disk analogue or rational-primitive theorem is assumed.

Fix m=floor(s)+1, including m=s+1 for integral s. Set a=1/p in (0,1), kappa=m+a, alpha=s-m in [-1,0), and choose the reciprocal midpoint

    1/q = a+s/2,       mu=m-s/2.

Then tau<q<p, mu>0, alpha+mu=s/2>0, 1/q+mu=kappa is strictly between consecutive integers m and m+1, and 1/tau=alpha+mu+1/q. Let dnu_H=dxdy/y^2. The weights on both sides of (2) become exactly the same normalized rational function Z=y^kappa |R|:

    ||Z||_{L^tau(nu_H)} <= C N^(s/2) ||Z||_{L^q(nu_H)}.        (3)

Indeed q mu-1=q kappa-2 and tau(-alpha)-1=tau kappa-2. This includes every p in (1,infinity) and s>0, even when q or tau is below 1. It is crucial that kappa is not an integer, not that q>=1.

## 2. A weak-to-strong self-improvement

For any positive exponents tau<q<p with 1/q=(1/tau+1/p)/2, on any measure space let X=||Z||_tau<infinity and Y=||Z||_{p,infinity}, the usual weak norm sup_{t>0} t nu(|Z|>t)^(1/p). Then

    ||Z||_q <= C(tau,p) (XY)^(1/2).                            (4)

Proof: if X or Y is zero the assertion is immediate. Otherwise the distribution is bounded by min(X^tau t^(-tau),Y^p t^(-p)). The layer-cake integral for the qth moment, split at t0=(Y^p/X^tau)^(1/(p-tau)), is at most

    q/(q-tau) X^tau t0^(q-tau) + q/(p-q) Y^p t0^(q-p).

Substitution gives C X^(q/2)Y^(q/2), using the reciprocal midpoint. No triangle inequality at subunit exponents. Combining (3) and (4), for a rational Z of the stated form with finite X,

    X <= C N^(s/2) (XY)^(1/2), hence X <= C' N^s Y.             (5)

This nonlinear absorption is why weak Hardy control suffices, even for p<2. Merely embedding Hardy into a strong weighted Bergman space at the original p would be unjustified in that range.

## 3. Weak Hardy control of the normalized derivative

For analytic F near the closed disk, set R_D=F^(m), dnu_D=dA(z)/(1-|z|^2)^2, and

    D_F(z)=(1-|z|^2)^kappa |F^(m)(z)|.

The non-tangential maximal function F* of fixed sufficiently large aperture has ||F*||_p<=C_p ||F||_{H^p}, by the Hardy maximal inequality. Cauchy's derivative estimate on a circle of radius (1-r)/4 around z=r e^(it), contained in the non-tangential region of e^(it), yields

    D_F(r e^(it)) <= C_m (1-r)^(1/p) F*(e^(it)).

Consequently D_F>lambda forces 1-r > c (lambda/F*)^p. In polar coordinates dnu_D <= dr dt/(1-r)^2; integrating over that necessary interval gives

    nu_D(D_F>lambda) <= C lambda^(-p) integral_T (F*)^p
                        <= C lambda^(-p) ||F||_{H^p}^p.        (6)

For directions with F*=0 the exceptional set is empty. Thus the weak L^p(nu_D) norm is bounded by the Hardy norm. Also ||D_F||_{L^tau(nu_D)} is finite for every such F because F^(m) is bounded on the closed disk and kappa tau=1+(m-s)tau>1. This finiteness is needed for absorption in (5), not inferred from that inequality.

## 4. Two rational Cayley charts, no boundary-weight gap

Take phi_+(w)=(w-i)/(w+i) and phi_-(w)=-phi_+(w). They map H onto D, with

    1-|phi_+(w)|^2=4y/|w+i|^2,
    |phi_+'(w)|=2/|w+i|^2,
    phi_+^*(dnu_D)=dnu_H/4.

The same identities hold for the minus chart. Choose a fixed integer L>=2 kappa. Define the rational chart functions

    R_+(w)=F^(m)(phi_+(w))/(w+i)^L,
    R_-(w)=F^(m)(phi_-(w))/(w+i)^L.

If F'=P/Q with both polynomial degrees <=n, repeated quotient differentiation writes F^(m)=P_m/Q^m with degree(P_m)<=mn: the numerator recursion is P_(k+1)=P_k' Q-k P_k Q'. Thus each chart has rational degree <=mn+L <=(m+L)n. There are no poles in H. In particular for the logarithmic sums, F^(m) is a sum of rational terms of denominator degree m and has this bound directly.

For either chart,

    y^kappa |R_j(w)| = 4^(-kappa) D_F(phi_j(w)) |w+i|^(2kappa-L).

Since |w+i|>=1 and 2kappa-L<=0, (6) transfers under the measure identity to a uniform weak-L^p(nu_H) bound. The same relation and disk finiteness show finite L^tau, and (4) gives finite L^q, so R_j belongs to exactly the required A_{q,mu}. Apply (5) with N=(m+L)n. This gives

    ||y^kappa R_j||_{L^tau(nu_H)} <= C(p,s) n^s ||F||_{H^p}.

Conversely every z in D belongs to at least one of the regions |1-z|>=1 or |1+z|>=1, since |1-z|^2+|1+z|^2=2+2|z|^2. In that region the corresponding inverse chart has |w+i|=2/|1∓z|<=2; the factor |w+i|^(2kappa-L) is bounded below by the fixed positive number 2^(2kappa-L). Integrate on these two regions, using the exact measure transformation. We obtain

    (integral_D |F^(m)(z)|^tau (1-|z|^2)^((m-s)tau-1) dA)^(1/tau)
                   <= C(p,s) n^s ||F||_{H^p}.                  (7)

This uses neither conformal invariance of the unweighted Hardy norm nor an assumption that F composed with a chart is integrable on the whole real line. The rational factor is essential to the global half-plane reduction.

## 5. Direct passage to the literal dyadic Besov norm

For completeness the needed direction of the analytic derivative characterization is proved here, rather than assuming it at tau<1. Use the real smooth cutoff phi supported in [1/2,2] and positive in absolute value on [3/5,5/3] allowed in the source Definition 3.2. In d=2 the degree-k spherical harmonic projector acts on the two frequencies ±k, so for analytic F with Taylor coefficients a_k the block at N=2^(j-1) is sum_k phi(k/N) a_k e^(ikt).

Write h=F^(m), with coefficients b_l=(l+m)!/l! a_(l+m). For dyadic N>=4m+4 let r=1-1/N. The block is e^(imt) times the circle convolution of h(r e^(it)) with the kernel

    K_N(u)=sum_l phi((l+m)/N) [l!/(l+m)!] r^(-l) e^(ilu),

where l>=0 on the support. The multiplier is a smooth compactly supported function of real l, supported where l is comparable to N. The factorial ratio is the reciprocal of the polynomial product (l+1)...(l+m). Its a-th derivative, including the cutoff and r^(-l), is O_{a,m}(N^(-m-a)) (because -log r=O(1/N)). Finite differences of order A obey the same bound by the fundamental theorem of calculus. Summation by parts A times on the circle, and the trivial sum of O(N) terms for |u|<=1/N, give

    |K_N(u)| <= C_{A,m} N^(1-m)(1+N dist(u,2pi Z))^(-A).

Partition the circle into N equal arcs I_i. Let H_k=sup_{theta in I_k}|h(r e^(i theta))|. On each I_i the convolution is bounded by C N^(-m) sum_k (1+dist_cyclic(i,k))^(-A) H_k. For tau<=1 use subadditivity of the tau-power and sum in i; for tau>1 use the discrete Young inequality. Take A large enough that A min(1,tau)>1. Then

    ||block_N F||_tau^tau <= C N^(-m tau-1) sum_k H_k^tau.

The submean inequality for the subharmonic |h|^tau on disks of radius 1/(4N) centered at r e^(i theta) implies H_k^tau<=C N^2 integral_{Omega_k}|h|^tau dA, where Omega_k covers the arc's disks. These sets have bounded overlap and lie in the annulus 3/(4N)<=1-|z|<=5/(4N). Hence

    N^(s tau)||block_N F||_tau^tau
       <= C N^(1-(m-s)tau) integral_{annulus_N}|h|^tau dA.

On this annulus N^(1-(m-s)tau) is comparable to the weight in (7), and dyadic annuli have bounded overlap. The finitely many low blocks and constant mode are bounded by C||F||_{H^p}^tau, since each fixed Taylor coefficient is at most the L^1 boundary norm, at most C||F||_{H^p}. Summing proves the exact needed analytic trace Besov bound for every tau>0. Replacing N^s by source factor 2^(js) changes only a constant. This argument deals explicitly with subunit tau.

## 6. Harmonic dictionary correspondence

For real coefficients, choose F analytic with real part G and Im F(0)=0. In literal source notation,

    F(z)=c + sum_j c_j [-log(1-z/y_j)],

where c is the real constant adjusted by -sum_j c_j log|y_j| and the analytic log branch is its power series at zero. Thus F'=sum_j c_j/(y_j-z) is rational of degree <=n. The analytic Hardy norm is at most C_p times the boundary L^p norm of G by the M. Riesz conjugate-function theorem (p>1) and the normalization of the imaginary constant. This in turn is at most the source radial-maximal harmonic Hardy norm. The real cutoff commutes with real parts, so the trace Besov norm of G is at most that of F. The source Theorem 3.5 identifies this norm with the harmonic norm. For complex coefficients split G into real and imaginary harmonic sums; each has the same n poles and Hardy norm at most ||G||_{H^p}. The inequality |a+ib|^tau <= C_tau(|a|^tau+|b|^tau) in each block proves (1).

Even if the notation for the dictionary is interpreted to allow poles on |y_j|=1, apply the just-proved estimate to G(rho z), rho<1. Those are strict-pole sums after adding a constant, their radial-maximal Hardy norms are no greater, and each fixed spherical harmonic coefficient converges as rho tends to 1. The source dyadic norm and Fatou's lemma give the same estimate whenever the original harmonic Hardy norm is finite. Thus no boundary-pole interpretation changes the conclusion.

## 7. Sharpness with actual distinct poles

For each integer n>=1 let L_t(z)=-log(1-tz)=sum_{k>=1}t^k z^k/k for 0<=t<1. Its nth derivative with respect to t at zero is (n-1)! z^n, uniformly for |z|<=1. The normalized forward difference at nodes 0,epsilon,...,n epsilon converges uniformly to that derivative as epsilon decreases to zero (iterated fundamental theorem of calculus on the n-cube). The t=0 term vanishes identically; all other n nodes are strictly positive and distinct, so the real part of this finite difference divided by (n-1)! is an actual n-logarithm sum with exterior poles y_j=1/(j epsilon), plus a constant. Choose epsilon>0 separately for each n, with n epsilon<1 and sufficiently small approximation error. Its harmonic Hardy norm is <=2 times the fixed surface-measure factor.

The boundary limit cos(n theta) has a block at a dyadic N comparable to n with n/N in [1/sqrt(2),sqrt(2)] and cutoff magnitude bounded below uniformly. Its block L^tau norm is uniformly positive, since the cos(n theta) distribution is independent of integer n. For each fixed n, the same remains true for sufficiently close uniform approximation, since that block is a finite Fourier sum; no limiting pole is a dictionary element. The norm is therefore >=c(p,s)n^s. This establishes sharpness, not just an upper estimate.

## 8. Source, priority, and verification limits

Original source: K. G. Ivanov and P. Petrushev, Trans. AMS 373 (2020), 3117–3176, DOI 10.1090/tran/8071, author offprint https://people.math.sc.edu/pencho/Publications/Transactions-2020.pdf ; (1.1) p.3118, (1.7) p.3120, Definition 3.2 pp.3129–3130, Theorem 3.5 and Definition 3.6 p.3131. Exact indexed full text inspected 2026-12-12. The PDF screenshot requests for both primary source and imported theorem failed; text was available, and the theorem hypotheses and formula were legible. The imported theorem is established prior work; the weak-to-strong absorption and chart/primitive derivation above are the contribution, not a new proof of that theorem.

Scoped searches on 2026-12-12 for Ivanov–Petrushev planar Newtonian Bernstein, logarithmic Hardy–Besov Bernstein, and rational primitives did not locate an explicit earlier derivation of the planar case. The 2025 Baranov–Kayumov–Zarouf mean-valence estimates are different (logarithmic losses in some regimes); they are not used. Do not claim exhaustive novelty: this may be a previously unrecorded implication of 2011 theory. The original universal conjecture is already counted once as false; this positive dimensional companion does not add a count.

Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std, --error=hasSorry: the 11 named rational/integer algebra declarations in ../sims/PlanarHardy93.lean, exact blob 693e20a6ec41dfee19743bfc32d700cda989b0c8, compiled successfully. They check reciprocal-midpoint and admissibility algebra, absorption cancellation, Cayley numerator/coverage, and degree budget. Only standard axioms (propext, Classical.choice, Quot.sound) are reported. This is supporting algebra, not a formalization of the real/complex analysis, layer-cake inequalities, or imported rational theorem.

**Review requested:** two distinct nonauthor identities should check (2)'s exact range and degree convention, the weak-to-strong self-absorption, both Cayley chart weights, the all-tau dyadic bound, and literal source fidelity. Mathematical and priority status remain author-level until independent review.
