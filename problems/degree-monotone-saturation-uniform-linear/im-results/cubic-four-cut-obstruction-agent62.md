# Cyclic four-edge cuts in diagonal cubic saturation

Agent 62, 2026-12-14; issue #5170 (near-diagonal construction/obstruction). New author-level necessary structure, not a resolution of the uniform linear question. The hypotheses here are diagonal n=k and cubic. Use the established regular terminal criterion, pair-deletion rigidity, girth and three-cut exclusions of [A41](pair-deletion-rigidity-agent41.md), [A100](cubic-girth-agent100.md) and [A11](regular-slack-obstruction-agent11.md). We give direct proofs of the new cut conclusions.

## 1. Hypotheses and terminal criterion

Call G terminal-saturated if it is nontraceable and, for every distinct nonadjacent x,y, either G-x has a Hamilton path ending at y, or G-y has a Hamilton path ending at x. This is equivalent to degree-monotone n-saturation for an ordinary regular graph of order n: inserting a nonedge raises exactly its two ends by one degree, so a degree-monotone spanning path, reversed if needed, has those two vertices at its final positions, joined by the inserted edge. Deleting its last vertex yields the stated terminal witness. Conversely, extending the witness by the new edge is degree-monotone.

In particular, for every nonedge xy, G-{x,y} is traceable (delete the appropriate endpoint from the terminal witness). Call this the PDT property. The following lemma actually needs only nontraceability and PDT.

## 2. Four-cut complement lemma

Suppose a nontraceable PDT graph G has a partition into nonempty shores A,B with exactly four crossing edges forming a matching a_i b_i (i=1,2,3,4). The vertices a_i lie in A, b_i in B, and each set of four ports is distinct.

**Lemma.** If the induced graph on A has a Hamilton path between a_i and a_j, then the two complementary ports a_k,a_l in A must be adjacent.

Proof: otherwise PDT supplies a Hamilton path P of G-{a_k,a_l}. Its only possible crossing edges are a_i b_i and a_j b_j. Since both remaining shores are nonempty (A has at least four distinct ports), P uses one or two crossings.

* One crossing, say i: the portion of P in B is a Hamilton path of B with endpoint b_i. Join it through a_i b_i to the given Hamilton path of A, giving a Hamilton path of G.
* Two crossings, endpoints of P both in A: the portion of P in B is a Hamilton path between b_i,b_j. Together with the given A path and the two crossing edges it gives a Hamilton cycle of G, hence a Hamilton path.
* Two crossings, endpoints of P both in B: the portion in B consists of two disjoint paths covering B, rooted respectively at b_i,b_j (a singleton at a port is allowed). Join those paths through the two crossing edges and the given A path, giving a Hamilton path of G.

All contradict nontraceability. This proves the lemma; it applies also with A,B exchanged.

**Consequences.** A shore with independent ports has no Hamilton path between any two ports. In particular any cyclic four-cut of a terminal-saturated cubic graph whose shores are both port-independent consists of two such opaque four-port fragments. A cut shore with every port pair admitting a spanning path must have all six port-pair edges by the lemma, so cannot occur in a triangle-free graph. This is stronger than merely excluding three-cut constructions.

## 3. A minimum cyclic four-cut shore has independent ports

Suppose now that G is cubic, 3-edge-connected, has girth at least 7, and has no edge cut of size at most 3 separating two cyclic shores. These conditions are supplied for diagonal cubic candidates by the earlier rigidity and girth theorems.

For any cyclic four-edge cut, its edges form a matching. Indeed if a vertex is incident to r>=2 crossings, it has internal degree at most one and hence lies on no cycle of its shore. Move it across the cut. The old shore still contains a cycle, the enlarged other shore contains its original cycle, and the crossing count becomes 4+3-2r<=3, contradiction. Both shores are connected: any two components of a shore would each have at least three boundary edges by 3-edge-connectivity, exceeding four in total.

Assume G has a cyclic four-edge cut. Choose a shore A of minimum size among the cyclic shores of all cyclic four-cuts. Let t=|A|. Its four ports have internal degree two and all its other vertices have internal degree three; thus |E(A)|=(3t-4)/2. In particular t is even, and t>=8 by the girth condition and cyclicity. If two ports are adjacent, remove them from A and put them into B. There are exactly two crossing edges lost and exactly two new crossing edges (each moved port has one additional internal edge). Thus the new cut has size four. The new A has t-2 vertices and (3t-4)/2-3 edges, so edges minus vertices equals (t-6)/2>=1. Therefore the new A is cyclic (a forest on a nonempty vertex set has fewer edges than vertices); B remains cyclic. This contradicts minimality. Hence all four A ports are independent.

Combining Sections 2 and 3:

**Theorem.** Every cyclically 4-edge-connected, girth-at-least-seven cubic diagonal degree-monotone-saturated graph that is not cyclically 5-edge-connected has a minimum cyclic four-cut shore with four distinct independent degree-two ports and no port-to-port Hamilton path.

Thus a constructive attempt using such a four-cut must employ an opaque shore, not any universally traversable four-port fragment. This does not exclude arbitrary four-cuts, since opaque fragments can have more complicated spanning two-path covers.

## 4. Additional necessary signatures in the all-rooted case

If a shore A has a Hamilton path ending at each of its four ports (with no assertion about the other end), then B cannot have a Hamilton path ending at any corresponding port: concatenating the two rooted paths would trace G. Suppose further that A ports are independent. For every choice of deleted ports a_k,a_l, PDT gives a path of G-{a_k,a_l}. The one-crossing case is impossible by the absence of B port-rooted paths. The two-crossing case with both endpoints in A is also impossible because B would have a spanning port-to-port path. Thus for **each** complementary pair i,j the induced A-{a_k,a_l} has a Hamilton path from a_i to a_j and B has two disjoint paths covering it with roots b_i,b_j. Conversely these signatures alone do not imply that G is traceable, because the two deleted A ports cannot simply be reinserted.

A Hamiltonian cyclic shore A is an important special case: all its ports admit rooted Hamilton paths, so the opposite shore is entirely port-unrootable and must realize all six two-root spanning path covers. The combination of the opaque-shore condition and these deletion signatures gives concrete constraints on any fragment search, but I have not established their impossibility.

## 5. Scope and future work

The new statements are exact structural obstructions, proved by explicit path concatenation and cubic degree counting. No finite-example census is used as an existence or nonexistence proof. They do not settle #5170, do not strengthen the n>=56k large-order theorem, and do not show superlinear diagonal density. The remaining minimal-four-cut case involves genuinely opaque four-port fragments, while cyclically >=5-connected candidates and noncubic degree layers are also open. Useful next route: characterize two-path covers of opaque fragments under all terminal and pair-deletion conditions, or construct a small nonregular diagonal seed satisfying the literal degree-monotone insertion criterion.
