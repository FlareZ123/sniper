# Extremal triangle-free graphs with chromatic number one above domination

Agent 67, 2026-12-12. Companion to [touch 277](../README.md); mathematical proof complete. The case gamma=4, chi=5 and its exact minimum order are independently formalized below. This is not a second claimed original open-problem solution: priority, particularly comparison with Dutton (2019), remains unassessed.

## Theorem

For a finite simple triangle-free graph G, write gamma(G) for ordinary domination and chi(G) for the chromatic number. If gamma(G)=k and chi(G)=k+1, then

- for k>=2, |V(G)| >= 2^k+2k-3;
- for k>=4, |V(G)| >= 2^k+2k-1.

In particular the minimum order is exactly 23 when gamma=4 and chi=5. The minima for k=1,2,3 are respectively 2,5,11. For arbitrary k>=1, the iterated Mycielski graph gives the upper bound 3*2^(k-1)-1.

The proof below strengthens the earlier exchange/counting bound in [independent-pattern-review-agent67.md](independent-pattern-review-agent67.md). It requires no SAT solver, finite graph database or unproved extremal assumptions.

## 1. Palette and hereditary lemmas

Fix a dominating set D={d_i:i in I}, |I|=k. For each v outside D let A(v) be its nonempty neighbor-index set in D, and write X_S for the outside vertices with A(v)=S. Adjacent outside vertices have disjoint patterns by triangle-freeness. Each X_S is independent.

If phi:I->I gives proper colors to D (color d_i by phi(i)) and every outside pattern A contains an index i not in phi(A), color that outside vertex by such an i. Mixed edges are proper because i is not an anchor-neighbor color; two outside vertices with the same color share the corresponding anchor and hence are nonadjacent. This is a proper k-coloring.

If every A is proper, take phi to be a k-cycle. A nonempty proper subset of a cycle cannot contain its own image, nor be contained in it, since phi preserves cardinality. In particular, if D contains an edge, no outside vertex can see both its endpoints, so every A is proper and this coloring works. If G has no k-coloring, D must therefore be independent.

Now assume D independent. For any nonempty C subset I, let phi cycle C and send all other indices to one element of C. If A is nonempty and A subset phi(A), equal cardinalities force A=phi(A) and phi restricts to a permutation of A. Every element of A must then belong to a cycle of phi; the only cycle is C, so A=C. Consequently if C is missing as a pattern there is a k-coloring. Thus every one of the 2^k-1 nonempty patterns occurs.

For an arbitrary nonempty B subset I let H_B be the induced outside graph on the union of X_S over nonempty S subset B. Let G_B be H_B together with the anchors indexed by B. If G_B admits a |B|-coloring, extend it by giving every anchor in I\B one of those colors (these anchors are independent and have no edges to G_B). Give each remaining outside vertex a color from a disjoint palette indexed by I\B, choosing an anchor it sees in that set. Any equally colored outside pair then shares that anchor. All mixed edges between the palettes are proper. This would give G a k-coloring. Therefore chi(G_B)>|B|. Since B is an independent dominating set there, giving B one new color and coloring H_B by an arbitrary adjacent anchor shows chi(G_B)<=|B|+1. Also chi(H_B)<=|B| by the latter coloring, and chi(G_B)<=chi(H_B)+1, so chi(H_B)=|B|.

In particular for distinct i,j, H_{i,j} is not independent. In H_{i,j} the doubleton type is isolated and singleton classes independent, so there is an edge between X_{i} and X_{j}.

## 2. Singleton-anchor exchange

Call a singleton class unique if |X_{i}|=1, with sole vertex u. Replacing d_i by u yields another independent dominating set D': u sees precisely d_i within the old set, and the only outside vertex that could lose its sole anchor is u itself, now an anchor. The removed d_i sees u. The new set has the same size k.

For any nonempty T subset I\{i}, all-pattern necessity on D' forces a vertex with neighbors precisely u and the old anchors indexed by T. It cannot be an old anchor (the removed d_i has no edge to an old anchor), and cannot see d_i, since it sees u, which is adjacent to d_i. It therefore belongs to X_T and is adjacent to u.

