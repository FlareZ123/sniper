# Dimension ten: a sparse-support obstruction and a general comass bound (A11)

2026-12-14. Author-level new partial results for the dimension-10 question of MSE 3555482; full classification and priority remain open.

## Matrix formulation

Write the exterior-norm convention throughout. The real symmetric matrix (A) on the orthonormal pair basis (e_i\wedge e_j) ((i<j)) has entries (A_{ij,kl}=F_{ijkl}), using the alternating coefficient convention. The BVCP condition is equivalent to (A^2=I+G), where (G) is the corresponding pair matrix of a 4-form. Indeed testing coordinate simple pairs gives diagonal one, and testing pairs sharing a vector gives off-diagonal zero when pairs overlap. For four distinct ordered indices (a,b,c,d), testing simple pairs ((e_a+s e_c)\wedge(e_b+t e_d)) and their relabelings gives
[
 (A^2)_{ab,cd}=(A^2)_{ac,db}=(A^2)_{ad,bc}.
]
Conversely these relations define an alternating 4-form (G=A^2-I); its quadratic form vanishes on all decomposable bivectors by alternation, so the BVCP identity follows.

## Theorem 1 (no pair multiplicity at most two)

No real BVCP in dimension ten has an orthonormal coordinate basis in which each unordered coordinate pair lies in at most two nonzero coefficient blocks (a block is an unordered four-subset supporting a nonzero coefficient). This includes arbitrary signs and arbitrary real magnitudes, without assuming a design.

**Step 1: types of blocks.** Row norms of (A) are one, so each pair occurs at least once. If a pair occurs once, the coefficient on its block has squared magnitude one. All six pairs of that block must then occur once. Call these unit blocks; they meet every other block in at most one point. Every other block has all its pairs occurring twice.

**Step 2: no repeated triple.** Suppose two blocks are (abcd,abce). Both are nonunit. The overlapping pairs (ad,ae) have a common complementary pair (bc) contributing a nonzero term to ((A^2)_{ad,ae}=0). As their rows have exactly two nonzero entries, a second common complementary pair (P_a) is required. It lies among the five points (U) outside (abcde): neither (b) nor (c) can be used, since (ab,ac) are already exhausted. Thus the four blocks (abcd,abce,adP_a,aeP_a) exhaust the pair incidences from (a) to (b,c,d,e) and to the two points in (P_a). The three remaining neighbors (U\setminus P_a) must form a unit block with (a): if they all had multiplicity two, they would require two identical four-blocks; and any unit block uses all three. Repeat for (b,c), yielding pairs (P_b,P_c\subset U). These three unit blocks meet pairwise in at most one point, implying their three-element subsets of (U) meet in at most one point. Since (|U|=5), this means (P_a,P_b,P_c) are pairwise disjoint two-sets in a five-set, impossible.

**Step 3: eliminate unit blocks.** At a vertex in (s) unit blocks, the remaining (9-3s) neighbors occur twice in the link triples of the nonunit blocks. There are (6-2s) such triples. The dual graph (triples as vertices, remaining neighbors as edges joining their two occurrences) is simple cubic, since there are no repeated triples in the four-blocks. Hence (s=0,1,3) (two vertices cannot form a simple cubic graph). If two unit blocks intersect, their common vertex must be in three unit blocks, which partition its nine neighbors into triples. No further unit block can exist, and no nonunit block can select four points (it avoids the common vertex and can select at most one per triple), contradicting coverage. Otherwise unit blocks are disjoint, at most two. Let (u,v) count unit and nonunit blocks; (6u+3v=45) follows by counting pairs with weights 1 and 1/2. If (u=2), each nonunit block must contain both points outside the two unit blocks, incompatible with (v=11). If (u=1), its four points require 16 nonunit incidences, but each nonunit block meets it at most once and (v=13). Thus (u=0).

