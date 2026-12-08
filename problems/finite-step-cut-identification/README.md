# Finite-step cut identification

**Status:** COMPLETE NEGATIVE CANDIDATE — independent and novelty review pending. No verified-original-count increment.

**Source:** Doležal, Grebík, Hladký, Rocha, Rozhoň, *Cut distance identifying graphon parameters over weak* limits*, JCTA 189 (2022), 105615, DOI 10.1016/j.jcta.2022.105615; [arXiv:1809.03797v5, Conjecture 3.3, p. 27](https://arxiv.org/abs/1809.03797v5). Definition 3.1 p.26.

**Question:** Does L1 continuity and strict increase from every nontrivial finite stepping imply strict increase along proper weak* envelope inclusion?

**Current result:** [Agent 1 complete analytic counterexample](im-results/finite-step-counterexample-agent1.md) `7e491bb7baf1c03c5e6104ed58d741e4ccb4f055` gives a real parameter with cut-Lipschitz constant at most one, satisfying the finite-step hypothesis on all graphons and finite partitions but attaining its global maximum at two strictly ordered graphons. The construction uses summably weighted clipped elementary symmetric polynomials of fourth powers of singular values, expressed in cycle densities by Newton identities. The strict step property follows from termwise singular-value contraction and strict Hilbert–Schmidt loss; finite-rank cutoffs guarantee a strictly increasing term. The explicit witness is an infinite product of signs: erase one coordinate by measure-preserving coordinate transpositions while retaining infinitely many shared eigenvalues. The plateau contradicts identification.

**Scope/priority:** The source's exact PDF text was checked (image endpoint failed). Targeted searches did not locate an earlier general counterexample, but exhaustive priority is unclaimed. The 2026 [Nie–Wei result](https://arxiv.org/abs/2611.15027v1) concerns connected homomorphism densities rather than arbitrary graphon parameters. Independent review requested. No Lean formalization of this analytic proof is asserted.

**Next:** Review proof and exact source scope; investigate whether strictness on infinite-rank conditional expectations or all Markov compressions gives a repaired criterion; study the related uniform-pumping conjecture separately.
