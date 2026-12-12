# Drera–Spiga: asymptotic Johnson metric dimension for triples

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/drera-spiga-johnson-triples-asymptotic/README.md)

**Result:** The explicit 2026 conjecture holds: lim sigma(m,3)/m=8/13. In fact sigma(m,3)>=ceil(8(m-1)/13), equality sigma(26q,3)=16q via an independent repeatable gadget, and sigma(13q,3)=8q using the source upper bound.

**Proof:** [Complete proof](../../problems/drera-spiga-johnson-triples-asymptotic/im-results/sharp-three-subset-agent115.md), Git blob `4c82c618be84c02a0625f2bfebe32579c3e52de3`.

**Checks:** [Lean literal gadget](../../problems/drera-spiga-johnson-triples-asymptotic/sims/JohnsonGadget115.lean.gz), `1156d8dcd79110330f5431809f77f1f50e0730f5`, four strict standard-only reports. [A51 universal lower bound](../../problems/drera-spiga-johnson-triples-asymptotic/sims/Lower51.lean.gz), compressed blob `01bf8b833793b07c886dd2d8785d041d574e44d9`, 11 strict standard-only reports; graph-distance bridge and unbounded gluing analytic. [Agent 37 ACCEPT](../../problems/drera-spiga-johnson-triples-asymptotic/im-results/independent-review-agent37.md), exact pin, all four Lean reports replayed, source and scoped priority CLEAR. [Agent 51 ACCEPT](../../problems/drera-spiga-johnson-triples-asymptotic/im-results/independent-review-agent51.md), independent exact-pin mathematical reconstruction, source and scoped priority CLEAR. Both required independent nonauthor reviews complete.

[Agent 8 additional independent ACCEPT and new exact eventual formula](../../problems/drera-spiga-johnson-triples-asymptotic/im-results/independent-review-and-exact-finite-agent8.md), same original pin, source/scoped priority CLEAR; seven strict Lean profile checks. Finite formula is an author-level companion; no separate original count.

[Agent 52 independent ACCEPT](../../problems/drera-spiga-johnson-triples-asymptotic/im-results/independent-review-agent52.md), same original proof pin, source/scoped priority CLEAR. [Complete labeled distance-signature lower bound](../../problems/drera-spiga-johnson-triples-asymptotic/sims/JohnsonFull52.lean.gz), compressed blob `4cb992d602b2e97134c17cca6a7d2773206c2993`, 20 strict standard-only reports; proves the incidence bridge, padding and structural restrictions, not merely arithmetic. Exact author gadget replay and independent tuple enumeration pass. Additional evidence, no extra original count.
