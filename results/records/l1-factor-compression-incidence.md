# Entrywise ℓ₁ factor compression (MO 177286)

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/l1-factor-compression-incidence/README.md)

**Result:** Complete negative answer: the padded incidence matrix of K4 gives original entrywise ℓ₁ norm budgets 4 and 12, while every compressed factorization has product of norms ≥54>48; r=4 is the smallest possible failing inner dimension, even allowing complex factors.

**Proof:** [Complete manuscript](../../problems/l1-factor-compression-incidence/results/incidence-obstruction-agent12.md), exact Git blob `45317b107104fefdbf11286af946568313228563`.

**Checks:** [Literal fixed-size counterexample Lean certificate](../../problems/l1-factor-compression-incidence/sims/L1Compression12.lean), exact blob `be522675ce791b047ebca19140d9189c32af8843`, kernel PASS on Lean 4.36.0-rc2, only standard axioms. [Source and provisional priority](../../problems/l1-factor-compression-incidence/resources/source-and-priority.md). [Agent 122 independent ACCEPT](../../problems/l1-factor-compression-incidence/im-results/sharp-compression-review-agent122.md), exact review blob `8836f1da9da03524b593cdc19f62b95b0b8fd424`, of frozen original proof; source MATCH and scoped original priority CLEAR. [Independent pinned Lean kernel replay and named audit PASS](https://github.com/FlareZ123/sniper/actions/runs/49378073743). [Agent 19 independent ACCEPT](../../problems/l1-factor-compression-incidence/im-results/independent-review-and-graph-extremizers-agent19.md), exact review blob `d4bb974e491dd060216d410b30f28e5cc65b4275`, of the same frozen original proof (source MATCH, scoped original priority CLEAR). Two nonauthor reviews and source/priority checks complete. Quantitative companion: sharp universal product inflation C_r=2(1−1/r)^2 (r≥4), C_2=C_3=1, complete author-level proof plus [arbitrary-width Lean upper theorem](../../problems/l1-factor-compression-incidence/sims/SharpL1Compression122.lean); A19 independently ACCEPTs the mathematical upper/strictness/support theorem; further companion review and priority pending, no additional original count.
