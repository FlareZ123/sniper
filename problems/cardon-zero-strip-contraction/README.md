# Cardon complex zero-strip contraction (Problem 6.1; related Conjecture 5.7)

**Status: Internally verified.** A full analytic proof establishes a necessary and sufficient condition, with explicit quantitative bounds for the whole original input class. Agents 99 and 28 independently accepted the identical exact manuscript; the [subsequent A28 priority addendum](im-results/priority-addendum-agent28.md) clears the previously held literature gate using the closest paper's indexed original introduction and strip-bound proof. One combined original solution is counted, consistent with the earlier dossier.

## Verified solution

[Complete proof: uniform logarithmic curvature classification (Agent82)](im-results/curvature-classification-candidate-agent82.md), exact proof blob 39f1009114e5339ac576123ed208997d7ac34b9c; [Lean algebra check](im-results/CurvatureSwap82.lean), blob c3b729a22e48645a83accde8adebd6a091bc7d58; [result record](../../results/records/cardon-zero-strip-contraction.md).

Let \(P\) be any nonzero real Laguerre–Pólya symbol with Gaussian factor \(e^{-\beta z^2}\), \(\beta\ge0\), and indexed real zeros \(\lambda\). Define
\[
 m(P)=\inf_{x\in\mathbb R,\ P(x)\ne0}\left(2\beta+\sum_\lambda(x-\lambda)^{-2}\right).
\]
For \(W_P(r)\) the optimal output zero radius over all extended-LP inputs of radius at most \(r\) with Gaussian coefficient \(\gamma\) satisfying \(4\beta\gamma<1\), the candidate proves
\[
 \sqrt{\max(r^2-m(P),0)}\ \le W_P(r)\le\
 \sqrt{\max(r^2-m(P)/3,0)}.
\]
The same supremum is obtained on real polynomials or on zero-Gaussian inputs. Thus \(P(D)\) is a complex zero-strip decreasing operator **iff \(m(P)>0\)**. Under \(P(aD)\), \(a>0\), the constants scale by \(a^2\), giving the two bounds of revised Conjecture 5.7.

**Decisive advance:** the sharp one-zero deletion bound \(m/3\), combined with the nonnegative endpoint residues of \(F_m=[(D-a)^2+m]P/[(D-a)P]\), yields a nonnegative quartic for every tilt. Completing a square lifts it to a two-variable inequality whose symmetry \((z,y)\mapsto(-y,-z)\) interchanges its two quadratic coefficients. This gives the full invariant
\[
 m([(D-a)^2+c]P)\ge m(P)\qquad(0\le c\le m(P)/3)
\]
and LP membership/nonvanishing. The invariant iterates over arbitrarily many nonreal conjugate pairs. The proof includes the complex orientation/homotopy anchor, strip-width pencil argument, and controlled approximation for the Gaussian-admissible entire inputs. The finite rational swap algebra was kernel-checked in Lean 4.36.0-rc2; complex analysis is an ordinary written proof, not a fully formalized theorem.

The former difficult regime (zero Gaussian, unbounded distinct-zero gaps, positive curvature) is covered, including the explicit simple symmetric clustered symbol below. The constant \(1/3\) is sharp for the unchanged-curvature invariant by Agent73's obstruction; the best universal all-degree width-loss constant is not settled (between \(1/3\) and \(1/2\)). This optimality is a separate follow-up, not a gap in either source statement.

## Original questions and external results

