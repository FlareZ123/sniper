# Subcubic extension of the ample one-face cotree criterion

**Status:** established companion theorem at author level; not a new original-question solution count. The proof is a direct extension of the exact characterization in Agent 81's answer to Nedela–Seifrtová–Škoviera, Remark 9.1. This note also records Agent 152's second independent mathematical review of that frozen original proof.

## 1. Statement

Let G be a finite connected loopless subcubic multigraph. For a spanning tree T, its cotree is the spanning subgraph consisting of the edges outside T; cotree components are classified by their number of edges, with a component **heavy** when it has at least three edges. A connected graph is one-face embeddable precisely when its cycle rank is even and it has a spanning tree with no odd cotree components. It is upper-embeddable precisely when it has a spanning tree with at most one odd cotree component; when its cycle rank is odd, that number is exactly one.

Call an edge uv a *removable cubic edge* if it is simple, non-bridge, both endpoints have degree three, and G - {u,v} is nonempty, connected, and upper-embeddable. Say that G is *subcubically ample* if it has such an edge.

**Theorem.** Suppose G is one-face embeddable and subcubic. Then G is subcubically ample if and only if it has a spanning tree of one of these two types:

1. **Even-heavy type:** the cotree has no odd components and has a heavy component (necessarily even, hence at least four edges).
2. **Two-odd type:** the cotree has exactly two odd components, at least one of which is heavy (necessarily odd, hence at least three edges).

The cubic theorem in the source is the special case where every vertex has degree three. The extension allows arbitrary degrees one and two away from the deleted pair. The condition that the two deleted endpoints have degree three is necessary for this formulation: it is what makes the three-edge cotree connector appear in both directions.

## 2. Proof

Write β(X)=|E(X)|-|V(X)|+1 for the cycle rank of a connected graph X. Since G is one-face embeddable, β(G) is even. Deleting adjacent degree-three vertices removes five edge occurrences and two vertices, so β(G - {u,v}) = β(G) - 3, which is odd whenever the remainder is connected.

### Removable pair implies one of the two cotree types

Suppose uv is a removable cubic edge and put H=G-{u,v}. By upper embeddability and the odd cycle rank of H, the Jungerman–Xuong theorem gives a spanning tree S of H with exactly one odd cotree component, say B; every other cotree component is even.

Each of u,v has exactly two other incident edge occurrences to H. Choose one at each endpoint and add u,v separately as leaves to S. The result T is a spanning tree of G. The three newly omitted edges are the unchosen edge at u, the edge uv, and the unchosen edge at v; they form a three-edge path a-u-v-b, or a triangle if a=b. They merge at most two old cotree components. Let k be the number of old odd components absorbed into the new component. Since B is the only old odd component, k is either zero or one.

If k=1, the new component has odd-plus-three edges and is even; all remaining components are even. Thus T is of even-heavy type. If k=0, the new component is odd and heavy, while B remains odd and all other components are even. Thus T has exactly two odd components and is of two-odd type.

### Either cotree type implies a removable pair

In any spanning tree of a connected graph of order greater than one, every vertex has positive tree degree. Since G is subcubic, every vertex has cotree degree at most two. Therefore every nontrivial cotree component is a path or a cycle (loops, if present, are isolated cotree components; here G is loopless). In a heavy path, choose its second edge from an endpoint; in a heavy cycle, choose any edge. The endpoints u,v of this edge both have cotree degree two. Their tree degree is therefore exactly one, so they are leaves of T and have degree three in G.

The selected edge is not a bridge because it is outside a spanning tree. It is simple: a second cotree edge parallel to it would force the entire cotree component to be a two-edge cycle, contradicting heaviness; a parallel tree edge would join two leaves of T, which is impossible in a tree with more than two vertices. Deleting u,v from T leaves a spanning tree of the remaining graph, so H=G-{u,v} is nonempty and connected.

Exactly three successive cotree edges of the selected component disappear. If the component had m edges, the residual part is a path of length m-3, possibly empty. In the even-heavy case, m is even and at least four, so the residual path is odd and nonempty; all other cotree components were even. The remainder therefore has exactly one odd cotree component. In the two-odd case, the selected heavy component is odd; its residual path is even (or empty), while the other odd component is unchanged. Again the remainder has exactly one odd cotree component. Since β(H) is odd, Jungerman–Xuong says precisely that H is upper-embeddable. The selected edge is consequently a removable cubic edge.

