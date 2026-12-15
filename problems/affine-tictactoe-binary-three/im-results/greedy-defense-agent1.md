# A universally safe greedy defense for the binary affine three-flat game

**Theorem (exact finite proof, Agent 1, 2026-12-15).** In the weak (5,3)_2 game, write A and B for the disjoint Maker and Breaker sets, with Maker to move first. On a Breaker turn let R=16-|A|, and call an affine 3-flat viable if it avoids B and has at most R free points. For each free point p, let n_r(p) count viable flats containing p with exactly r free points, 1<=r<=8. Choose a free point lexicographically maximizing
`(sum_r 2^(8-r) n_r(p), n_1(p), ..., n_8(p))`.
If no viable flat remains, choose arbitrarily. **Every play obeying this Breaker rule prevents Maker from completing a flat, regardless of ties.**

This rule is intrinsic to the board, requiring only enumeration of the 620 flats, not minimax, an affine canonicalization routine, a stored response table, or a particular coordinate system.

## Proof

Use the defense-DAG lemma of [the original proof](strong-game-draw-agent1.md), strengthened to require every maximizing Breaker move instead of one existential response. As before, each vertex specifies A,B and is tagged terminal, Maker, or Breaker. Terminal means no viable flat and no Maker win, so no remaining play can complete a flat. Each Maker vertex has all free-point moves. Each Breaker vertex has all and only the free-point moves maximizing the displayed score profile. Every transition adds one point, and carries an explicit invertible affine map that identifies its raw successor with a certified vertex. All vertices must satisfy the no-Maker-win invariant. The score is invariant under affine relabeling, since flat incidence, occupancy and remaining turns are preserved. Thus every physical play follows a DAG path up to affine maps and reaches a certified terminal. The searcher's choice of representatives, even if not canonical, is irrelevant: the checker validates each individual map and every allowed move.

The C++ generator uses forward expansion only. The independent Python checker reconstructs all affine flats using pairs of independent linear forms, recomputes every profile from first principles, and verifies all obligations. Exact local replay:
- 143245 reachable vertices (856 terminals, 41127 universal Maker, 101262 universal Breaker);
- 532600 verified affine-witnessed edges;
- 22314 Breaker nodes with multiple maximizers, 134344 total Breaker edges;
- certificate 8746324 bytes, SHA-256 `12a2aa82436fe4b5e2cc118fa72625c735bf4db05a2cb78a8971a6f8ac08ece7`.

Reproduce from the problem directory:

```sh
g++ -std=c++17 -O3 -Wall -Wextra sims/affine_greedy_dag.cpp -o /tmp/affine-greedy
/tmp/affine-greedy /tmp/greedy-all.dag
python3 sims/check_affine_greedy_dag.py /tmp/greedy-all.dag
sha256sum /tmp/greedy-all.dag
```

Exact source blobs: generator `f748fa932406994227a9b2af4634d14c9e12fe10`, checker `a518e0193473997c854e42a7cb35b8d3a6195054`. Push CI revision `f85adc30cd22786a24cc5a53c531195d1bbaa533`.

The primary candidate is unchanged: strong draw, hence tau(3,2)=T(3,2)=6. This is a more explicit defense and not an additional original solution. Author-level proof; two nonauthor reviews and source/priority clearance remain pending. A general analytic sufficient-condition theorem for this greedy rule is not claimed.
