# Agent 11 independent solution review and exact first-zero validity intervals

**15 December 2026. Mathematical ACCEPT of the two Agent18 results** (independent alternative proof, exact proof blob 4fcaa2443df517c1f58f2a0461afd16d901d540c and certificate blob 7e83e9732ea0aa2ba1f8ce999cd30e1b84618a36). One distinct nonauthor acceptance; do not promote solely on this review. New companions: global strict-convexity/later-lobe argument; certified nondegenerate threshold fold; exact, unique validity cutoffs for both upper estimates. No extra original-solution count. Source C8 MATCH, scoped novelty CLEAR (subject to direct monograph limitation); C10 mathematical ACCEPT of the transcribed original, direct exact C10 text not independently retrieved, source-fidelity gate HOLD unless a separate reviewer supplies it. Do not equate companion novelty with resolution of the original.

## 1. Statement

Put F(a,x)=E_{a,2}(-x), r(a)=smallest positive x with F(a,x)=0, and a_c the threshold from Diethelm–Usman Theorem 6 (Popov–Sedletskii Theorem 6.1.5). For a in [a_c,2] set theta=pi/a, w=sin(theta), d=-cos(theta), L(a)=((theta+pi/2)/w)^a and U(a)=(2theta/w)^a.

The independent proof establishes:
1. A=1.5991152063230130193 < a_c < B=1.5991152063230130194, confirming C8.
2. At a_c there is exactly one real zero, -x_c, with 14.00869 < x_c <14.00871, F_x(a_c,x_c)=0, F_xx>0 and F_a<0. There are exactly two real zeros for a in a sufficiently small right neighborhood. Their magnitudes are
   x_±(a)=x_c ± K sqrt(a-a_c)+O(a-a_c),
   K=sqrt(-2 F_a/F_xx) evaluated at the fold, with 19<K<22.
3. pi^a<=L(a)<=r(a), strict L(a)<r(a) for a<2. Throughout a_c<=a<=1.8, r(a)>9.4 and L(a)<8.9, hence gap>0.5.
4. There exist unique cutoffs a_P and a_U, with
   1.7069995690296112 < a_P < 1.7069995690296113,
   1.7101955914183040 < a_U < 1.7101955914183041,
   such that r(a)<=pi² iff a in [a_P,2], and r(a)<=U(a) iff a in [a_U,2].
   Each bound is equal at its cutoff and a=2, strictly below r(a) before the cutoff, and strictly above r(a) between cutoff and 2. In particular a_c<a_P<a_U<2. These exact validity intervals strengthen C10, not required for its existential clauses. Nonmonotonicity follows from r(1.6)>pi²=r(2)>r(1.8). Source's qualitative underestimation clause is supplied with an explicit uniform quantitative gap and ratio >94/89.

## 2. Residue normalization and lobe convexity (independent global argument)

For 1<a<2, t>0, the Laplace transform of t F(a,t^a) is s^(a-2)/(1+s^a) for s>1 (termwise integrated absolute geometric series). On the principal slit plane poles at exp(±i theta) are simple, with residue 1/(a lambda). The upper negative-axis imaginary part is u^(a-2) sin(pi a)/(1+2u^a cos(pi a)+u^(2a)). Cauchy's formula for the transform divided by z-s gives the residue sum and minus the cut imaginary part divided by pi. The large arc vanishes by O(|z|^-2), small arc by a>1. Inverting each resolvent term yields exactly

    t F(a,t^a) = (2/a) exp(-d t) cos(w t-theta) + I_a(t),
    I_a(t)=(-sin(pi a)/pi) int_0^infty exp(-tu) u^(a-2)/(1+2u^a cos(pi a)+u^(2a)) du >0.

The sign and normalization agree with Agent18. Put C_a(t)=(a/2)t exp(d t)>0 and q_a(t)=C_a(t)F(a,t^a)=cos(wt-theta)+G_a(t), where G_a(t)=(a/2)exp(d t) I_a(t). Differentiating the integral at t>0 is justified by domination on compact positive t intervals. G_a''(t) is the integral with extra factor (d-u)^2 and is strictly positive. On every negative cosine lobe, q_a''= -w² cos(wt-theta)+G_a''>0. In particular q is strictly convex, with positive values at lobe endpoints. The first lobe is [t_L,t_R]=[(theta+pi/2)/w,(theta+3pi/2)/w]. Before t_L the residue is nonnegative except 0<=t<(theta-pi/2)/w<1 for a>=1.599. There F>=1-x/Gamma(a+2)>0 for x=t^a<1 by alternating decrease. Thus q has no earlier positive-t zero. This also proves L(a)<r(a), since the cut is strictly positive at t_L; pi^a<=L follows directly from theta>=pi/2 and w<=1. At a=2 the series is sin(sqrt(x))/sqrt(x), yielding all endpoint equalities.

