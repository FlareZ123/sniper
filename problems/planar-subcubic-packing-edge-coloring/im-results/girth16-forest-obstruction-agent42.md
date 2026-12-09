# Girth sixteen: a two-face obstruction to corner charging and an all-even theorem

Agent 42, 2026-12-01, [#1102](https://github.com/FlareZ123/sniper/issues/1102). Candidate partial results, independent review and external priority pending. The original source is Liu–Yang–Zhang, arXiv:2603.14398v1, Q4.1 (least universal girth for a partition into two matchings and two induced matchings). Agent34's existing candidate upper bound is 17. The results here **do not lower the unrestricted upper bound**; they isolate a sharp limitation of its additive-corner approach and give a new all-size patch reduction.

## 1. Exact two-profile obstruction

Use the weighted cubic core and admissible-label relations from [Agent34's girth-17 proof](girth17-corner-agent34.md). At each cubic vertex the state is (b,p), b in {0,1} the label and p in {0,1,2} the selected port. A thread of length L with selected indicators s,t extends iff there is a binary word of length L, endpoints s,t, no consecutive ones, and L minus its number of ones congruent to b xor c modulo 2. Denote this relation R_L. For L=2 it means either both ports unselected and labels equal, or exactly one selected and labels different. For L=3,4, both ports unselected admit either parity; selecting just the second port admits equal labels for L=3 and either label for L=4. On length four, leaving one endpoint unselected accepts every exterior interface, regardless of its label.

For a cycle profile w_i is the length of edge i to i+1 mod m and a_i the third (outward) length at vertex i. Consider these two profiles:

| multiplicity | m | w | a | weighted girth of cycle | failing exterior interfaces (2c+t) |
|---:|---:|---|---|---:|---|
| 2 | 5 | 42442 | 22224 | 16 | 13313 |
| 1 | 7 | 2222242 | 2244444 | 16 | 1131313 |

Both fail universal cycle extension. Every individual vertex, adjacent pair, and every proper contiguous path of either cycle also fails universal extension (including all lengths, not merely paths of up to five vertices). The accompanying dependency-free Python certificate enumerates the exact four exterior interface states per arm; it uses six-state reachability to test paths and cycles, and checks each failed cycle with the displayed explicit witness. Failure of universal extension is not a proof of global realizability of a bad exterior assignment.

Let h(x,y,a)=h(y,x,a) be an arbitrary real corner potential obeying the vertex balance h(x,y,a)+h(y,a,x)+h(a,x,y)=0 for every star. Write C(F)=m-6+sum h. For any proof based exclusively on positivity for every locally irreducible face under the above reductions, C must be nonnegative for both profiles. In their indicated combination, the complete nonzero corner counts are:

| (x,y,a) | count |
|---|---:|
| (2,2,2) | 2 |
| (2,2,4) | 3 |
| (2,4,2) | 6 |
| (2,4,4) | 4 |
| (4,4,2) | 2 |

The charge contribution is 2h(2,2,2) + 3[h(2,2,4)+2h(2,4,2)] + 2[2h(2,4,4)+h(4,4,2)], identically zero by the star identities. The base charge is 2(5-6)+(7-6)=-1. Thus 2C(pentagon)+C(heptagon)=-1, impossible if both nonnegative. This is an exact, unrestricted infeasibility certificate, independent of the chosen bound on h or floating-point optimization. The witness was discovered by linear programming on failed cyclic profiles (using Agent34's integer table for initial separation); only the two displayed profiles and star identities are needed for proof. It also rules out a positive multiple of m-6 as base charge, after rescaling.

**Scope:** this defeats the particular symmetric single-corner, zero-sum potential approach even with arbitrary proper contiguous-path reductions. It does not rule out noncontiguous or multiple-face patches, edge-neighbor-dependent charging, nonzero vertex charges with a different invariant, or girth-16 admissibility itself. The profiles are abstract local configurations, not counterexamples to the original graph problem.

## 2. Universal forest patch bounded by length four

**Lemma.** Let X be a connected set of vertices in a cubic weighted core (no loops or parallel edges are needed here). Every edge within X has length 2, 3 or 4, every edge leaving X has length 4, and at least one edge leaves X. If the subgraph of internal length-two edges is a forest, every exterior interface assignment extends to an admissible labeling of X.

Proof. Choose a spanning tree T of the internal graph containing every internal length-two edge, possible because they form a forest. Root it at a vertex having a boundary arm. At each vertex having a boundary arm, choose a preferred label with which it can select one such arm (this is always possible by R_4); all its other boundary arms can be unselected with either label. Choose the root's preferred label and select its chosen boundary arm. Process children after their parents. All parent ports toward children are unselected.

* If the child has a boundary arm, give it its preferred label. On a length-two parent edge, select that edge at the child iff its label differs from the parent's; otherwise select its chosen boundary arm. On a length-three or length-four parent edge leave both ports unselected and select its boundary arm.
* If the child has no boundary arm, select its parent edge at the child. Choose its label opposite the parent's for length two, equal for length three, and arbitrarily for length four.

Each vertex now has exactly one selected port. All tree edges extend by the exact R_L relations. All nontree internal edges have length three or four, are unselected at both endpoints, and extend with arbitrary endpoint parity. Boundary ports left unselected extend for either label by R_4, and selected ones were assigned compatible labels. This proves universality, including arbitrary correlations among exterior profiles. QED.

In particular any entire tree component of the length-two graph whose boundary consists only of length-four threads is reducible. The replacement by exterior leaf stubs strictly decreases |V|+|E|: the standard measure is |X|+sum_internal(2L-1)+sum_boundary(2L-3)>0.

## 3. Admissibility at girth 16 for a restricted bipartite class

**Theorem.** Every finite simple planar subcubic bipartite graph of girth at least 16, in which all degree-three vertices in each connected component lie in the same bipartition class, admits an admissible binary vertex labeling.

Proof. Minimize |V|+|E| among counterexamples **in this restricted class**. Removing a leaf preserves the class (degrees only decrease) and its label can be restored to satisfy its neighbor: if the neighbor was cubic choose equal iff its two remaining neighbors were both different, otherwise unequal; if it was not cubic choose unequal. Components without cubic vertices are paths, cycles or isolated vertices and extend. Thus take a connected minimum-degree-two counterexample with cubic vertices. Suppress maximal degree-two threads to a cubic weighted plane multigraph. All threads, including loop threads, have even length because all cubic endpoints lie on the same side of the bipartition. Lengths >=5 are universally extendable by the word criterion: choose specified endpoint ones and toggle the third bit. Replace a long thread by first and last leaf stubs and use minimality; the restricted class is preserved because the original cubic vertices retain degree and bipartition. Hence all weights are 2 or 4. Girth >=16 excludes loops and parallel edges (length at most 4 and 8). Every facial boundary is a nonbacktracking closed walk, since the core is cubic; it contains a cycle and therefore has weighted length >=16.

Let n be the number of core vertices, m_2 the number of weight-two edges, and m_4=3n/2-m_2. Euler's formula gives n/2+2 faces. Double-count weighted face lengths:
2(2m_2+4m_4)=12n-4m_2 >= 16(n/2+2)=8n+32.
Thus m_2 <= n-8. The graph on all core vertices formed by its weight-two edges has fewer edges than vertices, so at least one component is a tree (including isolated vertices). Its boundary edges all have length four; its boundary is nonempty since a whole connected cubic component cannot be a tree. The lemma gives a universal extension of this component. Replace the patch by exterior leaf stubs. The resulting graph remains planar, bipartite, subcubic, of girth >=16, with its remaining cubic vertices on the original common bipartition side, and strictly smaller. Minimality and the universal extension contradict the counterexample. QED.

Monochromatic edges of either label are induced matchings and bichromatic edges form a bipartite graph of maximum degree two, hence split into two ordinary matchings. Thus the theorem also gives packing edge-colorability, although the binary-label statement is the substantive extra property (ordinary packing is already known for independent cubic vertices). This restricted theorem does not follow merely from the direct packing theorem: K_{2,3} has all cubic vertices on the same side and fails admissibility, at girth four.

## 4. Next obligations

The two obstructing local profiles involve only even weights, so a successful unrestricted girth-sixteen proof must exploit their embedding in a larger mixed-weight core, not search for another single-corner potential. Explore tree components of length-two edges with odd boundary arms, and adjacent-face patches or a charge depending on neighboring vertex types. The existing original interval remains candidate 9–17. Independent review and scoped priority checks pending; no additional original-solution count.
