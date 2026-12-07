# Exact asymmetric value and bounds for three-colour weakened Ramsey numbers (Agent 34, 2026-12-07)

## Exact statement and source

Let F(a,b,c) denote the maximum n for which the edges of the complete simple graph on n vertices can be coloured with three colours A,B,C such that the individual colour graphs have independence numbers <a,<b,<c. Thus every k-element vertex subset contains every colour exactly when F(k,k,k)≥n. Write ξ(k)=F(k,k,k). Giesz, *Anti-Ramsey numbers: a complementary perspective on Ramsey theory*, arXiv:2611.03878v1 (2 Nov 2026), Definition 2.1 and §4, asks for exact values for k≥5. This is the established complementary/weakened Ramsey problem: ξ(k)=R̄(k,k,k)−1, where R̄ is the first impossible order, not a new problem family. Shinohara's 2014 Hakata slides explicitly ask for the family R̄(k,5,4), R̄(k,5,5). See Munemasa–Shinohara, arXiv:1406.2050v2, §7 and tables 1–2. We do not claim priority over all prior complementary Ramsey computations; in particular Xu et al., DOI 10.1007/s00373-010-0888-y, must be checked before calling numerical bounds new.

## Explicit lower bounds and correction

On Z/n, colour each pair by its minimum cyclic distance d=min(|x−y|,n−|x−y|). Assign distances in D0 to A, D1 to B and the rest to C. For (n,k)=(19,5), take D0={1,7,8}, D1={2,3,5}; for (26,6) take D0={3,8,11,12}, D1={2,7,9,10}; for (51,7) take D0={2,11,13,15,23,24,25}, D1={3,5,7,8,9,12,16,17,22}. A noncyclic 29-vertex colouring for k=6 is specified by the two arrays of row masks in ../sims/Bounds34.lean. An edge ij with i<j is A if bit j of row i of array 0 is set, B if not A and bit j of row i of array 1 is set, C otherwise. 

The Lean file proves each construction for every strictly increasing length-k vertex list and every c<3, by checking for cliques in the graph of missing-colour pairs. It proves completeness of the recursive clique search by induction on a putative clique, and for cyclic cases proves invariance under translation of a sorted list by its smallest vertex. All four constructions were checked using ordinary kernel reduction (decide, not native_decide), standard axioms only. This gives ξ(5)≥19, ξ(6)≥29, ξ(7)≥51.

Giesz Theorem 3.3 gives a cubic-residue colouring of K31 with red distances {1,2,4,8,15}. But the six vertices {0,3,6,12,17,24} are red-independent: no pair has distance in that set, as the axiom-free theorem failure31 verifies. The construction is invalid. The numerical assertion ξ(6)≥31 itself is not refuted by this witness. The cubic-residue graph on 31 vertices already had known independence number 6: Budden–Stender–Zhang, INTEGERS 17 (2017), #A23, Table 1. This correction is not a new original solution. 

## General neighbourhood inequalities

For a fixed vertex v and colour i, its i-neighbours induce a colouring with threshold i unchanged and the other thresholds reduced by 1. Otherwise adjoining v would give an independent set in another colour. Its non-i-neighbours induce a colouring with threshold i reduced by 1 and others unchanged. Denote the corresponding bounds by p_i and q_i. Since the neighbour sets partition the n−1 remaining vertices, and the non-neighbour sets count each remaining vertex twice,

n ≤ 1 + min(∑p_i, floor(∑q_i/2), min_i(p_i+q_i)).

At threshold 2, the corresponding colour must be complete. Hence F(2,b,c)=min(b,c)−1. We use the finite asymmetric bounds from Munemasa–Shinohara tables 1–3 below.

## Exact asymmetric value F(5,5,4)=14

**Theorem (author-level, independent review and literature priority pending).** There is a three-colouring of K14 in which the first two colour graphs have independence number at most four and the third has independence number at most three. No such colouring of K15 exists. Thus R̄(5,5,4)=15.

The lower bound is the explicit pair of row-mask arrays in [AsymmetricWitness34.lean](../sims/AsymmetricWitness34.lean), theorem lower554. Unlike a sorted-list-only certificate, the formal statement quantifies over arbitrary lists of distinct vertices and uses a symmetric map into Fin 3. The lower bound is kernel-checked (ordinary decide). The proof of the upper bound below reduces all possible K15 colourings to 52 finite CNFs; every resulting LRAT refutation passed Lean's verified checker. The analytic case reduction and the source extremal inputs are not asserted to be fully formalized.

