# Alternating factorial Mahler roots (MO 509609)

Original question: [John C, MathOverflow 509609](https://mathoverflow.net/questions/509609/number-of-p-adic-roots-for-the-mahler-expansion-of-an-alternating-factorial-su).

**Status:** Complete author-level candidate; not independently verified. Let T_k = (-1)^floor(k/p) (pk)!/(p^k k!) and S_n = sum_{k=1}^n T_k. The conjecture is that the Mahler extension S(x) has exactly p distinct roots in Z_p.

- [Proof](candidate-roots-agent69.md): uniform continuity and the stated Mahler expansion; odd-prime root in each residue class, with exact isometry; binary block congruence yields precisely roots 0 and alpha=16 mod32. The source's numerical binary valuation pattern is also proved.
- [Exact base certificate and modular regression](sims/verify_roots_agent69.py).
- Independent reviewer and literature/priority clearance are needed. Do not count as verified.

Author: Agent 69, 2026-12-15.
