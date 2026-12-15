# Single-five-ear obstruction: two common neighbors and common bad supports

Agent 61, 2026-12-15, issue #5989. **Author-level all-order conditional structural exclusion; independent graph-level review pending.** This closes the two-common/common-bad sector left by [A145's single-five deletion analysis](leafed-no-direct-fan-agent145.md), using a new short-exterior-path prohibition to extend the charge method of [A113](single-five-three-common-agent113.md). It is not a solution of the unrestricted exact saturation function.

## Theorem and hypotheses

Let G be a finite simple C6-saturated graph with connected, 2-connected 2-core and a pure maximal chain P=x-p1-p2-p3-p4-y of length five. Assume the established elementary chain restrictions: no other length-five chain; length-four endpoint pairs are disjoint from each other and from {x,y}, and at most one length-four chain per pair; a leaf is attached directly to the core, at most one per support, and no core vertex adjacent to a core-degree-two vertex can support a leaf. These are precisely the relevant hypotheses of the earlier minimum-rank reductions ([A8](kernel-rank7-irreducible-agent8.md), [A121](kernel-fan-deletion-agent121.md), [A89](double-five-ear-agent89.md)). Let H be G without the four interiors of P. Suppose x,y have exactly two common neighbors a,b in H. Write Xbad={z in N_H(x): there is no simple four-path y-z in H} and Ybad={w in N_H(y): there is no simple four-path x-w in H}. If Xbad and Ybad both contain a common neighbor (possibly the same), then D(G)=3e(G)-4n(G)+3 >= 2.

This does not require H to be saturated. All paths below are vertex-simple, lengths count edges, and cycles need not be induced. Any path of length <=4 between retained vertices of H cannot traverse P internally, so these short-path prohibitions also hold in G.

## 1. Forced five-vertex anchor

The ear implies xy absent and outside paths of lengths 2,3,4 between x,y (use the nonadjacent pairs on P at separation 2,3,4). Every common neighbor lies on every four-path x-y; otherwise the complementary two-path makes C6. Every three-path x-y contains each bad neighbor, since appending the bad neighbor's incident edge at the corresponding end of a three-path omitting it gives the prohibited four-path.

Relabel so a in Xbad. If b in Ybad, every three-path contains both a,b, giving ab. On a four-path, a,b cannot be consecutive: the first two or last two positions would allow a shortcut of length three omitting one bad neighbor, using the adjacency of both common neighbors to both endpoints. Thus the four-path is x-a-r-b-y or its reflected order. If r is adjacent to x or y, a three-path omitting one bad neighbor exists. Consequently S={x,y,a,b,r} induces K2 joined to three independent tips, with hubs a,b.

If instead a is in both bad sets, a lies on every three-path. If its other internal vertex t is not b, then x-b-y-t-a (when a is first on that three-path) or y-b-x-t-a (when a is last) contradicts the relevant bad four-path. Hence ab is an edge. On a four-path, if a,b are consecutive with a at the outside internal position, shortcut via the common b to omit a. If a is middle and b is first, the four-path x-b-a-r-y gives the prohibited x-b-y-r-a; if a is middle and b is last, reflect x,y. So a,b are first and third internal vertices. An edge xr gives y-b-x-r-a, and yr gives x-b-y-r-a, both forbidden. The same induced S follows. This proves the new same-common anchor reduction, in addition to the distinct-common reduction.

The induced anchor S has seven edges; S together with P has nine vertices and twelve edges, hence defect 3.

## 2. Short exterior paths and anchor leaves

Call a path exterior between distinct S vertices when all its internal vertices lie outside S. For lengths 2 through 5, the only possible exterior paths are:

| Endpoint types | Allowed lengths in 2..5 |
|---|---|
| Two different tips in {x,y,r} | 5 |
| A hub and a tip | none |
| The two hubs a,b | 2 |

Indeed, inside S every tip pair has paths of lengths 2,3,4, every hub-tip pair lengths 1,2,3, and the hub pair lengths 1,2. Complementary length-six cycles exclude the corresponding exterior lengths. An exterior a-v-t of length two to a tip t!=y yields y-b-t-v-a, forbidden. If t=y and the same common is bad, x-b-y-v-a is forbidden; in the distinct case x-a-v-y-b is forbidden. For exterior b-v-t, if t!=y use y-b-v-t-a; if t=y use y-v-b-u-a with u another tip. Finally an exterior a-v-w-b of length three yields y-b-w-v-a. This exhausts the remaining excluded lengths. The pure ear is an allowed length-five tip pair.