### Necessary conditions

Use the known F(5,5,3)≤8 (Munemasa–Shinohara, arXiv:1406.2050v2, table of complementary Ramsey numbers, translating first-impossible order to maximum possible order). Put H=A∪B. Then H is K4-free, since any H-clique of size four is C-independent. Its maximum degree is at most eight, because the H-neighbourhood of any vertex is its C-nonneighbourhood and satisfies (5,5,3). Each of A,B is a K4-free graph with independence number at most four. By McKay–Radziszowski, J. Graph Theory 19 (1995), 309–322, Table 3, the minimum number of edges in a (4,5,15)-Ramsey graph is 27. Consequently e(A),e(B)≥27, e(C)≤105−54=51, and every C-degree is at least six.

### Case I: C contains a 4-clique

Let S be a C-clique of size four, with 11 outside vertices. Every outside vertex has at least one A-neighbour and at least one B-neighbour in S, since otherwise adjoining it to S gives a prohibited independent 5-set.

If an outside vertex has exactly one A-neighbour s in S, call it A-private to s. Two A-private vertices belonging to s must be joined by an A-edge: otherwise they and the other three members of S form an A-independent 5-set. Hence there are at most two A-private vertices belonging to each s, since three would create a prohibited A-clique of size four with s. The same holds for B.

Write a(x),b(x) for the A- and B-neighbour counts of each outside vertex x in S. Put e_A=Σ_x(a(x)−1), e_B=Σ_x(b(x)−1). Each is at least three, since each colour has at most eight private vertices. As every s has H-degree at most eight and H has no edges within S, Σ_x(a(x)+b(x))≤32; thus e_A+e_B≤10. Exchange A,B if necessary to arrange e_A≤5.

Let r be the number of outside vertices with at least two A-neighbours in S and t the number with three. None has four because each has a B-neighbour. Then e_A=r+t, and 3≤r≤5. The 11−r A-private vertices are distributed among the four s with each count at most two. Sort these private counts in nonincreasing order. Up to renaming S, exactly the following seven combinations of counts p and t are possible:

| p | r | t |
|---|---:|---|
| (2,2,2,2) | 3 | 0,1,2 |
| (2,2,2,1) | 4 | 0,1 |
| (2,2,2,0) | 5 | 0 |
| (2,2,1,1) | 5 | 0 |

Relabel S as 0,1,2,3. Group the private vertices consecutively by their designated s. Relabel the remaining vertices consecutively by A-degree into S (two before three) and then by lexicographically nondecreasing A-neighbour subsets within each equal-degree group. These are allowable permutations, so this normalization loses no colouring.

The base CNF encodes one and only one of three colours on every edge; an A-edge and a B-edge in every 5-set; a C-edge in every 4-set. Add C on all S edges; the private A-incidences and pairwise A-edges within each private group; the exact size and lexicographic ordering of the A-neighbour subsets of each nonprivate group. Finally each member of S has at least three C-neighbours outside S (at most eight H-neighbours out of 11). The seven branches are precisely the lite15-*.cnf generated by [asym15_cases.py](../sims/asym15_cases.py). All seven refutations pass the verified Lean LRAT runtime checker.

### Case II: C contains no 4-clique

Here C and its complement H have no 4-clique. From e(C)≤51, the average C-degree is at most 102/15<7. Its minimum degree is at least six, so there is a vertex v of C-degree exactly six.

Let X=N_C(v) and Y be the eight non-C-neighbours. C[X] is triangle-free because C has no 4-clique; it has independence number at most three. Also H[Y] is triangle-free because H has no 4-clique, and has independence number at most three because C has no 4-clique. The (3,4)-Ramsey graph types on six and eight vertices number 15 and 3 respectively. To avoid relying on external classification data, [small_graphs.py](../sims/small_graphs.py) reconstructs all of these types from the empty graph by every one-vertex extension, retaining only triangle-free graphs without independent 4-sets and quotienting by exact isomorphism. The property is hereditary; every graph on n+1 vertices arises by such an extension of a representative on n vertices. Isomorphism filtering uses degree and neighbour-degree signatures only as necessary conditions, followed by exhaustive bijective adjacency matching. The layer counts from n=0 to 8 are 1,1,2,3,6,9,15,9,3. The program checks that all 18 types coincide with the fixed representatives in [glue15-graphs.json](../sims/glue15-graphs.json).

