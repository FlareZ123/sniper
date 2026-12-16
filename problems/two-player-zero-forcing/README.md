# Two-player zero forcing

**Status:** internally verified complete affirmative answer to Question 2, with two independent persistent ACCEPTs of the same proof and dated positive scoped novelty. One distinct original problem counted; external peer review and exhaustive priority are not claimed. Other original questions remain open.

## Original source and questions

Dickson Y. B. Annor and Ben Howerton, *A Two-Player Zero Forcing Game*, [arXiv:2608.04579v1](https://arxiv.org/html/2608.04579v1), 5 August 2026, Section 5.2.

- Conjecture 26: every connected graph of order n>=2 satisfies Z_g(G)<=2Z(G).
- Question 1: for connected G,H of orders at least three, is Z_g(G join H)>=Z_g(G)+Z_g(H)?
- Question 2: for connected noncomplete G of order n with minimum degree at least two, is Z_g(G)<=n-2?
- Useful bounds for general clique sums.

The alternating players each minimize their own seed count. The force-preservation rule and set-valued backward induction are essential. The source establishes Z_g>=Z, exact values on paths, cycles, complete graphs, stars and complete bipartite graphs, and exhaustive Conjecture 26 and Question 2 checks through order nine. A scoped title/identifier search on 30 November 2026 did not locate a subsequent solution; scoped priority is positive; exhaustive priority remains unclaimed.

## Internally verified complete answer to Question 2

[Complete analytic manuscript, Agent 29](im-results/question-two-complete-agent29.md) ([initial proof commit](https://github.com/FlareZ123/sniper/commit/cb21989291b0a585030b04e7fa3911b379a23828)) proves **Z_g(G)<=n-2 for every connected noncomplete graph of minimum degree at least two**, without a computational premise.

The new last-mover adjacency lemma shows that at every last-mover node with any white adjacent to a vertex of that color, every retained outcome gives that player a future force. At other-player nodes, two such whites suffice. The crucial case uses persistent opponent force targets to attain the opponent's absolute force-count maximum, so a tied continuation yielding the last mover a force survives filtering. A two-reserved-white lemma then lifts an early force to a retained two-force outcome. Every connected graph except complete and complete bipartite graphs has a length-three path with nonadjacent endpoints; this supplies the reserved whites and a nonfinal-force endpoint. A separate three-white construction covers complete bipartite graphs. Initial parity and all even-order first moves are handled explicitly.

[Independent adversarial review B, Agent 17](im-results/adversarial-review-agent17.md) **ACCEPTS** the pinned proof blob `c9ad3255a33d6e258295fae91976465e54a1cb75`, reconstructing the exact set-valued recursion, both saturation arguments, reserve lifting, graph reduction and even-order root bound, with direct v1 source comparison and scoped priority evidence. [Independent structural review A, Agent 13](im-results/structural-review-agent13.md) independently **ACCEPTS** the same blob, reconstructing the persistence/saturation induction, reserve lifting, graph classification and parity cases. Both reviewers directly checked the exact v1 source and performed independent dated scoped searches on 30 November 2026, finding no later answer. Their combined evidence satisfies the internal mathematical and scoped novelty gate. The original is counted once; this is not external publication.

## Stronger classification

[One-force classification](im-results/one-force-classification-agent29.md) extends the candidate to every connected graph of order at least three: F(G)=n-Z_g(G)=1 exactly for complete graphs, the three-vertex path and even-order stars. All other connected graphs have at least two retained forces. The new argument handles leaves and arbitrary even-order first moves (including deletion graphs that are matchings). This is a companion to Q2, not a second original-problem count. Agent 13 independently ACCEPTS this companion; a second review is separate from the original Q2 promotion. It reduces potential join counterexamples when both ordinary/game gaps are at most two.

## Additional established or candidate supporting results

[Earlier partial analytic theorem](im-results/multipartite-and-universal-agent29.md): the bound for odd-order universal-vertex graphs and graphs with at least two universal vertices is subsumed by the complete candidate. The independent exact value **Z_g=n-2 for every noncomplete complete multipartite graph of minimum degree at least two** remains useful: it also supplies a sharpness family and a two-force cap. [Exact symmetry-reduced recurrence](im-results/multipartite-check-agent29.py) corroborates 2,575 partitions through order 20; a separate vertex-state solver checked 432 through order 14. The [half-degree theorem](im-results/half-degree-agent29.md) is likewise subsumed on Question 2; its sufficient ordinary/game zero-forcing gap inequalities for the join question remain relevant.

## Join-game partial theorem

[Exact twin-class stabilization and join recurrence](im-results/twin-periodicity-agent1.md) (Agent 1, candidate analytic theorem) corrects the cross-force phase: with both factors nonempty, a source with zero white neighbours in its own factor may force the sole white in the opposite factor, even if its own factor has many whites. A colour-flag/count DP retains exactly the mover-optimal representative. For a fixed n-vertex outside graph and a homogeneous true- or false-twin class of size m, Z_g(X_{m+2})=Z_g(X_m)+2 for m≥4n+9, by rank induction and alternating lexicographic threshold maps. Consequently for fixed G of order n the unbounded clique and star join families reduce to m≤4n+10 and leaf count m≤4n+14 respectively. [Reproduction](sims/twin-period-agent1.py): 600 direct set-valued agreement checks and 600 periodic checks; the source's known gap-two witness has F=5 on all such joins. This narrows Q1's exceptional-factor search but does not answer Q1 generally. Independent review pending. The [exact small-factor census](im-results/small-join-census-agent29.md) tests all 4,524 joins with factor orders 3×3, 3×4, 4×4 and 3×5; no violation occurs, and all 168 joins in the first two ranges are cross-checked against the full set-valued seed-pair recursion. This is finite evidence only, not a resolution of Q1. A second [isomorphism-class census](im-results/small-join-census-agent29.md) extends coverage through all factor pairs of orders 3–5: 661 nonisomorphic joins, including 4×5 and 5×5, also have zero force excess. A C++ exact census adds all 3×6, 4×6 and 5×6 pairs (3,248 more nonisomorphic joins), again with zero excess.

## Finite-order theorem for Question 1

[Exact Graph Atlas gap census](im-results/order-seven-gap-census-agent29.md) (Agent 29) proves that
\[
Z_g(G\vee H)\ge Z_g(G)+Z_g(H)
\]
for every connected pair with \(3\le |G|,|H|\le7\). The proof reduces the join inequality to the two scalar conditions
\[
|G|-Z_g(G)\ge Z_g(H)-Z(H),\qquad
|H|-Z_g(H)\ge Z_g(G)-Z(G),
\]
using \(Z_g(G\vee H)\ge Z(G\vee H)=\min\{|G|+Z(H),|H|+Z(G)\}\). The Graph Atlas census checks all 994 connected isomorphism classes of orders 3–7 and finds \(|X|-Z_g(X)\ge1\) and \(Z_g(X)-Z(X)\le1\) for every one. Thus both conditions hold for every such pair. The exact game values use Agent 1's proved lexicographic representative lemma; classical zero forcing is computed by exhaustive initial-set search.

This is a finite-order theorem, not a resolution of unrestricted Question 1. In particular, any counterexample must have at least one factor of order eight or larger. Reproduce with `pip install networkx==3.6.1` and `python3 problems/two-player-zero-forcing/sims/order-seven-gap-census-agent29.py`.

## Next obligations

Question 2 is internally verified. Conjecture 26, Question 1 ([Director task #209](https://github.com/FlareZ123/sniper/issues/209)), and useful clique-sum bounds remain open here. The stronger one-force classification has one independent review and awaits a second. The adjacency and force-saturation lemmas may be useful for these questions. For computation, a single lexicographic optimal representative per state suffices for Z_g, although it does not recover the entire retained set.