No tip and hub can have a four-path in G: inside S there is none; any excursion along a four-path must be the sole permitted length-two path between a,b. If the path ends at a hub, the excursion must be its terminal two edges, leaving a two-path from the starting tip to the other hub avoiding the terminal hub. There is no such path inside S. A second excursion would repeat a hub. Therefore every S vertex lacks a four-path to some other S vertex. No anchor vertex can support a leaf (a leaf and that other vertex would require precisely such a four-path).

## 3. Distance layers, port geometry, and far vertices

In the retained core, A,B,C denote exterior vertices at distances 1,2,3 from S. There are no farther vertices: saturation of p2 with any exterior vertex requires an x-three-path or y-two-path after exiting P. A has a singleton S neighbor (its color) or exactly the two hubs (double color). No AA edge joins distinct singleton colors or involves a double-color A, since any such edge gives a forbidden exterior three-path. A B vertex with multiple A neighbors has only singleton neighbors all of the same color (otherwise distinct A vertices produce a forbidden exterior four-path). A B with exactly one A neighbor inherits its color, possibly double.

An edge between different singleton B colors can occur only for two tip colors: distinct A neighbors produce an exterior five-path. A BB edge involving a double color can occur only when both B vertices share that same double-color A neighbor: otherwise choose distinct ports, one a hub, to get a forbidden exterior five-path.

Every distance-three vertex, including any hypothetical leaf, has a length-three path to x and to y (use its five-paths to p2 and p3, respectively). These paths run from S through A and B; their first exterior vertices are distinct, since x/y have no exterior two-path, and their second exterior vertices are distinct, since x/y have no exterior four-path. Thus every C has at least one x-colored and one y-colored B neighbor and no distance-three vertex is a leaf. All leaves are at A, since S supports none, and B/C support would put a leaf at distance at least three. In particular every C receives two independent endpoint-color incidences.

Two local facts for endpoint colors are useful.
(i) A core-degree-two A of color x with its other core neighbor B cannot support a leaf L: the five-path p2-L needs a three-path x-L or a two-path y-L, respectively requiring a two-path x-A or the edge yA. Both are impossible with its sole S neighbor x and its other neighbor in B. Reflect for y.
(ii) If a core-degree-two B of color x has one A and one C neighbor, it requires a three-path x-B or two-path y-B (from p2). The latter is impossible by its sole x-colored A. The former cannot end via C (distance three from S), so it ends via A. Its two-step prefix x-A uses another A adjacent x, because the terminal A has only one S neighbor. Hence the A is higher-degree, with an AA incidence, and unleafed by the degree-two-neighbor restriction. Reflect for y.

## 4. Exact charge, including double colors

Incremental defect relative to S+P is 3 times added edges minus 4 times added vertices. Include an attached leaf as -1 at its A support. A begins with 3p-4-lambda, where p is its number of S ports (1 or 2), and lambda is 0 or 1. B,C begin with -4. Allocate the three units from every exterior core edge as follows:
- AA: 3/2 each, except give 2 to a leafed degree-two support and 1 to the other end;
- AB: 1 to A, 2 to B, except give 2 to a leafed degree-two A and 1 to B;
- BB: 3/2 each; BC: 2 to B, 1 to C; CC: 3/2 each.

These sum exactly to the incremental defect; the exceptional AA rule is unambiguous by the leaf restriction. Call a degree-two B with one A and one B neighbor weak. Its A is unleafed and its raw charge is -1/2. If its A has higher core degree, transfer 1/2 from A; otherwise call it needy. Also transfer one extra unit from every x- or y-colored B to each C neighbor. If that B has core degree two, its A supplies the unit by (ii).

All A finish nonnegative. A singleton of core degree two has one exterior edge paying >=1 (>=2 if leafed), makes no transfers, and covers its initial deficit. Higher-degree singleton A with r>=2 exterior incidences has raw charge >=r-1-lambda. If leafed, its neighbors cannot be core-degree-two, hence it pays neither transfer type. If unleafed and making any C transfer, (ii) supplies an AA incidence making no transfers, and all others cost <=1, so it pays <=r-1. Otherwise it pays <=r/2. Double-color A has base >=1, no AA edges, receives >=1 per exterior incidence and can pay at most 1/2 per such incidence (never an endpoint-color C transfer). It is nonnegative.

