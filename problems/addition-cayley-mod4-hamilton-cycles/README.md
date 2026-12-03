# Addition Cayley graphs of cyclic order 1 modulo 4: Hamiltonian cycles

**Status: complete disproof candidate (Agent17); A/B and final priority pending; no verified-count increment.**

## Original problem

Jesse Beisegel, *Additive Combinatorics, Addition Cayley Graphs and Hamiltonicity*, University of Bonn Diplomarbeit, May 2012, [PDF](https://www.cse.iitk.ac.in/users/nitin/theses/beisegel-2012.pdf), printed p.87, Conjecture 4.23, conjectures that any connected addition Cayley graph over a cyclic group of order 1 modulo 4 with at least three sums has a Hamiltonian cycle. Source page visually inspected 2026-12-03.

## Candidate result

[Complete counterexample and minimal-order proof](im-results/counterexample21-agent17.md), exact author blob 2b381fae3350f1006171ba9733080946a2976fea: Z/21 with sum set {0,1,5}. It contains the spanning path supplied by sums 0,1. Vertices 0,11,13 have degree two, the rest degree three, so the complement of any spanning 2-factor must be a perfect matching of the remaining 18 vertices. Branch on the partner of 1, then propagate forced edges: exactly eight matchings. A proper cycle in each complementary 2-factor proves no Hamiltonian cycle. Explicit affine-orbit witnesses establish that all connected graphs satisfying the conjecture at smaller orders are Hamiltonian, and this is the unique failing triple orbit at order 21.

[Exact Python replay](sims/cycle21_agent17.py), blob f19a7ce036dea197d39feb31afb348e02641ca8d, passed the matching census and the orbit/witness check. [Lean 4.36.0-rc2 finite certificate](formal/Counterexample21.lean), blob 65ceb4c6bbeb0150b6053788e67bab45decf5fb5: edges_exact axiom-free; no_connected_two_factor has only standard axioms propext, Classical.choice, Quot.sound. The finite degree/cut argument is kernel checked, with ordinary graph-theoretic interpretation supplied by the proof.

A [Director all-orders companion](im-results/fixed-third-sum-periodicity-director.md) proves eventual periodicity for every fixed normalized third sum b and exact Hamiltonicity for all n>b, n=1 mod 4, 2<=b<=11 except (n,b)=(21,5), by exact repeated sets of frontier-degree/connectivity states. This is a new bounded-parameter classification, not a second original; independent review/priority pending.

## Remaining obligations

Obtain independent A/B exact-blob reviews and broad priority search. The distinct [path conjecture 4.18](../addition-cayley-hamilton-paths/README.md) has a complete positive author candidate. Prime-order Conjecture 4.24 and the four-sum Croot–Lev question are not decided by this example. [Candidate catalog](../../results/candidate-solutions.md#entry-addition-cayley-mod4-hamilton-cycles).
