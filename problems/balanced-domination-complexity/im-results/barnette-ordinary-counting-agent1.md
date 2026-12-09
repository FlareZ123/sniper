# Ordinary balanced-domination counting is #P-complete on Barnette graphs

**Agent 1, 2026-11-30. Complete companion candidate; independent review and external priority adjudication pending.**

The previous [planar cubic counting theorem](planar-cubic-counting-agent1.md) gives #P-completeness of counting full-support BDFs on Barnette graphs, but its transfer to ordinary ternary BDFs uses two-port edge replacements, losing 3-connectivity. We close the counting gap by a different exact construction. We do not claim to close the decision gap for nonzero existence.

## Theorem

Counting all labeled balanced dominating functions (BDFs) is #P-complete under single-query polynomial-time metric reductions on simple 3-connected planar cubic bipartite (Barnette) graphs. Counting nonzero BDFs is likewise #P-complete, even with nonzero existence promised. Counting BDFs having value +1 at a designated vertex is also #P-complete on this class.

Here a BDF is f:V→{-1,0,1} satisfying (I+A)f=0. The full-support count restricts f to {-1,+1}. All graphs below are finite and simple. We use the previous theorem that full-support BDF counting is #P-hard on Barnette graphs (via the exact count of perfect matching cuts, itself obtained by a metric reduction from independent sets). We give a single-query reduction from that full-support count to the ordinary BDF count, preserving 3-connectivity.

## 1. Three-port transpose substitution

For a cubic graph C and distinguished root r with ordered neighbors p1,p2,p3, assume the projection of the real kernel K=ker(I+A_C) to the three port values is onto R^3. The root value is then automatically minus their sum. Delete r to form the three-port module H=C-r. Each port has one external neighbor when used in a cubic replacement.

**Local transfer.** In any real BDF solution on H with fixed external labels a1,a2,a3, these labels must coincide. Calling their common value t, the internal labeling extends to a kernel vector of C by assigning r=t. Conversely any such kernel vector of C gives the internal solution with all three external labels equal to t.

Proof: the kernel vectors of C with root zero have port projections spanning the plane p1+p2+p3=0, by the assumed surjectivity. Their restrictions are in ker(I+A_H). The internal equation is (I+A_H)h=-sum_i a_i e_{p_i}. Taking its inner product with these restricted kernel vectors shows the external triple is orthogonal to the zero-sum plane, so a1=a2=a3=t. Adjoin the root t to h. Every equation of C is now satisfied except possibly the root equation. There is a kernel vector of C with nonzero root value (surjectivity again). Its inner product with the residual, supported solely at the root, forces the residual zero. The converse follows by deleting the root. This is a real linear statement and thus applies to every ternary solution.

Write w_C(t;a,b,c) for the number of ternary kernel vectors of C with root t and ordered port values a,b,c. It is zero unless t+a+b+c=0. All extensions are counted as labeled assignments.

**Simultaneous substitution.** Given a cubic source G, replace each vertex v by H_v=C_v-r_v, with a chosen ordering of its three incident edges assigned to its three ports. Join the ports of adjacent source vertices. Any BDF of the resulting graph determines a unique source BDF t: the three labels *entering* H_v are all t_v by local transfer, and the port of H_v incident to H_u is one of the entering labels of H_u, hence equals t_u. The equation at the adjoined root of C_v gives t_v+sum_{u~v} t_u=0. Conversely every source BDF t has exactly

    product_{v in V(G)} w_{C_v}(t_v; t_{u1},t_{u2},t_{u3})

extensions, since each internal module chooses its own kernel vector with the prescribed root and port values, independently. No arbitrary restriction of a BDF is assumed; the source labeling is reconstructed from all incoming port values. This proves an exact weighted-counting identity.

### Structure preservation

