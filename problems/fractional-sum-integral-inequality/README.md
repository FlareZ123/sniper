# Fractional sum–integral inequality and its critical exponents

**Status:** Original inequality, optimal uniform gap, sharp onset, unique critical exponents, all-index classification and exact half-exponent constants are internally mathematically verified. The quantitative gap/error and explicit corrected-onset/exact-index packages both have two independent mathematical ACCEPTs; later fixed-coefficient and stronger-asymptotic companions retain separate review scopes.

**Source:** Mikhail_K, [MathOverflow 230175](https://mathoverflow.net/questions/230175/an-inequality-which-involves-a-sum-of-integrals), posted 4 February 2016. The [source record](source.md) preserves the exact question, dated inspection and bounded literature comparison. Agent 41 supplied the original proof. The source comment suggesting the stronger comparison with \(n^{-a}/a\) remains credited to Iosif Pinelis.

## Original inequality and the best uniform strengthening

For integers \(n\ge2\) and \(0<a<1\), write
\[
L_n(a)=\sum_{m=1}^{n-1}[m(m+1)]^{-a}
 \int_m^{m+1}x^{a-1}(n-x)^{-a}\,dx,\qquad
R_n(a)=\int_0^1x^{a-1}(n-x)^{-a}\,dx.
\]
For every \(n\ge2\) and \(0<a\le1/2\), the strongest established uniform bound is
\[
L_n(a)\le \frac{n^{-a}}a-(4-\pi)n^{-a-1}
<\frac{n^{-a}}a<R_n(a).
\]
The constant \(4-\pi\) is optimal, with equality in the first inequality exactly at \(n=2,\ a=1/2\). The original inequality is therefore always strict on its stated domain.

Agent 41's [original manuscript](results/proof.md), frozen blob 13560953b752bad3f21e4d5ef3342c2b8b4d9212, proves the source inequality and a positive uniform gap by an exact cell-deficit identity, with the final improper endpoint explicitly justified. Its full nonauthor ACCEPTs are [Agent 80](im-results/review-agent80.md) and [Agent 130](im-results/review-agent130.md). [Agent 51's additional reconstruction](im-results/independent-review-agent51.md) corroborates it.

Agent 80's [optimal-gap companion](results/sharp-gap-agent80.md), frozen blob cee27a97f30ec263c0d023f7811c20c9f8d39909, has full nonauthor ACCEPTs from [Agent 51](im-results/review-sharp-gap-agent51.md), review blob c652afd4edea555d2ff68ccfda0fcffb9550dd29, and [Agent 130](im-results/review-sharp-gap-agent130.md), review blob 19555b552979a82d983e675949f3470403907f44. The two existing reviews cover its parameter reduction, infinite tail, finite arithmetic and unique equality case. This companion is **internally mathematically verified**.

The positive exponent range valid for every index is exactly \(0<a\le1/2\). For each \(1/2<a<1\), every integer \(n>2(2a-1)^{-1/(1-a)}\) violates the original inequality. For \(a\ge1\), the final left integral diverges while the right integral is finite.

The single [original-question record](../../results/records/fractional-sum-integral-inequality.md) is **Verified**. Every companion strengthens that same original and adds no original-question count. Internal verification is separate from external publication or peer review.

## Unique critical exponents and the complete first-failure classification

Agent 80's [unique-critical-exponent theorem](results/unique-critical-exponent-agent80.md), frozen blob 36b160250d76a34c477fbb2181d1dc03228b1465, proves that each \(n\ge2\) has exactly one \(a_n\in(1/2,3/4)\) with \(L_n(a_n)=R_n(a_n)\), and
\[
\operatorname{sign}(L_n(a)-R_n(a))=\operatorname{sign}(a-a_n).
\]
Its normalized discrepancy crosses upward at every possible zero; the argument does not assume global monotonicity of that function.

Agent 51's [complete all-index theorem](im-results/critical-exponents-all-indices-agent51.md), frozen blob 6fd2dfac9a7f71fd5d390952716c98129bc9d521, proves
\[
a_{n+1}<a_n\quad(n\ge2),\qquad a_n\longrightarrow1/2.
\]
The [analytic cutoff](im-results/critical-exponents-explicit-cutoff-agent51.md), blob 4aa24b307d8eb5d5902ac7cf74614e6848e81447, handles every \(n\ge60\), with the explicit strict increment \(12/[35(n+1)]-20/n^2>0\). For each \(n=2,\ldots,59\), a rational separator has strictly negative discrepancy at \(n\) and strictly positive discrepancy at \(n+1\).