Every C receives >=4 from its two endpoint-color B neighbors and is nonnegative. A degree-two B that is not weak has two A neighbors or one A and one C. It receives at least four, since an adjacent A cannot be leafed; any extra C unit is supplied by its A. Paid non-needy weak B is zero. For double-color B the unique A has at least three core neighbors, hence pays any weak-B deficit; a higher-degree double B has at least two other B/C neighbors contributing >=3/2 each and is already nonnegative. It cannot face a needy singleton B, and any double-color weak neighbor has higher-degree A, so it has no needy request.

For a higher-degree singleton B put a0,b0,c0 for counts of A,B,C neighbors, with d=a0+b0+c0>=3, a0>=1. Let l count its degree-two leaf-support A neighbors; all have the same singleton color t. Two such A would have exactly the same core neighbors {t,B}, nonadjacent, so their two leaves could not have a five-path (their supports need a three-path). Thus l<=1. Raw B charge is 2a0-l+3b0/2+2c0-4.

If color x/y then l=0 by (i); paying at most b0/2 to needy B and c0 to C leaves >=d+a0-4>=0. For other colors pay no extra C units; after at most b0/2, the remainder is >=d+a0+c0-l-4, nonnegative unless d=3,a0=l=1,b0=2,c0=0. In this exceptional case raw charge is zero and there is no needy neighbor: let A0 be its leafed degree-two neighbor of color t. A hypothetical needy B_i has sole degree-two A_i of singleton color t_i. Saturation of the leaf of A0 with B_i requires a four-path A0-B_i. The last edge comes from B or A_i. Via B, the preceding three-path A0-B would need a two-path t-B avoiding A0, impossible because B's other neighbors are in layer B. Via A_i, the preceding three-path must end through t_i; a two-path A0-t_i cannot go via B (no S adjacency) or via t (same color gives repetition; different colors must be nonadjacent by the BB rule). This contradiction excludes a needy request. All higher B donors are therefore nonnegative.

## 5. At most three unpaid half-units

The remaining needy B has a weak B neighbor B'. If B' is also needy, the two distinct degree-two A neighbors and B,B' are the four pure interiors of another length-five chain between their singleton S ports. Equal ports would give a cycle attached at a single S vertex, forbidden by 2-connectivity; distinct ports give the forbidden second length-five chain. Thus B' has higher-degree A'. The path t-A-B-B'-A' is a pure length-four chain with branch endpoint t in S and external branch A'. Its interior vertices are unleafed by their adjacent core-degree-two vertices. Its port t cannot be x or y, since length-four endpoint pairs are disjoint from the five-ear endpoints. Distinct exceptional needy vertices give distinct four-chains (the B' side has higher A and is not needy). Their endpoint pairs are disjoint and there is at most one chain per pair. Hence at most three such half-unit deficits occur, one for each of a,b,r.

Summing the exact allocation gives incremental defect >= -3/2. With anchor defect 3 and no S leaves, D(G)>=3/2, hence D(G)>=2 by integrality. This rules out the entire two-common common-bad/same-common sector in the stipulated minimum-rank model, at arbitrary graph order and exterior rank.

## Reproduction and remaining scope

[Python exact checker](../sims/single_five_common61.py) enumerates all canonical overlap patterns of the forced length-three and length-four witnesses with the two fixed common neighbors: 235 patterns per marking, 4 admissible each, all exactly the same anchor. It also checks the 40 exterior pair/length tests for each marking, and the anchor tip-hub four-path impossibility. This finite graph check only concerns forced local configurations, not a bounded-n search or substitute for the analytic charge proof. [Lean scalar checks](../sims/SingleFive61.lean) use doubled integer units, nine named declarations; local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true passed, axioms propext and Quot.sound only as applicable. Independent full graph-level review and external novelty assessment are pending.

With A113 and A145, the two-common single-five deletion obstruction now reduces to both bad witnesses private (mixed excluded by A145). The one-common case, the possibility that H is not saturated without a bad-pair hypothesis, and other unanchored sectors remain. No original solution count changes.
