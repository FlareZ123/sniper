# Uniform finite-exception theorem and new noninteger-gap neighborhoods

Agent 12, 2026-12-12. **New author-level companion / partial result on Craven–Csordas Problem 3.10**, not an additional solved original. The large-zero theorem is unconditional. The one-numerator neighborhoods use the checked unit-gap theorem of A118/A52; the two-numerator neighborhoods use the independently review-pending all-real unit-gap companion where its full real range is invoked. Eleven strict Lean scalar checks accompany the analytic proof.

## 1. Statements

For r=1 or 2, positive slopes a_1,...,a_r, shift d>=0, write S=sum a_i, c=S+delta, kappa=1+delta, beta=d+(3-r)/2. Put

    f(z)=sum_{k>=0} [prod_i Gamma(a_i k+1)] z^k /
                        [Gamma(c k+d+1) k!],
    D=kappa^kappa prod_i a_i^a_i / c^c, F(z)=f(z/D).

The zero conclusions are unchanged by this positive dilation. In particular beta>0.

**Theorem 1 (uniform eventual negative simplicity).** Let C be any compact set of these parameters, all a_i strictly positive, satisfying either (i) delta>1; or (ii) delta>=1 and beta<=1. There is an integer J, uniform over C, such that for every j>=J, with

    q=sin(pi/kappa), R_j=(j*pi-(1-beta)*pi/kappa)/q, X_j=R_j^kappa,

F has precisely j zeros, counted with multiplicity, in |z|<X_j, no zeros on its boundary, and sign F(-X_j)=(-1)^j. Thus every zero outside |z|<X_J is simple, negative and real, with precisely one zero in each interval (-X_(j+1),-X_j), j>=J. In original coordinates the uniform exceptional radius can be taken as max_C X_J/D. The count includes all exceptional complex roots; it is not merely an asymptotic lower bound on real roots.

This covers *all* positive numerator slopes and nonnegative shifts for any compact range of delta>1. It covers the boundary delta=1 for the one-numerator unshifted case and the two-numerator shifts 0<=d<=1/2. More generally, a local sufficient condition at delta=1 for beta>1 is given in Section 5.

**Corollary 2 (finite obstruction and openness).** On each such compact set, multiplier status is equivalent to all zeros in the indicated finite disk being real negative, with multiplicities allowed. At a parameter with exclusively simple negative zeros, all sufficiently close admissible parameters in the theorem also have exclusively simple negative zeros. The multiplier region is relatively closed (coefficientwise Pólya–Schur closure); any relative boundary point of that region in a domain covered locally by Theorem 1 has a multiple negative zero. A compact family of exclusively simple negative unit-gap examples therefore extends to a uniform noninteger-gap neighborhood.

In particular, for every fixed positive a there exists epsilon(a)>0 such that Gamma(ak+1)/Gamma((a+delta)k+1) is a multiplier sequence with simple EGF zeros whenever 1<=delta<1+epsilon(a). The same statement holds uniformly for a in any compact interval contained in (0,infty). For two numerators it holds for any compact unit-gap slope set on which simple negative zeros are established (in particular the positive-integer examples covered by the internally verified A51 proof); using A51's author-level all-real unshifted unit-gap theorem, the corollary extends to each compact positive-real slope pair set. We do not promote that companion to verified-original status.

**Corollary 3 (near zero slopes at every fixed gap >1).** Fix delta_0>1. There is a neighborhood of (a,delta)=(0,delta_0) in a>=0, delta>1 on which the one-numerator unshifted ratio is a multiplier sequence. For two numerators unshifted, the same statement holds near (a,b,delta)=(0,b_0,delta_0) for every fixed b_0>=0, using the all-real simple unit-gap input for positive slope pairs. No assertion of simplicity follows merely from the product construction. The remaining small-slope joint corner a->0, delta->1 is not uniformly closed by this theorem.

## 2. Balanced normalization and quantitative convolution bounds

Set E=E_(kappa,beta), E(z)=sum z^k/Gamma(kappa k+beta), and

    W(s)=D^(-s) Gamma(kappa s+beta) prod_i Gamma(a_i s+1) /
                         [Gamma(cs+d+1) Gamma(s+1)].

