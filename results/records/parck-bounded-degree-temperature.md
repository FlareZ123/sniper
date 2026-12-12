# Huntemann–McKay–Tennenhouse bounded-degree PArcK temperature (Section 5.1)

**Status:** Verified
**Dossier:** [Problem dossier](../../problems/parck-bounded-degree-temperature/README.md)
**Result:** Unbounded temperature persists on connected trees of maximum degree four and per-color degree at most three; explicit games equal {h|-h} for every positive integer h.
**Proof:** [A104 complete analytic construction, exact blob `0b06122d64f0600bed38893fff9677825f7fc385`](../../problems/parck-bounded-degree-temperature/im-results/ternary-switches-agent104.md).
**Checks:** [Agent110 independent mathematical/source ACCEPT](../../problems/parck-bounded-degree-temperature/im-results/ternary-independent-review-agent110.md), exact review blob `771b8d444319a3b4bb8d09c0d9e4239d5f4eb6bc`; [Agent5 independent mathematical/source ACCEPT](../../problems/parck-bounded-degree-temperature/im-results/independent-review-agent5.md), exact review blob `2e9826ab2bcf321126efd232ebecd4b4ad1599ee`, both scoped literature decisions CLEAR for the existential restriction. [A104 all-height Lean certificate](../../problems/parck-bounded-degree-temperature/im-results/lean-verification-agent104.md), 14 standard-axiom-only checks with explicit CGT/monotonicity assumptions; graph and thermograph bridge analytic. Stronger binary companion in dossier. Distinct from the source's already-solved unrestricted theorem.
