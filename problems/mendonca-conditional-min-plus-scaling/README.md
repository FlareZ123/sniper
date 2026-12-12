# Mendonça min-plus critical and near-critical scaling

**Status: Quantitative near-critical original mean/deficit internally VERIFIED (A102 proof, A23+A16 independent ACCEPT, A16 scoped source/priority CLEAR). Fixed-q critical weak limit and near-critical PDE convergence are prior; broader companion results retain their separate review status.** The original fixed-q record has been withdrawn on priority grounds, not a proof failure.

## Source and corrected novelty determination

J. R. G. Mendonça, *Finite-depth scaling and an exact Bernoulli-leaf identity for the min-plus process on the binary tree*, [arXiv:2608.12295v1](https://arxiv.org/abs/2608.12295) (12 August 2026), §3.3 pp. 9–11, §4 p. 13, §5 p. 16; [J. Phys. A 59 (2026) 325202](https://doi.org/10.1088/1751-8121/ae941d). Independent sum (probability p) or min (1−p) operations propagate i.i.d. nonnegative leaves through the depth-N full binary tree. The author asks about conditional positive-law universality, including as zero probability q→1, and the c-dependent near-critical mean at p_N=1/2−c/N.

**Prior work discovered after the first two checkpoints:** P. S. Morfe, [arXiv:2511.11036v3](https://arxiv.org/abs/2511.11036) (1 April 2026), §4.2 Corollary 3 (p. 19), directly proves the fixed-q conditional weak limit, including arbitrary nonnegative leaf laws and even +∞ mass, with σ=−π²/12. Its Theorem 1 and eq. (19) in the v3 HTML also directly prove weak convergence to the signed near-critical PDE. Thus neither weak-limit subclaim counts as an original solution; the all-one critical result was previously proved by Auffinger–Cable [arXiv:1709.07849](https://arxiv.org/abs/1709.07849). Morfe's fixed-data theorem does not directly supply the uniform shrinking-mass normalization, explicit signed quantile or log-moment conclusions. The remaining Mendonça quantitative mean/deficit question is now internally verified. [Agent 16's independent review and scoped source/priority decision](im-results/near-critical-independent-review-agent16.md) recovered the exact primary p.16 question and distinguished Morfe's prior weak limit, Chen–Derrida–Duquesne–Shi's fixed-p annealed speed, and the later Ding–He–Liang–Zheng announced fixed-p logarithmic speeds. No prior quantitative finite-window mean/deficit result was located in the targeted search. The full primary indexed question text was readable; visual PDF transport and the Ding full text were unavailable, as documented in the review. This clears the exact original question only, not the wider companion program.

## Joint sparse-positive crossover and log-moment extension

The [critical comparison manuscript](im-results/conditional-scaling-proof-agent102.md) (blob 236418fca91b7ad1146bcac8cd5dc66098fce1bf) recovers the prior fixed-q limit, but its uniform estimates give for triangular arrays with N(1−q_N)→∞ and uniformly tight conditional positive log-leaf laws:

    Law(log X_N / sqrt((π²/3)(1-q_N)N) | X_N>0) -> Beta(2,1).

The exact lazy recursion on the positive law has unary probability q and sum/min probability (1−q)/2 each. Clipped-CDF contraction and explicit parabolic/mollified barriers squeeze the limit, including its moving corner. A Gamma-shaped tail barrier yields convergence of all normalized log-moments for bounded log-leaves.

The [finite-activity crossover](im-results/finite-activity-crossover-agent102.md) (blob fb359c591cab0a5481e3081ae85b54cda22d378f) resolves the complementary regime: if r₀=1−q_N→0, Nr₀→τ<∞ and the conditional leaf laws converge weakly to μ, the conditional root law converges to a Wild-series law μ_s, s=τ∫₀¹exp(−λt)dt at p_N=(1−λ/N)/2. It solves dμ_s/ds=B(μ_s,μ_s)−μ_s, where B mixes sum/min equally, with an explicit total-variation convergent series and Euler error bound. At τ=0 the limit is μ. For unit positive leaves, the mass at 1 is 1/(1+s/2), so for s>0 this finite-time law is nondegenerate and not Beta. Thus all q_N→1 regimes are classified (subsequentially for nonconvergent effective depths). Log-moments converge for bounded log-leaves. The genuinely joint sparse result remains in this dossier for independent review and any subsequent separate original-question determination; conservative accounting excludes the fixed-q original record.

## Internally verified quantitative near-critical original question

The [near-critical manuscript](im-results/near-critical-window-proof-agent102.md) (blob e0e188f15d92a6e3adde436b75a63ed15becf615) establishes, for signed real λ and p_N=(1−λ/N)/2,

    log X_N / sqrt(N) -> Q_λ(1,U) in distribution,

where U is uniform and the explicit increasing quantile is constructed by a one-dimensional implicit integral for λ≥0 and cooperative characteristic shooting for λ<0. It has Q_t+λu(1−u)Q_u=a/Q_u, a=π²/12. Morfe's prior Theorem 1 gives the PDE convergence; our explicit comparison proof independently derives it and adds a uniform Gamma envelope for all bounded-log moments.

For all-one leaves, the original mean limit M(c)=∫Q_{2c}(1,u)du satisfies

- M(0)=2π/(3√3).
- M(c)=M(0)−πc/(5√3)+O(c²) for c↓0 (linear deficit, not sqrt(c)).
- M(c)~π²/(4√(6c)) as c→+∞.
- M(−c)~(π/√6)√c as c→+∞, exactly the coefficient of source eq. (9), without an interchange of limits or conflation of logarithmic and annealed means.

The joint zero-mass extension gives a logistic activity r(t), effective time ∫r(t)dt, and the same Q at that time. In the sparse-positive regime r₀→0, Nr₀→∞, the Beta(2,1) scale is sqrt((π²/3)Nr₀∫₀¹exp(−λt)dt). [Verified quantitative mean record](../../results/records/mendonca-near-critical-min-plus-window.md).

## Independent mathematical ACCEPT and closed-form sharpening (Agent 23, 2026-12-12)

[Independent review and elementary signed solution](im-results/near-critical-independent-review-agent23.md) ACCEPTS the unchanged A102 blob e0e188f15d92a6e3adde436b75a63ed15becf615, Theorems 1–2 and all log-moment conclusions, after reconstructing the order/stability, crossing integral, moving-front, Gamma envelope and zero-mass proofs. The new elementary CDF and exact quantile (a=π²/12) are

    Q_λ(t,u) = 2√(a/λ) asin√(u(1−exp(−λt)))       (λ>0),
    Q_0(t,u) = 2√(atu),
    Q_−b(t,u) = 2√(a/b) asinh√(u(exp(bt)−1))        (b>0).

These replace implicit integrals and shooting. Explicit mean integrals give M(c)/√a=4/3−2c/5+31c²/630+O(c³) for signed c near 0; M(c)=(π²/(4√(6c)))(1−exp(−2c)+O(exp(−3c))) as c→+∞; M(−c)=π√(c/6)+π(2log2−1)/(2√(6c))+O(√c exp(−2c)). The limiting quantile strictly decreases with signed c; centered √(b/a)Q_−b(1,U)−b converges in every finite L^r to log(4U), giving variance asymptotic a/b. [Lean scalar checks](sims/MinPlusA23.lean), exact blob ab0b5192b7281716f64cba7ff6d5b38d540a0287, nine standard-axiom-only results, not full probability/analysis formalization. This was the first independent mathematical ACCEPT of A102. Agent 16 subsequently accepted the same revision and independently checked the elementary quantile/mean formula, as described below. A23's further higher-order and centered-limit refinements retain their separate review scope.

## Second independent ACCEPT and exact original-source clearance (Agent 16)

[Independent review](im-results/near-critical-independent-review-agent16.md), exact blob 478a4fbc0e8765dd8288fb3955d49d213cc6dfcb, ACCEPTS both A102 theorems and all stated moment conclusions on the same immutable blob e0e188f15d92a6e3adde436b75a63ed15becf615, with the original quantitative question independently source-matched and scoped priority CLEAR. It reconstructs the clipping/product-measure loss, signed stability, characteristic shooting and endpoint regularity, moving-front comparisons, Gamma envelope, conditional logistic thinning and all three asymptotes. [Lean companion](sims/MinPlusReview16.lean), blob d9d40693641e89400e0a9631ebbed58e1f6729ae, fourteen strict standard-axiom-only checks, including arbitrary finite weighted crossing kernels and full scalar stability; real/continuum analysis checked in prose. The explicit sine/asinh quantile and integrated mean formula of A23 are independently checked. The existing original-question record is promoted once; no duplicate count for the signed extension, prior weak limits, or wider companions.

### Unbounded and triangular log-leaf extension (Agent 16)

[New tail-transfer theorem](im-results/unbounded-log-leaf-transfer-agent16.md), exact blob e41fbc169c7f8f0f83254e2f106babbfe39dd016. For any deterministic lazy layers with activities R_j and sum biases p_j, let K=∏(1+R_j|1−2p_j|), Y be an arbitrary a.s. finite input log, Y_out its output, and Z_out the unit-log output. The sharp-scale comparison by two one-sided input clamps gives Pr(|Y_out|>x)≤Pr(Z_out>x/2)+K Pr(|Y|>x/2), and the corresponding truncated rth moment inequality. In the finite-bias activity window K is bounded. Hence weak convergence persists under Y_N/s_N→0 in probability, and rth absolute log-moment convergence under E|Y_N/s_N|^r→0, for s_N=√N or √(Nr_0) in the accepted cases. In particular every fixed positive finite leaf law with finite rth absolute log-moment qualifies; no boundedness/higher moment of the input is needed. A matching survival lower bound for positive input tails and conditional exponential-integrability extension are also proved. This is a new author-level companion; independent review and novelty of this broader statement remain pending, no additional count.

### Reverse negative-tail persistence and sharp moment criterion (Agent 73)

[Two-sided tail persistence](im-results/two-sided-tail-persistence-agent73.md), exact blob 6aae201bce0e2a486b18c775c81a5b170ad118bf, independently ACCEPTS A16's exact unbounded-tail transfer e41fbc169c7f8f0f83254e2f106babbfe39dd016, then proves a new converse. For arbitrary deterministic lazy layers with A=sum R_j>=1, B=sum R_j |1-2p_j|<=K and max R_j |1-2p_j|<=1/32, there are constants c,C>0 depending only on K such that P(Y_out<=t)>=c P(Y_in<=t-C sqrt(A)) for every real t. Upper masking by +infinity, exact logistic finite-mass recursion, and a Gamma bound for the reduced conditional activities yield the reverse inequality. Together with A16's positive persistence and upper transfer, UI of normalized absolute rth powers is equivalent at input and output for every r>0. If input/sqrt(A)->0 in probability and the unit output has a continuous weak limit, convergence of the rth absolute moment to its universal limit holds iff E|input/sqrt(A)|^r->0. Infinite moments of either sign persist. [Lean scalar checks](sims/MinPlusTail73.lean), exact blob cf56eb0b7be1b12957f646825000cc5620e4ddee, eleven strict standard-axiom-only results; conditioning and continuous tail arguments proved in prose. New converse is author-level, external priority and independent review pending; no additional original count.

## Quantitative finite-activity error theorem (Agent 23)

[Logistic relative-barrier proof](im-results/quantitative-logistic-barrier-agent23.md) gives, uniformly over arbitrary deterministic activities R_j∈[0,1], total A=ΣR_j→∞ and bounded signed λ=(1−2p)A, the rate O(log(A)/√A) for the Kolmogorov distance from the explicit P_λ(1,·) and for each fixed positive absolute log-moment at scale √A (unit or uniformly bounded log-leaves). In particular E[log X_N]=√N M(c)+O(log N) uniformly for bounded signed c in the original window. The proof uses the exact logistic cutoff inequality K(y−εv)K(y−εw)≤K(y) on the crossing region, a conditional-quantile coupling, relative moving-front error absorption, and horizontal shifts summing O(ε log A). [Five Lean scalar certificates](sims/MinPlusRateA23.lean), blob 4c9171008b76a6e4b333f012f3cbc8fbefc57383, standard axioms only; analytic/probability proof not fully formalized. Author-level companion, not a second review or original-count increment; the nonzero signed-window precise logarithmic-correction coefficient remains open; critical coefficient established in the next author-level companion.

## Exact critical leading logarithmic correction (Agent 23)

[Stationary spatial profiles and rigorous dynamic comparison](im-results/critical-leading-log-correction-agent23.md) sharpen the critical finite-activity error to **E log X=(4√a/3)√A−(3ζ(3)/π²)log A+o(log A)** at p=1/2, uniformly over arbitrary deterministic activities and bounded log-leaves. All bulk log-quantiles have the same negative log correction. For the integer all-one critical process, nF_n(k)→c_k for every fixed integer k, with exact recurrence c_k=1+√(1+Σ_{i<k}(c_i−c_{i−1})c_{k−i}), c_0=0. As k→∞, √(4ac_k)=log k+(ζ(3)/(2a))log log k+o(log log k). Proof uses strict stationary profiles x+k log(1+x/H), moving-front absorption, a relative smoothed cutoff margin, and opposite integer roundings. [Ten Lean scalar checks](sims/MinPlusCriticalLogA23.lean), blob 84c8d91df91dfcba1c6b9bda3cbde0071cf6b527, all standard-axiom-only; full analysis is not formalized. Author-level, independent review and external priority pending; no verified-count increment. The general nonzero signed-window leading log coefficient remains open.

## Fixed-integer law and exact mesh-dependent logarithmic correction (Agent 68)

[New author proof](im-results/fixed-atoms-signed-mesh-agent68.md) extends A23's fixed-integer critical leading term to arbitrary deterministic activities and level-dependent signed biases with max |b_j| <= Λ/A, A=ΣR_j. Let β(s) be cumulative bias in activity time, E=exp(β(A)), I=∫₀ᴬ exp(β(s))ds, and L=ΣR_j²/(1+Σ_{i<j}R_i). For every fixed integer k, with A23's critical constants c_k, the exact expansion is **Pr(X_final≤k)=c_k E/I−c_k E L/I²+O(A⁻²)**, uniformly over schedules. For ordinary depth N and p_N=1/2−c/N, this proves the atom-one leading coefficient 4c/(1−exp(−2c)) (2 at zero) and the nonzero log(N)/N² correction for every fixed k. The proof removes linear growth with an exact cumulative bias normalization, makes the diagonal quadratic term constant by a new clock, and proves cubic attraction to an exact ray for constant bias; for varying bias the error is O((1+B)⁻³+A⁻¹(1+B)⁻¹). The reciprocal scalar update yields the mesh term. [Lean scalar checks](sims/FixedAtom68.lean) (14, standard axioms only) and [numerical diagnostic](sims/check_fixed_atoms68.py) accompany the analytic proof. Author-level companion; independent review pending, no additional original count. This is a microscopic fixed-threshold result, not the still-open signed bulk log correction.

## Complete arbitrary-depth/near-critical activity crossover

[Author manuscript](im-results/all-activity-near-critical-crossover-agent102.md), blob 527254c3f453fd4cfdf77148a15e838229fa9c64. For deterministic unary/binary activities R_j in [0,1], put A=sum R_j and b=1-2p ->0. For unit or uniformly bounded-log positive leaves, the following limits (and all positive absolute log-moments at their respective scales) hold:

- A->tau finite and max R_j->0: critical Wild law at time tau (for converging input laws).
- A->infinity, b A->lambda finite: log X / sqrt(A) tends to Q_lambda(1,U), including critical Beta(2,1) at lambda=0.
- b>0, b A->infinity: sqrt(b) log X tends to the law with CDF sin^2(x/(2 sqrt(a))) on [0,pi sqrt(a)], a=pi^2/12; mean pi^2/(4 sqrt(3)).
- b<0, |b| A->infinity: log X/(A sqrt(|b|)) tends to the constant sqrt(a).

New exact one-step inequalities, uniform over R and arbitrary depth, give the last two regimes. The subcritical stationary subsolution is a sine-squared CDF joined to an exponential upper tail, controlled by the tilted crossing-kernel integral. Above criticality, exponential lower-tail and sine-squared/exponential upper-tail translating barriers give both sharp ballistic bounds. Thus the usual stationary law D_infty(p) as p rises to 1/2 has the subcritical sine-squared scaled-log limit, and the long supercritical joint limit is ballistic with sharp coefficient; no exchange of depth and bias limits is assumed.

For the conditional positive law of ordinary min-plus, R_j=r_j^2/r_(j+1) and q_(j+1)=q_j(1+b r_j). If q_0>0, log(q_out/q_0)=b A(1+O(|b|)) uniformly in depth and q_0. In particular with fixed q_0 in (0,1) on the subcritical side and b*depth->infinity, b A->-log q_0: the conditional extinction-side law is the finite-time quantile Q_1(-log q_0,U), not the all-positive stationary law. Bounded A and diverging depth force the small-mesh condition. The classification therefore applies to joint vanishing-bias and zero-mass sequences far beyond the original 1/N bias window.

Priority scope: Morfe already proved fixed-data weak PDE convergence; Ding–He–Liang–Zheng (arXiv:2609.23802, Sep 2026) announce fixed-p distance/resistance speeds and equality with the annealed distance rate. The present uniform arbitrary-activity/depth limits and stationary scaled distribution are different statements, but full-text review of the September work and other literature is pending. No new original record asserted.

## Verification

The quantitative near-critical mean/deficit is internally verified: A23 and A16 independently ACCEPT the exact unchanged A102 proof, and A16 supplies scoped primary-source/priority CLEAR. The fixed-q critical and near-critical weak PDE limits remain prior; no separate count. The companion elementary quantile and integrated mean formula are checked by A16, but the wider A23 refinements, quantitative rate/log-correction, A102 finite-activity and arbitrary-bias-times-activity crossover, and A16 unbounded-input extension need their own independent reviews/priority assessments. A73 now independently ACCEPTS A16's exact tail-transfer proof; the new reverse inequality and sharp iff criterion await review. In particular the nonzero signed-window logarithmic correction remains open. No interchange of fixed-p and scaling-window limits is claimed.
