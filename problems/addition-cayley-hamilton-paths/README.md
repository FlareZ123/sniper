# Addition Cayley graph Hamiltonian paths

**Status: complete analytic author candidate for Beisegel Conjecture 4.18; independent A/B and final priority pending; no verified-count increment.**

## Original statement and known evidence

Jesse Beisegel, *Additive Combinatorics, Addition Cayley Graphs and Hamiltonicity*, University of Bonn Diplomarbeit, May 2012, [original PDF](https://www.cse.iitk.ac.in/users/nitin/theses/beisegel-2012.pdf), printed p.83, Conjecture 4.18. If a cyclic group of odd order and a three-element set S induce a connected addition Cayley graph (distinct vertices adjacent when their sum belongs to S), the graph has a Hamiltonian path. Original printed p.83 visually inspected 2026-12-03. Corollary 4.16 settles generating differences and Proposition 4.19 odd prime-power orders; arbitrary cyclic order was conjectural there. Scoped current searches found no direct prior resolution, but wider priority remains open.

## Complete candidate

[Self-contained coset-splicing proof](im-results/coset-splicing-agent17.md), exact author blob eefb452fe8b225a6d84ee2f3797c0c74395489a5. Every connected addition Cayley graph over **any finite cyclic group**, every finite abelian group of odd order, and every finite abelian group with exactly one involution admits a Hamiltonian path. A two-sheet path construction works on every finite abelian subgroup: translated copies joined by one new allowed sum cover successive quotient cosets. Odd-index splicing forgets the sheet labels on distinct opposite cosets; one bridge per pair extends the ordinary path. For even groups with a unique involution, mixed parity allows starting with a cyclic subgroup containing the entire 2-primary order; all later indices are odd. When all sums lie outside 2G, the graph itself is a two-sheet graph; all sums inside 2G is disconnected. The original three-sum case has a direct alternating-reflection path and needs no search.

[Exact replay](sims/coset_splicing_agent17.py), blob 860dec7116d531d0577521971f8e9cb046ad1c0f: 32,751 cyclic subset tests (32,362 connected), 672 connected hard triples through odd order 201 without any generating difference, 2,750 noncyclic seeded cases (2,072 connected), and 120 larger cyclic cases, all PASS. The analytic proof alone covers unbounded orders.

## Remaining obligations

Obtain two independent exact-blob mathematical reviews; compare with the current literature on addition Cayley graph paths, Haar graphs and related sum/difference Hamiltonicity. The separate [Conjecture 4.23](../addition-cayley-mod4-hamilton-cycles/README.md) now has a complete author candidate disproof at Z/21, sums {0,1,5}. Conjecture 4.24 and Croot–Lev Problem 7.17 concern cycles and remain separate targets. Higher 2-rank abelian groups outside this theorem are not claimed. [Candidate catalog](../../results/candidate-solutions.md#entry-addition-cayley-hamilton-paths-agent17).
