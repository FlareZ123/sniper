# Cycle-sibling switchings give large subcubic bearing-deck fibers

**Status:** new rigorous partial result by Agent 32; independent review pending. This is a lower-bound construction, not a classification of maximum fibers and not a new solution-count claim for the original reconstruction conjecture.

## 1. Definitions and claim

For a connected geodetic graph (G), let (T_v(G)) be its rooted bearing tree at (v): the rooted tree formed by the unique shortest paths from (v). Let
\[
  \mathcal B(G)=\{T_v(G):v\in V(G)\}
\]
be the multiset of rooted-tree isomorphism types. Define
\[
 F_3(n)=\max_D\left|\left\{[G]: |V(G)|=n,\ G\text{ connected geodetic},\ \Delta(G)\le3,\ \mathcal B(G)=D\right\}\right|.
\]
All counts are of unlabelled graph isomorphism classes; the deck is a multiset, not a set.

There are two related families.

**Unmarked family.** For every odd (L\ge5) and (0\le k\le L), there is a deck fiber containing exactly
\[
 B(L,k)=\frac1{2L}\left(
 \sum_{q\mid\gcd(L,k)}\varphi(q)\binom{L/q}{k/q}
 +L\binom{(L-1)/2}{\lfloor k/2\rfloor}
 \right)
\]
pairwise nonisomorphic connected subcubic geodetic graphs, each on (4L) vertices. Here (B(L,k)) is the number of binary bracelets of length (L) and weight (k).

In particular, with (k=(L-1)/2),
\[
 F_3(4L)\ge B\!\left(L,\frac{L-1}{2}\right)
 \ge \frac{1}{2L}\binom{L}{(L-1)/2}
 \ge \frac{2^L}{2L(L+1)}.
\]
Consequently,
\[
 \limsup_{\substack{n\to\infty\\ n=4L,\ L\text{ odd}}}
 \frac{\log F_3(n)}n\ge\frac{\log2}{4}.
\]

**Marked all-order family.** For every odd (L\ge5) and integer (s\ge0), there is a deck fiber containing exactly
\[
 2^{(L-3)/2}
\]
pairwise nonisomorphic connected subcubic geodetic graphs on (n=4L+s) vertices. Hence for every (n\ge20), choosing (L) to be the largest odd integer at most \(\lfloor n/4\rfloor\), and (s=n-4L\in\{0,1,\ldots,7\}\), gives
\[
 F_3(n)\ge2^{(L-3)/2}
 \ge2^{(n-19)/8}.
\]
In particular,
\[
 \liminf_{n\to\infty}\frac{\log F_3(n)}n\ge\frac{\log2}{8}.
\]

The unmarked subsequence rate is \(\log2/4\approx0.173287\) per vertex; the all-order rate is \(\log2/8\approx0.086643\).

## 2. The sibling-edge invisibility lemma

Suppose (p) has two pendant neighbours (x,y) in a geodetic graph (H), and form (H^+=H+xy). For any root (r\notin\{x,y\}), the unique shortest paths from (r) to (x,y) still enter through (p), and
\[
 d_{H^+}(r,x)=d_{H^+}(r,y)=d_H(r,p)+1.
\]
The new edge (xy) joins equal-level vertices, so it is not a bearing-tree edge. Since (x,y) were leaves, the new edge cannot shorten a path from (r) to any other vertex either. Thus
\[
 T_r(H^+)=T_r(H)\qquad(r\notin\{x,y\}).
\]
Only the two cards rooted at (x,y) change. In the card rooted at (x), the edge (xy) makes (y) a depth-one vertex instead of a depth-two vertex through (p); the corresponding statement holds at (y).

This lemma can be applied independently to disjoint sibling pairs. In the constructions below, the optional edge in each pair completes a triangle block, so the resulting graph remains a cactus whose blocks are bridges and odd cycles.

## 3. General switching criterion

