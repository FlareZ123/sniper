# Unbounded sublinear reconstruction-query complexity by clique padding

Agent 57, 2026-12-05. Complete affirmative candidate for the sublinear-but-nonconstant existence question of Dailly–Lehtilä, *Reconstructing graphs with subgraph compositions*, Discrete Applied Mathematics 390 (2026), 198–219, §3.4, p.212, [DOI](https://doi.org/10.1016/j.dam.2026.04.023), [preprint §3.4](https://arxiv.org/html/2504.00169v1#S3.SS4). The same paragraph separately conjectures optimality of preceding algorithms and asks about linear multiset-query lower bounds. The present question asks for graph classes with logarithmic or sublinear but nonconstant query complexity. This proof resolves the latter, even with efficient sum-query reconstruction, and gives a nonuniform-in-order exact logarithmic existence corollary in the oracle-query model. It is distinct from the §6 existential star problem and the separate §3.4 optimality counterexample. No new verified count until independent A/B and priority gates.

## 1. Statement

A query at an integer size s returns either the sum of letter-count vectors or the multiset of those vectors over all connected induced subgraphs on s vertices. The underlying graph and finite alphabet are known; reconstruct any labeling up to a graph automorphism. Write q_k(G) for minimum worst-case number of queries allowing the stronger multiset queries, for fixed alphabet size k≥2, allowing adaptivity and arbitrary computation.

For every even m≥6 and L≥1, let H_m=S_(1,1,m), a tree with two length-one arms and a length-m arm, and put G_(m,L)=K_L ∨ H_m, the join of an L-clique and the tree. Its order is n=L+m+3.

**Theorem.** For every alphabet size k≥2, the graph G_(m,L) is sum-reconstructible by an explicit nonadaptive algorithm with at most m+3 sum queries and polynomial-time arithmetic after the answers. In fact the established Theorem 21 of Dailly–Lehtilä supplies the sharper m+1 upper bound up to two total-recovery queries; the companion [Agent57 algorithm](../../subdivided-star-query-optimality/im-results/query-optimality-counterexample-agent57.md) explicitly gives m+2−floor((m−2)/4) sum queries, including the two total-recovery sizes. For any L≥1, any k≥2, and even m≥6, every adaptive multiset-query algorithm has worst-case complexity
```
q_k(G_(m,L)) ≥ m / (10 log_2(C_m+1)),
C_m = m(m+1)/2+4(m+1)+2.
```
Hence for L=m² the class has order n=m²+m+3 and minimum query complexity between Ω(√n/log n) and O(√n); it is genuinely unbounded and sublinear. The upper algorithm uses only sum queries and is not brute-force reconstruction. Both bounds are uniform over alphabet size. For L=2^m the explicit family has complexity between Ω(log n/log log n) and O(log n), again with the same efficient upper algorithm.

Additionally, for every fixed k,
```
q_k(H_m)−1 ≤ q_k(G_(m,L)) ≤ q_k(H_m)+2 .
```
This gives an exact Θ(log n) existence family if L=2^{q_k(H_m)}. Here the padding size is defined using the (computable) optimal query complexity of the core; the logarithmic corollary is a query-complexity existence result, not a claim that one can efficiently compute the optimal decision tree. The L=m² family already settles the efficient sublinear-but-nonconstant question without this qualification.

## 2. Transfer identities and total recovery

For a fixed label a, let T be its total multiplicity in G and t its multiplicity in the core H. Let S_s(G), S_s(H) denote the a-coordinate of the sum query, with S_s(H)=0 for s>h=m+3. The added clique vertices are precisely the universal vertices, since H has no universal vertex for m≥6. Every vertex subset meeting that clique is connected; a subset entirely in H is connected precisely when its induced graph in H is connected. Thus, for all 1≤s≤n,
```
S_s(G) = S_s(H) + binom(n−1,s−1) T − binom(h−1,s−1) t,
```
where a binomial coefficient outside its range is zero. Indeed among all s-subsets of an N-set each vertex occurs binom(N−1,s−1) times. This identity is exact and requires no knowledge of the arrangement of the clique's labels.

Query sizes 1 and 2. The first gives T. Since nonedges of G occur solely in H,
```
D=(n−1) T − S_2(G) = sum_(v in H labeled a) (h−1−degree_H(v)).
```
In H the center has degree 3, the three leaves degree 1, every other vertex degree 2. Write e∈{0,1,2,3} for the multiplicity of a among the leaves and c∈{0,1} for its center indicator. Then
```
D=(h−3)t+e−c = m t+e−c.
```
Because 0≤e−c+1≤4<m, integer division gives
```
t=floor((D+1)/m).
```
Apply the same coordinate formula simultaneously to every label. It recovers the complete core composition; T−t gives the composition of the universal clique. In particular it avoids the confusability of arbitrary universal-vertex extensions (the source gives the gem as a small counterexample). It is crucial here that the degree deficits have a narrow, bounded aggregate correction, not just bounded individual degrees.

We can now simulate a size-s core sum query with one size-s joined-graph query by subtracting the known correction. The two initial queries also provide the answers at sizes 1,2 in H. For s>h there is no further information. Theorem 21 of the source establishes sum-reconstructibility of H over every finite alphabet via m+1 queries. Querying every size 1,…,h if necessary is therefore sufficient. For an explicit polynomial-time decoder independent of invoking that algorithm, the companion reciprocal-incidence inversion uses the fixed set {1,…,m+2} minus odd sizes 3,…,floor(m/2); this includes 1 and 2. Simulate those queries exactly as above. The binomial coefficients used have polynomial bit length in n (in fact O(h log n) for queried sizes), and the core decoder uses polynomial-time arithmetic. Reconstruct the two short leaves up to their swap, the center and the long arm exactly; the universal clique labels are determined as a multiset. The automorphisms of G act independently on the universal clique and on the core, because universal degrees distinguish the two vertex sets. This proves reconstruction up to graph automorphism for every labeling, not just for the restricted lower-bound family.

## 3. Stronger-query lower bound, including adaptive queries

Fix two letters 0,1 from the alphabet. Label every universal vertex, the center, and both short leaves 0. Along the long arm, choose each consecutive disjoint pair independently to be 01 or 10. The resulting 2^{m/2} labelings are pairwise nonisomorphic: all long-arm vertices are fixed by the core automorphisms. Their core and graph total compositions are fixed, each having m/2 ones.

For s≥1, let D_s be the multiset deck of all s-subsets (no connectivity requirement) of a labeled vertex set. Its multiplicity at a letter-count vector (z_a)_a is product_a binom(T_a,z_a), so depends only on total composition. The joined graph's multiset-query answer is exactly
```
M_s(G) = M_s(H) + D_s(total G) − D_s(total H).
```
This is an equality of multiplicity vectors; all subsets meeting the clique are connected and the final difference counts exactly those subsets. In the restricted family both D terms are fixed at every size. Thus the number of possible answers equals the number of possible core decks at that size, even though the universal clique contributes very many additional subsets. For s>h the answer is constant.

In the core every connected subset is exactly one of:
- a nonempty interval of the long arm;
- one of the two short leaves alone;
- the center, some prefix (possibly empty) of the long arm, and a subset of the short leaves.

Consequently there are C_m=m(m+1)/2+2+4(m+1) connected subsets in all. In an arm interval, all complete pairs contribute exactly half ones and at most two partial pairs can change that number by at most 1 in total. In an arm prefix the difference from half its length is at most 1/2. Adding at most three zero-labeled vertices changes the difference from half the resulting size by at most 3/2. Thus every core connected subset of size s has number of ones between s/2−2 and s/2+2. The short-leaf singleton also satisfies the bound. There are at most five integer possibilities at each s, and each occurs with a multiplicity between 0 and C_m. For every query size the number of different multiset answers over the restricted family is therefore at most B=(C_m+1)^5. A sum query cannot have more answers, since it is a deterministic function of the corresponding multiset query.

Any deterministic adaptive algorithm of worst-case query depth q gives a decision tree of at most B^q leaves on these inputs. At each node the query size/type is a function of its prior transcript; the same answer bound applies regardless of that choice. To reconstruct all 2^{m/2} distinct labelings, at least that many leaves are required. Taking binary logarithms yields q≥m/(10 log_2(C_m+1)). This is information-theoretic and applies without computation or running-time restrictions. If randomized algorithms are allowed with success at least a constant p>0 on every input and bounded worst-case q, fixing the coins gives at most B^q successfully reconstructed inputs under the uniform restricted distribution; averaging yields B^q≥p 2^{m/2}, changing only an additive constant in the numerator. In the exact model the deterministic bound suffices.

Since C_m=Θ(m²), the lower bound is Ω(m/log m), independent of the size of the added clique and of the alphabet size. With L=m² and even m→∞, the class therefore requires unboundedly many queries, but admits O(m)=O(√n)=o(n) queries. In particular it is neither constant-query nor linear-query complexity. Both stronger multiset and weaker sum models have this property. With L=2^m, the same inequalities give the stated explicitly logarithmic-scale family. More generally L=ceil(m^a) for any fixed a>1 gives complexity between Ω(n^{1/a}/log n) and O(n^{1/a}); the polynomial-time algorithm is unchanged.

## 4. Query-complexity transfer and exact logarithmic existence

For fixed alphabet k, write q_k for the optimal worst-case number of arbitrary adaptive multiset queries. It is finite on H because H is sum-reconstructible. After the two initial joined-graph queries, the vector of all core multiplicities is known. Every core multiset query can then be simulated with one joined-graph query by the multiset identity of §3, using the known total and core compositions. Reconstruct the clique from its composition, so q_k(G)≤q_k(H)+2.

Conversely, on an arbitrary core labeling obtain its total with one core query of size 1. Form the hypothetical joined labeling in which all L added vertices have letter 0. Simulate a worst-case optimal algorithm for G. For its queries of size s≤h, use at most one core query and the multiset identity to construct the exact G answer; for s>h, the answer is already determined by the totals. Since the returned graph labeling identifies the core up to its automorphisms, the simulation reconstructs H. This proves q_k(H)≤q_k(G)+1. It also makes precise why padding cannot reduce the worst-case query difficulty by more than a constant.

The balanced-pair argument applies directly to H, giving q_k(H)≥Ω(m/log m). Set L_m=2^{q_k(H_m)}. Then n_m=L_m+m+3 and log_2 n_m=q_k(H_m)+o(1), since q_k(H_m)/log m→∞. The transfer inequalities give q_k(G_(m,L_m))=Θ(log n_m). The core's optimal query number is computable for each finite m,k: there are finitely many labelings up to automorphism and finitely many query types/sizes, and exhaustive decision-tree search determines the least worst-case depth. This corollary is deliberately stated as an existence result in the oracle model, not an efficient graph-generation or decoding result. The explicit L=m² theorem is efficient and does not rely on any optimal-tree search.

## 5. Scope, evidence and priority

The published §3.4 question is affirmative for the sublinear-but-nonconstant alternative. It is a separate question from the preceding optimality conjecture (refuted in the companion dossier), the separate question of linear multiset-query lower bounds, and the alphabet-size transition question. The present theorem does not prove a linear multiset-query lower bound. It also does not determine the sharp complexity of H or of the explicit L=m² class. The exact logarithmic existence corollary has the efficiency qualification above.

[Exact diagnostic](../sims/clique_padding_queries.py): direct enumeration of connected induced subsets, independent of the transfer formula, checked both sum and full multiset identities at every size, core-composition recovery, and the five-bin bound. Local run PASS 1836 binary/ternary/5-ary cases, with exhaustive binary labelings at orders 9 and 10; PASS 504 balanced family labelings m=6,8,…,16. The proof uses no enumeration.

Source: Dailly–Lehtilä final DOI article and arXiv:2504.00169v1 §3.4 accessed 2026-12-05, source paragraph lines 460–468 on preprint and p.212 in final. Searches for title + sublinear/logarithmic queries and graph subgraph-composition query reconstruction on 2026-12-05 found the source question, not an existing answer using clique padding. This is bounded author-side priority, not a definitive novelty decision. Independent A/B review and scoped priority requested.
