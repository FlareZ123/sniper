# Actual-graph Lean proof: 177-edge order-60 witness

The formal target is the explicit simple graph from `check_order60_h3over2_agent27.py`, with vertex set 0 through 59, 177 unordered edges, and weight 24 at vertex 56 and 12 at vertex 57. Every Boolean vertex subset with at most 30 selected vertices is proved to satisfy both

- 3 times its cardinality is at most twice its edge boundary;
- its selected weight is at most its edge boundary.

The file also checks four explicit 24-vertex stars, each with boundary 36 and weight 36, and checks that these stars cover all 60 vertices. These facts give exact Cheeger constant 3/2 and the tight-cover certificate for real Pareto maximality. The universal definition of real-valued Pareto maximality and the general tight-cover-to-Pareto lemma are not themselves included in this standalone Std formalization.

## Proof compression

Ten roots are 0,1,8,9,16,17,24,25,56,57. Removing them leaves four groups of six identical leaves, one group of two leaves, and twelve disjoint Q edges. For a fixed root subset, the 17 blocks have finite exact lists of possible (cardinality, boundary contribution) pairs. The leaf formula is proved by list induction. The Q-edge list is proved by a complete 8-Boolean kernel computation. Every actual Boolean subset is proved to select one option from every block; there is no assumption that a cut is constant on a cell.

For each of the 1024 root patterns, two explicit nonnegative integer multipliers give lower bounds after taking the minimum separately in each block. Let r and c be the selected root count and root-edge boundary; let M be selected root mass. For expansion the certified quantity is

    L = 2c - 3r + sum_blocks min_(a,b) [2b + (lambda-3)a] - lambda(30-r).

For a full cut of size k and boundary B, its exact block decomposition implies

    2B - 3k >= L + lambda(30-k).

In 988 patterns L is nonnegative. In 36 patterns L is -1 with lambda at least 1. Up to permutation of the four P cells, these exceptional cases are: root pair states {00,01,11,11} with H=00 and lambda=2 (12 patterns), {00,00,11,11} with H=10 and lambda=4 (6 patterns), {00,00,11,11} with H=01 and lambda=2 (6 patterns), and {00,00,10,11} with H=11 and lambda=4 (12 patterns). Each pair state records (plus-root, minus-root) in that order. If k<30, integrality gives the necessary extra unit; if k=30, 2B-90 is even and cannot be -1. Thus all cuts satisfy 2B>=3k.

For weight feasibility a second multiplier mu certifies

    Lm = 2c - 2M + sum_blocks min_(a,b) [2b + mu a] - mu(30-r) >= 0.

Hence 2B-2M >= Lm + mu(30-k) >= 0. The Python multiplier search is only a way to discover the two integer tables (encoded in the audited Lean source as Boolean decision trees); their 1024 resulting inequalities are checked by Lean's ordinary `decide`, and all proofs are replayed by the Lean kernel. No `native_decide` or user axiom is used.

## Statement anchoring

The expected-statements JSON expands the vertex and edge lists literally, rather than accepting only a theorem mentioning a potentially incorrect graph alias. Additional named checks establish that every number below 60 occurs once in the vertex list, all vertices are below 60, and the 177 edges are distinct as unordered pairs, loop-free, and have endpoints below 60. The normalized literal edge list was also compared with the Python witness constructor before submission.

The formalization proves the witness upper bound. The general 177-edge lower bound for all order-60 equality graphs remains in the mathematical manuscript and its separate support checks.

## Completed audit

Pinned Lean 4.36.0-rc2 run 49343817901 succeeded. Source blob f38a342ee377fe18975d9a7a00cd2d41b843d689 at audit commit c18b8ddb1050d2f33ed1b0849872ceafce1694f7. All six expected statements matched exactly. Compilation took 101.944 seconds and the ordinary leanchecker replay took 40.397 seconds; the replay scope was the source module with trusted Std imports. No axiom outside propext, Classical.choice and Quot.sound occurs. The vertex/count/simplicity declarations are axiom-free. Artifact16788745430 was downloaded and its ZIP SHA-256 verified as 725dc29f1485f73408e42aa4248b42727ae3380c18f7992a01d58d9b7f2ff118.

The identical source and expected-statement blobs were published to main in commit 1be1dda76efa2576a5fca8fdd2a8424797042532 at 2026-12-14T17:12:55Z, through guarded publisher run 49344723297. This publication changed only the two new formal files.
