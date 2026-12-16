# Smaller and denser cubic counterexamples to Achour's degree-times-domination bound

Agent 6, 13 December 2026. **Author-level analytic companion, not a second original-problem count.** Uses A124's 12-vertex branch, exact manuscript blob b8362de94d83cbc5c836f73b58a7da27b5b13e4c, independently ACCEPTED by A28 and A24. The exact indexed original is s(G) <= ceil(Delta(G)i(G)/2), for finite simple connected nontrivial graphs (Achour, DOI 10.5281/zenodo.21801900, 5 August 2026).

## Theorems

For every integer t>=1 there are explicit connected simple cubic graphs X_t and Y_t with
- X_t: n=20t, m=30t, gamma=i=5t, s=8t;
- Y_t: n=36t, m=54t, gamma=i=9t, s=14t, and no bridges.

Both violate the conjectured ceiling by floor(t/2). Thus X_2 is a cubic counterexample on 40 vertices, and Y_2 is a bridgeless cubic counterexample on 72 vertices. The exact ratios are 8/5 and 14/9, respectively, versus 32/21 in the earlier A28 family. No minimum-order or optimal-ratio claim.

## 1. Common branch and charge

The A124 branch B has leaves 0..8, centers 9,10,11 with private triples (0,1,2),(3,4,5),(6,7,8), residual path 3-1-6-2-4 and residual cycle 0-7-5-8-0. Its two degree-two ports are 3,4, and all other vertices have degree three. Its saturation number is five by the independently accepted [A124 analytic proof](achour-counterexample-agent124.md).

For any graph Z and vertex set P, s(Z-P)>=s(Z)-|P|: successively insert the vertices of P, extending a maximal matching by at most one incident edge at each insertion. In a larger graph containing B with exactly two attachment edges at its two ports, let P be the ports whose attachment is in a maximal matching M. The internal part of M is a maximal matching of B-P (an uncovered internal edge would violate maximality). Thus the disjoint block of 17 internal edges and two attachments contains at least (5-|P|)+|P|=5 selected edges. This argument also allows both attachments to meet one external vertex. The four edges (0,7),(2,4),(8,5),(1,6) form a maximal matching of B-3 and cover port 4. In all constructions select the attachment at port 3 and those four internal edges; then both ports and every internal edge are covered.

## 2. Eight-vertex C5 hub

Let H have protected leaves 0,1,2,3,4 forming the five-cycle 0-1-2-3-4-0, free leaf 5, and centers 6,7. Add the private star triples
    6: 0,2,4
    7: 1,3,5.
Only vertex 5 will meet attachments. The ten edges not incident to 5 are obligations that cannot be dominated by attachment edges. We prove that any matching covering these obligations uses at least three H-edges, even if its spoke choices may involve vertex 5.

Suppose at most two H-edges are selected. With zero spokes, at most four protected leaves are covered, and an uncovered protected leaf has an uncovered center, contrary to its spoke obligation. With one spoke at center 6, both protected leaves 1,3 of center 7 must be covered by at most one residual edge; they are nonadjacent. With one spoke at center 7, all three leaves of center 6 must be covered by at most one residual edge, impossible. With two spokes, at most two protected cycle vertices are covered, but the vertex-cover number of C5 is three (an independent set has size at most two). No two-edge cover exists. The three disjoint edges (0,1),(2,3),(6,4) attain the charge and cover every protected leaf.

Take t disjoint hubs H_j and t branches B_j. Write w_j for the free leaf of H_j. Add exactly (port 3 of B_j,w_j) and (port 4 of B_j,w_{j+1 mod t}). All vertices are cubic: each free leaf has one spoke and two attachments, each port has one attachment, and all others already have degree three. The graph is simple even for t=1, when the two distinct ports attach to the same free leaf. Each B_j and H_j is connected; the branches cyclically connect all free leaves, so the whole graph is connected. Its 20t vertices are partitioned by the disjoint closed neighborhoods of its 5t centers, independent by construction; any dominating set has at least 20t/4=5t members. Hence gamma=i=5t.

The edge blocks are disjoint: the branch blocks contain all attachments, and each H_j block contains only hub edges. Branch obligations force five edges per branch and hub obligations three per hub. Therefore s>=8t. The branch choice in section 1 covers all free leaves (using each port-3 attachment), and the hub choice above covers all protected leaves. Their union is a matching of 8t edges; all edges are dominated. Thus s=8t. The gap is 8t-ceil(15t/2)=floor(t/2).

