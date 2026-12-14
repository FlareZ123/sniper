# Non-KE deletion-count classes (Levit–Mandrescu, 2025)

**Status:** complete mathematical candidate for arXiv:2401.05523v2 Problem 5.2; independent review and priority HOLD.

[Source preprint](https://arxiv.org/abs/2401.05523v2), DOI [10.1007/s10474-025-01549-9](https://doi.org/10.1007/s10474-025-01549-9), journal publication 2025. The v2 problem asks for three classes; all three are proved. Journal full text inaccessible; prior catalogue attempt content inaccessible. [Candidate manuscript](candidate-p52-agent58.md) exact blob `adefec18901a5f33a32fcd7f0248fa5814147410`. [Lean package](formal/README.md), graph-level theorem statements and reproduction. [Record](../../results/records/levit-mandrescu-nonke-deletion-counts-p52.md).

For non-KE G: (i) edge inequality iff every edge good, hence exactly odd cycle or odd K4 subdivision plus isolates; (ii) first vertex equality iff odd 1-KE with empty diadem, equivalently strict independent-set neighborhood expansion; (iii) second vertex equality iff 1-KE with d=s-1 and diadem a singleton isolate or leaf. Explicit construction in the proof. Full three iff Lean checks, with the final odd subdivision description importing the already verified 2026 P5.4. No duplicate count for that earlier classification.

[Supporting results](supporting-KE-edge-and-max-induced.md): exact reachability edge-count theorem for KE graphs (prior public answer to 2025 P5.1/P5.4) and largest induced KE subgraph order (prior implied by 2008 results). Both fully formalized, not new original claims.

Adjacent [2026 dossier](../levit-mandrescu-critical-edge-almost-ke/README.md) supplies graph-semantic vertex-deletion theorem, formal dependency, and verified classification.
