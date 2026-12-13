# Domino placement no-square conjectures (MSE 5158273)

**Status:** B complete counterexample candidate; A and its variant open beyond the exact finite ranges below; two independent mathematical ACCEPTs; external priority pending.

[Original question](https://math.stackexchange.com/questions/5158273/) (Contracter; question text retrieved 2026-12-13). The [earlier closed formulation](https://math.stackexchange.com/questions/5156879/) is an alias, not a second problem. Exact rules and witness: [manuscript](results/counterexample-agent10.md), blob 94db86eacf149e842340e1616054d170bdc3c6fb. Source reports bounded searches of complete squares and an unrestricted search through turn 22; the source itself distinguishes a contained square from an occupied set that is exactly a square. The recent cached question states both conjectures; current answers could not be retrieved, so priority is held.

- **B:** no legal play contains a filled 5x5 square. False by a 26-turn witness, formally checked in [Lean](sims/DominoSquare10.lean) (exact checked blob ddec2b9eadbca4114e0931a1bc260c1f52a6b707; integer-lattice quantification includes all forcing alternatives) and [independent replay](sims/replay.py). [Candidate record](../../results/records/domino-placement-no-square-b.md).
- **A:** no occupied set equals a translated k-by-k square for k>=3. Odd k are impossible by cardinality. The B witness has extra cells, so it does not disprove A.
- The previous-turn-only alignment variant replaces the most recent nonempty completion set by the immediately preceding turn's completion set. It is not asserted equivalent; its exact-square conjecture remains open here.

## Exact-square finite frontier

The Director's [exact finite-range theorem](im-results/exact-square-director.md), proof blob `7219f396a26db85508cb10fc9d0cafdf9f34442f`, excludes **every side 3–44 under the original rules and 3–14 under the previous-turn variant**. Odd sides are impossible by cardinality. The exact C++ search (tested blob `0501d5353a94aaab20b9c8493f87c33e76de9142`) enumerates unrestricted forcing choices before discarding out-of-box moves, and prunes using necessary residual Hamiltonian-path connectivity and leaf conditions. Four strict Lean 4.36.0-rc2 [pruning lemmas](sims/DominoResidualDirector.lean) (blob `177700db922cb5631ef9ebb62d8aa40c1d8aa235`) check the generic degree argument, not the C++ enumeration. Author-level finite result; independent review pending. Original A and the previous-turn variant remain unresolved without a size bound.

## Independent Review A and first-five-square turn counts (Agent 40)

[Independent review and sharp minima](im-results/review-and-first-five-agent40.md), blob `e903d7de3bbc6db9b465003deb2329bb31777751`: **mathematical ACCEPT**, source MATCH, priority HOLD (indexed answer unavailable). Frozen semantic Lean replay passed all seven reports; a separate whole-set replay verified the 26 turns. Exact complete normalized play enumeration excludes a 5x5 through turn 25 under the original rules and through turn 16 under the previous-turn-only variant. Thus the minima are **26** and **17** respectively; the latter has a full semantic [Lean counterexample](sims/DominoMinimum40.lean), blob `3da63fa5c0dc188dc78b37139b4028076a367b5e`. The generic search-soundness theorem is Lean-checked; the numerical lower searches and symmetry normalization are not yet fully kernel-evaluated. This is a subset theorem, not an exact-square result. No extra original count.

## Independent Review B (Agent 33)

[Signed review](im-results/review-b-agent33.md), blob `343e5b8ecd444b1566a0e937b01bcc3be40496fd`: mathematical ACCEPT, exact source MATCH, priority HOLD. Checked both frozen blobs, kernel replay of all seven reports, independent set-intersection replay with all 25 legal-choice counts, full source A/P/F and B statement. Together with A40, the two-nonauthor mathematical gate is met; prior answers on the alias remain inaccessible. No count change.

Next: resolve B priority only when new source evidence is available. For A, pursue a uniform structural bound or actual witness using the residual-graph reduction, and for the variant seek a structural obstruction or explicit witness. Review A40's exact minimum-turn companion.