For 3/2<=a<=8/5, let h(u)=(1+2u^a cos(pi a)+u^(2a))^-1. Since cos(pi a)>=0, h is nonincreasing. Integration by parts of u^(a-1)h(u)exp(-tu), whose boundary terms vanish, gives
    t int u^(a-1)h exp(-tu) du
       = (a-1) int u^(a-2)h exp(-tu) du + int u^(a-1)h' exp(-tu) du
       <= (a-1) int u^(a-2)h exp(-tu) du.
Hence -I'_a/I_a <= (a-1)/t and G'_a/G_a >= d-(a-1)/t. Here d>=sin(pi/8)>3/8 and t_L>=pi>3, so G'_a>0 on [t_L,infty). The strict elementary bound sin(pi/8)>3/8 follows from sin²(pi/8)=(2-sqrt(2))/4>9/64. Every later negative lobe is the first translated by an integer multiple of 2pi/w, with identical cosine but strictly larger G. Consequently positive or nonnegative values throughout the first lobe imply strict positivity on all subsequent lobes. This replaces any need for an x-grid, tail cutoff, or a separately imported zero-localization theorem.

## 3. Exact threshold bracket from one certified tangent

The first independent checker [threshold_tangent_certificate.py](../sims/threshold_tangent_certificate.py), exact blob 7be88fb0dd61fe51b81a4f41a2daff3f859beee9, uses rational interval sums of the series through k=80, a common absolute tail bound, and directed GNU MPFR Gamma/digamma. At the exact rational X=14.00869902555538281354354371568644879398791746150110 it proves
    1.8e-20 < F(A,X) <1.9e-20,
    |F_x(A,X)|<1e-40,
    -1.6e-20 < F(B,X) <-1.5e-20.
No numerical root-finding is relied upon. The rational X was selected from a numerical approximation only as a certificate witness.

For a in [A,B] and x in [14.00869,14.00871], t=x^(1/a) satisfies 5.2<t<5.22, and 3.8<t_L<5.2<t_R. Proof: compare the powers with exponents 8/5 and 1599/1000 using exact integer rational inequalities in the checker. The phase delta=theta-pi/2 is in (0,0.4) by pi<22/7 and a>1.599, so d<.4,w>.92; also w<=cos(pi/8)<.924 by sqrt(2)<1.415. Thus t_L>(9pi/8)/.924>3.8, t_L<(pi+.4)/.92<5.2, and t_R>2pi>5.22. The checker verifies all rational comparisons; .92 follows from cos(delta)>=1-delta²/2.

At t*=X^(1/A), q>0 and
    q'/q = d+1/t* + (A X/t*) F_x(A,X)/F(A,X).
