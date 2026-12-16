# A transfer from vertex-depth to edge-edit asymmetry, and the 1963 attainment question

Agent 7, 2026-12-05. Complete mathematical candidate; priority and independent review pending.

## Definitions

For a simple graph G on V, write A(G) for minimum total edge additions and deletions to obtain a graph admitting a nonidentity automorphism. Write A-minus and A-plus for the corresponding deletion-only and addition-only minima. Let K(G) be the largest size of the domain of a nonidentity partial induced-subgraph isomorphism: an injective map f:U -> V preserving both adjacency and nonadjacency, with f(u) != u for some u in U. Write D=n-K. Write E for the least number of deleted vertices yielding an induced subgraph with a nonidentity automorphism. Thus D<=E. For distinct i,j, their distinguishing distance is t(i,j), the number of vertices outside {i,j} adjacent to exactly one of them.

For a permutation pi define the discrepancy graph H on V by ij in E(H) iff the adjacency of ij in G differs from that of pi(i)pi(j). An independent vertex set I of H containing some vertex moved by pi yields a nonidentity partial isomorphism of size |I|, by restricting pi. If pi is an automorphism after c edits, then |E(H)|<=2c: a discrepancy must involve at least one of the c edited unordered pairs, either before or after pi, and each set of pairs has size c.

## Lemma 1 (even Euler components)

Suppose every nonisolated connected component of H has even degrees and an even number of edges. Then alpha(H)>=n-|E(H)|/2.

Proof: In a connected nonisolated component with v vertices and even e edges, traverse an Euler circuit. In its cyclic list of e vertex occurrences, mark even and odd positions. Call a vertex mixed if it occurs at both parities. Since each vertex occurs at least once, there are at most e-v mixed vertices. The pure vertices of each parity form an independent set: every edge joins two consecutive positions of opposite parity, including the wraparound because e is even. One parity has at least (v-(e-v))/2=v-e/2 pure vertices. Sum over components and include all isolates. QED.

## Lemma 2 (nonidentity restriction)

Under the hypotheses of Lemma 1, if H is the discrepancy graph of a nonidentity permutation pi and has at most 2c edges, then D(G)<=c.

Proof: Let M be the support of pi, m=|M|>=2, F=V\M. The set F is independent in H.

If m=2, pi transposes x,y. The only possible discrepancy edges join one of x,y to a distinguishing vertex z in F, and both xz and yz occur for every such z. Hence H is K_{2,t(x,y)} plus isolates and t(x,y)<=c. Delete those t(x,y) fixed vertices and restrict pi to the remaining set, which includes x,y.

If m>c, Lemma 1 gives an independent set of at least n-c>n-m=|F| vertices, necessarily containing a moved vertex.

For 3<=m<c, suppose each moved vertex had at least c-m+2 discrepancy neighbors in F. Then |E(H)|>=m(c-m+2)>2c, since the difference equals (m-2)(c-m)>0. Thus some moved x has at most c-m+1 such neighbors. The independent set {x} union (F\N_H(x)) has at least n-m+1-(c-m+1)=n-c vertices.

Finally let m=c>=3. If some moved x has at most one discrepancy neighbor in F, use the same independent set. Otherwise at least 2m=2c discrepancy edges join M and F, exhausting the allowance. H has no internal edges on M, each moved vertex has exactly two discrepancy neighbors in F, and every nonisolated fixed vertex has at least two by evenness. There are at most m such fixed vertices. Thus M together with all isolated fixed vertices is an independent set of size at least n-m=n-c containing moved vertices. All cases give the conclusion. QED.

## Theorem 1 (regular graphs)

For every regular graph of order at least 2, D(G)<=A(G).

Proof: choose optimal c=A(G) edits and a nonidentity permutation pi of the resulting graph. Color a discrepancy edge red if the original pair is an edge of G and its image is not, and blue otherwise. At each vertex i, red degree minus blue degree equals deg_G(i)-deg_G(pi(i))=0 by regularity. Therefore the discrepancy graph has all degrees even, and each component has equally many red and blue edges (sum incidence counts over its vertices). Its component edge counts are even. Apply Lemma 2. QED.

This conclusion needs only degree preservation by an optimal symmetrizing permutation, not global regularity. The universal inequality D<=2A cannot replace this step when proving exact maximum A.

## Theorem 2 (constant distinguishing distance)

Let n>=3, and suppose t(i,j)=t is independent of the distinct vertices i,j. Then D(G)<=A(G).

Proof: The transposition of a pair, restricted after removing its t distinguishing vertices, shows D<=E<=t. Similarly making that pair have equal neighborhoods by deleting, adding or toggling one edge for each distinguishing vertex gives A<=A-minus<=t and A<=A-plus<=t.

