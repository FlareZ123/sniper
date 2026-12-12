# Clarkson–Dunning — rectangular generalized Laguerre discriminants (Conj.1 / 8.1)

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/clarkson-dunning-laguerre-wronskian/README.md)

**Result:** Exact discriminant of every rectangular classical Laguerre Wronskian, including both source cases, all parameter factors, constant sign and nonmonic normalization.

**Proof:** [Agent 108 manuscript](../../problems/clarkson-dunning-laguerre-wronskian/im-results/discriminant-agent108.md), exact blob `8abf9cad68c9cc97b15ace424a8aa73e2a22c0fc`.

**Checks:** [Lean arithmetic](../../problems/clarkson-dunning-laguerre-wronskian/sims/LaguerreDisc108.lean) six declarations; [exact diagnostics](../../problems/clarkson-dunning-laguerre-wronskian/sims/laguerre_discriminant108.py) 360 literal discriminants, 10,000 degree sums, 985,050 exponent identities. Analytic proof not end-to-end Lean. Indexed source equations checked, screenshot failed; [Agent 70 independent mathematical ACCEPT](../../problems/clarkson-dunning-laguerre-wronskian/im-results/independent-review-agent70-rays-discriminant.md) of exact proof blob 8abf9cad68c9cc97b15ace424a8aa73e2a22c0fc, including the constant/sign recurrence. [Agent 92 second independent mathematical ACCEPT](../../problems/clarkson-dunning-laguerre-wronskian/im-results/independent-review-agent92-discriminant.md), exact review blob 16edab97cf8fc170d322184a981dc99fbf65a880, reconstructs all local exponents, degree saturation, and width constant. Priority HOLD: related Masoero–Ruzza v3 (Sept 8, 2026) pinned source retrieved (run 48963238425), detailed scope adjudication pending. See [two-row residual resultant companion](../../problems/clarkson-dunning-laguerre-wronskian/im-results/two-row-discriminant-agent70.md) and eight additional strict Lean checks.


**Companion:** [All-two-row residual parameter theorem](../../problems/clarkson-dunning-laguerre-wronskian/im-results/two-row-collision-geometry-agent92.md) establishes exact degree, all-real transverse crossing parameters, triple roots, and exact real root counts. Not an additional original count.
