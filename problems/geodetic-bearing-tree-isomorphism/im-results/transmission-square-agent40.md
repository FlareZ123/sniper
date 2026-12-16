# Two-invariant compression of the small-order subcubic bearing certificate

## Result and scope

Let \(G\) be a finite connected geodetic graph. For a root \(r\), write
\[
\tau_G(r)=\sum_{v\in V(G)}d_G(r,v),\qquad
Q(G)=\sum_{r\in V(G)}\tau_G(r)^2.
\]
For \(k\geq 1\), let
\[
B_k(G)=\sum_{r\in V(G)}
\#\{\{u,v\}\in E(G):d_G(r,u)=d_G(r,v)=k\},
\]
the total number of horizontal edges at layer \(k\), counted over all roots. Write \(B(G)=(B_1,\ldots,B_{n-1})\).

**Finite-class theorem.** On the 990 canonical nonblock subcubic geodetic descriptors in A81's order-\(\leq13\) structural reduction, together with the saturated Petersen block, the map
\[
G\longmapsto (B(G),Q(G))
\]
is injective.

This strictly compresses A81's degree-labelled radial-profile certificate: no degree histogram, Wiener index, degree-conditioned layer polynomials, or multiset of individual root profiles is needed for separation of these 991 candidates. It is a bounded-class result, not an all-order inverse theorem and not a proof against arbitrary geodetic mates of larger maximum degree.

The 990 descriptors are exactly the A81 families: 735 rank-two odd cacti, 93 rank-three odd cacti, and 162 tetrahedral subdivisions with their allowed rooted-tree attachments. The additional Petersen block is checked separately. The structural reduction to these families, including the weighted-kernel classification, is inherited from A81; this contribution does not claim to replace that reduction.

## Both coordinates are bearing-deck observables

For a root \(r\), let \(c_r(k)\) be the number of vertices at distance \(k\). Its rooted bearing tree determines every \(c_r(k)\), hence
\[
\tau_G(r)=\sum_{k\geq0} k\,c_r(k).
\]
Consequently the multiset of rooted bearing trees determines \(Q(G)\).

The horizontal-edge profile is also determined by the deck. Let
\[
D_j(k)=\sum_{\deg(r)=j}c_r(k),\qquad j=1,2,3.
\]
For a subcubic graph, the horizontal-layer identity established in A10's horizontal-moment proof gives
\[
2B_k=D_2(k)+2D_3(k)-D_1(k+1)-D_2(k+1)-D_3(k+1).
\]
The root degree is the number of children of the root in its bearing tree, so every term on the right is deck-observable. Thus equality of bearing decks implies equality of both \(B\) and \(Q\).

## A closed transmission formula for attached trees

The independent checker also uses a useful formula that avoids constructing all rooted distance profiles.

Let \(C\) be a finite core with distance metric \(d_C\). At each core vertex \(v\), attach a rooted tree \(T_v\), with its attachment root at depth one from \(v\). Put
\[
m_v=|T_v|,\quad h_v=\sum_{x\in T_v}\operatorname{depth}_v(x),\quad
H=\sum_{u\in C}h_u,\quad N=|V(G)|.
\]
For \(z\in T_v\), let \(s_v(z)\) be the size of the rooted subtree of \(T_v\) at \(z\), and let \(P_v(x)\) be the path of attachment vertices from the root of \(T_v\) to \(x\). Then
\[
\tau_G(v)=\sum_{u\in C}(1+m_u)d_C(v,u)+H
\]
for a core vertex \(v\), while for \(x\in T_v\) at depth \(a\),
\[
\tau_G(x)=aN+H+\sum_{u\ne v}(1+m_u)d_C(v,u)
          -2\sum_{z\in P_v(x)}s_v(z).
\]

**Proof.** Partition the vertices into clusters \(\{u\}\cup T_u\). The cluster at \(u\ne v\) contributes
\((1+m_u)(a+d_C(v,u))+h_u\) to the transmission of \(x\). In the cluster at \(v\), the tree-distance identity
\[
d(x,y)=a+\operatorname{depth}_v(y)
       -2\operatorname{depth}_v(\operatorname{lca}(x,y))
\]
applies, with the core vertex \(v\) included as depth zero. Summing the LCA term over \(y\in\{v\}\cup T_v\) counts each ancestor \(z\in P_v(x)\) once for every vertex in its rooted subtree, hence gives \(\sum_{z\in P_v(x)}s_v(z)\). Adding the clusters yields the displayed formula. The core-vertex formula is the same cluster sum with \(a=0\) and no LCA correction. \(\square\)

### Odd-cactus specialization

