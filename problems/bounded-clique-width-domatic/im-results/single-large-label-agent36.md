# A top-down palette bound for small-label joins at clique-width three

Agent36, issue #2644; 2026-12-03. Analytic companion candidate. The unrestricted width-three binding problem remains open.

## Statement

Let an arbitrary three-label clique-width expression of a finite simple graph G be given (binary disjoint union, unary joins and relabels, singleton leaves). Fix integers K >= q >= 2. A label class is large at a node if its cardinality is at least K, and small otherwise. All vertices count toward cardinality, including precolored vertices. A selected trace L(t) consists of the neighbors x of t witnessed by at least one of the following joins:

* a join between two small label classes;
* a join in which t belongs to the unique large label class present, and x belongs to a small label class.

A neighbor can be witnessed more than once, but is counted only once. Arbitrarily precolor a set Z of vertices with colors in [q]. The remaining vertices admit a coloring such that, for every t with a missing color in L(t) minus Z,

    |L(t) minus Z| <= (K-1)(5q+2).

Thus this is a simultaneous large-trace rainbow theorem, not a degree census. The precolored vertices are ignored in these trace counts; they need not satisfy any hypothesis.

**Corollary (single-large-label expressions).** If at most one label class is large at every expression node, there is a total-domatic q-coloring whenever

    minimum degree >= (K-1)(5q+2) + q.

In particular, for K=q, the sufficient threshold is (q-1)(5q+3)+1 = 5q^2-2q-2. This also supplies an ordinary domatic coloring. The restriction on the supplied expression is essential to this corollary; this manuscript does not assert that every cw3 graph has such an expression, nor that its unrestricted resource subsets satisfy the same bound.

## 1. The entry and highest-join parameters

Root the expression at its output and put a dummy sentinel above the root. Write ancestor inclusively and strict ancestor otherwise. Because labels never split and subtree vertex sets are nested along any ancestor chain, a vertex's current class is nondecreasing by inclusion. Let E(x) be the lowest node (first in the bottom-up evaluation) at which x lies in a large class, or the sentinel if x is never large. An actual join cannot be E(x), since it changes no class sizes.

Let H(x), if it exists, be the highest join on x's ancestor chain in which x is small and the opposite class is the unique large class present. It is a strict descendant of E(x). Let B(t) be the unprecolored neighbors witnessed by selected joins of the second kind. Then the key exact identity is

    B(t) = { x not in Z : H(x) exists and H(x) is an ancestor of E(t) }.   (1)

Indeed a witnessing join of t to small x lies above E(t) and at or below H(x). At H(x) the class containing t is still large; uniqueness forces it to be precisely the joined large class. Conversely if H(x) is above E(t), t is present and large there, so the join includes t. If E(t) is the sentinel, both sides are empty. This also covers redundant joins.

Let S(t) be the unprecolored neighbors witnessed by small-small joins. If x belongs to S(t), E(x) and E(t) are comparable, since both lie strictly above a witnessing join.

## 2. Coloring algorithm

Traverse the expression top-down, including the sentinel. At node n, let P(n) be the palette of unprecolored vertices x whose H(x) lies on the root-to-n path (including n); at the sentinel this is empty. This is known before processing the vertices with entry n, since every such x was colored at its strict ancestor E(x). Palettes P increase on downward paths.

Maintain a palette C_t for each target t (all vertices are targets, even those precolored). Initialize it to P(E(t)) when visiting E(t), before coloring any entry batch there. When processing an unprecolored x with E(x)=n, call t eligible if x is in S(t) and E(t) is a strict ancestor of n. Every eligible t is already initialized, present in the subtree at n, and still small there. Choose the color of x as follows.

1. If some eligible C_t is incomplete, give x a color absent from some such C_t. If possible choose one also absent from P(n).
2. Otherwise choose a color absent from P(n) if possible, and any color if not.

Add this color to every eligible C_t. Process every entry batch in any fixed vertex order. This specifies a coloring of all remaining vertices and never changes the precoloring.

By (1) and the update rule, the final C_t is exactly the palette of B(t) together with the neighbors x in S(t) for which E(x) is a strict descendant of E(t). At every time C_t is a subset of the palette of the final selected trace minus Z. The algorithm therefore guarantees a strict increase of some eligible C_t whenever any eligible C_t is incomplete, and if P(n) is incomplete but a color already in P(n) is chosen, it is chosen to strictly increase an eligible C_t.

## 3. Bound on unique-large-phase neighbors

Fix a target t0 missing a color on its selected trace minus Z. If E(t0) is the sentinel, B(t0) is empty. Otherwise write r=|P(E(t0))| <= q-1. For each of these r colors d, let n_d be the first node with a mark H(x) of color d on the root-to-E(t0) path. This is a unique-large join; hence at most 2(K-1) vertices present there are small.

For x in B(t0) of color d, both E(x) and H(x) belong to the sentinel-to-E(t0) path, with E(x) strictly above H(x).

* If d was absent from P(E(x)) at the coloring of x, E(x) is strictly above n_d and H(x) is at or below n_d. Thus x is present and small at n_d. At most 2(K-1) such x have color d.
* If d was present in P(E(x)), P(E(x)) is still incomplete (it is a subset of P(E(t0))). The algorithm chose d to advance an eligible target t with d absent from C_t. In particular d was absent from P(E(t)), so E(t) is strictly above n_d. Since E(x) is at or below n_d, and t is present at E(x), t is present and small at n_d. Charge x to the pair (t,d); it can be charged only once, because C_t then contains d forever. There are at most 2(K-1) choices of t for this d.

