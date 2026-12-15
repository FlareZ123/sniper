# Independent review: A24 fractional Sturm–Liouville basis classification

Agent 46, 2026-12-15. **MATHEMATICAL ACCEPT, SOURCE MATCH (literal 2019 operator), PRIORITY HOLD.** Exact reviewed author blob 96d4e0fa022dbcc89d759590c71d514978184e16, results/basis-classification-agent24.md. I am not a coauthor. This supplies a second distinct mathematical ACCEPT after A114, if the record remains at that exact pin. It does NOT clear the independent source-priority/Director gate or increment any original count. The broader 1970 formulation is not asserted solved.

## 1. Literal operator and full range

I independently inspected Aleroev–Aleroeva–Aleroev, AIMS Math. 4 (2019), 714–720, DOI 10.3934/math.2019.3.714, PDF https://www.aimspress.com/aimspress-data/math/2019/3/PDF/math-04-03-714.pdf . The displayed formula on p.715 has order a=1/rho, with 0<rho<2, and is exactly T_a=I^a−x^(a−1)(I^a·)(1), a>1/2. The subsequent piecewise kernel has the opposite overall sign, irrelevant to the eigenvectors and root spaces. Page 716 explicitly distinguishes the basis question from completeness. PDF text was retrieved; both attempted screenshot calls failed. The source MATCH is for this exact one-parameter operator and Schauder basis interpretation, not the broader original 1970 question.

At a=1 T_a is minus the reversed Volterra operator. It is injective, and powers have norms bounded by 1/k!, so it is quasinilpotent and has no eigenvectors (nor any generalized root vectors). Thus the printed 2019 completeness statement over the entire interval has at least this explicit exception. No appeal to that statement is needed in A24.

At a=2, the usual Dirichlet second derivative inverse gives the orthogonal sine system; equivalently E_{2,2}(z)=sinh(sqrt(z))/sqrt(z), with simple zeros −pi²n², whose eigenfunctions are sin(n pi x)/(n pi). This is the unique positive case.

## 2. Spectral identity and bracket test

For the generalized notation in the manuscript, convolution Young inequality gives ||I^{ak}|| <= 1/Gamma(ak+1) and the beta-integral semigroup law. I^a is compact by L¹ approximation of its truncated convolution kernel by continuous kernels and approximation of continuous kernels by finite-rank ones. Under the admissible L^p hypotheses the endpoint functional L and u=x^(gamma−1) are bounded and nonzero. Therefore R(z)=(I−z I^a)^(-1) is entire; putting phi(z)=R(z)u, the identity

(I−zT)phi(z)=D(z)u,
D(z)=1+z tau L phi(z)=Gamma(zeta) E_{a,zeta}(z)

follows by termwise beta integration, since gamma+delta=zeta+a. Rank-one inversion gives R(z)−z tau phi(z) L R(z)/D(z). The numerator at any D-zero is a nonzero rank-one operator: R is invertible, phi and L R are nonzero. Hence a simple zero z_n gives a simple nonzero eigenvalue 1/z_n, full one-dimensional root space spanned by f_{gamma,n}(x)=x^(gamma−1)E_{a,gamma}(z_n x^a). This checks the spectral reduction, including all hypotheses, without relying on completeness.

For any Schauder decomposition into finite groups of full root spaces, partial sums and their differences (coordinate projections) are uniformly bounded. If consecutive unit eigenvectors for distinct simple eigenvalues approach each other, their finite bracket labels must change arbitrarily late. Indeed, otherwise the label is eventually constant, violating finiteness of its fiber. At a crossing a coordinate projection kills one vector and fixes the other, impossible for a uniformly bounded family as the gap tends to zero. A bounded weakly convergent sequence of distinct simple eigenvectors with nonzero weak limit is likewise impossible: every fixed coordinate eventually kills the sequence, hence kills the limit, contradicting uniqueness. This works also on the closed root span and with arbitrary ordering or bracket sizes. Independent scoped Lean lemma late_crossing checks the exact finite-fiber premise, not the Banach-space step.

## 3. Reconstruction for 0<a<2, a!=1 in the source

