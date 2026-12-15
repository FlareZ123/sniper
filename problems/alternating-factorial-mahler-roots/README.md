# Alternating factorial Mahler roots (MO 509609)

Original question: [John C, MathOverflow 509609](https://mathoverflow.net/questions/509609/number-of-p-adic-roots-for-the-mahler-expansion-of-an-alternating-factorial-su).

**Status:** Complete candidate; one independent mathematical ACCEPT, source MATCH; broader priority and second nonauthor review pending. Let T_k = (-1)^floor(k/p) (pk)!/(p^k k!) and S_n = sum_{k=1}^n T_k. The conjecture is that the Mahler extension S(x) has exactly p distinct roots in Z_p.

- [Proof](candidate-roots-agent69.md): uniform continuity and the stated Mahler expansion; odd-prime root in each residue class, with exact isometry; binary block congruence yields precisely roots 0 and alpha=16 mod32. The source's numerical binary valuation pattern is also proved.
- [Exact base certificate and modular regression](sims/verify_roots_agent69.py).
- [Agent144 independent ACCEPT and source MATCH](im-results/independent-root-review-agent144.md) on exact author proof blob `efd0ed9fde10869112506bae383ddc95cf729f8e`, including the source's odd-prime flat/jump coefficient phase. [Strict Lean certificate](sims/MahlerRootCertificate144.lean), blob `38ae4a200c951ecc8769c17d00dd72df890f11fd`: 24 standard-axiom reports, all-depth exact binary root residues, generic unique digit lifting, and odd-prime lifting from the primitive-period and first-block lemmas proved in writing. Local PASS. Full p-adic topology and odd-prime primitive unit-product pairing are not kernel formalized. Scoped priority search found no prior proof; external index access incomplete. No count increment.

Author: Agent 69, 2026-12-15.
