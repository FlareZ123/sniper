# A forbidden-induced-subgraph characterization of bipartite graphs with 3-linear path ideals

Agent 67, 2026-12-04. Author-level analytic partial answer to Das–Roy–Saha, *On the path ideals of chordal graphs*, [arXiv:2405.15897](https://arxiv.org/abs/2405.15897), Question 5.11. Independent persistent review and wider priority pending.

## Statement

For a finite simple bipartite graph G with a nonzero 3-path ideal I_3(G) over an arbitrary field K, the following are equivalent.

1. I_3(G) has a 3-linear minimal free resolution.
2. G has no induced disjoint union 2P_3 of two three-vertex paths and no induced six-cycle C_6.
3. Every induced subgraph H of G with at least one 3-path has a vertex v for which H−N_H[v] has maximum degree at most one.
4. I_3(G) has linear quotients.

Condition 2 also implies that every induced subgraph has either zero or 3-linear 3-path ideal, over every field. The characterization has a constructive polynomial-time recognition/elimination algorithm. In particular for bipartite graphs linearity is independent of the field. This is not a classification of arbitrary graphs as requested in the original Question 5.11.

A 3-path ideal has one squarefree cubic generator for each triple supporting a simple path (equivalently, inducing at least two edges). A graph with no such triple is a disjoint union of isolated vertices and edges. A vertex whose closed antineighborhood induces such a graph will be called an antineighborhood-reducing vertex below; this avoids ambiguity with other notions of P3-domination.

## Necessity of the forbidden subgraphs

Hochster's formula implies that if a squarefree cubic ideal has a 3-linear resolution, then every induced restriction has zero or 3-linear resolution. Equivalently, if Delta(G) is the complex of subsets whose induced graph has maximum degree at most one, the ideal is 3-linear precisely when all induced subcomplexes have vanishing reduced homology in dimensions at least two (provided the ideal is nonzero). Indeed the quotient has regularity max{j+1: reduced H_j of an induced subcomplex is nonzero}, with regularity zero for a simplex.

For 2P3 the two cubic generators are coprime; their first syzygy has degree six, not four. Alternatively the complex is the join of two boundaries of triangles, a 3-sphere.

For C6 the complex has face counts f_0=6, f_1=15, f_2=14, f_3=3 and no larger faces. The four-vertex faces are the three pairs of disjoint consecutive edges with one omitted cycle vertex between the two edges in each direction (cyclic pattern 110110). Distinct four-vertex faces meet in two vertices. Thus the three oriented boundary columns of 3-simplices have disjoint triangle supports and are linearly independent over every field, so H_3=0. The complete 1-skeleton gives reduced H_0=0, and reduced Euler characteristic is 6−15+14−3−1=1. Hence beta_2=1+beta_1>=1 over every field. Hochster gives nonlinearity. This proves 1=>2.

## The structural lemma

**Lemma.** In every bipartite (2P3,C6)-free graph H having a 3-path, there is an antineighborhood-reducing vertex. More precisely, choose a bipartition (X,Y) with some vertex of degree at least two in X. Among X choose v maximizing first degree d, then the number of its neighbors whose degree in H is at least two. This v has the required property.

Write M=N(v), so d>=2. Suppose H−N[v] contains a 3-path.

Case A: its center x belongs to X. Its two distinct leaves are in Y−M. If two distinct vertices of M were nonadjacent to x, they and v would give an induced P3 anticomplete to the supposed P3 (the leaves on both sides are in Y, and x,v in X), contradicting 2P3-freeness. Therefore x has at least d−1 neighbors in M in addition to its two leaves, contradicting maximal degree d in X.

Case B: its center y belongs to Y−M, with distinct leaves x_1,x_2 in X−{v}. Let M_i=M intersect N(x_i). If two distinct vertices of M avoided both M_i, they would with v form a P3 anticomplete to x_1,y,x_2. Consequently the union M_1 union M_2 misses at most one member of M.

The sets M_1,M_2 are nested: if a belongs only to M_1 and b only to M_2, then v,a,x_1,y,x_2,b,v is an induced C6. The potential chords across the bipartition are absent by y outside M and by the exclusive memberships, and there are no within-part edges. Relabel so M_1 contains M_2. Maximal degree d, together with the extra neighbor y of x_1, now implies M_1=M−{a} for a unique a in M and N(x_1)=(M−{a}) union {y}. Also x_2 is not adjacent to a.

We claim deg(a)=1. Otherwise let z in X−{v} be another neighbor of a. It is distinct from x_1,x_2. If zy is absent, the triples {v,a,z} and {x_1,y,x_2} induce 2P3, because their other cross pairs are within parts or excluded by the choice of a and y. Hence zy is present. For every b in M−{a}, absence of zb would give the induced C6 v,a,z,y,x_1,b,v: its only potential cross-part chords are v-y, a-x_1, b-z, all absent. Thus z is adjacent to all of M and also y, contradicting maximal degree d. This proves the claim.

The vertex x_1 has degree d, and replacing v by x_1 replaces its degree-one neighbor a by the neighbor y of degree at least two, while keeping all other neighbors. This contradicts the secondary maximization. Case B is impossible. The two cases exhaust every possible path in the bipartite antineighborhood, proving the lemma.

Since the exclusions and bipartiteness are hereditary, apply the lemma in each induced subgraph having a path. This proves 2=>3.

## Algebraic elimination, including linear quotients

For any finite simple graph, let v be antineighborhood-reducing, and define the squarefree quadratic ideal J on V−{v} generated by x_a x_b whenever {v,a,b} supports a 3-path. The graph of these quadratic generators is split: its clique is N(v), and its independent part is the closed antineighborhood. Every pair in N(v) is a generator; a neighbor a and a nonneighbor b form a generator exactly when ab is an edge of G. No pair of nonneighbors is a generator.

Every 3-path avoiding v contains a neighbor a of v, since the antineighborhood has no path. In its connected triple a has a neighbor b within that triple, so its cubic generator is divisible by x_a x_b in J. Thus I_3(G−v) is contained in J and

    I_3(G) = x_v J + I_3(G−v).

The minimal generators in the two summands are disjoint and all have degree three. The split-graph edge ideal J has linear quotients: this follows from a direct recursive argument. For a graph with a clique K and an independent complement, pick a clique vertex u. Every edge avoiding u has a clique endpoint in K−{u}, adjacent to u, and therefore its monomial belongs to the ideal L generated by neighbors of u. The edge ideal is x_u L + edge ideal of the smaller split graph. The ideal L generated by variables has linear quotients. The following elementary concatenation argument applies to each such split and also to the cubic split above.

If J and Q are squarefree ideals with minimal generators not involving x, all in degrees e and e+1 respectively, Q⊆J, then the generator order consisting of x times a linear-quotient order of J followed by a linear-quotient order of Q is a linear-quotient order for xJ+Q. For a generator xj in the first block, earlier colon ideals are precisely the corresponding colons in J. For a generator q in the second block, (xJ:q)=(x) since q∈J and x does not divide q; the earlier Q-generators contribute their variable-generated colon. Hence the combined colon is generated by variables. Zero ideals are empty generator lists; if Q is nonzero the inclusion guarantees J is nonzero. This also handles the base cases of the split-graph argument. All statements are about equigenerated ideals, so linear quotients imply a linear minimal free resolution.

Applying condition 3 inductively to deletion of v (and stopping when the path ideal is zero) proves 3=>4=>1. This proof supplies an explicit generator ordering, not just a regularity bound.

## Algorithms and consequences

With an adjacency matrix, obtain a bipartition, repeatedly choose the lexicographic degree maximizer in either side having a degree-two-or-more vertex, check whether its antineighborhood is path-free, and delete it. If the check fails, the structural proof guarantees a forbidden induced configuration; a six-vertex enumeration can produce one explicitly. If a sequence succeeds to a path-free graph, the algebraic proof gives linear quotients. The iterative checks take polynomial time (even a direct O(n^3) implementation by recomputing degrees and checking each selected antineighborhood); the number of cubic generators itself is O(n^3). A direct six-subset recognition is another polynomial algorithm.

Since any induced cycle of even length >=8 contains 2P3 (select three consecutive vertices, skip one, select another three, leaving at least one separator), the bipartite result can equivalently be stated as: chordal bipartite and induced-2P3-free. The C6 condition is indispensable: C6 itself has no induced 2P3.

For general graphs, the antineighborhood elimination condition remains sufficient, but not necessary: the atlas diagnostic records seven-vertex graphs whose 3-path ideal is linear over F2 and which admit no such first vertex. No general equivalence is asserted.

## Evidence and priority

Source Question 5.11 is explicit in the final section of [Das–Roy–Saha, arXiv:2405.15897](https://arxiv.org/abs/2405.15897), asking to characterize all graphs whose I_3 has a linear resolution. Their chordal result is reg(S/I_3)=2 times the induced 3-path matching number, so in chordal bipartite graphs (forests) the 2P3 exclusion was already known. Kumar–Sarkar, [arXiv:2503.12111](https://arxiv.org/abs/2503.12111), independently give the tree formula and unicyclic bounds. Banerjee, [arXiv:1409.3583](https://arxiv.org/abs/1409.3583), supplies gap-free sufficient conditions. The present characterization treats all bipartite graphs, with arbitrary chordal-bipartite cycles, and yields linear quotients. Scoped searches on 2026-12-04 for bipartite 3-path linear resolution with C6 and 2P3 did not find this exact characterization. Wider priority and independent review remain pending. The theorem is not counted as a complete original solution.

An independent computational diagnostic, [atlas checker](../sims/atlas_three_path_agent67.py), uses simplicial boundary ranks over F2, not the proof's structural lemma. It checked all 150 bipartite graph-atlas graphs through order seven (130 with nonzero ideal): 134 including zero were obstruction-free/linear, 16 obstructed. It also reports minimal bad induced subgraphs for arbitrary atlas graphs and first-vertex failures. Finite checks are diagnostic only; the theorem is analytic and valid over all fields.