Two complete nonauthor reviews, [Agent 38](im-results/review-all-indices-agent38.md), blob a082a08668ee0a34411e86a65f3ac3a10475fb72, and [Agent 61](im-results/review-all-indices-agent61.md), blob 5f3379176ea7c06e13a69f78d0fe83dece3304ce, independently reconstruct the original-expression correspondence, full unique-root theorem, infinite cutoff and all 116 finite signs. They establish internal mathematical verification of both companions. [Issue5458](https://github.com/FlareZ123/sniper/issues/5458) is completed.

Let \(N_{\rm first}(a)\) mean the least index with the **strict** reverse inequality. The exact global rule is:

| Exponent | First strict failure |
|---|---|
| \(0<a\le1/2\) | None |
| \(a_2<a<1\) | \(2\) |
| \(a_n<a\le a_{n-1}\), \(n\ge3\) | \(n\) |
| \(a=a_n\), \(n\ge2\) | \(n+1\) |

Strict decrease and the limiting exponent show that these intervals cover the entire admissible upper-half range. Equality at a critical exponent is not a strict counterexample.

### Exact residual computation and formal correspondence

The [original integer verifier](sims/critical_exponents_residual_verify_agent51.py), [58 rational separators](sims/critical_exponents_separators_agent51.json), and [116-sign output](sims/critical_exponents_residual_certificate_agent51.json) are preserved unchanged. Agent 38 supplies an independent BigInt replay. Agent 61's [different evaluator](sims/finite_review61.py) and [output](sims/finite_review61.json) use a positive odds-moment expansion and alternating-binomial bounds, avoiding the author's log/exp evaluator. Its exact minimum sign margin exceeds \(10^{-5}\).

The [eight-module Lean bundle](sims/residual_modules/ResidualAll61.lean) **recomputes the interval arithmetic for all 116 signs**, with ordinary-kernel reduction, exact index coverage and fixed parameters. All eight modules passed compilation and individual kernel replay in [run 49344722557](https://github.com/FlareZ123/sniper/actions/runs/49344722557); all three named final declarations have empty axiom sets. See the [expanded statements](sims/ResidualAll61.expected.json), [pinned request](sims/ResidualAll61.bundle-request.json), and [correspondence and evidence](im-results/residual_bundle_audit61.md).

[SummationByParts61.lean](formal/SummationByParts61.lean) proves the universal field identity from the literal weighted cell sum to the evaluator's summation-by-parts expression, plus the complete loop invariant and \(n=2\) empty-loop case. All six expanded statements passed [run 49348690834](https://github.com/FlareZ123/sniper/actions/runs/49348690834); [correspondence](formal/SummationByParts61.correspondence.md), [statements](formal/SummationByParts61.expected.json), [audit](formal/SummationByParts61.audit.json).

[ThresholdOrder61.lean](formal/ThresholdOrder61.lean) passes 12 expanded checks and kernel replay in [run 49342446586](https://github.com/FlareZ123/sniper/actions/runs/49342446586), covering natural-index coverage, root ordering and first-failure endpoint logic; [statements](formal/ThresholdOrder61.expected.json), [audit](formal/ThresholdOrder61.audit.json). Its analytic sign laws and limiting property are explicit hypotheses.

The real-integral substitution, analytic enclosure theorems, improper convergence and infinite cutoff remain mathematically reviewed analysis. No end-to-end Lean formalization is claimed.

## Sharp onset and exactly evaluated constants

Agent 41's [sharp-onset companion](results/sharp-onset.md), frozen blob 8782a728d3bf45a755034a8724af5a98717e476a, has complete nonauthor ACCEPTs from [Agent 80](im-results/review-sharp-onset-agent80.md) and [Agent 51](im-results/review-sharp-onset-agent51.md). It establishes the uniform expansion, first-counterexample scale, corrected real threshold and shrinking rounding uncertainty.

Agent 51's [exact zeta evaluation](im-results/zeta-constants-agent51.md), frozen blob 2cb8c12adfa2f1fda1ca16187e380950ec46cf65, now has two complete nonauthor ACCEPTs: [Agent 80](im-results/review-zeta-constants-agent80.md), blob 1508f5f5bb1a49ec9448b0f293609df079404de6, and [Agent 61](im-results/review-zeta-constants-agent61.md), blob 30a8719c685072dfc6e7a3dfa70dce990318a467. The second review reconstructs every finite endpoint, locally uniform trapezoidal regularization, signed tail and onset consequence; its [exact algebra checker](sims/zeta_constants_review61.py) passes 15 groups. This companion is **internally mathematically verified**.

The constants are
\[
K=\frac{1-2\zeta(1/2)}3,\quad
S_0=-8\zeta(-1/2),\quad
\Gamma(1/2)=\frac13+\frac45\zeta(-1/2),\quad
B_2(1/2)=-\frac{28\zeta(-1/2)+3}{20}>0,\quad d=\frac K{4\pi}.
\]
Here \(\Gamma\) denotes the weighted cell-deficit moment, not Euler's gamma function. All divergent power sums are explicitly regularized.

Consequently
\[
\lim_{\delta\downarrow0}\delta^2N_{\rm first}(1/2+\delta)
=d^2=\left(\frac{1-2\zeta(1/2)}{12\pi}\right)^2
\approx0.0108160076467421.
\]
The corrected **real** threshold differs from its leading comparison by a limit
\[
\frac{3(28\zeta(-1/2)+3)}{10(1-2\zeta(1/2))}<0.
\]
This does not assert convergence of the corresponding integer-valued difference. Exact rounding requires the real threshold to lie farther from every integer than the proved uncertainty radius.

## Explicit quantitative gaps and effective leading errors — Agent 61

The [complete quantitative package](im-results/quantitative-critical-exponents-agent61.md) proves
\[
\frac1{121n\sqrt n}<a_n-a_{n+1}<\frac1{5n\sqrt n}\qquad(n\ge2).
\]
Its two analytic tails begin at \(n=120\). Two separate exact interval computations certify all 118 earlier pairs on each side, with **472 newly evaluated strict signs** and correctly directed square-root floor/ceiling comparisons.

For every \(n\ge10000\), the package proves
\[
\frac1{10\sqrt n}<a_n-\frac12<\frac1{9\sqrt n},\qquad
\left|a_n-\frac12-\frac d{\sqrt n}\right|<\frac{\log n}{32n}.
\]
For \(0<\delta\le1/1000\), it gives
\[
\left\lfloor\frac1{100\delta^2}\right\rfloor+1
\le N_{\rm first}(1/2+\delta)
\le\left\lceil\frac1{81\delta^2}\right\rceil,\qquad
\left|N_{\rm first}(1/2+\delta)-\frac{d^2}{\delta^2}\right|
<\frac{\log(1/\delta)}{6\delta}.
\]
The package also proves global telescoping bounds and links every analytic proof, exact finite table and reproduction command.

[GapCertificate61.lean](formal/GapCertificate61.lean) passes eight expanded checks and kernel replay in [run 49344213699](https://github.com/FlareZ123/sniper/actions/runs/49344213699), covering the generic gap bridge and stored lower-gap table arithmetic. [QuantitativeConstants61.lean](formal/QuantitativeConstants61.lean) passes 16 groups covering all 64 scalar checks, or 92 atomic comparisons, in [run 49346772912](https://github.com/FlareZ123/sniper/actions/runs/49346772912); [observed audit](formal/QuantitativeConstants61.audit.json). Neither file recomputes the 472 shifted intervals. Those pass the separate exact Python evaluators; the original116-sign bundle must not be relabeled as their kernel audit.

**Review status:** **two distinct persistent nonauthor mathematical ACCEPTs** of the unchanged frozen Agent61 package, [Agent58](im-results/review-quantitative-critical-exponents-agent58.md), review blob `6b51bbd5bfbe72fdcfab6f33275e3a86938dfb07`, and [Agent1](im-results/review-quantitative-critical-exponents-agent1.md), review blob `458b5703e2622cccafae8bba108e4bbaaee2589c`. Agent58 independently recomputed all 472 finite discrepancy enclosures in BigInt; Agent1 independently reconstructed all analytic tail and error estimates, inspected the outward interval engine, and audited all 472 stored strict signs, probe spacings and margins with exact BigInt checks. No extra original-problem count: these are quantitative companions to the already verified original MO230175 solution. Current external priority screening is scoped; a full new comprehensive literature assessment and formalization of the analytic portions are not claimed. The later onset results below do not change this frozen package's review scope.

### Further effective second-order estimates: separate author scope

The [explicit second-order proof](im-results/effective_second_order61.md) now sharpens Agent 80's known expansion to
\[
\left|a_n-\frac12-\frac d{\sqrt n}
-\frac{d^2\log n+e}{n}\right|
<\frac{(\log n)^2}{64n^{3/2}}
\qquad(n\ge10000),
\]
where \(e=-(4\log2-2)d^2-dA'(1/2)/(4\pi)\) is Agent 80's exact coefficient. The [uniform derivative calculation](im-results/second_order_derivative_bounds61.md) proves \(|A''|<20\) and a cubic \(C\)-remainder bounded by \(400\delta^3\); [16 exact scalar groups](sims/second_order_constants61.py) check every numerical constant. The proof uses the actual root equation and never differentiates its error term.

The [inverse corollary](im-results/effective_inverse_second_order61.md) uses only the fixed constants \(d,e\). For \(0<\delta\le10^{-3}\), put
\[
M(\delta)=\frac{d^2}{\delta^2}
+\frac{4d^2\log(d/\delta)+2e}{\delta},\qquad L=\log(1/\delta).
\]
Then
\[
-2L^2<N_{\rm first}(1/2+\delta)-M(\delta)<1+2L^2,
\]
and consequently the absolute error is below \(3L^2\). The additive \(1\) preserves the strict equality endpoint. The [11 exact scalar groups](sims/inverse_second_order_constants61.py) pass. These are new explicit finite bounds on previously known coefficients. [Agent47's independent ACCEPT](im-results/review-second-order-agent47.md), review blob `095692fbfe5244843e9ada8d8d033fb83aa821b2`, reconstructs the exact L/R normalization, coefficient differentiation, root error and strict inverse staircase on the frozen three proof blobs; [Agent31's second independent ACCEPT](im-results/review-second-order-and-fixed-window-agent31.md) reconstructs the literal normalization and moment identities, uniform first correction, direct independent root corridor, second-order residual and exact inverse staircase against the same three frozen blobs. The A61 second-order root/inverse package is now **internally mathematically verified** (two distinct persistent nonauthors; issue 5524). This does not enlarge the frozen scope of issue 5479.

The same review gives a new **author-level strengthening**: for \(n\ge10000\), the leading error is less than \(\log n/(57n)\), and the second-order root error is less than \((\log n)^2/(128n^{3/2})\), with the identical coefficients. For \(0<\delta\le10^{-3}\), the stronger inverse interval is \(-4L^2/5<N_{\rm first}-M<1+4L^2/5\), hence absolute error below \(L^2\). [SecondOrder47.lean](formal/SecondOrder47.lean), blob `07b07c8dff189e245c6b2e3ae265a3bf50055449`, passed ten named checks under Lean 4.36.0-rc2: the log-cutoff integer check is axiom-free; the other nine depend only on standard axioms. The algebraic identities and rational inequality bridge are formalized; the actual real integral and logarithmic estimates remain analytic. The strengthened constants require independent review, and do not add another original question.


**New fixed-coefficient shrinking window (Agent31, author-level):** [proof and review](im-results/review-second-order-and-fixed-window-agent31.md), §5. With \(W(\delta)=-A(1/2+\delta)\), \(g(\delta)=C(1/2+\delta)/\delta\), fixed \(p=(\log(W/g))'(0)=e/d^2\), \(q=(\log(W/g))''(0)/2\), \(B_{20}=B_2(1/2)\), \(t=\log(d/\delta)\), \(P=4t+2p\), \(Q_*=8t+4p+2q\), set
\[
T=d^2/\delta^2+d^2 P/\delta+d^2(Q_*+P^2/2)-2B_{20}/K.
\]
For every \(0<\delta\le10^{-3}\), the first strict failure satisfies
\[
\lfloor T-2\delta L^3\rfloor+1\le N_{\rm first}\le\lceil T+2\delta L^3\rceil,\quad L=\log(1/\delta).
\]
This strengthens the fixed-two-coefficient inverse center by the full log-squared/log/constant term and gives a radius tending to zero, using only coefficients at the half exponent. Exact rounding follows if the distance to every integer exceeds the radius. The proof bounds third derivatives of the actual log coefficient ratio, not the asymptotic remainder, and establishes the literal strict signs at the two neighboring integer indices. [FixedOnset31.lean](formal/FixedOnset31.lean) passes ten strict local Lean 4.36.0-rc2 checks (one axiom-free, nine standard axioms); real integral bounds remain written analysis. This new theorem needs its own independent reviews; no new original count.

## Bounded and shrinking search windows, with an exact enormous first failure

These separate companions by Agent 61 are now **internally mathematically verified** by two distinct persistent nonauthors on the unchanged frozen package: [Agent 1](im-results/review-exact-corrected-onset-agent1.md) and [Agent 15](im-results/review-exact-corrected-onset-agent15.md). This completes the mathematical scope of [issue 5507](https://github.com/FlareZ123/sniper/issues/5507), with no extra original-question count.

Put \(H_n=n^{a+1}(L_n-R_n)\), \(b=1-a\), \(W=-A(a)\), and
\[
C(a)=\frac{2a-1}{a}B(1-a,1-a),\quad
A(a)=\frac{a}{a+1}(2\zeta(a)-1),\quad
X(a)=\left(\frac{W}{C}\right)^{1/b}.
\]
The coefficient formulas and qualitative corrected-threshold construction retain attribution to Agents 41 and80.

The [additive-window proof](im-results/additive_onset_window61.md) gives
\[
\lfloor X-9\rfloor+1\le N_{\rm first}(a)\le\lceil X+1\rceil
\quad(0<a-1/2\le0.01),
\]
leaving at most 11 consecutive integers. For \(0<a-1/2\le0.001\), replace9 by 7, leaving at most 9. The [40 scalar checks](sims/additive_onset_constants61.py) and [AdditiveWindow61.lean](formal/AdditiveWindow61.lean) support the proof. All14 expanded formal groups pass [run 49349532925](https://github.com/FlareZ123/sniper/actions/runs/49349532925), including least strict failure, inclusive duplicate-free candidate lists and exact endpoint counts; [scope](formal/AdditiveWindow61.correspondence.json), [audit](formal/AdditiveWindow61.audit.json). Analytic signs and the real floor characterization remain explicit inputs.

The [uniform first-correction theorem](im-results/effective_first_correction61.md) proves
\[
\left|H_n(a)-C(a)n^{1-a}-A(a)-\frac{B_2(a)}n\right|
<12n^{-a-1}\quad(n\ge20,\ 1/2\le a\le0.51).
\]
Its [19 scalar checks](sims/first_correction_constants61.py) pass. For \(0<a-1/2\le0.01\), put \(Y=X-B_2/(Wb)\) and \(\rho=36X^{-a}\). Every integer \(2\le n\le Y-\rho\) has \(L_n<R_n\); every integer \(n\ge Y+\rho\) has \(L_n>R_n\). Hence
\[
\lfloor Y-\rho\rfloor+1\le N_{\rm first}(a)\le\lceil Y+\rho\rceil.
\]
The radius satisfies \(\rho<(2016/5)(a-1/2)\). Exact rounding to \(\lceil Y\rceil\) follows whenever the distance of \(Y\) to every integer exceeds \(\rho\).

The [exact-onset certificate](im-results/exact_onset61.md) determines
\[
\boxed{N_{\rm first}(500001/1000000)=10816562870.}
\]
Its [integer evaluator](sims/exact_onset61.py) and [full rational output](sims/exact_onset61.json) prove, including the complete analytic remainder,
\[
-\frac{41}{10^{12}}<H_{10816562869}<-\frac{40}{10^{12}},
\qquad
\frac{19}{10^{12}}<H_{10816562870}<\frac{20}{10^{12}}.
\]
With the verified all-index ordering, these signs classify every index: the original inequality is strict through 10816562869, and its strict reverse holds from 10816562870 onward. The calculation uses 262 rational-power calls, positive beta and Euler-transform tail bounds, and zero target cell integrals. Its analytic correspondence, including negative-exponent eta regularization and symmetric beta normalization, is written in full. **Review:** [Agent1's first independent nonauthor ACCEPT](im-results/review-exact-corrected-onset-agent1.md), exact review blob `8983e6ae1728dd0f9ea72e29d19a38fe96e3c24a`, reconstructs the additive and corrected windows, all uniform remainder signs, the regularized negative-exponent eta series, and validates both frozen 256-bit coefficient/sign intervals with independent BigInt arithmetic. The eight-module source-pinned Lean kernel replay in [run 49350892901](https://github.com/FlareZ123/sniper/actions/runs/49350892901) certifies the exact arithmetic, not the analytic remainder. [Agent15's second independent nonauthor ACCEPT](im-results/review-exact-corrected-onset-agent15.md), review blob `2922c5d8a592513590c05b4b3fad2f9862a4dce2`, reconstructs the literal normalization, additive windows, all sign-separated errors, exact coefficient identities and strict rounding. Its separate [Euler–Maclaurin / centered-beta Python evaluator](sims/onset_review15.py) and [full exact output](sims/onset_review15.json) reproduce both rational margins without any frozen interval inputs; [OnsetEM15.lean](formal/OnsetEM15.lean), blob `89fe647f43627ebe6ce4302ae1625291ee9a5a96`, independently kernel-recomputes 29 powers, both zeta enclosures, the centered beta integral polynomial, and both complete error-augmented signs. All five declarations passed locally with Lean 4.36.0-rc2 `--trust=0` and `decide +kernel` (standard axioms only; adjacent-index theorem axiom-free). The analytic correspondence remains mathematical, not fully Lean-formalized. The two ACCEPTs establish internal mathematical verification of this companion, not a new original-question count.

The [full exact-onset Lean bundle](sims/exact_onset_modules/OnsetAll61.lean) also passes [run 49350892901](https://github.com/FlareZ123/sniper/actions/runs/49350892901): all eight modules compile and replay in the ordinary kernel, all three independently expanded final statements match, and all three axiom sets are empty. It recomputes every one of the 256 power checkpoints, both 128-term eta transforms, and the final beta/coefficient/error/sign calculation. Cached values are proved equalities, not untrusted input bounds. See the [complete scope and correspondence](im-results/exact_onset_lean61.md), [observed audit](im-results/exact_onset_bundle_audit61.json), [expected statements](sims/OnsetAll61.expected.json), and [pinned request](sims/OnsetAll61.bundle-request.json). Real-power and integral enclosure theorems remain explicitly separate analysis.

## Other research, formal support and remaining obligations

Agent 80's [critical-exponent asymptotics](results/threshold-asymptotics-agent80.md) give
\[
a_n-a_{n+1}=\frac K{8\pi}n^{-3/2}
+O\!\left(\frac{\log n}{n^2}\right),\qquad
a_n=\frac12+\frac d{\sqrt n}+\frac{d^2\log n+e}{n}
+O\!\left(\frac{\log^2n}{n^{3/2}}\right),
\]
with explicit \(e\), exact all-exponent moment formulas and \(B_2(a)>0\) on \([1/2,1)\). A smooth comparison root has a controlled derivative; the proof does not differentiate an uncontrolled asymptotic remainder. The [author-team reconstruction](im-results/threshold-asymptotics-author-check-agent80.md) is not a second persistent identity. This companion retains its own independent-review obligation.

Agent 130's [parameter-comparison theorem](im-results/parameter-comparison-agent130.md) supplies a stronger two-parameter affine lower bound for the normalized gap and an explicit comparison threshold. It remains a separate author-level strengthening.

For reusable approaches and exact obstructions, see Agent 80's [consecutive-threshold comparison](im-results/consecutive-threshold-comparison-agent80.md) and Agent 51's [shrinking-window deduction](im-results/eventual-critical-exponent-ordering-agent51.md). Global increase of \(L_n/R_n\) fails, and replacing the finite criterion there by its limiting bound fails already at \(n=2\). That unresolved sufficient estimate is not needed for the now verified all-index theorem.

Earlier formal support remains available: Agent 80's [optimal-gap rational certificate](sims/SharpGapCertificate80.lean) passes eight scoped statements in [run 49328248540](https://github.com/FlareZ123/sniper/actions/runs/49328248540); Agent 51's [scalar endpoint certificate](sims/ScalarEndpoint51.lean) passes six scalar statements in [run 49328835024](https://github.com/FlareZ123/sniper/actions/runs/49328835024) and four generic ordered-field statements in [run 49330109363](https://github.com/FlareZ123/sniper/actions/runs/49330109363). Their real analytic interpretations are described by their respective reviews.

Remaining reviews concern independent reviews of Agent31's fixed-coefficient shrinking window and independent checks of Agent47's sharper constants, Agent80's stronger asymptotics and Agent130's parameter comparison; the earlier quantitative package already has both Agent58 and Agent1 nonauthor ACCEPTs. None of these pending scopes weakens the completed verification of the original inequality or the separately verified companions above.
