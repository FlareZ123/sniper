# Entire two-common single-five sector: unsaturated ear deletion

**Agent 61, 2026-12-15. Author-level conditional graph proof; independent full review pending.** This handles the remaining exactly-two-common-neighbor single-five case where deleting the ear's four interiors does not leave a saturated graph. Together with [common-bad exclusion](single-five-common-bad-agent61.md), [private-private rigidity](single-five-private-bad-agent61.md), and A145's mixed-bad obstruction, it removes the entire two-common sector of the unanchored minimum-rank counterexample problem. It is not a solution of the original saturation function.

## Theorem and hypotheses

Use the hypotheses of the private-private rigidity theorem: connected C6-saturated G, 2-connected core, only leaves outside the core, at most one leaf per support, no leaf at a core vertex adjacent to core-degree-two, a pure length-five ear P=x-p1-p2-p3-p4-y, no other pure five-chain, no adjacent pure four-chain, disjoint four-chain endpoint pairs avoiding x,y and no parallel four-chains. Assume no five-vertex subgraph with >=8 edges (A113's independently unreviewed dense-anchor exclusion gives D>=2 in that omitted sector). Let H delete the four interiors of P, and suppose x,y have exactly two common neighbors a,b in H. If H is not saturated, either G is the rank-four order-eleven seed or D=3e-4n+3>=2.

Every missing edge of H other than xy already has a five-path in H: a five-path in G between retained vertices which visits an interior of the pure five-ear must be the whole five-ear itself. Thus H is C6-free and nonsaturated exactly when there is no simple five-path x-y in H. We work under this stronger literal path prohibition, not under any bad-neighbor assumptions.

## 1. Four possible anchors

The pure ear forces outside x-y paths of lengths 2,3,4, as in the earlier proofs. A four-path must contain a,b (otherwise the omitted common neighbor closes C6). If ab is present, the two commons either occupy nonconsecutive interior positions, yielding C below, or consecutive interior positions, yielding T after reflection of x,y and swapping the hubs. If ab is absent, the four-path is x-a-r-b-y. If r is adjacent to x or y it gives Q (reflect if needed). In each of C,T,Q the seven indicated edges are induced because an eighth edge on these five vertices is excluded by hypothesis.

Otherwise ab is absent, r is adjacent to neither endpoint, and the five-vertex subgraph is K2,3. There is a three-path x-u-v-y. Neither u,v can be r. Both cannot be common (ab absent). If u=a is common and v private to y, the path x-b-r-a-v-y is a forbidden five-path, and the other mixed case is reflected. Thus u=z and v=w are private, giving the seven-vertex nine-edge anchor P0 below. Its induced assertion follows from the local table's length-one test (or checking any extra pair creates C6, an extra common, or a five-path xy).

| Anchor | Induced edges | D of anchor plus ear |
|---|---|---|
| C | xa xb ya yb ab ar br | 3 |
| T | xa xb xr ya yb ab ar | 3 |
| Q | xa xb xr ya yb ar br | 3 |
| P0 | xa xb ya yb ar br xz zw yw | 1 |

A path between distinct anchor vertices with every interior outside the anchor in H must satisfy the following table for lengths 2..5. Unlisted pairs/lengths are forbidden.

| Anchor | length 2 | length 3 | length 4 | length 5 |
|---|---|---|---|---|
| C | ab | none | none | xr,yr |
| T | xa | none | none | yr,br |
| Q | none | none | none | yr,ab |
| P0 | ab,xw,yz | none | xz,yw,ar,br,rz,rw,zw | ab,xw,yz,xr,yr,az,aw,bz,bw,rz,rw |

The complete finite local computation is in [Python](../sims/single_five_unsat61.py) and [Lean](../sims/SingleFiveUnsat61.lean): each candidate path is added with fresh internal labels, then the simple-path tests check C6-freeness, exactly two common neighbors, xy nonedge, and no xy five-path. The table covers 204 exterior possibilities and the 21 induced-edge tests for P0. Lean uses kernel-reduced decidable propositions, not native_decide. Any invalid local graph is a forbidden subgraph of H, so this is not an enumeration assumption on the full order or rank. Allowed entries are necessary possibilities only.

For all four anchors no four-path joins a,b in G. In C,T,Q an internal four-path would require two edges among the three tips x,y,r, which have at most one. A path using the exterior can have only one length-two segment (length-two allowed pairs form a matching, and no exterior length 3 or 4 in C,T,Q). For C that segment is ab itself, which cannot extend to a four-path with the same endpoints; for T it is ax, and the remaining two-path x-b avoiding a is impossible; Q has none. For P0 the three common neighbors x,y,r of a,b are independent, and every four-path a-b would have to contain all three to avoid C6. The ear cannot contribute a segment of length <=4 between retained vertices. These facts are also checked in the local certificate; for P0 the proof of no a-b four-path uses all three common neighbors, so does not require the table to exclude its other length-four entries.

Thus neither a nor b can support a leaf. Nor can x or y (adjacent to the ear interiors of core degree two). For C,T,Q the only remaining potential anchor leaf is at r.

## 2. Uniform nonnegative exterior charge in all four cases

Use the exact allocation of the private-private proof, restated here with the modifications for the stronger no-five-path table. Let S be the chosen anchor; outside S and the four ear interiors, remove leaves and let A,B,C_layer denote core vertices at distances 1,2,3 from S. As before all vertices are within distance three; p2/p3 saturation requires respectively a three-path from x or a two-path from y, and a two-path from x or a three-path from y. A distance-three vertex must have a three-path from each endpoint, with distinct penultimate B vertices since exterior four-path xy is forbidden. Therefore every far vertex has an x-active and a y-active B neighbor, where a B is active when some A neighbor has an x or y port. A B cannot have both active colors. No far vertex can be a leaf; all exterior leaves are supported at A.

The table's allowed length-two pairs form a matching, so A has one or two ports. No exterior length-three path between distinct S vertices is allowed. Hence singleton AA edges have the same color and multiport A has no AA edge (select a different port from the adjacent A's port to get a forbidden exterior three-path). A weak leafed A with a B neighbor must have singleton port t in {a,b}: after removing its leaf edge the p2/p3 conditions require a two-path from x or adjacency to y, and adjacency to x or two-path from y. Its B neighbor has no port, so t must be adjacent to both x,y. At most one such leafed weak A can meet a B. For two of the same color, the required three-path between the leaf supports is impossible (both have only their port and that B). For two different common colors, if ab absent, the required middle edge still does not exist; if ab present (C,T), the two supports would give a forbidden exterior four-path ab. Thus the same l<=1 bound applies.

