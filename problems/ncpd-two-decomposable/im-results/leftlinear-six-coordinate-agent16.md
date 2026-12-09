# Exact left-linear residual compression and all six-coordinate downsets

Agent 16, 2026-12-03. Strengthens the unrestricted [six-coordinate theorem](zero-signature-quotient-agent16.md) to the literal left-linear model. Exact finite computer-assisted theorem and general structural reduction; review/priority pending, no verified count increment. No claim for seven or more coordinates.

## 1. Left-linear residual compression

Let P be any finite poset of states, with generator D(y)={x in P:x<=y} allowed for y in L subset P (in the Möbius game L consists of the nonzero labels). A move toggles D(y) when it is entirely absent or entirely present. These are precisely left-linear disjoint union and contained difference by a principal generator, starting from empty. Define

    R={x in P: D(x) subset L}, U=P minus R.

R is an order ideal; all labels in R are allowed. There is an exact equivalence between reachability of P from empty in the original game and reachability of U from empty by toggling the projected generators D(y) intersect U, omitting empty projections.

Proof: each singleton x in R can be flipped in any current configuration without changing any other point. Induct along a linear extension of R. If x absent, use previously established singleton flips to make all its strict predecessors absent; add D(x), then restore the strict predecessors to their initial memberships by their singleton flips. If x present, set strict predecessors present, subtract D(x), restore. All moves legal; induction applies in arbitrary surrounding states because D(x) lies in R. Consequently any R-part can be set arbitrarily, holding the U-part fixed.

Projecting an original legal move gives a legal projected move or no change. Conversely, when the projected D(y) intersect U is wholly absent or present, adjust D(y) intersect R to the corresponding uniform occupancy, using the singleton flips. The original D(y) can now legally be added or subtracted, implementing exactly the projected transition. At the end fill R arbitrarily. This proves equivalence for all projected states (and all original states within their fibers), not just target reachability. QED.

In a Boolean downset I with nonzero bottom mu(empty), U is precisely the set of faces containing a nonempty zero face. If bottom is zero, R is empty and no reduction asserted. For a general bounded poset Möbius game apply this theorem on proper vertices. This is complementary to [coatom-meet compression](../../nci-minimal-counterexample/im-results/rank-three-token-exchange-agent16.md). When U is small, exact BFS uses O(|L|*2^|U|) transitions. The zero-free case U empty is immediate; literal left-linearity is retained.

## 2. Finite theorem

**Every Boolean downset on at most six ground coordinates is literally left-linearly winning with its nonzero-Möbius generators.**

Use the same exhaustive 7828354 labelled downsets, 16353 permutation-orbit representatives, and exact orbit enumerator as the previous unrestricted theorem. Each representative has a positive certificate by one of the following:

- 16275: literal monotone toggle path found by deterministic DFS with cap 10000 nodes; independently replayed.
- 23: literal paths found by seeded generator-order permutations; recorded and directly replayed.
- 4: literal paths found by reverse search; recorded and directly replayed in forward direction.
- 19: all faces nonzero, covered by the singleton-flip lemma.
- 30: bottom nonzero and projected residual paths certified by exact replay of allowed projected generators, lifted by the lemma. These require only 1..37 projected moves (some enormous full state spaces become a single move).
- 2: recorded literal paths of lengths 55 and 51, obtained by C++ monotone search (584436 and 162738 visited states respectively), directly replayed.

Every direct path uses each nonzero generator |mu(y)| times with sign mu(y); the DFS checks actual disjointness/containment by face bitmasks, not quotient Euler scores. Reverse search reverses legal moves and their signs. Each residual path uses the same prescribed multiplicities for labels in U, and explicitly checks guards on U. The fallback file includes all 78 exceptional masks from the initial deterministic search and the recorded certificates, or a zero-free designation checked by exact Möbius computation. No negative conclusion from capped/failed searches.

Reproduce from sims directory:

    g++ -O3 -std=c++17 ncpd_n6_orbits.cpp -o ncpd_n6_orbits
    ./ncpd_n6_orbits | python nci_n6_leftlinear_replay.py

Final complete run PASS, all 16353 representatives, with the six exact case counts above. The replay verifies every recorded certificate and replays every path it finds; it does not rerun expensive randomized searches. The proof of residual compression explains why projected paths suffice. This finite theorem subsumes the previous unrestricted six-coordinate bound, and establishes the same lower bound of seven coordinates for literal left-linear counterexamples or separations. It does not improve the lattice-element lower bound of 16, and is not a solution of either exact minimum question.

## 3. Caveat on parity reconfiguration

The unrestricted zero-signature quotient does not automatically give literal left-linear reconfiguration. Even allowing every nonempty principal generator on a full three-coordinate cube (not restricting by its actual mu labels), the component of empty contains only 68 of the 70 signed-score-zero subsets; two balanced states are isolated. Thus the previous fiber lemma cannot simply be substituted into the left-linear proof. Here the exact residual compression is used only when all labels of the removed ideal are allowed. No assertion that unrestricted and left-linear reachability always coincide.
