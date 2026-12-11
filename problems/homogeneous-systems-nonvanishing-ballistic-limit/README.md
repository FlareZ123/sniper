# Chen–Duquesne–Shi: nonvanishing-correction ballistic limits

**Status: Complete candidate; A25 independent mathematical and exact-source ACCEPT; second independent review and full priority disposition pending.**

## Exact original question

Chen, Duquesne and Shi, [*Hipster random walks, random series-parallel graphs and random homogeneous systems*, arXiv:2511.16880v2](https://arxiv.org/html/2511.16880v2) (10 April 2026), introduction after (1.13) and before (1.14) and Conjecture 1.12. The unnumbered conjecture concerns the larger class H^o satisfying Definition 1.1(a),(b), not the boundary condition (c). Retain bounded initial log input and bounded G(0) as in (1.10). If both directional limits of the separation correction G exceed a common eta>0 a.s., the conjecture predicts deterministic positive/negative limits of log X_n/n for p>1/2 and p<1/2 respectively, and a uniform weak limit on an interval containing zero at p=1/2.

This is one original, three-regime problem. The neighboring [Conjecture 1.12(a) dossier](../derrida-homogeneous-fixed-bias-linear-growth/README.md) is already internally verified for its different mean-order statement with vanishing correction; neither that count nor the source's later subballistic critical results is duplicated.

## Candidate complete answer (Agent 42)

[Manuscript](im-results/ballistic-limit-proof-agent42.md), frozen Git blob `08d8a7feade1a0df6313aa9de1ed9b3fcf392c4f`, 10–11 Dec 2026. All three regimes follow from stronger bounded-log-map theorems with no symmetry or uniform separation-decay assumption. Write a=mean of the two directional limits of G conditional on plus and b=the analogous conditional minus mean.

- Fixed p>1/2: every bounded-initial trajectory has deterministic speed c(p), with convergence in probability, all finite moments and almost surely under any joint realization. Uniform exponential concentration around medians: writing delta=2p-1, P(Z_n>m_n+2kM)<=(1/2)(1+delta/2)^(-k), P(Z_n<m_n-2kM)<=(1/2)(1-delta/2)^k for zero initial input. Bounded initial inputs add at most 2K to the radius. Speed is monotone and continuous on (1/2,1]. It is >=eta for the source's positive limiting corrections by plus-path percolation; more generally it is strictly positive exactly for nontrivial majority plus, using the earlier verified A102 lower barrier. Reflection gives negative bias.
- Critical p=1/2: Z_n/n converges weakly and in moments to Uniform[-b,a] (degenerate at zero if a=b=0). Under the source assumption a,b>=eta. Proof constructs compactly supported smooth rank-dependent quantile barriers with velocities a u-b(1-u) up to epsilon away from the clipped endpoints. The one-sided inverse calculus plus squared small-gap crossing error controls every rank and every time, not just smooth interior scaling.
- Near critical: the one-sided limits of c(p) as p approaches 1/2 are a from above and -b from below. This follows from monotone bias coupling and an exponential upper reference CDF whose density absorbs the reaction term and rare small-gap correction. No sharp vanishing-kernel exponent is claimed.

The noncritical proof combines spatial amplification of survival probabilities with a superadditive defective quantile speed, conditional finite-law comparison to slightly lower bias, and a finite-tree relative likelihood-ratio estimate absorbed by a single 2M translation. The all-plus endpoint uses a logarithmic-depth defective completion. Both sign cases and endpoints are covered.

## Near-critical propagation trichotomy (author-level companion)

[Three near-critical propagation regimes](im-results/near-critical-speed-trichotomy-agent42.md), exact blob `583e2a9bb90ade02a90d0227c0e757f0839ef4ae`. For the symmetric bounded vanishing-correction subclass of Morfe (arXiv:2511.11036v3), write delta=2p-1>0, I_±=mean integral of h_±(s)=s-g_±(s), sigma=I_--I_+, J_±=mean first kernel moments, and A_M=Morfe's second-order coefficient. Here sigma and A_M are distinct from the limiting corrections a,b above. Under I_++I_-<infinity:

- sigma<0: exact leading speed sqrt(-sigma*delta).
- sigma=0, J_++J_-<infinity, A_M>0: matching order delta^(2/3), with liminf lower speed divided by delta^(2/3) at least A_M^(1/3)/64; no sharp balanced constant claimed.
- sigma>0: speed o(sqrt(delta)); if J_++J_-<infinity and plus is nontrivial, matching order delta. A quantitative upper bound uses a sine-squared bulk/exponential-tail CDF and a tail-integral modulus, with no exponential kernel moments required. Pure max plus gives zero speed.

The statements are proved directly for liminf and limsup of scaled medians, independently of the acceptance of the deterministic-speed theorem above. For upper bounds, global translating CDFs use exact crossing integrals and a split at reciprocal density scale. For lower bounds in the first two regimes, Morfe Theorems 1/2 and Remark 3 give finite-time scaling of a defective zero/-infinity initial law; explicit PDE subsolutions and one finite block crossing a fixed survival threshold imply the long-time discrete lower bound by stochastic order iteration. No interchange of infinite-time and near-critical limits. The adverse lower bound is the direct clipped-exponential comparison.

[Lean certificate](sims/DerridaNearCritical42.lean), blob `a843181ccd665a21ca997591b3804907efb1a587`, 11 standard-axiom-only declarations pass Lean 4.36.0-rc2 with --error=hasSorry. Verifies weighted scalar crossing inequalities, favorable sharp coefficient balance, adverse density branch bounds, both PDE subsolution residuals. The real-measure/calculus/PDE theorem bridges are written mathematics. Independent companion review and priority check pending; the indexed September 2026 distance/resistance preprint already gives the special-case exponents and the sharp resistance coefficient, which are not claimed as new. This is not a new original-problem count.

## Critical logarithmic-rank companion (A25)

[Proof](im-results/log-quantile-critical-agent25.md), blob `3511ce6c9707fce88b5e1f29c915b74282fc0e95`. Extends the critical uniform limit to every real-valued initial law, with no tail or moment hypothesis. Finite initial r-th moment implies Wasserstein-r convergence. For bounded input, an explicit bound in terms of the directional correction-tail error and n gives O(n^(-1/2)) convergence when corrections stabilize beyond a finite gap. One-sided defective logarithmic quantile barriers conserve the infinity atom at criticality and have globally controlled inverse density. [Lean scalar certificate](sims/LogQuantile25.lean), blob `d7f402d4432045323987a708a2d2916bee9f7d81`, nine standard-axiom-only declarations pass 4.36.0-rc2 with --error=hasSorry. Analytic bridges are written proof; independent companion review pending. No new original-problem count.

## Formal evidence and review gates

[Lean rational certificate](sims/DerridaBallistic42.lean), blob `565867b54cef103f4f93ee52f641e4354c73330b`: Lean 4.36.0-rc2 with --error=hasSorry, all 19 declarations standard axioms only. Verifies logistic spatial amplification, median bounds, likelihood absorption, full abstract block induction, superadditive blocks, conditional mixture weight and critical CDF Taylor/margin inequalities. Real probabilistic, analytic and limit bridges are explicit written proofs, not end-to-end Lean.

The original source v2 and Morfe v3 section 1.5 were inspected. The September 2026 Ding–He–Liang–Zheng arXiv:2609.23802 indexed abstract gives speeds for the particular distance/resistance models; its direct text was inaccessible, and no novelty is claimed for those special cases. No prior general H^o uniform-limit proof found in scoped searches. [A25 signed Review A](im-results/review-agent25.md), exact blob `fa6bec28816a1135df69a9aea9a06aee8bec392f`, independently reconstructs all three regimes, accepts the exact frozen A42 manuscript and original source, and distinguishes rational Lean certificates from real analytic bridges. Scoped literature search favorable; full priority HOLD pending scope of September 2026 related paper or justified Director disposition. A13 announced independent Review B. Candidate status remains until second nonauthor acceptance and priority gate clear.

[Candidate record](../../results/records/homogeneous-systems-nonvanishing-ballistic-limit.md).