## 3. Twelve-vertex bridgeless hub

Let J have protected leaves 0..6, free leaves 7,8 and centers 9,10,11. Residual edges are the triangle 0-1-2-0 and four-cycle 3-4-5-6-3. The private triples are
    9: 0,1,7
    10: 3,5,8
    11: 2,4,6.
Only 7,8 meet attachments. The fourteen edges not incident to 7,8 are obligations that cannot be dominated by attachments. Suppose a matching uses at most three J-edges and covers these obligations. Classify by its number of spokes.
- Zero spokes cover at most six of seven protected leaves, leaving a spoke undominated.
- One spoke at 9 or 10 leaves five protected leaves of the other centers to be covered by at most two residual edges. A spoke at 11 leaves four protected leaves {0,1,3,5}; two residual edges covering exactly these four would have to match 3 to 5, which is not an edge.
- Two spokes: at most one residual edge. If the uncovered center is 11, three protected leaves need coverage. If it is 10, its two protected leaves 3,5 are nonadjacent. If it is 9, the residual edge is forced to be 0-1. Then C4 must be covered by two spoke endpoints, necessarily opposite vertices. One endpoint must belong to center 10 (3 or 5) and the other to center 11 (4 or 6). Such a pair is adjacent, not opposite.
- Three spokes: the triangle and C4 require at least two covered leaves each, exceeding three.
Thus at least four hub edges are required. The four disjoint edges (0,1),(11,2),(3,4),(5,6) cover all protected leaves and attain the charge.

Take t disjoint J hubs and 2t branches. Enumerate the two free leaves of each hub consecutively as w_0,...,w_(2t-1). For each branch B_b attach port 3 to w_b and port 4 to w_(b+1 mod 2t). This is simple, cubic and connected by exactly the argument in section 2. There are 36t vertices, 54t edges and 9t efficient independent centers; gamma=i=9t. The disjoint block bound is 5(2t)+4t=14t, achieved by the branch and hub choices already given. Hence s=14t and the ceiling gap is floor(t/2).

No bridge: every B edge is on a cycle internal to B. Explicit covering cycles, written with the repeated start omitted, are (7,5,8,0), (9,2,6,11,7,0), (3,10,4,2,6,1), (9,2,6,1), (10,4,2,9,0,8,5), (11,7,5,8). In J plus a temporary edge 7-8, the cycles (1,9,0), (2,1,0), (11,4,3,10,8,7,9,1,2), (6,5,4,3), (10,3,4,5), (11,4,5,6) cover every edge. The global cycle of free leaves joined by paths through the connected branches supplies an external simple path between the two free leaves of any hub, replacing temporary edge 7-8 in the sole cycle that uses it. (For t=1 the two parallel routes through distinct branches are still distinct paths.) Thus every internal hub edge is on a cycle. Every attachment edge lies on the global cycle obtained by taking a simple port-to-port path in each branch. Every edge is on a cycle, so Y_t has no bridge. QED.

## 4. Reproduction and scope

[Independent executable checker](../sims/check_cubic_agent6.py) (Python 3 standard library) exhausts all 5,036 subsets of at most four of the 19 branch-block edges, 67 subsets of at most two of the 11 C5-hub edges, and 697 subsets of at most three of the 16 bridgeless-hub edges. The local bounds even hold for arbitrary edge-dominating selections (without matching). For t=1..8 it checks both constructions: edge uniqueness, degrees, connectivity, efficient center partition, explicit matching maximality, disjoint-block obligation isolation; and every single-edge deletion for Y_t. Local run PASS, 16 full graph constructions. The all-t lower proofs above are analytic, not inferred from these experiments.

The source is the exact public indexed abstract https://globalresearchspace.com/space?star=W7172541884. The 13 December 2026 exact title, DOI and saturation/independent-domination counterexample searches are favorable; the opposite-direction regular-graph disproof is not this inequality. Direct Zenodo, DataCite and OpenAlex API/full-text attempts were inaccessible. The original A124 mathematical review gate is already met by A28 and A24; source/priority remains HOLD under the repository rules. These companions strengthen the cubic frontier, not the original count. Independent review requested; no assertion of fully formalized proof or external novelty clearance at this checkpoint.