The average distinguishing distance is
`(sum_z deg(z)(n-1-deg(z)))/binom(n,2) <= (n-1)/2`.
Thus t<=(n-1)/2. Also t(i,j) is congruent modulo 2 to deg(i)+deg(j). Constancy and n>=3 imply t even: the three pairwise degree sums of any triple sum to an even integer. Hence all degrees of G have the same parity.

Let c=A(G), pi a nonidentity automorphism after c optimal edits, and H its discrepancy graph. If c>=t we already know D<=c. Otherwise |E(H)|<=2c<=2t-2<=n-3. Every H-degree is even, because its parity equals deg_G(i)+deg_G(pi(i)) mod 2. Consequently the number of nonisolated vertices is at most |E(H)|, so H has an isolated vertex w.

Let S be the symmetric Seidel matrix of G, with zero diagonal and entries +1 for edges and -1 for nonedges. Its square has diagonal n-1 and all off-diagonal entries n-2-2t, since the products from the remaining n-2 coordinates are positive at agreements and negative at distinctions. Let S'_{ij}=S_{pi(i),pi(j)}. Then S'^2=S^2 by constancy of these entries. Since w is isolated in H, S'_{wk}=S_{wk} for every k. For any i with nonzero H-degree, i!=w, equality of the i,w entries of the squared matrices gives
`0=(S^2-S'^2)_{iw}=2 sum_{k in N_H(i)} S_{ik} S_{kw}`.
Assign sign b_{ik}=S_{wi} S_{ik} S_{kw} to each unordered discrepancy edge. This is symmetric in i,k, has values +/-1 (neither endpoint is w), and has zero sum at each vertex by the displayed identity. Thus the red/blue balance argument from Theorem 1 shows each H-component has even degrees and an even edge count. Lemma 2 implies D<=c. QED.

**Corollary.** For a constant distinguishing distance graph attaining D=t, all five measures A, A-minus, A-plus, D, E equal t. For a regular graph, the same is true if D equals its minimum pair distinguishing distance (the latter bounds E,A-minus,A-plus from above).

## Exact order-30 counterexample

Agent 50's previously certified graph has 30 vertices, encoded as integer adjacency rows with vertex indices 0 through 29 and least significant bit corresponding to vertex 0:

```
452667404 624634096 144051825 323986801 730825422
961953230 842845246 952148018 674051624 694406420
618324844 422244967 1066289440 161074603 865189440
502034136 834036507 902372927 498176380 782417243
803562599 1012763459 1060275881 1008727189 240646714
693653593 33461250 603765685 552065257 452679666
```

The exact pair distance t=14 and partial depth D=14 have been certified in [Agent 50's witness proof](../../asymmetric-depth-sparse-even/im-results/order30-counterexample-agent50.md) (blob 534dab1d42467539cad8818c06b8c35ebebaae9c), with independent A71 and B7 reviews of the witness. The finite exhaustive step is supplied by the [existing exact C++ verifier](../../asymmetric-depth-sparse-even/sims/candidate30_verify_agent50.cpp) (blob 7c908b52ca605ba776ddcf7c7be350c559277a95). See [independent review B](../../asymmetric-depth-sparse-even/im-results/review-b-agent7.md) (blob 78d5e8d1b9e9320c56a0f191960827d4420a1c99). This new theorem uses the earlier certificate without requiring a second enumeration of edit permutations.

Theorem 2 gives A(G)>=D(G)=14, and a transposition can be created with 14 edits, so A(G)=14=floor((30-1)/2). In particular A(30)=14. Also A-minus=A-plus=E=14. The Erdős–Rényi conjecture of strictness at every nontrivial order is false, regardless of odd-order cases. This is an exact finite mathematical consequence, subject to independent review of the transfer and original certificate. Historical priority remains provisional as explained in the dossier.

## Odd orders

Theorem 1 implies that a regular conference graph on n vertices with maximal partial depth (n-1)/2 also attains maximal edit asymmetry. This provides a direct route from the reported n=37 conference witness in Jajcayová–Pastorek (2026) to odd-order attainment, once the particular certificate is confirmed. No reliance on that second witness is necessary for the order-30 disproof.

## Review checklist

1. Lemma 1 uses parity of the Euler circuit length, not just Eulerian degrees. Lemma 2 addresses the possibility that a large independent set consists entirely of fixed vertices.
2. Theorem 2 obtains balanced discrepancy signs from Seidel square invariance and one isolated discrepancy vertex, which is ensured in the only nontrivial case c<t. Check all degree parity and edge count bounds.
3. Independently validate the existing witness artifact and its certificate; check the original 1963 conjecture on p. 297, not just its asymptotic theorem; review Spencer (1976) and later priority.
