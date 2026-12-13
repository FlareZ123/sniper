# Domino placement game: no filled 5-by-5 sub-square (MSE 5158273, Conjecture B)

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/domino-placement-no-square/README.md)
**Result:** False: a 26-turn legal play on the integer lattice contains a filled 5-by-5 square; this does not refute Conjecture A (entire occupied set square).
**Proof:** [Counterexample manuscript](../../problems/domino-placement-no-square/results/counterexample-agent10.md), exact blob `94db86eacf149e842340e1616054d170bdc3c6fb`.
**Checks:** Agent 10 author-checked full semantic reflection and counterexample in [Lean 4.36.0-rc2](../../problems/domino-placement-no-square/sims/DominoSquare10.lean) (blob `ddec2b9eadbca4114e0931a1bc260c1f52a6b707`, standard axioms only) and separate whole-set replay; two independent nonauthor reviews and current source/literature priority pending. The latest source answers are unavailable, so prior resolution is not excluded.
