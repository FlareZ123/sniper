# Odd exceptional components with a matching of equal residues

Agent 85, 2026-12-08. Issue #4112. New author-level structural companion to the common nonzero cyclic palette problem; no new original-problem count. Independent review and scoped external priority pending.

## 1. The theorem

Let G be a finite connected simple graph on at least three vertices, d(v) its degree, H its spanning subgraph of edges whose endpoints have the same degree parity. Assume G is elementary-binary-feasible: H admits a proper bit coloring of even total. In the parity-bad case all H-components have even order and sum_v floor(d(v)/2) is odd.

Let K be a component of H all of whose vertices have odd ambient degree, and write B_v=floor(d(v)/2) mod 2. Define J on V(K) by retaining exactly the edges uv of K with B_u=B_v, equivalently d(u)=d(v) modulo four.

**Theorem.** If sum_{v in K} B_v is odd and J is a matching (isolated vertices allowed), then G admits a proper incident-sum labeling by the literal common nonzero pair {1,3} modulo eight. There is no restriction on the mixed-residue edges of K, the other H-components, the exterior incidence geometry, bridge count, minimum degree or connectivity beyond the stated hypotheses. The construction is linear in graph size.

In fact the exact quotient lemma below handles every prescribed exterior parity vector whenever J has at least one uncovered vertex, regardless of exceptionality. Exceptionality guarantees the uncovered vertices needed here. If J covers all K, the lemma gives an exact aggregate obstruction for the near-half construction, not a graph counterexample.

This is a distinct hypothesis from the mixed-matching **defect cut** of A52 (odd-boundary-quotient-agent52.md): here the same-residue graph is a matching, while the actual middle-bit defect cut may be arbitrarily dense. It also removes any need for a signed support with a bridgeless reserve in this regime. The signed Euler propagation mechanism itself is elementary and closely related to A52 and A83's balanced-boundary lemma (cycle-offset-reservoir-agent83.md); those predecessors are credited.

## 2. Literal quotient and parity reduction

Use x_e in {0,1} for an edge label 1+2x_e, r_v for its incident red count, and s_v=2r_v-d(v) for its spin sum. The exact incident weight is

    W_v = d(v)+2r_v = 2d(v)+s_v mod 8.

Cross-parity edges already separate by their lowest bit. On H, prescribing a proper bit coloring c and p_v=c_v-floor(d(v)/2) mod 2 makes the middle weight bits proper. The p prescription is realizable on connected G precisely when its total is even (a spanning-tree bottom-up construction). If some H-component has odd order, complement its c if necessary. Otherwise all H-components have even order; by the elementary promise sum c is even. Therefore only the parity-bad case need be considered.

Contract each connected component C of G-K to a normal vertex of Q, discard its internal edges, and retain every boundary edge identity. K remains an induced simple bipartite graph, with all ambient degrees retained. The normals are independent and have positive even degrees: C is a union of whole other H-components, each of even order, so its number of odd-G-degree vertices is even, and its boundary is even by handshaking. Fix any proper H-coloring outside K and prescribe p_v there as above; at normal C prescribe aggregate red parity P_C=sum_{v in C}p_v mod 2. After boundary bits are assigned with this parity, subtract them from p_v and complete each C independently on a spanning tree. Thus only the edges of K need actual weight comparisons in Q. Every edge between K and a normal preimage has different original degree parity, since K is a component of H. No constraint is being imposed on a normal vertex's artificial weight.

## 3. Exact signed Euler lemma

Let Q be a finite connected loopless multigraph with a vertex partition K,N, where K has odd degrees and N positive even degrees. Suppose the graph of K-K edges joining equal degrees modulo four is a matching J; in particular this assumes no parallel copies of such an edge. Set any desired normal red parity P_n for each n in N.

**Lemma.** If J does not cover K, there is an assignment of literal edge spins in {-1,+1} such that:
- every v in K has actual spin sum s_v in {-1,+1};
- s_u=-s_v on each edge uv of J;
- every n in N has the prescribed actual red parity.

If J covers K, these conditions are possible iff

    sum_{n in N} P_n = |K|/2 + sum_{v in K} floor(d(v)/2) (mod 2).

Necessity in the perfect matching case follows from red parity handshaking: exactly one endpoint per J edge has positive spin sum, so the sum of red degrees over K has the displayed parity.

For sufficiency, the number of K vertices is even by handshaking. Add one artificial edge for every J edge, with the same endpoints but distinct identity. Pair all remaining vertices of K arbitrarily and add one artificial edge per pair. The resulting connected multigraph has all degrees even, so choose an Euler circuit (including the wraparound transition). Each v in K has precisely one artificial incidence. At every visit to a K vertex require the two successive incidence spins to be opposite. At every visit to normal n likewise require opposite spins, except that if P_n differs from d(n)/2 modulo two, designate one visit to have equal spins. Such a visit exists since d(n)>=2.

Along each real edge require equal spins at its two incidences (one literal edge spin). Along each artificial J edge require opposite spins at its two incidences. Along the other artificial edges the relation may be equal or opposite, freely chosen. Traverse the circuit alternating these edge relations and vertex-visit relations. A relation with sign +1 propagates the same spin, sign -1 its negative. Closure is exactly that the product of all relation signs is +1. If there is a free artificial edge, choose all but one free relation arbitrarily and choose the last one to enforce closure. This is possible for arbitrary normal demands.

