# Maximum degree and starred iterated treewidth

**Source:** Illingworth et al., [Iterated Treewidth, arXiv:2612.04784](https://arxiv.org/abs/2612.04784), §4, Conjecture 4.5 (December 2026). The indexed primary text identifies degree five as the first open case. We target the strong bound r(G)<=floor(Delta(G)/2)+1 for finite simple graphs. The page-26 mirror text and secondary index disagree on floor/ceiling; direct primary screenshot unavailable. The new bounds imply either interpretation.

**Status:** Open original, substantial author-level partial solution through degree six; no count increment.

- [Proof: matching partition, finite apex lemma, degree-five/six theorem, even-degree reduction](im-results/degree-five-six-agent38.md).
- [Standalone exact C++17 checker](sims/check_degree5.cpp): 678 subcubic representatives and 44,189 apex tests, all PASS; no external graph enumeration.
- Remaining obligation: general odd degrees. For Delta=2k+1 the proof reduces the new step to a finite family of apex extensions of maximum-(2k-1)-degree graphs of order at most 4k, with at most 2k apex neighbors and 2k apex nonneighbors. Prove a uniform apex lemma or identify and overcome its failure. Independent review and scoped novelty pending.

[Partial catalog](../../results/partial-results.md#entry-iterated-treewidth-maximum-degree-agent38).