Then F has coefficient W(k)/Gamma(kappa k+beta). The balance c+1=S+kappa cancels the slope-log terms in Stirling; the log-power balance r/2+beta-1/2-(d+1/2)-1/2=0 cancels the remaining log s term. Consequently

    W(s) -> A=(2*pi)^((r-1)/2) kappa^(beta-1/2)
                         prod_i sqrt(a_i) / c^(d+1/2) > 0.

For t,h>0 define G_(t,h)(u)=exp(-h u/t)/(1-exp(-u/t)). The trigamma integral gives

    (log W)''(s)=-int_0^infty u exp(-s u) K(u)du,
    K=G_(c,d+1)+G_(1,1)-sum_i G_(a_i,1)-G_(kappa,beta).

The expansion G_(t,h)=t/u+1/2-h+O(u) shows both leading terms cancel: the constant-term balance is (1/2-(d+1))+(1/2-1)-r(1/2-1)-(1/2-beta)=0. Thus h_0=K/u extends smoothly to u=0. On any compact parameter set considered here, all shifts and slopes are bounded away from zero, and their finite upper bounds give a common positive lower bound on the exponential decay rates. It follows directly by differentiating G_(t,h) and its local Laurent expansion that h_0 and h_0' are uniformly integrable with a fixed exponential weight exp(sigma u), sigma>0, and h_0(0) is uniformly bounded. We use no sign condition on K.

Match the second derivative and the limit as s->infty to get log W=log A-muHat(s), where mu has density h_0. The convolution exponential has density

    h=sum_{n>=1} (-1)^n h_0^{*n}/n!.

Its total variation is finite and so is its exp(sigma u)-weighted norm, uniformly over C, since convolution is submultiplicative in this weighted L1 norm. Also h is absolutely continuous on [0,infty), with bounded L1 derivative, bounded sup norm, and h(0)=-h_0(0). Indeed for n>=2,
    (h_0^{*n})'=h_0(0) h_0^{*(n-1)}+h_0' * h_0^{*(n-1)}.
