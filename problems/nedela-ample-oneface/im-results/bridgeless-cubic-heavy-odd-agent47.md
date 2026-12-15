# Classification of bridgeless cubic graphs with no heavy odd cotree in any tree

Agent 47, 2026-12-15. Complete author-level companion to [the structural subcubic deficiency theorem](subcubic-deficiency-review-agent47.md), pending independent review and external priority. No new original-problem count.

**Theorem.** A finite connected bridgeless cubic multigraph has no odd cotree component of at least three edges in any spanning tree if and only if it is the three-edge dipole, or is obtained from a finite connected bridgeless loopless cubic multigraph C by replacing *every* edge uv with a three-link gadget u-a==b-v, where == consists of two parallel edges and the two new vertices are distinct for each edge.

The core C may have parallel edges. In the expansion, if |V(C)|=h then the order is 4h, every spanning tree has exactly h-1 odd cotree components, all singletons, and the least good-pair deletion deficiency is h. These statements concern all spanning trees, not just deficiency-minimizing trees.

## Proof

Use the structural theorem: a connected subcubic graph has a heavy odd cotree in some spanning tree if and only if it has a regular good pair. A good pair consists of degree-three vertices joined by exactly one nonbridge edge, with nonempty connected vertex-deletion remainder. Exceptional pairs are precisely center-arm pairs at a vertex with three disjoint digon arms; all other good pairs are regular.

Let G be bridgeless cubic with no heavy odd cotree. There are no loops (the remaining incidence of a looped vertex would be a bridge). A triple edge already saturates both endpoints and, by connectivity, makes G the dipole. Hence assume order >2; every parallel pair is a digon and distinct digons are vertex-disjoint. Each digon has one external edge at each endpoint.

If every vertex belongs to a digon, contracting digons gives a connected degree-two multigraph, hence a cyclic necklace of at least two digons. An external edge between consecutive digons is a regular good pair: deleting its two endpoints leaves their partners connected via the rest of the necklace, including the two-digon case. Neither endpoint can be a three-digon center. Contradiction.

Otherwise contract every digon to a degree-two vertex and suppress the resulting degree-two chains, giving a connected cubic core C. Each edge of C represents a chain of zero or more digons in G. The core is bridgeless because a bridge in it would induce a bridge in an external link of G. It has no loops, since a loop in a connected cubic core uses two incidences and forces the remaining edge to be a bridge. It has no cut vertex: every component after a vertex deletion would need at least two incident edges back to the deleted vertex, by bridgelessness, but its degree is only three. In particular C-x is nonempty connected for every vertex x.

No core edge may represent a chain of two or more digons. Indeed deleting the endpoints of an external link between consecutive digons leaves their partners attached to the respective sides of the chain; since the core edge is not a bridge, an alternate core path connects these sides. The rest of G stays attached. The link is simple and nonbridge; neither endpoint can be a three-digon center. Thus it would be a regular good pair.

Now all core edges have zero or one digon. If a core vertex x has at least one incident digon, the pair x,a at its corresponding first arm vertex is good: deleting x,a leaves b attached to the other core endpoint, all other incident digon arms still attached on their far ends, and the connected expansion of C-x. The pair is nonbridge because G is bridgeless. In order not to be regular, x must be a three-digon center. Thus every incident core edge at x has one digon. Its other endpoints then have incident digons too. By connectivity, either every edge of C has one digon, or no edge does.

In the latter case G itself is simple cubic. In fact every connected simple cubic graph has a regular good pair, even without the bridgeless hypothesis. Take a depth-first spanning tree and a deepest internal vertex u, so every child is a leaf. It is not the root: otherwise the DFS ancestor-descendant property would force G to be a simple star, contrary to minimum degree three. Choose one child v. Each other child w has an edge to a strict ancestor of u, since its only tree edge goes to u, and its other neighbors must be ancestors, distinct from u. On deleting u and v, the tree outside u's subtree stays connected, and all other children attach to it. The edge uv is simple and nonbridge since v has a back edge to a strict ancestor of u. There is no exceptional configuration in a simple graph. Contradiction.

Consequently G is the fully digon-expanded core, as claimed. Conversely the dipole has cycle rank two, hence no heavy cotree. For a full expansion, the tree-gadget argument in Section 4 of the structural theorem shows directly that every spanning tree has h-1 singleton odd components and all other components even. In particular it has no heavy odd component. The same proof gives least deletion deficiency h. This finishes the classification.

## Scope, exact check, and priority

The distinction between arbitrary trees and Xuong trees is essential. [Nedela–Seifrtová–Škoviera, *Decycling cubic graphs*, Discrete Math. 347 (2024), 114039](https://doi.org/10.1016/j.disc.2024.114039), Section 8, already constructs an infinite family of tightly upper-embeddable 2-connected cubic graphs. Thus the present theorem must not be interpreted as a classification of tight upper-embeddability; an optimal tree may have no heavy odd component even where a nonoptimal tree does. The source also characterizes ample two-face embeddability in Theorem 5.3 using an optimal tree. We do not claim priority over these results. Targeted searches on 2026-12-15 for the present arbitrary-tree heavy-odd/digon classification did not find an exact antecedent; independent novelty review remains pending.

The [standalone C++ checker](../sims/bridgeless_cubic_heavy47.cpp) independently enumerates every labelled loopless cubic multigraph through order eight by upper-triangular edge multiplicities. It tests connectivity after deleting each edge occurrence, detects digons and full expansions directly, and enumerates exact spanning-tree masks until finding a heavy odd cotree (or exhausts all trees). Local strict g++ compilation and run PASS:

| Order | All labelled cubic multigraphs | Connected bridgeless | Dipole | Fully expanded | Some heavy odd tree | Tree masks accepted/examined |
|---:|---:|---:|---:|---:|---:|---:|
| 2 | 1 | 1 | 1 | 0 | 0 | 3 |
| 4 | 10 | 7 | 0 | 0 | 7 | 13 |
| 6 | 760 | 550 | 0 | 0 | 550 | 2484 |
| 8 | 190050 | 138600 | 0 | 3360 | 135240 | 1072090 |

This finite check is independent of the structural theorem, not a proof premise. The proof above plus the structural theorem covers all orders. The earlier order-eight exact Lean witness is a special case. Request independent review of the structural theorem and this classification before promoting either companion.