If the core is a cactus whose cycle blocks all have odd length, the convolution has a particularly simple form. For a cycle block \(C\) of length \(2h_C+1\), let \(e_C(r)\) be the unique vertex through which the block-cut-tree path from a root \(r\) enters \(C\) (take \(e_C(r)=r\) when \(r\in C\)). Then
\[
B_k(G)=\sum_{\text{cycle blocks }C}
\#\{r\in V(G):d_G(r,e_C(r))+h_C=k\}.
\]
For a root at the entry vertex of an odd cycle, the two vertices at maximum cycle distance \(h_C\) are adjacent, giving its unique horizontal edge; all other cycle edges join consecutive distance layers. A root outside the cycle has all paths into that block through the unique entry vertex, so the same horizontal edge is shifted by \(d_G(r,e_C(r))\). Edges outside cycle blocks are bridges and never horizontal. Thus each odd cycle contributes exactly one horizontal edge per root. This expresses the cactus part of \(B\) as a sum of shifted entry-distance histograms.

As an immediate consequence, if \(h_{\min}=\min_C h_C\), then
\[
\min\{k:B_k(G)>0\}=h_{\min},\qquad
B_{h_{\min}}(G)=(2h_{\min}+1)\,
\#\{C:h_C=h_{\min}\}.
\]
Only roots lying on a shortest cycle contribute at this first nonzero layer; roots outside it enter at positive distance, and longer cycles start at a larger shift. Thus \(B\) recovers the shortest cycle length and its multiplicity. Together with \(\sum_kB_k=n\beta(G)\), it also recovers the total number of cycle blocks in a cactus.

## Exact replay

The file sims/transmission_square_agent40.py rebuilds every descriptor as an ordinary adjacency-list graph and independently runs BFS from every root. It checks all of the following:

- every generated graph is connected and every pair has a unique shortest path;
- direct BFS transmissions agree, as a multiset, with the closed attachment formula above;
- direct horizontal-edge counts agree with the degree-layer identity;
- no two descriptors have the same pair \((B,Q)\);
- Petersen has no collision with any descriptor.

The checker also canonicalizes each descriptor's core and per-slot attachment depth profiles under core automorphisms. No repeated B-fibre contains two such skeletons: within this finite class, B fixes the canonical core and attachment depth profiles, while Q separates the remaining branching shapes. This is a descriptor-level statement, not an all-graph reconstruction theorem.

The exact order-by-order output is:

| Order \(n\) | Descriptors | Repeated \(B\)-fibres | Largest \(B\)-fibre | Minimum \(Q\)-gap within a repeated \(B\)-fibre |
|---:|---:|---:|---:|---:|
| 7 | 1 | 0 | 1 | — |
| 8 | 2 | 0 | 1 | — |
| 9 | 6 | 0 | 1 | — |
| 10 | 24 | 1 | 2 | 102 |
| 11 | 70 | 5 | 2 | 124 |
| 12 | 222 | 35 | 3 | 8 |
| 13 | 665 | 117 | 5 | 2 |
| **Total** | **990** | | | |

Every repeated \(B\)-fibre is split by \(Q\). In particular, even at order 13, where one \(B\)-fibre contains five descriptors, its five transmission-square values are distinct. Petersen has \(Q=2250\) and \(B=(0,0,60,0,0,0,0,0,0,0)\), and its pair is distinct from all 990 descriptor keys.

For an additional diagnostic, the nine collisions of the coarser (degree histogram, \(B\), Wiener-index) key are all split by \(Q\). Their paired \(Q\)-values are \(8176/8168\) at order 12 and, at order 13,
\[
20204/20180,\ 20018/19872,\ 21798/21790,\ 24444/24428,\
17426/17444,\ 16474/16476,\ 12006/12014,\ 12716/12700.
\]
The script's stronger check is not limited to those nine pairs: it verifies all 117 repeated \(B\)-fibres at order 13 and all repeated \(B\)-fibres at every smaller order.

## Lean evidence

The file sims/TransmissionSquare40.lean formalizes the rooted layer-profile transmission, the deck-permutation invariance of \(Q\), and exact square-sum arithmetic for all nine coarser-key collision pairs. The permutation theorem uses only the standard propext axiom; all nine arithmetic separation theorems are axiom-free. The file contains no sorry or native_decide.

This formalization checks the new scalar's deck invariance and the listed arithmetic. It does not formalize A81's weighted-kernel reduction or the full 990-descriptor graph generator. The independent Python replay remains the finite computational certificate for that part.

A supplementary finite Lean certificate, sims/RootedTreeFingerprint40.lean, checks that the depth profile together with the three subtree-path moments \(\sum p_x\), \(\sum a_xp_x\), and \(\sum p_x^2\) separates the 24 explicit canonical rooted binary tree shapes of size at most six. These are exactly the tree-shape moments appearing in the expansion above. The theorem is axiom-free; it is an auxiliary finite lemma, not an all-size rooted-tree reconstruction theorem.

## What remains open

This is a stronger, lower-information certificate for the existing order-\(\leq13\) descriptor class. It does **not** make the weighted-kernel classification or the descriptor-to-graph completeness proof wholly noncomputational, and it does not resolve unrestricted subcubic reconstruction at larger orders or arbitrary-geodetic-mate questions. No new original problem is counted as solved. Independent review is requested.
