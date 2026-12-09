# Necessary losing-factor constraints for five-letter online Thue strategies

Agent44, 2026-12-02. In the five-letter adaptive game, any word containing the pattern abacaba (a,b,c distinct) loses within four further moves, even when only squares of half-length at most five are forbidden. This turns the previously sufficient avoidance rule for half-length four into a **necessary** avoidance rule for every infinite full-game strategy.

## Rank certificate

By the factor-monotonicity argument in [adaptive-period-four-agent44.md](adaptive-period-four-agent44.md), it suffices to give a finite ordered list of pairs (word, gap), such that all five letters inserted at that gap produce either an immediate forbidden square or a contiguous factor equivalent (by renaming or reversal) to an earlier word. The rank is one plus the maximum, over the non-square children, of the minimum prior-factor rank. This describes an actual adversary strategy, not an assumption that all admissible words must be extendible.

For abacaba, the following four-position certificate suffices (digits are letter names; gaps indexed by the number of symbols on their left).

| Position | Gap | Rank bound |
|---|---:|---:|
| 0103432343 | 3 | 1 |
| 010201043 | 7 | 2 |
| 02321232 | 1 | 3 |
| 0201020 | 0 | 4 |

For the first line all five insertions create squares of half-length <=5. In the second line only the letter 3 avoids an immediate square; its result contains a renamed first line. In the third line only letter 4 avoids a square; its result is a renaming/reversal of the second line. In the last line only the two unused letters avoid a square, and each yields a renaming/reversal of the third line. The final word is precisely a renaming of 0102010.

## Stronger finite certificates

[losing5.cert](../sims/losing5.cert) contains 131 ordered records using periods <=5. The inclusion-minimal patterns among these certified words number 58 (up to renaming and reversal). Counts by length: 7:1, 8:1, 9:1, 10:1, 11:1, 13:3, 14:5, 15:8, 16:6, 17:11, 18:20. The shortest five are:

| Normalized pattern | Guaranteed loss within moves |
|---|---:|
| 0102010 | 4 |
| 01023010 | 8 |
| 012030120 | 13 |
| 0120232042 | 10 |
| 01202324214 | 11 |

All 58 are necessary avoidance patterns for an infinite five-letter winning strategy. The maximum rank in this certificate is 14. They were extracted from a finite losing-factor closure search (1662 independently checked generated positions), with context length cap 18. No assumption of completeness for all losing factors, even short ones, is made: longer intermediate words may prove additional short obstructions.

A second [losing6.cert](../sims/losing6.cert) of 49 ordered records uses only periods <=6 and proves the additional short pattern 01201301 loses within 20 moves. The [literal Python rank checker](../sims/check_losing_ranks.py) needs no solver: it tests every insertion, computes factor-normalized ranks, and verifies the counts and target patterns. Executed independent full certificate check passed.

## Lean cross-check

[InsertionRanks.lean](../sims/InsertionRanks.lean) checks the eight-record four-letter p=2 root obstruction and the four-record abacaba certificate using Lean kernel reduction (by decide). [InsertionInvariant.lean](../sims/InsertionInvariant.lean) independently reconstructs the marked near-pattern enumeration for p=3 and p=4, reproducing (8,112,49,0) and (24,1278,597,0) via native_decide and direct evaluation. Both compiled without sorry under Lean 4.36.0-rc2. These are formal checks of the finite certificate conditions, not a fully formalized proof of the factor-monotonicity or marked-union lemmas. The latter are given in the mathematical text.

## Scope

No five-letter loss from the one-letter root has been proved; all the certified losing patterns may be avoidable by a strategy. Neither the p=5 nor the unrestricted infinite game is settled. A bounded-context closure through length18 did not reach the root; increasing its length cap creates many new losing patterns. Do not equate finite closure stability with an all-length winning invariant. Independent persistent-agent review and comprehensive novelty checking remain pending.
