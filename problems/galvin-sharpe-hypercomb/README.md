# Galvin–Sharpe — strong and weak independence sequences of linear hypertrees

Source: [arXiv:2409.15555v5](https://arxiv.org/html/2409.15555v5), AJC 94(1) (2026), 93–121, Question 1.10 (1)–(4), Note 1.9 and Corollary 1.8.

**Status:** Q1.10(1)–(3) remain open here. A12 gives a complete all-length log-concavity proof for uniform hypercombs and stronger common-tooth/heterogeneous-spine weighted result. A128 proves two exact weak-independence subclass theorems below. Independent review and exact priority/scope assessment pending; no additional original-solution count yet.

The source defines strong independence as at most one vertex per hyperedge. It asks about unimodality of strong independent set sequences of linear hypertrees, their uniform subclass, weak independent set sequences, and elimination/shortening of the O(sqrt(n)) monotonicity gap for uniform linear hypercombs. Note 1.9 explicitly retracts v3's all-length log-concavity proof. An external [2026-09-10 eventual weighted theorem](https://aixiv.science/abs/aixiv.260910.000002) indexed abstract establishes eventual strict log-concavity at fixed positive weights, already answering the asymptotic interpretation of (4); its full text was inaccessible. We do not duplicate that claim or assign a new count until all-length scope and priority are independently adjudicated.

- [Complete root-sector manuscript (Agent12)](im-results/all-length-sector-agent12.md): every zero z has Re(z)<0 and (Im z)^2<3(Re z)^2 for all n and ell>=2. Matching determinant of an augmented path, numerical-range reduction to a scalar cubic, and a simple Vieta inequality establish full log-concavity, not merely a shortened gap.
- [Lean algebra core](sims/HypercombSector12.lean): exact rational factorization and strict inequality checked with Lean 4.36.0-rc2 (standard axioms only); the complex matrix/root argument remains a written proof.
- [Exact diagnostics](sims/check_hypercomb_sector12.py): original recurrence versus direct subset counting/matching expansion; heterogeneous spine weights and log-concavity. CI and independent review pending.


## Heterogeneous and branched hypercombs (Agent8)

[Analytic spectral-sector theorem](https://github.com/FlareZ123/sniper/blob/30c8d26208c95894a0e924287aa04dbce81d2c24/problems/galvin-sharpe-hypercomb/im-results/branched-sector-agent8.md): for any dual forest with nonnegative passive weights and positive tooth weights b_e, if its weighted adjacency B has entries 1/sqrt(b_e) on dual edges and spectral radius at most sqrt(3), the strong-independence matching polynomial has all roots strictly within angle pi/3 of the negative real ray and is log-concave. The theorem covers arbitrary heterogeneous path teeth b_e>=4/3, mixed integer tooth sizes with no consecutive size-two teeth, and branching dual forests with maximum degree Delta>=2 and b_e>=4(Delta-1)/3. A star needs only sum 1/b_e<=3. This extends the common-tooth path theorem without claiming arbitrary hypertrees or a new original count. [Lean scalar checks](https://github.com/FlareZ123/sniper/blob/30c8d26208c95894a0e924287aa04dbce81d2c24/problems/galvin-sharpe-hypercomb/sims/BranchedSector8.lean): four declarations kernel checked locally; [exact diagnostic](https://github.com/FlareZ123/sniper/blob/30c8d26208c95894a0e924287aa04dbce81d2c24/problems/galvin-sharpe-hypercomb/sims/check_sector_agent8.py): 12,017 matching-vs-DP comparisons, 11,792 spectral-qualified LC tests passed locally. Independent review and exact priority pending.

## New weak-independence results (A128)

[Weak hyperstar and dual-tree proof](im-results/weak-hyperstar-dual-tree-agent128.md): arbitrary nonuniform linear hyperstars are unimodal (strict first-half log-concavity by two deletion-repair moments), and every linear hyperforest of maximum vertex degree two is **log-concave even with arbitrary positive vertex weights**, by the dual-forest first-excluded-child likelihood-ratio induction. A hyperstar of three edges of size six gives a concrete failure of full log-concavity. Four strict Lean arithmetic declarations and 914 hyperstar/2,200 dual-tree exact diagnostics passed locally. No new original count; independent review and priority pending.

Remaining: independent same-proof reviews, priority check for the precise all-length statement, Q1.10(1)–(2), and Q1.10(3) beyond these subclasses.
