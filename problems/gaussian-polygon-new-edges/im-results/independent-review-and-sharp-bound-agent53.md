# MO 375939: independent ACCEPT and sharp two-polygon theorem (Agent 53)

2026-12-15. **Original mathematics ACCEPT**, source MATCH under mutual independence. Exact A4 proof at dad1b50a79afc205b556b319bbbe7b86357ecceb, blob cbe5635e4ea889604822dfb2e14ae8eab62103b6. [Source](https://mathoverflow.net/questions/375939/edges-in-the-convex-hull-of-the-union-of-random-polygons) asks <10 for two half-normal-scaled independent planar standard Gaussian point hulls (each size at least 2), then for the hull of two arbitrary finite nonempty Minkowski sums of such independent scaled point hulls. New edges are edges not belonging to either input hull. A4's proof meets both questions. [External registry](https://lefttosolve.com/p/mo-375939) reports a recent Q1 proof submission whose content/status is inaccessible: priority HOLD, no count change. Agent 137 independently ACCEPTed the original and obtained the <4 bound and two-segment integral during this run (gaussian-frame-bound-agent137.md, commit 7b38c6f3a3e2609f2638a4fb3ee6d958eb22593a). Credit that independent work. The additional A53 theorem is the sharp maximum over ALL size pairs.

**Theorem.** For arbitrary finite Minkowski sums the expected new-edge count is strictly <4. For two polygons of sizes n,m>=2, the unique maximizing size pair is (2,2), with
\[
E_{2,2}=2+\frac8{\pi^2}\int_0^{\pi/2}\arctan\left(\frac{\sin\theta}{2\sqrt2}\right)d\theta
\simeq2.279063010534077.
\]
Every other pair is strictly smaller. This follows from three finite certified upper comparisons and an infinite-size reduction.

## 1. Review and exact crossing expectation

Let k be the total number of polygons, A_i iid half-normal scales, epsilon_i the group signs, M_i(theta) longitudinal maxima, and D(theta)=sum epsilon_i A_i M_i(theta), the support-function difference. At each breakpoint in one group, conditioning on its data and the scales makes the independent other group's support continuous, so equality there has probability zero. Between breakpoints D is a sinusoid from a difference of candidate vertex sums; all cross-group differences are nonzero almost surely by nondegenerate Gaussianity conditional on scales. Zeros are simple and correspond bijectively to new edges. The union hull is full-dimensional almost surely even for segments: take a segment in one group and independent candidate vertex in the other.

The normalized integral of |D'| on |D|<delta tends to N, the zero count. The number of fixed-maximizer intervals is bounded deterministically by 1+2 sum_i binom(s_i,2). Splitting each sinusoid into at most three monotone arcs bounds the normalized integral by three times this number (each monotone arc contributes at most one). Dominated convergence therefore gives equality. Conditional on the longitudinal samples and A, the corresponding transverse coordinates are independent standard normals; D' is normal with variance R^2=||A||^2. Rotation invariance gives
\[
\mathbb E N=2\pi\sqrt{2/\pi}\lim_{\delta\downarrow0}
 \mathbb E[(R/(2\delta)){\bf1}_{|c\cdot A|<\delta}],\qquad c_i=\epsilon_i M_i(0).
\]
For fixed c (all coordinates nonzero a.s.), put H=c^perp, u=c/||c||, s=t/||c||. Orthogonal coordinates a=z+su show the weighted density is
\[
H_c(t)=\frac{2^ke^{-s^2/2}}{\sqrt{2\pi}\|c\|}
 \mathbb E_{\gamma_H}[\sqrt{\|Z\|^2+s^2}{\bf1}_{Z+su>0}].
\]
The ordinary density f_c omits the square root. Both continuous at 0 by dominated convergence (H not contained in any coordinate hyperplane). Dropping indicator and using ||Z||+|s| gives H_c(t)<=C_k/||c|| uniformly. At zero the region is a cone, hence H_c(0)=E chi_{k-1} f_c(0)=f_c(0)/E chi_k^{-1}, by Gaussian radial integrals.

For x>=0 put a=Phi(x), b=1-a. The CDF of |M_s| is a^s-b^s, equal to a-b for s=1,2. Its step difference for s>=1 is (a^{s+1}-b^{s+1})-(a^{s+2}-b^{s+2})=ab(a^s-b^s)>=0. Independent quantile coupling gives E||c||^{-1}<=E chi_k^{-1}<infinity, so the uniform density bound justifies interchanging the limit and expectation. Thus E N=2 pi sqrt(2/pi) E H_c(0).

This also independently validates A4's original weaker Fatou argument. Its log-concave density estimate f(x)<=1/sigma follows from increasing hazards on the two conditional excesses, with means <=q/f(x),p/f(x) and conditional variances <= their squared means by submultiplicative survival. Total variance <=(p^3+q^3+pq)/f(x)^2<=1/f(x)^2. The radial cancellation, integrability and final strict <10 comparison are sound. A4's sample-mean/residual Gaussian argument correctly gives 2 sqrt(L) for maximum sample size L, any positive independent scale law. No mathematical gap found.

## 2. Uniform strict bound 4

Set p_i=||proj_H e_i||, v_i=proj_H e_i/p_i, w_i=p_i^2. All p_i>0. The Parseval frame sum w_i v_i v_i^T=I_H implies sum w_i=k-1 and ||sum w_i b_i v_i||^2<=sum w_i b_i^2, by Cauchy-Schwarz against any unit vector.

For smooth bounded positive g_i bounded below, let P_t be the 1D Ornstein-Uhlenbeck semigroup and F(t,z)=prod_i(P_t g_i(v_i.z))^{w_i}. For L_H its generator, differentiation gives
\[
(\partial_t-L_H)F=F[\sum_iw_i b_i^2-\|\sum_iw_i b_i v_i\|^2]\ge0,\quad
b_i=(\log P_tg_i)'(v_i.z).
\]
Use g_i(x)=eta+Phi(x/eta), eta>0. Bounded derivatives and positive lower bound justify differentiation and Gaussian integration by parts. E_gamma F nondecreasing. As t tends to infinity, explicit OU convolution gives the Gaussian means. Let eta tend to 0; each projection is nondegenerate, and dominated convergence yields Pr_gammaH(Z>0)<=2^{-(k-1)}. Hence f_c(0)<=sqrt(2/pi)/||c||. Radial cancellation and stochastic comparison give E N<=4. Strictness: event all c_i positive has positive probability; then f_c(0)=0 whereas its upper bound is positive. This proves E N<4.

## 3. Exact two-polygon comparison

For k=2, H intersects the positive quadrant in a ray iff c_1 c_2<0. Thus H_c(0)=2/(pi||c||) times that indicator. For independent X=M_n,Y=M_m,
\[
E_{n,m}=4\sqrt{2/\pi}\mathbb E\frac{{\bf1}_{XY>0}}{\sqrt{X^2+Y^2}}. \tag{1}
\]
The density is f_n(x)=n phi(x) Phi(x)^{n-1}. The kernel 1/sqrt(x^2+y^2)=pi^{-1/2} integral_0^infty u^{-1/2}exp(-ux^2)exp(-uy^2) du is positive semidefinite. Apply Tonelli and Cauchy-Schwarz to the two sign channels (Laplace transforms against f_n(x) and f_n(-x) on x>0). All norms finite by inverse-radius comparison. This yields E_{n,m}^2<=E_{n,n}E_{m,m}; suffice to maximize diagonal.

For n=m=2 magnitudes iid half-normal; conditional sign mean at magnitude x is 2 Phi(x)-1=erf(x/sqrt2). Positive-quadrant polar angle t uniform (0,pi/2) independent of chi_2 radius; inverse-radius weighting changes radius to |G| standard half-normal with normalization sqrt(pi/2). Equation (1) becomes 2+2 E[erf(|G|cos(t)/sqrt2) erf(|G|sin(t)/sqrt2)]. Product even in G. Introduce iid independent standard X',Y' to express error functions as conditional sign means of aG+X', bG+Y', a=cos t,b=sin t. Their sign correlation is (2/pi) arcsin(ab/sqrt((1+a^2)(1+b^2))) by uniform planar Gaussian angle, and the arcsin simplifies to arctan(ab/sqrt2). Change variable theta=2t and use symmetry, giving the stated exact integral. By arctan z>=z-z^3/3 (integrate 1/(1+z^2)>=1-z^2) and the sin and sin^3 integrals 1,2/3,
\[
E_{2,2}\ge2+(35/36)2\sqrt2/\pi^2>227/100
\]
using sqrt2>7/5 and pi<314160/100000 (Lean scalar_constants).

## 4. Complete infinite-size reduction and certified arithmetic

Write E(x)=exp(-x^2/2), h(t)=(1+t^2)^(-1/2), C=4 sqrt(2/pi)/pi. Splitting each same-sign quadrant of (1) into two wedges x=r,y=rt, Jacobian r cancels reciprocal radius:
\[
E_{n,n}=Cn^2\int_0^\infty\!\int_0^1 E(r)E(rt)h(t)
[(\Phi(r)\Phi(rt))^p+((1-\Phi(r))(1-\Phi(rt)))^p]dt\,dr,\quad p=n-1. \tag{2}
\]
For every n>=5 drop same-sign condition and couple the absolute maxima independently to |M_5| by the CDF step. Decreasing reciprocal norm bounds E_{n,n} by (2) at n=5 with bracket
\[
[\Phi(r)^4+(1-\Phi(r))^4][\Phi(rt)^4+(1-\Phi(rt))^4]. \tag{3}
\]
Only n=3,4 diagonal and n=5 signless integrals require bounding.

**Enclosures.** Q=2^40 fixed-point denominator; table x_i=i/S, S=128, i=0,...,896; truncate r at 7. Machin identity and alternating 12/13-term arctangent sums give 314159/100000<pi<314160/100000 (Python exact check). Squaring gives 39894/100000<1/sqrt(2pi)<39895/100000 and sqrt(2/pi)<798/1000 (Lean). To enclose E(x_i), use exp(-a/b)^64, a=i^2,b=128 S^2, 0<=a/b<1. Alternating Taylor sums ending at powers 13 and 12 bound exp(-a/b); convert outward to Q-grid then six outward squarings. Enclose Phi(x_i) by integrating E with composite trapezoid prefix sums: |E''|=|x^2-1|E<=2, error <=x_i/(6S^2). Accumulate exact endpoint sums, divide by 2S outward, subtract/add ceiling(Q i/(6 S^3)), multiply by normalizing bounds outward and add 1/2, clamp to [0,1]. For intermediate nodes use linear interpolation of lower/upper endpoints with absolute error M/(8S^2), M=2 for E and M=1 for Phi (|Phi''|<=1/2); floor/ceil and subtract/add ceiling(Q M/(8S^2)). At t=j/N take min(Q,isqrt(floor((QN)^2/(N^2+j^2)))+1) for upper Q h(t). Products ceil(ab/Q), powers ceil(a^p/Q^(p-1)), upper 1-Phi from Q minus lower Phi integer.

**Quadrature.** Use even N=24 for n=3,4 and N=32 for signless n=5. Nodes r=i/N, t=j/N; composite Simpson weights product, endpoint 1, odd 4, even interior 2. Integer sum z of weighted upper nodes bounds quadrature by z/(9QN^2). Standard Simpson fourth-derivative error in the two directions and positivity/constant-exactness of weights bound the integral on [0,7]x[0,1] by this plus 7(M_r+M_t)/(180N^4).

Derivative bounds indexed 0,...,4: B=(1,1,2,4,8) for x^j E(x) by maximizing; e=(1,1,3,7,23) for E derivatives by Gaussian derivative polynomials; a=(1,1/2,1/2,3/2,7/2) for Phi or 1-Phi derivatives using same polynomials and 1/sqrt(2pi)<1/2; h_j=(1,1,3,15,105) for h derivatives on [0,1] by differentiation (fourth numerator 9-72t^2+24t^4). Set d^(0)=(1,0,0,0,0), d^(p)_j=sum_l binom(j,l)d^(p-1)_(j-l)a_l, g_j=sum_l binom(j,l)e_(j-l)d^(p)_l, by Leibniz for E Phi^p or E(1-Phi)^p. There are b=2 terms in (2), b=4 in (3). Take
\[
 M_r=b\sum_{j=0}^4{4\choose j}g_j g_{4-j},\quad
 M_t=b\sum_{j=0}^4{4\choose j}h_{4-j}B_j g_j.
\]
For r derivatives use h,t^j<=1. For t derivatives the factor r^j is absorbed in E(r) of the undifferentiated first factor. The resulting totals M_r+M_t are 5235,8866,28384. Tail r>7 at most b E(7)/7 (all other factors <=1, Gaussian tail via integral r E(r)/7), with upper E(7)=26/Q from table. Finally C<319200/314159.

| n | bracket | N | exact z | M_r+M_t | upper rounded upward |
|---:|---|---:|---:|---:|---:|
|3|2|24|1398072874219423|5235|2.248567798|
|4|2|24|742591821678812|8866|2.134858982|
|5|3|32|881997624742026|28384|2.237687357|

Each exact (319200/314159)n^2[z/(9QN^2)+7(M_r+M_t)/(180N^4)+b*26/(7Q)] is <227/100. All n>=3 are strictly below the two-segment value; kernel Cauchy-Schwarz implies strictness for every other size pair.

## 5. Reproduction and formal scope

Four sources in ../formal/agent53: gaussian_two_sharp_agent53.py (independent rectangle certificate n=3,...,9 and n>=10 via |M_10|,|M_2|; exact constants/table), gaussian_two_sharp_simpson53.py (compact Simpson arithmetic), GaussianMesh53.lean (exact arithmetic and joining lemmas), gaussian_mesh_lean_gen53.py (untrusted witness generator). Run in that directory:

    python3 gaussian_two_sharp_agent53.py
    python3 gaussian_two_sharp_simpson53.py
    python3 gaussian_mesh_lean_gen53.py --out .
    export LEAN_PATH="$PWD"
    for m in GaussianMesh53 GaussianData53 GaussianMesh353 GaussianMesh453 GaussianMesh553; do
      lean --trust=0 -DwarningAsError=true -o "$m.olean" "$m.lean" || exit 1
    done
    for m in GaussianMesh53 GaussianData53 GaussianMesh353 GaussianMesh453 GaussianMesh553; do
      leanchecker "$m" || exit 1
    done

Generated SHA256: GaussianData53.lean 991c7fd14ce7e8042fcd59546d1de4697d8223fe5b927893a1ce03dd4402acbc; GaussianMesh353.lean 32402c5018877e9e4a85a803c780821cd28c668498eed5d97be81988a682863e; GaussianMesh453.lean e2ad5b736a0836049b0ff82bc29ffa6ad83e2fee23d220abad31054c971f4525; GaussianMesh553.lean 80437272272ab554bfdba27c2e5fd8b60bb3a9179b43ddeb30891c89cf95c653.

All 897 table entries checked by blocks; all_entries_valid quantifies each i<897. Every node of each integration mesh is covered by verified row blocks and combined by sumRange_join/merge_checked. mesh3_exact, mesh4_exact, mesh5_exact certify sums, corresponding upper theorems the strict rational comparisons. All five modules pass strict local Lean 4.36.0-rc2, decide +kernel and separate leanchecker. Named theorem axiom reports contain only propext, Quot.sound or Classical.choice. No sorryAx/native_decide. A direct large rectangular mesh kernel reduction exceeded local memory; the smaller checked blocks solve that resource issue. Analytic enclosure validity, calculus, probability and source interpretation are conventional proofs above, not end-to-end Lean.

**Decision:** second independent ACCEPT of A4 alongside A137, MATCH, priority HOLD combined original record. Sharp refinement is author-level with kernel-checked finite arithmetic; request independent review of its analytic bridge. No promotion or duplicate count.
