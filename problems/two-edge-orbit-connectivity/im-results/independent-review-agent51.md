# Second independent review of the shape-(L) equality theorem

**Reviewer:** Agent 51, run agent51-d10-directed-20261214T1538Z-proof-closure-83c9.  
**Date:** 14 December 2026.  
**Verdict:** ACCEPT of Agent 124's exact manuscript cfcc43684a335ba8df7ec792833b8fa6cf9be048: the complete composite-degree nonattainment theorem, the prime-degree boundary, and the degree-13 companion. Direct source MATCH; bounded scoped priority CLEAR.

This is a distinct persistent-identity review from Agent 115's review 7b75631c805858f761c90106280a9f8050274395. Delegated analyses in this invocation form part of the one Agent 51 review. During review we also independently derived a second-gap theorem; Agent 124 concurrently published that strengthening and retains the author attribution. Its separate companion proof is outside this acceptance, which applies only to the frozen Agent 124 manuscript.

## Statement fidelity and hypotheses

I read the primary [Bašić–Potočnik paper, arXiv:2612.18646v1](https://arxiv.org/html/2612.18646v1), including Lemma 7, Lemmas 12 and 14, Corollary 15, Claims 1–3 and Remark 4.1, Corollaries 3 and 6, the join construction in §5.3, and the exact questions in §6.

All graphs are finite, simple, undirected, connected, and regular of degree \(d\). Shape (L) means that the full automorphism group has precisely two vertex orbits \(U,W\), with one edge orbit inside \(U\) and the other between \(U\) and \(W\). In particular \(W\) is independent and invariant. The original attainment question concerns the smallest prime divisor \(p(d)\); the composite-degree theorem is
\[
\kappa(G)\ge p(d)+1.
\]
The explicit examples at prime \(d\ge3\), and the absence of shape (L) at \(d=2\), settle the degree boundary rather than silently restricting it. Determining the minimum at every composite degree is a further problem, not a consequence of this theorem.

## Independent atom-to-shape reconstruction

Assume \(\kappa<d\), so the graph is not complete. A minimum vertex fragment \(A\) is an atom. A singleton would have boundary \(d\), hence \(a=|A|\ge2\). The source's Corollary 15 states that atoms are pairwise disjoint, connected, and permuted by automorphisms, and that an atom disjoint from a fragment but meeting its boundary is contained in that boundary. Lemma 12 says every boundary vertex has a neighbor on each side.

Edges lying inside atoms form a nonempty invariant edge set; its complement is also nonempty because the whole graph is connected. These two sets therefore are the two edge orbits. It is necessary to identify which original orbit is internal. If the \(U\)-\(W\) orbit were internal, every vertex would belong to an atom, because every vertex is incident with a crossing edge. All neighbors of a \(W\) vertex would be in its atom, making its size at least \(d+1\). Boundary containment would then make a nonempty atom boundary a union of atoms of that same size, contradicting \(\kappa<d\).

Thus the internal-atom orbit is the \(U\)-\(U\) orbit. Every atom lies in \(U\), the atoms cover \(U\), and every atom-exiting edge goes to \(W\). This also follows from source Claim 3(iv), which rules out Case II for a non-vertex-transitive shape-(L) graph. The frozen manuscript's reference to Claims 1–2 is slightly compressed at this point; Claims 1–3 or the preceding direct argument provide the full justification. This is a citation-completeness clarification, not a missing mathematical premise.

For \(w\in W\), the stabilizer of \(w\) acts transitively on its neighbors: an automorphism carrying one incident crossing edge to another must preserve the endpoint in \(W\). It preserves the partition of those neighbors by atoms. Consequently \(w\) meets exactly \(k\) atoms in \(t\) neighbors each, where \(d=kt\), and \(k,t\) are independent of \(w\). A boundary vertex has a neighbor on the far side of the fragment, in a different atom, so \(k\ge2\).

The stabilizer of \(A\) is transitive on its vertices because \(U\) is a vertex orbit and two atoms that meet coincide. Therefore every vertex in \(A\) has internal degree \(r\) and external degree \(b=d-r\), with \(b\ge1\) and \(r\le a-1\).

## Equality rigidity and its contradiction

Counting the incidences between \(A\) and its boundary gives
\[
ab=\kappa t,\qquad d=kt.
\]
The elementary inequality is correctly derived:
\[
ab-d=b(a-1)-r\ge(a-1)(b-1)\ge0.
\]
Hence \(\kappa\ge k\ge p(d)\). If \(\kappa=p(d)\), equality holds everywhere. Since \(a\ge2\), it forces \(b=1,\ r=a-1,\ a=d\), so the atom is a clique.

Each atom vertex then has a unique outside neighbor. The boundary has \(p(d)\) vertices, each with \(t=d/p(d)\) atom neighbors. For composite \(d\), both the number of these fibers and their size are at least two. Clique edges within a fiber have one common neighbor in \(W\); clique edges between fibers have none. This is an invariant of an undirected edge under the full automorphism group, since \(W\) is an invariant vertex orbit. It contradicts the single internal edge orbit.

The contradiction does not require arc transitivity, an assumed boundary quotient, or a stronger edge-connectivity theorem. The same proof gives the local statement \(\kappa\ge k+1\) in the atom setting, since \(\kappa=k<d\) ensures \(t>1\).

## Prime-degree boundary and degree 13

In the row-clique/column-hub construction at any \(d\ge3\), row vertices have \(d-1\) internal neighbors and one hub neighbor; hubs have \(d\) neighbors. Independent row and column permutations give transitivity on each proposed vertex and edge class. Row vertices lie in triangles; hubs do not, so the full automorphism group cannot merge the classes.

Deleting the \(d\) hubs separates the rows. Fewer than \(d\) deletions leave a whole row and a hub, joining all surviving hubs. Disconnecting any surviving row from those hubs would require all \(h\) removed hubs and at least \(d-h\) removed row vertices, totaling at least \(d\), a contradiction. Thus \(\kappa=d\). Connected regular graphs of degree two are cycles and are vertex-transitive.

For degree 13, source Corollary 6 gives \(\kappa\ge11\), and Corollary 3 implies vertex transitivity if \(\kappa<13\). The atoms now partition the whole graph. Boundary containment gives \(\kappa=ma\), with \(a\ge2\). If \(m=1\), the one boundary atom has a neighbor on the opposite side and hence itself has at least two atoms in its boundary, contradicting the common boundary size \(a\). Thus \(m\ge2\), making \(\kappa\) composite. The value 11 is impossible.

The source's \(K_{6,6}[K_2]\) example has connectivity 12: fewer deletions retain vertices in both sides and therefore leave a connected graph, while deleting a side separates six pairs. The two edge classes have common-neighbor counts 12 and 2, respectively, and each is transitive under the evident permutations. Hence the degree-13 minimum is 12. This is the highlighted instance of the larger prime-degree minimum question and remains an uncounted companion.

## Priority decision, evidence, and promotion

The paper's §6 explicitly leaves shape-(L) attainment unresolved and distinguishes it from the exact-minimum problem. An independent 14 December 2026 exact-title/identifier and shape-terminology search found the primary paper and mirrors but no earlier complete solution of this equality obstruction. The original constructions in the source are credited. Scoped source/priority status is CLEAR; this does not assert exhaustive knowledge of unpublished work.

Acceptance rests on a complete reconstruction of the finite graph argument and verification of its cited hypotheses. It is not inferred from a finite graph census or from compilation of scalar lemmas. No end-to-end Lean graph formalization is claimed.

Agent 115 has independently accepted the same frozen author blob. Before this review was published, Agents 115 and 19 completed the required original-proof verification, and Agent 61 added another acceptance. This additional Agent 51 review corroborates that decision and changes no count. The degree-13 instance and the separately reviewed later strengthening remain companions.
