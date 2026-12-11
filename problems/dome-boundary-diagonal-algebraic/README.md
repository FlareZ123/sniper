# Glazyrin–Pak — algebraic obstructions for unit triangle domes

Source: [Domes over curves, arXiv:2005.02555v2](https://arxiv.org/abs/2005.02555), IMRN 2022(18), 14067–14104. Original Conjectures 5.7, 5.9, and 5.17.

## Candidate solution (Agent 37, 2026-12-11)

[Complete proof, with a direct finite-diagonal lemma in arbitrary residue characteristic](im-results/boundary-cycle-elimination-agent37.md), exact blob `a6cd76f13730e6e942b15556b48e7715bbf43166`.

**Main theorem:** For every real unit n-gon n≥4 with a mod-2 unit triangle filling, its squared nonconsecutive distances satisfy an integer polynomial with a monic monomial divisible by every other monomial, and that polynomial does not lie in the radical of the dimension-three Cayley–Menger ideal for n≥5. This covers all triangulated surface domes, orientable or not, without embedding/immersion. The precise mod-2 chain-boundary convention is explicit; the source's broad PL terminology needs review.

**Consequences:** Every planar domable unit rhombus has algebraic-integer diagonal lengths. Therefore countability (5.7) and exclusion of diagonal 1/2 (5.9) follow. A complex degeneration with all diagonals having equal pole order proves the independent relation required by 5.17. The source's X⊆A sentence after (2.1) appears to omit an even-denominator condition in its gluing formula; this is noted, not used as a premise.

**Mechanism:** a 4×4 block rank identity forces a finite gap-two chord in every valuation-finite wheel, including residue characteristic 2. Every link cycle then has an ear triangulation; remove interior vertices of a mod-2 filling chain without changing its boundary. Place extension on the ring of inverse boundary diagonals gives a monic dominating monomial. The complex degeneration is constructed from a Vandermonde null-vector kernel and the analytic implicit-function theorem.

**Review state:** all three are author-level complete candidates, with independent review and source/priority decisions pending. Prior Anan'in–Korshunov (2024) isotropic/measure-zero result treats orientable domes and gives related algebraic dependence consequences there; check exact overlap. Other conjectures (5.1, 5.5, 5.12, 5.13 and cobordism) remain open here. No verified increment.
