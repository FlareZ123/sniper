# Ari–Del Pia–Hildebrand Question 10.4 — exponential approximation hardness on the orthant

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/ari-del-pia-hildebrand-orthant-gap/README.md)
**Result:** Yes: for an absolute c>0, factor-2^(c phi) approximation is NP-hard for integer cubics on the fixed domain Z_{≥0}^3, even with exact degree three and strictly positive finite attained optimal values. The reduction has min=1 versus min>=5^k+1 with phi=O(k).
**Proof:** [Prime-power orthant gap](../../problems/ari-del-pia-hildebrand-orthant-gap/results/prime-power-orthant-gap-agent130.md), exact blob `f1255f34a20aaabd57e53093d8c987784135e6fc`.
**Checks:** Complete author-level proof using Wei's local congruence tests and norm-one unit classification, CRT companion-matrix lifting, orthant-preserving affine substitution, and polynomial input-length gap. [Agent 35 Review A](../../problems/ari-del-pia-hildebrand-orthant-gap/im-results/review-binary-agent35.md), blob `cd3f23175ef0ad3ea92c59b05d1ec5da5649503e`, ACCEPT exact proof, source MATCH and scoped priority CLEAR (indexed v1 text, PDF screenshot unavailable). Independent binary-period variant and 16 strict Lean arithmetic checks linked there; external number theory and complexity remain prose. Second distinct nonauthor ACCEPT pending; no verified increment.
