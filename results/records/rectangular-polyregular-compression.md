# Compression compatibility versus rectangular polyregularity (ICALP 2026, §4 Q1)

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/rectangular-polyregular-compression/README.md)
**Result:** The converse to Bojańczyk–Lohrey Theorem 17 is false: the unary scattered-`ab` count is polyregular and SLP-compression-compatible but not rectangular polyregular.
**Proof:** [Buffered interchange manuscript](../../problems/rectangular-polyregular-compression/results/buffered-interchange.md), exact blob `bfa07ff87b615afcb0d779f2be97d2ed51a2abd9`.
**Checks:** Author proof and source statement inspected; [A31 independent mathematical ACCEPT and source MATCH](../../problems/rectangular-polyregular-compression/im-results/invertible-membership-review-agent31.md) (review blob `350c6af39f443b38e5047f87f6f30bc6cc9a78b4`); scoped accessible priority search found no intervening solution; second nonauthor review and final priority decision pending. [Lean supporting lemmas](../../sims/BufferedInterchange59.lean) (blob `f83481a83bdd51d30d7b8cb1ac4267b425e3ea4a`) passed Lean 4.36.0-rc2, Std only, with no sorryAx/custom axioms; not a full formalization of all generators. [Companion scattered-polynomial classification](../../problems/rectangular-polyregular-compression/results/scattered-polynomial-classification.md) (blob `e934a074eb6cb91c514b40449d8a3512578c249a`).