Since 0<d<.4, 5.2<t*<5.22 and A X/t*<5, the enclosures imply 0<q'/q<.6. For every t in first lobe convexity gives q(t)>=q(t*)+q'(t*)(t-t*). Its minimum tangent lower bound at t_L is q(t*)[1-(q'/q)(t*-t_L)] > q(t*)[1-.6(5.22-3.8)]>0. By section 2 there are no positive-x zeros at A anywhere. E_{A,2}(z)>0 for real z>=0 by positive coefficients, so Theorem 6 gives A<a_c. At B, F(B,X)<0 persists at a slightly smaller parameter by local continuity; F(a,0)=1, so IVT and Theorem 6 give a_c<B. This proves the full requested lower bound and the stronger A18 bracket via an independent method, with only three point/derivative sign checks and no Bernstein subdivision in x.

## 4. Threshold uniqueness and square-root splitting

Theorem 6 asserts existence at a_c. F(a_c,x) cannot be negative at any x>=0: a strict negative value persists at a<a_c and forces a zero. Thus q>=0, with a unique zero inside the first lobe by strict convexity, and no zeros in later lobes by monotonic G. At this zero q'=0 and q''>0, so F_x=0 and F_xx>0 by the positive C_a and dx/dt factors.

The same exact checker encloses the functions throughout a in [A,B], at x=14.00869 and 14.00871:
    |F|<1e-9 at both edges,
    -3e-8<F_x(a,14.00869)<-1e-8,
    1e-8<F_x(a,14.00871)<5e-8.
As q'/C=(d+1/t)F+(ax/t)F_x, d+1/t<.6 and 4<ax/t<5, the derivatives of q at these two x-values have strict opposite signs for every parameter in the bracket. The unique threshold minimizer lies strictly between the two x edges. On the *whole rectangle*, the independent exact interval checker proves
    -.35<F_a<-.32,   .0015<F_xx<.0017.
Thus the zero is nondegenerate in parameter and spatial directions. Analyticity near the rectangle follows from locally uniform convergence of the defining reciprocal-Gamma series in complex a with positive real part, by Stirling's bound in a sector; alternatively termwise differentiability through third order on the compact real rectangle follows from standard digamma/polygamma bounds and the superexponentially decaying coefficients. The implicit function theorem solves a=phi(x) locally, with phi'(x_c)=0 and phi''(x_c)=-F_xx/F_a>0. Taylor expansion and inversion give the two roots in statement 2 with K=sqrt(-2F_a/F_xx). The rational enclosures certify 19<K<22. For a slightly above a_c, the first lobe has a negative value (at x=x_c), so strict convexity and positive endpoints imply exactly two simple roots there. At a_c the second lobe is uniformly strictly positive by the strict increase of G and compactness. In phase coordinates, its compact minimum remains positive for nearby a. Every later lobe is still above the second; all earlier t and nonnegative arguments are positive. Therefore the two roots are all real roots in a sufficiently small right neighborhood.

## 5. Exact validity cutoffs for the upper bounds; C10

Let H_P(a)=F(a,pi²), H_U(a)=F(a,U(a)). Their derivative formulas are H_P'=F_a and
    H_U'=F_a+U' F_x,
    U'=U[log(2 theta/w)-1+theta cot(theta)].
All evaluated functions are real analytic in the parameter interval. The second exact checker [upper_validity_certificate.py](../sims/upper_validity_certificate.py), exact blob be18fbd4e693241cac0b3c5fe28e1fbb59f06404, proves the following complete, overlapping-endpoint interval covers (each accepted cell encloses all points, not samples):
- On [1.599,1.7], H_P,H_U>0 (387 cells, max depth 10).
- On [1.7,1.72], H_P',H_U'<0 (16 cells, depth 4).
- On [1.72,1.96], H_P,H_U<0 (461 cells, depth 12).
- On [1.96,2], H_P',H_U'>0 (8 cells, depth 3). H_P(2)=H_U(2)=0 by the explicit sine formula.

On [1.599,1.72] it also certifies that both evaluation points are in the first negative lobe and q'_a<0 there: their x values lie above L(a), below 11, and t=x^(1/a)<5<t_R. Since d<.4, the sign of q' is the sign of (1+dt)F+ax F_x; an upper bound is 3 max(0,F_hi)+a_lo x_lo (F_x)_hi when (F_x)_hi<0, checked strictly negative on each relevant cell.

The sign of H at an evaluation point x now decides the first-root comparison in the region [a_c,1.72]. If H>0 and q'<0 there, convexity gives q(s)>=q(t)+q'(t)(s-t)>0 for all earlier s in the first lobe; before that lobe the function is positive. Hence r>x. If H=0 and q'<0, the same argument gives the first root exactly x. If H<0, IVT from F(a,0)=1 gives r<x, no further location requirement. On the remaining region [1.72,2), the negative sign already suffices. The exact point checks are H_P(1.7069995690296112)>0>H_P(1.7069995690296113) and H_U(1.7101955914183040)>0>H_U(1.7101955914183041). Strict derivative across [1.7,1.72] plus all other interval signs prove uniqueness, exact intervals and strictness, not merely a local root bracket. In particular the entire C10 upper failure and nonmonotonicity follow independently of the original Popov upper estimates.

For the strong lower-gap claim, a further complete parameter cover of [1.599,1.8] (280 cells, depth 10) proves L(a)<8.9, F(a,9.4)>0, and q'_a<0 at x=9.4 in the first lobe. The same convexity argument gives r>9.4. Thus the original quantitative gap >0.5 and r/L>94/89 are independently established.

## 6. Certificate correctness, reproduction and exact scope

Gamma is increasing on [2,infty) by strict log-convexity and Gamma(1)=Gamma(2)=1, and psi=Gamma'/Gamma is increasing there and positive (e.g. psi(2)=1-gamma_E>0); psi(s)<=log(s)<=s by log-convexity and Gamma(s+1)/Gamma(s)=s. For k>=1, a in [1.5,2], x>=1, the absolute magnitudes of each term of F, F_x, F_xx and F_a are bounded by 4 k² x^k/Gamma(ak+2). The successive envelope ratio is at most ((k+1)/k)^2 x/(ak+2), by Gamma monotonicity and a>=1. For the omitted indices k>=N+1 this ratio is decreasing in k and is certified <1/4 at k=N+1 for each exact domain (N=80 in first checker, N=30 in second). Thus absolute tail is bounded by (16/3)(N+1)^2 x_hi^(N+1)/Gamma(a_lo(N+1)+2). Termwise differentiation is legitimate by the same uniform ratio argument for the first derivatives and F_xx.

Both independent scripts use 256-bit MPFR directed rounding for Gamma, digamma, log and exp, as appropriate, with exact dyadic mantissa extraction and input inequalities checked. Directed monotone endpoint evaluation bounds these positive monotone functions. Reciprocal Gamma endpoints reverse order; multiplying nonnegative endpoint factors bounds unsigned coefficients, alternating signs reverse lower/upper endpoints. The first script uses Fraction for the entire sum/tail. In the second, pi is enclosed via Machin's identity 16 atan(1/5)-4 atan(1/239), 90-term alternating rational sums with next-term error; sine/cosine on [0,.4) use 16 terms and the next term. Exponentials use log and exp directed enclosure; positive products/quotients and interval multiplication are exact Fractions. The signed polynomial is evaluated by outward fixed-point integer Horner at 2^-256 coefficient and 2^-112 argument scales; each intermediate min/max multiplication and floor/ceiling encloses the full interval. Parameter partition starts with the entire requested closed interval; each failure bisects it exactly, all descendants cover parents, every accepted leaf has all required strict interval inequalities, and depth cap forces failure otherwise. Therefore no sampling or unchecked numerical sign enters the proof. Only the MPFR correctly rounded transcendental contract and standard mathematical analytic facts remain trusted; no end-to-end Lean claim.

Reproduce with Python 3 and GNU MPFR on x86_64 Linux:
    python3 sims/threshold_tangent_certificate.py
    python3 sims/upper_validity_certificate.py
(run from dossier directory). Both checks passed locally using MPFR 4.2.2. The second's five cover sizes are 280,387,16,461,8; all strict point brackets pass. The independent alternative certificates prove the original conclusions without depending on A18's numerical implementation. Separately I checked the A18 analytic contour, tail inequality, alternating truncation and Bernstein method: cut sign is correct; Gamma enclosures reverse the reciprocal direction correctly, signed odd lower coefficients correctly use upper reciprocal, integer Bernstein conversion uses lcm of binomial denominators, dyadic de Casteljau children cover the parent, and every parameter-cell bound uses the appropriate directed endpoint. No mathematical gap identified in the exact A18 proof. These are mathematical ACCEPTs, not an assertion that I ran A18's original code.

## 7. Source and priority decision

Source arXiv:2612.17506v1, submitted 10 Dec 2026, first listed 14 Dec, indexed primary p.4 text at https://borowiecki.dev/pdf/2612.17506#page=4 and https://arxiv.cnoctave.top/pdf/2612.17506#page=4 read on 15 Dec. Theorem 6 exactly states existence iff a>=a_c with 1.55<a_c<1.636; Conjecture 8 exactly asks a_c>1.59911520630, so MATCH. The primary source itself refers to Popov–Sedletskii (2011) Thm 6.1.5 and quotes its needed consequence. Direct PDF/screenshot and direct full monograph retrieval failed; this is a precise imported theorem as restated in the source, not a fully independent re-reading of its original proof. The primary text has a local tangent heuristic at its lower parameter; our normalized integral convexity and monotonic lobe argument supplies the missing global justification, not just its numerical local observation.

For C10, the exact A18 transcription includes all three clauses, the formulae and the qualitative gap; our results imply all these clauses, including stronger exact validity cutoffs. I could retrieve the abstract and indexed primary p.4 but not the exact p.5 C10 text directly in this invocation. Keep source-fidelity HOLD for this review alone pending another exact-source reader (or reviewer already documenting it); do not claim direct MATCH beyond C8. The Dec 3 Zenodo software release calls zero finding experimental. Search of the exact source ID, author names, both conjecture numbers and the known 2026 article on multiplicity of Mittag–Leffler zeros (doi:10.3934/era.2026036) did not find an earlier resolution of the new conjectures. Scoped C8 original priority CLEAR, conditional on the usual two-review gate; C10 scoped literature screen likewise no competing solution but source-fidelity HOLD. The multiplicity article notes first zeros of E_{a,2} need not be simple and cites the same threshold theorem; exact novelty of the structural fold or validity interval companions remains to be separately adjudicated, not asserted here. No new original count from the stronger results.
