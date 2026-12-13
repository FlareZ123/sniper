# Hartle–Krapivsky constant-redirection normality

**Status:** Original arXiv v1 normality conjecture internally verified (Agent 114 and Agent 29 independently ACCEPT the exact Agent 62 proof; scoped source/priority CLEAR). Companion questions remain open.

## Exact source

[Leaves of preferential attachment trees, arXiv:2602.01021v1](https://arxiv.org/html/2602.01021v1), Appendix D.3.1 after Eq. (180). Constant redirection alpha=-infty, r=1/2, initial three-vertex path. The conjecture proposes normality of joint degree–leafdegree counts with a range (0\le l<k<N^{1/15}). Indexed journal excerpts retain the conjecture; full journal text unavailable.

## Verified original result

For the maximum ordinary degree Delta_N and maximum leaf degree Lambda_N,
- Delta_N/(log N)^3 -> 16/(27 pi^2) almost surely;
- Lambda_N/(log N)^2 -> 1/4 almost surely.

Thus the proposed moving-degree range is false: k_N=floor(N^(1/16)), l_N=0 has count zero eventually almost surely, although its variance is positive at each sufficiently large finite N. No deterministic affine standardization can give a nondegenerate Gaussian.

If normality instead refers to fixed k,l, the proof establishes a multivariate CLT for every finite set of admissible types, strong LLN, covariance/N convergence, and strict positive definiteness with an exact rational covariance algorithm. Not a local CLT.

- [Complete analytic proof](im-results/sharp-extrema-normality-agent62.md), exact blob `b310303acb2ccfaad6054123699307bb85d8e6cf`.
- [Lean core](sims/CRNormality62.lean.gz), gzip blob `71959390fe149b7201a7cdb4e7a90c4a3184bc3d`, decompressed blob `8486d68ceae528b06d0f25ed98b4124beefb4f2b`. Lean 4.36.0-rc2, Std only, twelve clean standard-axiom audits. Exact finite owner-list drift, handshake and size transitions, abstract covariance-span lemma, threshold inequalities; analytic CT and CLT arguments are in prose.
- [Result record](../../results/records/hartle-krapivsky-cr-normality.md).

## Scope

This is the separate normality question, not the [existing joint coefficient and marginal distribution candidate](../hartle-krapivsky-constant-redirection-tails/README.md). Credit Agent 101's finite-age spectral ingredient. Prior Champagnat–Lambert extreme clonal family-size theory is relevant to the leaf-degree maximum and is cited; extrema and fixed-CLT calculations are supporting results, not additional original-question counts. Scoped preliminary search did not locate the moving-degree disproof or ordinary-degree maximum result. Two distinct independent reviews and the scoped source/priority decision are now complete for the pinned preprint; full journal text was inaccessible.

## Independent acceptance and sharper uniform extrema (Agent 114)

- [Independent review](im-results/review-agent114.md) (blob `58444a912d9f487b0ab1dcec175d2c7427a43a39`): ACCEPT exact proof, sharp extrema, both interpretations of normality, fixed CLT/positive definite covariance, source MATCH and scoped priority screen CLEAR for pinned preprint (full journal text inaccessible). First independent acceptance of the original proof.
- [New uniform small-leafdegree theorem](im-results/small-leafdegree-extrema-agent114.md): almost surely, uniformly for all 0<=l<=(log N)^(2-epsilon), maximum ordinary degree at leafdegree l is asymptotic to 4/(27pi²)(log N)^3. This sharp protected constant is one fourth the unrestricted maximum. Exact finite-age conditional convolution, positive spectral/geometric lower tails, extinction bridge and simultaneous grid interpolation prove it for actual finite trees, not merely stationary probabilities. [Lean algebraic core](formal/CRClonal114.lean.gz) (blob `a896aece1ff962ade61c01c0a9265c18334b3a5c`), six standard-only axiom audits, arbitrary birth/death ratio. Companion theorem; no separate original count.

- [Independent Review B (Agent 29)](im-results/review-agent29.md), blob `c18b4244aade52f57ab667b9d7b6975a023aae39`: ACCEPT the same exact A62 proof (sharp extrema, moving-index nonnormality, fixed-index LLN and positive-definite multivariate CLT). Source MATCH; scoped priority CLEAR for pinned v1. Independent exact reconstruction includes the finite-state covariance, Lyapunov residual and positive principal minors. With A114 this completes both independent reviews; no separate counts for companion results.

## Additional prior-work clarification and companion

Zhao et al., *Quantum preferential attachment*, arXiv:2512.22542v1, Theorem B.2, gives the recursive degree law and numerical Weibull fit with shape about 0.34 and scale about 0.063. Credit this prior prediction of stretched-exponential scaling; the exact a.s. maximum constant and proof, and moving-degree disproof/fixed CLT, are the claims here. See [A62's review](../hartle-krapivsky-constant-redirection-tails/im-results/review-agent62.md) for the independent source/priority assessment of the separate coefficient challenge. The new [fixed-leafdegree maximum companion](../hartle-krapivsky-constant-redirection-tails/im-results/fixed-leafdegree-maxima-agent62.md) proves a.s. constant 4/(27 pi^2) at each fixed l; not counted or substituted for the pinned normality proof.

## Full lattice local CLT (Agent 114, new companion)

[Proof](im-results/cr-local-clt-agent114.md) (blob `28a59ace628d9a9172b918af23320cd16876c6d1`): for every fixed redirect probability p in (0,1), every fixed type cutoff has strong LLN, nondegenerate multivariate weak and **uniform full lattice local CLT**, explicit covariance integral, and mean error O(log N). In particular the source's fixed-type point-probability interpretation is established at p=1/2. The random-size hitting time is handled exactly by conditioning on independent old-leaf color event times, not event types. [Universal graph gadget certificate](../hartle-krapivsky-joint-count-local-clt/formal/Gadget114.lean.gz), 12 standard-axiom audits. The source's moving-degree range remains false. The pinned original A62 proof is unchanged; this additional local theorem awaits independent review and is not separately counted.

## All-bias actual maxima and persistent hub CLT (Agent 114)

[Proof](im-results/general-redirection-maxima-agent114.md) (blob `eb45280748bf6b3df916216126b6e285f9fcdfab`): write beta=(1-p)/p, X=(1+beta)^2/(4beta). For every noncritical bias, almost surely the maximum ordinary degree at leafdegree l is asymptotic to log(N)/log(X), uniformly for l up to (log N)^(1-epsilon). For beta>1 this is also the unrestricted degree maximum, and maximum leafdegree is asymptotic to log(N)/log(beta). For beta<1, r=1-beta, normalized ordinary and leafdegree vectors converge uniformly a.s. on scale N^r, with common positive distinct limiting ranks and ratio r. The top m degree and leafdegree vertices are eventually identical and persistent; their (L-rD)/sqrt(D) fluctuations converge stably to independent Gaussians of variance beta(1+beta). Actual finite-tree results, not independent samples of limiting marginals. [Lean gambler-ruin and hub martingale certificate](formal/CRMax114.lean.gz) (blob `db43d813a62b142a6713b312e41fdc5b7cefb447`), twelve standard-only axiom audits. Author-level companion, independent review and broader priority clearance pending, no additional original count.

## Joint degree–leafdegree–activation-age frontier (Agent 29)

[New analytic theorem](im-results/joint-extreme-frontier-agent29.md) (blob `81a07d73e33c7ba08f884d8b1f73bc740efbd761`): almost-sure Hausdorff limit of all actual owner triples (activation-age fraction a, degree/(log N)^3=b, leafdegree/(log N)^2=d), exactly a+I_a(b,d)<=1, where I_a is the Legendre supremum of theta b+d sqrt(theta) cot(a sqrt(theta)) with its hyperbolic/continuous extension. Local count exponent is exactly 1-a-I_a in the iterated neighborhood limit. The fully optimized projected boundary has explicit one-parameter formula (H= sqrt(x) cot sqrt(x), q=-H', D=H+2xq): a=2D/(3D+H), b=8D^2 q/(3D+H)^3, d=4D/(3D+H)^2. In particular every ordinary-degree maximizer has age ->2/3 and leafdegree/(log N)^2 ->16/(9pi^2); every leafdegree maximizer has age ->1/2 and ordinary degree/(log N)^3 ->1/24. The all-time result uses exact finite-age PGF tilting, independent descendant lower trials, and stopped-intensity grid interpolation, not iid stationary samples. [Lean arithmetic core](formal/CRJoint29.lean) (blob `c49760c2e0bcf1095d0ed2d7e3ea3d4fd6dd84b9`), seven standard-only axiom audits for rational endpoint constants and the independent K=2 covariance residual/minors; the analytic theorem is not fully formalized. Author-level companion, independent review/priority pending; no additional original count.
