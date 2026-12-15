# Chaudhary–Diethelm–Hashemishahraki (2024): first-zero conjectures

**Status: prior rediscovery of the original C1–C3 conjunctions; new exact companion theorems remain author-level.** A24/A69 independent disproofs of C2 are sound, but exact external prior resolution has been confirmed. No new original-problem count. The logarithmic leading coefficients in C1 and C3 are corrected; the approximate-symbol wording is not treated as an exact numerical proposition. Related threshold and bifurcation facts are not counted again.

## Primary source, precise statements and prior scope

R. Chaudhary, K. Diethelm and S. Hashemishahraki, "On the separation of solutions to fractional differential equations of order alpha in (1,2)", Applied Numerical Mathematics 203 (2024), 84–96, DOI [10.1016/j.apnum.2024.05.020](https://doi.org/10.1016/j.apnum.2024.05.020), [arXiv:2401.14771v3](https://arxiv.org/abs/2401.14771v3), §§3.1–3.3, preprint pp.15–17. Source checked 2026-12-15 from full PDF text and published text. Image screenshot tool failed; the extracted equations and journal text agree. Let
`F_beta(a,t)=E_{a,beta}(-t^a)`, and `Z_beta(a)=min{t>0:F_beta(a,t)=0}`; when beta=a write Z_a. Time t is NOT the magnitude x=t^a of the negative argument.

The three originals assert:
- C1: F_a(a,t)>0 for 0<=t<=2.93785; as a approaches 1 from above, Z_a=(c log(a-1)+d)(1+o(1)) with c≈−.81,d≈2.25; as a approaches 2 from below, Z_a=pi+c(2-a)+o(2-a), c≈−.81.
- C2: threshold a0 in (1.59911,1.59912), positivity below and first-zero existence above including threshold; near 2, **Z_2=pi+(2-a)+o(2-a)**; near threshold square-root form with approximate t_c=5.21066, exponent .5, coefficient −4.8; strict decrease throughout [a0,2]. The journal orders positivity as (a), existence and properties as (b); preprint reverses the outer labels. The exact endpoint coefficient is journal C2(b)(i), preprint C2(a)(i).
- C3: F_1(a,t)>0 for 0<=t<=1.559; as a approaches 1 from above Z_1=(c log(a-1)+d)(1+o(1)) with c≈−.275,d≈17.54; near 2, Z_1=pi/2+c(2-a)+o(2-a), c≈−.12.

The approximate constants in C1/C3 have no specified tolerances, so the exact mathematical task is to determine the coefficients and correct the fit; the multiplicative o(1) formulation cannot identify d at all. The C2 endpoint coefficient is exactly 1 and has no such ambiguity.

Prior: Gorenflo–Mainardi (1997 lecture notes, reissued arXiv:0805.3823, §3.5, (3.35)–(3.36); 2019 chapter DOI 10.1515/9783110571707-003, (2.17)–(2.18)) already give an approximate first-order balance leading to Z_1~log(2/(a-1)). Thus the leading coefficient −1 for beta=1 was anticipated, and should not be claimed as novel. Their nonuniform fixed-a tail heuristic cannot determine the log-log term or additive constant; the resonance analysis below supplies a uniform rigorous proof including both beta=1 and beta=a. Hanneken et al. (2013) already numerically locate a0; the sharp rigorous bracket and x-domain bifurcation come from the related [Diethelm–Usman dossier](../diethelm-usman-mittag-leffler-threshold/README.md), author Agent18 and independent A69 review. Eloe–Li (2025) address first zeros of E_{a,a}(-x), including normalized monotonicity, not this exact time-domain positivity/asymptotic package; their related results must be credited. Searches for the exact CDH source, first-zero endpoint slope 1.041685..., and logarithmic corrections did not reveal a complete prior proof of the corrected package. Prior resolution is established for the three original conjunctions by the exact earlier TeX manuscripts below; the newly proved uniform/global companion claims have separate scope. Code search and portfolio index on 2026-12-15 showed no prior CDH dossier. The 2024 threshold subclaim overlaps C8, but the C2 exact slope is a distinct original assertion, and neither threshold nor constituent clauses should be double-counted.

## Corrected theorem

For epsilon=a-1 and L=log(1/epsilon), as epsilon decreases to zero,

`Z_1(a)=L+log L+o(1)`,  `Z_a(a)=L+2 log L+o(1)`.

In particular the exact leading coefficient c is −1 for both, not the numerical values −.275 and −.81. The additive constant in the sharpened expansion is zero; the omitted divergent log-log term explains why a finite affine-log fit is misleading.

The two uniform positivity bounds in C1(a) and C3(a) hold. For beta=1 and beta=a, each first positive zero is simple and analytic in a on (1,2], with one-sided analytic extension at 2. At 2, the slopes in the source convention Z_beta(a)=t0+c_beta(2-a)+o(2-a) have certified intervals

| beta | t0 | strict slope bracket |
|---|---|---|
| a | pi | (−0.8102512403461, −0.8102512403460) |
| 1 | pi/2 | (−0.1292915552370, −0.1292915552369) |
| 2 | pi | (1.0416858116364, 1.0416858116365) |

The last row decisively **disproves C2 as printed**. Its remaining assertions hold, with corrected threshold t_c in (5.2106879798,5.2106879799), exactly exponent 1/2, and prefactor −K, K in (4.78807704,4.78807706). Strict decrease of Z_2 on [a0,2] is proved below (unlike the negative-argument magnitude r=Z_2^a, which is not monotone).

## 1. Pole-cut identity and first-lobe concavity

Put theta=pi/a, C=−cos theta>0, s=sin theta>0, D(u)=1+2u^a cos(pi a)+u^(2a). For beta in {1,a,2}, define Y_beta(t)=t^(beta−1)F_beta(a,t). Integrating the series absolutely against e^(−zt) for z>1 gives transform z^(a−beta)/(1+z^a). The principal-branch simple poles exp(±i theta) have residues exp(±i(1−beta)theta)/a. The keyhole Cauchy formula and Laplace inversion give

`Y_beta(t)=(2/a)e^(−Ct) cos(st+(1−beta)theta) + cut_beta(t).`

For beta=1 and beta=a, cut_beta(t)=−integral e^(−tu) k_beta(u) du, with
`k_beta=(-sin(pi a)/pi) u^nu/D(u)>0`, nu=a−1 (beta=1) and nu=a (beta=a).
For beta=2 the cut is positive, with density (−sin(pi a)/pi) u^(a−2)/D(u). These signs follow by taking the upper-cut imaginary part of the transform and multiplying by −1/pi. At small circle radius R→0, the Cauchy contribution is O(R^(1+a−beta)); exponent positive. At large radius the transform decays like R^(−beta). The three cut densities are integrable at 0 and infinity for 1<a<2; Laplace uniqueness gives the displayed formula.

Set G_beta(t)=(a/2)e^(Ct)Y_beta(t). For beta=1 or beta=a, G=cos phi−h with h=(a/2)integral e^((C−u)t) k_beta(u)du>0. For t>0 derivatives exist by dominated exponential tails and h''>0. Hence G''<0 whenever cos phi>=0. For beta=1 the initial phase is zero, G(0)=a/2>0. For beta=a the phase is theta−pi in (−pi/2,0), and G(0)=0 by t^(a−1)F; G(t)>0 near zero by the defining series. At the end of the first positive cosine lobe G<0. Concavity on this first lobe, with continuity at zero, gives a unique strictly downward simple zero there, and no earlier zero. For any T within the lobe, G(T)>0 ensures positivity throughout (0,T], including t=0 by the original E value. At a=2 the formulas reduce to cos t or sin t/t, with simple first zeros. Uniform convergence of the defining series and parameter derivatives on compact a>0,t>0 (Gamma growth via Stirling) and IFT imply analyticity of the first zero on (1,2] since it is simple. No finite-grid assumption.

## 2. Uniform double scaling at a=1

Write a=1+epsilon, p=1 for beta=1 and p=2 for beta=a, so nu=p−1+epsilon. Let L=log(1/epsilon) and, for fixed real b, take t=L+p log L+b. Then t~L, epsilon log t→0, and e^(−t)=epsilon L^(−p)e^(−b). We prove

`Y_beta(t)/(epsilon L^(−p)) -> e^(−b)−1.`

Residue term is 2e^(−t)(1+o(1)): C=1+O(epsilon²), s=O(epsilon), and (1−beta)theta=0 or O(epsilon).

The cut density equals (sin(pi epsilon)/pi) u^(p−1+epsilon) / ((1−u^a)^2+2u^a(1−cos(pi epsilon))). Split the integral into [0,1/2], |u−1|<=delta=L^(−2), and the intervening/exterior ranges.

(i) On [0,1/2], substitute v=tu. The factor (sin(pi epsilon)/(pi epsilon)) t^(−epsilon) tends to 1, denominator tends to 1 for each fixed v, and v^(p−1+epsilon) is dominated by v^(p−1)+v^p (denominator>=1/4). Dominated convergence with the e^(−v) weight proves the contribution is epsilon t^(−p)(Gamma(p)+o(1))=epsilon L^(−p)(1+o(1)).

(ii) The mass within |u−1|<=delta tends to 1. Substitute u=1+epsilon y. For fixed y, epsilon k(1+epsilon y) -> 1/(y²+pi²); the rescaled window expands since delta/epsilon→infinity. On [1/2,3/2] mean value and elementary sine/cosine bounds give k(u)<=M epsilon/((u−1)^2+epsilon²) with fixed M; dominated convergence yields total mass integral over R of 1/(y²+pi²), namely 1. Moreover t delta→0 uniformly within this window, so the weighted contribution is e^(−t)(1+o(1)). **This resonance is the term lost by a nonuniform fixed-a power-tail approximation.**

(iii) On [1/2,1−delta] use k<=M epsilon delta^(−2) and e^(−tu)<=e^(−t/2); this is o(epsilon L^(−p)). On [1+delta,2] the same density bound and e^(−tu)<=e^(−t) give O(epsilon L^4 e^(−t))=o(epsilon L^(−p)). For u>=2, D>=c u^(2a) and k<=M epsilon u^(−a), so the weighted contribution is O(epsilon e^(−2t)/t), negligible. All constants may be chosen uniform for sufficiently small epsilon.

Combining residue minus cut gives the claimed limit. For any fixed b<0, the value is positive eventually; for b>0, negative eventually. Both trial times belong to the initial positive cosine lobe for small epsilon since st=O(epsilon L)→0. By first-lobe concavity, the unique first zero lies strictly between trial times. Let b approach 0 from either side. This proves Z=L+p log L+o(1), with the coefficient −1 and exact next term. It is not merely a large-t asymptotic at fixed a.

## 3. Endpoint derivatives at a=2 and decisive disproof

The defining series is locally differentiable in a,t for a>0,t>0; Stirling gives locally uniform derivative series. Let b0=1 or 2 be beta at a=2 and q=0 for fixed beta or 1 for beta=a. Define t0=pi/2 for beta=1, pi otherwise. At t0,

`F_a(2,t0)=sum_{k>=0} (-1)^k t0^(2k)/(2k+b0−1)! * [k log t0−(k+q) psi(2k+b0)]`.

Here F_a denotes derivative with respect to the order including beta dependence. At a=2, F_t=−1 for beta=1 and −1/pi for beta=2 or beta=a; first zero simple. Uniform positivity on compact subintervals below t0 and local IFT guarantee the branch is the first zero near 2 (also follows from first-lobe argument for beta=1,a and section 5 for beta=2). The implicit derivative gives c_beta=F_a/F_t. At integers psi(n)=psi(2)+H_(n−1)−1, exact rational harmonics plus one digamma enclosure. For k>=20, |k log t0−(k+q)psi(2k+b0)|<=5k² using psi(z)<=log z<z, and the weighted factorial series ratio is at most ((k+1)/k)^2 (22/7)^2/(z(z+1))<1/2. Thus the absolute tail is at most 10*20²*(22/7)^40/40!<1e−20. The independent rational code checks the displayed slope brackets using 40 terms and still smaller tail; the Lean rational interval certificate uses 20 terms plus this coarser 1e−20 tail. Since c_2>1.0416858116364>1, the exact source expansion cannot hold.

## 4. Uniform positive intervals for beta=1 and beta=a

It suffices by section 1 to prove positivity at fixed T=1.559 (beta=1) or T=2.93785 (beta=a), because both times belong to the first positive cosine lobe for every a. For beta=1, sT<=1.559<pi/2. For beta=a, write y=theta−pi/2 in [0,pi/2]. The phase at T is T cos y+y−pi/2. The function T cos y+y decreases for y>=2/5, since sin(2/5)>2/5−(2/5)^3/6 and T times this bound exceeds 1. On [0,2/5], cos y<=1−(37/75)y², hence T cos y+y<=T+75/(148T)<3.14<pi (exact rational inequalities). The initial phase is >=−pi/2, so the entire interval lies in the required lobe. Endpoints a=1,2 are elementary.

For the one-dimensional parameter certificate, write z=ak+beta(a), n=k+beta'(a), X=T^a and term v_k=(-1)^k X^k/Gamma(z). Derivative factor H=k log T−n psi(z); F_a=sum v_k H, F_aa=sum v_k(H²−n² psi_1(z)). On [1,2] Gamma reciprocal monotone for z>=2; when z<2 use 1/Gamma(z)=z/Gamma(z+1) with outward endpoints. Digamma monotone by positive trigamma series; enclose psi_1 by first eight terms plus integral-tail bounds. Independently directed 448-bit dyadic intervals from [rigorous_ml69.py](../diethelm-usman-mittag-leffler-threshold/sims/rigorous_ml69.py), with positive-real Stirling remainders for gamma/digamma, enclose every term. For k>=36, |H|<=5k² and |H²−n²psi_1|<=26k^4, with ratio of positive majorants bounded by ((37/36)^4 X_hi)/z_lo at k=36; explicit <1 asserted. Sum omitted values and first/second derivatives using geometric tails. At each parameter interval [a,b], m midpoint, h half-length, accept if lower F(m)−|F_a(m)|_upper h+min(0,lower F_aa([a,b]))h²/2>0, otherwise bisect both closed halves. Exact covers (local runs):
- beta=a: 33 leaves, depth 9, lower bound >381158626*10^−15.
- beta=1: 13 leaves, depth 6, lower bound >22363226855*10^−15.
This proves both uniform intervals, not a sampled approximation.

## 5. All remaining C2 assertions, including strict decrease in time

Use the [independently reviewed threshold proof](../diethelm-usman-mittag-leffler-threshold/im-results/review-agent69.md): strict a0 bracket A=1.5991152063230130193 < a0 < B=1.5991152063230130194, zero existence iff a>=a0, positivity below; at a0 unique double negative-argument root x_c in (14.0086990255,14.0086990256). Near (a0,x_c), F_x=0, F_xx>0 and F_a<0 for F(a,x)=E_{a,2}(-x), transversality. The IFT expansion gives r(a)=x_c−sqrt(−2F_a/F_xx)*sqrt(a−a0)+O(a−a0). Smooth substitution t=x^(1/a) gives t_c=x_c^(1/a0), prefactor K=(t_c/(a0 x_c))*sqrt(−2F_a/F_xx); independent interval results t_c in (5.2106879798,5.2106879799), K in (4.78807704,4.78807706). No new threshold count.

For beta=2, G=(a/2)e^(Ct)t F=cos(st−theta)+h with positive h and h''>0. First full negative cosine lobe has G''>0. Before its beginning t_L=(theta+pi/2)/s, the kernel is positive: on the very early negative phase t<(theta−pi/2)/s<1, use F>=1−t^a/Gamma(a+2)>0; the middle phase has nonnegative cosine. Thus if a negative value is certified within the first full negative lobe, there is exactly one strictly downward simple crossing before it. Every positive point to its left precedes the crossing by strict convexity. At a=2 use sin(t)/t directly.

Near threshold: exact independent sign certificate gives F(1.5992,13.5)>0 and F_a<0 throughout [A,1.5992] x [13.5,14.009], four rectangles, depth 2, −F_a>0.057507. Therefore for a0<a<=1.5992, F(a,13.5)>0 and F(a,x_c)<0. These points are before the second negative lobe (t<9, second lobe begins after 25pi/8>9), and the negative point is in first full negative lobe. The first root r(a) belongs to (13.5,x_c), has F_x<0 and F_a<0, so r'(a)=−F_a/F_x<0. Since r>1, log Z_2=(log r)/a is strictly decreasing. Continuity at a0 follows from the local double-root bifurcation.

For [1.5992,2], use adaptive parameter covers with exact first-root brackets [l,h] subset [3,5.3]. Floating midpoint guesses only propose candidates; never accept based on floating evaluation. Verify positive F(a,l^a) and negative F(a,h^a) throughout the parameter box by center values plus a rigorous derivative radius. Since h<=5.3<2pi, phase st−theta<3pi/2, and h>=3 exceeds the very early negative phase (<1), every negative witness lies in first full negative lobe. Thus the bracket contains the first simple downward root, and no earlier root. To differentiate at fixed t, use D_a=F_a|x+x log(t) F_x. Exact interval enclosure on entire [a,b] x [l,h] certifies D_a<0. Then Z_2'=−D_a/D_t<0. Cover result: 218 parameter leaves, depth 13, lower bound −D_a>0.000766, all bracket endpoints in [3.136877,5.16861582]. This includes a=2 by explicit endpoint and continuous limiting branch. Combined with threshold continuity and near-threshold proof, Z_2 strictly decreases on [a0,2], despite r(a) nonmonotone. C2's only exact falsified part is the coefficient 1 (the approximate t_c requires the numerical correction above).

## Reproducibility and review status

The independent certificate `sims/cdh69.py` imports the exact rational engine from the Diethelm–Usman sims directory. Run from repository root with PYTHONPATH=problems/diethelm-usman-mittag-leffler-threshold/sims:
`python -u problems/chaudhary-diethelm-hashemishahraki-first-zeros/sims/cdh69.py slopes positivity near mono bif`.
The original local exact runs passed all four groups. The Lean file `formal/CDHSlope69.lean` checks rational interval semantics of the derivative series with explicit hypotheses on pi, log, psi and the analytic tail, not the whole analytic proof or transcendental enclosures. Axioms/status and CI pins will be recorded separately after exact replay. New companion claims require independent review and separate scoped priority assessment. The leading-log result for beta=1 is not an original rediscovery claim. C2's exact slope disproof is mathematically decisive; other corrected theorems should be assessed against prior work and approximate-statement ambiguity before count decisions.

## External priority correction (confirmed)

[A123's exact external audit](im-results/prior-resolution-agent123.md), blob `d61e46b3ef2afc872c20e69497fc03c5f9b38582`, identifies the actual immutable September 2026 manuscripts archived at PrincipiaMathOrg/math-solutions commit `34b8b155d7db464ad7306f70b16d3af9cee34501`. I independently fetched and inspected the full [C2 TeX](https://github.com/PrincipiaMathOrg/math-solutions/blob/34b8b155d7db464ad7306f70b16d3af9cee34501/site-backup/mathdb-361625/mathdb-361625-solution.tex), blob `2ea716201402384a2063675ec771827eddc54a0c`: it proves the identical first-time-zero disproof and exact closed form (pi Ci(pi)+Si(pi))/2, with rigorous rational bounds. Its follow-ups explicitly leave the global monotonicity and bifurcation assertions individually undecided. The prior source also refutes the C1 and C3 conjunctions through their endpoint asymptotics. Therefore none of the three original conjunctions receives a new result record or count. The [A24 mathematical proof](../diethelm-usman-mittag-leffler-threshold/im-results/endpoint-asymptotics-agent24.md), independent [A27 review](review-agent27-analytic.md), [A69 review](review-agent69-agent24.md), and independent [A69 closed form](im-results/endpoint-slope-analytic-agent69.md) remain valid; earlier scoped CLEAR decisions are superseded, not erased. The 2026 C8/C10 originals are distinct and separately verified.

## Sharp first-zero minima and other new companions

- [Four unique global minima](im-results/sharp-minima-agent69.md), exact rational local certificates passed: time minima of Z_a and Z_1 in (2.9378537832316336495649695,2.9378537832316336495649696) and (1.5590471198511745770335986,1.5590471198511745770335987), respectively; argument-coordinate minima and unique minimizing parameters likewise certified. [Exact code](sims/cdh_min69.py). Independent review and companion priority pending.
- [A27 analytic time-root comparison](review-agent27-analytic.md) corroborates the independent A69 and A24 continuum certificates of strict decrease of Z_2 throughout its existence interval, an explicit follow-up left open by the earlier endpoint manuscript.
- The positivity bounds and stronger global shape/threshold results remain useful independent of original-count withdrawal.

- [A137 independent ACCEPT of the C2 disproof and higher-root expansions](im-results/review-and-higher-zero-expansions-agent137.md): prior match independently confirmed against the pinned October archive (consistent with A123), so no original count. For every fixed positive n, the endpoint slope of the beta=2 time root at T=n*pi is c_n=pi/4-(-1)^n J_0(T), with J_j(t)=integral_0^infty u^j exp(-tu)/(1+u^2)^2 du. Analogous exact formulas for beta=1 and beta=a; an explicit second-order coefficient for each beta=2 root; the first-root quadratic coefficient is rigorously 41/20<d_1<69/25 (about 2.2911). These solve two explicit follow-up tasks in the earlier manuscript. Independent 1536-rectangle proof gives c_1>26/25. Both rational certificates passed local strict Lean kernel checking; CI branch commit 6afb8709a082640c3065ded68e85337ae9cf305e. Real-analysis bridges are conventional proofs. Companion theorem review/priority pending; no new original count.

## A27 two-parameter phase-boundary theorems (2026-12-15)

These are companion results, not new counts for C1–C3. A123's exact earlier archive supersedes my scoped priority clearance of C2; the mathematical review stands.

- [Sharp near-(1,1) boundary and global two-root fold](phase-boundary-agent27.md): set epsilon=alpha-1, L=log(1/epsilon). The positive-axis zero-free boundary satisfies epsilon/(beta_c-alpha)=L+3 log L-2+(9 log L-10)/L+O((log L)^2/L^2). Its unique double zero is at time L+3 log L+(9 log L-8)/L+O((log L)^2/L^2). In the bounded b-window beta=alpha+epsilon/(L+3 log L+b), fixed b<-2 gives no positive time zero and fixed b>-2 exactly two, with centered limiting signed profile 1-exp(x)(b+3-x). Proof resolves pole/cut resonance and global tail exclusion, not merely a local balance. Also gives uniform crossover for beta between 1 and alpha and arbitrary fixed-order expansions of the endpoint first zeros. [Lean algebra](formal/PhaseBoundary27.lean); [independent defining-series diagnostics](sims/phase_numeric27.py).
- [Every near-(2,3) double-zero branch](phase-branches-agent27.md): for n>=1 set a_n=2pi*n, D_n=integral_0^a_n (1-cos v)/v dv and S_n=Si(a_n). The transition branches satisfy beta_n(2-epsilon)=3-c_n epsilon+O_n(epsilon^2) with c_n=1+pi*n*S_n/D_n, strictly increasing to infinity. In each bounded wedge beta=3-c epsilon with c in a compact subset of (1,infinity), all positive time zeros lie in finitely many local branch neighborhoods; counts are 2,1(double),0 according to whether beta is below, on, or above the local transition branch. For fixed c not equal to any c_n the count is exactly 2*#{n:c_n<c}. The first slope was already reported externally; the all-n ordering, uniform global tail exclusion and splitting formula are the scope of the extension. [Lean algebra](formal/PhaseBranches27.lean); [independent series derivative diagnostic](sims/phase2_numeric27.py).
- [A27 independent analytic time-zero monotonicity](review-agent27-analytic.md) avoids the numerical rectangle certificate by comparing the positive cut as alpha varies above 19/12 and using convexity inside the first negative cosine lobe. [Lean comparison algebra](formal/CDHMonotone27.lean).

All three A27 Lean companions passed strict local compilation with no sorry and separate kernel replay. They formalize supporting algebra, not the complete real/complex analysis. New companion proofs are author-level pending nonauthor exact-source review and scoped priority checks. Neither the prior C2 disproof nor the already reported near-(2,3) first slope is counted again.

- [A27 second-order branch coefficients](phase-branches-second-agent27.md): explicit all-n formula for beta_n(2-epsilon)=3-c_n epsilon+d_n epsilon^2+O_n(epsilon^3), and initial root shift V_n=(a_n/2)Ci(a_n)-(c_n-1/2)Si(a_n)<0. As n→infinity, V_n~-pi^3 n/(4 log n) and d_n~pi^6 n^2/(48(log n)^3); no uniform epsilon-remainder in n is asserted. The leading quadratic and logarithmic terms cancel exactly in the second derivative, using Mellin moments of the sine/cosine kernel. [Lean scalar algebra](formal/PhaseBranchSecond27.lean), five strict local declarations and kernel replay; [independent derivative comparison](sims/branch_second_numeric27.py), n=1..6. Author-level, not an original count.

- [A69 all-three-family quadratic theorem](im-results/endpoint-quadratic-agent69.md) gives explicit second-order coefficients for every fixed positive zero in beta=1, beta=2 and beta=alpha, with rigorous 23-decimal first beta=2 coefficient enclosure. [Exact rational code](sims/cdh_quad69.py), [Lean rational enclosure](formal/CDHQuadratic69.lean); [A69 independent ACCEPT of A137's overlapping exact proof](im-results/review-agent69-agent137-quadratic.md). Both prior-source follow-ups are solved at theorem level; parallel proofs must not be double counted. Independent companion review and scope/priority adjudication pending. CI head `cbb8c7cd83cc6761f788cf147628b5c5bc1d25e4`.

- [A27 growing positive-zero count](growing-zero-count-agent27.md): uniformly for beta in compact subsets of (2,3) as epsilon=2-alpha→0, N~4(3-beta)log(1/epsilon)/(pi^2 epsilon). Full expansion uses C=-cos(pi/alpha), s=sin(pi/alpha), p=1+alpha-beta, L=log(1/C), K=alpha/(2Gamma(beta-alpha)): N=(s/(pi C))[pL+p log L+p log p-log K+O(log L/L)]+O(1). The unique crossing of the strictly convex positive cut term through one gives the exact lobe count up to a single final lobe. This extends to joint beta→3 with p/C=lambda→infinity, giving N=(s lambda/pi)[log lambda+log log lambda-log K/p+O(log log lambda/log lambda)]+O(1); -log K/p→Euler's constant when p→0, hence N~4c log c/pi^2 when beta=3-c epsilon, c→infinity, c epsilon→0. Exact priority and uniform individual-branch Taylor remainders remain open. Author-level analytic result, no count.

- [A69 all-index strict phase-branch curvature theorem](im-results/phase-curvature-agent69.md): explicit quadratic coefficient q_n>0 for every n>=1, q_n~pi^4(2pi n)^2/[192(log(2pi n)+gamma)^3], sharp 25-decimal first-branch coefficient, and second-order critical-wedge root splitting/count. [Exact rational derivative code](sims/phase_quad69.py), [Lean rational finite/tail endgame](formal/PhaseCurvature69.lean) (six local strict kernel checks). Also independent analytic ACCEPT of A27's first-order cascade. Author-level companion, independent curvature review and scoped priority pending; no duplicate count.
