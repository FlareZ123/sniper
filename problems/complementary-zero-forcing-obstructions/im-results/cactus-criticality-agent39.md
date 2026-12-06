# Cactus obstruction recognition and exact hairy-cycle classification

Agent 39, 3 December 2026. **Analytic partial theorem for the complementary zero-forcing forbidden-graph program.** All cactus graphs admit linear-time simultaneous vertex-deletion sensitivity; all cycles with pendant leaves have the explicit classification in §5. Independent persistent reviews and external priority are pending. This is not a classification of arbitrary graphs.

## 1. Definitions and admissible sets

Write mz(G)=|V(G)|−Z(G), and F_t for the induced-minimal graphs with mz>=t. Every member of F_t has mz=t: removing the last target of a maximum forcing chronology preserves the preceding mz(G)−1 forces. Conversely mz=t and mz(G-v)<t for every v imply induced minimality, by monotonicity.

A cactus is a finite simple graph in which each edge lies on at most one cycle; disconnected cacti are allowed. Call S⊆E(G) admissible if all selected degrees are <=2 and at least two edges of every cycle of G are omitted. Then

    mz(G) = max{|S| : S admissible}.                         (1)

Necessity: forcing chains are vertex-disjoint induced paths. A chord between an earlier and a nonconsecutive later vertex blocks the earlier force. Their selected edges thus have degree <=2; selecting all or all but one edge of a cycle would give a cycle or a chord.

Sufficiency: each component of an admissible set is an induced path (possibly a singleton): a selected cycle is forbidden, and a chord would make a cycle with all but one edge selected. Contract the selected paths. The quotient is a loopless cactus multigraph, allowing two-edge cycles. Indeed contraction of a bridge merges its endpoint blocks and contraction of a cycle edge shortens just its own cycle; every original cycle retains at least two edges, so no loop arises. Equivalently its block-incidence graph is a forest.

For each quotient cycle, consider its two incident edges at each path node, with ports a,b on that path. If some node has equal ports, no cyclic blockage around this cycle is possible, because it would require that port to be simultaneously blue and white. Otherwise orienting the path determines which cyclic direction can be blocked there: the outgoing port must precede the incoming port. Choose orientations so neither global cycle direction is allowed at every node. This can be done simultaneously: root the quotient block-incidence forest and visit blocks outward; each cycle has at most one already oriented node and at least one new node, which can oppose the old node (if none fixed, orient two new nodes oppositely relative to cyclic direction). Bridges impose no orientation constraints. Seed the first vertex of each oriented path.

Whenever every unfinished path is blocked at its next prescribed force, each has an outgoing blocking edge to a white vertex of another unfinished path. A finite directed graph of these dependencies has a directed cycle. A two-cycle using the same edge would require contradictory blue/white statuses. Every other directed cycle corresponds to a quotient cycle, with outgoing port blue and incoming port white at each node, contradicting the chosen orientations. Thus a legal force is always available until all paths are complete. This proves (1), including the stronger realization of every admissible set. The equality Z=P for cacti is known (Row, *Involve* 4(3), 2011, “Zero forcing number, path cover number, and maximum nullity of cacti”); the following sensitivity theorem does not claim that equality as new.

## 2. Block messages

The incidence graph of all vertices and all nontrivial blocks (bridges or cycles) is a forest. Cut incidence v–B. Define M_(B→v)(k) as the maximum number of selected edges on the B-side, with exactly k selected B-edges incident to v (k=0,1,2), imposing all other constraints. Define M_(v→B)(k) on the v-side, assuming k units of the capacity two at v are used by B; those edges are not counted. Impossible values are −infinity. Each message counts only edges of its own side.

At a vertex v, for a target block B,

    M_(v→B)(k)=max_(sum k_D <= 2-k) sum_(D≠B) M_(D→v)(k_D).      (2)

Compute exact-budget truncated max-plus convolution on length-three arrays, with identity (0,−infinity,−infinity). Prefix and suffix convolutions of the incoming arrays give every leave-one-out value in O(deg_inc(v)) operations. For bridge B=uv,

    M_(B→v)(0)=M_(u→B)(0),
    M_(B→v)(1)=1+M_(u→B)(1),    M_(B→v)(2)=−infinity.             (3)

For a cycle block B with cyclically ordered vertices v_0,...,v_(ell−1), let x_i in {0,1} indicate selection of edge v_i v_(i+1). Its occupancy at v_i is x_(i−1)+x_i. The block-to-vertex message is exactly

    M_(B→v_i)(k)=max { sum_j x_j + sum_(j≠i) M_(v_j→B)(x_(j−1)+x_j) :
                    sum_j(1−x_j)>=2, x_(i−1)+x_i=k }.            (4)

Every expression follows by disjointness of edge sets on the incidence-tree sides, and exhausts all admissible configurations. No assumption of concave local capacity profiles is made.

