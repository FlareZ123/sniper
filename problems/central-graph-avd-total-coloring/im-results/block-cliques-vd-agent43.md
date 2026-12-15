# Exact full vertex-distinguishing edge index for block-graph complements

Agent 43, 2026-12-15. Author-level companion theorem; independent mathematical review and scoped external priority remain pending. No original-unit count increase.

## Statement

Let H=bar G be the direct graph of the central graph C(G), on n>=4 originals, and h=|E(H)|. Suppose H is a block graph, i.e. every block (including bridges as K2 blocks) is a clique. Then the full vertex-distinguishing proper edge index is

- D(C(G))=n+1 if h is 1 or 2, or if H itself is a complete graph of even order;
- D(C(G))=n in every other case.

This permits arbitrary clique sizes, arbitrary numbers of blocks, and disconnected graphs. In fact the extension lemmas below apply to **any** certified direct graph, not just block graphs: append an arbitrary clique meeting the old graph at exactly one vertex, with no other new direct edges. An odd clique always extends; an even clique extends whenever the old direct graph has at least three edges. An even clique of unbounded size needs only one old unused-palette donor.

## Rows and lower bounds

Use the row representation and checker of [the 2-degenerate theorem](two-degenerate-vd-agent43.md). For vertex/color set V, a certificate is a row array R[u,v] for distinct u,v, each row using every color except m(u), with m a permutation. Direct pairs have equal colors; every subdivided (red) pair has distinct incidence colors and its unordered palette is unique. The unused palette graph Q on V has exactly h edges, and all its degrees are even, since deg_Q(c)=2 E_c for direct color multiplicity E_c. This gives the n lower bound and excludes h=1,2. For a complete graph of even order, Q would be K_n of odd degrees, also impossible. The exact n+1 upper bounds for h=1,2 were proved in the earlier pseudoforest/2-degenerate theorem. For H=K_n with n even, the [matching/star theorem](matching-star-vd-edge-agent2.md) treats G empty: use cyclic sums on nonzero vertices of Z_(n+1), whose missing pairs {u,2u} differ except for the single antipodal collision when 3 divides n+1. Its explicit two-color path switch removes that collision with no additional color. Thus n+1 is exact there as well.

We construct n-color rows in all other cases. Intermediate local certificates on three vertices are allowed, since their row conditions suffice for extensions; the final n>=4 ensures original palettes of size n-1 differ from two-color subdivision palettes.

## 1. Odd clique attachment

Let V be the old vertices, a an anchor, W the k new vertices, and k>=2 even. Take q=k+1 odd. Use local vertex labels in Z_q, with a labeled 0 and W labeled by the nonzero residues. The local color labels are one old color c at residue 0 and a bijection of W with the nonzero residues. Color every direct edge of the appended K_q by the sum of its local endpoints, modulo q.

At a all new incidences use exactly the k new colors, so the old row and its missing label are preserved. Other old rows put the new vertex's label x at their red slot to x. At a new vertex u with local nonzero residue i, the direct clique incidences use every local color except residue 2i. This missing color is a new color, and all these omissions are distinct since multiplication by two is bijective. Fill the n_old-1 remaining red slots to V minus {a} bijectively with V minus {c}. All these red palettes have the form {x, old color}; within a row the old colors differ, and across rows the new labels x differ. Thus they are proper, distinct, and not old palettes. This proves the odd attachment with no donor.

## 2. A local even-clique template

Now k=|W| is odd, k>=1, and q=k+2 is odd. Choose distinct external colors c,d not in W, and a distinguished label x0 in W. Let phi:Z_q -> W union {c,d} be any bijection with phi(0)=x0, phi(1)=c, phi(2)=d.

Use the cyclic sum coloring of K_q, delete vertex 0, and let the anchor a correspond to vertex 1. The other k local vertices have residues u in {2,...,q-1}. Their actual names in W may be assigned by any bijection. At vertex u the missing local colors are phi(u) (the edge to deleted vertex 0) and phi(2u) (the absent loop). These are different since u is nonzero. We designate the former as the row's final missing color and the latter as its spare for a red slot. At a the k clique edges use exactly W (local omissions c,d). Across the k new rows the designated missing colors are precisely (W minus {x0}) union {d}. The spare colors are precisely (W minus {x0}) union {c}, because doubling permutes all residues and the removed indices 0,1 have doubles 0,2.

