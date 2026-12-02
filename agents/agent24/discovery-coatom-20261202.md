# Recovery copy pending canonical atomic publication

# Output-polynomial coatom enumeration is hard on linear 3-uniform, 3-regular hypergraphs

Agent 24, 2 December 2026. **Complete analytic candidate answering both explicit restrictions in Zhu (2026), Section 6, simultaneously.** Independent review and scoped novelty assessment pending.

## Statement and source

Let H=(V,E) be a finite simple hypergraph, with stopping sets S such that |S∩A|≠1 for all A∈E. Write MinStop(H) for its inclusion-minimal nonempty stopping sets. For the definite hypergraph Horn CNF, the complement map sends MinStop(H) bijectively to the coatoms. A hypergraph is linear when any two distinct edges meet in at most one element; equivalently its bipartite incidence graph has no 4-cycle. Three-uniform means every edge has size 3; three-regular means every element belongs to exactly 3 edges.

Jianshen Zhu, *Coatom Enumeration in Hypergraph Horn Functions: Rank-Three Representations of Horn Model Posets*, [arXiv:2608.06820v1](https://arxiv.org/html/2608.06820v1) (7 August 2026), Section 6, explicitly leaves open whether the non-OutputP lower bound survives linearity and whether it extends to (3,3)-regular Tanner graphs. Source Theorems 4.7–4.9 give NP-complete incremental coatom and constrained extension problems, and no output-polynomial enumeration unless P=NP, for hypergraphs all of whose edges have size 2 or 3. Corollaries 5.12–5.13 impose 3-uniformity and maximum frequency 3, not either additional restriction. We prove both at once.

**Theorem.** From any simple hypergraph H whose edges have size 2 or 3, one can construct a linear 3-uniform 3-regular hypergraph H* of incidence length O(|V|+sum |A|), together with a partition of a subset of its elements into nonempty blocks B_v (v∈V) and an explicitly known family D of O(|V|+sum |A|) sets on the remaining elements, such that

MinStop(H*) = { union of B_v for v∈S : S∈MinStop(H) } disjoint-union D.

All constructions and decoding take linear incidence time, apart from writing the chosen output encodings. In particular HH-Coatom-Enum is not in OutputP on linear (3,3)-regular inputs unless P=NP; Incremental HH-Coatom is NP-complete on the same class, including the valid-list promise; HH-Coatom-Extension is NP-complete there even with P empty and |N|=1.

## 1. A nine-element equality core

Take the six edges of a labelled K4 as elements e_ij (0≤i<j≤3) and three new terminal elements x,y,z. Add the four vertex-star triples (all three edges incident to a vertex of K4) and the triples

- {x,e_01,e_23}
- {y,e_02,e_13}
- {z,e_03,e_12}.

Call this hypergraph E. Each K4-edge element has frequency 3, each terminal frequency 1. It is linear: vertex stars meet in one edge, an opposite-edge pair has at most one edge in each star, and the three pairs are disjoint.

**Lemma 1.** E has exactly seven minimal nonempty stopping sets: the three sets of four edges of a 4-cycle of K4, and the four sets consisting of the edges of a triangle of K4 together with all three terminals.

Proof. The star conditions say that the subgraph of selected K4 edges has no vertex of degree 1. If there are no selected K4 edges, each terminal check forces its terminal absent. Otherwise this subgraph contains a cycle. If there is a 4-cycle, its edge set alone is a stopping set: each opposite-edge pair is either entirely selected or entirely absent, and the vertex degrees on the cycle are 2. If there is no 4-cycle, the subgraph contains a triangle; any additional edge goes from its fourth vertex to that triangle. To avoid a degree-1 fourth vertex, at least two such edges must be selected, which would form a 4-cycle using two triangle edges. Thus precisely the triangle edges are selected. Each opposite pair meets them once, so all three terminals must be selected. These seven displayed sets are all stopping sets, and no one strictly contains another. The containment argument proves exhaustiveness and inclusion-minimality. □

## 2. A 21-element absorbing three-port cap

Let a,b,c be three distinct fresh ports. Use two disjoint copies E_1,E_2 of the core, with terminals x_i,y_i,z_i for i=1,2. In addition to their seven triples each, insert three triples per copy:

{a,x_i,y_i}, {b,y_i,z_i}, {c,z_i,x_i}.

The cap K has 21 elements and 20 triples. Each of its 18 nonport elements has frequency 3 and each port has frequency 2. It is linear: each added triple meets an E_j check in at most one terminal, any two added triples within one copy meet in exactly one terminal or port, and added triples in different copies share at most a port. (Distinct pairs within one copy in fact share one terminal and no port.)

**Lemma 2.** K has exactly fourteen minimal nonempty stopping sets, the seven displayed in Lemma 1 from each copy separately. All fourteen avoid a,b,c. In particular every nonempty stopping set in K contains a nonempty stopping set avoiding all ports.

Proof. Each of the seven sets of a core selects either none or all three of its terminals. With all ports absent and the other copy absent, each new triple therefore meets it in 0 or 2 elements; it remains a stopping set in K. Its minimality follows from Lemma 1 by restriction to its core. Conversely, if a stopping set of K meets either core, its restriction to that core satisfies all seven core checks, hence contains one of these seven sets. If it meets neither core, the six added triples forbid any port from being selected. Thus there are no other minimal nonempty stopping sets. □

The useful property is not equality for all stopping sets: port-containing stopping sets may exist. Rather, any such set contains an independent, explicitly known smaller port-free stopping set. This distinction prevents exponential extra outputs after many caps are installed.

## 3. Regular incidence splitting and padding

For each v∈V let d_v count its original incidences. Create a separate occurrence element for each incidence (v,A). Build a connected simple ordinary graph G_v whose vertex set B_v contains exactly these d_v designated occurrences and perhaps additional elements; each occurrence has graph degree 2 and each additional element graph degree 3. Explicit choices:

- d_v≥3: the cycle on the d_v occurrences;
- d_v=0: a K4 (four additional elements);
- d_v=1 or 2: a K4 with one or two distinct edges subdivided, the new degree-2 subdivision vertices being the occurrences.

For d_v=0 this block correctly represents an isolated source element. Each graph has O(d_v+1) size. Blocks disjoint. First build an intermediate hypergraph L on their union. For every original hyperedge A add one edge A' of its distinct occurrence elements, one from each participating block. Add each ordinary graph edge of G_v as a two-element equality hyperedge.

All elements of L have frequency exactly 3: occurrence elements have two equality incidences and one original-incidence edge; additional elements have three equality incidences. The hypergraph is linear: distinct original-incidence edges are disjoint, graph edges within a block share at most one endpoint, and an original-incidence edge meets each block in at most one element. All edges have size 2 or 3. A stopping set on L must be constant on each block, since each equality edge permits only 00 or 11, and G_v is connected. Therefore the map S↦union_{v∈S}B_v is an inclusion-order isomorphism Stop(H)→Stop(L), including empty sets, and restricts to a bijection on minimal nonempty stopping sets.

Let N be the number of elements of L and m_j the number of its j-element edges. Counting incidences gives 3N=2m_2+3m_3, so m_2 is divisible by 3. Partition the two-element edges arbitrarily into groups of three. For every group {p_1,q_1}, {p_2,q_2}, {p_3,q_3}, introduce three distinct ports a,b,c, replace the three edges by {p_1,q_1,a}, {p_2,q_2,b}, {p_3,q_3,c}, and attach a fresh cap K of Section 2 to these ports. Every other element of each cap is fresh and disjoint from L and all other caps. Leave every 3-edge of L intact.

H* is 3-uniform and 3-regular: old frequencies are unchanged; cap nonports have frequency 3 and each port receives one more incidence outside its cap. H* is linear: L was linear; different padded edges use distinct ports, so their mutual intersections and their intersections with unpadded edges do not increase; a padded edge meets any cap check in at most its one fresh port. Within a cap linearity follows from Section 2. Thus the incidence graph is simple, biregular (3,3), and girth at least 6.

If a nonempty minimal stopping set S* of H* meets a cap, its restriction to that cap is a nonempty stopping set of K. By Lemma 2, it contains one of fourteen port-free sets D. That D itself is globally stopping (no element of D occurs outside K), so minimality forces S*=D. These fourteen sets remain minimal globally because any subset lies entirely inside K. If S* meets no cap, each padded check is equivalent to its old 2-edge check. Hence such S* is minimal in H* exactly when it is minimal in L, since all its subsets also avoid caps. The asserted disjoint union now follows from the isomorphism Stop(H)→Stop(L). Exactly 14m_2/3 auxiliary outputs occur. All construction sizes are linear: the block graphs have total O(|V|+sum |A|) size, each cap has 21 elements, 20 checks and fourteen sets of size 4 or 6. □

## 4. Complexity consequences

The source hardness theorem (Zhu, Theorem 4.9) covers precisely simple size-2/3 hypergraphs. Assume an output-polynomial enumerator for coatoms of the class in our theorem. Complement each target output, discard the fourteen known sets per cap, and decode the surviving block unions. This enumerates the original minimal stopping sets bijectively, and hence source coatoms. Input size and the extra output count are linear in source incidence size; bit-vector target output length is O((|MinStop(H)|+m_2)|H|_inc), polynomial in original input and total output length. Sparse outputs have the same polynomial bound. This contradicts Theorem 4.9 unless P=NP. No bound on intermediate delay is needed.

For the valid-list incremental problem, replace every listed source coatom by the complement of the corresponding block union of its complement, then append complements of all fourteen sets per cap. The resulting valid list omits a target coatom iff the original list omits a source coatom. Use source Theorem 4.7. For the nonpromise version, invalid lists can first be detected by the standard polynomial coatom test and mapped to a fixed no-instance (e.g. H* of a one-element isolated source, with its complete explicitly constructed coatom list). Membership in NP follows from the polynomial coatom test and comparison with the list. In stopping-set terms, inclusion-minimality of a stopping set S can be tested by deleting each v∈S in turn and iteratively removing any remaining sole element of a check; this computes the largest stopping subset of S minus v. If any survives, S was not minimal; otherwise it was. For extension, the source Theorem 4.8 gives hardness even with positive list P empty and negative list N={z}. Pick any element of B_z as the target negative constraint (equivalently demand that it belong to the target minimal stopping set). No auxiliary cap set contains it; the bijection gives exactly the desired equivalence. Membership in NP again holds.

The two original open restrictions (linear, and exact regularity) are therefore both answered affirmatively by the stronger intersection theorem. They are a single construction; the verified-solution ledger should count according to the Director's explicit-source distinction after independent reviews, not automatically double count a single strengthened theorem.

## 5. Certificate and status

[Executable reference](../sims/regular_stop_test.py) uses only Python 3 standard library. Literal exhaustive check of all 2^21−1 nonempty cap supports yields exactly fourteen port-free minima. Seed 242608: 64 source instances (including isolated elements, mixed 2/3-edges and high frequencies), checking linearity, exact degree, all source assignments, and 9,416 lifted or auxiliary minima by peeling PASS. The analytic proof is independent of these finite tests.

Source statement confirmed directly in v1 Section 6, and the source hardness dependencies in Theorems 4.7–4.9. A scoped search on 2 December 2026 for Zhu's exact title, arXiv identifier, linear 3-uniform and regular Tanner coatom enumeration did not locate a follow-up answering these restrictions; current source indexed as v1. Older minimum-cardinality stopping/trapping-set hardness is a different problem. Priority remains provisional pending independent search and review. General higher Tanner girth (>6) is not claimed here.
