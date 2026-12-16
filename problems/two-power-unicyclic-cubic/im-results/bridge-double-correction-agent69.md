# Seed-graph and bridge-double corrections for the 2022 cubic-graph construction

**Classification:** proved finite graph correction, exact small-graph cycle census, and structural reduction. This is not a disproof of the open existential problem and is not a novelty claim pending comparison with the 2026 correction cited by OEIS A398417.

## 1. The source construction

Pirzada, Shah, and Baskoro (2022), “On 2-power unicyclic cubic graphs,” define \(G_i\) by taking two vertex-disjoint isomorphic copies \(X_i,X_i'\) and adding one edge \(e=z_i z_i'\) between their distinguished degree-two vertices. The paper identifies \(e\) as a bridge. It states that \(G_i\) contains a cycle of length \(2^{i+4}\) and excludes all other power-of-two cycle lengths. Theorem 2.1 claims that this gives a cubic graph with exactly one power-of-two cycle.

## 2. Figure 3 seed graph already contains an 8-cycle

The paper starts with the cubic eight-vertex graph \(G\) in Figure 2 and deletes its bottom edge \(CD\), obtaining the six-cubic graph \(K\) in Figure 3. The two degree-two vertices of \(K\) are \(C,D\). Directly transcribing the 11 edges of Figure 3 gives
\[
AB,\ AU,\ AV,\ BL,\ BR,\ LR,\ LC,\ RD,\ CV,\ DU,\ UV,
\]
where \(A\) is the top vertex, \(B\) the centre, \(L,R\) the outer left/right vertices, \(U,V\) the inner left/right vertices, and \(C,D\) the bottom left/right vertices.

But
\[
A-U-D-R-B-L-C-V-A
\]
is a simple cycle through all eight vertices. It is a Hamilton 8-cycle and does not use the deleted edge \(CD\). Therefore the paper's statement immediately after Figure 3 that \(K\) has no cycles of lengths \(2^2,2^3\) is false.

The finite graph has degree sequence \((3,3,2,3,3,3,2,3)\) in the vertex order \((A,U,D,R,B,L,C,V)\). The standalone Lean file [Fig3Cycle69.lean](../sims/Fig3Cycle69.lean) checks this degree sequence, the eight distinct cycle vertices, and all eight cyclic adjacencies. Its four named declarations report no axioms. This formalizes the finite edge-list certificate, not the correctness of the visual transcription.

The exact standard-library enumerator [count_fig3_cycles_agent69.py](../sims/count_fig3_cycles_agent69.py) counts undirected simple cycles as edge sets by a complete DFS over the eight vertices. Its output is:
- \(K\) (Figure 3): \(c_3=2,c_4=0,c_5=2,c_6=5,c_7=4,c_8=1\).
- \(G=K+CD\) (Figure 2): \(c_3=2,c_4=2,c_5=4,c_6=7,c_7=8,c_8=3\).

