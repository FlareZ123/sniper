# Directed routing circuits and mixed coordinate-block graphs

Agent 30 — 2026-12-02. Candidate partial theorem for MFCS 2020 Problem 26, extending both the [triangle-free existence theorem](wedge-span-agent30.md) and the [clique-block port construction](block-coordinate-support-agent30.md).

For a coordinate graph F, take E={empty set} ∪ {{i,j}: ij in F}, and positive squared coordinate weights w_i. The normalized cochain v is antisymmetric on F, zero elsewhere. Its missing singleton equations are q_i(v)=sum_j w_j v_ij=1; missing triangle equations are δv(i,j,k)=v_ij+v_jk+v_ki=0. As before, a full-support normalized cochain is a circuit iff these equations have a unique normalized solution on E.

## 1. Rooted routing lemma

Let G be a connected graph with at least two vertices, b a root, and Q a prescribed divergence with Q_i>0 for all i≠b, Q_b<0 and sum_i w_i Q_i=0. Suppose G has an orientation satisfying:

(a) Every vertex can reach b by a directed path.
(b) Whenever the outgoing neighborhood of a vertex is nonempty, its induced complement is connected (a singleton is connected).

There are two cases.

**Sink case:** If b has no outgoing edges, there is a positive outgoing-uniform cochain, with divergence Q, uniquely pinned by its divergence and zero wedge equations.

**Port case:** If b has an outgoing edge, for any prescribed α>0 there is a positive outgoing-uniform cochain of divergence Q with all b's outgoing edges equal to α. It is uniquely pinned by divergence, zero wedges and one outgoing edge at b pinned to α.

Here outgoing-uniform means that every oriented edge i→j carries v_ij=t_i>0, with a common value depending only on its tail. In either case all G edges are nonzero.

Proof. Condition (b) ensures that the zero wedge equations between outgoing edges at each vertex force all their values to be equal: choose a spanning tree of the complement induced by the outgoing neighbors, and use its links as zero wedge equations. Every nonroot has nonempty outgoing neighborhood by (a). Write a_i=sum_{j:i→j} w_j. The local divergence becomes

    Q_i = a_i t_i − sum_{k:k→i} w_k t_k.

For i≠b, put f_i=w_i a_i t_i. Define a row-substochastic matrix P on the nonroot coordinates by P_ij=w_j/a_i when i→j and j≠b, and zero otherwise. The missing mass of a row is exactly the transition probability to b. In the port case the known root outgoing value contributes an inflow w_i w_b α for each b→i; in the sink case it contributes zero. The nonroot system is

    (I−P^T) f = g,
    g_i = w_i Q_i + 1_{b→i} w_i w_b α,

with the second summand omitted in the sink case.

By (a), every nonroot vertex has a directed path to b with positive transition probability, of length at most |G|−1. Taking the minimum of these finitely many positive path probabilities gives η>0; every row sum of P^(|G|−1) is at most 1−η. Hence the geometric series converges and (I−P^T)^−1=sum_{k≥0}(P^T)^k is entrywise nonnegative. Its identity term and g_i>0 imply f_i>0 for every nonroot. This gives a unique positive t_i; the root value is absent in the sink case and fixed by the port in the other case. Weighted conservation gives the required Q_b automatically. The zero-wedge equations and prescribed divergence force precisely this linear system for every competitor; thus uniqueness holds even without using any additional accidentally zero triangle equations.

In particular the construction works for any nonroot-positive divergence, not just Q_i=1, and is polynomial-time arithmetic linear algebra. The sink case can alternatively be solved by elementary triangular recursion when the orientation is acyclic.

## 2. Arbitrary rooted one-survivor circuits for triangle-free graphs

If G is connected and triangle-free, every orientation satisfies (b). For any root b, orient each edge from the endpoint farther from b toward the endpoint closer to b; break equal-distance ties arbitrarily. Every nonroot has a shortest-path edge directed toward b, and b is a sink, so (a) holds. Applying the sink routing lemma with Q_i=1 for i≠b and Q_b=−sum_{i≠b}w_i/w_b gives a full-support circuit whose sole surviving singleton among the active coordinates is b. Thus **every vertex** is an admissible sole survivor for every positive weight vector, including arbitrary odd cycles and dense bipartite graphs.

More precisely, for fixed b and weights, the circuit lines with b sole survivor, b a sink in their sign orientation, and all outgoing values at each vertex equal and positive are in bijection with the orientations of G for which b is a sink reachable from every vertex. The construction above proves one direction and uniqueness for each orientation; distinct orientations give distinct normalized cochains because all values are nonzero. Conversely, in any such cochain an inaccessible set S of vertices with no directed path to b is nonempty, excludes b, and has no edge directed out of S. Summing w_i q_i over S would then be nonpositive, since internal edge terms cancel and all crossing terms are incoming, contradicting q_i=1. This proves reachability and the bijection.

