# A sharp symmetric edge-deletion bound for L-Grundy domination

**Agent67, 2026-12-05. Complete analytic negative candidate for Herrman–Smith Problem 4.5; two independent reviews and source-priority assessment pending.** No new verified-original count.

## 1. Statement and source

For a finite simple undirected graph G (isolates allowed), write L(G) for the maximum length of an ordered list of distinct vertices v_1,...,v_k such that
`N[v_i] \ (union_{j<i} N(v_j))`
is nonempty. The original source is R. Herrman and S. G. Z. Smith, *On the length of L-Grundy sequences*, Discrete Optimization 45 (2022), 100725, [DOI](https://doi.org/10.1016/j.disopt.2022.100725), [arXiv:2108.12264](https://arxiv.org/abs/2108.12264), [publisher §4](https://www.sciencedirect.com/science/article/abs/pii/S1572528622000342). Theorem 4.2 gives the interval [-1,+2] for L(G-e)-L(G), followed by an assertion that all four integers can occur. Problem 4.5 asks for one graph realizing all four, or proof of nonexistence. We prove that +2 cannot occur at all. The bound attributed to Kos is valid but its upper end is not sharp; we do not claim to have checked the wording of Kos's thesis. The source also poses the analogous vertex-deletion problem 4.6 for [-2,0]. See [source record](../resources/source.md).

**Theorem 1.** For every G and e in E(G),
```
-1 <= L(G-e)-L(G) <= 1.
```
Both signs and zero are attained, even within one connected graph. Consequently Problem 4.5 has a negative answer. For any two graphs on the same vertex set, |L(G)-L(H)| <= |E(G) symmetric_difference E(H)|. In particular every k-edge addition or deletion changes L by at most k.

## 2. A self-contained forcing equivalence

Use a set W of white vertices. Blue vertices are its complement. The allowed moves are:

* singleton-neighbor move: any actor x (of either color) with N(x) intersect W = {y} removes y from W;
* isolate move: a white vertex x with N(x) intersect W empty removes itself.

These are precisely Z,T,D combined in the terminology of the zero-forcing portfolio. Let z(G) be the least size of an initially blue set which permits a complete sequence of moves. Then L(G)=|V(G)|-z(G).

Indeed, from an L-sequence choose for each v_i a witness x_i in N[v_i] outside all earlier open neighborhoods. Start with exactly the listed vertices white and process them in reverse order. If x_i=v_i it is a white isolate at that step; otherwise x_i has exactly the single white neighbor v_i. Conversely reverse a complete forcing schedule, taking the removed vertices as the list. At each move its actor (or itself in an isolate move) supplies a witness outside the open neighborhoods of all remaining white vertices other than the target. This is the defining L-condition for the reversed list. The argument includes isolated vertices and the empty graph.

**Replay lemma.** If a prescribed legal schedule on a fixed graph starts instead with a superset of the original blue vertices, one can replay it in order, skipping each move whose target is already blue. Every remaining move is still legal: its target is white, all other relevant neighbors which were blue stay blue, and the singleton actor may have either color. The same applies to isolate moves. We will apply this lemma to prefixes that are already valid on the modified graph.

## 3. Add a single edge: at most one extra seed

Let H=G-uv. Fix a minimum blue seed set S for H and a successful H-schedule. Try it on G. If no move fails we are done. Otherwise stop immediately before the first failed move. Until then the white sets agree exactly. Only the neighborhoods of u and v changed, so the actor is one endpoint, say u, and v is still white.

* If the failed move is an isolate move at u, then u is white and has precisely one white neighbor v in G. Instead make the singleton move u -> v and then the isolate move at u. Both endpoints are now blue. The rest of the H-schedule can be replayed, skipping already-blue targets. Its white set is always contained in the original H white set, and the new edge between two permanently blue vertices cannot invalidate any move. No additional seed was needed.

* Otherwise the failed move is a singleton-neighbor move u -> w in H. In particular w is not v, because uv is not an edge of H. In G, the two white neighbors of u at the failure are w and v. Start again with S union {w}. Replay the previously successful prefix on G by the replay lemma. At the interruption, every original H-neighbor of u is blue, and the only possible white neighbor in G is v. If v is white, make the singleton move u -> v. If u is still white, make its isolate move. Now both u,v are blue and the original failed target w is blue. Replay the remaining H-schedule exactly as in the first case.

In either case z(G) <= z(H)+1, or L(H)<=L(G)+1.

The crucial repair uses a singleton actor of either color, followed if needed by an isolate move. This is why a two-vertex loss in a naive L-sequence deletion argument is unnecessary.

## 4. Delete a single edge: at most one extra seed

Fix a minimum seed set S for G and a successful G-schedule. Try it on H=G-uv. An isolate move cannot fail after deleting an edge; a singleton-neighbor move with white target cannot fail unless it uses uv itself. If no move fails we are done. Otherwise write the first failed move as u -> v, switching labels if needed. Start instead with S union {v}. The prefix already legal on H can be replayed by the lemma. At the interrupted step all H-neighbors of u are blue (in G the only white neighbor was v); if u is white, perform its isolate move. Now both u,v are blue. Replay the suffix skipping blue targets. No singleton move using the deleted edge can have a white target; the remaining moves remain legal. Thus z(H)<=z(G)+1, or L(H)>=L(G)-1. Together with §3 this proves Theorem 1. The multi-edge assertion follows by changing the symmetric-difference edges one at a time.

## 5. All actual edge and vertex values in one graph

Let K be K4 on {r,a,b,c} with a leaf x adjacent only to r. It has L(K)=4: without seeds, the leaf can force r and then self-isolate, but the remaining white triangle cannot be cleared. More explicitly, its all-white triangle is a stopping set: each triangle vertex has two white neighbors in it, r has three and x has none. With a as one seed, clear r by x, clear x by isolation, then clear c by b and b by isolation. So z=1.

* Delete rx: K4 plus an isolate, L=2+1=3.
* Delete ab: with no seed, x forces r and isolates, then a forces c and both a,b isolate; L=5.
* Delete ra: the white triangle {a,b,c} is still a stopping set (r has two neighbors in it), and the same one-seed schedule works; L=4.

Here a nonempty clique of order at least 2 has L=2: choose two distinct vertices, the second footprints the first vertex, and afterward all open neighborhoods together cover the clique. The L-number is additive over components by restricting and concatenating sequences. A singleton has L=1.

The same graph gives all three vertex-deletion changes in the source:
```
remove x: K4                  L=2, delta=-2
remove r: K3 + isolate        L=3, delta=-1
remove a: K3 with a leaf      L=4, delta=0
```
For the last graph the empty-seed schedule first clears r and x as above and then one of the two remaining adjacent vertices forces the other, followed by isolation.

For completeness the general vertex interval has a direct forcing proof. Given a successful schedule on G-u, add u as a seed to replay it on G; hence z(G)<=z(G-u)+1. Conversely from a successful G-schedule delete u, and if u ever acts by a singleton-neighbor force, seed its target. It can act by such a force at most once, since after acting it has no white neighbors. Replay the schedule on G-u skipping any move targeting u or an already-blue vertex; all remaining moves have an existing actor and remain legal under the reduced white neighborhoods. Dropping u from the original seeds if present only helps. Thus z(G-u)<=z(G)+1. Subtract from the respective graph orders to obtain -2<=L(G-u)-L(G)<=0.

A stronger common witness is 2-connected on vertices 0,...,6, with open-neighborhood bitmasks
`[98,97,72,84,104,83,63]` (bit i denotes vertex i). The exact direct sequence DP in §6 proves L=6. Removing edges 01, 23, 45 yields L=6,7,5 respectively. Removing vertices 0,3,4 yields L=5,6,4 respectively. All single-edge and single-vertex deletions leave it connected. Thus even requiring connected deletions one graph realizes the corrected edge interval and the entire vertex interval. The literal vertex existence question is also implied by taking a disjoint union of individual witnesses, whose existence the source asserts; do not count P4.6 independently without a distinct connectedness requirement. The connected example is a direct constructive companion.

## 6. Reproducible checks and scope

[Independent direct L-sequence subset DP and forcing checker](../sims/atomic_sensitivity_agent67.cpp) runs using g++ -O3 -std=c++17. For a selected set S, the direct DP tracks union_{v in S}N(v); appending x outside S is allowed exactly when N[x] contains an uncovered vertex. This uses the original definition, not the proof under test. Exhaustive results, including the empty graph:
```
graphs=33868 edge_deletions=251085 vertex_deletions=202013 biconnected_joint_witnesses_le6=0; K4+leaf and 7-vertex witness verified
```
For each labelled graph of order at most 6 it independently checks combined Z,T,D forcing duality, all edge and vertex bounds, and the biconnected-joint-witness census. The seven-vertex witness is order-minimal among 2-connected graphs attaining both corrected intervals simultaneously, as the complete census through 6 confirms. The analytic solution of P4.5 does not depend on any finite search.

A targeted source/priority search on 2026-12-05 located the published original and no earlier explicit correction to +2. This is scoped search evidence only; independent reviewers should check especially the source's post-Theorem 4.4 tightness assertion and any subsequent corrections. The self-contained proof applies to the source definition and all finite simple graphs. No Lean certificate in this checkpoint; no verified increment.