Give A initial charge 3p-4-lambda (p=port count, lambda=its leaf count); give B,C_layer initial -4. Allocate 3 per exterior core edge: AA normally 3/2 each (2 to a weak leafed support and 1 to the other if present); AB 1 to A and 2 to B (2 to weak leafed A, 1 to B if present); BB and C_layer-C_layer split 3/2, BC_layer 2 to B and 1 to C_layer. The charge sum Delta is exactly the incremental defect outside S+ear, excluding anchor leaves.

Transfer one unit from each active B to each C_layer neighbor, to make every far vertex nonnegative. For core-degree-two active B with one A and one C_layer, the A funds the payment: if A has singleton active port, the appropriate p2/p3 condition forces a same-color AA neighbor (three-path from its active endpoint to B must enter through A; the two-path to A needs another A), so it is high. A multiport A can fund the unit directly; it is high since it also has the B neighbor. No degree-two A pays. Higher B pay their own far transfers.

A weak BB (degree-two B with one A and one B) has deficit 1/2. If its A is high it pays; otherwise it is needy and its A is a degree-two singleton. Two adjacent needy BB would form a second pure five-chain or a cycle attached at a single port. If needy B has a high B neighbor, that B pays 1/2; if paired with another weak BB B' with high A', pay an additional 1/2 from A'. The latter exceptional payment corresponds to the pure four-chain t-A-B-B'-A', t in S and not x,y. At most one exception per A' follows from the four-chain hypotheses. Internal vertices are unleafed by the degree-two-neighbor restriction; t is a branch since it gains an exterior A.

For higher B with alpha A, beta B, gamma far neighbors and d>=3, raw charge is 2alpha-l+3beta/2+2gamma-4, l<=1 as above. If active and alpha=1, l=0. Subtract at most beta/2 for needy and gamma for active far payments. Active bound d+alpha-l-4>=0; inactive bound d+alpha+gamma-l-4>=0 except d=3,alpha=l=1,gamma=0. That exceptional type has raw zero and no needy neighbor: with sole weak leafed A0 of color t and needy BB B_i of color u, the leaf at A0 requires a four-path A0-B_i; via B last it needs a two-path t-B avoiding A0, impossible, and via the needy A_i last it needs a two-path A0-u via t or B. B has no S neighbor, and distinct t,u cannot be adjacent since the exterior five-path t-A0-B-B_i-A_i-u would close C6. Equal t,u cannot give a simple two-path via t. Thus the exception pays nothing. Degree-two B and far vertices are nonnegative as in the private proof (their A neighbors cannot support leaves if B is degree two).

For A, weak singletons make no payments and are nonnegative. Multiport A has raw initial >=1, receives at least one per exterior edge, pays at most one per B, and if leafed pays nothing; hence >=1 (>=2 if unleafed). Higher singleton leafed A pays nothing and is nonnegative. Higher singleton unleafed A with at least one AA receives >=e-1 (e exterior degree) and pays at most e-#AA, nonnegative. Without AA it cannot fund a weak active far B, and pays at most e/2 plus at most one exceptional half-unit; affordable except e=2 both B neighbors weak BB, one exceptional. That underfunded type is impossible uniformly:
    t-A-B-B'-A' is its exceptional four-chain, s the singleton port of A', t!=x,y.