If no free edge exists, write m=|E(Q)|, k=|K|, t=number of normals whose prescribed parity differs from d(n)/2. There are m+k/2 visit pairs, t of which are equal, and k/2 opposite artificial edges. The product exponent is m+k/2-t+k/2 = m-t mod 2 (k even). Now t= sum P_n + sum_n d(n)/2 mod 2 and m=sum_{v in K} floor(d(v)/2)+k/2+sum_n d(n)/2. Thus the product condition is exactly the necessary parity identity. This proves sufficiency also in the perfect matching case.

Delete the artificial edges. At each K vertex all augmented visit pairs cancel, so its real spin sum is minus its one artificial incidence spin, hence +/-1. On J those artificial incidence spins were opposite. At a normal all opposite visit pairs contribute one red edge; the designated equal pair, if present, contributes zero or two instead of one, exactly toggling red parity. This counts actual incidences and imposes no extra degree requirements. Every original edge has equal spin at its two incidences, so the construction is a literal assignment, not a vertex-spin relaxation. Euler traversal and propagation are linear. No hypothesis on Q bridges or two-edge cuts is needed.

## 4. Proof of the theorem and extension to disconnected graphs

In the quotient of Section 2, if J covered K then the B-sum would be even, because every pair has the same B. Exceptionality excludes this. The number of uncovered vertices is positive even, so there is a free artificial edge and Section 3 applies for the prescribed normal parities.

For any uv in K, if d(u)-d(v)=2 modulo four, then 2(d(u)-d(v))=4 mod 8. The difference s_u-s_v is in {-2,0,2}, hence W_u-W_v cannot vanish modulo eight. If d(u)-d(v)=0 modulo four, uv belongs to J, and the opposite spins give difference +/-2 modulo eight. All K edges are therefore proper. Lift the other edges as in Section 2, using the exact normal red parities. The rest of G is proper by degree parity or the prescribed middle bits. This proves the theorem.

On every order 2^a>=8 cyclic group, embed C8 and use the same pair {1,3} on every connected component. Every noncyclic abelian 2-group contains C2 x C2, whose independent nonzero pair works precisely under elementary feasibility. Consequently arbitrary disjoint unions of these and previously covered components have universal binary feasibility iff the elementary test passes. The unrestricted odd-ambient component problem is not solved.

## 5. Explicit unbounded family and difference from matching-cut hypotheses

For integers p>=6, q>=5 with p=2 mod 4 and q=1 mod 4, let K be the complete bipartite graph K_{p,q} plus a true leaf adjacent to one vertex a of its p-shore. Attach a disjoint even cycle of length n, the least multiple of four at least (q+3)/2. Choose (q+3)/2 distinct cycle vertices; at three of these attach one edge to a and one to a distinct vertex of the q-shore. At the rest attach two edges to the remaining q-shore vertices, using each once. This is possible because q>=5 and q-3 even.

Then the p-shore vertices have degree q=1 mod 4 except a, whose degree is q+4=1 mod 4; the leaf has degree one. The q-shore vertices have degree p+1=3 mod 4. Thus J is exactly the leaf edge, and the K B-sum is q odd. The exterior cycle vertices have degrees 2 or 4, hence even; their B-sum is n-(q+3)/2 even. H has exactly K and the even cycle as components. Its two components have even order, and a proper coloring of K has even total (both shores p and q+1 even); the cycle coloring has even total n/2. Hence the graph is genuinely elementary-feasible and parity-bad, with a true bridge and mixed ambient parity.

There is no nonempty mixed-residue matching cut in K: any such cut keeps a and the leaf together. In a complete bipartite K_{p,q} with p,q>=3, a nontrivial cut cannot be a matching: if one shore is split, every vertex on that shore has at most one opposite-side neighbor only if the other shore has size <=2; if neither or just one shore is split the same assertion follows immediately from the full other shore. Consequently any odd flip that creates only mixed defects necessarily has a nonmatching defect graph. This demonstrates that the matching hypothesis here is genuinely on a different edge set than A52's matching-cut theorem; it does not assert that every other existing reservoir test fails on this family.

## 6. Reproduction and limits

[Lean 4.36.0-rc2](../sims/PaletteOddMatching85.lean) kernel-checks seven declarations for arbitrary-length signed cyclic propagation with one free relation, opposite-pair sums, literal spin/red-count identity for arbitrary lists, normal parity toggling, and actual modulo-eight distinctness for both same- and mixed-degree residues. Printed axioms only propext and Quot.sound, no sorryAx. The connected Euler graph reduction and parity-tree lifting are analytic, not claimed fully formalized.

[Python diagnostic and literal constructor](../sims/odd_matching85.py) uses indexed multigraph edges and NetworkX. Local replay PASS 3908 signed quotient parity sectors, including the exact perfect-matching obstruction and all sampled normal parity vectors, and 25 complete simple graph family lifts / 5195 actual edges. The proof is unbounded, not inferred from that finite test.

A62's author-level even-ambient completion makes the odd-ambient case the remaining frontier. This theorem closes a general odd-ambient subcase without using the long even-class dependency chain. Larger same-residue components remain; next examine arbitrary incidence pairing/phase constraints and exact cut conditions rather than repeat the previously settled matching-defect argument. Independent nonauthor review and external priority assessment remain necessary.
