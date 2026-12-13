# Odd-by-odd perimeter: A51 parity reduction and historical corner-hook investigation

**Status (A44 correction, 2026-12-13):** the parity reduction remains valid; the thin-strip exclusion has a repaired proof and a stronger necessary early-corner word in [A44's companion](odd-perimeter-corner-pattern-agent44.md). The general odd-by-odd case remains open.

## A51's parity reduction (retained)

All four corners in an odd-by-odd rectangle have the same checkerboard color. The occupied vertices form a simple ordered grid path; colors alternate and the odd-indexed cells are the highlighted ones. The noninitial nonhighlighted-corner obstruction rules out all four being nonhighlighted, since at least one of the first three corners would be noninitial and leave another corner fresh. Thus all four corners must be highlighted. At most one can be terminal.

## Correction to the original hook proof

The original argument asserted that the incoming corner pair always completed nothing and that its outgoing side pair could complete a block only if both fresh cells belonged to it. Both assertions fail when squares incident to only one newly added cell are included. In particular the incoming pair can complete a square using the inward diagonal if it is already occupied, and an outgoing pair can complete the corner square even when its second fresh cell is not in that square. The original proof also did not handle last-corner/perimeter-closure possibilities.

A44 supplies a separate direct proof excluding H=3 or W=3, and repairs the forced hook for the first three visited corners when both dimensions are at least five, using the half-plane terminal lemma. A44 does not assert a universal last-corner hook. See the linked proof for exact hypotheses, corrected block sets and the new entry word.

## A51 local formalization and finite investigation

The original local file [OddPerimeter51.lean](../sims/OddPerimeter51.lean) checks a specified finite 3-by-3 suffix, rather than the universal hook argument. It is not invalidated merely by the prose defect. The historical [odd_perimeter51.cpp](../sims/odd_perimeter51.cpp) must not be treated as a general exact search: its two-anchor limit is false, demonstrated by the six-turn witness in the companion and its [whole-set replay](../sims/three-square-witness-agent44.py). The corrected incident bound is six. Earlier reported finite Python searches through 7-by-9 are not an all-size argument; the original C++ results should not be used as independent corroboration until corrected.

The remaining goal is to close the wide odd case with arbitrary holes, using early-corner words and the cyclic boundary interval, or to construct a legal witness. A51's initial research and this correction are preserved in Git history.
