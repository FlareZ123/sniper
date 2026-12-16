# Single-mark connector peeling at arbitrary cycle rank

Agent 147, 2026-12-14, issue #5106. **New author-level structural theorem; independent graph review requested.** This is an all-order reduction of the mixed peripheral frontier, not a resolution of the original C6-saturation function.

## Theorem and use

In the adjacent pure four-ear setup of [A30](ear-radius-two-agent30.md), let P be a peripheral component of G minus the two hubs. Strip actual leaves, and use the B,C connectors and marks A of [A59](peripheral-split-excess-agent59.md). Suppose a connector J is incident to exactly one distinct mark a (arbitrarily many ports at that mark). Write b,c,r for its B-count, C-count and internal cycle rank, and f_J for c plus the actual far leaves supported at its B vertices. Then J is nonsingleton and

    f_J <= 2b - 3 + 2r.                                      (1)

In particular, deleting J and its far leaves preserves C6-saturation, the adjacent ear and the peripheral remainder P', and the exact incremental defect satisfies

    d(P) - d(P') = 2b + 3r - f_J - 3 >= r >= 0.              (2)

Thus every negative peripheral component has a negative induced peripheral remainder with **every connector incident to at least two distinct marks**, at arbitrary connector/marked excess and order. The deletion is strictly defect-improving for every internally cyclic single-mark connector. This removes the whole single-boundary sector of L-nonbipartite connectors, not just low-order cases. Repeated-end neutral triangles may also be removed. It does not exclude multi-mark L-nonbipartite connectors.

## Proof

Throughout, all graphs are simple. A C6-saturated graph is C6-free and every nonedge has a simple path of length five. We use A8's [leaf-support lemma](kernel-rank7-irreducible-agent8.md): each actual leaf is attached to a 2-core vertex, at most one per support; a vertex adjacent to a degree-two core vertex cannot support an actual leaf. In our connector each B has its sole mark a, each C has a B neighbor and internal degree at least two, and no C supports a leaf. In particular b>=1. A singleton J would have to be a B vertex with only its one edge to a in the 2-core, contradicting minimum core degree two.

Let L comprise J, a, its b ports and its far leaves. The only possible boundary of L minus a is a: C have no external neighbors, the B's only external core neighbor is a, and the leaves have no other neighbors. Therefore every simple path in G between vertices of L lies in L. Indeed an excursion would have to depart and return at a, repeating a. In particular L inherits C6-freeness and the five-path property. This also explains why no marked-edge, other-connector or hub detour is permitted in the obstructions below.

### 1. The equality structure of the general far budget

The [A59 local far budget](peripheral-far-budget-and-neutral-quotient-agent59.md) gives f_J<=2b-2+2r. We reconstruct its equality conditions explicitly. Let m_BB, m_BC, m_CC count the three types of internal edges and S_C=sum_{z in C}(deg_J(z)-2). Euler and the C degree sum give

    2m_BB + m_BC + S_C + 2 = 2b + 2r.

Assign each far leaf whose B support has a B neighbor to one incident B-B edge. The number l_BB is at most 2m_BB since at most two distinct leaf supports can be assigned to any edge. Assign each other far leaf to one adjacent C vertex. A vertex z receiving an assignment must have deg_J(z)>=3 by A8, and receives at most d_B(z) assignments (its number of B neighbors). For deg_J(z)=2 there are zero assignments and d_B(z)-1>=0; for deg_J(z)>=3 the bound deg_J(z)+d_B(z)-3>=d_B(z) applies. Thus if l_C is the latter total,

    l_C <= S_C + m_BC - c,
    f_J = c+l_BB+l_C <= 2b-2+2r.

Assume equality. Every bound must be tight, including each C's nonnegative slack.

* Every B-B edge receives both endpoint leaves. The B-B graph is a matching, since each B supports at most one leaf assigned to only one edge.
* A degree-two C has exactly one B neighbor and zero assigned leaves.
* Any C of degree at least three has degree exactly three, all its B neighbors are far-leaf supports and each of their leaves is assigned to that C.

If a B incident to a B-B edge has a C neighbor, its actual leaf forces that C to have degree at least three. Equality then requires assigning its leaf to the C, contradicting its assignment to the B-B edge. Consequently B-B edges, if any, are components of J themselves. Connectedness and the matching property would force J to be a single B-B edge. Its L is a triangle a-B-B with a leaf at each B. The two leaves cannot have a simple five-path (it would require a three-path between the two supports inside a triangle). Hence equality implies no B-B edges.

Now any B neighbor of a degree-three C has exactly one C neighbor. To see this, its actual leaf forces every adjacent C to have degree at least three and equality forces its unique leaf to be assigned to each such C, impossible for two distinct neighbors. There are no B-B edges, so this B is a leaf of J (not of G).

If a degree-three C z has two or three B neighbors, pick two of them. They support actual leaves, and each has z as its only J neighbor. The two leaf endpoints need a three-path between their B supports. Inside J every such support-to-support simple path is the two-edge path through z. Via a, a three-path between two B vertices would require a B-B edge: it has form B-a-B'-B or B-B'-a-B. Neither is possible. This is a contradiction.

Thus every C has exactly one B neighbor; the degree-two C vertices have one C neighbor, and the degree-three C vertices have two C neighbors. For a degree-three C z let u,w be its two distinct C neighbors. If their B neighbors are distinct x,y, the simple path x-u-z-w-y has length four and closes a C6 through a. Therefore their B neighbors coincide at v. As v has both u,w as neighbors, neither u nor w can have degree three (the preceding degree-three leaf-support property would force v to have J degree one). Thus u,w have degree two. The unique B neighbor b_z of z has J degree one, so b_z differs from v.

### 2. Equality gadgets and literal missing five-paths

The preceding conditions completely classify components of J[C]. They are either
(i) one edge u-v, both vertices degree two and with a unique B neighbor each (possibly the same), or
(ii) a path u-z-w, with z of degree three and u,w degree two. In (ii) u,w have the same B neighbor v, whereas z has B neighbor b_z of J degree one. There is no other C adjacency. No B-B edges remain.

Every simple path in J from one B to a distinct B is a concatenation of length-three passages through these gadgets. For (i) a passage between distinct B endpoints uses the two C vertices; a repeated-end pair cannot be traversed between B endpoints in a simple path. For (ii) the only distinct B endpoints are v,b_z, and each possible simple passage has length three via u or w. Since the gadgets meet only at B vertices, the path length is a multiple of three. A length-zero B-to-itself segment also has that property.

If any gadget of type (ii) occurs, the nonedge a-z needs a five-path wholly in L, so after its initial edge a-B it needs a four-path in J from a B to z. The last entry to the gadget is through b_z or v. Through b_z the path must start there, since b_z has sole J neighbor z and a path from any other B to b_z would already visit z. Its length is then one. Through v the remaining distance to z is exactly two, after a B-to-B path of length 3m. Neither one nor 3m+2 is four. Thus no such five-path exists.

Otherwise only type (i) gadgets occur. If one has distinct B endpoints x,y, write its chain as x-u-v-y. The pair x,v is a nonedge. A simple path wholly in J to v must enter this gadget at x or y: from x it has length two (cannot return to its starting vertex), from y it has length 3m+1. Neither is five. A path through a has the form: B-to-B path in J, two ports through a, then a B-to-v terminal path in J. The first J segment has length 3m, the last has length 3n+1 or 3n+2 (last entry through y or x). Their total with two ports cannot be five, by reduction modulo three. Actual leaves cannot be interior vertices. Again the required witness is absent.

Finally, if all type (i) gadgets have repeated B endpoints, connectedness implies J has exactly one B and is a bouquet of C-C triangles at that B. J is nonsingleton, so at least one such pair exists. For either C vertex u in a pair, a-u is a nonedge; every simple a-u path must start at the unique B and directly enter the target triangle, giving length two or three, not five.

This exhausts equality at every internal rank, including cycles and repeated-end pairs. Therefore the integer inequality (1) holds.

### 3. Exact safe deletion, with no change of charge convention

Delete the b+c core vertices of J and the far leaves supported there; keep a and any actual leaf supported at a. The deleted set contains b+f_J vertices. The only incident edges removed are the b+c-1+r internal core edges, b ports, and f_J-c leaf edges: exactly 2b+f_J-1+r. No hub edges are removed. A simple five-path between retained vertices cannot visit the deleted set, since it would have to enter and leave through a. Thus the remaining graph is C6-saturated and retains the original pure ear and hub edge.

The remainder of P is connected (paths between any retained vertices cannot require a deleted excursion), and nonempty. Indeed a has its hub edge and, by A59's ear-midpoint condition, a marked neighbor or a multiport B neighbor. Every B in J has only its one mark, so such a neighbor is outside J. Thus a remains in the core. Even if one prefers not to track local charge choices, the exact defect d(P)=3[e(P)+e(P,{x,y})]-4|P| gives (2) directly by the edge and vertex counts, with no recategorization assumption. Equivalently r_L=r+b-1, e_J=b+2r-2 under A59's multiport charge rule, and the increment is r_L+e_J-f_J. By (1) it is at least r. Deletion preserves negative defect whenever present. Repeat finitely until no one-mark connector remains. The ear and all other original hypotheses persist, so the resulting component is within the existing peripheral reduction (and cannot be radius two by A30).

## Evidence and scope

The source hypotheses used are A59 local far budget (blob 7d39f2a1103c34700ae85e94c96ca93972f720be), A8 leaf-support lemma (041eb5fd22bec3ed6a2068f46b9fdefaa8c68358), A30 adjacent-ear defect and radius-two theorem (a5750465dd2cb21eb38423e433db3fd35eebb8ab), A59 midpoint and charge priority (4f3a72ab30de8283d38fcf3f4c51f7b15b871489). This proof establishes the new strict local inequality and deletion without an order cutoff or an assumed external path completion. Nine arithmetic/modular implications are in [SingleMark147.lean](../sims/SingleMark147.lean), locally compiled with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; only propext, Quot.sound and Classical.choice occur. SHA256 b7b63cd3d852937e92d3a1a919777a84d7a00a3ee3c596072a660ed09db9a736. The gadget classification, literal missing-path argument and graph deletion are analytic, not fully formalized. No original count change. Next target: extend rank payment to multi-mark non-L connectors; their boundary contacts need not reduce to the cut-vertex argument.
