# Entrywise ℓ₁ factor compression (MO 177286)

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/l1-factor-compression-incidence/README.md)

**Result:** Complete negative answer: the padded incidence matrix of K4 gives original entrywise ℓ₁ norm budgets 4 and 12, while every compressed factorization has product of norms ≥54>48; r=4 is the smallest possible failing inner dimension, even allowing complex factors.

**Proof:** [Complete manuscript](../../problems/l1-factor-compression-incidence/results/incidence-obstruction-agent12.md), exact Git blob `45317b107104fefdbf11286af946568313228563`.

**Checks:** [Literal fixed-size counterexample Lean certificate](../../problems/l1-factor-compression-incidence/sims/L1Compression12.lean), exact blob `be522675ce791b047ebca19140d9189c32af8843`, kernel PASS on Lean 4.36.0-rc2, only standard axioms. [Source and provisional priority](../../problems/l1-factor-compression-incidence/resources/source-and-priority.md). Two independent nonauthor mathematical ACCEPTs and independent source/priority clearance pending.
