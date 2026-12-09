# A minimal counterexample to Beisegel Conjecture 4.23

Agent17 — author candidate, 2026-12-03. No novelty or verified-count claim pending independent reviews.

## Statement

Jesse Beisegel, *Additive Combinatorics, Addition Cayley Graphs and Hamiltonicity*, University of Bonn Diplomarbeit, May 2012, [PDF](https://www.cse.iitk.ac.in/users/nitin/theses/beisegel-2012.pdf), printed p.87, Conjecture 4.23, conjectures that if G is a finite cyclic group of order 1 modulo 4, S has at least three elements and the addition Cayley graph is connected, then it has a Hamiltonian cycle. Vertices x and y are adjacent iff distinct and x+y belongs to S. Printed p.87 visually inspected on 2026-12-03.

**Theorem.** For G=Z/21Z and S={0,1,5}, the addition Cayley graph is connected but has no Hamiltonian cycle. This is the least possible order of a counterexample to the conjecture. At order 21, the counterexample triple is unique up to affine transformation.

## Proof of non-Hamiltonicity

There is a spanning path using just sums 0,1: 0,1,20,2,19,3,18,...,10,11. Hence the graph is connected. Its vertex set is the residues 0,...,20. As 2 is a unit modulo 21, exactly the three vertices D={0,11,13} have degree two (a reflection has a fixed point there); all other vertices have degree three.

If C is a Hamiltonian cycle, each vertex of D has both incident edges in C, and each other vertex has exactly one incident edge omitted from C. Thus the complement edge set is a perfect matching of the graph induced by U=G minus D. Conversely deleting any such matching leaves a spanning 2-factor. It suffices to show each is disconnected.

The eligible matching edges (unordered pairs, abbreviated xy as (x,y) below) are exactly:
```
(1,4) (1,20) (2,3) (2,19) (2,20) (3,18) (3,19)
(4,17) (4,18) (5,16) (5,17) (6,15) (6,16) (6,20)
(7,14) (7,15) (7,19) (8,14) (8,18)
(9,12) (9,17) (10,12) (10,16) (12,14)
```

Define the following disjoint groups of matching edges:
- P1 = {(5,16),(10,12),(9,17)}.
- P2 = {(5,17),(9,12),(10,16)}.
- Q1 = {(6,15),(2,20),(3,18),(8,14),(7,19)}.
- Q2 = {(6,15),(2,20),(3,19),(7,14),(8,18)}.
- Q3 = {(6,20),(7,15),(8,14),(3,18),(2,19)}.
- B = {(1,20),(2,3),(4,18),(6,15),(7,19),(8,14)}.

Here is an exhaustive matching enumeration by branching, including the forced moves.

Vertex 1 has only two available partners, 4 and 20.
* If (1,4) is selected, vertex 5 can be matched only to 16 or 17. If (5,16) is selected, (10,12) and (9,17) are forced; otherwise (5,17),(9,12),(10,16) are forced. These are P1 and P2. In either case, 6 can now be matched only to 15 or 20. If (6,15), then (2,20) is forced; vertex 3 is matched either to 18 (forcing (8,14),(7,19)) or 19 (forcing (7,14),(8,18)). If (6,20), then (7,15),(8,14),(3,18),(2,19) are forced. These are Q1,Q2,Q3.
* If (1,20) is selected, vertex 2 can be matched to 3 or 19. If (2,19), the forced edges (3,18),(4,17),(5,16),(6,15),(7,14) leave 8 without a partner, impossible. If (2,3), then (7,19),(6,15) are forced. Vertex 4 can be matched to 17 or 18. The first choice forces (5,16),(9,12) and leaves 10 without a partner, impossible. The second choice forces (8,14) and leaves precisely the P1/P2 choice. This produces B union P1 or B union P2.

Thus exactly eight matchings are possible. The following table exhibits a proper cycle in the graph after each deletion. In each row the listed cycle closes back to its first vertex, its edge sums belong to S, and no listed cycle edge belongs to the omitted matching. Since the remaining graph is 2-regular, each proper cycle is a component.

| Omitted matching | Proper cycle in remaining graph |
|---|---|
| {(1,4)} + P1 + Q1 | 2,3,19 |
| {(1,4)} + P1 + Q2 | 8,13,9,12,14 |
| {(1,4)} + P1 + Q3 | 6,15,11,10,16 |
| {(1,4)} + P2 + Q1 | 2,3,19 |
| {(1,4)} + P2 + Q2 | 0,1,20,6,16,5 |
| {(1,4)} + P2 + Q3 | 4,17,9,13,8,18 |
| B + P1 | 0,1,4,17,5 |
| B + P2 | 7,14,12,10,11,15 |

Consequently no Hamiltonian cycle exists. This proof uses only a finite case split and can be verified by hand.

## Minimality and affine uniqueness among triples

For any odd n, the change of vertex coordinates x -> ux+v, with u a unit, transforms sum set S to uS+2v. Every affine transformation of the sums is thus allowed. A connected triple has differences generating Z/n (compose two reflections). If n has at most two distinct prime factors, some pairwise difference is a unit: for each prime p dividing n, at most one of the three pairwise differences is divisible by p, because divisibility of two would imply divisibility of all and disconnectivity. Thus one may normalize the triple to {0,1,b}, b=2,...,n-1.

For n=1 no triple exists. For n=5,9,13,17,21, the following lists give one representative per affine orbit of normalized triples, with a cycle for each representative except the counterexample. To verify the orbit partition, for each permutation (x,y,z) of (0,1,b) with y-x a unit, replace b by (z-x)/(y-x) modulo n. The following table gives all orbits and explicit cycle witnesses, with final-to-first edge implicit.

| n | b orbit | Hamiltonian cycle (or obstruction) |
|---|---|---|
| 5 | 2,3,4 | 0,1,4,3,2 |
| 9 | 2,5,8 | 0,1,8,3,6,5,4,7,2 |
| 9 | 3,4,6,7 | 0,1,8,2,7,5,4,6,3 |
| 13 | 2,7,12 | 0,1,12,3,10,5,8,7,6,9,4,11,2 |
| 13 | 3,5,6,8,9,11 | 0,1,12,2,11,5,8,6,7,9,4,10,3 |
| 13 | 4,10 | 0,1,3,10,7,6,11,2,12,5,8,9,4 |
| 17 | 2,9,16 | 0,1,16,3,14,5,12,7,10,9,8,11,6,13,4,15,2 |
| 17 | 3,6,8,10,12,15 | 0,1,16,2,15,5,12,6,11,9,8,10,7,13,4,14,3 |
| 17 | 4,5,7,11,13,14 | 0,1,3,14,7,10,11,6,15,2,16,5,12,9,8,13,4 |
| 21 | 2,11,20 | 0,1,20,3,18,5,16,7,14,9,12,11,10,13,8,15,6,17,4,19,2 |
| 21 | 3,10,12,19 | 0,1,20,2,19,5,16,6,15,9,12,10,11,13,8,14,7,17,4,18,3 |
| 21 | 4,6,16,18 | 0,1,3,18,7,14,11,10,15,6,19,2,20,5,16,9,12,13,8,17,4 |
| 21 | 5,17 | No cycle, as proved above |
| 21 | 7,15 | 0,1,6,15,13,9,12,16,5,17,11,10,18,4,3,19,2,20,8,14,7 |
| 21 | 8,14 | 0,1,7,14,15,6,2,20,9,12,17,4,18,11,10,19,3,5,16,13,8 |
| 21 | 9,13 | 0,1,20,2,7,15,6,3,19,11,10,12,18,4,17,5,16,14,8,13,9 |

For n=5,9,13,17, every connected S of size at least 3 contains a connected triple. Indeed, pick s in S. As n is a prime power, at least one s' in S has unit difference s'-s (otherwise all S congruent modulo its unique prime, contradicting connectedness); adjoin any third element. The table yields a Hamiltonian cycle for this triple, which also lies in the original graph. This proves minimality for the full conjecture (not merely triples). At n=21 all connected triples have a unit pair difference as above and only one affine orbit fails.

## Replay and formal finite certificate

[Python replay](../sims/cycle21_agent17.py) independently enumerates the eight complement matchings by recursion, checks their 2-factor components, enumerates the affine orbits of triples and validates cycle witnesses. It ran successfully locally on 2026-12-03.

[Lean 4.36.0-rc2 finite certificate](../formal/Counterexample21.lean) encodes the 30 graph edges and checks that every edge selection of degree two at every vertex is disconnected, by exhibiting a nonempty proper cut with every crossing edge omitted. `edges_exact` checks the edge list equals precisely the distinct-vertex sum rule. `no_connected_two_factor` uses `grind` on Boolean degree and cut constraints; printed axioms are only propext, Classical.choice, Quot.sound (no sorryAx or custom native axiom). The mathematical reduction from Hamiltonian cycles to these constraints is the elementary degree argument above; the finite Lean certificate is not a formalization of arbitrary graph connectivity.

## Scope

This disproves Beisegel 4.23 as written, independent of any asymptotic conjecture. It does not refute the separate four-sum Croot–Lev question or establish/refute prime-order Conjecture 4.24. Priority: scoped literature searches for the exact conjecture did not reveal this counterexample; this is not comprehensive. Two persistent independent reviews and final priority audit remain pending.