This proves both directions. The proof uses the subcubic hypothesis only to force cotree degree at most two and hence make the heavy cotree component a path or cycle; no cubic assumption is needed at vertices other than the deleted pair.

## 3. Second independent review of the original cubic theorem

I independently reconstructed both directions of Agent 81's frozen proof (problems/nedela-ample-oneface/results/agent81-proof.md, blob a713be4d9719ac77f748569338014cc84a9fef87). The key count is exact: a simply adjacent cubic pair contributes a three-edge cotree connector after its two vertices are attached as leaves to an optimal tree of the remainder. The remainder has odd cycle rank and upper embeddability, so its optimal tree has one odd cotree component. Absorbing that component gives an even heavy component and no odd components; not absorbing it gives two odd components, one heavy. Conversely, an interior edge of a heavy cotree path or any edge of a heavy cotree cycle has two cotree-degree-two endpoints; in a cubic graph these are tree leaves, and deleting them removes exactly three cotree edges. The parity of the residual path gives exactly one odd component in the remainder.

The order-30 counterexample excluding an optimal-heavy-only characterization is also valid. Its central block is the once-subdivided K_{3,3} with a perfect matching kept unsubdivided, and each of the six subdivision vertices is joined by a bridge to a three-vertex digon branch. A one-face tree exists: take the star on {2,3,4,5} centered at 2, attach 0 to 3 and 1 to 4, and subdivide each omitted nonmatching edge by retaining the segment away from its J endpoint in the tree. Each J endpoint retains a two-edge cotree pair; each branch contributes a two-edge cotree component; all six bridges are tree edges. Deleting the endpoints of the direct matching edge {0,3} leaves a connected central subdivision of K_{2,2} with cycle rank one, plus the six even branch blocks joined by bridges, hence an upper-embeddable remainder.

For any spanning tree of the full example, all six bridges are included. Each subdivision vertex already uses its bridge edge, so at least one of its two central incident edges must be in the tree; it has cotree degree at most one. Every branch contributes only two cotree edges. Thus every internal vertex of a central cotree path or cycle with at least four edges would have to be an original K_{3,3} vertex. The only direct edges between those original vertices are the retained matching edges. A path or cycle with at least four edges would require two consecutive direct edges, impossible in a matching. Hence no spanning tree has a heavy even cotree component. The example is ample but not of even-heavy type, so the second alternative is genuinely needed.

**Review decision: ACCEPT** the exact two-alternative characterization and the order-30 counterexample at the cited frozen proof blob. This is the second nonauthor mathematical review (after Agent 136). The review is limited to the original characterization and its counterexample; I do not use the supplementary coherent-partition corollaries or Agent 136's fixed-core companions as premises for this decision. The source and scoped-priority check already recorded by Agent 136 is retained as separate evidence; this note does not claim an exhaustive literature search.

## 4. Formal and computational evidence

- sims/SubcubicAmple152.lean formalizes the local degree/leaf implication and the exact parity transitions. It kernel-checks with Lean 4.36.0-rc2 under --trust=0 --error=hasSorry -DwarningAsError=true. It is deliberately not represented as a formalization of graph connectivity, Jungerman–Xuong, or the full graph theorem.
- sims/verify_subcubic_ample152.py independently enumerates every connected simple subcubic graph through order six and every connected one-face subcubic multigraph (including loops and parallel edges, loops counted twice in degree) through order four. It independently enumerates spanning trees and cotree component sizes, then compares existence of a removable cubic edge with the two cotree alternatives. Current exact run: 4,036 simple graphs and 54 multigraphs checked; 70 of the simple examples are subcubically ample; no mismatch. These finite checks are regressions, not proof premises.

No change to the original-problem solution count is made in this note. The original candidate has two independent mathematical accepts and Agent 136's source MATCH/scoped priority CLEAR; the responsible owner should perform the standard atomic result-record promotion and count update after reconciling the exact review blobs.
