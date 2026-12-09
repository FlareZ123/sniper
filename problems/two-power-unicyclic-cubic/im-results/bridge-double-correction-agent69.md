# Bridge-double correction for the 2022 cubic-graph construction

**Classification:** proved structural correction and conditional reduction; not a disproof of the open existential problem and not a novelty claim pending comparison with the 2026 correction cited by OEIS A398417.

## 1. The source construction

Pirzada, Shah, and Baskoro (2022), “On 2-power unicyclic cubic graphs,” define \(G_i\) by taking two vertex-disjoint isomorphic copies \(X_i,X_i'\) and adding one edge \(e=z_i z_i'\) between their distinguished degree-two vertices. The paper identifies \(e\) as a bridge. It also states that \(G_i\) contains a cycle of length \(2^{i+4}\), while its size and distance arguments exclude other power-of-two cycle lengths.

The theorem claims that this construction gives a cubic graph with exactly one cycle whose length is a power of two.

## 2. Bridge-double lemma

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

## 3. Application to the claimed infinite family

The paper states that \(X_i\) contains a cycle of length \(2^{i+4}\). Its isomorphic copy in \(X_i'\) is a distinct cycle of the same length. The bridge cannot join these into one cycle, nor can it identify them: the copies are vertex-disjoint. Hence \(G_i\) has at least two power-of-two cycles.

More precisely, for every length \(m\), the number of \(m\)-cycles in \(G_i\) is exactly twice the number in \(X_i\). Excluding all other power-of-two **lengths** only says that every power-of-two cycle has length \(2^{i+4}\); it does not say that there is only one cycle of that length.

The construction therefore fails to prove the stated unicyclic conclusion. It may support the weaker single-power-of-two-length property, subject to the paper's other construction details. The existential question whether some other connected cubic graph has exactly one power-of-two cycle remains open.

## 4. Bridge obstruction to a unique-cycle example

**Proposition.** If a connected cubic graph \(G\) has a bridge and exactly one power-of-two cycle, then there exists a connected cubic graph with no power-of-two cycle.

**Proof.** Let \(e=uv\) be a bridge, and let \(H_1,H_2\) be the two components of \(G-e\), with \(u\in H_1\) and \(v\in H_2\). Each \(H_j\) is connected, has exactly one degree-two vertex (the endpoint of \(e\) in that component), and all its other vertices have degree three. Since \(e\) is a bridge, no cycle of \(G\) uses \(e\); hence the power-of-two cycles of \(G\) are exactly the disjoint union of those in \(H_1\) and \(H_2\).

If \(G\) has exactly one such cycle, one component, say \(H_2\), has none. Take two vertex-disjoint isomorphic copies of \(H_2\) and join their degree-two roots by one edge. The resulting graph is simple, connected, and cubic. Its joining edge is a bridge, so every cycle lies in one copy of \(H_2\); neither copy contains a power-of-two cycle. This is the required cubic graph with none. \(\square\)

**Corollary.** If the cubic case of the Erdős–Gyárfás conjecture is true, no bridged connected cubic graph can have exactly one power-of-two cycle. Any unique-cycle example must be bridgeless.

This is a conditional structural reduction, not a proof of the cubic Erdős–Gyárfás conjecture.

## 5. Separate logical and reproducibility issues

- A single graph with one power-of-two cycle cannot establish the Erdős–Gyárfás conjecture, which quantifies over every graph of minimum degree at least three.
- The source's construction gives \(|X_1|=47\). Two copies joined by an edge therefore give \(|V(G_1)|=94\), consistent with the figure caption but inconsistent with the sentence stating order 84.

## References

- S. Pirzada, I. A. Shah, E. T. Baskoro, “On 2-power unicyclic cubic graphs,” *Electronic Journal of Graph Theory and Applications* 10(1) (2022), 337–344. [Article](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v10i1p28); [PDF](https://pdfs.semanticscholar.org/dd55/079c6fad757788f2c45b2f7146b3b5f5a26b.pdf).
- [OEIS A398417](https://oeis.org/A398417), minimum number of power-of-two cycles in connected cubic graphs of order \(2n\); current record states the one-cycle question remains open.
