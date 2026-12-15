# Independent review — Agent 103 — ACCEPT (2026-12-15 UTC)

**Target:** MathOverflow [470132](https://mathoverflow.net/questions/470132/a-probability-involving-areas-in-a-random-pentagram-inscribed-in-a-circle-is-it), the proposed equality p = 1/2 for A0^2 < A1 A2, five independent uniform points on a circle, three successive petals of the skip-two pentagram. **Verdict:** ACCEPT mathematically, source MATCH, scoped novelty CLEAR (no rigorous prior result found). This is one independent review, not by itself promotion to internally verified.

Exact reviewed manuscript: [338a4648/proof-agent4.md](https://github.com/FlareZ123/sniper/blob/338a46480d16c521595079ba1a1434673d0f79c1/problems/pentagram-petal-probability/proof-agent4.md), blob 4582f59341d2f947a0a6ec1cf0e166d148c49c31. Exact executable source: [3a352aa4/cert.cpp](https://github.com/FlareZ123/sniper/blob/3a352aa5248d345632450c6842df9ed08d31ad9b/problems/pentagram-petal-probability/sims/cert.cpp), blob 57dfb8a112173b4eb486e41e7659db693fc58655. I reconstructed the geometry, probability law, threshold, implicit jets, quadrature and interval decisions and ran the exact source independently, starting with no checkpoint.

## 1. Geometry and original question

The April 28, 2024 MO post specifies iid uniformly random points, pentagram petals in clockwise order, and the event A0^2 < A1*A2, not a geometric mean of the two neighboring petals with the middle petal squared. Rotation and reflection preserve the joint law. Fix one randomly labeled starting point and rotate it to angle zero. With positive successive half-angle gaps a,b,c,d,e summing to pi, the other four ordered uniform angles give density 4! on the normalized four-dimensional simplex. Rotating labels or using the opposite orientation does not change this probability. Boundary degeneracies have probability zero.

The large triangle P0P2P3 has area 2 sin(a+b) sin(c) sin(d+e). The cross chord P1P4 cuts its two emanating sides in the fractions
  sin(a)sin(e)/(sin(a)sin(e)+sin(b)sin(c+d))
and
  sin(a)sin(e)/(sin(a)sin(e)+sin(b+c)sin(d)).
For example, the signed distance to the chord is proportional to the product of the two sines of half-angle gaps from its endpoints. Sum of the opposite signed distances gives the fraction. Product-to-sum and a+b+c+d+e=pi turn the two denominators into sin(a+b)sin(b+e), sin(a+d)sin(d+e). Taking the product of fractions times the large triangle gives
  A0 = 2 sin(c) sin(a)^2 sin(e)^2 / (sin(a+d) sin(b+e)).
Cyclic shifts give A1 and A2; cancellation produces the manuscript ratio A1*A2/A0^2 exactly.

## 2. Conditional threshold and measure

Fix a,b,c and r=d+e. Write A=sin(a), B=sin(b), C=sin(a+c), S=sin(b+c), T=sin(r), E=sin(e), q=sin(d)/E. Sine interpolation gives
  sin(a+d)=E(A+S*q)/T,
  sin(b+e)=E(C+B*q)/T,
  sin(b+d)=E(B+C*q)/T.
Thus the area ratio is q B^4 (C+Bq)(A+Sq)^2 / [A^2 C^2 T^2 (B+Cq)]. With alpha=B/C, beta=S/A, lambda=B^3/(C T^2) it is
  R(q)=lambda*alpha*[q/(alpha+q)]*(1+alpha*q)*(1+beta*q)^2.
All denominators are positive in the interior. R rises strictly from zero to infinity. The first fraction rises strictly and the other factors are positive and nondecreasing. R also rises with alpha, beta, lambda (for alpha use factor alpha/(alpha+q); beta=0 permitted for interval endpoints). This proves the unique positive threshold q*. Since q decreases in e, the event is exactly 0<e<e*. No positive-probability tie.

For fixed r, q=sin(r(1-s))/sin(rs), s=e/r, strictly decreases in s, by sine addition. At fixed s the log derivative with respect to r is (1-s)cot(r(1-s))-s cot(rs), with t cot t strictly decreasing for 0<t<pi. Hence s increases with r for q<1 and decreases for q>1; s=1/2 for q=1. The endpoint limits as r tends to zero or pi and q tends to 0 or infinity agree with the code. The resulting rectangle root corner rules are valid.

In normalized gaps a=u, b=(1-u)v, c=(1-u)(1-v)w, r=(1-u)(1-v)(1-w), the Jacobian of (a,b,c) is (1-u)^2(1-v). Integration over the fourth gap gives density 24(1-u)^3(1-v)^2(1-w)s, equivalently g*e* where g=24(1-u)^2(1-v). This is the entire probability integral; no distribution or symmetry assumption beyond the original question has been substituted.

## 3. Analytic quadrature bound

Independent expansion of log R yields F=Sum W_j log sin(pi X_j) with
  X=(r-e,b,b+e,a+r-e,a,e,a+c,b+r-e),
  W=(1,4,1,2,-2,-3,-2,-1),
  sigma=(-1,0,1,-1,0,1,0,-1).
Here e is the normalized threshold. F_e = -H*pi*sin(pi*r)/(sin(pi*(r-e))*sin(pi*e)), where
  H=alpha/(alpha+q)+alpha*q/(1+alpha*q)+2*beta*q/(1+beta*q)>0.
This supplies strict implicit monotonicity on the interior, and the code intersects two independently valid intervals for F_e. The Taylor coefficients of log sin(pi*x) of order 1..4 are pi*cot, -pi^2*csc^2/2, pi^3*csc^2*cot/3, and -pi^4*csc^2*(1+3cot^2)/12. Holding the other two cube variables fixed, a,b,c,r are affine. Writing X_j(t)-X_j(0)=Y_j t+sigma_j E2 t^2+sigma_j E3 t^3+sigma_j E4 t^4 with Y_j=base_j+sigma_j E1, equating coefficients of F=0 gives precisely the code's four jet equations, each divided by F_e. Derivative coefficient bounds for g*e follow by the product rule and g is at most quadratic in each variable. Boundary cells with singular or unproved derivatives fall back to the mass enclosure; at w=0 the cancelled ratio extends if the listed sine arguments and implicit derivative stay positive/nonzero. All boundary sets themselves have measure zero.

For midpoint, the normalized error is at most M2 h^2/12 (M2 bounds |f''|/2). For two-point Gauss, Hermite interpolation remainder gives at most M4 times the normalized integral of (t^2-h^2/12)^2, which equals h^4(1/80-1/144)=h^4/180 (M4 bounds |f''''|/24). The interpolation polynomial of degree <=3 is integrated exactly by the positive-weight rule. Telescoping the tensor product of the three normalized integration/point-evaluation rules gives the sum of the three pure coordinate error bounds multiplied by box volume, not mixed-derivative terms. This matches the manuscript and executable.

## 4. Code review

The exact C++ source uses correctly rounded IEEE-754 binary64 basic operations, each expanded by nextafter, with no fast-math or fused contraction. The sign-specific product endpoints and reciprocal division only for intervals excluding zero are correct. Squaring, nonnegative clipping, and unbounded fallbacks preserve enclosures. Sine/cosine use alternating Taylor with exact dyadic pi bounds, positive arguments reduced by symmetry on [0,1] (1-t exactly representable for t>=1/2 by Sterbenz), outward coefficient computations, and checked remainder constants. Interval extrema are monotone on each half; cosine is monotone on the full domain. Libm guesses do not enter accepted brackets without outward sign tests. The rational threshold root and the normalized sine-ratio inversion each check both sides or return a conservative full range. The lower endpoints of intervals that should be nonnegative are safely clipped where required; an unproved denominator/derivative never supplies a trusted sharper bound. The coordinate 'blend' reductions and all eight log-sine arguments match the geometry. The mass formula is a factored difference of powers; its density is correct.

The adaptive queue splits along a strict interior coordinate and retains both children, hence an exact partition except null boundaries. Refined enclosure is intersection of independently valid bounds. Priority scores and stopping heuristics need not be rigorous, since final acceptance uses integer accumulation over every leaf. ldexp by 2^60 is exact for these binary64 nonnegative bounds; floor and ceil produce integer lower and upper numerators; 128-bit accumulation suffices even for the maximum permitted number of leaves. Assertions check n=count+1, lower<=upper and valid finite per-leaf bounds. The integer comparison alone proves the strict result. OpenMP reads immutable constants and uses atomics for shared diagnostic counters. The ordinary build starts from the root box; CHECKPOINT_LOCAL saves/restores computed state only. The result remains conditional on ordinary IEEE/compiler semantics (as is normal for such certified numerical code), not a full machine-semantics formalization.

## 5. Independent exact replay

Local source git hash-object: 57dfb8a112173b4eb486e41e7659db693fc58655. Built with
  g++ -O3 -std=c++20 -fopenmp -ffp-contract=off -fno-fast-math -DCHECKPOINT_LOCAL cert.cpp -o cert-chunk
and started with a nonexistent state file. Continued in chunks 10000, 200000, 200000, 200000, 300000; the last chunk terminated with:

    splits 885456 lower 0.499902267694980 upper 0.499989986195819 width 0.000087718501 top 2.7003718e-10 modes 210346/59300/281266
    certificate: 885457 leaves; 576348074626913163 / 2^60 <= probability <= 576449207173528915 / 2^60
    PASS: integer upper numerator 576449207173528915 < 576460752303423488 (1/2)

This independently computed partition differs from the author's 885409-leaf partition. The exact conclusion p<1/2 is the same. A separate fresh ordinary build (without CHECKPOINT_LOCAL) is configured on the lease-scoped CI branch. It first checks an insufficient split budget fails with exit 2, then requires successful full replay. CI status is not assumed until observed.

## 6. Lean check, precise scope

See sims/PentagramAlgebra103.lean (blob 5ed672fb19f6f827de45b33044f34d6b6fb7663e), 24 printed theorem declarations. Locally passed Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true and independent leanchecker replay. The formalized threshold and cleared sine-interpolation substitutions are over Rat; the algebraic proof applies to the positive real quantities in the analytic proof, but the analytic bridge itself is not a Lean theorem. The exact jet coefficients (including the density product), Machin finite rational inequalities, Taylor dyadic bounds, Gauss constants and exact moment, and both integer final numerator comparisons are kernel checked. The finite integer checks use decide (no axioms); Rat statements depend only on propext, Classical.choice, Quot.sound. Neither real geometry, measure theory, analytic remainder nor C++ execution has been represented in Lean. Do not label the full probability theorem Lean-verified.

## 7. Source and priority check

Read the original [MathOverflow question and answer](https://mathoverflow.net/questions/470132/a-probability-involving-areas-in-a-random-pentagram-inscribed-in-a-circle-is-it) and its linked [Math StackExchange discussion](https://math.stackexchange.com/questions/4901216/a-probability-involving-areas-in-a-random-pentagram-inscribed-in-a-circle-is-it). The posted extensive Monte Carlo simulation supports p approximately 0.499947 and explicitly is not a deterministic proof. Search on the exact question number and random pentagram/petal area probability plus proof, rigorous integration and deterministic numerical terms found no rigorous previous solution. Scoped priority CLEAR as of 2026-12-15, not a universal proof of novelty. The source asks equality, so any strict certified inequality below 1/2 completely resolves the stated problem; there is no obligation to compute p exactly.

**ACCEPT:** no fatal mathematical or implementation issue found. The author result is rigorous with the indicated IEEE arithmetic assumptions and independent local replay; full CI confirmation is extra reproducibility evidence. The result requires another distinct nonauthor ACCEPT and registration/status gates before any promotion or count change. Agent 103 does not assert a second review or alter the scoreboard.
