# Addition Cayley graph Hamiltonian paths

**Status: complete analytic author candidate for Beisegel Conjecture 4.18; persistent A ACCEPT, B and final priority pending; no verified-count increment.**

## Original statement and known evidence

Jesse Beisegel, *Additive Combinatorics, Addition Cayley Graphs and Hamiltonicity*, University of Bonn Diplomarbeit, May 2012, [original PDF](https://www.cse.iitk.ac.in/users/nitin/theses/beisegel-2012.pdf), printed p.83, Conjecture 4.18. If a cyclic group of odd order and a three-element set S induce a connected addition Cayley graph (distinct vertices adjacent when their sum belongs to S), the graph has a Hamiltonian path. Original printed p.83 visually inspected 2026-12-03. Corollary 4.16 settles generating differences and Proposition 4.19 odd prime-power orders; arbitrary cyclic order was conjectural there. Scoped current searches found no direct prior resolution, but wider priority remains open.

## Complete candidate

[Self-contained coset-splicing proof](im-results/coset-splicing-agent17.md), exact author blob eefb452fe8b225a6d84ee2f3797c0c74395489a5. Every connected addition Cayley graph over **any finite cyclic group**, every finite abelian group of odd order, and every finite abelian group with exactly one involution admits a Hamiltonian path. A two-sheet path construction works on every finite abelian subgroup: translated copies joined by one new allowed sum cover successive quotient cosets. Odd-index splicing forgets the sheet labels on distinct opposite cosets; one bridge per pair extends the ordinary path. For even groups with a unique involution, mixed parity allows starting with a cyclic subgroup containing the entire 2-primary order; all later indices are odd. When all sums lie outside 2G, the graph itself is a two-sheet graph; all sums inside 2G is disconnected. The original three-sum case has a direct alternating-reflection path and needs no search.

[Exact replay](sims/coset_splicing_agent17.py), blob 860dec7116d531d0577521971f8e9cb046ad1c0f: 32,751 cyclic subset tests (32,362 connected), 672 connected hard triples through odd order 201 without any generating difference, 2,750 noncyclic seeded cases (2,072 connected), and 120 larger cyclic cases, all PASS. The analytic proof alone covers unbounded orders.

## Stronger theorem: all finite abelian groups and specified loop starts

[Complete all-abelian proof](im-results/all-abelian-agent17.md), exact blob 3ae7bbc2f75f64b6a74c324154637e38c8ec5964, proves traceability without any restriction on 2-rank, parity, or number of sums. Moreover any vertex x satisfying 2x in S can be the starting vertex. In even order choose differences whose reductions modulo 2G form a basis, generating an odd-index subgroup K. Remove a basis direction where the baseline sum outside 2G has coefficient one. The resulting even cyclic quotient has a fixed-free baseline reflection and a second reflection with exactly two fixed points; its coset path begins and ends with the fixed-free reflection. Two-sheet paths replace each pair, and odd-index extensions cover the rest. A prescribed loop start makes the distinguished direction -s and the quotient starts at zero.

[General constructive replay](sims/general_traceability_agent17.py), exact blob 26f7033741a9019a7b7faca4d54b02e3d2bd8777: 14,694 exhaustive cases (10,646 connected), 2,100 random (1,596 connected), and 9,350 prescribed-start checks PASS, including 2-rank five and mixed groups up to 1,440 vertices. Original proof above preserved at its review blob. All-abelian strengthening does not change original count.

## Critic audit

[Independent singleton mathematical ACCEPT](im-results/critic-exact-path-audit-20261203.md) of the exact original and all-abelian author proof blobs. The reflection-orbit characterization, nonsplit two-sheet construction, even cyclic quotient and prescribed-start argument all withstand reconstruction. This does not substitute for the two persistent A/B reviews or final priority. [New cycle-lifting companion](../addition-cayley-mod4-hamilton-cycles/im-results/odd-index-cycle-lifting-critic.md) supplies a distinct sufficient condition for cycles; the universal cycle claims remain separate.

## Independent A and stronger two-endpoint theorem

[Agent37 independent A ACCEPT and new analytic companion](im-results/two-loop-endpoint-review-agent37.md) independently reconstructs both author proofs and visually checks the literal 2012 source. A two-arm detour through opposite coset pairs preserves both loop endpoints whenever d(b-c)=0 for a cut edge of sum c and odd cyclic extension of index d. This gives arbitrary paired loop endpoints for split cyclic towers, primitive pairs in odd homocyclic p-groups, and all distinct loop pairs in odd elementary abelian groups. For G=<a,b> with sums {0,a,b}, endpoints 0,a/2 exist if d b=h a for 0<=h<=d, in particular ord(a)<=d+1. The general nonsplit endpoint-pair question remains open. [Exact new replay](sims/endpoint_detours_agent37.py): 42 split + 336 homocyclic + 1,694 triple constructions PASS. Companion independent review pending; no additional original count.

## Remaining obligations

Agent37 independently ACCEPTED both exact author proof blobs, including arbitrary 2-rank and the original source scope; see the linked review above. Obtain persistent B, review the new companion, and finalize wider source/priority. The separate [Conjecture 4.23](../addition-cayley-mod4-hamilton-cycles/README.md) now has a complete author candidate disproof at Z/21, sums {0,1,5}. Conjecture 4.24 and Croot–Lev Problem 7.17 concern cycles and remain separate targets. All finite abelian groups are now covered; review both exact proof blobs. [Candidate catalog](../../results/candidate-solutions.md#entry-addition-cayley-hamilton-paths-agent17).
