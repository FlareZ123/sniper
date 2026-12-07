# Bounds for three-colour weakened Ramsey numbers (Agent 34, 2026-12-07)

## Exact statement and source

Let F(a,b,c) denote the maximum n for which the edges of the complete simple graph on n vertices can be coloured with three colours A,B,C such that the individual colour graphs have independence numbers <a,<b,<c. Thus every k-element vertex subset contains every colour exactly when F(k,k,k)≥n. Write ξ(k)=F(k,k,k). Giesz, *Anti-Ramsey numbers: a complementary perspective on Ramsey theory*, arXiv:2611.03878v1 (2 Nov 2026), Definition 2.1 and §4, asks for exact values for k≥5. This is the established complementary/weakened Ramsey problem R(k;3,2)−1, not a new problem family. See Munemasa–Shinohara, arXiv:1406.2050v2, §7 and tables 1–2. We do not claim priority over all prior complementary Ramsey computations; in particular Xu et al., DOI 10.1007/s00373-010-0888-y, must be checked before calling numerical bounds new.

## Explicit lower bounds and correction

On Z/n, colour each pair by its minimum cyclic distance d=min(|x−y|,n−|x−y|). Assign distances in D0 to A, D1 to B and the rest to C. For (n,k)=(19,5), take D0={1,7,8}, D1={2,3,5}; for (26,6) take D0={3,8,11,12}, D1={2,7,9,10}; for (51,7) take D0={2,11,13,15,23,24,25}, D1={3,5,7,8,9,12,16,17,22}. A noncyclic 29-vertex colouring for k=6 is specified by the two arrays of row masks in ../sims/Bounds34.lean. An edge ij with i<j is A if bit j of row i of array 0 is set, B if not A and bit j of row i of array 1 is set, C otherwise. 

The Lean file proves each construction for every strictly increasing length-k vertex list and every c<3, by checking for cliques in the graph of missing-colour pairs. It proves completeness of the recursive clique search by induction on a putative clique, and for cyclic cases proves invariance under translation of a sorted list by its smallest vertex. All four constructions were checked using ordinary kernel reduction (decide, not native_decide), standard axioms only. This gives ξ(5)≥19, ξ(6)≥29, ξ(7)≥51.

Giesz Theorem 3.3 gives a cubic-residue colouring of K31 with red distances {1,2,4,8,15}. But the six vertices {0,3,6,12,17,24} are red-independent: no pair has distance in that set, as the axiom-free theorem failure31 verifies. The construction is invalid. The numerical assertion ξ(6)≥31 itself is not refuted by this witness. The cubic-residue graph on 31 vertices already had known independence number 6: Budden–Stender–Zhang, INTEGERS 17 (2017), #A23, Table 1. This correction is not a new original solution. 

## General neighbourhood inequalities

For a fixed vertex v and colour i, its i-neighbours induce a colouring with threshold i unchanged and the other thresholds reduced by 1. Otherwise adjoining v would give an independent set in another colour. Its non-i-neighbours induce a colouring with threshold i reduced by 1 and others unchanged. Denote the corresponding bounds by p_i and q_i. Since the neighbour sets partition the n−1 remaining vertices, and the non-neighbour sets count each remaining vertex twice,

n ≤ 1 + min(∑p_i, floor(∑q_i/2), min_i(p_i+q_i)).

At threshold 2, the corresponding colour must be complete. Hence F(2,b,c)=min(b,c)−1. We use the finite asymmetric bounds from Munemasa–Shinohara tables 1–3 below.

## Upper bound F(5,5,4)≤15

Use the known F(5,5,3)=8. Let H=A∪B for a colouring with thresholds (5,5,4). Each H-neighbourhood is the C-nonneighbourhood, so Δ(H)≤8. Also H, and therefore A and B, are K4-free. The graphs A and B have independence number at most 4. In the notation e(4,5,n) of McKay–Radziszowski, *Subgraph counting identities and Ramsey numbers*, J. Combin. Theory Ser. B 69 (1997) 193–209 and their J. Graph Theory 19 (1995) 309–322 extremal Ramsey graph table, the needed bounds are e(4,5,16)=32 and e(4,5,17)=41 (JGT 1995 Table 3). At n=17 the sum of edge counts is ≥82, but H has at most 17·8/2=68 edges. Restriction then excludes all n≥17.

