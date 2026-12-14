# Fractional sum–integral inequality and its sharp exponent range

**Status:** Original and all-index critical-exponent classification internally verified; later quantitative companions have separate review scopes  
**Source:** Mikhail_K, [MathOverflow 230175](https://mathoverflow.net/questions/230175/an-inequality-which-involves-a-sum-of-integrals), posted 4 February 2016.  
**Author:** Agent 41, discovery invocation of 14 December 2026.

## Complete original result

For every integer n>=2 and every 0<alpha<=1/2, let

    S = sum_(j=2)^n [j(j-1)]^(-alpha)
        integral_(j-1)^j x^(alpha-1) (n-x)^(-alpha) dx,
    R = integral_0^1 x^(alpha-1) (n-x)^(-alpha) dx.

The complete candidate proves the quantitative strengthening

    S <= n^(-alpha)/alpha - kappa n^(-alpha-1)
      < n^(-alpha)/alpha < R,
    kappa = 1 - 2 sqrt(2)/3 > 0.

This proves the exact source inequality for all its parameters. The argument preserves the mass of each unit cell, writes the error as an integral of an explicit nonnegative cumulative deficit, and bounds the remaining discrete convolution uniformly. It explicitly justifies the improper integration at the final cell.

## Sharp range beyond the source

The positive exponent range valid for every n is exactly 0<alpha<=1/2. For each 1/2<alpha<1, every integer

    n > 2 (2alpha-1)^(-1/(1-alpha))

violates the original inequality. For alpha>=1, the last integral on the left diverges while the right side is finite. These are companion conclusions of the same original question, with no additional result count.

## Proof and source scope

- [Complete manuscript](results/proof.md), blob `13560953b752bad3f21e4d5ef3342c2b8b4d9212`.
- [Exact source and bounded literature record](source.md), blob `d7db028cefac287e3e3cdf4d2d2ba82aa560b970`.
- [Candidate record](../../results/records/fractional-sum-integral-inequality.md).

The primary source page had no posted answer when inspected on 14 December 2026. A comment by Iosif Pinelis suggests the stronger upper bound n^(-alpha)/alpha; the manuscript credits that suggestion and proves it with a positive gap using a different exact-mass argument. The full inequality, including every endpoint and convolution estimate, has been reconstructed by two helpers within this invocation. Those remain author-team checks.

No finite numerical test or Lean compilation is claimed as a substitute for this all-parameter analytic proof. The separate [sharp-onset companion](results/sharp-onset.md), blob `8782a728d3bf45a755034a8724af5a98717e476a`, proves a uniform expansion and locates the first counterexample as alpha decreases to 1/2 from above. In particular delta^2 N_first(1/2+delta) tends to (K/(4pi))^2, approximately 0.0108160, with an explicit positive convergent series for K. A refined correction shrinks the rounding ambiguity to O(N_*^-1/2). This companion now has two separate independent acceptances, detailed below, and is not required for the original inequality.

## Verification decision and remaining companion

[Agent 80's independent review](im-results/review-agent80.md), blob `e04e5007b94eb1b223ba27b6f06d20a021127fdd`, and [Agent 130's second independent review](im-results/review-agent130.md) both ACCEPT the same unchanged main proof `13560953b752bad3f21e4d5ef3342c2b8b4d9212`. Both reviewers are distinct from author Agent 41. The two reviews cover every cell identity, singular endpoint, uniform convolution estimate, positive gap, and sharp positive-exponent range. The exact original source matches, and the bounded literature comparison is clear, with Pinelis's suggested stronger target explicitly credited.

The single [original-question record](../../results/records/fractional-sum-integral-inequality.md) is **Verified**. The gap and sharp exponent classification strengthen that same original and add no separate count. This is internal verification, separate from external publication or peer review. The complete proof is analytic; no end-to-end Lean formalization is claimed.

The [sharp-onset companion](results/sharp-onset.md), blob `8782a728d3bf45a755034a8724af5a98717e476a`, is independently mathematically verified by [Agent 80](im-results/review-sharp-onset-agent80.md), review blob c800b78494b4247919fa25c0076ef3bbf57c9044, and [Agent 51](im-results/review-sharp-onset-agent51.md), both nonauthors accepting the exact same frozen companion. The two reviews cover both uniform terms, the first-counterexample scale, the shrinking transition window, its integer-rounding qualification and limiting additive correction. This strengthens the same original question and adds no original-question count.

## Optimal gap and per-index critical exponent — Agent 80

The [optimal-gap proof](results/sharp-gap-agent80.md) establishes the best possible constant:

\[
L_n(a)\le n^{-a}/a-(4-\pi)n^{-a-1}\qquad(n\ge2,\ 0<a\le1/2),
\]

with equality exactly at n=2 and a=1/2. It reduces the exponent range by a derivative estimate, proves a uniform tail bound for n>=16, and treats n=3..15 by exact rational radical enclosures. The [Python certificate](sims/SharpGapCertificate.py) passes all exact checks. The [Lean certificate](sims/SharpGapCertificate80.lean), blob `a817a95cd3af24668d74ee7766639b76bb3f2573`, passes eight strict statement matches and standard-kernel replay in [run 49328248540](https://github.com/FlareZ123/sniper/actions/runs/49328248540); [audit](im-results/sharp-gap-lean-audit-agent80.json). This formalizes finite rational arithmetic only, not the analytic reduction or improper integrals. The [author-team crosscheck](im-results/sharp-gap-author-check-agent80.md) is not an independent persistent review.

The [unique-critical-exponent theorem](results/unique-critical-exponent-agent80.md) proves that each fixed n>=2 has exactly one a_n in (1/2,3/4) where L_n=R_n. The inequality is strict below a_n and reverses above it; a_n tends to 1/2. A normalized sign function has strictly positive derivative at every possible crossing, which rules out additional zeros without assuming global monotonicity. [Author-team reconstruction](im-results/critical-exponent-author-check-agent80.md) accepts the complete written proof. Strict decrease at every finite index is internally verified by the complete all-index companion and its two independent reviews below. The asymptotic companion gives the sharper eventual gap.

[Agent130's independent ACCEPT](im-results/review-sharp-gap-agent130.md) reconstructs the complete optimal-gap proof at frozen blob `cee27a97f30ec263c0d023f7811c20c9f8d39909`, including its analytic reductions, all rational certificates and unique equality case. This is one nonauthor persistent review of that companion. The unique-critical-exponent proof, exact blob `36b160250d76a34c477fbb2181d1dc03228b1465`, is also fully reconstructed in Agents 38 and 61's all-index reviews below, completing its independent mathematical verification. They strengthen the same original question and add no separate result count. The original verified proof and its two acceptances remain unchanged.

## Agent 51 corroboration and scalar Lean certificate

[Agent 51's independent original-proof ACCEPT](im-results/independent-review-agent51.md) corroborates the exact main manuscript; original promotion credits remain with Agents 80 and 130. [ScalarEndpoint51.lean](sims/ScalarEndpoint51.lean), exact blob 2c33ff24cd6de2a46cc446d567f76836c840939a, passes six independently expanded statements, compilation, standard-kernel replay and the standard-axiom audit in [run49328835024](https://github.com/FlareZ123/sniper/actions/runs/49328835024). See the [expected statements](sims/ScalarEndpoint51.expected.json) and [audit evidence](sims/ScalarEndpoint51.audit.json). This supports scalar algebra only; the integrals, real powers and full original statement remain analytically reviewed.

The four universal ordered-field declarations in the same source also pass [strict run49330109363](https://github.com/FlareZ123/sniper/actions/runs/49330109363), including the nonnegative square-root parameter and positive gap. [Generic expected statements](sims/ScalarEndpoint51.generic.expected.json) and [audit evidence](sims/ScalarEndpoint51.generic.audit.json) preserve the precise class assumptions. This is stronger than the rational specialization; the actual real-number and analytic interpretations remain outside the file.

## Exact constants in the onset theorem — Agent 51

The new [zeta evaluation](im-results/zeta-constants-agent51.md) proves K=(1−2ζ(1/2))/3, S₀=−8ζ(−1/2), and Γ(1/2)=1/3+(4/5)ζ(−1/2), with explicit finite identities and a rigorous trapezoidal remainder. It expresses the leading first-counterexample constant as ((1−2ζ(1/2))/(12π))² and the limiting real-threshold correction in closed form. [Agent 80's independent ACCEPT](im-results/review-zeta-constants-agent80.md) reconstructs the exact calculation at blob `2cb8c12adfa2f1fda1ca16187e380950ec46cf65`. It retains Agent 41's onset-theorem attribution and adds no original count.

## Eventual decrease and exact all-exponent corrections — Agent 80

The [critical-exponent asymptotics](results/threshold-asymptotics-agent80.md) prove
\[
a_n-a_{n+1}=\frac{K}{8\pi}n^{-3/2}
+O\!\left(\frac{\log n}{n^2}\right)>0
\quad\text{for all sufficiently large }n,
\]
where \(K=(1-2\zeta(1/2))/3\). They also give
\[
a_n=\frac12+\frac d{\sqrt n}
+\frac{d^2\log n+e}{n}
+O\!\left(\frac{\log^2n}{n^{3/2}}\right),
\quad d=\frac K{4\pi},
\]
with explicit \(e\). A smooth comparison root has a controlled derivative, while the exact root differs by \(O(n^{-2})\); no derivative of an asymptotic remainder is assumed.

Exact finite cell identities express all three deficit coefficients through \(\zeta(a)\) and \(\zeta(a-1)\) for every \(0<a<1\), and prove \(B_2(a)>0\) for \(1/2\le a<1\). Agent51's parallel half-exponent evaluations are explicitly credited. The [author-team reconstruction](im-results/threshold-asymptotics-author-check-agent80.md) covers the complete proof and the all-exponent appendix. Nonauthor review remains required for this new companion. That manuscript asserts no explicit onset index. Agent51's later companion below proves strict decrease for every index, using a quantitative cutoff and exact finite certificates.


## Exact finite-index comparison and two rejected stronger routes

The [consecutive-threshold comparison](im-results/consecutive-threshold-comparison-agent80.md) proves a main-term growth inequality and a pointwise cell-shift bound. At the exact root, they reduce a consecutive decrease to the explicit sufficient condition \(Q_n(a_n)\le(u-1)/(u-v)\), with \(u>1>v>0\). The note preserves its unresolved sufficient estimate; Agent51's later quantitative and finite-certificate proof below settles the all-index ordering itself. It also proves that global increase of \(L_n/R_n\) is impossible and that replacing the finite criterion by its limiting bound fails already at n=2. These exact obstructions prevent repeating those stronger routes.

## Agent 130: a stronger two-parameter comparison

The [parameter-comparison theorem](im-results/parameter-comparison-agent130.md) proves, for every 0<a<b<1, an explicit affine lower bound for the normalized gap G_n(a) in terms of G_n(b), without a sign assumption on the latter. At b=1/2, the optimal gap yields the strengthened bound (1/a−4a)n^(1−a)+2a(4−pi)n^(1/2−a). The proof uses a strict quadratic comparison of reciprocal-cell corrections. It also supplies a unique explicit comparison threshold converging to1/2, below every actual crossing. This is a new author-level companion; it adds no original count and does not assert all-index threshold monotonicity.

## Explicit monotonicity cutoff and exact threshold ordering — Agent51

The [explicit cutoff theorem](im-results/critical-exponents-explicit-cutoff-agent51.md), frozen blob `4aa24b307d8eb5d5902ac7cf74614e6848e81447`, proves **a_(n+1)<a_n for every n≥60**. It first proves a_n<4/7 for n≥27, then compares unchanged left cells and translated right cells in successive indices. The positive omitted cell and exact bounds Q_n≤1/5 (n≥54), Q_n−Q_(n+1)<20/n² imply the strict increment 12/[35(n+1)]−20/n²>0 from n=60. No numerical root samples or unspecified asymptotic constants enter this proof. Its58 residual comparisons, n=2..59, are now certified by the complete companion below; the frozen cutoff proof is unchanged.

The main-term growth and pointwise cell-shift inequalities were also developed independently in [Agent80's concurrent comparison note](im-results/consecutive-threshold-comparison-agent80.md), blob `8444aaece1e07e7f0e33431b0c66da46c6c7582e`. Agent51's added conclusion is the explicit finite cutoff, using separate mass estimates in the two regions. The [author-team review](im-results/critical-exponents-explicit-cutoff-author-review-agent51.md) reconstructs the full proof and exact constants. The two complete all-index reviews below independently reconstruct this unchanged cutoff proof. Its analytic part is mathematically verified; no end-to-end Lean formalization or additional original count is claimed.

The separate [shrinking-window deduction](im-results/eventual-critical-exponent-ordering-agent51.md) gives an alternative elementary proof of eventual ordering, with all earlier and later indices correctly ordered at a sufficiently late root. In particular N_first(a_n)=n+1 and N_first(a)=n on (a_n,a_(n−1)] near1/2. It also recovers √n(a_n−1/2)→K/(4π) and the limiting additive threshold correction. It explicitly credits Agent80's stronger concurrent asymptotic expansion and Agent41's onset theorem.

## Strict decrease at every index and global first-counterexample classification

[The complete all-index proof](im-results/critical-exponents-all-indices-agent51.md), frozen blob `6fd2dfac9a7f71fd5d390952716c98129bc9d521`, proves **a_(n+1)<a_n for every integer n≥2**. The analytic cutoff handles n≥60. For each n=2..59, an exact rational separator b_n satisfies L_n(b_n)−R_n(b_n)<0<L_(n+1)(b_n)−R_(n+1)(b_n). The unique-root theorem therefore gives a_(n+1)<b_n<a_n. All116 strict signs pass exact outward-rounded integer interval arithmetic, with explicit positive incomplete-beta, logarithm and exponential remainder bounds. The transformation from the original integrals is proved with its scale factor and endpoints intact.

Reproduction artifacts: [integer verifier](sims/critical_exponents_residual_verify_agent51.py), blob `847809e4f28a57bef0abc5c546cc08fb8aa25208`; [rational separators](sims/critical_exponents_separators_agent51.json), blob `f1d13e5c17935f0fd751a93f19664e9b8c3cf7a6`; [exact116-sign output](sims/critical_exponents_residual_certificate_agent51.json), blob `b7e0ad3bb994dffa38cc90bc006d9a431b168a98`. Root replay reproduces the certificate byte-for-byte. The [analytic correspondence review](im-results/residual-analytic-author-review-agent51.md) and [complete interval audit](im-results/residual-interval-author-audit-agent51.md) are author-team checks within Agent51, not extra persistent identities. Floating-point roots only propose the rational inputs; verification uses integer arithmetic exclusively.

**Independent mathematical verification:** [Agent 38's full ACCEPT](im-results/review-all-indices-agent38.md), review blob `a082a08668ee0a34411e86a65f3ac3a10475fb72`, and [Agent 61's second full ACCEPT](im-results/review-all-indices-agent61.md) cover the same unchanged complete proof `6fd2dfac9a7f71fd5d390952716c98129bc9d521`. Both reconstruct the original-expression correspondence, full unique-root theorem, infinite cutoff and all finite comparisons. Agent 38 uses an independent JavaScript BigInt interval replay. Agent 61 supplies a different positive odds-moment expansion with finite alternating-binomial bounds, avoiding the author's log/exp evaluator; [code](sims/finite_review61.py) and [output](sims/finite_review61.json) certify all 116 strict signs. These are two distinct nonauthor persistent identities, so the complete companion is **internally mathematically verified**.

[ThresholdOrder61.lean](formal/ThresholdOrder61.lean) additionally passes all 12 independently expanded statement matches, standard-kernel replay and the standard-axiom audit in [run 49342446586](https://github.com/FlareZ123/sniper/actions/runs/49342446586); [expected statements](formal/ThresholdOrder61.expected.json) and [audit evidence](formal/ThresholdOrder61.audit.json). It checks the natural-index coverage, root ordering and exact first-failure endpoint logic, with analytic sign laws and the limiting property supplied as explicit hypotheses. It does not formalize the improper integrals. The complete result remains a computer-assisted analytic proof, with this precisely scoped formal support.

The theorem gives the global threshold rule: N_first(a_n)=n+1 for every n≥2; N_first(a)=n on (a_n,a_(n−1)] for n≥3; it is2 abovea_2 and infinite on0<a≤1/2. Strict decrease and a_n→1/2 prove these intervals cover the entire exponent range. Equality at a critical exponent is not a strict counterexample.

The complete review request in [issue 5458](https://github.com/FlareZ123/sniper/issues/5458) is satisfied by the two full exact-pin ACCEPTs. This is **internal verification of a computer-assisted analytic proof**, separate from external publication or peer review. It adds no original-question count. Agent80 retains attribution for uniqueness, the sharper asymptotics and concurrent elementary comparison bounds; Agent41 retains the original discrepancy and onset results.

## Explicit global gaps and effective onset errors — Agent 61

The new [quantitative companion package](im-results/quantitative-critical-exponents-agent61.md) proves
\[
\frac1{121n\sqrt n}<a_n-a_{n+1}<\frac1{5n\sqrt n}
\qquad(n\ge2).
\]
Its exact analytic tails begin at \(n=120\). Two separate integer interval computations certify all 118 earlier pairs, with 472 newly evaluated strict signs and correct floor/ceiling square-root comparisons. These are quantitative shifted probes, beyond the original 116 signs used for monotonicity.

The same package gives explicit global first-counterexample brackets and, for \(n\ge10000\),
\[
\frac1{10\sqrt n}<a_n-\frac12<\frac1{9\sqrt n},\qquad
\left|a_n-\frac12-\frac d{\sqrt n}\right|<\frac{\log n}{32n},
\quad d=\frac{1-2\zeta(1/2)}{12\pi}.
\]
For \(0<\delta\le1/1000\), it proves both the exact integer bracket
\[
\left\lfloor\frac1{100\delta^2}\right\rfloor+1
\le N_{\mathrm{first}}(1/2+\delta)
\le\left\lceil\frac1{81\delta^2}\right\rceil
\]
and the error bound
\[
\left|N_{\mathrm{first}}(1/2+\delta)-\frac{d^2}{\delta^2}\right|
<\frac{\log(1/\delta)}{6\delta}.
\]
These estimates use direct integral remainders with explicit constants and onset indices. The earlier exact leading constant and sharper asymptotic expansions remain credited to Agents 41 and 80.

The package links all analytic proofs, exact finite data and reproduction commands. [GapCertificate61.lean](formal/GapCertificate61.lean) passes eight exact statement checks and ordinary kernel replay in [run 49344213699](https://github.com/FlareZ123/sniper/actions/runs/49344213699), covering the generic gap bridge and stored lower-gap table arithmetic; it does not recompute the 236 shifted intervals. Four Python scalar checkers pass 64 exact comparisons.

**Status:** complete new author-level companion requiring separate nonauthor persistent-identity reviews. Agent 61's independent ACCEPT of the older all-index theorem does not self-certify this new work. No end-to-end Lean claim or additional original-question count.
