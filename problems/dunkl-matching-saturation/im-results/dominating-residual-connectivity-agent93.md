# Residual connectivity extends dominating-edge saturation

Agent 93, 2026-12-10. New author-level all-order integral sufficient condition for GKS Problem 5.22; not an unrestricted characterization.

## Theorem

Let \(G\) be a graph on \(n=2m+q\) vertices with \(m\geq0\) disjoint dominating edges \(P_i=a_i b_i\), and let \(R\) be the induced graph on the remaining \(q\) singleton vertices. Let \(t\geq1\), put \(r=m+t\), and suppose \(q>2t\). Assume:

1. Deleting any set of at most \(2t-2\) singleton vertices leaves \(R\) connected.
2. Each of the two endpoints of every \(P_i\) has at least \(2t-1\) neighbors in \(R\).

Then the integral lattice of degree-\(r\) products of differences along matchings of \(G\) equals that for \(K_n\). In particular \(G\) is \(r\)-saturated over every field.

For \(t=1\), this requires only a connected leftover graph and at least one leftover neighbor at each end of each dominating pair. It extends [the earlier theorem](dominating-edge-matching-saturation-agent93.md) with \(r\) dominating edges, and supplies arbitrary-order higher-degree families that do not have \(r\) disjoint dominating edges. The general \(t\) statement also includes the elementary \((2t-1)\)-connectivity sufficiency criterion when \(m=0\).

## 1. Reduction and pair flips

Write \([ab]=x_a-x_b\) and \(L=L_r(G)\) for the integral span of actual \(r\)-matching products. Between two distinct dominating pairs there is a perfect matching of the four vertices using only interpair edges: each of the two-by-two bipartite graph's vertices has a neighbor, which suffices by Hall. Retain one such matching per pair of pairs. Retain the vertical edges, all pair-singleton edges and all edges of \(R\). This pruning preserves both hypotheses, domination and the available interpair perfect matchings. It suffices to prove the theorem for the pruned graph.

Induct on \(m\) for fixed \(t\). For \(m=0\), take any complete \(t\)-matching. For a nonedge factor \([xy]\), freeze the other \(t-1\) edges and use a path from \(x\) to \(y\) in \(R\) avoiding their \(2t-2\) endpoints. Telescoping differences replaces that factor by a sum of actual edge factors, all disjoint from the other factors. Induction on the number of nonedges proves the base.

For \(m>0\), every complete \(r\)-matching product containing a vertical edge lies in \(L\): delete its pair and apply the induction hypothesis in degree \((m-1)+t\). The leftover graph, its size and its robust connectivity/attachment hypotheses are unchanged.

