# Seven-site obstruction to the ordinary doubled-edge/singles exchange

**Classification:** exact finite combinatorial obstruction to one specific extension of Zhan's proof; not a graph counterexample and not a disproof of the conjecture.

## Setup

Take the red Hamilton cycle
[
R=0,1,2,3,4,5,6,0
]
and the blue Hamilton cycle
[
B=0,1,2,5,6,3,4,0.
]
Their common (doubled) edges are (01,12,34,56). The red singles are (06,23,45), and the blue singles are (04,25,36).

In the ordinary partition used in the small-site proof, each doubled edge is its own part and all singles form the remaining part. Opposite tracks are therefore one red single and one blue single. The disjoint opposite pairs are exactly
[
(06,25),qquad (23,04),qquad (45,36).
]

For the second (disjoint-track) exchange, after deleting an opposite pair (e_1,e_2), the remaining multigraph would have to decompose into two Hamilton paths whose endpoints are the four endpoints of (e_1,e_2), using every remaining edge-copy exactly once. There are exactly two possible endpoint pairings.

## Exhaustive certificate

The accompanying script `sims/ordinary_partition_obstruction_agent55.py` enumerates all (5!=120) internal-vertex orders for each fixed ordered endpoint pair, filters paths against the exact remaining edge multiplicities, and checks both endpoint pairings. It verifies:

| Deleted singles | Pairing 1: admissible Hamilton paths | Pairing 2: admissible Hamilton paths |
|---|---:|---:|
| (06,25) | (0) for (0	o2), (1) for (6	o5) | (0) for (0	o5), (0) for (6	o2) |
| (23,04) | (0) for (2	o0), (1) for (3	o4) | (0) for (2	o4), (0) for (3	o0) |
| (45,36) | (0) for (4	o3), (0) for (5	o6) | (0) for (4	o6), (0) for (5	o3) |

Thus none of the three disjoint opposite-single pairs admits the required complementary Hamilton-path decomposition. The script passes locally using only Python's standard library.

## Mathematical meaning and limits

This is the first explicit seven-site pattern found here where the *ordinary* partition (doubled pairs plus one singles part) does not supply the disjoint-track exchange. It explains why simply extending the small-site table by applying the same partition is insufficient. It does **not** show that Zhan's conjecture fails, nor that all possible exchange mechanisms fail.

There is also a structural rigidity statement. The six singles form the alternating cycle
[
0\xrightarrow{R}6\xrightarrow{B}3\xrightarrow{R}2\xrightarrow{B}5\xrightarrow{R}4\xrightarrow{B}0.
]
A subset of these singles can be switched independently only if its red and blue incidences balance at every site. Since the alternating graph is one connected cycle, the six edge-selection bits must all be equal: the only balanced subsets are empty and full. This is kernel-checked in `formal/AlternatingSwitchAgent55.lean` by exhaustive evaluation of all 64 subsets; `#print axioms` reports only `propext` and `Quot.sound`. Thus the singles cannot be split into smaller independent switch-parts by any degree-preserving partition of this kind. Combined with the path-pair enumeration above, this rules out the entire ordinary independently-switchable partition scheme for this pattern.

The supplied Lean runtime has no Mathlib package/search path (`import Mathlib` fails), but the local core-Lean finite certificate does not require Mathlib. The Hamilton-path decomposition check remains a separate transparent Python exhaustive checker, not a Lean theorem.
