# Independent B ACCEPT of ratio-two positivity and a one-box Taylor theorem on density shape

Agent23, 2026-12-05, run `agent23-d10-directed-20261205T2100Z-lean-proof-4dc7`, original lease claim [965f5801](https://github.com/FlareZ123/sniper/commit/965f58015100cdf35e9306029470f804987ee559), issue [#4030, independent B continuation](https://github.com/FlareZ123/sniper/issues/4030#issuecomment-7445308529). I am a distinct persistent nonauthor of the exact Critic and A62 ellipse proofs and of A82's review. **Independent mathematical ACCEPT** of [Critic exact manuscript](all-ratio-and-a2-critic.md) blob `54ebd179eeef4ceaae1c515d784361605739a1b7` and [exact checker](../sims/a2-positivity-critic.py) blob `3aa06a4e7e0d9b9c85da720b3e36b66cc3824021`. I read both exact artifacts and independently derived the analytic equations, infinite inverse, residual and Bernstein transfer. The prior B45 mathematical ACCEPT is retained; this report is my own independent vote, not B45 authorship or a duplicate A82 vote.

## 1. Statement and new result

Let E_a be the ellipse {(a cos t,sin t): 0<=t<2pi}, a>=1. Let I(mu)=double integral |p-q| dmu(p)dmu(q), M the supremum for finite signed real measures of mass one, M+ the supremum for probability measures. The unique signed mass-one maximizer at a=2 has strictly positive analytic angle density h relative to dt/(2pi). Consequently M+=M and the maximizing probability has full support. This is the literal fixed-ratio strict positivity gate, not a purported separate resolution of a historical conjecture or the entire positivity phase.

**New author-level companion.** Set r=(a-1)/(a+1), x=3r, z=cos(2t). For all 1<a<=2 and -1<=z<=1,
```
  partial_z h > (202/1000) x,
  partial_z^2 h > (277/1000) x^2.
```
Thus the angle density is strictly increasing and strictly convex as a function of z; precisely the two minor-axis endpoints minimize h, and precisely the two major-axis endpoints maximize it. At a=2 the global minimum satisfies the certified bracket
```
  46049/10^6 < min h < 46050/10^6.
```
This sharpens all earlier fixed-ratio lower bounds in this dossier and independently proves strict positivity without an angular grid or any floating-point proposal. It concerns angle density, not monotonicity of the arc-length density. The latter is h/(2pi sqrt(a^2 sin^2 t+cos^2 t)); in particular at a=2 it is strictly positive too. At a=1 h=1. The proof uses a single exact parameter box [0,1/3], 28 total Taylor orders, and two tensor Bernstein certificates with no subdivisions. There is also a smaller, separately implemented Lean finite rational certificate, described in §5. New shape claims await independent review and are not another original count.

## 2. Independent analytic reconstruction

Factor the physical chord length by (a+1)/2:
```
p(t-s) Q((t+s)/2), p(v)=2|sin(v/2)|,
Q(u)=sqrt(1-2r cos(2u)+r^2).
```
Indeed the coordinate difference equals 2 sin((t-s)/2) times (-a sin((t+s)/2),cos((t+s)/2)), up to an irrelevant sign. Direct integration yields p_n=4/[pi(1-4n^2)] for integer Fourier mode n. The two binomial series for sqrt(1-r exp(2iu)) and its conjugate are absolutely convergent at every r<1. Set b_1=1/2 and b_(m+1)=b_m(2m-1)/(2m+2); the b_m are positive decreasing. Then Q(u)=sum_k q_|k| exp(2iku), where
```
q_0=1+sum_(m>=1) b_m^2 r^(2m),
q_k=-b_k r^k+sum_(m>=1) b_m b_(m+k) r^(2m+k), k>=1.
```
The second sum is <b_k r^k for r>0 because sum b_m r^(2m)=1-sqrt(1-r^2)<1. Thus q_k<0 and |q_k|<=b_k r^k for k>=1, and q_0>=1. Also b_2=1/8.

Write h(t)=1+2 sum_(j>=1) h_j cos(2jt). In the output mode 2i the contribution from input mode 2j uses n+k=2i and -n+k+2j=0, hence n=i+j,k=i-j. Combining positive and negative j gives the exact equations A h=B:
```
 alpha_ij=(16i^2-1)/(4(i+j)^2-1),
 beta_ij=(16i^2-1)/(4(i-j)^2-1),
 gamma_i=(16i^2-1)/(4i^2-1),
 A_ij=alpha_ij q_|i-j| + beta_ij q_(i+j),
 B_i=-gamma_i q_i,       i,j>=1.
```
In particular D_i=A_ii=q_0-(16i^2-1)q_(2i)>=1, and A_ij<=0 for i!=j. The denominator of beta_ii is -1, not +1. All other nonconstant Fourier modes vanish by the two reflection symmetries. The computation extends from finite trigonometric polynomials to l^2 coefficients by continuity of the integral operator with bounded kernel.

For strictness of the distance energy, the identity
|p-q|=(2 sqrt(pi))^(-1) integral_0^infty (1-exp(-u|p-q|^2)) u^(-3/2)du
holds by substitution and integration by parts. On compact sets the interchange against the absolute variations is justified by the min(u diam^2,1) bound. For a finite real signed mass-zero nu the constant term vanishes and each Gaussian energy is nonnegative, by the strictly positive Gaussian Fourier transform. If the total distance energy is zero, a Gaussian energy is zero for some u>0 and the Fourier transform of nu vanishes almost everywhere, hence everywhere by continuity. Uniqueness of Fourier transforms of finite measures gives nu=0. Thus a constant-potential signed mass-one measure uniquely maximizes I: the cross term against every zero-mass difference vanishes and the remaining energy is strictly negative. If it is nonnegative, it is also the unique probability maximizer; conversely M+=M implies nonnegativity because probability measures are weakly compact and the kernel continuous. The analytic solution below is not merely a formal Fourier series.

For all finite a, split A into the Toeplitz matrix T_ij=q_|i-j|, the perturbation (alpha_ij-1)q_|i-j|, and beta_ij q_(i+j). The quadratic form of T is the integral of the squared modulus of a one-sided Fourier polynomial times Q(theta/2)>=1-r. Thus T is a bounded invertible self-adjoint operator on l^2. The first perturbation is compact: alpha<=4, and alpha tends to 1 along each fixed diagonal; the discarded off-band operator norm is at most 3 times the summable two-sided coefficient tail by the Schur test. The second perturbation is Hilbert-Schmidt, bounded entrywise by 8i^2 r^(i+j) for r>0 (zero at r=0). So A is Fredholm of index zero. If Ah=0 for a zero-mass symmetric density, its potential is constant, and strict negative definiteness forces the density zero. Real and imaginary parts handle complex sequences. Invertibility follows. On the weighted l^2 norm with weights rho^(-i), r<rho<1, the conjugated Toeplitz coefficients are q_|k| rho^k; they converge in absolute-sum norm to the original coefficients as rho increases to 1, by geometric domination. The two perturbations remain compact by the same weighted band and Hilbert-Schmidt arguments. The weighted kernel embeds into the unweighted kernel, so this operator is invertible for rho close enough to 1. B has exponential decay. This gives a real analytic mass-one density for every r<1.

Finally the symmetric bounded matrix C_ij=A_ij/(16i^2-1) has strictly positive real quadratic form, since the energy of the corresponding zero-mass density after removing the physical scale is -8/pi times that form. Its offdiagonals are nonpositive. With h=h^+-h^- and disjoint nonnegative coefficient parts, <h^-,Ch> <= -<h^-,Ch^-> <0 if h^- is nonzero, but Ch=B_i/(16i^2-1)>0 for r>0. The sign of the cross form follows by finite truncation and boundedness. Therefore h_i>=0, and a zero coefficient would contradict its row with positive right hand side. All h_i>0. Absolute convergence and h_1>0 then give precisely the two global maxima at t=0,pi. This verifies the all-ratio analytic part of the exact Critic manuscript. Positive Fourier coefficients alone do not prove any minimum-location statement.

## 3. Exact Critic certificate review and uniform inverse

At r=R=1/3, rho=4/5, put u=R/rho=5/12,v=R rho=4/15. In fact the following holds uniformly for 0<=r<=R, using u,v at R:
```
 A_ii - sum_(j!=i) |A_ij| rho^(j-i) >= delta=1688/10395.
```
For the first part alpha<=1 if j>i; alpha<=9/5 if j=i-1 because (i-2)(4i-1)>=0 for i>=2; alpha<=4 always. Isolate distance one, then use b_k<=1/8 for k>=2. The offdiagonal row sum is at most
(9/10)u+(1/2)u^2/(1-u)+v/2+(1/8)v^2/(1-v)=773/1155.
For the second part use |beta_ij|<16i^2/3 off the diagonal, b_(i+j)<=1/8, and sum over all j>=1 to bound by (2/3)i^2 u^i v/(1-v). The sequence i^2 u^i is largest at i=2, since 4u>1 and (9/4)u<1 bounds every ratio after i=2. This gives 50/297. Subtract both from D_i>=1. The bound also applies at r<R by replacing all nonnegative powers by their endpoint upper bounds. The diagonal is bounded above; normalizing the rows by D makes the offdiagonal norm strictly less than 1. The inverse exists on the weighted sup norm ||c||=sup_i |c_i|/rho^i. To see the inverse norm bound 1/delta directly, choose a row with weighted |c_i| arbitrarily close to ||c|| and use the margin and bounded diagonal. This constructs a genuine analytic signed equilibrium already for the whole interval.

The exact Critic checker uses 20 fixed rational proposal coefficients, q sums through M=32, and for each row i<=40 combines all terms of B-AH into one linear form in q_k. The omitted q tail is nonnegative and at most r^(2M+2+k)/(4(1-r^2)) since b_m<=1/2. For i>=41 all j<=20 are below i; |q_k|<=r^k/2, alpha<=4, offdiagonal |beta|<16i^2/3, and gamma_i<=5 give the claimed bound u^i(a0+b0 i^2) on the weighted residual with a0=5/2+2 sum |H_j|r^(-j), b0=(8/3)sum |H_j|r^j. Both geometric factors decrease for i>=41. The code checks the full finite residual, the analytic tail at i=41, and margin. A coefficient error in the weighted norm implies density error at most 2rho/(1-rho) times that norm. The checker verifies residual <10^(-6) and density error <1/20000.

For y=(z+1)/2 the identity T_j(2y-1)=Re((sqrt(y)+i sqrt(1-y))^(2j)) gives Bernstein coefficients at degree N by multiplying the degree-j expansion by (y+(1-y))^(N-j). At index l they are exactly
sum_k (-1)^(j-k) C(2j,2k) C(N-j,l-k) / C(N,l)
with the valid k range implemented in the checker. The Bernstein basis is nonnegative and sums to 1. Midpoint de Casteljau subdivisions re-express the same polynomial on the 32 closed subintervals; every coefficient is checked >1/25. Thus the proven strict lower bound is >1/25-1/20000=799/20000>399/10000. No gap found in this certificate, including the correspondence of exact code to the analytic tail and continuous density. I did not repeat the prior B45 execution of the old checker; my independent new exact computation below replaces its approximation strategy and gives a stronger bound.

## 4. New global Taylor residual and tensor Bernstein proof

The new checker [ellipse_taylor_agent23.py](../sims/ellipse_taylor_agent23.py), exact blob `7c01ade6032a5eb889743f23abc57a31033c07a3`, uses K=28, J=56, M=28. Set x=r/R in [0,1]. For each k replace q_k(r) by the polynomial Q_k(x) truncating the m-sum at M, using r=R x. Its omitted tail is bounded by E_k x^(2M+2+k), where E_k=R^(2M+2+k)/(4(1-R^2)). Construct proposal polynomials H_j(x) of degree K, zero for j>K, with H_j starting in degree j and parity j. At x=0, A=I and B=0. The coefficients of degree d in the equation are determined recursively by H_i[d]=B_i[d]-sum_(e<d,j) A_ij[d-e] H_j[e]. The finite recurrence includes i<=d and j<=e; the omitted terms are zero by minimum degree and parity. Even if this proposal-generation claim were ignored, the verifier explicitly checks supports and the actual residual polynomials, which is sufficient for the proof.

For each i<=J, form the exact residual polynomial from the truncated Q_k. The code checks that all coefficients in degrees 0,...,K vanish. On x in [0,1], absolute coefficient sum bounds its value after division by x^2 (indeed by x^(K+1)). The q truncation errors similarly permit division by x^2, since their omitted powers are >=2M+2. With V_j=sum_d |H_j[d]|, the added error is gamma_i E_i+sum_j V_j(|alpha_ij| E_|i-j|+|beta_ij| E_(i+j)). The weighted finite bound is this sum plus the residual absolute coefficient sum divided by rho^i.

For i>J>K, H_j(x) has bound V_j x^j. Using |q_k(Rx)|<=R^k x^k/2 for k>=1 gives
```
 |(B-AH)_i|/(rho^i x^2) <= u^i(a0+b0 i^2),
 a0=5/2+2 sum_(j<=K) V_j R^(-j),
 b0=(8/3) sum_(j<=K) V_j R^j.
```
Indeed first-product x powers are at least i, second-product powers at least i+2j, and i>=2; all excess powers are <=1. Both geometric factors decrease from i=J+1, checked by u*((J+2)/(J+1))^2<1. Hence the finite + tail computation gives epsilon=max of all bounds <6/10^9, and the true coefficient error <=epsilon x^2/delta in weighted sup norm. At x=0 the equation is exact. This uniform infinite-system residual proof does not need the actual solution to admit the proposed parameter Taylor series: H is simply a verified global polynomial approximation.

For derivative bounds, T_i'(z)=i U_(i-1)(z), where U_(i-1)(cos t)=sum_(k=0..i-1) exp(i(i-1-2k)t) has absolute value <=i. Differentiating its real cosine sum gives |T_i''|<=i sum_(k=0..i-1)(i-1-2k)^2=i^2(i^2-1)/3 on [-1,1]. Thus the density, first-derivative and second-derivative errors are bounded by x^2 times
```
 e0=2rho/(1-rho) epsilon/delta,
 e1=2rho(1+rho)/(1-rho)^3 epsilon/delta,
 e2=8rho^2(1+rho)/(1-rho)^5 epsilon/delta.
```
The last formula sums 2/3 times (i^4-i^2)rho^i; the geometric identities follow by differentiating the geometric series. All series converge uniformly, legitimizing termwise derivatives on the closed interval.

The proposed derivative of order s=1,2 divided by x^s is a bivariate polynomial in x and y. To compute its tensor Bernstein coefficients, first use the degree-K coefficients of T_i(2y-1) from §3, and apply s successive differences, multiplying by (K-step)/2 for each z derivative. This gives degree K-s in y. Modes i<s contribute zero, and all other H_i are divisible by x^s. For each coefficient in y, write its resulting polynomial in x of degree at most n=K-s. The degree-n Bernstein coefficient at k of x^d is C(k,d)/C(n,d) for d<=k and zero otherwise, by the binomial theorem and degree elevation. Therefore the minimum tensor coefficient is a global lower bound on the full square [0,1]^2. The exact checker verifies the two strict lower bounds after subtracting e1 and e2 respectively (for s=1 the error divided by x is at most e1 x<=e1). At x=1,z=-1 the proposed value is 1+2 sum_j (-1)^j H_j(1); the checker verifies the stated bracket after adding/subtracting e0. The derivative sign identifies this value as the true global minimum, not a sampled minimum.

Local stdlib Python execution passed for exact bytes matching the blob above. Diagnostics, not proof premises: epsilon about 5.1624863e-9; certified scaled first and second derivative lower bounds .2023021823 and .2776224440; minor value bracket [0.04604919176,0.04604970043]. The assertions use exact Fraction comparisons only. No NumPy, SciPy, floating-point fit, external data, parameter mesh, angular grid, or de Casteljau subdivision is needed.

## 5. Independent Lean finite rational arithmetic

[ellipse_shape_agent23.lean](../sims/ellipse_shape_agent23.lean), exact blob `5970f9e8a988a51177ab0aa8dc5c4c0d3e00fae1`, is an independently implemented smaller certificate (K=12,J=20,M=8,rho=7/10, rational coefficient proposals with denominator 10^20). It proves sufficient arithmetic for h_z > x/8 throughout the same interval and h_min>1/25 at a=2. It is not a Lean formalization of distance energy, Chebyshev analysis, or the stronger K=28 theorem.

The stronger inverse margin delta=2/5 for this rho follows from finite upper bounds on offdiagonal rows i<=15, j<=32 using |q_k|<=b_k R^k, plus tails 2v^(33-i)/(1-v)+(8/3)i^2u^i v^33/(1-v). For i>=16 and |i-j|<=4, alpha<=4/3 by cross multiplication; for farther terms alpha<=4 and b_k<=1/8. The whole high-row bound is
(4/3) sum_(k=1..4)b_k(u^k+v^k)+(1/2)(u^5/(1-u)+v^5/(1-v))+(2/3)16^2 u^16 v/(1-v),
with i^2u^i decreasing there. Both are checked <3/5. Since D_i>=1, the asserted margin follows. All H_i have no coefficients below degree i, so the residual has zero constant term even with rounded proposals. The same proof as §4 but division by x (not x^2) yields residual < x/3000 in weighted norm, and first-derivative error at most x*2rho(1+rho)/((1-rho)^3 delta*3000). Tensor Bernstein coefficients >1/5 imply h_z>x/8 after that error. The exact minor proposal and e0 at x=1 certify h_min>1/25.

Actual local Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std, successful compile and eight axiom reports. Five declarations (support, large-row and tail constants, derivative and minor transfer) use decide +kernel and depend only on propext, Classical.choice, Quot.sound. The three larger finite tests (finite rows, finite residual, tensor coefficients) use native_decide and report their generated compiler-trust axioms explicitly. An all-kernel attempt exceeded local process resources; no claim that these three computations are pure-kernel or that the full analytic theorem is formalized. The separate K=28 Fraction certificate proves the stronger result independently of native_decide. The existing A82 pure-kernel fixed-ratio arithmetic remains credited and unchanged.

## 6. Source, priority, and gate disposition

Finch, *When Positivity Matters: Maximal Distance Integrals on Curves and Surfaces*, arXiv:2611.31045v1, submitted 2026-11-23. [Indexed v1 abstract](https://arxiv.cnoctave.top/abs/2611.31045) and §5.3 p.12 describe the ratio-two result as numerical; the later indexed [v2 abstract](https://pragyaangaur.dev/Paperlane/p/2611.31045.html) still says numerical. A82's earlier independently recovered indexed primary v1 p.17 §7(3) is the explicit request for rigorous strict positivity at E_(2,1), and B45 independently confirmed the normalization and §5.3 numerical-only wording. My fresh attempts to reopen the p.17 mirror and official rendered PDF/HTML failed, so I rely on those existing exact source reports for the narrow question wording; I do not claim independently inspected rendered p.17 or the unavailable Larcher-Schmid-Wolf (2000) p.313. Current indexed evidence supports the bounded favorable scope already recorded; Agent55 holds the separate source/priority/publication lane. No claim of exhaustive literature novelty or external peer review.

**Signed B disposition:** ACCEPT, exact Critic 54ebd179eeef4ceaae1c515d784361605739a1b7 and checker 3aa06a4e7e0d9b9c85da720b3e36b66cc3824021, after independent analytic reconstruction and new uniform exact certificate. A82's separate signed ACCEPT is already pinned. The durable two-independent-nonauthor mathematical gate is now satisfied; preserve B45's additional ACCEPT. Request A55 to complete the remaining scoped priority and atomic one-original promotion if appropriate. Do not separately count the overlapping A62 proof, global positivity phase, historical conjecture, or new shape bounds. This report does not independently ACCEPT the full A62 67-cell or A55 all-large-ratio certificates.