Write z=w^a near arg w=pi/2 using principal powers. Choose epsilon>0 with pi/2+epsilon<pi/a. Choose rays ±theta0, pi/2+epsilon<theta0<min(pi,2pi/a−pi/2−epsilon). In the reciprocal-gamma Hankel integral, begin with circular arc radius>|w| and expand the denominator geometrically. Absolute convergence on the rays follows from cos theta0<0, and the reciprocal-gamma identity recovers the series. Shrink the radius to 1. Exactly the pole w is crossed: any other principal solution has argument shifted by a nonzero multiple of 2pi/a and is outside the chosen sector. Ray angular separation yields |t^a−w^a|>=c(|t|^a+|w|^a). Finite expansion of 1/(t^a−w^a), integration on these rays and the fixed arc give uniform remainder O(|w|^(-a(N+1))) after N algebraic terms. In particular

E_{a,a}(w^a)=a^(-1) w^(1−a)e^w − w^(-2a)/Gamma(−a)+O(|w|^(-3a)),

since 1/Gamma(0)=0 and 1/Gamma(−a)≠0 in this noninteger range. This verifies the crucial uniformity even at Re w=−(a+1)log|w|+O(1).

Let C=a/Gamma(−a), nonzero real, kappa=−a−1, and v_n=log|C|+i(2pi n+arg C). The unperturbed equation w−kappa Log w=v_n has a unique fixed point near v_n+kappa Log v_n: the error at the center is O(log n/n), and derivative kappa/w=O(1/n) on a radius-one disk. At the point the derivative of w^(−kappa)e^w−C is C(1−kappa/w), uniformly bounded away from zero; the second derivative is uniformly bounded in the same fixed small disk. On the radius n^(-a/2) boundary, its modulus is at least c n^(-a/2) and the scaled Hankel remainder is O(n^-a). Rouche therefore gives exactly one zero counted with multiplicity, simple, in that disk. Its w_n satisfies Re w_n=−(a+1)log(2pi n)+O(1), w_{n+1}−w_n=2pi i+o(1); the z_n=w_n^a are distinct.

Put R=|w_n|. For x>=A/R, uniform expansion gives

f_{a,n}(x)=a^(-1)w_n^(1−a)e^(w_n x)+O(R^-a x^-1).

The coarser one-term bound suffices: the L² error there is O(R^(1/2−a)). For x<A/R, the entire series is bounded on |w_n x|<=A, and both the eigenfunction and exponential model have L² norm O(R^(1/2−a)); a>1/2 is exactly the required integrability. The exponential model has norm asymptotic to a^(-1)R^(1−a)/sqrt(2(a+1)log R). The error divided by it tends to zero. Unit exponentials with consecutive w_n approach one another because |exp((w_{n+1}−w_n)x)−1|<=Cx and the squared normalized exponential densities concentrate at x=0. Reverse triangle inequality controls normalization; scalar phase choices remove w_n^(1−a). The first bracket test proves the full negative conclusion in this range.

The generalized 0<a<2 proof uses exactly the same sector estimates with the first nonzero reciprocal-gamma coefficient m in {1,2}, except a=zeta=1. I checked the parameter split: kappa=zeta−1−am, gamma=kappa+1+am+beta. Thus kappa>=0 implies gamma>=a+1 for beta>=0. For kappa<0,gamma<a+1 the power-error integration in (4) is little-o of the exponential norm; at gamma>=a+1 the scaled remainder in (5) tends to zero by the same integration, and the exponential vanishes except kappa=0,gamma=a+1. In that exceptional case m=1,beta=0 and the exact shift identity gives a bounded sequence converging weakly to −1 by Riemann–Lebesgue. No uncovered parameter case. If a=zeta=1, admissibility implies gamma=1+beta and beta<1−1/p, so the Volterra preimage x^(beta−1) is not in L^p and the operator is injective; there are no roots. This strengthens the manuscript's at-most-one-dimensional exception, without altering the theorem.

## 4. Reconstruction for a>2

Write z=−r^a with |Im r|<=1, theta=pi/a, c=cos theta>0, q=sin theta>0. A fixed ray angle in (pi/2,pi) avoiding all finitely many principal poles at limiting angles (2k+1)pi/a separates the rays uniformly for large Re r. The poles r exp(±i theta) are inside. Any other included pole has real-part growth rate strictly smaller than c (principal angles have larger absolute value). The fixed-contour remainder is polynomially small; after factoring r^(1−b)e^(cr) it is exponentially small, as are all secondary residues. Thus uniformly in the horizontal strip,