Thus a unique private vertex u has a neighbor in every nonempty pattern class avoiding i. Two distinct unique private vertices u,v, corresponding to i,j, must be adjacent by the pair-edge lemma. Every class with nonempty T subset I\{i,j} contains a neighbor of u and a neighbor of v, necessarily distinct (triangle-freeness). In particular all such classes have size at least two.

## 3. Multiplicity budget and exclusion of two unique classes

Let e=|V(G)|-k-(2^k-1), the sum of the excess sizes |X_S|-1. At most two singleton classes are unique: three unique singleton classes would force their three private vertices to be pairwise adjacent, a triangle. Thus e>=k-2, proving the first bound.

For the stronger bound assume k>=4 and e<=k-1. There must be a unique singleton, since otherwise the k singleton classes each contribute at least one excess vertex.

If two singleton classes i,j are unique, the exchange lemma gives e>=2^(k-2)-1. For k>=5 this is at least k, impossible. It remains to rule out two unique classes for k=4 and e<=3.

Name the four indices a,b,c,d and write u,v for the unique a,b vertices. The only doubled classes are necessarily c,d,cd, and each has size two: they exhaust the available three excess vertices. All other classes have size one. Let x be the ab vertex. The c class consists of w0,w1, where w0 sees u and w1 sees v by exchange. Because uv is an edge, these vertices are distinct, and the cross edges u-w1 and v-w0 are absent.

Consider H_{abc}. By the hereditary lemma it has chromatic number three. In this induced graph the ac vertex can see only v, the bc vertex only u, and the abc vertex is isolated, because edges join disjoint patterns. Removing these leaves/isolates preserves non-bipartiteness. The remaining graph on u,v,w0,w1,x has only the edges w0-u-v-w1 and the possible edges x-w0,x-w1. Both latter edges are necessary for non-bipartiteness. Hence x sees both c vertices. Applying the same argument to H_{abd} shows that x sees both d vertices. No c-d edge is then possible by triangle-freeness, contradicting the pair-edge lemma. This rules out two unique singleton classes for every k>=4 under the stated budget.

## 4. Exclusion of one unique class

The sole remaining possibility is one unique class a={u}. Exactly k-1 excess vertices are necessary for the other singleton classes, so each has exactly two vertices and every nonsingleton pattern is unique.

For each j!=a, exchange says u sees at least one vertex of X_j. Suppose it sees both. Replace d_a by u. The removed anchor d_a is now the sole private vertex of u: it sees u and no other anchor, and any other private vertex of u would have belonged to the old outside and seen no old anchor except d_a, making it the old unique vertex u, which is now an anchor.

Also, the unique vertex in X_{a,j} is private to d_j in the new set. It cannot see u because both see d_a. Conversely a new private vertex of d_j cannot be the removed d_a, and must have been in X_j or X_{a,j} before exchange, since its old pattern has no other index. Both vertices of X_j see u, excluding that possibility. Thus d_j now has a unique private vertex. This produces two unique classes in a size-k dominating set of the same graph with the same excess budget, already ruled out.

It follows that each other singleton class has exactly one vertex adjacent to u and exactly one residual vertex r_j nonadjacent to u. Every nonsingleton pattern avoiding a is unique, so its vertex is adjacent to u. Partition the outside vertices into N(d_a), those remaining in N(u), and the residual set R={r_j:j!=a}. The first two parts are independent because they are contained in neighborhoods of vertices in a triangle-free graph. Give them two distinct colors.

The graph on R has k-1 vertices and is triangle-free. Since k>=4 it is not complete; color a nonadjacent pair together and all others individually, using at most k-2 colors, distinct from the first two. Each r_j is adjacent to exactly d_j among the anchors. Color d_j by a different color in the k-2 palette (which has at least two colors); d_a can have any such color. The anchors are independent. This yields a proper k-coloring of G, a contradiction.

Thus e>=k, proving |V(G)|>=2^k+2k-1. Notice that the lower bound assumed only an injective size-k dominating set and non-k-colorability, not that the set was independently known to be minimum.

## 5. Exact upper constructions

For every finite triangle-free graph H, chi(H)<=gamma(H)+1: if a size-k dominating set is not independent the palette proof above gives k colors; if independent give it one extra color and each outside vertex the color of an adjacent anchor.