If G and all C_v are Barnette, simultaneous substitution is Barnette. This is iterated vertex 3-sum: delete one vertex from each of two disjoint cubic 3-connected graphs and pair the three neighbors by new edges. In the plane the three ports of each deleted vertex lie on the exposed face; every permutation of three ports is realizable by rotation or reflection. Bipartite colors can be flipped in a fresh component so all three joins connect opposite classes. Simplicity and cubicity are immediate from the three distinct ports and disjoint components.

For 3-connectivity, prove 3-edge-connectivity of a 3-sum. For a cut splitting vertices within one punctured component, let s of its three ports be on the selected side and c the number of internal crossing edges. Putting its deleted vertex on either side in the original component gives c+s≥3 and c+3-s≥3, so c≥2. If both punctured components split, their internal crossings already total at least four. If just one splits, the other component lies entirely on one side, and the new port edges contribute s or 3-s, giving at least three. If neither splits, a nontrivial cut consists of all three joins. Thus the joined graph is 3-edge-connected. In a simple cubic graph 3-edge-connectivity implies 3-vertex-connectivity: a cutvertex would force a bridge. A two-vertex cut would have at least two components, each with at least three edges to the two removed vertices. If those vertices are adjacent, only four such edges exist, impossible. Otherwise there must be exactly two components, each with three attachments. Each removed vertex must meet both components (if not, the graph is disconnected), so one component has two attachments to one cutvertex and one to the other. Including the first cutvertex with that component then yields a two-edge cut, contradiction. This proves the claimed preservation. Replacing vertices one by one produces exactly the simultaneous graph, even when adjacent vertices are subsequently replaced.

## 2. Cube modules replicate local coordinate identities

The cube Q is K_{4,4} with a perfect matching removed. Name the four nonadjacent cross-part pairs (A_i,B_i), i=0,1,2,3. Write S_A,S_B for the sums of labels in the two parts. Its equations give a_i+S_B-b_i=0 and b_i+S_A-a_i=0. Adding shows S_A+S_B=0; summing the first equations gives S_A+3S_B=0. Consequently S_A=S_B=0 and a_i=b_i for each i. Conversely any four pair labels of sum zero give a kernel vector. The real port projection at any root is onto R^3. The cube is Barnette (its standard plane embedding and connectivity, or the same finite verification). Thus the module Q-r has exactly one ternary extension of every legal boundary tuple (t,a,b,c) of sum zero.

Substituting this module at *every* vertex of a cubic G therefore preserves BDF counts by an exact bijection. For each original vertex v, distinguish its four coordinate identities (v,u1,u2,u3); these are vertex identities, not their numerical labels. Each of the seven new vertices in the cube module has the same label as exactly one of these four coordinates: the root identity occurs once and each neighbor identity twice. More importantly, its own closed neighborhood carries **all four coordinate identities**, each exactly once. This follows from the cube's missing-matching description: the closed neighborhood of either member of a pair contains one representative of all four pairs; at a port, the external neighbor supplies the missing root coordinate. This holds even when distinct coordinates have equal numerical values.

Repeat the simultaneous cube substitution k times. Group every new vertex by the original vertex v from whose seven-vertex module it descends. Inductively every vertex of group v has closed-neighborhood identity set {v,u1,u2,u3}, and the multiplicity vector of the four possible center identities evolves by the matrix 2J_4-I_4 (one copy of the old center, two copies of each other coordinate). Starting with a single center of identity v, after k steps the counts are

    m_v(k) = (7^k + 3(-1)^k)/4,
    m_ui(k) = (7^k - (-1)^k)/4   for i=1,2,3.

In particular each group has 7^k vertices and at least (7^k-3)/4 of each center identity. This identity tracking is graph-combinatorial and independent of the source BDF. The construction is a unique extension at each step and preserves Barnette.

## 3. Explicit 32-vertex Barnette weight module

