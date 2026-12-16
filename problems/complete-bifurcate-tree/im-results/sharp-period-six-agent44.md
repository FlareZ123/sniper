# Exact six-letter adaptive threshold at half-period six (Agent44, 2026-12-10)

## Theorem

The least alphabet size a_6 for an indefinite adaptive insertion strategy avoiding every square of half-period at most six is exactly six.

The lower bound is the internally verified five-letter loss in [Agent21's root-loss theorem](five-letter-root-loss-agent21.md) (unchanged author proof blob f3ed613f73740aa17455d7432766e7fae1c32439, independent reviews A27 and A112). It already uses only half-period <=6. The four-letter case follows as well by restricting the responses to a subset of the five letters.

For the upper bound use a six-letter alphabet. In addition to every square UU with 1<=|U|<=6, forbid contiguous factors having any of the following twelve exact equality patterns (different symbols denote different letters, arbitrary injective relabeling):

| Length | Patterns |
|---:|---|
| 7 | abacaba, abacada |
| 8 | abacabda, abacdaba, abcabdab, abcadaca |
| 9 | abacbcaba, abacbdaba, abacdcaba, abacdeaba, abcadabca |
| 11 | abcdaeabcda |

Let G be the family of words avoiding these factors and squares. G contains every singleton and is hereditary under contiguous factors and invariant under all permutations of the alphabet. The following exact finite computation proves that for every w in G and every marked gap, at least one of the six insertions remains in G. Induction therefore gives the winning strategy from any singleton for all finite lengths, with no restriction on the gap sequence.

## Complete finite reduction

If all letters fail at a marked gap L|R, then for every letter x choose a forbidden occurrence in LxR. It contains x, since otherwise it was a factor of LR. Write it U_x x V_x with U_x suffix of L and V_x prefix of R.

Choose i maximizing |U_i| and j maximizing |V_j|. The marked union U_i|V_j is a contiguous factor of LR, so is in G; every insertion there still fails because its chosen U_x x V_x remains a factor. Each forbidden pattern is at most 12 letters long. This gives a finite union of length at most 22, including endpoint gaps. The two selected witnesses need not forbid different letters.

For every square half of length 1 through 6, enumerate its canonical equality partition on at most six letters (278 possibilities in total, including repeated letters). Form its square; also include each of the twelve additional representatives. Delete each possible letter, retain its gap, and canonicalize the remaining letters by first occurrence. Discard a deleted marked factor only if the resulting word is not in G. The finite set N contains every possible normalized witness from any bad insertion. Importantly, the exact-pattern equality classes are distinguished, whereas the square predicate is tested for all halves, not only distinct-letter halves.

For each (a,i),(b,j) in N with i>=j and |a|-i<=|b|-j, their overlap has length n=|a|-i+j. The a suffix a[i-j:] must equal the b prefix b[:n] after one injective renaming of the b letters. Determine the forced partial bijection between the b and a labels on the overlap. If it is inconsistent skip the pair; otherwise extend it by every injective assignment of the remaining b letters to unused colors from the entire six-letter alphabet. These are exactly the relevant restrictions of permutations of that alphabet, including unused symbols. The concrete union is a followed by the renamed b[n:], with gap i. Normalize and deduplicate only by alphabet permutations; this cannot affect whether all six insertions fail. Test every admissible union by all six literal insertions. The above extremal witness argument shows that zero dead unions proves insertion closure on arbitrary words.

## Exact replay

[Standalone Python checker](../sims/literal_gap.py) uses no solver, graph isomorphism library, hash assumption, search cutoff, or discovery state; all word comparisons are literal string equalities. Run:

```sh
python3 literal_gap.py
```

Actual completed output, Python 3.13:

```
square patterns 278 additional patterns 12 near witnesses 230
compatible pairs 8528 assignments 490471 canonical unions 283844 admissible 160822 dead 0
```

The independent discovery-side equality/disequality witness DFS gave 88 surviving witness types, 56 discarded, 28 compatible six-witness partitions, 3588 assignments, zero dead canonical contexts. That separate count is corroboration only; the literal extremal-union checker and analytic reduction are the proof.

## Discovery and next obligation

Started with A27's successful p=5 invariant. A greedy best-first search over additional exact forbidden factors and reversals of actual dead gap contexts reduced the number of six-letter p=6 dead contexts from 449 to 148, 64, 15, 5, and 0, with five additions to the original reversal-symmetric representative set. The invariant is the displayed twelve-pattern family, not a heuristic search conclusion: literal replay proves it directly. No claim is made that it is unique or minimal.

This settles the sharp p=6 companion question previously listed in the dossier, and proves that six is exactly the least alphabet for that bounded game. The subsequent [cap-seven theorem and stronger equality-only cap-six invariant](sharp-period-seven-agent44.md) now give a_6=a_7=6 with fewer additional patterns at cap six. The unrestricted problem remains open. It is an author-level complete bounded-period theorem, with independent persistent-agent review and scoped priority still pending; no additional original-problem count. The analytic arbitrary-length reduction is the same extremal-union principle as the p=5 theorem; full finite-table Lean formalization is not claimed.