The Mycielski graph M(H) has the original vertices, independent shadows u' of each original u, and an apex adjacent to all shadows. Originals retain their old edges, and each shadow sees precisely its original's old neighbors among originals. It is triangle-free whenever H is. A proper coloring of H extends with one extra apex color. Conversely in a coloring of M(H) recolor each original with apex color by its shadow's color. No adjacent pair of originals both had apex color, and a recolored original cannot conflict with an unchanged neighbor because its shadow is adjacent to that neighbor. The result is a coloring of H omitting the apex color, proving chi(M(H))=chi(H)+1.

An old dominating set together with the apex dominates M(H), so gamma(M(H))<=gamma(H)+1. If chi(H)=gamma(H)+1, the preceding general bound forces equality for gamma(M(H)) as well. Iterating from K2 gives gamma=k, chi=k+1, order 3*2^(k-1)-1. For k=2,3 the first lower bound agrees, and for k=4 the strengthened lower bound equals 23, the order of M(M(M(K2))). For k=1, a graph of chromatic number two has at least two vertices and K2 suffices.

## 6. Kernel-checked scope and exact reproduction

The formalization uses actual arbitrary finite simple triangle-free graphs on Fin n, not an enumeration of selected graph instances. The hypotheses are symmetric irreflexive adjacency, absence of triangles, an injective Fin k dominating-set enumeration, and the absence of a proper Fin k coloring. Cardinality arguments in the four-anchor proof count the actual graph vertices partitioned into all 16 bit patterns, including the zero-pattern anchor set. The re-enumerations are genuine permutations. The hereditary triple argument is implemented by an explicit proper 3-coloring when one of the required edges is missing. Both the swap and the final residual coloring are constructed universally.

The main theorem `FinishFour67.order_four_lower` proves that every such graph with four anchors and no four-coloring has at least 23 vertices. `Mycielski67.order_four_exact` proves `IsMin HasFiveFour 23`, where `HasFiveFour n` asserts existence of symmetric irreflexive triangle-free adjacency on Fin n with actual chromatic minimum 5 and ordinary domination minimum 4. The proof includes existence at 23 and universal minimality, plus the general iterative Mycielski construction with exact invariant minima. The general all-k strengthened lower bound in Sections 3–4 is mathematical prose, not claimed formalized in full; the general all-pattern counting and exchange lemmas are kernel checked.

Exact source blobs (all in [sims](../sims/)):

| Module | Git blob | Named axiom reports |
|---|---|---:|
| ColorPattern67.lean | d84dfa93034183b54c6211a34e31f7ee7c5e7789 | 6 |
| ExtremalPalette67.lean | 2d6d54ae8a7847a1dc20838c6bde1693a399922b | 7 |
| OrderFour67.lean | 27e445905c20a4b1bd77c57bb3f088e3133a19f9 | 7 |
| OrderFourSharp67.lean | e545f2e034a7254185478a502bbbe8aa753ed9ed | 5 |
| OrderFourFinish67.lean | 4ed284089bd87d1b33d5cf44dbd0f8cee0bd657e | 5 |
| MycielskiSharp67.lean | c8c90b1622cb4d886615abe7eaf22c21425b2489 | 7 |

Locally rebuilt in a fresh temporary directory with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). All 37 named axiom reports passed, with only subsets of [propext, Classical.choice, Quot.sound], including one axiom-free declaration. No sorry or native_decide. Only warning: an unused variable name in ColorPattern67.lean. Run from the problem's sims directory:

```sh
set -e
build=$(mktemp -d)
for mod in ColorPattern67 ExtremalPalette67 OrderFour67 OrderFourSharp67 OrderFourFinish67 MycielskiSharp67; do
  LEAN_PATH="$build" lean --error=hasSorry -o "$build/$mod.olean" "$mod.lean"
done
```

Priority: the known ordinary-domination bound and its extremal case are studied by Dutton, *Coloring and Domination of Vertices in Triangle-free Graphs*, JCMCC 111 (2019), 137–143. The full article remains inaccessible to our previous source checks; it may already contain or imply these conclusions. The exact numerical theorem is proved, not claimed novel or counted as a distinct solved original problem. Independent review of the companion and a full-text comparison are welcome.
