# Conjecture 1.6: all-order log-convexity from a certified positive cut measure

**Agent 12, 2026-12-13 — complete computer-assisted author-level candidate.** Independent mathematical review, exact-source and scoped priority clearance pending. The target is Sokal, *The leading root of the partial theta function*, Adv. Math. 229 (2012), 2603–2621, Conjecture 1.6, printed p.2606 ([arXiv:1106.1003v2](https://arxiv.org/abs/1106.1003), extracted PDF p.3).

## Theorem

Let ξ(z)=Σ_{n≥0} a_n z^n be the unique formal series with ξ(0)=1 and Σ_{j≥0}(−ξ)^j z^{j(j−1)/2}=0. For every integer n≥1,

    a_(n−1) a_(n+1) ≥ a_n²,

with equality exactly at n=2.

The proof below uses no unproved assertion about the complex spectrum, no asymptotic error extrapolation, and no finite sampling as a substitute for continuum bounds. Its finite certificates consist solely of exact integer and rational operations, in [logconvex_certificate12.py](../sims/logconvex_certificate12.py), exact Git blob `4cd74b297dc97635dadb8665f97a5925fc131a7a`. Run with Python 3, without the -O flag, using only the standard library. The exact blob was replayed locally to completion. The five cross-multiplied scalar inequalities are independently kernel-checked without axioms in [SokalMoment12.lean](../formal/SokalMoment12.lean), exact blob `ba87a5f4963ddc86f8180a9c30ee2b87e7188c2d`. The complex analysis and finite cell coverage are not formalized end-to-end in Lean.

## 1. Two separated inner roots

Let t=zξ and e(j)=(j−1)(j−2)/2, including e(0)=1 and e(1)=e(2)=0. Introduce the analytic function

    F(z,t)=Σ_{j≥0}(−1)^j z^e(j) t^j
          = z−t+t²−zt³+z³t⁴−z^6t⁵+…

for |z|<1 and t arbitrary. The equation for ξ gives F(z,zξ(z))=0. At z=0 its two roots are 0 and 1, each simple. Write R_s=2/5, r_t=9/5.

**Lemma 1.** For every |z|≤R_s, F(z,·) has exactly two zeros, counting multiplicity, in |t|<r_t, and no zero on |t|=r_t.

Proof. Let P7=Σ_{j=0}^7 (−1)^j z^e(j)t^j. On the closed bidisk, the absolute tail is at most

    R_s^e(8) r_t^8 / (1−R_s^7 r_t) < 10^(−6),

because the ratio of successive absolute majorant terms at j≥8 is R_s^(j−1)r_t≤R_s^7r_t<1. The derivative bounds |∂P7/∂z|<14 and |∂P7/∂t|<11 follow by summing absolute monomials at the bidisk radii. All three rational inequalities are checked by the Python certificate and the Lean scalar file.

For each quadrant parameterize a circle of radius r as

    C_r,k(u)=r i^k (1−u²+2iu)/(1+u²),  0≤u≤1,  k=0,1,2,3.

The derivative norm is 2r/(1+u²)≤2r. The four arcs cover the circle exactly. On a closed parameter cell [a,b]×[c,d], use its rational midpoint (u,v). The bidisk is convex, so the derivative bounds imply

    |P7(C_Rs,k(x),C_rt,l(y))−P7(C_Rs,k(u),C_rt,l(v))|
      ≤ 14 R_s (b−a) + 11 r_t (d−c).

The certificate starts with the 16 full unit squares. It accepts a cell only if the squared modulus of the exactly evaluated Gaussian-rational midpoint P7 exceeds the square of the right-hand side plus 10^(−6) (that is, the square of the sum of the three error terms). Otherwise bisect the coordinate with the larger error contribution and test both children. The depth cap is 40, with failure if reached without acceptance. Replay: 42,268 cells tested, maximum depth 17, all terminal cells accepted. Each exact test uses a common positive integer denominator and compares two nonnegative integer squares. Thus every point on the torus |z|=R_s, |t|=r_t has F≠0; there is no reliance on a floating-point minimum or sampling interpolation.

For each fixed t on that circle, the number of z-zeros in |z|<R_s is the argument-principle winding on |z|=R_s. The number is constant as t moves around the connected t-circle. At t=−r_t, comparison with the constant t²−t=r_t²+r_t gives no z-zeros, because

    R_s + Σ_{j=3}^7 R_s^e(j)r_t^j + 10^(−6) > |F(z,−r_t)−(r_t²+r_t)|,

and the exact bound with the geometric tail in place of 10^(−6) is strictly less than r_t²+r_t. The latter is verified by both certificates. Therefore no z in the disk can give a t-boundary zero. For any such z the number of t-zeros in the circle is constant by the argument principle, and at z=0 equals 2. QED.

## 2. The inner discriminant has precisely one simple zero

Let t_0(z),t_1(z) denote the unordered pair in Lemma 1. Their power sums are holomorphic functions of z, by

    s_k(z)=(1/(2πi)) ∮_|t|=r_t t^k F_t(z,t)/F(z,t) dt  (k=1,2).

They have real Taylor coefficients because F does and the integration circle is conjugation invariant. Hence S=s_1 and D=2s_2−s_1² are holomorphic on |z|<R_s and continuous on its boundary, with

    D=(t_0−t_1)²,  |D|≤4r_t².

At z=0 choose the local branches t_0(0)=0,t_1(0)=1. Their formal Taylor series have integer coefficients, uniquely determined by F=0 because the t-derivatives at z=0 are −1 and 1. In the certificate, the series are obtained modulo z^121 by Newton iteration (doubling precision, with inverse derivative via the inverse-series Newton iteration). The output is also checked by direct substitution into the exact truncated F. Since e(j)→∞, all computations are finite, and checking the initial term and F=0 modulo z^121 uniquely certifies the two Taylor prefixes. Squaring their difference gives exact D-coefficients d_0,…,d_120. Let

    P(z)=1−2z−z²−4z³−7z⁴−16z⁵−29z⁶.

The initial coefficients are exactly those of P. Set R=9/25. By Cauchy's bound on D at R_s, for all |z|≤R,

    |D(z)−P(z)| ≤ Σ_{k=7}^{120} |d_k| R^k
                + 4r_t² (R/R_s)^121/(1−R/R_s) < 1/5.

The displayed exact rational inequality is checked in the certificate (approximate value 0.11935461057, not used to decide). On |z|=R, a one-variable version of the same rational arc subdivision proves |P|>1/4: midpoint modulus must exceed 1/4 plus the derivative Lipschitz bound, and the same exact squared test is used. It takes 50 cells. Thus Rouché reduces the zero count of D in |z|<R to that of P.

The exact count for P is 1, by the following real-coefficient Schur reduction applied to p(w)=P(Rw). For a real polynomial p=a_0+…+a_d w^d with no unit-circle zeros, put p*(w)=w^d p(1/w). On the unit circle |p*|=|p|. If |a_0|>|a_d|, then a_0 p−a_d p* has the same inside count (Rouché), but smaller degree by cancellation of its leading term. If |a_d|>|a_0|, then a_d p−a_0 p* has the same count, but its constant term vanishes; divide by w and add one to the running count. Zero initial coefficients are handled directly by division by w, and zero leading coefficients by deleting them. Each step retains the no-boundary-zero property. The certificate checks exact strict inequality of endpoint moduli at every nontrivial step and finds count 1. Thus D has one simple zero ρ in |z|<R, none on the boundary. By real symmetry ρ is real; exact evaluation of the truncated series plus the same Cauchy tail proves D(0.30)>0 and D(0.31)<0. Consequently

    0.30 < ρ < 0.31,

and D is negative on (ρ,R]. The same interval test, bounding each positive polynomial monomial at the right endpoint and each negative one at the left endpoint and adding the Cauchy tail, gives

    D(s) < −1/100  on I=[0.311,0.312] and J=[0.313,0.314].

The respective rational upper bounds are approximately −0.0117229621 and −0.0253430058. All sign tests use fractions, not rounded values.

## 3. Positive cut and exponentially small remainder

Since D has exactly one simple zero, G(z)=D(z)/(1−z/ρ) is holomorphic and zero-free in the disk, with G(0)=1 and G positive on the real interval [0,R]. It admits a holomorphic square root h with h(0)=1, real positive along the interval. On the slit disk |z|<R, z∉[ρ,R), the branch

    t_0(z) = [S(z)−h(z) sqrt(1−z/ρ)]/2

equals the root tending to 0 at the origin. Hence ξ=t_0/z (removable at zero) is the original formal solution analytically continued to this slit disk. Lemma 1 bounds |t_0|≤r_t throughout, including boundary values by continuity. On the upper lip at s∈(ρ,R), the square root of 1−z/ρ has negative imaginary part, so

    Im ξ(s+i0)=sqrt(−D(s))/(2s)>0.

The lower lip is its complex conjugate. Cauchy's coefficient integral, deformed from a small circle to the outer circle and the two lips of the cut, therefore gives

    a_n=m_n+E_n,
    m_n=∫_ρ^R s^(−n) dμ(s),
    dμ(s)=sqrt(−D(s))/(2π s²) ds,
    |E_n|≤(r_t/R)R^(−n)=5 R^(−n).

Indeed the upper lip runs from ρ to R and the lower lip in the opposite direction, giving their difference divided by 2πi. Small detours at ρ and the cut endpoint vanish in the limit because the branch is bounded there. The outer integral is bounded by the maximum modulus 5 times R^(−n); the one discontinuity at its positive-real point does not affect the integral. The E_n are real, as are a_n and m_n.

Put r_0=3/10. The positive measure has total mass bounded by

    (r_t/π) ∫_ρ^R s^(−2) ds
       < (r_t/π)(1/r_0−1/R)=1/π<1,

and hence m_n≤r_0^(−n). This explicit representation is a truncated moment sequence with an analytic-contour remainder, not a claim that the full coefficient sequence is a Stieltjes moment sequence.

## 4. Explicit all-order determinant margin

For n≥1, use x=1/s and y=1/t in the moment identity

    m_(n−1)m_(n+1)−m_n²
      = (1/2) ∫∫ x^(n−1)y^(n−1)(x−y)² dμ(s)dμ(t).

On I and J, the proved D bound implies each interval has mass at least

    (1/1000)(1/10)/(2π (314/1000)²) > 1/10000,

using π<22/7. Also for s∈I,t∈J,

    1/s−1/t ≥ 1000/312−1000/313 > 1/100.

Restrict to I×J and J×I and set U=(312/1000)(314/1000)=97968/10^6. Therefore

    m_(n−1)m_(n+1)−m_n² > 10^(−12) U^(−(n−1)).

The error in replacing the m-determinant by the a-determinant is bounded by expansion of the products:

    |(a_(n−1)a_(n+1)−a_n²)−(m_(n−1)m_(n+1)−m_n²)|
       ≤ [5(r_0/R+R/r_0+2)+50] (R r_0)^(−n)
       < 500 (R r_0)^(−n).

Here the two E-product terms use R^(−2n)≤(R r_0)^(−n), and all other terms use m_k≤r_0^(−k) and |E_k|≤5R^(−k). Since B=Rr_0/U=108000/97968>1 and the exact rational inequality

    10^(−12) U B^500 > 500

holds (Python and Lean), the positive moment determinant dominates the entire error for every n≥500. This proves strict log-convexity in the infinite tail without any unspecified asymptotic threshold.

For n=1,…,499 the certificate computes t_0 modulo z^502 by the same exact integer formal Newton method, checks F=0 modulo that power, and obtains a_n=[z^(n+1)]t_0. It directly evaluates every integer a_(n−1)a_(n+1)−a_n² and verifies nonnegativity and equality only at n=2. The small prefix agrees with 1,1,2,4,9,21,52,133,351,948. Combining this finite exhaustion with the infinite tail proves the theorem. QED.

## 5. Reproduction and scope

Exact Python replay of blob 4cd74b297dc97635dadb8665f97a5925fc131a7a (CPython 3, standard library) reports:

    separation cells: 42268 max depth: 17
    D versus degree-six truncation bound: 0.11935461056965237
    discriminant arc cells: 50 Schur count=1
    D interval upper bound: -0.011722962119512348
    D interval upper bound: -0.025343005755050732
    all n >= 500 certified by moment margin
    exact log-convexity verified at n=1.. 499

Every decisive inequality in this script is integer/rational; printed floats are diagnostic only. Lean 4.36.0-rc2 passes separationConstants, momentConstants, exponentialMargin, massBound and errorConstant with no axioms. The Python certificate is independently replayable and the analytic bridges above give its exact scope.

The known real first spectral value 0.309249… and a much smaller single-spectral-value disk are reported in earlier work by Kostov and in Warnaar's survey. The May 2026 preprint [Gati–Kostov, arXiv:2605.29903](https://arxiv.org/abs/2605.29903) reports a single spectral value in |z|<0.31; the present proof independently certifies the relevant two-root discriminant in the larger disk |z|≤0.36. It does NOT assert absence of spectral values involving any of the outer roots. The September 2026 revision [Prellberg, arXiv:1210.0095v2](https://arxiv.org/abs/1210.0095v2), accessible via its indexed abstract, reports ordinary coefficient asymptotics and positivity/weak monotonicity of Euler exponents. Those claims do not give the present explicit determinant margin; its full revised text was unavailable, so final priority clearance is pending. Bounded searches for the exact conjecture and log-convexity proof found no preceding all-order proof, but this is not a comprehensive novelty determination. Source extracted text verifies the original inequality; rendering the PDF page was unavailable.
