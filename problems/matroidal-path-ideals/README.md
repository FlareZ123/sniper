# Matroidal path ideals: classification and persistence

**Status:** open general problems, complete special-case theorems; independent review and priority pending.

**Source.** Nasernejad–Khashyarmanesh–Qureshi, [*On the matroidal path ideals*, arXiv:2105.05910v2](https://arxiv.org/abs/2105.05910v2) (2022), end of §2 (PDF p.9), asks (1) for fixed t>2 characterize graphs with matroidal t-path ideal, (2) which graphs have the upward persistence property. Here a nonzero t-path ideal has one squarefree generator for each t-vertex set supporting a simple path; matroidality is basis exchange. Empty support families are treated separately. The source gives the complete multipartite positive result and an unrestricted one-step persistence counterexample.

## Current results

- [Three-path classification and higher-length spectrum](im-results/three-path-classification-agent23.md): nonzero I_3 is matroidal precisely when all components except one have at most two vertices, and the active component is P4 or a complete join of matching-plus-isolates blocks. The latter is a rank-three partition-matroid truncation. For the entire class, an exact polynomial-time arithmetic exchange test works for every t>=3. In this class, matroidality at lengths 3 and 4 implies matroidality at all higher nonzero lengths, with explicit forbidden block conditions characterizing failure.
- [Exact replay](sims/path_matroid_agent23.py): 1,253 atlas graphs, 704 higher-length tests in the classified family, 1,198 additional join-length tests, PASS. An exploratory atlas check of two-consecutive-length persistence on general graphs is not a proof.

- [Forest and high-girth classification](im-results/forest-girth-classification-agent23.md): all lengths in forests by the interior-essential criterion, equivalently a linear-time computable terminal interval of nonzero matroidal lengths. For t>=4 the matroid is coloops and at most two rank-one factors. All graphs of girth >=t+1 classified at fixed t>=4 (unique active tree of this type or C_(t+1)). [Replay](sims/forest_girth_agent23.py): 5,446 unlabeled trees through order 14, 31,267 tree lengths, 119 atlas-forest lengths and 434 high-girth checks PASS.

## Next obligations

Classify unrestricted low-girth fixed lengths t>=4, or establish broader structural families; determine persistence beyond the three-path-matroidal class. No original-problem verified count increment. Scoped source search found no matching t=3 classification, but wider novelty review is pending. Related [multipartite path-free topology](../multipartite-path-free-homotopy/README.md) addresses a distinct topology question; prior complete multipartite matroidality is not counted here.
