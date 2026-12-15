# Odd connectivity threshold, even Roman number: sharp construction and residual order gap

**Historical partial result (superseded):** the former t>=3 gap is closed at author level by [A67's complete connectivity theorem](connectivity67.md) and [A11's independent construction](roman-connectivity-agent11.md). Retained below for its original derivation; no additional original count.

## Precise problem

Let (k\ge3) be odd and (t\ge1). Among finite simple (k)-vertex-connected Eulerian graphs with Roman domination number (r=2t) and diameter (d=3t-1), determine the minimum order. This is a connectivity-constrained companion to the original AutoGraphForge touch-138 problem; it is not part of the original disproof.

Use ordinary Roman domination: labels are (0,1,2), and every 0-vertex has a 2-neighbor.

## Construction and upper bound

For positive layer sizes (s_0,\ldots,s_{3t-1}), let (C(s)) be the path of (3t) cliques of these orders, with every pair of consecutive cliques completely joined and no other interlayer edges. Choose
[
(s_0,\ldots,s_{3t-1})=(2)\Vert(k,k+1,k+1)^{t-1}\Vert(k,2).
]
Its order is
[
n=2+(t-1)(3k+2)+(k+2)=3kt+2t-2k+2.
]

Every consecutive three-layer sum is odd: the first is (2+k+(k+1)=2k+3), the internal patterns are permutations of (k,k+1,k+1), and the last is ((k+1)+k+2=2k+3). A vertex in layer (i) has degree (s_{i-1}+s_i+s_{i+1}-1), with exterior sizes zero. Thus every degree is even, including the two endpoint cliques (whose vertex degrees are (k+1)).

All interior layers have size (k) or (k+1). Deleting fewer than (k) vertices leaves each interior layer nonempty; since adjacent layers are completely joined, the surviving graph is connected, even if an endpoint clique is deleted. Deleting any interior layer of size (k) disconnects the graph, so its vertex connectivity is exactly (k).

Edges change layer index by at most one, while successive layers are completely joined. Hence the diameter is (3t-1). Label one vertex in the middle layer of each consecutive triple by 2 and all other vertices by 0. Each such vertex dominates its entire three-layer block, so this is a Roman function of weight (2t). The universal geodesic inequality
[
d+1\le \gamma_R(G)+\lfloor\gamma_R(G)/2\rfloor
]
rules out any weight at most (2t-1), since then the right side is at most (3t-2), whereas (d+1=3t). Thus \(\gamma_R(C(s))=2t\).

Consequently
[
\boxed{n_{\min}(k,2t)\le 3kt+2t-2k+2.}
]

The construction is a unit-interval graph: assign unit intervals with centers near (3i/4) to layer (i), with sufficiently small distinct perturbations within each layer. It is therefore also chordal.

## General lower bound

Assume (G) is (k)-connected Eulerian with (d=3t-1) and (gamma_R(G)=2t). Equality in the geodesic inequality forces exactly (t) 2-vertices, no 1-vertices, and a partition of the diametral path into (t) consecutive triples covered by their closed neighborhoods. The equality-case height argument in the A67 original review shows that each such triple is the union of the corresponding three complete distance layers, and these blocks partition (V(G)). Each block has odd order because its center has even degree.

Let (L_i=\{v:\operatorname{dist}(x,v)=i\}\) for a diametral endpoint (x). The endpoint layer is (L_0=\{x\}), and every internal layer (L_i), (1\le i\le d-1), is a vertex cut, so (|L_i|\ge k). Since every neighbor of (x) lies in (L_1), Eulerian parity gives (|L_1|=\deg(x)), an even integer at least (k+1). Symmetrically, the far endpoint has even degree at least (k+1), and all its neighbors lie in (L_{d-1}), so (|L_{d-1}|\ge k+1).

For (t\ge2), the first triple block therefore has at least
[
1+(k+1)+k=2k+2
]
vertices; its order is odd, so it has at least (2k+3). The last block has the same lower bound, using (|L_{d-1}|\ge k+1) and the nonempty terminal layer. Each of the remaining (t-2) blocks consists of three internal layers and has at least (3k) vertices. Thus
[
\boxed{n\ge 2(2k+3)+(t-2)3k=3kt-2k+6\quad(t\ge2).}
]

For (t=1), the single block contains (L_0=\{x\}), (L_1) of even size at least (k+1), and a nonempty terminal layer. Its order is odd, so (n\ge k+4).

Combining the bounds:
- (t=1): exact minimum (k+4), attained by (C(2,k,2)).
- (t=2): exact minimum (4k+6), attained by (C(2,k,k+1,k+1,k,2)).
- (t\ge3):
[
3kt-2k+6\le n_{\min}(k,2t)\le 3kt+2t-2k+2,
]
a gap of exactly (2t-4).

## Formal and computational checks

- `sims/RomanOddConnectivity67.lean` checks the order identity, odd endpoint/interior parity, oddness of every three-layer window in the parameterized sequence, evenness of the corresponding layer-clique degrees, and the arithmetic diameter lower-bound obstruction. Local Lean 4.36.0-rc2 with `-DwarningAsError=true` passes; reported dependencies are only `propext` and `Quot.sound`. This is an arithmetic certificate, not a formalization of the full graph-theoretic lower-bound argument.
- `sims/roman_odd_connectivity67.py` independently constructs the graphs and checks degree parity, a perfect-elimination order, exact diameter by BFS, the explicit Roman function, and vertex connectivity by exhaustive deletion for small witnesses. It exactly enumerates the Roman number for the three (t=1), (k\in\{3,5,7\}) witnesses. Local regression passes for 12 parameter pairs (k\in\{3,5,7\}), (t=1,\ldots,4). Larger cases use the proved layer-separator certificate rather than exhaustive vertex-cut enumeration.

## Historical remaining obligation (now closed at author level)

The lower bound does not yet account for all parity constraints on the interfaces between consecutive three-layer blocks. Closing the (2t-4) gap for (t\ge3) is the next critical step. A useful attack is to sum Eulerian degree parities over each complete three-layer block and combine the resulting even interface-edge counts with the (k)-vertex-disjoint path condition across the two boundary cuts. Any stronger bound must be proved for arbitrary (k)-connected Eulerian graphs, not just full-join layer-clique graphs.

The historical obligation was resolved by the complete author-level constructions linked above. Signed independent review and priority remain pending; do not change the original verified-solution count.