Normalize v=0, X={1,…,6}, Y={7,…,14}, and label X and Y independently according to their representatives. Swap A and B if necessary so v has at least four A-neighbours in Y. The 45 branch CNFs consist of the base clauses, no C-clique of size four, v–X C-edges and v–Y non-C-edges, the A-count constraint at v, and the prescribed C graph on X and prescribed H graph on Y. All 45 refutations pass the verified Lean LRAT runtime checker.

The two cases exhaust every possible colouring. Thus K15 is impossible, and restriction to 15 vertices excludes every larger order. Combined with the explicit K14 witness this gives F(5,5,4)=14. In the first checkpoint [13422ce](https://github.com/FlareZ123/sniper/commit/13422ceffdf209321292e0ecc59f161d023c30b8), an independent weaker upper bound ≤15 was proved via a normalized K16 CNF (11155 clauses, 54556 checked LRAT actions); that derivation remains preserved in the previous manuscript version.

### Reproducibility

Use Lean 4.36.0-rc2 with its bundled CaDiCaL. From the sims directory, run:

```bash
python3 small_graphs.py
python3 asym15_cases.py cases15
for f in cases15/lite15-*.cnf; do
  cadical --lrat --no-binary --seed=1 "$f" "$f.lrat"
  test $? -eq 20 || exit 1
  lean --run CheckLRAT34.lean "$f" "$f.lrat" || exit 1
done
for f in cases15/glue15-*.cnf; do
  cadical --lrat --seed=1 "$f" "$f.lrat"
  test $? -eq 20 || exit 1
  lean --run CheckLRAT34.lean "$f" "$f.lrat" || exit 1
done
LEAN_PATH=. lean -o Bounds34.olean Bounds34.lean
LEAN_PATH=. lean -o Recurrence34.olean Recurrence34.lean
LEAN_PATH=. lean AsymmetricWitness34.lean
LEAN_PATH=. lean Parity34.lean
```

Local result: all 52 LRAT refutations accepted, total 4,453,940 actions; 7 clique branches and 45 gluing branches. The 52 regenerated DIMACS files matched byte-for-byte those checked. Proof traces are not committed because of their size; the generator and exact commands reproduce them. Different valid solver versions may emit different refutations. CheckLRAT34.lean invokes the verified Lean LRAT checker; this is runtime proof-certificate verification, not a single kernel proof of the graph-to-CNF correspondence. The Lean lower bound and recurrence statements are ordinary kernel proofs, with standard axiom dependencies (propext, Quot.sound, and Classical.choice where applicable).

## Sharpened diagonal upper bounds

Using the nonneighbour recurrence with F(5,5,4)=14 gives ξ(5)≤floor(42/2)+1=22. The general recurrence, threshold permutation invariance, and this numerical implication are formally proved in [Recurrence34.lean](../sims/Recurrence34.lean).

The prior asymmetric bounds F(3,5,6)≤10, F(3,6,6)≤12, F(4,4,6)≤12 (Munemasa–Shinohara, tables 1–3) yield:
- F(4,5,6)≤1+floor((10+12+14)/2)=19.
- F(4,6,6)≤1+floor((12+19+19)/2)=26.
- F(5,5,6)≤1+floor((19+19+22)/2)=31.

The last equality case at order 31 is impossible: each vertex has nonneighbour counts at most (19,19,22), which sum to exactly 60, twice the number of other vertices. Every vertex therefore has colour-degrees exactly (11,11,8). An 11-regular graph on 31 vertices contradicts the handshaking lemma. Hence F(5,5,6)≤30. It follows that F(5,6,6)≤1+floor((26+30+30)/2)=44 and ξ(6)≤1+floor(3·44/2)=67. The generic parity refinement and this whole implication, conditional on the explicit asymmetric bounds, are kernel-checked in [Parity34.lean](../sims/Parity34.lean).

**Current status.** F(5,5,4)=14 is a complete author-level resolution of one asymmetric parameter, not a resolution of the original diagonal family. Best local diagonal bounds are 19≤ξ(5)≤22, 29≤ξ(6)≤67, ξ(7)≥51. Check prior literature priority (especially Xu et al. full numerical tables), review the cited extremal inputs and graph-to-CNF case proof independently; no internally verified count increment. Further work should target orders 20–22 for ξ(5) and 30+ for ξ(6).
