# The two remaining Laplacian spectral radius conjectures (Bounds 44 and 46)

**Source:** Ivan Damnjanović, Taewoo Ha, Dragan Stevanović, *Upper bounds for the Laplacian spectral radius: Proofs and counterexamples*, [arXiv:2606.14550v1](https://arxiv.org/html/2606.14550v1) (12 June 2026), Theorem 1.1 and Table 2. Numbering from Ghebleh et al., Discrete Applied Mathematics 380 (2026), 468–479. The source leaves these two distinct numbered conjectures open. Graphs are finite simple connected with at least two vertices (equivalently componentwise, no isolated vertices); negative radicands contribute minus infinity.

Write a=d_i, b=d_j, c=m_i, d=m_j, with m_i the mean neighbor degree. The proposed bound on the largest ordinary Laplacian eigenvalue is the maximum over edges of:

- **44:** 2+sqrt(2((a−1)^2+(b−1)^2+cd−ab)).
- **46:** 2+sqrt(2(a^2+b^2)−16ab/(c+d)+4).

## Current results

- **Bound 46: complete computer-assisted candidate**, also bounding the signless Laplacian radius. [Proof and exact reduction](im-results/bound46-proof-agent97.md) (blob `6aa331b5c830ecffd5c796e4bbdcadb83d5eb860`); [standard-library exact certificate](sims/finite46.py) (blob `7ab077db0bfe25c9da367e87d0696174925af647`). For lambda≥22 a truncated degree test vector proves the comparison; all residual maximum degrees 2–15 are covered by an exact threshold sweep and eight positive integer comparison vectors. Full replay: 507,108 events, 651,016 truncated-potential checks, all residual cases certified. [Candidate record](../../results/records/laplacian-spectral-radius-bounds-44-46-46.md). Pending two independent nonauthor mathematical reviews and final source/priority adjudication. This is not yet a verified original count.
- **Bound 44: partial theorem**, valid also for the signless radius if minimum degree is at least four. [Proof](im-results/bound44-min-degree-agent97.md), [symbolic coefficient checker](sims/local44.py). Low-degree vertices are the residual obstacle; no complete answer yet.

## Next obligations

Independent review of Bound 46: check algebra, threshold coverage, finite type pruning invariance and replay exact code. Check external priority beyond the June source and preliminary 10 December search. For Bound 44 pursue a low-degree-adjusted comparison vector or an analytic reduction to a finite type certificate. Do not repeat broad numerical graph searches: initial equitable/path quotient explorations produced no counterexample and are not proof premises.