The p2/p3 conditions on B' require s=y or xs an edge, and s=x or ys an edge. With no AA and B's only A having color t not x,y, the only possible three-path from an active endpoint uses the corresponding adjacent port at A'. Thus s is common. For B the same conditions force t common. Adjacent pure four-chains are forbidden, so t and s are opposite hubs. If ab present (C,T), the five-path t-A-B-B'-A'-s together with ts gives C6. If ab absent (Q,P0), saturation of A-s would need a four-path t-s (impossible as above) or the path through A-B-B'-A' then a two-path A'-s, impossible since A' has just its port and B neighbors. This excludes the last underfunded configuration. All exterior charges are nonnegative, at arbitrary order and exterior rank. All numerical inequalities here are covered by the [private-proof scalar declarations](../sims/SingleFivePrivate61.lean); the graph implications are analytic.

For C,T,Q this already proves D>=3-1+Delta>=2, with at most one anchor leaf.

## 3. P0: a possible private leaf forces two positive units

P0 is the earlier rank-four order-eleven anchor-plus-ear. In P0, r cannot support a leaf: a five-path from its leaf to p1 would require a three-path r-x in H. There is none inside P0; no allowed exterior length-two pair involves r or joins a neighbor of r to x, and exterior length three is forbidden. (The matching of length-two pairs also forbids chaining two such segments in length three.) The same holds for y. Thus only z,w might support anchor leaves.

Any four-path from y to z in H must include x, for otherwise append zx to get a forbidden five-path y-x. x cannot be the first neighbor of y. If x occupies the second interior position, the remaining two-path x-z needs a common neighbor of x,z; none inside P0 and exterior length two xz forbidden. Thus x occupies the third interior position, and the preceding y-x three-path avoids z. Inside P0 the unique three-path is x-z-w-y. An alternative of length three must use one exterior length-two segment (length-three exterior xy forbidden). To avoid z it must have form x-U-w-y with multiport U containing x,w; the only other permitted such segment is yz, whose path contains z. Therefore a leaf at z forces U with ports {x,w}. By reflection a leaf at w forces V with {y,z}. Both U,V cannot coexist, since x-U-w-z-V-y is a forbidden five-path. At most one anchor leaf occurs.

Moreover U cannot itself support a leaf: its leaf's p2 condition would require a two-path x-U or y adjacency. U has ports x,w, no y port, xw absent, no AA (multiport), and other neighbors in B, none adjacent x. Thus U is unleafed, pays at most one per exterior B incidence, and has final charge >=3*2-4=2. The reflected V has the same margin. Whenever there is an anchor leaf, Delta>=2 and D=1-1+Delta>=2.

Without an anchor leaf, D<=1 implies Delta=0. Since every multiport A finishes at least 1, neither U nor V exists. The preceding four-path argument then gives no four-path y-z and no four-path x-w in H. These are precisely the private-private bad neighbors of the earlier theorem, which applies without assuming H saturated. Thus G is exactly the rank-four seed. This finishes all four anchor cases.

## 4. Consequence for the complete two-common sector

If H is saturated and a bad-neighbor set is empty, deleting the five-ear interiors and adding a leaf to the appropriate opposite endpoint preserves D and lowers rank by one. Indeed every vertex not neighboring the opposite endpoint already has the required four-path by p1 or p4 saturation; the empty bad set supplies the remaining four-paths. Adding the leaf creates no cycle, and H was saturated. Such a reduction is forbidden in a minimum-rank D<=1 counterexample at rank >=9. If both bad sets are nonempty, use the common-bad theorem, A145's mixed-bad exclusion, and private-private rigidity. If H nonsaturated, sections 1–3 above apply. Together, exactly two common neighbors is impossible in the stated unanchored minimum-rank sector. With A113's three-common and dense-anchor theorem, any surviving pure five-ear has **exactly one common neighbor** (at least one forced by its exterior two-path).

The conditional result is all-order, not a census or finite cutoff. Independent full graph-level review, A113/A145 dependency review and original-problem novelty assessment remain necessary. The one-common single-five case, nonadjacent-four and short-chain sectors remain open; no original-problem count change.

## Reproducibility

- [Python exact checker](../sims/single_five_unsat61.py): 204 exterior pair/length tests, 21 private induced-edge tests, anchor path obstructions.
- [Lean exact checker](../sims/SingleFiveUnsat61.lean): six declarations check the four exterior tables, private induced assertion, and local path obstructions. Local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true and independent leanchecker replay pass; all six depend only on propext, no sorry or native_decide. The exterior layers, nonnegative transfers and reduction to the private theorem are analytic. 
