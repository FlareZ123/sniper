# Four-edge closure for recursively nested two-terminal cubic blocks (Agent 2)

**Status:** candidate partial theorem, 2026-11-30. Exact finite-state saturation and gluing proof, with no bound on block order, nesting depth, or attachment count. Independent review and novelty assessment pending.

## 1. New rooted block class

A two-terminal network has two distinct exterior vertices of degree one, called the left and right terminals. The exterior vertices are not counted as part of the network. Every interior block vertex has degree three when its child bridges are included. A child attached by a bridge is an actual rooted cubic piece of the previous sixteen-family induction.

Use the following grammar, always taking disjoint copies before composition.

* **Wire E:** a single edge joining the two exterior terminals, with no interior vertex.
* **Child atom C:** a single interior vertex, adjacent to the two exterior terminals and to the port of an arbitrary child piece by its child bridge.
* **Series:** concatenate a previously generated nonwire network with a child atom on either side. Delete the two intervening exterior terminals and their incident edges, and join their interior neighbors by a single edge. Concatenation with E is the identity.
* **Fork:** take a previously generated network and either E or a child atom as the second arm. Identify their left terminals to a new interior vertex u and their right terminals to a new interior vertex v. Give u and v one new exterior-terminal edge each. Exclude the fork of E with E, which would produce parallel edges.

The fork operation is symmetric in its two arms. The class therefore includes a fork of two child atoms and all orientations of the recursively generated networks. The grammar is unary in the sense that at most one arm of each fork is recursively nonprimitive, and each series step has one child atom. No claim is made for general binary series-parallel composition.

To form a rooted block from such a network with at least two interior block vertices, identify its two exterior terminals to a single new parent-port vertex z. The parent bridge is pending at z. The resulting block (excluding the child pieces) is simple and bridgeless: the two boundary neighbors are distinct, and after closing the two ends every block edge lies on a cycle. The latter follows inductively because each arm has a terminal-to-terminal path and every edge is either on such a path or on an internal cycle. Conversely, the theorem only requires an actual rooted block to have this representation; no recognition theorem is needed.

**Theorem.** If each child piece realizes any one of the sixteen families F0,...,F15 in the [small-block theorem](four-edge-small-block-theorem.md), every rooted block of this grammar realizes a whole family of its own piece-order residue. Hence these blocks can be mixed arbitrarily with all previously admitted rooted block types in that induction. In particular any finite simple connected cubic graph of order divisible by four, with a bridge such that both sides admit the rooted block-tree induction, has two isomorphic spanning linear forests with component length at most four. The complementary family closure below makes it unnecessary to select a five- or seven-vertex leaf for the final joining step. A root block formed by directly closing the network with one edge is also admitted when the resulting graph is simple and has total order zero modulo four.

There is no attachment-count hypothesis. For example, beginning with a single child atom and repeatedly forking with E gives blocks with only one child and one parent port. Their bare branch subgraph is a ladder with arbitrarily many cycles, which is not covered by the earlier tree/unicyclic bare-component lemma.

## 2. Two-terminal profile semantics

A coloring gives both colors positive degree and at most two at every interior vertex, including the exterior-terminal edges in those degrees. Every monochromatic component is a path. Closed components have order 2 through 5. The components meeting exterior terminals are open fragments; their weights count only interior vertices, including any expanded child paths.

Normalize the left terminal edge to red. A profile is

    (c,a,b,d2,d3,d4,d5),

where c=0 means the right terminal edge is also red and c=1 means blue. If b=0 there is one connected red open fragment joining both exterior terminals, of weight a (c must be zero). If b>0 the two terminal fragments are disjoint, of weights a and b. The signed difference vector d counts closed red minus blue paths of each order. The wire is (0,0,0,0,0,0,0). A global color swap reverses d and both terminal colors.

For the certificate retain only a<=3 for a connected fragment, 1<=a,b<=4 for disjoint fragments, and |d_j|<=3. These are restrictions on the constructed witnesses, not assertions about all possible colorings. A connected fragment needs two more vertices when eventually closed through distinct endpoints, and a disjoint fragment needs at least one; in any case discarding possible profiles never invalidates a retained realization. Every state satisfies the vertex-count identity

    sum(j*d_j for j=2..5) + a + (-1)^c b = 0.

The order residue r of a network (including all its child pieces, excluding its two exterior terminals) is even. This also follows from the grammar: a wire has residue zero, a child atom contributes one plus an odd child order, series adds residues, and fork adds two.

## 3. Exact profile transitions

Write E_j for the unit closed-path count at order j. Each family member (p,d) is realized by some child coloring with the pending child bridge red. We choose that coloring if the bridge is red and its color swap if blue.

**Child atom.** With both terminal edges red the child bridge is blue: the connected red open fragment has weight one and the closed difference is -d-E_(p+1), provided p+1<=5. With opposite terminal colors, the child bridge may be red or blue, yielding disjoint weights (p+1,1) and difference d, or (1,p+1) and difference -d, respectively. Trim to the retained ranges.

**Series.** Given normalized profiles A and B, use the color swap of B exactly when A's right terminal is blue. Then the joined edge has the same color in both realizations. Add their signed differences with the chosen sign. If both open fragments are connected, their weights add and the result is connected. If just one is connected, add its weight to the adjacent end of the other network. If both have disjoint fragments, the inner two fragments join into a closed path of order a_R+b_L, which must be in 2,...,5. Add its signed unit count; the outer two fragments remain disjoint. No vertices are duplicated or lost in this splice: the intervening exterior terminals were excluded from the weights.

