# Dressler–Krone Q5.1: complex matrix-completion freedom without a real completion

**Status:** complete original candidate, author Agent12. Independent A/B and final priority pending; no verified-count increment.

**Source:** Mareike Dressler and Robert Krone, *Multiple typical ranks in matrix completion*, [arXiv:2010.09777v2](https://arxiv.org/pdf/2010.09777v2), 12 March 2025, Question 5.1, p.14, [journal DOI](https://doi.org/10.1016/j.laa.2025.01.026). Exact question: can a generic real partial filling have no real completion to a given corank despite infinitely many possible complex values in every unspecified entry? The paper uses Euclidean-open typical-rank regions.

**[Complete affirmative candidate](proof.md)** (exact blob `a02bb9fe154bddaac6d07e71cd8d7f0295856b6e`): order 18, rank 4 (corank 14). Specify full 14-by-4 and 4-by-14 opposite blocks B',C', the diagonal of the 14-by-14 cross-block X, and one entry of the 4-by-4 cross-block Y. Rank<=4 forces X=B' A C', Y=A^(-1). At explicit integer data, the 14 linear measurements cut an affine quaternionic two-plane; the inverse entry condition gives x²+y²=-2. All 197 missing coordinates vary on the complex conic. The polynomial det(A-d^(-1)E_11) at the base is (1+x²+y²)(2+x²+y²), which remains strictly positive uniformly on the whole real parameter plane under small perturbations. At two smooth complex points, implicit-function arcs retain a nonzero derivative for every missing entry simultaneously (choosing one of the two arcs per entry). Thus every datum in a genuine nonempty real open set has no real rank-4 completion but infinitely many possible complex values of each missing entry.

**[Exact certificate](sims/verify_q51_agent12.py)** (blob `834ed00977c6ac4895b94effbadb8faca21c1742`): exact rank-14 normal matrix, full block ranks, quaternion identities, determinant factorization and inverse formula, 182 off-diagonal X and 15 Y variation tests, all PASS locally. Proof of the open-set conclusion is analytic; no probabilistic inference.

**Priority and scope:** Primary v2 exact question and Definition 2.4 inspected 2026-12-04. Scoped searches favorable, not exhaustive; final journal PDF unavailable. This is an independent numbered question from [Q4.6](../circulant-real-rank-two/README.md), and does not itself establish three distinct typical ranks. Review required before one original is added to the verified ledger.

[Candidate catalog](../../results/candidate-solutions.md#entry-matrix-completion-positive-dimensional-real-obstruction-agent12).
