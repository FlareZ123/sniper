# Cloitre: exact iterated Beatty shift intervals and stabilization (§7 Q2)
**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/cloitre-beatty-golomb/README.md)
**Result:** For nonsquare r every k≥2 has the same explicit closed shift interval, strictly larger than W_r^(1). For square r=s² every k≥1 has identical sets, empty for even s and half-open for odd s. This answers interval, eventual set and first stabilization index.
**Proof:** [Complete manuscript](../../problems/cloitre-beatty-golomb/im-results/iterated-threshold-agent102.md), exact Git blob `e19828b48e06b91f8e097a4142eb1b180ce1b69f`.
**Checks:** [Lean supporting lemmas](../../problems/cloitre-beatty-golomb/sims/Threshold102.lean), blob `393fbb46a85374baa45c9105fbf5e2dbdc106803`, eight strict kernel reports; [exact Python replay](../../problems/cloitre-beatty-golomb/sims/threshold_check.py), blob `798a9ad97ce0d33275b1d3c3d1e72d15fe3c42c5`, 129600 endpoint checks, 432 outside witnesses and 4599 square checks. Full density and quadratic analysis in prose. Source scope exact; independent mathematical reviews and priority clearance pending.