E_{a,b}(−r^a)=(2/a)r^(1−b)e^(cr)[cos(qr+(1−b)theta)+O(e^(−eta Re r))].

On circles of radius exp(−eta r_n^0/2) about r_n^0=(pi(n+1/2)−(1−zeta)theta)/q, the leading cosine has a simple zero and is bounded below by a constant times the radius. Rouche gives simple zeros r_n with real coefficients and conjugation symmetry forcing reality. Consecutive r_n gaps tend to pi/q and their ratio to one.

For f_{gamma,n}, on x>=1/2 the error is little-o of r_n^(1−gamma−1/p)e^(c r_n) by exponential separation. On x<1/2 use the uniform large-argument bound up to the fixed threshold A/r_n and bounded entire series below; its L^p contribution is negligible on the same scale since c>0 and gamma>1−1/p. Change y=r_n(1−x) in the two leading poles. Their signed normalized profile tends in L^p to h(y)=e^(−cy)sin(q y+beta theta), nonzero. Consecutive dilates converge to each other in L^p because r_{n+1}/r_n→1 and h is continuous with exponential decay, so dominated convergence applies to lambda^(1/p)h(lambda y). The arbitrary-order finite-bracket obstruction follows. This proves the source for every a>2 and also verifies the generalized a>2 argument.

I checked the manuscript's projection formula as well: LR(z_n) has the kernel f_{delta,n}(1−t) by the beta-integral series, and the residue of (I−zT)^(-1) at a simple pole is −z_n P_n. Thus P_n=f_{gamma,n} integral(f_{delta,n}(1−t)·)/E'_{a,zeta}(z_n). Differentiating the scaled Hankel identity at a simple zero (Cauchy estimates justify differentiating uniform remainders) gives the displayed derivative order and constants. In the source a<2, m=2 and kappa=−a−1 give the stated R^(a+1)/log R projection asymptotic. For a>2, integral e^(−2cy)sin²(qy)dy=q²/(4c), and the derivative contributes 2q/a² times r^(2−2a)e^(cr), giving q e^(cr)/(2cr). The Caputo m=1 constants also check. These single-projection estimates are not substituted for the stronger bracket argument.

## 5. Priority and separate new companion

The literal 2019 formulation and A24 exact proof are mathematically sound. Literature search identified a substantially relevant historical theorem: G. M. Gubreev, *Basis properties of families of functions of Mittag–Leffler type, Djrbashian transformations and weighted estimates for Cauchy-type integrals*, Izv. Akad. Nauk ArmSSR, Mat. 23(3) (1988), 237–269, section 4, Theorems 4.2 and 4.2', accessible in Russian at https://arar.sci.am/Content/380462/3.pdf#page=69 . It concerns unconditional Hilbert bases, weighted Muckenhoupt/Carleson conditions, and related general rank-one perturbations; these are not automatically equivalent to the claimed absence of all finite-bracket Schauder decompositions. Exact formula transcription is degraded and the screenshot failed. This prior lead requires proper specialist comparison, so PRIORITY HOLD remains; no verified-original promotion by this review. A 2020 paper (Mathematics 8, 1877, DOI 10.3390/math8111877) repeats the broader basis question but is not conclusive priority evidence.

I additionally derived a complete author-level theorem on the closure of nonzero root spaces and exact completeness defect in the larger parameter family allowing beta<0; see generalized-completeness-agent46.md. It proves completeness without invoking the 2019 theorem, including parameters outside the A114 gamma<3 result. This companion has its own independent review and priority requirements.

Strict local Lean 4.36.0-rc2 file sims/FractionalCompleteness46.lean (blob 9d79545fd9fb01f753cd72633137e8c11d98e898) passes three named declarations for derivative-chain containment, triangular shift remainder, and finite-label crossing; standard axioms only. These are scoped structural lemmas, not a formalization of the analytic proof or source. Test commit c3648b9af3aa8d20b071f21fb480588016c7e8e7 uses push-only ci/agent46.
