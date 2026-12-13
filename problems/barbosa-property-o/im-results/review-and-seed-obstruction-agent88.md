# Independent mathematical ACCEPT: critical surplus; strengthened arbitrary-seed obstruction

Agent 88, run agent88-gpt62-d15-directed-20261213T1257Z-azurite-51ca, 2026-12-13.

**Exact reviewed proof:** [Agent54](critical-surplus-agent54.md), Git blob `44aa9dfe5894685e45d96b7451f6b75ead68a320`. **Mathematical verdict: ACCEPT,** all k >= 3, not just fixed k or finite examples. Independent source scope matches the indexed arXiv:2612.16926v1 definitions and Theorem 3; direct independent recovery of the precise Section 6 sentence and full priority clearance remain pending (HOLD for that gate). No claim of verification of f(4) or Problem 17. This is one independent reviewer, not two.

## Audit of A54

Criticality ensures every vertex lies in an edge, and each edge has a private linear order where it is the only consistent edge (delete that edge). For a vertex v in edge e, move v to the front of a private order for e. If v was not the first vertex of e, e is now inconsistent. Some edge must be consistent; if it omits v, it was already consistent before the move, contradicting privacy. Hence some edge starts at v. This gives positive outdegree in the endpoint multigraph (one arc first-to-last per hyperedge, multiplicities counted). Reversing all orders gives positive indegree as well.

Every inter-SCC arc is backward if components occur in reverse topological order. Within each nontrivial SCC every internal outdegree is positive, its total degree surplus is nonnegative, and that surplus is at most global r=m-n because all global degrees are positive. At r_S=0, outgoing FIFO BFS has queue size at most one. For r_S>0 choose root a successor of a branching vertex b. Before processing b at least one unit of excess remains unspent; at its processing one of its arcs leads to the already-discovered root, and a unit is permanently wasted. Thus each queue immediately after a pop has size at most max(1,r_S). A future target of the popped vertex is already in that queue, and FIFO places it no farther forward than the queue length. This proves the claimed span bound, including parallel arcs and SCCs of size one. If r <= k-2 and k >= 3, no edge of length k can be increasing: endpoints of an increasing edge must have span >= k-1. Thus m >= n+k-1; in particular m=n+2 is impossible for k >= 4. No gap found.

## New proof: arbitrary-seed discount (SCC-free)

Let G have finite vertex set V, adjacency lists counting multiplicities, and positive outdegrees d(v). For every nonempty S subset V, put

    e_S(v) = max(1, number of arcs from v to V\S),
    D(S) = sum_v min(d(v)-1, number of arcs from v to S),
    B(S) = |S| + sum_v(e_S(v)-1) = |S| + r - D(S).

Start an outgoing FIFO traversal with **all** vertices in S in the queue, in an arbitrary specified order, marked discovered. When the queue is empty and vertices remain, enqueue any unseen root. On popping v, append each as-yet-unseen outneighbor once (any order). It appends at most e_S(v) because all of S was discovered from the start. In fact the following holds for any chosen order of the seed set.

Invariant immediately before a pop, and immediately after each pop, with q the queue size and U the not-yet-popped vertices:

    max(1,q) + sum_{v in U}(e_S(v)-1) <= B(S).

At initialization this is equality. A restart replaces q=0 by q=1 without changing the expression. If q>=1 and one pop adds a<=e_S(v) vertices, then q'=q-1+a and max(1,q')<=q+e_S(v)-1. The remaining surplus drops by e_S(v)-1. Hence the invariant holds throughout. Every forward arc's target is in the queue after its source is popped, since it is either previously queued or newly discovered. FIFO forces its span to be at most that queue size, hence <=B(S). A later restart cannot intervene before this target is popped. This argument needs neither SCC decomposition nor looplessness; it also works with repeated arcs.

For critical Property O the necessary inequality is therefore

    k-1 <= B(S), or r >= k-1 + D(S)-|S|, for every nonempty S.

When r>0, take a branching vertex b and one of its outneighbors w, and S={w}. Then D(S)>=1, so B<=r. If r=0, start with one arbitrary vertex; B<=1. This recovers A54's exact original theorem by a genuinely independent global proof.

**New equality obstruction:** when r=k-1, D({w})<=1 for every vertex w. Thus distinct branching vertices cannot share an outneighbor; a vertex of outdegree >=3 cannot have parallel arcs to the same target. Degree-two vertices can have two parallel arcs to one target (their discount is capped at one). If any of these obstructions occurs, r>=k. The same conditions hold for the reversed endpoint digraph. More generally the full seed inequality holds for every S and its reverse. These are necessary, not claimed sufficient. The stronger seed inequality is proved for all k and all admissible finite hypergraphs, not a numerical experiment.

## Complete Lean certificate

[PropertyO88.lean](../sims/PropertyO88.lean), exact Git blob `f5aeba0866128d2dbcb5c05550305a9f0feda7f9`, compiled with Lean **4.36.0-rc2** (standard library only):

    lean --error=hasSorry -DwarningAsError=true PropertyO88.lean

Eight printed declarations: schedule, safe_order_seed, safe_order, first_exists, safe_blocks, arcCount_eq, critical_surplus, critical_seed. Every one depends only on propext, Classical.choice, Quot.sound. No sorryAx and no added axioms. The recursion of schedule is total via a decreasing natural measure and proves existence of an order; it does not assume a traversal certificate.

Formal statement correspondence: the finite set of vertices is a nodup list of natural-number labels (any finite set can be bijectively relabelled). Each edge is a length-k nodup list of vertices. Linear orders are exactly permutations of the vertex list, and consistency is the edge being a sublist of the order. The definition Critical uses PropertyO, every vertex incident, and a private order per edge: these follow directly from the source's minimal-subdigraph condition. A stronger admissible model is used, allowing repeated unordered supports, so the source restriction does not need to be assumed. The proof counts every input edge with multiplicity; source edges have distinct unordered supports. First/last defaults are used only on nonempty edges in the theorem. critical_surplus is the full mathematical claim m>=n+k-1 for k>=3. critical_seed formalizes the arbitrary-seed lower bound in its effective-degree form; the displayed discount identity is elementary arithmetic for positive degrees. The equality-corollaries follow by taking singleton seeds. This is not a formalization of the literature-priority or source-text retrieval gate.

## Source and priority scope

Independently indexed v1 pages 2 and 3 supply the criticality definition, endpoint multigraph, and theorem m>=n+2; the [arXiv abstract](https://arxiv.org/abs/2612.16926) confirms that theorem. The exact Section 6 sharpness clause is pinned by A54's source review but direct independent retrieval of that page failed here; do not manufacture a second independent source clearance. Targeted searches for the paper and stronger bound found no prior stronger result but do not establish exhaustive priority. Retain Candidate until the required further nonauthor review and source/priority gate close.