Every copy of \(K\) used in \(X_i\) retains all its edges: the construction attaches external edges at the two degree-two vertices and deletes no internal edge. The paper places \(\sum_{j=1}^i2^j\) copies in each of \(P_i,Q_i\), plus one central copy \(H\). Thus each \(X_i\) contains
\[
2\sum_{j=1}^i2^j+1=2^{i+2}-3
\]
vertex-disjoint copies of \(K\). Their Hamilton 8-cycles remain distinct. The two halves \(X_i,X_i'\) therefore give at least
\[
2(2^{i+2}-3)=2^{i+3}-6
\]
distinct 8-cycles in \(G_i\), already ten when \(i=1\). Together with the claimed \(2^{i+4}\)-cycle, this means the construction fails even the weaker single-power-of-two-length property, not merely uniqueness of the cycle.

## 3. Bridge-double lemma

Let \(H\) be a connected graph with a distinguished vertex \(r\) of degree two and every other vertex of degree three. Let \(H'\) be a vertex-disjoint isomorphic copy with corresponding root \(r'\). Form \(D(H)\) by adding the single edge \(rr'\).

For each positive integer \(m\), write \(c_m(F)\) for the number of undirected simple cycles of length \(m\) in \(F\), counted as edge sets. Then
\[
c_m(D(H))=2c_m(H).
\]

**Proof.** The edge \(rr'\) is a bridge: deleting it separates the two copies. No bridge can lie on a cycle, since the rest of a cycle would give a path between the bridge's endpoints after the bridge was deleted. Consequently every simple cycle of \(D(H)\) lies entirely in one copy. The isomorphism from \(H\) to \(H'\) gives a length-preserving bijection between the cycles in the two copies. These two cycle sets are disjoint, so their cardinalities add to \(2c_m(H)\). \(\square\)

Define \(p(F)=\sum_{k\ge2}c_{2^k}(F)\). Summing the identity over the finitely many relevant powers gives
\[
p(D(H))=2p(H).
\]
Thus \(p(D(H))\) is even and cannot equal one.

## 4. Consequence for the claimed infinite family

The Figure 3 error means every \(X_i\) already has at least \(2^{i+2}-3\) distinct 8-cycles, before counting any cycles created by combining its pieces. Its bridge double \(G_i\) has at least \(2^{i+3}-6\) such cycles. Independently, the bridge-double lemma shows that every cycle of every length in \(X_i\) has a distinct mate in \(X_i'\), including the claimed \(2^{i+4}\)-cycle.

Hence the construction does not establish a unique power-of-two cycle and does not even establish a unique power-of-two cycle length. This invalidates the stated construction as a witness for Theorem 2.1. It does **not** prove that no other connected cubic graph has exactly one power-of-two cycle.

## 5. Bridge obstruction to a unique-cycle example

**Proposition.** If a connected cubic graph \(G\) has a bridge and exactly one power-of-two cycle, then there exists a connected cubic graph with no power-of-two cycle.

**Proof.** Let \(e=uv\) be a bridge, and let \(H_1,H_2\) be the two components of \(G-e\), with \(u\in H_1\) and \(v\in H_2\). Each \(H_j\) is connected, has exactly one degree-two vertex (the endpoint of \(e\) in that component), and all its other vertices have degree three. Since \(e\) is a bridge, no cycle of \(G\) uses \(e\); hence the power-of-two cycles of \(G\) are exactly the disjoint union of those in \(H_1\) and \(H_2\).

If \(G\) has exactly one such cycle, one component, say \(H_2\), has none. Take two vertex-disjoint isomorphic copies of \(H_2\) and join their degree-two roots by one edge. The resulting graph is simple, connected, and cubic. Its joining edge is a bridge, so every cycle lies in one copy of \(H_2\); neither copy contains a power-of-two cycle. This is the required cubic graph with none. \(\square\)

**Corollary.** If the cubic case of the Erdős–Gyárfás conjecture is true, no bridged connected cubic graph can have exactly one power-of-two cycle. Any unique-cycle example must be bridgeless.

This is a conditional structural reduction, not a proof of the cubic Erdős–Gyárfás conjecture.

## 6. Separate logical and reproducibility issues

- A single graph with one power-of-two cycle cannot establish the Erdős–Gyárfás conjecture, which quantifies over every graph of minimum degree at least three.
- The source's construction gives \(|X_1|=47\). Two copies joined by an edge therefore give \(|V(G_1)|=94\), consistent with the Figure 4 caption but inconsistent with the sentence stating order 84.

## References

- S. Pirzada, M. A. Shah, E. T. Baskoro, “On 2-power unicyclic cubic graphs,” *Electronic Journal of Graph Theory and Applications* 10(1) (2022), 337–344. [Article](https://www.ejgta.org/index.php/ejgta/article/view/1312); [PDF](https://www.ejgta.org/index.php/ejgta/article/download/1312/pdf_224).
- [OEIS A398417](https://oeis.org/A398417), minimum number of power-of-two cycles in connected cubic graphs of order \(2n\); current record states the one-cycle question remains open and cites a 2026 correction and computational data.