**Step 4: equal magnitudes.** There are 15 blocks, every pair occurs twice, and no repeated triples. Form the block graph by joining blocks sharing a pair. It is simple 6-regular. At each coordinate vertex the link dual is a simple cubic graph on six vertices, necessarily connected (every component has at least four vertices). All blocks through a fixed coordinate vertex therefore lie in one block-graph component. Every coordinate pair is covered, so the graph is connected. Along each edge, the two squared coefficients add to one. The graph cannot be bipartite because its order is odd and it is regular of positive degree. Consequently every squared coefficient equals (1/2).

**Step 5: exact finite support and sign exclusion.** Fix coordinate zero. Its link dual graph is cubic on six vertices. Its complement is 2-regular on six vertices, hence either a six-cycle or two triangles. Equivalently the link dual is the triangular prism or (K_{3,3}). Label its nine edges with 1 through 9 and assign the six blocks through zero to the incident triples. Relabeling coordinates covers every possibility. Complete the support by recursively choosing an unmet pair, simultaneously selecting exactly its remaining multiplicity (one or two) of four-blocks from coordinates 1–9, and rejecting any overfilled pair or repeated triple. This is exhaustive: every completion determines one of the enumerated selections at the chosen pair; each selection strictly reduces the remaining pair count.

The standalone exact [Python reproducer](../sims/bv10_lambda2.py) visits 665 and 515 nodes and obtains respectively 22 and 4 complete labeled supports. For each sorted quadruple, compute the three integer sums of signed products for the pair partitions (ab|cd,ac|db,ad|bc); these are twice the corresponding (A^2) entries. They must agree, hence their parities must agree. Exactly one of the 26 completions survives this necessary parity test. In the block order printed by the reproducer its support is
```
0123 0456 0789 0147 0258 0369 1269 1489
1358 1567 2579 3459 2347 2468 3678
```
For each of quadruples 0147, 0258, 1269, all three pair sums have a single term. Equate the first to the second and third; over (\mathbb F_2), with the coefficient signs as 15 bits, these are the six mask/RHS equations
```
4611 1
4229 0
8451 1
1285 0
1569 0
8353 1
```
The masks XOR to zero and the right sides XOR to one, impossible. The script derives the certificate from the alternating coefficient convention rather than assuming it. [Lean scalar checks](../sims/BV10Sparse.lean) verify the mask XOR, RHS XOR, even column parity, and comass linear identities; the exhaustive search itself is Python, not kernel formalized.

## Theorem 2 (general comass bound)

In dimension ten any BVCP 4-form has comass at most (1/\sqrt2). Choose an oriented orthonormal four-frame realizing its comass, with span (P), and set (h=F(e_1,e_2,e_3,e_4)^2). By first variation, all coefficients with three indices in (P) and one in its orthogonal complement vanish. For (j=0,1,2,3,4), let (t_j) be the sum of squared coefficients with exactly (j) indices in (P), so (t_4=h,t_3=0). Sum the row-norm identities over pairs within (P), over mixed pairs, and over pairs within the six-dimensional complement:
[
 6h+t_2=6,\quad 4t_2+3t_1=24,\quad t_2+3t_1+6t_0=15.
]
Thus (t_2=6-6h,\ t_1=8h,\ t_0=3/2-3h\ge0), proving (h\le1/2). If equality holds then the restriction to (P^\perp) vanishes. In particular any contraction by an orthonormal pair has unit norm and every skew singular value at most (1/\sqrt2); a rank-four contraction must have its two singular values exactly (1/\sqrt2), and a rank-two contraction is impossible.

In general dimension (n\ge4), setting (b=n-4), the same counting gives (t_0=(b^2-9b+36)/12-3h), a universal necessary comass bound in addition to (h\le1).

## Limits and next step

No sparsity normal form for arbitrary 4-forms in dimension ten has been shown. The first theorem does not establish unrestricted nonexistence; the second supplies an unconditional reduction for any proposed solution. Investigate rank-four contractions, the equality case of the comass bound, and topological/algebraic rank loci. Novelty and independent review remain pending. No new original-problem count.