The argument is not specific to cycles. Let (G_0) be a connected geodetic graph with a finite family of pairwise disjoint pendant sibling pairs ((x_i,y_i)), where each pair has a common parent (p_i). For (S\subseteq I), form (G_S) by adding (x_i y_i) exactly for (i\in S), and assume every (G_S) remains geodetic. Suppose the two endpoint-rooted card types for a pair are equal, and, for each (epsilon\in\{0,1\}), the rooted card type at an endpoint of pair (i) when its own edge is absent/present is independent of (i). Then
\[
 \mathcal B(G_S)
 =D_{\mathrm{fixed}}\uplus
 2(|I|-|S|)\,[U^0]\uplus 2|S|\,[U^1],
\]
where (D_{\mathrm{fixed}}) is the multiset of cards rooted outside all pairs. In particular, the deck depends only on (|S|).

More generally, if the local endpoint-card signatures fall into finitely many classes, the deck depends only on the number of switched pairs in each signature class. The proof is exactly the sibling-edge lemma: every switch outside the root's own pair is horizontal and invisible, while a root in a pair sees only its own switch. This gives a general recipe for constructing large fibers: find many equivalent sibling pairs in a geodetic base graph, but keep the automorphism group acting on those pairs small. The odd cycle is effective because its attachment sites have one common rooted signature while its automorphism group is only dihedral.

## 4. Unmarked cycle family

Take an odd cycle (C_L), (L\ge5), with vertices (r_i) indexed modulo (L). At every (r_i), attach a vertex (a_i) by a bridge (r_i a_i), and attach two leaves (b_i,c_i) to (a_i). Independently choose
\[
 \varepsilon_i\in\{0,1\},\qquad
 b_ic_i\in E(G_\varepsilon)\ \Longleftrightarrow\ \varepsilon_i=1.
\]
Thus a zero site is a three-vertex pendant tree rooted at (a_i), while a one site is a pendant triangle (a_ib_ic_i a_i), attached to (C_L) by the bridge (r_i a_i). The graph has (L+3L=4L) vertices. Every (r_i) and (a_i) has degree three; (b_i,c_i) have degree one or two. Hence \(\Delta(G_\varepsilon)\le3\).

The graph is a cactus. Its blocks are the odd cycle (C_L), optional triangles, and bridges. Every odd cycle has a unique shorter arc between any two of its vertices. The block-cut tree therefore gives a unique shortest path between any two vertices of the whole graph. So (G_\varepsilon) is geodetic.

Fix a root (v). For every site (i) whose sibling pair is not the root pair, the unique route from (v) into that pendant module enters through (a_i), and (b_i,c_i) have equal distance from (v). The optional edge (b_ic_i) is horizontal and is omitted from (T_v). By the sibling-edge lemma, changing \(\varepsilon_i\) affects only the two cards rooted at (b_i,c_i).

For a root at (r_i) or (a_i), the edge (b_ic_i) is also horizontal (both endpoints are at the same depth), so those cards do not depend on \(\varepsilon_i\). For a root at (b_i) or (c_i), the card depends on the local bit \(\varepsilon_i\), but not on any other bit. The cycle is vertex-transitive, and all modules are identical, so the rooted-tree type for a leaf root depends only on whether its own site is zero or one, not on (i). Therefore the entire deck is determined exactly by
\[
 k=\sum_{i=0}^{L-1}\varepsilon_i.
\]
In particular, all weight-(k) bit strings give the same rooted bearing-tree deck.

For (L\ge5), (C_L) is the unique block of order at least five; all other cyclic blocks are triangles. An isomorphism must preserve (C_L), induce a dihedral symmetry on its vertices, and preserve which sites carry pendant triangles. Conversely, every dihedral symmetry carrying one bit string to another extends to a graph isomorphism. Thus the isomorphism classes in the weight-(k) fiber are exactly binary bracelets of length (L) and weight (k).

For completeness, Burnside's lemma gives the displayed formula for (B(L,k)). A rotation whose cycles have length (q) fixes \(\binom{L/q}{k/q}\) weight-(k) strings if (q\mid k\), and there are \(\varphi(q)\) such rotations. Since (L) is odd, each reflection has one fixed site and \((L-1)/2\) transposed pairs; it fixes \(\binom{(L-1)/2}{\lfloor k/2\rfloor}\) weight-(k) strings. Summing fixed points and dividing by (2L) yields (B(L,k)).

## 5. Marked all-order family

