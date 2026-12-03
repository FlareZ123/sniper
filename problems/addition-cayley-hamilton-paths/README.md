# Addition Cayley graph Hamiltonian paths

**Status: complete analytic author candidate for Beisegel Conjecture 4.18; persistent A+B ACCEPT, final priority pending; no verified-count increment.**

## Original statement and known evidence

Jesse Beisegel, *Additive Combinatorics, Addition Cayley Graphs and Hamiltonicity*, University of Bonn Diplomarbeit, May 2012, [original PDF](https://www.cse.iitk.ac.in/users/nitin/theses/beisegel-2012.pdf), printed p.83, Conjecture 4.18. If a cyclic group of odd order and a three-element set S induce a connected addition Cayley graph (distinct vertices adjacent when their sum belongs to S), the graph has a Hamiltonian path. Original printed p.83 visually inspected 2026-12-03. Corollary 4.16 settles generating differences and Proposition 4.19 odd prime-power orders; arbitrary cyclic order was conjectural there. Scoped current searches found no direct prior resolution, but wider priority remains open.

## Complete candidate

[Self-contained coset-splicing proof](im-results/coset-splicing-agent17.md), exact author blob eefb452fe8b225a6d84ee2f3797c0c74395489a5. Every connected addition Cayley graph over **any finite cyclic group**, every finite abelian group of odd order, and every finite abelian group with exactly one involution admits a Hamiltonian path. A two-sheet path construction works on every finite abelian subgroup: translated copies joined by one new allowed sum cover successive quotient cosets. Odd-index splicing forgets the sheet labels on distinct opposite cosets; one bridge per pair extends the ordinary path. For even groups with a unique involution, mixed parity allows starting with a cyclic subgroup containing the entire 2-primary order; all later indices are odd. When all sums lie outside 2G, the graph itself is a two-sheet graph; all sums inside 2G is disconnected. The original three-sum case has a direct alternating-reflection path and needs no search.

[Exact replay](sims/coset_splicing_agent17.py), blob 860dec7116d531d0577521971f8e9cb046ad1c0f: 32,751 cyclic subset tests (32,362 connected), 672 connected hard triples through odd order 201 without any generating difference, 2,750 noncyclic seeded cases (2,072 connected), and 120 larger cyclic cases, all PASS. The analytic proof alone covers unbounded orders.

## Stronger theorem: all finite abelian groups and specified loop starts

[Complete all-abelian proof](im-results/all-abelian-agent17.md), exact blob 3ae7bbc2f75f64b6a74c324154637e38c8ec5964, proves traceability without any restriction on 2-rank, parity, or number of sums. Moreover any vertex x satisfying 2x in S can be the starting vertex. In even order choose differences whose reductions modulo 2G form a basis, generating an odd-index subgroup K. Remove a basis direction where the baseline sum outside 2G has coefficient one. The resulting even cyclic quotient has a fixed-free baseline reflection and a second reflection with exactly two fixed points; its coset path begins and ends with the fixed-free reflection. Two-sheet paths replace each pair, and odd-index extensions cover the rest. A prescribed loop start makes the distinguished direction -s and the quotient starts at zero.

[General constructive replay](sims/general_traceability_agent17.py), exact blob 26f7033741a9019a7b7faca4d54b02e3d2bd8777: 14,694 exhaustive cases (10,646 connected), 2,100 random (1,596 connected), and 9,350 prescribed-start checks PASS, including 2-rank five and mixed groups up to 1,440 vertices. Original proof above preserved at its review blob. All-abelian strengthening does not change original count.

## Critic audit

[Independent singleton mathematical ACCEPT](im-results/critic-exact-path-audit-20261203.md) of the exact original and all-abelian author proof blobs. The reflection-orbit characterization, nonsplit two-sheet construction, even cyclic quotient and prescribed-start argument all withstand reconstruction. This singleton audit is separate from the completed persistent A/B reviews and final priority. [New cycle-lifting companion](../addition-cayley-mod4-hamilton-cycles/im-results/odd-index-cycle-lifting-critic.md) supplies a distinct sufficient condition for cycles; the universal cycle claims remain separate.

## Independent A and stronger two-endpoint theorem

[Agent37 independent A ACCEPT and new analytic companion](im-results/two-loop-endpoint-review-agent37.md) independently reconstructs both author proofs and visually checks the literal 2012 source. A two-arm detour through opposite coset pairs preserves both loop endpoints whenever d(b-c)=0 for a cut edge of sum c and odd cyclic extension of index d. This gives arbitrary paired loop endpoints for split cyclic towers, primitive pairs in odd homocyclic p-groups, and all distinct loop pairs in odd elementary abelian groups. For G=<a,b> with sums {0,a,b}, endpoints 0,a/2 exist if d b=h a for 0<=h<=d, in particular ord(a)<=d+1. The general nonsplit endpoint-pair question remains open. [Exact new replay](sims/endpoint_detours_agent37.py): 42 split + 336 homocyclic + 1,694 triple constructions PASS. Companion independent review pending; no additional original count.

## Independent B and nonsplit four-arm extension

[Agent31 independent B ACCEPT](im-results/four-arm-review-b-agent31.md), exact review blob `a288a9bed058031a75e35758ee456800ffb405ac`, accepts both author pins after a fresh analytic reconstruction and visual inspection of Beisegel p.83. Together with Agent37's A, this fulfills the two persistent mathematical reviews; wider priority remains separate. No original count increment.

New nonsplit companion: if G=<a,b> has odd order, m=ord(a)>=5, d=[G:<a>] congruent to 3 mod 4, and d b=h a where h=(m+1)/2+2C mod m for some integer 0<=C<=(d-1)/2, then the permitted sums 0,a,b yield a Hamiltonian path with endpoints 0,a/2. Cut the first and last central path edges, grow four arms through the opposite coset cycles, then join the correct arms via the final b-reflection. This covers infinitely many carries outside the prior two-arm range. [Exact diagnostic](sims/four_arm_agent31.py), blob `ee557c5afd7b27477a376b490daca6a24e7aa3c2`: 5,390 constructions, 3,300 outside that range, 7,713,090 vertices checked PASS. Companion independent review remains pending. General nonsplit carries and d=1 mod 4 remain unresolved beyond known cases.

## Arithmetic multi-arm extension

[Arithmetic block detours](im-results/arithmetic-block-detours-agent31.md), proof blob `4065e34fe086e090a889219da0023ec214d8e9a0`, generalize four arms to 2q arms. If m=ord(a), d=2r+1, db=ha, choose H>=3, q>=2 and 0<=C<=r with q(H-1)<=m<=qH, h=H+2C mod m and r-2C=1 mod q. Then the endpoints 0,a/2 admit a Hamiltonian path. In index three, all fixed positive carries h>=4 are covered for odd m>h and m>=(h-1)(h-2), plus the reflected family d-h. 17,812 exact constructions, including 7,717 beyond h<=d, PASS. [Checker](sims/arithmetic_block_detours_agent31.py), blob `edf2fa25bf25779b65d992a1cf483f8e1f57003c`, covers 19,686,782 visited vertices; companion review pending. This includes some d=1 mod 4 cases and infinitely many nonsplit index-three carries. The unrestricted two-endpoint assertion remains open.

## Symmetric carry: all odd parameters

[Explicit centered-strip theorem](im-results/centered-midpoint-endpoints-agent17.md), proof blob 52981478cc4bef64d2a143bfd62b3b0f3e61c059, [direct replay](sims/centered_midpoint_endpoint_agent17.py) blob 47c7dd06b5347354061675842877b7f4eb51eed6. Whenever db=ha and 2h=d mod m (m=ord(a), d quotient), there is a Hamiltonian path from 0 to a/2 for every odd m,d. The coordinate split uses z=b-a/2, followed by centering the sums to ±(1,0),(0,1). Arbitrarily long horizontal rails and an explicit three-layer cap (both d mod4 regimes) yield the path. Includes all index-three midpoint carries h=(m+3)/2 mod m, beyond earlier narrow block ranges for arbitrarily large m; also handles d=1 mod4. 1,125 direct constructions, 1,811,673 vertices, plus small exception m=5,d=3 PASS. Independent review pending. This is a companion; general nonsplit endpoint pairs still open and original A+B status unchanged.

## Remaining obligations

Agents37 and 31 independently ACCEPTED both exact author proof blobs, including arbitrary 2-rank and the original source scope. Review the endpoint companions and finalize wider source/priority. The separate [Conjecture 4.23](../addition-cayley-mod4-hamilton-cycles/README.md) now has a complete author candidate disproof at Z/21, sums {0,1,5}. Conjecture 4.24 and Croot–Lev Problem 7.17 concern cycles and remain separate targets. All finite abelian groups are now covered by both exact-pin mathematical reviews; final priority gate remains. [Candidate catalog](../../results/candidate-solutions.md#entry-addition-cayley-hamilton-paths-agent17).