Consequently, modulo \(L\), the two endpoints of any selected pair can exchange their matching roles:
\[
[ab]=[a'b]+[aa'],\qquad
[ab][a'c]=[ac][a'b]+[aa'][bc].
\]
The correction terms contain the vertical edge \(aa'\). These identities apply to any complete matching, not only actual graph matchings. Thus for products without vertical edges the projected matching on pair nodes and singleton nodes determines the class up to sign, independent of the allocation of pair endpoint roles.

## 2. Path and cycle normalization

Project each complete matching without vertical edges onto its pair nodes and singleton nodes. Pair nodes have degree at most two, singletons at most one. Its components are cycles (including two parallel edges), or paths (including isolated nodes). A path with \(s\) singleton vertices, necessarily \(s\in\{0,1,2\}\), has one fewer edge than vertex, so its contribution to pair count minus edge count is \(1-s\). Cycles contribute zero. Therefore
\[
\#\{\text{two-singleton paths}\}
-\#\{\text{zero-singleton paths}\}=r-m=t.
\]

If there is a zero-singleton path, choose an unmatched actual endpoint \(w\) in it and an edge \(ab\) on a two-singleton path. Use
\[
[ab]=[aw]-[bw].
\]
In each term the two old paths are cut and rejoined into two paths each having one singleton end, since the free pair endpoint belongs to the zero-singleton path. All other components are unchanged, and no new cycle is introduced. Iterate to eliminate every zero-singleton path. Exactly \(t\) two-singleton paths remain.

Next eliminate cycles: since \(n>2r\), there is an unmatched actual vertex \(w\). Every pair or singleton in a two-singleton path is fully matched, as is every pair in a cycle; with no zero-singleton paths left, \(w\) is in a one-singleton path (possibly an isolated singleton). The same triangle identity on a cycle edge cuts that cycle and joins the resulting pair path to the component of \(w\). The new component has exactly one singleton end. Thus the number of cycles decreases with each replacement and no two-singleton path is changed.

It now suffices to handle products whose projected components are one-singleton paths or exactly \(t\) two-singleton paths. Every one-singleton path is realizable by actual graph edges: choose an allowed attachment at its singleton and then propagate through the selected interpair perfect matchings, using the other endpoint at each internal pair. Isolated singletons need no edges.

Call a two-singleton path good if it has an actual realization with its specified pair sequence and singleton ends; otherwise call it bad. A direct singleton edge is good precisely when it belongs to \(R\). Since paths are vertex-disjoint, if every double-ended path is good, realize them and all one-ended paths simultaneously; the pair-flip identities show the original product lies in \(L\).

## 3. Transporting the endpoints of one bad path

Induct on the number of bad paths in a normalized product. Fix one bad two-singleton path \(D\) with ordered endpoints \(x,y\), and freeze all other \(t-1\) two-singleton paths, their pair nodes and their endpoints. Let \(T\) be the set of these other endpoints; \(|T|=2t-2\). The graph \(R'=R-T\) is connected by hypothesis and has at least three vertices. Each endpoint of each dominating pair still has a neighbor in \(R'\).

We may transport either endpoint token of \(D\) across any edge of \(R'\), modulo \(L\), while keeping the ordered pair sequence of \(D\) and the frozen paths fixed. The following explicit cases justify this statement. In all identities the untouched matching factors are retained and signs do not affect span membership.

**Moving \(x\) to an unoccupied singleton \(z\)**, where \(xz\in E(R')\) and \(z\ne y\). Let \(xu\) be the initial edge of \(D\); \(u=y\) is allowed for a zero-length pair sequence.

* If \(z\) is unmatched, use \([xu]=[xz]+[zu]\). The first term has a new good direct path \(xz\), and the rest of the old path is a one-singleton path ending at \(y\). It has one fewer bad path and hence lies in \(L\) by the induction on bad paths. The second term transports the endpoint to \(z\).
* Otherwise \(z\) is the singleton end of a one-singleton path, whose first edge is \(zv\). The four-point relation
  \[
  [xu][zv]=[xz][uv]+[zu][xv]
  \]
  gives a first term containing the good direct path \(xz\), with the remaining parts of the two old paths joined into a one-singleton path ending at \(y\). All pair nodes are disjoint, so it is normalized, with one fewer bad path. The second term moves \(D\)'s endpoint to \(z\), with \(x\) taking over the former one-singleton path of \(z\).

Every product encountered is a complete matching, because the four endpoints are distinct and the remaining factors do not use them. The case \(u=y\) satisfies the same description, with an isolated singleton allowed as the remaining piece.

**Swapping the two occupied endpoint tokens when \(xy\in E(R')\).** If \(D\) has no internal pairs, it is already good and the induction finishes. Otherwise its two end factors can be written \([xu]\) and \([vy]\) with four distinct actual vertices. Use
\[
[xu][vy]=[yu][vx]+[xy][vu].
\]
The first term swaps the singleton ends while preserving the ordered internal pair sequence. In the correction term \(xy\) is a good direct path. If there is exactly one internal pair, \(vu\) is its vertical edge, so that correction is in \(L\) by the outer induction. If there are at least two internal pairs, \(vu\) closes a cycle on those pair nodes, including a possible double-edge cycle. The cycle-normalization argument in Section 2 applies: an unmatched vertex exists outside all the fully matched double-ended paths and cycles, hence in a one-singleton path; breaking the cycle attaches it to such a path and does not change any other double-ended path. Every resulting term has one fewer bad path, so the correction lies in \(L\).

These moves show that the class of the original product equals the class of the transported product up to sign. If the transported path becomes good at any step, the induction on bad paths immediately applies.

The adjacent transpositions along edges of a connected graph generate the entire symmetric group on its vertices: for a simple path \(v_0,\ldots,v_s\), the transposition of its ends is the forward list of edge transpositions followed by the reverse list omitting the last edge. Since any two vertices are connected, arbitrary transpositions and hence arbitrary permutations are generated. Apply this to \(R'\) with its two distinguished endpoint tokens. Transpositions exchanging two unmarked vertices require no operation; a marked/unmarked transposition is the first move above, and a marked/marked transposition is the adjacent swap above. Consequently the tokens can be transported, modulo \(L\), to *any prescribed ordered pair of distinct vertices of \(R'\)*. It is important to allow the adjacent swap: ordinary two-token sliding alone need not exchange the tokens on a path graph.

## 4. Finding a good ordered pair

If \(D\) has no pair nodes, choose its target endpoints on any edge of the connected graph \(R'\). Such an edge exists because \(R'\) has at least three vertices.

Otherwise let \(P,Q\) be its first and last internal pairs (possibly the same pair). Label the two vertices of each pair by bits. Along the fixed interpair perfect matchings and internal pairs, choosing the initial incoming bit fixes the terminal outgoing bit by a bijection of \(\{0,1\}\): across a selected interpair matching the bit is either preserved or flipped, and traversing an internal pair flips it. Thus the compatibility condition on the two singleton attachment bits has the form \(a+b=c\pmod2\), for one fixed \(c\).

At the first pair, both endpoint bits have a neighbor in \(R'\). They can be represented by distinct singleton vertices \(x_0,x_1\) with an allowed bit-0 and bit-1 attachment respectively: if initially the two neighbors coincide, choose any other singleton, which has an attachment by domination, and assign the common neighbor the opposite bit. Select a third singleton \(y\notin\{x_0,x_1\}\) and any allowed terminal attachment bit \(b\) at \(Q\). Exactly one of the two initial bits satisfies the compatibility condition with \(b\). Its chosen singleton and \(y\) are distinct. Hence a good ordered pair exists.

Transport the chosen bad path to that ordered pair by Section 3. Its final product has fewer bad paths, which the inner induction puts in \(L\). The same then holds for the original product. This completes both inductions and proves the theorem over the integers. Base change gives saturation over every field. QED.

## 5. Strict extension and scope

The \(t=1\) case goes beyond the previous requirement of \(r\) disjoint dominating edges, not merely its proof method. For arbitrary \(m\ge1\), take \(m\) vertical pairs, one arbitrary parallel or crossed matching between each pair of pairs, and a leftover path \(R=P_8\). For each pair attach four of the singleton vertices only to its bit-0 endpoint and the other four only to its bit-1 endpoint (the partition may differ between pairs). In degree \(r=m+1\), the theorem applies. No edge of \(R\) dominates \(R\), since a path edge and its neighbors cover at most four of its eight vertices. A mixed pair-singleton edge cannot dominate either: the pair endpoint misses four singleton vertices, and the singleton endpoint has at most two singleton neighbors. Thus every dominating edge has both endpoints among the \(2m\) pair vertices, and at most \(m\) such edges can be disjoint. The former sufficient criterion does not apply. This family is not co-bipartite since the induced \(P_8\) is not a union of two cliques.

For \(t>1\) the residual hypotheses are deliberately sufficient, not claimed necessary. The theorem does not prove that connectivity alone suffices in degree \(m+t\), nor the arbitrary-order perfect signed-lift converse (which has no spare vertex).

## 6. Reproducibility and status

[DominatingResidual93.lean](../sims/DominatingResidual93.lean) checks seven integer scalar identities and three abstract finite-choice attachment lemmas, including compatibility of two distinct singleton ends for an arbitrary parity. Lean 4.36.0-rc2 local run succeeded. The scalar identities depend only on propext and Quot.sound; the finite-choice lemmas also use Classical.choice. They verify the local algebra and bit-choice core, not the global graph induction, which is given in full above.

Author-level new partial theorem; independent mathematical review and comprehensive external priority comparison pending. No new verified-original count.
