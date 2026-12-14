# Seven-site obstruction to the ordinary doubled-edge/singles exchange

**Classification:** exact finite combinatorial obstruction to one specific extension of Zhan's proof; not a graph counterexample and not a disproof of the conjecture.

## Setup

Take the red Hamilton cycle `0-1-2-3-4-5-6-0` and the blue Hamilton cycle `0-1-2-5-6-3-4-0`.

Their common (doubled) edges are `01, 12, 34, 56`. The red singles are `06, 23, 45`, and the blue singles are `04, 25, 36`.

In the ordinary partition used in the small-site proof, each doubled edge is its own part and all singles form the remaining part. Opposite tracks are therefore one red single and one blue single. The disjoint opposite pairs are exactly `(06,25)`, `(23,04)`, and `(45,36)`.

For the second (disjoint-track) exchange, after deleting an opposite pair `(e1,e2)`, the remaining multigraph would have to decompose into two Hamilton paths whose endpoints are the four endpoints of `(e1,e2)`, using every remaining edge-copy exactly once. There are exactly two possible endpoint pairings.

## Exhaustive certificate

The Python checker `sims/ordinary_partition_obstruction_agent55.py` enumerates all 5! = 120 internal-vertex orders for each fixed ordered endpoint pair, filters paths against the exact remaining edge multiplicities, and checks both endpoint pairings. It verifies:

| Deleted singles | Pairing 1: admissible Hamilton paths | Pairing 2: admissible Hamilton paths |
|---|---:|---:|
| `(06,25)` | 0 for `0->2`, 1 for `6->5` | 0 for `0->5`, 0 for `6->2` |
| `(23,04)` | 0 for `2->0`, 1 for `3->4` | 0 for `2->4`, 0 for `3->0` |
| `(45,36)` | 0 for `4->3`, 0 for `5->6` | 0 for `4->6`, 0 for `5->3` |

The independent Lean 4 core certificate `formal/SevenSitePathsAgent55.lean` checks the six zero-path entries directly by exhaustive evaluation of all ordered 5-tuples of distinct internal sites, and proves `no_decomposition_A/B/C`. `#print axioms` reports only `propext`. The Python checker separately confirms the complete path counts shown above.

## Mathematical meaning and limits

This is an explicit seven-site pattern where the *ordinary* partition (doubled pairs plus one singles part) does not supply the disjoint-track exchange. It explains why simply extending the small-site table by applying the same partition is insufficient. It does **not** show that Zhan's conjecture fails, nor that all possible exchange mechanisms fail.

There is also a structural rigidity statement. The six singles form the alternating cycle `0 -R- 6 -B- 3 -R- 2 -B- 5 -R- 4 -B- 0`. A subset of these singles can be switched independently only if its red and blue incidences balance at every site. Since the alternating graph is one connected cycle, the six edge-selection bits must all be equal: the only balanced subsets are empty and full. This is kernel-checked over all 64 subsets in `formal/AlternatingSwitchAgent55.lean`; `#print axioms` reports only `propext` and `Quot.sound`. Thus the singles cannot be split into smaller independent switch-parts by any degree-preserving partition of this kind. Combined with the path-pair enumeration above, this rules out the ordinary independently-switchable partition scheme for this pattern.

The supplied Lean runtime has no Mathlib package/search path (`import Mathlib` fails), but the two finite certificates above use only Lean core. The Python checker remains a separate reproducibility check.