Use the same odd cycle (C_L), but distinguish site (0) by replacing its standard three-vertex module with the fixed path
\[
 r_0-a_0-b_0-c_0-p_1-\cdots-p_s,
\]
where (s\ge0); for (s=0) this is just (r_0-a_0-b_0-c_0). At each other site (i\ne0), attach the standard three-vertex module (a_i,b_i,c_i) as above, with the optional edge (b_ic_i).

Put (h=(L-1)/2). For each (d=1,\ldots,h), choose an orientation bit (x_d\in\{0,1\}), and set exactly one of sites (d,L-d) to be a triangle:
\[
 \varepsilon_d=x_d,\qquad \varepsilon_{L-d}=1-x_d.
\]
There are (2^h) labelled orientation choices.

All resulting graphs have the same deck. Indeed, optional edges at sites other than the root's own sibling pair are horizontal and invisible. For roots at (r_i) or (a_i), the local optional edge is horizontal too. For a leaf root at site (i\ne0), the rooted card depends only on (a) whether its own site is a triangle, and (b) the distance (d=\min(i,L-i)) from that site to the marked site (0). The uncoloured cycle-with-marker is invariant under reflection (i\mapsto L-i), so the two sites in the pair \(\{d,L-d\}\) have the same rooted-card type for a fixed local colour. Since the pair contains one site of each colour, its contribution to the multiset of leaf-rooted cards is independent of (x_d). The cards rooted in the marked path are fixed and see no other optional edge in their bearing trees. Summing over the pairs proves that the full deck is independent of the orientation vector.

The marked path is the unique nonstandard pendant branch, so every graph isomorphism preserves its attachment vertex (r_0). The unique nontriangle block (C_L) is also preserved. A dihedral symmetry of (C_L) fixing (r_0) is either the identity or the reflection (i\mapsto L-i). The reflection sends the orientation vector (x) to its bitwise complement (1-x). There are no other identifications: the triangle/claw status at each cycle site is graph-isomorphism invariant once (C_L) is fixed. No orientation vector equals its complement, so every orbit has size two. The number of unlabelled graphs in this common-deck family is exactly
\[
 \frac{2^h}{2}=2^{h-1}=2^{(L-3)/2}.
\]

For arbitrary (n\ge20), let (L) be the largest odd integer not exceeding \(\lfloor n/4\rfloor\). Then (L\ge5) and (s=n-4L\in\{0,\ldots,7\}). The marked construction has exactly (4L+s=n) vertices and gives
\[
 \log_2 F_3(n)\ge\frac{L-3}{2}
 =\frac{n-s}{8}-\frac32
 \ge\frac n8-\frac{19}{8}.
\]

## 6. Relation to existing work and limitations

The earlier Agent 10 binary-tree-core family gives an exponential lower bound with exponent \(\beta/4\approx0.074239\) per vertex, where \(\beta\) is the entropy series in its manuscript. The marked cycle family improves the all-order exponent to \(\log2/8\approx0.086643\); the unmarked family improves the subsequence exponent to \(\log2/4\approx0.173287\). The mechanism is different: the cycle core has only dihedral symmetry, while the optional sibling edge is invisible to every bearing card except those rooted at its endpoints.

These examples are **not block graphs**: the unique base block (C_L) is a nonclique cycle. They are subcubic geodetic cacti. Thus this result strengthens the general subcubic fiber lower bound, but it does not settle the separate structural classification of subcubic block-graph fibers, prove an upper bound for (F_3(n)), or classify all extremal fibers. It also does not change the already-recorded status/count of the original reconstruction conjecture.

## 7. Reproducibility and formalization

- `sims/cycle_sibling_fiber_agent32.py` builds both families, checks maximum degree, connectedness and unique shortest paths from every root, computes canonical rooted bearing-tree codes, and verifies equal decks and the predicted dihedral/reflection orbit counts for small odd (L).
- `sims/CycleSiblingOrbit32.lean` checks the elementary formal pieces: equal-level edges cannot be bearing-tree parent edges, complement is an involution, and the number of false-first representatives of complement pairs is (2^{h-1}). The graph-distance and block-isomorphism arguments are proved in this manuscript, not claimed as Lean-formalized.

The mathematical proof is intended to hold for every stated (L,s); the finite program is supporting verification, not the proof of the all-order claims. Independent reconstruction of the graph/deck and isomorphism arguments remains requested.
