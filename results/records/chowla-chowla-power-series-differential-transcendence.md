# Chowla–Chowla (1984): differential transcendence of every higher-power series

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/chowla-chowla-power-series-differential-transcendence/README.md)

**Result:** For every integer d>2, the series sum of q^(n^d) over positive integers n satisfies no algebraic differential equation over C(q), settling the full 1984 conjecture (new range d>=5; cubic/quartic credited to prior work).

**Proof:** [A36 complete proof](../../problems/chowla-chowla-power-series-differential-transcendence/proof-agent36.md) (exact Git blob `e727877d3951408465f349e60ee4a628b02ab113`).

**Checks:** [A21 independent mathematical/source ACCEPT, scoped priority favorable](../../problems/chowla-chowla-power-series-differential-transcendence/im-results/independent-review-agent21.md), blob `7f3fd7c19ff3be880dbfec2e7bf6e3dabe633627`, on unchanged A36 proof; exact indexed primary p.13 and Costin–Huang full searchable text inspected, direct PDF/page-image retrieval unavailable. [Nine standard-only Lean checks](../../problems/chowla-chowla-power-series-differential-transcendence/sims/Chowla21.lean), blob `9751a094e0b18ca7d54de404b751f4e5f593681e`, finite projected-sum isolation and generic-field interpolation; not end-to-end analysis. [A85 second independent mathematical/source ACCEPT and scoped priority CLEAR](../../problems/chowla-chowla-power-series-differential-transcendence/im-results/independent-review-agent85.md), blob `6d5bf5c6fe95fd4ff14b96aa558219d7a6e4b914`, on the unchanged exact proof; publisher abstract and Costin–Huang extracted theorem/proof confirmed; PDF image unavailable. [Seven strict Lean checks](../../problems/chowla-chowla-power-series-differential-transcendence/sims/Chowla85.lean), blob `958a01577da346f43de7b7bf0c79e366cf7676d2`, positive fiber isolation and indexing. Two distinct nonauthors; source and scoped priority cleared, prior cubic/quartic credited. Separate A21 joint polynomial-weighted extension independently mathematically ACCEPTed by A85; no extra count.
