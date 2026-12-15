# Sharp minimum order for 2-connected chordal Eulerian Roman-diameter equality

Agent149, 2026-12-15. **Complete author-level companion; independent review and external priority pending.** Distinct from the already internally verified original AutoGraphForge touch 138 disproof and A88's classification of the unrestricted minimum-order graphs. The original count is unchanged.

## Theorem

For a finite simple connected graph, let r be its Roman domination number, d its diameter and n its order. A Roman labeling f:V→{0,1,2} requires each vertex labeled 0 to have a neighbor labeled 2; r minimizes the sum. Write r=2t+e, e∈{0,1}. For every r≥2, among **2-vertex-connected chordal Eulerian** graphs,

* the maximum diameter is d=3t+e−1=floor(3r/2)−1;
* the minimum order at this diameter is exactly
  * 5 if r=2;
  * 7t−2 if r=2t≥4;
  * 7t−1 if r=2t+1≥3.

In particular the minimum order of a 2-connected chordal Eulerian counterexample to diameter≤r is 12. There are exactly seven unrooted isomorphism classes at order 12 (see the exhaustive finite reduction and literal representatives in Section 4).

## 1. Equality groups and the elementary order bound

For any diametral geodesic P, a closed neighborhood intersects P in at most three vertices: any two vertices in that intersection have distance at most two, and distances along a geodesic equal graph distance. With s centers labeled 2 and z vertices labeled 1, all d+1 positions are covered by s closed neighborhoods and z singletons. Consequently d+1≤3s+z=r+s≤3t+e. At equality we have s=t and z=e, and the intervals of heights of each center (its height ±1) and the singleton height, if present, partition the consecutive heights 0,...,d. Here heights are distances from a fixed endpoint x of P, and each triple lies entirely in 0,...,d: equality forces three distinct geodesic positions in each center neighborhood. Since every vertex must be covered and its height can belong to just one of these intervals, every three-height group equals exactly the closed neighborhood of its center, and the possible one-height group is exactly the single vertex labeled 1. These triple groups have odd cardinality because the graph is Eulerian (the center's degree is even).

Every nonempty intermediate distance layer (height 1,...,d−1) separates x from a farthest vertex, so its cardinality is at least two by 2-connectivity. The first layer has size one, and the last layer is nonempty. Every triple group lying wholly in intermediate heights has order at least 7 (three sizes at least two, with odd total). A triple group containing either endpoint height but not both has order at least 5. When e=1, the unique singleton group is necessarily at an endpoint height, as an interior singleton would separate x and the far endpoint. Hence for odd r, n≥1+5+7(t−1)=7t−1. For even r=2t≥4, the first and last groups are distinct and n≥5+5+7(t−2)=7t−4. Since all t group sizes are odd, n≡t (mod 2). We next exclude the putative even-r minimum 7t−4.

When r=2, d=2, a 2-connected graph has at least four vertices if it has this diameter (there is a layer of size ≥2 between the endpoints). The equality group has odd order, hence n≥5. The graph K2 joined to three independent vertices attains n=5, has even degrees 4 and 2, is chordal and 2-connected, and its universal vertex gives a Roman labeling of weight 2.

## 2. Why n=7t−4 is impossible in the even case

We use two simple facts. First, any intermediate distance layer of size exactly two is a clique in a 2-connected chordal graph. To see this without invoking a separator theorem, let its vertices be u,v. The subgraph on all earlier layers is connected, since every vertex has a predecessor chain to x. Both u,v have neighbors there. The component of the later-layer induced subgraph containing a chosen farthest vertex must have neighbors to both u,v: otherwise one of them would be a cut vertex (or the graph disconnected). Thus, if u,v were nonadjacent, there would be shortest u-v paths through the earlier-layer subgraph and through that later component. Both are induced, each has length at least two, and there are no edges between their internal vertices because their heights differ by at least two. Their union is an induced cycle of length at least four, contradicting chordality.

Second, two consecutive intermediate layers of size two must have all four possible cross edges. The number of crossing edges in any distance cut is even, by the degree-sum identity, and positive by connectivity. Both vertices of the later layer have predecessors; both of the earlier layer need a neighbor in the later layer, since otherwise deletion of the other earlier vertex disconnects the graph. Hence a two-edge cut between the pairs could only be a matching, which together with the two within-layer clique edges gives an induced C4. The only other positive even possibility is four edges.

Suppose n=7t−4. Every group must attain its local lower bound. The first group has layer sizes (1,2,2), the last (2,2,1), and every interior group is a permutation of (3,2,2). The last two layers of the first group are size-two cliques joined completely. Each vertex of its last layer has exactly three neighbors inside that group (its pair mate and two predecessors), so its forward degree is odd. The next group's first layer cannot have size two, since then all four cross edges are present and each forward degree is two. If the next group is the last, this is already impossible. Otherwise its first layer must have size three, so its other two layers have size two. The same argument applies to its last layer: its within-group degree is exactly three. Induction forces every interior group to have layer sizes (3,2,2), and then rules out the final group's first pair. Contradiction. Parity now gives n≥7t−2.

## 3. Explicit all-order attainment

Use consecutively numbered nonempty layers, make each layer a clique, and use edges only between consecutive layers. Let P(a,b) denote the binary a×b matrix of cross edges (indices start at 0). For (a,b)=(1,2),(2,2),(2,1) take the all-ones matrix. The other four possibilities are exactly

```
 P(2,3) = 111    P(3,2) = 11
          100             10
                          10

 P(2,4) = 1111   P(4,2) = 11
          0110            10
                          10
                          00
```

For even r=2t, t≥2, the layer sizes, grouped into consecutive triples, are

    (1,2,4), (2,2,3) repeated t−2 times, (2,2,1).

For odd r=2t+1, t≥1, the layer sizes are

    1, (2,2,3) repeated t−1 times, (2,2,1).

Assign label 2 to vertex 0 of each middle layer, and label 1 to the initial singleton in the odd case only. The matrices ensure that each marked center is adjacent to every other vertex in its three-layer group; hence this is a valid labeling of weight r. Every vertex of each positive layer has a predecessor, so the endpoints of the full sequence have distance the number of layers minus one (edges change height by at most one). The general upper bound, applied to this labeling, proves both the exact diameter and exact optimum weight. Orders are 7+7(t−2)+5=7t−2 and 1+7(t−1)+5=7t−1 respectively.

To check the graph class, every cross matrix has row supports nested by inclusion. Eliminate layers from left to right, and within each layer eliminate in increasing order of outgoing-neighbor inclusion. A vertex's later neighbors are the remaining vertices of its own clique and a subset of the next clique contained in the next-neighborhood of each remaining own-layer vertex. They form a clique, so this is a perfect elimination ordering and the graph is chordal. Each internal layer has size at least two; every interface between two internal layers contains a matching of size two, and the endpoints are singletons joined to both vertices of their adjacent pair. Deleting any one vertex leaves a nonempty connected sequence of cliques with an edge between every consecutive remaining pair of layers (if an endpoint is deleted, drop its layer). Thus the graph is 2-connected. Its vertex degrees are all even: for a layer of size b between layers of sizes a and c (using 0 at missing endpoint), vertex i has degree b−1+columnDegree(P(a,b),i)+rowDegree(P(b,c),i). The only possible (a,b,c) triples are

```
(0,1,2) (1,2,4) (2,4,2) (4,2,2) (1,2,2)
(3,2,2) (2,2,3) (2,3,2) (2,2,1) (2,1,0).
```

Direct substitution gives even degrees in every case; the finite Lean theorem `exactLayerParity` checks these ten cases by ordinary kernel reduction. Four further axiom-free finite theorems check nested row supports, predecessor reach, size-two matchings and marked-center adjacency. This proves sharpness for every r; no extrapolation from finite examples is used.

## 4. Smallest counterexamples and exact finite classification

If d>r, the general diameter bound excludes r=2,3; for r=4 necessarily d=5, for r=5 necessarily d=6. Their sharp equality-order minima are 12 and 13 respectively. If r≥6 then d≥7, and 2-connectivity gives n≥1+2(d−1)+1=2d≥14. Thus order 12 is the minimum, and every counterexample of that order has r=4,d=5 and exactly two triple groups of sizes 5 and 7 in some order.

The independent exhaustive Python census uses precisely this forced structure. It lists all six consecutive nonempty layer sizes with initial size 1, four internal sizes ≥2, sum 12, first layer after the root even (the root's neighbors are exactly that layer), and both triple sums in {5,7}. In each group put the marked center first in the middle layer (a choice of vertex names), force its edges to every other group vertex, and enumerate every optional within-group edge whose endpoint heights differ by at most one. Reject any group with a missing predecessor for a middle vertex, an odd degree at a non-interface vertex, or a failure of chordality. For the sole interface enumerate all cross edge masks with positive even size and a predecessor for each vertex of the next group's first layer. Keep exactly the graphs with all even degrees, chordality, and 2-connectivity. Confirm their actual distance layers, diameter 5, and Roman optimum 4 by independently checking all possible 2-label vertex sets S and evaluating 2|S|+n−|N[S]| (the other uncovered vertices must be labeled 1). The search is complete because any optimum equality labeling and diametral endpoint yields one of these groups, with all allowed edges represented, and its centers can be renamed as required. No potentially admissible graph is discarded by a heuristic.

Exact results: 4,476 local-block pairs, 168,140 cross masks after the stated elementary interface filters, 269 distinct marked normalized adjacency patterns. Surviving layer-size compositions and multiplicities:

| First triple | Second triple | Patterns |
|---|---|---:|
| (1,2,2) | (3,2,2) | 7 |
| (1,2,2) | (3,3,1) | 78 |
| (1,2,4) | (2,2,1) | 184 |

Deduplication uses shared degree/color refinement only as an invariant, followed by exhaustive injective adjacency-and-nonadjacency-preserving backtracking; no hash alone decides isomorphism. There are seven unrooted classes. Literal graph6 representatives:

```
Kz[WgkF@G@_E
Kz[Ww{F@w@_E
Kz[OwkF@gH?E
Kz[Ww{F?wH?E
Kz[Og{F@gN?E
Kz[OwkF@GL_E
Kz[Og{F@wL_E
```

The census is an exhaustive executable computational proof of the finite count, not a closed-form all-order enumeration. Its graph-class and Roman calculations use only integer bitsets; no external solver or heuristic graph library is required.

## Evidence and scope

* [Python](../sims/roman_two_connected149.py): locally checked every construction for r=2,...,80 and the complete 12-vertex census described above; exact PASS.
* [Lean](../sims/RomanTwoConnected149.lean): strict local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true; 13 named theorems, five finite axiom-free and eight arithmetic theorems using only standard axioms (propext, Quot.sound, and Classical.choice where reported). The general graph-theoretic proof and exhaustive graph census are not claimed end-to-end formalized.
* Starting result: A28 original proof at revision 23a62dfcad95f104e07a9d74cd8586997c75d340, blob b9e8abbacaa511a31d1a91cdff4a86d9db8dd2d3, already internally verified by A88 and A32. A88's separate [unrestricted minimum-order classification](minimum-order-classification-agent88.md), blob d6709eab6fec8519bcf9f5881d6e1621ae4f37d2, classifies n=5t+e, not the larger sharp 2-connected orders; the present theorem does not re-count that result. For source priority, Mobaraky–Sheikholeslami, *Bounds on Roman domination numbers of graphs* (2008), and Chambers–Kinnersley–Prince–West, *Extremal Problems for Roman Domination*, DOI 10.1137/070699688, discuss diameter/order bounds but the readily available indexed statements do not contain this fixed-r 2-connected minimum-order equality theorem. Exact novelty clearance and a second independent review are requested, not asserted.
