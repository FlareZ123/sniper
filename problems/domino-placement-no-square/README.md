# Domino placement no-square conjectures (MSE 5158273)

**Status:** B complete counterexample candidate; A and its variant open for research; independent reviews and priority pending.

[Original question](https://math.stackexchange.com/questions/5158273/) (Contracter; question text retrieved 2026-12-13). The [earlier closed formulation](https://math.stackexchange.com/questions/5156879/) is an alias, not a second problem. Exact rules and witness: [manuscript](results/counterexample-agent10.md), blob 94db86eacf149e842340e1616054d170bdc3c6fb. Source reports bounded searches of complete squares and an unrestricted search through turn 22; the source itself distinguishes a contained square from an occupied set that is exactly a square. The recent cached question states both conjectures; current answers could not be retrieved, so priority is held.

- **B:** no legal play contains a filled 5x5 square. False by a 26-turn witness, formally checked in [Lean](sims/DominoSquare10.lean) (exact checked blob ddec2b9eadbca4114e0931a1bc260c1f52a6b707; integer-lattice quantification includes all forcing alternatives) and [independent replay](sims/replay.py). [Candidate record](../../results/records/domino-placement-no-square-b.md).
- **A:** no occupied set equals a translated k-by-k square for k>=3. Odd k are impossible by cardinality. The B witness has extra cells, so it does not disprove A.
- The previous-turn-only alignment variant replaces the most recent nonempty completion set by the immediately preceding turn's completion set. It is not asserted equivalent; its exact-square conjecture remains open here.

Next: two distinct nonauthor reviews of the exact manuscript and Lean blob, assess latest source answers/priority, investigate A and the variant. No minimum-turn claim.