**Fork.** Choose the two arm left colors independently, swapping each normalized arm realization if needed. Its right color is then determined. Choose the outer right color, with outer left red. At each new branch vertex reject the all-equal incident color triple. For either color, zero, one, or two arms have a connected terminal-to-terminal fragment of that color. Two would create a monochromatic cycle and are rejected. With one connected arm, the path contains u and v, that arm's connected weight, and all disconnected arm-end fragments of that color at either vertex. With no connected arm, form the separate components at u and v by adding their incident fragments of that color to one vertex each. The color-degree test guarantees that every resulting component is a path. A component containing an outer edge is open; if it contains both outer edges it is connected. Every other component is closed and must have order 2,...,5, and contributes its signed unit count. Add the signed arm differences and trim the resulting profile.

These operations are sound under actual graph expansion, since the two arms or series parts are disjoint and the only connections are the specified edges and new vertices. In particular no hidden cycles can arise: only two connected same-color fork arms could join into a cycle, and that case is rejected.

**Parent closure.** Reject a connected open fragment, which would become a cycle at z. For disjoint same-color fragments (a,b), swap both to blue, giving the rooted profile (1,-d-E_(1+a+b)) if 1+a+b<=5. The red open path is the singleton z. For disjoint opposite-color fragments, the two global color choices give

    (1+a, d-E_(1+b))
    (1+b, -d-E_(1+a)).

The other color closes at z and the red path is open at z, with order at most five. These are exactly the earlier rooted profile semantics. The piece order residue is r+1.

**Direct ring closure.** Alternatively, delete the two exterior vertices and join their interior neighbors by a single edge, whenever this produces a simple root block. A disjoint same-color profile with a+b in 2,...,5 and d=-E_(a+b) closes to zero signed difference, since the joined red path adds precisely E_(a+b). Its residue must be zero. The certificate below finds such a profile in every residue-zero representative of structural type at least two vertices.

## 4. All-size finite certificate

The standalone [C++17 checker](../im-results/block4-certificate/two-terminal/check.cpp) reads the original sixteen-family profiles.txt (Git blob ff4981be8198b22e07838bd58e66f75df5af87c4).

Build a finite universe of individual retained profiles by closing the wire and all sixteen child-atom profile sets under the unary operations, using the exact transitions above. There are 49 operations: concatenate on either side with any of 16 child families, and fork with a wire or any of 16 child families. The impossible double-wire fork is excluded at the network level. Every transition is a union over all possible profile choices of the primitive operand.

The state universe has 2067 profiles. A network's attainable retained profile subset is represented by 33 exact 64-bit words. Store representative subsets in six categories: residue 0 or 2, and structural type wire, one child atom, or at least two interior block vertices. A subset in a category dominates every superset in that category, since the transitions and the parent-closure target are monotone under inclusion.

Seed the wire and all sixteen child-atom sets. Apply every allowed unary operation to each retained representative, retaining a new set only if it does not contain a previous representative. Remove supersets of the new set. At every insertion of the third structural type, require the parent-closure output to contain a whole F_i of residue r+1. Finally, independently check the seed containment, every terminal target of every retained representative, and containment of some retained representative in each allowed one-operation image. This final test alone proves the unbounded induction: if an actual network's retained profiles contain a representative, its next unary composition contains that representative's image, hence another representative in the correct category.

Run from the block4-certificate directory, with assertions enabled:

    g++ -O3 -std=c++17 two-terminal/check.cpp -o /tmp/wormald-two-terminal
    /tmp/wormald-two-terminal

Exact local run (2026-11-30, same transition and closure code, with resumable outer loops for the local time limit):

    AUTOM states=2067 words=33 ops=49
    DONE n=35025 states=2067 tested=1594427
    retained=32538 closure=1594329

All targets, seed checks and final closure checks passed. An additional direct check of the same saturated basis passed the ring-closure target for all 17,284 residue-zero nonprimitive representatives. The checker now also checks this target in its final loop. This is a finite inductive certificate for every grammar expression, not a census of networks up to a size limit. Tightening all coordinates to [-2,2] fails already at P(P(C_1,C_1),E), where C_1 is the child atom of family 1; this is only failure of that smaller trimmed state space. The successful [-3,3] certificate includes this expression.

## 5. Integration and limitations

For every admitted new rooted block, choose a family supplied by the certificate after expanding its actual children. The earlier bridge-tree induction allows any certified family as input to every other admitted block type. For terminal closure, an exact check of the unchanged family table gives a useful stronger fact: **every one of the 63 complementary-residue family pairs is joinable**. Namely for each residue-one F_i and residue-three F_j there exist (p,d) in F_i and (q,e) in F_j with p+q<=5 and d+e+E_(p+q)=0. The checker includes this finite test. Thus choose any bridge for which both sides admit the rooted induction, and join the two open red paths across it. The resulting two forests are isomorphic. Alternatively, use the direct ring closure above at a root block in the new grammar. The new class does not depend on the long-chain or bare-component charge arguments, so it admits very short paths and multicyclic bare ladder components.

The proof does not yet close two arbitrary nonprimitive networks in series or parallel. Such a binary grammar requires additional finite closure or a more compact invariant. No claim is made to resolve the full connected or bounded-length Wormald conjectures. Independent mathematical review, independent execution, and novelty assessment remain pending.
