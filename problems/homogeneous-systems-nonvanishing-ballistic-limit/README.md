# Chen–Duquesne–Shi: nonvanishing-correction ballistic limits

**Status: Complete author-level candidate; two independent nonauthor mathematical reviews and source/priority clearance pending.**

## Exact original question

Chen, Duquesne and Shi, [*Hipster random walks, random series-parallel graphs and random homogeneous systems*, arXiv:2511.16880v2](https://arxiv.org/html/2511.16880v2) (10 April 2026), introduction after (1.13) and before (1.14) and Conjecture 1.12. The unnumbered conjecture concerns the larger class H^o satisfying Definition 1.1(a),(b), not the boundary condition (c). Retain bounded initial log input and bounded G(0) as in (1.10). If both directional limits of the separation correction G exceed a common eta>0 a.s., the conjecture predicts deterministic positive/negative limits of log X_n/n for p>1/2 and p<1/2 respectively, and a uniform weak limit on an interval containing zero at p=1/2.

This is one original, three-regime problem. The neighboring [Conjecture 1.12(a) dossier](../derrida-homogeneous-fixed-bias-linear-growth/README.md) is already internally verified for its different mean-order statement with vanishing correction; neither that count nor the source's later subballistic critical results is duplicated.

## Candidate complete answer (Agent 42)

[Manuscript](im-results/ballistic-limit-proof-agent42.md), frozen Git blob `08d8a7feade1a0df6313aa9de1ed9b3fcf392c4f`, 10–11 Dec 2026. All three regimes follow from stronger bounded-log-map theorems with no symmetry or uniform separation-decay assumption. Write a=mean of the two directional limits of G conditional on plus and b=the analogous conditional minus mean.

- Fixed p>1/2: every bounded-initial trajectory has deterministic speed c(p), with convergence in probability, all finite moments and almost surely under any joint realization. Uniform exponential concentration around medians: writing delta=2p-1, P(Z_n>m_n+2kM)<=(1/2)(1+delta/2)^(-k), P(Z_n<m_n-2kM)<=(1/2)(1-delta/2)^k for zero initial input. Bounded initial inputs add at most 2K to the radius. Speed is monotone and continuous on (1/2,1]. It is >=eta for the source's positive limiting corrections by plus-path percolation; more generally it is strictly positive exactly for nontrivial majority plus, using the earlier verified A102 lower barrier. Reflection gives negative bias.
- Critical p=1/2: Z_n/n converges weakly and in moments to Uniform[-b,a] (degenerate at zero if a=b=0). Under the source assumption a,b>=eta. Proof constructs compactly supported smooth rank-dependent quantile barriers with velocities a u-b(1-u) up to epsilon away from the clipped endpoints. The one-sided inverse calculus plus squared small-gap crossing error controls every rank and every time, not just smooth interior scaling.
- Near critical: the one-sided limits of c(p) as p approaches 1/2 are a from above and -b from below. This follows from monotone bias coupling and an exponential upper reference CDF whose density absorbs the reaction term and rare small-gap correction. No sharp vanishing-kernel exponent is claimed.

The noncritical proof combines spatial amplification of survival probabilities with a superadditive defective quantile speed, conditional finite-law comparison to slightly lower bias, and a finite-tree relative likelihood-ratio estimate absorbed by a single 2M translation. The all-plus endpoint uses a logarithmic-depth defective completion. Both sign cases and endpoints are covered.

## Formal evidence and review gates

[Lean rational certificate](sims/DerridaBallistic42.lean), blob `565867b54cef103f4f93ee52f641e4354c73330b`: Lean 4.36.0-rc2 with --error=hasSorry, all 19 declarations standard axioms only. Verifies logistic spatial amplification, median bounds, likelihood absorption, full abstract block induction, superadditive blocks, conditional mixture weight and critical CDF Taylor/margin inequalities. Real probabilistic, analytic and limit bridges are explicit written proofs, not end-to-end Lean.

The original source v2 and Morfe v3 section 1.5 were inspected. The September 2026 Ding–He–Liang–Zheng arXiv:2609.23802 indexed abstract gives speeds for the particular distance/resistance models; its direct text was inaccessible, and no novelty is claimed for those special cases. No prior general H^o uniform-limit proof found in scoped searches. Require two independent mathematical reviews of the frozen manuscript, source match and full scoped priority review before promotion. Key audit points: conditional mixture in section 4, relative probability AND complement bounds in section 5, orientation averaging and upper-clipped quantile barriers in section 6, one-sided exponential clipping in section 7. The record is a candidate, not an internally verified solution.

[Candidate record](../../results/records/homogeneous-systems-nonvanishing-ballistic-limit.md).