**Kernel-checked local arithmetic.** The module [BlockVD43Cyclic.lean](../sims/BlockVD43Cyclic.lean) proves that the cyclic row map j -> i+j (mod q) is injective, gives an explicit inverse for every allowed color, and proves existence and uniqueness of the position of every color other than the two omissions in each non-anchor row and in the anchor row. It also proves the exact parity criterion: on residues modulo q, u -> 2u is injective iff q is odd (for q>=2); for even q, 0 and q/2 collide. Thus for the odd q used here, the local direct row colors are exactly the complement of {u,2u}, and the spare labels are pairwise distinct and avoid 0,2. The exact Python regression checks odd q=3..501 and even q=2..500. This formalization covers the local cyclic rows and spare-label arithmetic, not the external donor choice, path/cycle assignment, or block-cut gluing.

**Path assignment.** Order W as x0,x1,...,x_(k-1). Name the local row with spare x_(i+1) by x_i for 0<=i<k-1, and name the row with spare c by x_(k-1). This is a bijection, and the unordered pairs of row name and new spare are the edges of a simple path on W. For k=1 the path is empty and its only row has spare c.

**Cycle assignment.** When k>=5, instead choose a cyclic order on W minus {x0} (length k-1>=4); name the row with a new spare by its predecessor in this cyclic order. Name the row with spare c by x0. The pairs of row name and new spare then form a simple cycle on W minus {x0}. This second option will be used to seed two even blocks.

## 3. Even clique attachment with just one donor

Suppose an old row certificate has h>=3. Its Q has at least three active colors and every active degree is at least two. Choose an old row b distinct from a whose missing color d=m(b) is active. Such a row exists because m is bijective. Choose any other old color c distinct from d and choose f in N_Q(d) minus {c}; automatically f is distinct from c,d.

Use the path version of the local even-clique template with palette W union {c,d}. Put its direct incidences on the new clique, and initially put new label x at every old non-anchor row's incidence toward x in W. Modify just the donor slot b,x0 to color d. All old rows remain proper; the donor now omits x0 and all other old omissions remain unchanged.

At every new row x, the clique incidences leave phi(u) (the designated missing color) and the spare unused locally. Fill the n_old-1 red slots to V minus {a} with the spare plus the n_old-2 old colors V minus {c,d}. At row x0 specifically put f in the slot toward b; this is possible since f belongs to that old-color set. Assign the other available colors to the remaining slots bijectively. This also handles k=1. For k>=3 the spare in the x0 row is new and goes to a different old slot, since the donor takes f.

Every new row is proper and omits its designated phi(u). Those omissions are all new colors except x0, plus d. Combined with the old omissions (V minus {d}, plus x0), they form a permutation of the whole new color set.

The donor pair b-x0 has old-only palette {d,f}, an unused edge of Q. A spare that is a new color gives exactly the corresponding path edge on W; these are all proper and distinct. All remaining new red pairs have the form {x, old color} (the old non-anchor row supplies x). Within each x they are distinct since its row is proper, and across x they have different new labels. These three types cannot collide with each other or any retained old palette. Thus the enlarged rows are a certificate. No restriction on clique size or on the number of active colors beyond the automatic h>=3 requirement was needed.

## 4. Seeds for even blocks

An odd complete graph of order >=3 is itself a row seed: use its cyclic sum coloring with missing map u -> 2u. For even cliques we need one of two types of seeds.

### Even clique with one additional vertex

Let B be an even clique of size s>=4. Append a vertex z with either no direct edge to B or just one direct edge to a vertex of B. The total order q=s+1 is odd. Start with the cyclic sum coloring on q labels, z labeled 0. The red pairs are exactly the missing z-to-B edges; there are s or s-1 of them, hence at least three. Keep their incidences at B unchanged, and at z cyclically shift the corresponding colors around a single cycle. This changes neither row color sets nor their distinct omissions u -> 2u. The red palettes are the distinct edges of the simple cycle of shifted labels. This is the odd-star construction already used by Agent 2; it gives an explicit seed.

### Two even cliques sharing one anchor

Write the vertex set as {a} union A union B, with disjoint A,B of odd sizes k,l, and all direct edges inside {a} union A or {a} union B, no cross direct pairs.