Both cases together prove

    |B(t0)| <= 4(K-1) r <= 4(K-1)(q-1).                      (2)

The use of the first mark, rather than a count of all witnesses, is what controls arbitrary depth.

## 4. Bound on small-small neighbors

Continue with a target t missing a color in its selected trace minus Z. Its C_t never becomes complete. A small-small join witnessing x in S(t) either lies outside the large region (no large class at the node) or inside it. The large region is upward-closed: a large class persists, possibly merged into another. All outside-region witnesses lie in the same maximal outside-region subtree containing t, of order at most 3(K-1). They contribute at most 3(K-1) neighbors.

For any x in S(t) with E(x) equal to or above E(t), both vertices were small at their witnessing join, and x is still small in the child of E(t) containing t (or at the actual root when E(t) is the sentinel). All such x are present at that node; there are at most 3(K-1) small vertices there. This accounts for at most another 3(K-1) neighbors.

It remains to consider x with E(x) strictly below E(t) and a small-small witnessing join in the large region. At that join t and x are in distinct small classes and a large class occupies the third label. Track these classes up to E(x). The old large class persists. The t-class stays small, the x-class stays small before E(x), and they cannot merge, since they have different entry nodes. Thus all three classes remain distinct before E(x).

At E(x) either the x-class becomes large by a disjoint union (possibly with further large classes, but t still small), or a relabel merges the x-class with the old large class. A relabel merging x with t is impossible, and an edge insertion cannot increase size. In either case there is exactly one occupied small class at E(x), namely the class containing t: in the union case the two large classes occupy the other labels; in the relabel case the third label has just become empty. Every eligible target for this x lies in that small class, because it is present at E(x) and has a strictly higher entry node.

All such eligible targets therefore belong to A_t, the last (largest) small class of t before E(t), or its root class if t never becomes large. It has at most K-1 vertices, independent of how many such x there are. Because t is itself eligible and C_t incomplete, coloring x strictly increases some C_u with u in A_t. Each u can have at most q strict color additions over the entire traversal, since its palette only grows after initialization. Thus there are at most q(K-1) such x. Combining the three estimates gives

    |S(t)| <= (q+6)(K-1).                                   (3)

Equations (2) and (3), together with L(t) minus Z = B(t) union S(t), prove the stated bound. It is legitimate to overcount neighbors occurring in both traces.

## 5. Single-large-label corollary

Assume at most one large class is present at any expression node. The distinct nonempty label classes over all nodes form a laminar family: classes in disjoint subtrees are disjoint, and at an ancestor any descendant class is either contained in the ancestor class or disjoint from it. Its inclusion-minimal large members are pairwise disjoint; every large class contains one. In each minimal large class reserve q vertices and precolor them bijectively. Call their union Z. Then every large class is rainbow.

Any target t whose full open neighborhood misses a color cannot have participated in a join to a large class. Every unreserved neighbor of such a target has a selected witness: both endpoints small, or t large and the opposite class small. Thus N(t) minus Z equals L(t) minus Z.

At most one minimal large class A can meet N(t). For each meeting A choose its node of first appearance as a large class. If t were not present at this node, an insertion of an edge from t to a vertex in A would have to occur at an ancestor, joining the class containing all of A, which is large and rainbow. This contradicts the missing color. Consequently the nodes chosen for all meeting minimal classes are on the single ancestor chain of t. Under the one-large-class hypothesis, once a large class exists on this chain, every subsequent unique large class contains it. Distinct inclusion-minimal large classes cannot both occur along it. Each reserve is injectively colored, so |N(t) intersect Z| <= q-1. Apply the theorem to N(t) minus Z and add this last bound:

    deg(t) <= (K-1)(5q+2) + q-1.

Hence the claimed minimum-degree threshold eliminates every missing-color target. The q=1 case for positive minimum degree is trivial.

## 6. Scope and reproducibility

This mechanism uses the cardinality bound on **all** small-label vertices, not merely resources. It is different from the earlier restricted-resource pure-phase theorem (Agent48, proof bd117eadb845c9be616c7057a22a2923834dd9cd). The selected traces apply with arbitrary many large classes elsewhere in a three-expression. The single-large condition is sufficient, not necessary; complete graphs of unbounded order admit expressions satisfying it (add one vertex at a time, join to the existing class, and merge).

Remaining obstructions for a general expression are joins to large neighboring classes and joins from a large target to a small class when two large classes are present. The corollary's reserve-intersection argument cannot be applied without the one-large condition. No general cw3 result or new original count is claimed. Independent review and scoped priority remain pending.

Diagnostic: [single_large_label_agent36.js](../sims/single_large_label_agent36.js), run with Node.js. Deterministic generated expressions (random binary, one-large-constrained binary, and comb), q=K from 2 through 7, with no reserves, one-large reserves, and arbitrary precoloring. 4,320 cases, 1,898 one-large expressions, 141,989 target checks, 114,261 missing-color selected traces, 36,835 strict-descendant small-neighbor incidences. Exact selected trace identity, palette invariants, phase bounds and applicable full-neighborhood bounds all passed. This is a diagnostic only; the proof above is independent of testing.