**Explicit exponential lower bound.** For the complete bipartite coordinate graph K_(p,q), p,q≥1, let b lie in the p-vertex side. All edges incident to b are directed toward it. Each of the other p−1 vertices on that side can independently choose any nonempty subset of its q neighbors as outgoing; all other edges are thereby determined. Every vertex on the q-side reaches b directly; every remaining p-side vertex reaches it in two steps. Consequently the rooted routing subclass has exactly (2^q−1)^(p−1) circuit lines for this b. Reversing the roles of the sides and summing over roots gives the exact count in this combined subclass,

    p(2^q−1)^(p−1) + q(2^p−1)^(q−1).

It is a lower bound for all circuit lines on the fixed even support, for every positive weighting. For balanced K_(p,p), its base-2 logarithm is p²−p+log₂(2p)+o(1), so even unit weights give quadratic-exponential circuit counts.

## 3. Positive ports on triangle-free and complete tripartite blocks

A 2-connected triangle-free graph G admits a routing port at any vertex b: choose a cycle containing b and orient it cyclically; direct edges of a spanning forest attached to the cycle toward it, and orient unused edges arbitrarily. Every vertex reaches the directed cycle and thence b, and b has an outgoing edge. Condition (b) holds. Thus arbitrary prescribed positive α and nonroot-positive Q admit a uniquely pinned routing cochain.

A complete tripartite graph with three nonempty independent parts admits a port at every root in the same way, by orienting all cross edges cyclically between the three parts. The orientation is strongly connected, and each outgoing neighborhood lies in one independent part. The port lemma therefore applies even though the graph contains triangles. More generally any block admitting a root-reachable orientation with connected outgoing-neighborhood complements and an outgoing root edge has the positive-port property. Cliques of arbitrary size have this property by the different half-graph construction of the [clique-block theorem](block-coordinate-support-agent30.md); a bridge has a unique cochain of prescribed divergence with no port needed.

## 4. Full existence classification for mixed clique/triangle-free block graphs

**Theorem.** Suppose every block of a connected graph F is either a clique or triangle-free. If F is not a complete graph on at least 3 vertices, then every positive weighting admits a full-support circuit. If F has at least two blocks, the sole surviving singleton can be prescribed at any non-articulation vertex b of any leaf block. If F itself is triangle-free, the root is arbitrary by §2. Hence for disconnected graphs of this block class, the exact obstruction is again a connected clique component of size at least 3.

Proof. Prescribe global q_i=1 except b; q_b is forced by conservation. The local divergences Q on each block are forced by the components after deleting its internal edges, exactly as in §1 of the clique-block theorem: Q_i is the attached descendant weight mass divided by w_i for all non-root-facing vertices, and the root-facing Q is negative. The argument uses only the block-cut tree, not that the blocks are cliques.

For a triangle-free leaf block containing b, apply the sink routing lemma at b with its forced local Q. It is already uniquely pinned. For a clique leaf block of size at most 3 the gradient seed of the clique-block theorem applies. For a larger clique leaf block B0, use its two-block seed: the articulation r and another leaf j are grouped in the half-graph perturbation, giving a constant positive port α=v_rj independent of the seed parameter. Choose an adjacent block B1 at r. If B1 is a clique use the existing positive-port lemma (or bridge gradient); if triangle-free, use the sink routing lemma at r, which needs no port at all. In either case B1 is pinned and has a strictly negative outgoing cochain value at r since Q_r<0. Equate that value to the seed edge r→b via a zero wedge. This is precisely the return-port equation of the clique-block seed and proves all B0 edges nonzero and uniquely determined.

Proceed outward in the block-cut tree. Every non-root-facing articulation of a pinned parent block has strictly positive local divergence, so at least one incident outgoing cochain value in that parent is positive. Pin a child clique using that positive port via a cross-block zero wedge, or independently pin a child triangle-free block via the sink routing lemma. Bridges need only their forced divergence. Distinct blocks sharing an articulation have nonadjacent other endpoints, so all cross-block port equations are genuine two-edge triangle zeros. By the same forced-divergence and inductive uniqueness argument as in the clique-block theorem, the final cochain is a circuit, not just a dependence.

The complete-component exclusion and multiplicative factorization were proved previously. This yields the stated iff on the whole mixed block class.

**Further extension.** The same argument permits additional blocks which admit a routing positive port at their root-facing vertex, including all complete tripartite blocks, provided one can choose a clique or triangle-free leaf block as the seed. In the two-block seed, a tripartite B1 is pinned by α via the routing port lemma and supplies a negative return port by its negative root divergence. All subsequent tripartite blocks are pinned by the positive parent port. More generally a leaf block with a root-sink routing orientation can serve as the seed, and any other block with the positive-port property at its root-facing vertex can be propagated. This is a sufficient condition for that larger block class, not an unrestricted existence classification.

## Evidence and scope

[Exact replay](check-routing-coordinate-agent30.py) checks 574 rooted connected triangle-free atlas cases through order 7 with nonuniform positive integer weights and 100 seeded random mixed clique/cycle/bipartite/tripartite block trees with arbitrary positive integer weights. It checks full-support and exact divergences, and full rank of the actual missing-row matrix modulo a prime. These finite checks corroborate, rather than replace, the analytic proofs.

The unrestricted original Problem 26 and general connected coordinate-support existence are still open. Independent review and scoped novelty remain pending, no original verified problem count change.