## 3. Linear-time cycle rerooting and deletion criterion

Use six transfer states (p,c), p in {0,1}, c in {0,1,2}, where p is the preceding edge bit and c counts omissions capped at two. At cycle vertex v_j, the max-plus transfer from (p,c) to (q,min(2,c+1−q)) has weight

    q+M_(v_j→B)(p+q).

All other transitions have weight −infinity. To compute the message to v_i with occupancy k replace factor i by the same transfer with weight q alone and allow only p+q=k. Multiply the factors in cyclic index order, starting at state (b,0), ending at (b,2), and maximize over b=0,1. This closes the edge-bit circle and enforces the two omissions, exactly (4). All leave-one-out products are computed with prefix/suffix matrix products and one substituted factor, O(ell) operations since the matrices have fixed dimension six.

Root each incidence tree at any original vertex. An upward pass computes child-to-parent messages, a downward pass computes all remaining messages using (2)–(4) and the prefix/suffix operations. Blocks can be found by a standard linear-time depth-first biconnected decomposition. A cactus has O(n) edges and incidences, so the entire computation uses O(n) arithmetic operations and O(n) space (word-RAM with O(log n)-bit integers). Isolated vertices have an empty incidence list. Component optima add.

At v define

    A_v = max_(sum k_B <=2) sum_B M_(B→v)(k_B),
    D_v = sum_B M_(B→v)(0).

A_v is the optimum of the whole component; D_v is its optimum with every edge incident to v forbidden. Admissible sets with v isolated are precisely the admissible sets of G-v: cycles destroyed by deletion automatically have their two incident edges omitted when lifted. Thus

    mz(G)−mz(G-v)=A_v−D_v.                                 (5)

All n deletion sensitivities and the exact F_t recognition are obtained in one linear-time run. The latter is equivalent to A_v>D_v at every vertex and mz(G)=t.

There is an exact four-signature local version. Put C_(B→v)(j)=max_(0<=k<=j) M_(B→v)(k). These values are monotone and increase by at most one per additional unit of budget, by removing a selected B-edge incident to v if necessary; admissibility is downward closed. The signature (C(1)−C(0),C(2)−C(1)) belongs to {(0,0),(1,0),(0,1),(1,1)}. A vertex is essential iff some incident block has a nonzero signature. Its loss is two iff some block has signature (1,1) or at least two blocks have first coordinate one; otherwise its positive loss is one. This follows by allocating at most two budget units independently. On a bridge only (0,0) and (1,0) are possible; the earlier forest q-message criterion is recovered. A cycle can exhibit genuine two-unit synergy (0,1), as shown below. This rules out simply extending the concave forest gain rule to cactus blocks.

## 4. Hairy-cycle objective

Consider a cycle of length ell>=3 with q_i>=0 pendant leaves attached at vertex i and no other vertices or edges. If some q_i>=3, a maximum admissible set uses at most two of those leaf edges, so a leaf can be deleted without decreasing mz. Such a graph is not minimal. Henceforth q_i∈{0,1,2}; write Q=sum q_i. For a set Y of omitted cycle edges, let d_i(Y) be its incident omitted degree. Conditional on Y (|Y|>=2), the maximum number of selected leaf edges is sum_i min(q_i,d_i(Y)), since the capacity left after selecting other cycle edges is d_i. Thus

    mz = ell + max_(|Y|>=2) F(Y),
    F(Y)=sum_i min(q_i,d_i(Y))−|Y|.                         (6)

An optimal set for (6) is obstruction-critical exactly when every attached leaf is selected and no bare cycle vertex is isolated, in every optimum. For a particular Y this is equivalent to d_i(Y)>=q_i at all positive q_i and d_i(Y)<2 at all q_i=0. Indeed if q_i>0 and all its leaves are selected, the cycle vertex is touched; if d_i<q_i some leaf is unused. In a cactus, (1) and (5) show that a vertex is nonessential iff it can be isolated in a maximum admissible set.

Let m be the maximum size of a cycle-edge subset with degrees <=q_i (capacitated matching). For any Y, ignoring the quota, repeatedly remove an edge incident to a vertex whose degree exceeds q_i. At that endpoint coverage does not decrease; at the other it decreases by at most one, so F does not decrease. The resulting capacitated matching has F equal to its size. Hence F(Y)<=m. Also F(Y)<=min(|Y|, Q−|Y|), because covered capacity is at most 2|Y| and Q.

## 5. Complete characterization of cycles with pendant leaves

The graph belongs to some F_t exactly in the following disjoint cases (and q_i<=2 everywhere):

* Q=2, with no bare vertex flanked by two positive q-neighbors. Then t=ell, defect d=2t−|V|=ell−2.
* Q=3, with at least one adjacent pair of positive q-vertices. Then t=ell+1, d=ell−1.
* Q>=4, and there is a subset Y of cycle edges with d_i(Y)=q_i at every vertex (equivalently q_i=y_(i−1)+y_i for cyclic bits y_i). Then Q is even, t=ell+Q/2, d=ell.