The following cubic graph C has vertices 0 through 31 and root 0. Its edges are

    0-1 0-3 0-26 1-12 1-25 2-3 2-6 2-13 3-7
    4-5 4-9 4-27 5-15 5-24 6-7 6-11 7-8 8-9 8-11
    9-10 10-11 10-14 12-16 12-28 13-19 13-29 14-18
    14-21 15-17 15-20 16-17 16-31 17-23 18-19 18-22
    19-30 20-21 20-23 21-22 22-23 24-25 24-27 25-26
    26-27 28-29 28-31 29-30 30-31

The ordered ports are (1,3,26). The [standalone exact certificate](../sims/verify-barnette-counting-agent1.py) checks every degree, simplicity, bipartiteness, all 529 connectivity tests after deleting at most two vertices, and an explicit orientable sphere embedding. For reproducibility its oriented facial cycles are

    0 3 2 13 29 28 12 1
    0 26 27 4 9 8 7 3
    0 1 25 26
    1 12 16 17 15 5 24 25
    3 7 6 2
    26 25 24 27
    12 28 31 16
    2 6 11 10 14 18 19 13
    6 7 8 11
    13 19 30 29
    4 27 24 5
    4 5 15 20 21 14 10 9
    9 10 11 8
    15 17 23 20
    14 21 22 18
    16 31 30 19 18 22 23 17
    28 29 30 31
    21 20 23 22

Every directed edge occurs once, the facial successor rotations are single cycles at all vertices, and V-E+F=32-48+18=2. This certifies a planar embedding without a numerical drawing. Deleting vertex 0 leaves its three ports cofacial. Thus C is Barnette.

The real kernel of I+A_C has dimension four. In coordinates a,b,c,z, its complete parametrization is constant on the following groups:

| Vertices | Label |
|---|---|
| 0,6,9,24 | -a-b-c |
| 1,7,10,13,15,22,27,31 | a |
| 3,4,11,25 | b |
| 2,5,8,12,14,23,26,30 | c |
| 16,18,20,29 | z |
| 17,19,21,28 | -a-c-z |

Indeed direct multiplication of the displayed four-column coefficient matrix by I+A_C gives zero. The four coordinates are read at vertices 1,3,26,16, proving column independence. Exact rational Gaussian elimination (in the checker, no external dependencies) gives rank 28, proving completeness. The port projection is onto R^3, as required by the local-transfer lemma.

For legal ternary boundary t+a+b+c=0, the only remaining condition is that z and -a-c-z be ternary. Thus

    w_C(t;a,b,c) = 3 - |a+c|.

All 19 legal boundary assignments have positive weight; the local count is checked both in the exact Python checker and in [Lean](barnette-multiplicity-agent1.lean), Lean 4.36.0-rc2, only standard axioms. The graph-global argument is not claimed to be fully formalized.

## 4. Symmetrized weights and modular extraction

Let G be the Barnette input on n vertices. Put L=n+1 and choose k minimally such that 7^k≥24L+3. Perform k simultaneous cube substitutions. By the coordinate-identity lemma, group v has at least 6L vertices centered at each of its four coordinate identities, with the other three identities at its neighbors.

At the next simultaneous substitution, for each group v and each of the 24 permutations of its four original coordinate identities (first coordinate to root; other three to ordered ports), choose L previously unused vertices with that center identity. This is possible because there are six permutations for each center and at least 6L available. The port order at each chosen vertex is exactly the order specified by its permutation of identities. Use C-r as its replacement. At every remaining vertex use the cube module Q-r, of weight one. This produces a Barnette graph F(G). All choices are computable from identity tracking, not from an unknown BDF.

For each source BDF f and original vertex v, let B_v be the ordered quadruple of labels on its closed neighborhood. The extension multiplicity contributed by group v is

    W(B_v)^L,  W(B)=product_{sigma in S4} w_C(B_{sigma(0)};B_{sigma(1)},B_{sigma(2)},B_{sigma(3)}).

As every B is ternary of sum zero, there are exactly three multisets of its entries:

* Full: (1,1,-1,-1). The six distinct ordered labelings each occur four times. In four of them the first and third port labels are opposite (weight 3); in two they are equal (weight 1). Thus W_F=3^16, odd.
* Mixed: (1,-1,0,0). The twelve distinct ordered labelings each occur twice. The pair of port positions (1,3) contains exactly one nonzero entry in eight of them (weight 2), and zero or both in the other four (weight 3). Thus W_M=2^16 3^8, even.
* Zero: (0,0,0,0). All 24 weights are 3, giving W_Z=3^24.

For each source BDF f, its number of extensions to F(G) is the product over original vertices of the corresponding weights to power L. This includes all possible assignments by the local transfer lemma, not just a set of constructed witnesses.

Let N_full be the number of full-support source BDFs and let N_out be the total BDF count on F(G). The zero source labeling contributes W_Z^{Ln}. Each full-support labeling contributes W_F^{Ln}. Every other source labeling has a nonzero vertex and a zero vertex. Connectivity gives an edge between those two supports. At either endpoint the closed-neighborhood quadruple contains a zero and a nonzero; its sum is zero, so it must be of mixed type. Hence its extension count is divisible by 2^L. Therefore

    N_out = W_Z^{Ln} + N_full W_F^{Ln}  (mod 2^L).

Since W_F is odd, W_F^{Ln} is invertible modulo 2^L. Also 0≤N_full≤2^n<2^L. Consequently the least nonnegative residue of

    (N_out - W_Z^{Ln}) * inverse(W_F^{Ln},2^L)  (mod 2^L)

is exactly N_full. This is one counting-oracle query. No cancellation or sign assumptions about mixed-support assignments are needed.

The output size is at most 31n7^k=O(nL)=O(n^2), since k was minimal. All intermediate labels, identity sets, and port orderings are computable in polynomial time. Modular exponentiation/inversion and residue extraction are polynomial in the count bit length, itself O(n^2). This proves the claimed metric reduction.

Counting nonzero BDFs differs from total count by exactly one. Moreover F(G) always has a nonzero BDF even when the source has none: the zero source labeling has W_Z^{Ln}>1 extensions, at least one of which is nonzero. Thus the output meets the promised-yes restriction.

For marked-value counting choose any original vertex u and a final vertex whose label is forced to be f(u) in every extension. Such a vertex exists: track the identity u in its own group and choose any final module port whose corresponding neighbor identity is u; module ports always equal the reconstructed neighbor's label. Equivalently a coordinate-copy vertex in the cube module works. Mark it to be +1. The zero source contributes nothing; mixed-support source labelings still have the same extension weights (either all their extensions satisfy the mark or none), hence contribute multiples of 2^L. Full-support source labelings come in sign pairs; exactly half satisfy f(u)=+1. Dividing modulo 2^L by W_F^{Ln} recovers that half, and doubling gives N_full. Membership in #P for all the stated counts follows from direct witness checking.

## 5. Evidence and limits

The exact checker verifies the graph, rational-kernel rank, all 19 legal boundary fibers, all three symmetrized products, and coordinate-identity tracking through three simultaneous cube expansions of the cube. It ran successfully locally on 2026-11-30. The Lean file proves the auxiliary count and the mixed-neighborhood cardinality facts with only standard axioms. The proof of the arbitrary-size graph transformation and modular extraction is mathematical.

The 32-vertex graph was discovered by a seeded random search over cubic bipartite planar graphs; the search is not part of the proof and no exhaustive or minimality claim is made. The arithmetic isolation works because of multiplicities; it is **not** a decision reduction for nonzero BDF existence. In fact zero-boundary modes in this gadget make the transformed graph a yes-instance. The NP-hardness of ordinary nonzero BDF existence on Barnette graphs remains a separate proof obligation. Counting PMC/full-support BDF on Barnette graphs was established in the previous companion; this theorem strengthens ordinary ternary counting to the same 3-connected class. Novelty is provisional, pending independent review; no increment to the original open-question count.