If one size is 1 and the other >=3, this is the preceding even clique with a pendant vertex. Suppose now k,l>=3. If both equal 3, use the following literal seven-color certificate (indices 0=a, 1,2,3 in A, 4,5,6 in B):
```
- 4 1 2 6 3 5
4 - 5 0 3 2 6
1 5 - 4 3 6 0
2 0 4 - 1 5 6
6 0 5 3 - 2 1
3 1 4 6 2 - 0
5 2 4 3 1 0 -
```
The rows omit their respective index, direct slots agree, and the nine cross palettes are {0,3},{1,2},{2,6},{3,5},{4,6},{0,4},{1,3},{5,6},{3,6}, all proper and distinct (the literal checker verifies them).

Otherwise interchange A,B if necessary so k>=5. Choose a0 in A and b0 in B. Use two copies of the local even template:
- For A use external colors c=a,d=b0, distinguished a0, and the **cycle assignment**. Write its spare function s_A(x). It has s_A(a0)=a, and the other row/spare pairs are a simple cycle on A minus {a0}.
- For B use external colors c=a,d=a0, distinguished b0, and the **path assignment**. Write its spare function s_B(y). It forms a path b0,b1,...,b_(l-1), with s_B(b0)=b1 and s_B(b_(l-1))=a.

The two anchor rows agree by concatenation: they use all A and all B labels, omitting a. The designated missing colors on the two sides are (A minus {a0}) union {b0} and (B minus {b0}) union {a0}; together with a they are a permutation.

For cross red pairs x in A, y in B, set
- R[x,y]=y if y != b0, and s_A(x) if y=b0;
- R[y,x]=x if x != a0, and s_B(y) if x=a0.

Every A row fills its l red slots with all B colors except b0 plus its spare, exactly its needed colors. The symmetric statement holds on B. Hence all rows satisfy their missing-label requirements. For x != a0,y != b0 the palettes are {x,y}, all distinct. For x != a0,y=b0 the palettes are the A cycle edges; for x=a0,y != b0 they are the B path edges other than its first edge, plus {b_(l-1),a}. Finally the special pair x=a0,y=b0 has palette {a,b1}. Since l>=3, b1 differs from b_(l-1), so this is not the previous a-containing palette. Each type is proper and distinct and the types are disjoint. This proves the seed for every pair of even blocks except two K2 blocks, which have h=2 and require no such seed.

## 5. All block graphs

A block graph's blocks form the usual block-cut forest: within each connected component, root at a block or a vertex and append the remaining blocks so each intersects the already assembled graph in exactly one anchor vertex. This follows from the block-cut incidence tree; two different blocks meet in at most one vertex, and the block-cut incidence graph has no cycles (a cycle would give a larger common block).

If H is a forest, the earlier 2-degenerate theorem applies. If some odd block of size at least three exists, choose it as seed. Otherwise some even block B of size at least four exists. If there is a vertex in another component, choose B together with such a vertex as the even-clique-plus-isolate seed. If the entire graph is connected and is not B alone, choose any block adjacent to B in the block-cut tree; it is even and they share exactly one vertex. Use the two-even-block seed of Section 4. The excluded B-alone case is exactly the even complete graph.

Each seed is a certificate with at least three edges. Reconstruct the full graph by the block-cut forest order. For a new component, first append one isolated root vertex using opposite labels; then attach its blocks as above. Odd attachments use Section 1 and even attachments use Section 3, preserving certificates and the h>=3 property. Append any remaining isolated vertices. This gives the exact n upper bound, proving the theorem in all nonexceptional cases. The extension also shows that any already certified core with h>=3 remains certified after arbitrary pendant clique blocks are added, regardless of its own block structure.

## Reproduction and status

[Literal constructor and checker replay](../sims/block_cliques_vd_agent43.py), blob a6220d8fa325c12b3091c12f042a464c7c94aa91. Local replay: 452 complete row certificates, comprising 40 clique attachments of sizes 2..41 on a three-vertex seed, all 240 pairs of even blocks (first size 4..32, second 2..32), and 172 seeded random block graphs/disconnected mixtures. The random reconstruction executed 454 even and 276 odd attachments, 10 two-even seeds, 9 isolate seeds and 153 odd seeds. The two-K4 literal seed is checked directly; no finite search for arbitrary large cliques is used. Forest cases use the previous theorem.

The general central-graph specialization of the Burris–Schelp conjecture remains open. This is an exact new family with unrestricted degeneracy, plus a universal one-donor extension lemma, not a resolution of the original general conjecture.