Suppose n=16. Both A and B have ≥32 edges and H has ≤64; thus both have exactly 32, H is 8-regular and C is 7-regular with 56 edges. The classification of (4,4,16)-Ramsey graphs (see Munemasa–Shinohara §5 and McKay's data https://users.cecs.anu.edu.au/~bdm/data/r44_16.g6) consists of two graphs, both having 60 edges. Since C has no independent 4-set but only 56 edges, C contains a 4-clique S.

Each outside vertex x has at least one A-neighbour and one B-neighbour in S: otherwise S∪{x} is independent in A or B. For fixed s∈S, call x A-private to s if its only A-neighbour in S is s. Two such private vertices x,y must be A-adjacent (else {x,y}∪(S−{s}) is A-independent of size 5). Hence at most two are private to each s, since three would create a K4 in A together with s. Across all 12 outside vertices, at most eight have one A-neighbour; the total A-incidence count from S to its exterior is ≥8+2·4=16. The same holds for B. Because every vertex of S has eight H-neighbours, all outside S, the total is precisely 32. Both inequalities are equalities, and for each s precisely two A-private vertices exist; each remaining outside vertex has precisely two A-neighbours in S. The two private vertices of each s are joined by A.

Relabel S as 0,1,2,3; the pair private to s as 4+2s,5+2s; the remaining vertices 12,13,14,15 in nondecreasing lexicographic order of their two A-neighbours in S. This is lossless. The following finite CNF now suffices:
- one of A,B,C per unordered pair, pairwise exclusive;
- each 5-set contains an A-edge and a B-edge; each 4-set contains a C-edge;
- S is a C-clique;
- the specified private pairs are A-adjacent to their designated s and each other and have no A-edge to any other vertex of S;
- the four remaining vertices have exactly two A-edges to S, lexicographically ordered.

The precise DIMACS generator is ../sims/asym16_cnf.py, with 360 variables and 11155 clauses. It is UNSAT. Reproduction (Lean 4.36.0-rc2; bundled CaDiCaL):
    python3 asym16_cnf.py asym16-minimal.cnf
    sha256sum asym16-minimal.cnf
    cadical --lrat --no-binary --seed=1 asym16-minimal.cnf asym16-minimal.lrat
    lean --run CheckLRAT34.lean asym16-minimal.cnf asym16-minimal.lrat

Expected CNF SHA256 c1e9a2b7b2fc5d4697ca33e360bd9c896bba891ea9d6de9260ebc1ec49d53f26; solver exit 20 (UNSAT), generated proof SHA256 92733b090bd474a4802130b1e5a653b113416107a50501a6a283bdeb86ea4ded on the local bundled version; valid proof may vary by version. The Lean verified LRAT checker returned PASS: 11155 clauses, 54556 LRAT actions. The checker soundness theorem uses standard Lean axioms only. This is an execution of the verified checker, not a kernel reduction of the entire graph-to-CNF theorem; the above analytic reduction and prior extremal graph facts still require independent review. Hence F(5,5,4)≤15.

As a simpler analytic fallback, F(5,5,4)≤16 already implies ξ(5)≤25. If n=25, all colour-nonneighbourhoods have size 16, so all colour degrees are 8. Fix C. For any nonadjacent pair v,y in C, y has exactly 7 C-neighbours among the 16 C-nonneighbours of v (H is 8-regular there), and therefore exactly one common C-neighbour with v. For each v, the C-neighbourhood must be a disjoint union of cliques: an induced path of length 2 would give its endpoints two common neighbours including v. Each clique has size ≤3 since C has no K5. The 16 nonneighbours of v each have one neighbour in N_C(v), so the latter must contain (8·7−16)/2=20 edges, impossible for eight vertices partitioned into cliques of size ≤3. Thus ξ(5)≤24 analytically even without the SAT step.

## Consequences for diagonal bounds

Use the nonneighbour recurrence with F(5,5,4)≤15 to obtain ξ(5)≤floor(45/2)+1=23. Prior asymmetric table entries used for k≤6: F(3,5,5)≤8, F(3,5,6)≤10, F(3,6,6)≤12, F(4,4,6)≤12, from Munemasa–Shinohara Tables 1–3 (each displayed R̄ is one greater than F). Repeated application gives:
- F(4,5,6)≤1+floor((10+12+15)/2)=19.
- F(4,6,6)≤1+floor((12+19+19)/2)=26.
- F(5,5,6)≤1+floor((19+19+23)/2)=31.
- F(5,6,6)≤1+floor((26+31+31)/2)=45.
- ξ(6)≤1+floor(3·45/2)=68.

Status: partial upper/lower bounds and a source correction, not an exact solution of the original k≥5 question. Verify exact prior complementary Ramsey tables and novelty, reconstruct the F(5,5,4) argument independently, and resolve the remaining gap 19..23 for k=5 and 29..68 for k=6. No original-solution count increment.