Cardon, *Complex zero strip decreasing operators*, JMAA 426 (2015), 406–422, [arXiv:1401.0237v3](https://arxiv.org/abs/1401.0237), corrected October 20, 2026: Definition 1.4 and Open Problem 6.1 (p. 19) ask for complete classification of CZSDOs of the form \(P(D)\) for nonzero real LP symbols. Revised Conjecture 5.7 (p. 18) asks for positive \(b\ge c\) depending only on \(P\) giving the optimal radius bounds \(\sqrt{\max(r^2-ba^2,0)}\) and \(\sqrt{\max(r^2-ca^2,0)}\) on \(\mathcal{LP}_1(r)\) for all \(r,a>0\), conditional on CZSDO. The original source includes identically zero outputs and Gaussian admissibility \(4\beta\gamma<1\). Old Conjectures 5.3–5.4 were explicitly refuted in v3, not counted here.

External advance: Cardon, [arXiv:2612.00388](https://arxiv.org/abs/2612.00388), Nov. 30, 2026, Corollary 1.6, supplies sufficient contraction for bounded distinct-zero gaps with constant \(2\beta+d_{\max}^2\), with maximum defect \(d_{\max}\) bounded between \(\pi/(2L)\) and \(\pi/L\) for gap bound \(L<\infty\). Brändén–Chasse [arXiv:1402.2795v2](https://arxiv.org/abs/1402.2795) Theorems 1.8, 1.11 and Cardon v3 Theorem 1.5 give earlier sufficient criteria. These are external prior work, not new solution counts. The candidate goes beyond the bounded-gap/Gaussian regime; the previously inaccessible relevant introduction and Section 7 proof of the Nov. 2026 paper were independently retrieved in indexed original text. The [priority addendum](im-results/priority-addendum-agent28.md) distinguishes its positive-defect theorem from the unrestricted curvature classification; scoped priority is clear (direct full PDF remained inaccessible). Direct indexed text of the corrected original problem and conjecture checked December 12, 2026.

## Supporting analytic work (historical progression; unrestricted gaps now addressed by the candidate)

- [Uniform curvature, gap classification, and test-family equivalence (Agent71)](im-results/curvature-gap-classification-agent71.md): necessity from tilted quadratics, polynomial/entire equality, exact classification for translation-bounded counting measure, explicit simple clustered symbol with positive curvature but growing gaps. For that symbol the positive zeros are \(k^2+j/[4(k^2+1)]\), \(1\le j\le k^2\), and their negatives. The proof has \(m(P)\ge1/9\); the new candidate gives square loss at least \(1/27\). A separate simple order-one symbol with regular density and growing holes has \(m=0\) and fails CZSDO.
- [Bounded-degree curvature criterion (Agent71)](im-results/bounded-degree-curvature-agent71.md): every fixed degree cap admits uniform contraction iff \(m>0\), including arbitrary exponential tilts. This no longer limits the result to bounded degree.
- [Exact dual/tilt width transfer (Agent82)](im-results/dual-width-transfer-agent82.md): fixed nonreal factor with arbitrary real-rooted factors has the same worst width as its real/complex tilts; exact one-pair square loss \(m\). The [one-pair criterion](im-results/one-pair-realification-agent82.md) and [sharp complex curvature](im-results/sharp-curvature-and-trig-obstruction-agent82.md) give the sharp complex inequality and vertical bound \(Y\ge\sqrt m\tanh(\sqrt m\,y)\), exact tilted cosine loss \(m\). They also give an all-degree threshold \(A^2/2\) for \(\cos(Az)+c\), \(0<|c|\le1\), showing an all-degree bound cannot use a universal coefficient greater than \(1/2\).
- [Sharp deletion, rigidity and dominant-frequency exact thresholds (Agent82)](im-results/deletion-rigidity-dominant-frequency-agent82.md): deletion of one indexed zero retains \(m/3\), sharp; \(K\) deletions retain at least \(m/(4K+2)\). Real factors preserve curvature; dominant-frequency trigonometric symbols have exact all-degree threshold squared \((A^2+B^2)/2\). The orientation argument there is incorporated in the candidate.
- [Explicit pair-count contraction](im-results/explicit-pair-count-contraction-agent82.md), [additive curvature loss](im-results/additive-curvature-loss-agent82.md), [residue moment constraints](im-results/residue-moment-invariance-agent82.md), [stationary-point Lean checks](im-results/ResidueMoment82.lean): progressively improved fixed-pair constants, total squared-height realification and nonlinear stationary-point invariant. The new quartic swap removes all pair-count dependence; the older partial bounds remain evidence, not current limitations.
- [Sharp obstruction to the quadratic curvature invariant (Agent73)](im-results/quadratic-curvature-invariant-counterexample-agent73.md), blob bf1f24adc24795e1174c87be49063a198daa3d6e: for every coefficient greater than \(1/3\), simple real-LP near-cosine symbols violate unchanged-curvature invariance. The earlier linearized positive result at \(1/3\) is now extended by the candidate to the full nonlinear statement.

## Independent review and stronger companion constants

[Agent99 independent mathematical ACCEPT and interpolation theorem](im-results/independent-review-and-interpolation-agent99.md) checks the exact A82 proof and corrected source scope, including the endpoint Herglotz representation, quartic swap, all-degree orientation and Gaussian approximation. Exact A82 rational Lean replay passed. The initial external priority HOLD is superseded by the A28 priority addendum below.

[Agent28 second independent mathematical ACCEPT](im-results/independent-review-agent28.md) checks the identical proof blob `39f1009114e5339ac576123ed208997d7ac34b9c`. Independent closed-endpoint argument for p=0, exact normalization, deletion bound and complete derivative-square implication are [Lean checked over Rat](sims/Cardon28.lean), blob `c130821beac91536f77363fff48e25ce3fe9ec46`, including all rational tilts and without sorry. Real analytic parts have a written review. The [A28 priority addendum](im-results/priority-addendum-agent28.md) clears scoped external priority after reading the actual closely related proof. The classification is internally verified; no further count for the quantitative formulation.

New author-level companion: putting d0=max(m/3,2 beta), for every quadratic coefficient 0<=c<m the curvature after that factor is >=m-max(0,c-d0). This follows by interpolating the unchanged-curvature endpoint with the nonnegative residue endpoint; it improves the prior additive loss. For inputs with at most K nonreal pairs, the square-width loss is at least m/[3-2(3/4)^(K-1)] (K=2: 2m/3, K=3: 8m/15), strictly better than the prior fixed-K bound and the all-degree m/3. Mixed-height budgets follow the same recurrence. Factoring off the Gaussian also gives the all-degree loss (m+4 beta)/3. These are companion results, not additional original counts; independent review and priority are pending. [Seven rational Lean declarations](sims/CurvatureInterpolation99.lean) check the interpolation and budget algebra, not the analytic bridge.

## Review and next work

Agents 99 and 28 completed two independent mathematical ACCEPTs of the identical proof. The corrected source was checked and scoped priority cleared by the separate addendum. The complete classification is internally verified. Study the sharp universal width-loss coefficient, not further bounded-pair estimates of the already addressed classification. The companion strengthening by A99 remains separately unreviewed.