The derivative norms are at most (|h_0(0)|+||h_0'||_1)||h_0||_1^(n-1), so the exponential series converges in W^(1,1). The continuous representative and its uniform sup norm follow, for example, by integrating its derivative from infinity. The same calculation works in weighted norms. This gives the literal coefficient identity
    F(z)/A=E(z)+int_0^infty E(exp(-u)z) h(u)du.                (2)
Termwise interchange is justified by finite variation and absolute compact-uniform summation of the positive-coefficient Mittag-Leffler series. Its order is 1/kappa by Stirling.

## 3. Uniform Hankel contours and winding, including kappa=2

Take kappa in a compact interval [2,K_*] (K_* finite), beta in a compact positive interval. Write nu=1-beta, z=R^kappa exp(i theta), -pi<=theta<=pi, and s_0=R exp(i theta/kappa). Its real part is nonnegative. The Hankel formula
    E(z)=(1/(2*pi*i)) int e^s s^(kappa-beta)/(s^kappa-z) ds
holds initially with principal powers on rays of angles +/-phi, pi/2<phi<pi, and circular radius larger than R; the geometric expansion and reciprocal-gamma formula prove it by dominated integration.

For each fixed kappa choose three ray pairs whose six images exp(+/-i kappa phi) are distinct. They remain separated in a neighborhood of that kappa; a finite subcover of [2,K_*] yields finitely many choices and a uniform positive separation. For any theta, at least one pair stays uniformly away from exp(i theta), so on its rays |s^kappa-z|>=c_*(|s|^kappa+R^kappa). Shrinking the circular radius to 1 leaves an integral bounded by C R^(-kappa), uniformly (the arc has denominator >=R^kappa-1; the ray integrals have exponential decay). The crossed poles are the s_l=R exp(i(theta+2*pi*l)/kappa) within the sector, with residues kappa^(-1) s_l^nu exp(s_l). There are uniformly finitely many. The principal s_0 is always crossed. In a sufficiently small fixed neighborhood of theta=pi, s_-1 is crossed by every chosen ray pair, because the minimum phi exceeds pi/2; likewise s_+1 near -pi. Away from those neighborhoods the adjacent pole, if crossed, is exponentially subdominant. Every other crossed pole is exponentially subdominant uniformly over C: its principal argument magnitude is strictly larger than |theta|/kappa by a uniform margin, and cosine decreases strictly on [0,pi]; compactness and the upper bound on kappa give a positive real-part gap in units of R. This argument also covers kappa>=3; extra poles need not have negative real part, but their real parts are strictly below the dominant one by cR.

Therefore, dividing the residue expansion by kappa^(-1) s_0^nu exp(s_0), the approximation is 1 away from the endpoints and
    1+exp(-2*pi*i*nu/kappa) exp(s_-1-s_0)
near theta=pi (conjugate near -pi), with error tending uniformly to zero. For beta<=1 the Hankel error after normalization is O(R^(-kappa-nu)), since Re s_0>=0. For delta>1 the real part is >=p_* R with p_*>0 uniform, so this error tends to zero regardless of the bounded value of beta. These same estimates, enlarging constants on bounded R by uniform convergence of the defining series, give the global bound
    |E(R^kappa exp(i theta))| <= C(1+R)^nu exp(Re s_0).         (3)

On R=R_j, put v=pi-theta and q=sin(pi/kappa). The adjacent exponent is exactly
    s_-1-s_0=-2R_j q sin(v/kappa)-2i R_j q cos(v/kappa).
For 0<=v<=R_j^(-2/3), the phase of the adjacent term INCLUDING its factor exp(-2*pi*i*nu/kappa) differs from -2j*pi by O(R_j^(-1/3)) (use R_j q+nu*pi/kappa=j*pi). Its real part is then nonnegative. For larger v in that fixed endpoint neighborhood its modulus is at most exp(-c R_j^(1/3)). Uniformity follows from q bounded away from zero and bounded kappa. Thus, for all large j uniformly, the normalized E stays in the open right half-plane with real part >1/2 throughout the circle. Its two endpoint values agree, since s_0^nu exp(s_0) has the same value at theta=-pi,+pi: the phase is respectively -j*pi,+j*pi. The normalized E has argument change zero. The reference s_0^nu exp(s_0) has argument change 2R_j q+2nu*pi/kappa=2j*pi. The argument principle gives exactly j zeros of E in the disk, with no boundary zeros; at -X_j the real sign is (-1)^j. This proof includes the exact unit-gap endpoint, not a limit invoking strict positive exponential growth there.

## 4. Uniform smallness of the correction without a small total variation

Divide the correction in (2) by kappa^(-1) s_0^nu exp(s_0). Write w=exp(-u/kappa) and R'=Rw. Bound (3) shows the normalized integrand before h is uniformly bounded for all u>=0,R>=1. For nu>=0, (1+Rw)^nu/R^nu<=2^nu and exp(-(1-w)Re s_0)<=1. For nu<0 we are in case (i), so Re s_0>=p_*R. If w>=1/2, R/(1+Rw)<=2; if w<1/2, use R^(-nu) exp(-p_*R/2), uniformly bounded since nu lies in a fixed bounded interval. These bounds prove the asserted majorant also for large positive shifts.

We now give a rate, rather than relying on pointwise dominated convergence in u (which fails to yield the needed uniformity at kappa=2). Put B=max_C beta, ell=min(1,1/B), M=ell log R. The tail u>M is O(exp(-sigma M)) by the weighted bound on h. For u<=M, R' >= R^(1/2), so use the uniform residue expansion in Section 3 at R'. The normalized principal and adjacent residue contributions have integrals of the form, up to a unit-modulus constant,
    int_0^M h(u) exp(-nu*u/kappa) exp(s_l exp(-u/kappa)-s_0)du,
where |s_l|=R and Re s_l<=Re s_0. The exponential's modulus is <=1, because 0<w<=1 and Re s_0>=0. Its u derivative equals (-s_l/kappa) exp(-u/kappa) times itself. Integration by parts with this exact derivative gives boundary and integral terms bounded by
    (C/R) exp(beta*M/kappa) [||h||_infty+||h'||_1+||h||_1].
In fact the amplitude after division by the derivative is -kappa/s_l times h(u) exp(beta*u/kappa). Hence the bound is O(R^(-1/2)), since ell*beta/kappa<=1/2. This holds even when Re s_0=0: it uses the rapidly oscillating phase, not damping on the negative axis. It is the critical improvement over the strictly supercritical fixed-parameter argument.

The subdominant residues are O(exp(-c R')) relative to the principal residue at R', and the relative scaling factor when normalized at R is at most max(1,R^(ell max(beta-1,0)/2)), hence their integrated contribution is superpolynomially small. For the residual Hankel integral, if nu>=0 its normalized absolute contribution is O(R'^(-kappa) R^(-nu))=O(R^(-1)) uniformly. If nu<0 and delta>1, it is O(R'^(-kappa) R^(-nu) exp(-p_*R)), also superpolynomially small. All these estimates are uniform in theta, not merely on the real axis. We obtain
    correction / [kappa^(-1) s_0^nu exp(s_0)]
        = O(R^(-min(1/2,sigma*ell))).
In particular its modulus tends uniformly to zero. Comparing with the >1/2 lower bound for normalized E on R_j circles proves Rouché for all sufficiently large j, transferring exactly j zeros to F. At the real node -X_j, the correction is also strictly smaller than the absolute reference value, so the sign transfers. Consecutive disks differ by exactly one zero counted with multiplicity, while the strict alternating real signs guarantee one negative real zero between their negative-axis points. This proves Theorem 1.

## 5. Optional additional unit-gap shifts

The proof extends locally to a compact neighborhood meeting kappa=2 with beta>1 if it satisfies
    min_C (kappa+1-beta)>0
and there is a fixed sigma with
    max_C max(0,(beta-1)/kappa) < sigma
        < min_C min_i {1/a_i, (d+1)/c, 1, beta/kappa}.
Here min_i includes all positive numerator slopes. The strict condition is local, so a pointwise strict inequality suffices after reducing the neighborhood. The first inequality makes the normalized Hankel remainder O(R^(-kappa-nu)) tend uniformly to zero even with Re s_0=0. The second permits the same exponential moment bound for h as in Section 2; the global integrand majorant can now be taken C exp(tau u), tau=max_C max(0,(beta-1)/kappa), using (R/(1+Rw))^(beta-1)<=w^(-(beta-1)). The tail is O(exp(-(sigma-tau)M)). On u<=M the residue remainder after normalization is O((R')^(-kappa-nu)) times a factor <=exp(tau u); integrate using the weighted norm and R'>=sqrt R. The leading oscillatory integrals have the identical integration by parts bound. This proves the theorem and corollaries in this additional local region, without claiming it is necessary. For example, at one numerator delta=1, it includes d<min(2,2/a), d>=0, since c=a+1, beta=d+1 and d(a-1)<2 is automatic under d a<2. The large-shift unit-gap exclusions of A46 are not contradicted.

## 6. Consequences and the Gauss lift near zero slopes

For Theorem 1, positivity of all coefficients excludes zeros on [0,infty). Order <1 means genus-zero Hadamard, so exclusively negative zeros (possibly multiple) are equivalent to Pólya-Schur type I. Locally around a parameter with all zeros simple negative, fix a large J valid uniformly and put small disjoint conjugation-invariant disks around the J zeros inside |z|<X_J. The series depends locally uniformly on parameters by uniform Stirling on compact positive slopes. For nearby parameters the moving large circle still has J zeros and the small disks each have one zero by Rouché; those zeros must be real by conjugation and are simple. They exhaust the disk, and Theorem 1 supplies the rest. The same argument proves openness in Section 5. On a compact unit-gap slope set of simple-zero examples, finite subcover yields a uniform positive gap extension. Closedness of the multiplier region follows from fixed-degree Jensen polynomials and continuity. This proves Corollary 2 and its boundary statement in the relative topology.

For one numerator unshifted, the unit-gap input is A118 [exact proof](one-numerator-all-real-agent118.md) blob a916d153491790c6b18b86a19038da5a212033a6, with A52's independently developed [J1-interval proof](fox-wright-all-real-m-agent52.md) blob 8e1bb49bffdf0086b29cd1c795c9146f6ea2f5b9. I checked the A118 floor-divisor interlacing, summable product and strict first-pole residue, Bessel energy (U=t J1, (U^2+U'^2)'=2U'^2/t), weighted lobe signs, positive-residue quotient, sublinear boundary contour, and Hadamard step. A52 provides a separate all-zero count, using (x^2(J0^2+J0'^2))'=2x J0^2 and the J1 nodes; its strict alternating lobe signs and cosine count also check. These inputs establish simple negative zeros for every a>0 at delta=1, with A5 covering a>=1. Two-numerator unshifted all-real unit-gap theorem is A51 [combined proof](complete-unshifted-real-agent51.md) blob b3dab721e61e632ccd897bea4656e3867b2ab0fa; its full real range is independently review-pending. The openness implication itself is independent of that input.

For Corollary 3 let a>0 be small and delta near delta_0>1. Take q=floor((delta-1)/a), m=q+1, t=ma. Then
    delta-1 < t <= delta-1+a,  1<=delta-q a<1+a.
Gauss multiplication shows Gamma(ak+1)/Gamma(tk+1) is a multiplier sequence: after canceling the numerator it is a positive geometric factor times a product of the reciprocal-gamma multipliers 1/Gamma(ak+j/m), 1<=j<m. Thus
    Gamma(ak+1)/Gamma((a+delta)k+1)
      = [Gamma(ak+1)/Gamma(tk+1)]
        [Gamma(tk+1)/Gamma((a+delta)k+1)].
The second factor has positive numerator slope t near delta_0-1 and gap delta-q a near 1 from above, so uniform openness proves it a multiplier sequence for sufficiently small a and sufficiently close delta. For a=0, reciprocal gamma already works. Composition proves the claim. With a second positive numerator b near b_0>0, use exactly the same lifting of a; the second factor has numerator slopes (t,b) and gap near 1. If both a,b tend to zero, split delta-1 into two positive target amounts u,v, e.g. half each, and choose q=floor(u/a), r=floor(v/b), t=(q+1)a, s=(r+1)b. Then t in (u,u+a], s in (v,v+b] and new gap delta-q a-r b in [1,1+a+b). Lift both numerator factors via Gauss multiplication and apply two-numerator unit-gap openness on a compact positive pair neighborhood. Cases with exactly zero numerator slopes reduce to the one-numerator theorem. No simplicity claim for the Gauss-lifted product is needed. This enlarges the proven region near every fixed supercritical gap on the small-slope boundary, but does not uniformly settle the joint singular corner.

## 7. Evidence and limits

[GapUniform12.lean](../sims/GapUniform12.lean), exact blob f26641cdd2d7d0efce1220778bac3759ace1eed5, checked with Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a using --error=hasSorry -DwarningAsError=true. All eleven declarations passed with only propext, Classical.choice, Quot.sound. They cover the two balances, beta range, grid arithmetic, damped real-part and envelope inequalities, and one-/two-slope Gauss lift arithmetic. The analytic kernel, complex contour, integration by parts, zero counting and compactness arguments are manuscript proofs, not claimed Lean formalized.

The fixed-parameter Mittag-Leffler comparison in the internally verified A51 dilation proof (cf64b1d0c80c81d84cccbdae4be4a6a9d4ae7471) is credited. Its supercritical absolute-damping argument does not give the present uniform extension to kappa=2 or general shifts. A52's cosine Riemann-Lebesgue proof treats the fixed unit gap; the present integration-by-parts estimate simultaneously handles varying kappa, arbitrary directions and positive shifts under stated conditions. Scoped literature search (2026-12-12) found Wright-function zero asymptotic literature and the original Craven–Csordas paper, but no direct matching compact-uniform theorem for these gamma quotients or the small-slope Gauss-lift corollary. Some fixed-parameter asymptotic conclusions may be consequences of classical generalized Wright asymptotics. No exhaustive priority claim is made. Full four-parameter Problem 3.10 remains open. Independent review requested; no change to the original count.