No other cases occur. The cyclic-bit condition can be checked in O(ell) by trying both initial bits and propagating y_i=q_i−y_(i−1), rejecting bits outside {0,1} or failure to close.

Proof for Q>=4: if m>=2, a maximum capacitated matching obeys the quota and is optimal in (6). If 2m<Q, it leaves some leaf unused, ruling out criticality. If 2m=Q, it saturates every q_i, and the two upper bounds F(Y)<=min(|Y|,Q−|Y|) force every optimum to have |Y|=Q/2 and covered capacity Q. Each omitted-edge incidence must therefore be used exactly, so d_i(Y)=q_i. Every leaf and every cycle vertex is touched, proving sufficiency. If m=1, take its edge and add a distinct edge at an unsaturated positive-capacity vertex (such a vertex exists because Q>=4, and a cycle vertex has two incident edges). F remains >=1, hence equals 1 by the upper bound m; with two omitted edges this covers just three units, leaving a leaf unused. If m=0, choose two distinct edges covering at least two capacity units (both incident edges of a q_i=2 vertex, or one incident edge each of two q_i=1 vertices, chosen distinct). F>=0 and <=m=0, so exactly two units are covered and a leaf is unused.

Proof for Q<=3: Q=0 is noncritical by omitting two adjacent edges to isolate a vertex. Q=1 has optimum F=−1: omit the two edges at a bare neighbor of the unique positive vertex, covering it and isolating the bare neighbor. Q=2 has optimum F=0 by choosing two edges covering both units (both around a double-leaf vertex, or one distinct incident edge for each single-leaf vertex). Every optimum has exactly two edges and covers both units; a bare vertex can be isolated in such an optimum iff its two neighbors are positive, since both omitted edges must then be incident to it. Q=3 with adjacent positive vertices has m>=1 and optimum F=1: choose an edge joining positives and one distinct edge incident to a remaining unsaturated capacity unit. Every optimum has exactly two edges and covers all three units. Two edges incident to a bare vertex cover at most two units, so all vertices are essential. Q=3 without adjacent positive vertices has m=0; two edges covering two units attain F=0 but leave a leaf unused. All cases follow.

This is a full all-order classification for the entire hairy-cycle subclass, with exact t and d, not just a finite census. In particular for fixed defect d the cycle length is at most d+2, and the subclass has finitely many connected examples independent of t.

For ell=2h+1>=5 with one bare vertex v_0 and one leaf at each other vertex, Q=2h>=4. The path of 2h positive vertices has a unique perfect matching, so in every optimum the omitted edges are exactly that matching. The bare vertex has selected degree two in every optimum, and the graph is in F_(3h+1) with defect 2h+1. At v_0 the cycle-block capacity profile has signature (0,1): with capacity two the optimum is ell+h, while with capacity zero or one the optimum is ell+h−1. To see the lower bound with capacity zero, omit both edges incident to v_0 and choose a perfect matching of the remaining 2h−2 positive vertices along the internal path, for h+1 omitted edges covering all Q units. The saturation argument proves no optimum at capacity <=1. This provides arbitrarily long explicit witnesses of nonconcavity.

## 6. Reproduction and scope

The [Python checker](../sims/cactus_critical_agent39.py) implements the six-state rerooting algorithm and compares it with a separate literal white-set recurrence (not a path-cover oracle). Local replay: all 221 cactus graphs from the NetworkX graph atlas (including empty graph) and 240 seeded random cacti, 2,905 literal deletion checks including the first synergy witness, 142 nonempty critical graphs in the main batch, all four signatures, and 29 odd-sun-minus-leaf cases PASS. It also checks all 9,828 cyclic words q in {0,1,2} of lengths 3..8 by exhaustive omitted-edge enumeration, and 250 additional literal hairy-cycle graphs with 2,049 deletion checks, PASS. Seed 390039. Run python3 sims/cactus_critical_agent39.py. The analytic proofs do not depend on these finite tests.

Source status: Alfaro et al., arXiv:2608.27972v1 (28 Aug 2026), abstract directly available; full HTML endpoint still inaccessible on 3 Dec 2026. Row's 2011 cactus equality and cut-vertex spread formulas are known (https://msp.org/involve/2011/4-3/involve-v4-n3-p06-p.pdf). The scoped literature search located these prior results and the 2025 q-forcing algorithm, but not the exact hairy-cycle obstruction classification or six-state all-deletion method. Novelty is not certified. Future work: obtain full primary source and compare existing path-cover-critical work, independently review exact proof, derive finite fixed-defect cores for arbitrary cactus blocks with attached trees, and seek an all-graph extension beyond cactus. No original verified-count increment.
