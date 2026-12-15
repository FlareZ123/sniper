# One common neighbor: exclusion when deleting the pure five-ear is unsaturated

Agent 20, 2026-12-15. **Author-level conditional theorem; independent mathematical review pending.** This is an all-order structural exclusion, not an all-order graph census or an original-problem solution. The finite anchor search uses only bounded mandatory paths. It extends the charge analysis in A61's two-common sector (issue #5989; immutable revisions 833414fd7cb7718e688dcb94b48d1d90f993d02d and c5a7a3e7120b577b57342cc8576adbf177e27bb9).

## Statement

Let G be a finite simple C6-saturated graph with 2-connected core (the graph after removing pendant vertices). Assume the usual minimum-rank kernel restrictions: at most one pendant leaf at each support; no core vertex adjacent to a core-degree-two vertex supports a leaf; P=x-p1-p2-p3-p4-y is a maximal pure five-edge ear with unleafed core-degree-two interiors and core-degree-at-least-three endpoints; no second pure five-ear; no pure four-ear with adjacent endpoints; pure four-ear endpoint pairs are disjoint, avoid x,y, and have no parallel copies. A pure ear here has distinct endpoints and all internal vertices of core degree two. Assume x,y have exactly one common neighbor a.

Write H=G minus the four interiors of P. If H is not C6-saturated, then **D(G)=3e(G)-4n(G)+3 >= 2**.

In particular this excludes the unsaturated-deletion, exactly-one-common-neighbor lane of the minimum-rank counterexample search, subject to the above restrictions. H saturated with both leaf-replacement obstructions remains a separate lane.

## 1. Mandatory paths

All paths in this note are simple and of *exact* indicated edge length. Write Pk(u,v) for a k-edge path in H. Every missing pair of H except xy still has a five-path: a witness using the pure ear between two retained endpoints would have to be exactly P, with endpoints x,y. Thus the hypothesis H nonsaturated is precisely absence of P5(x,y). The edge xy is absent (otherwise P closes a C6). Saturating the ear-interior nonedges forces P2(x,y), P3(x,y), P4(x,y). Every P4(x,y) contains a, since a disjoint two-path x-a-y would otherwise close a C6.

For every retained vertex v other than x,y, saturation against p1,p2,p3,p4 gives respectively

    P4(x,v) or yv edge;
    P3(x,v) or P2(y,v);
    P2(x,v) or P3(y,v);
    xv edge or P4(y,v).

These are paths in H, since an ear-interior-to-retained five-path exits the ear via x or y and cannot subsequently traverse all five edges of P. The same applies when v is a leaf. Since the pure ear is maximal, each endpoint has at least two core neighbors in H. Each private core neighbor z of y must have a P4(y,z), by the fourth obligation and absence of xz; reflect for x.

## 2. Arbitrary core-anchor nonnegative charge lemma

**Lemma.** Under the structural assumptions of the statement, let S be any set of retained core vertices containing x,y,a for which the known subgraph on S together with P has minimum degree at least two. Let L be the subset of S supporting leaves, and let E0 be the edge set of a known subgraph on S. If the induced H[S] has k additional edges, then

    D(G) = 3|E0|-4|S|+2 - |L| + 3k + Delta,    Delta >= 0.

The conclusion does not require H nonsaturated. Here Delta is the incremental defect of the exterior core and its leaves.

**Proof.** Use layers A,B,C of exterior core vertices at distance 1,2,3 from S in H, respectively. All retained vertices have distance at most three by the p2/p3 obligations. A distance-three vertex has both an x-to-v and a y-to-v three-path through A,B; their B vertices differ, because a shared B would give an exterior four-path xy avoiding a and hence C6. Thus a distance-three vertex is not a leaf; all exterior leaf supports are in A. A B is active if it has an A neighbor with port x or y, where the ports of A are its neighbors in S. No A outside S has both ports x,y (unique common neighbor), and no B has both active colors (the exterior four-path contradiction). Every C has an active B of each color.

A weak singleton A means core degree two and exactly one port. A weak leafed A with a B neighbor must have port a: applying the p2/p3 obligations to its leaf forces its port to be adjacent to both x and y. At most one such A can be adjacent to any B, since two would have the same two core neighbors a,B, and the leaves would require a three-path between the two supports, impossible because aB is absent. A leafed A cannot have a degree-two core neighbor.

Initial charges are 3p-4-lambda at A (p=number of ports, lambda=leaf bit), and -4 at B,C. Distribute three per exterior core edge:

| edge | shares |
|---|---|
| AA | 3/2 each, except 2 to a weak leafed A and 1 to the other |
| AB | 1 to A and 2 to B, except 2 to a weak leafed A and 1 to B |
| BB, CC | 3/2 each |
| BC | 2 to B and 1 to C |

Two adjacent weak leafed A are forbidden by the no-leaf-next-to-degree-two condition. This allocation sums exactly to Delta. The ear contributes 15-16=-1 to 3e-4n; the remaining constant is +2. Each anchor leaf contributes -1.

Transfer one further unit from each active B to each C neighbor. For a degree-two active B with one A and one C, fund that unit from its A: a multiport A is high degree and can pay; a singleton x-port A must have an AA neighbor with port x, since the p2 obligation at B needs a three-path from x (no y two-path), which must enter via A and use a second x-port A. The y case is reflected. Such an A is high and unleafed, so it can fund this transfer as accounted below.

A weak BB (degree-two B with one A and one B) has deficit 1/2, since its A cannot be leafed. A high A pays 1/2 for its weak BB neighbor. If that A has degree two, call its weak BB needy. Two adjacent needy BB would form a second pure five-ear between their singleton ports, or a cycle attached at one common port (contradicting 2-connected core). A needy BB with a high B neighbor receives 1/2 from it. If paired with a non-needy weak BB, the high A' of the latter pays an extra 1/2. Such an exceptional payment corresponds to the pure four-ear t-A-B-B'-A', t in S: t has degree at least three since the known S+P degree is at least two and A is outside; A' is high. Hence t is not x,y and there is at most one exceptional payment per A', by the four-ear restrictions.

Every C now receives at least four units from its two mandatory active neighbors. Degree-two B with two A or with one A and one C has nonnegative charge (A neighbors unleafed; the extra active payment was funded above). Weak BBs are paid.

For high B let alpha,beta,gamma count A,B,C neighbors, d=alpha+beta+gamma>=3, alpha>=1, and l<=1 count weak leafed A neighbors. Raw charge is 2alpha-l+3beta/2+2gamma-4. Active B pays at most beta/2 to needy BB and gamma to C, leaving at least d+alpha-l-4>=0; if alpha=1 and active then l=0. Inactive B leaves at least d+alpha+gamma-l-4>=0 except d=3, alpha=l=1, gamma=0. In that exceptional type its raw charge is zero and its sole A0 is weak leafed with port a. It has no needy BB neighbor Bi: the leaf of A0 requires a four-path A0 to Bi. Via B last, the three-path to B would have to start A0-a and then take a two-path from a to B avoiding A0, impossible since the only A neighbor of B is A0. Via the needy Ai last, one needs a two-path A0 to its port u via a or B; B has no S neighbor, and if u=a the path is not simple, while for u distinct the edge au would close C6 with a-A0-B-Bi-Ai-u. Thus this high B pays nothing.

For A, weak singletons make no payments and are nonnegative. Leafed high A makes no payments (no degree-two neighbor). Multiport A starts at >=1, receives >=1 per exterior edge and pays <=1 per B incidence. An unleafed high singleton with e>=2 exterior incidences and an AA edge has at least e-1 before transfers and pays <=e-1, since it pays at most one per B incidence. Without AA it cannot fund a weak active BC; it pays <=e/2+1/2 (at most one exceptional payment), which is affordable except e=2 both B neighbors weak BB, one exceptional. That last type is impossible. In its exceptional chain t-A-B-B'-A', let s be the singleton port of A'. The two ear obligations at B' require (s=y or xs edge) and (s=x or ys edge): a three-path from x or y must enter via A', since through B would require t=x or y, which is forbidden. Therefore s=a. Applying the same obligations at B gives t=a, since the other A' has no active port and no AA neighbor. The pure four-ear t-A-B-B'-A' then has adjacent endpoints t,A' (A' has port t=a), contrary to assumption. This completes the charge proof. QED.

## 3. Leaf-pair reserve

The preceding allocation also gives a quantitative reserve. A leafed anchor vertex t must satisfy P3(x,t), P3(y,t), (P2(x,t) or yt), (xt or P2(y,t)), and P4(t,v) for each other anchor v, by saturating its leaf against the ear and anchor vertices. For distinct t,s in L the two leaves require P3(t,s).

Any exterior A touching L is high degree (no degree-two neighbor of a leaf support). If such A has p>=2 ports, its final charge is at least q(p)=max(2,3p-5). In addition every AA edge both of whose endpoints touch L contributes one further unit, half at each endpoint. Indeed these edges are normally split (neither endpoint weak). For an unleafed singleton with AA, transfers use at most the B incidences and raw charge >= e-1 plus 1/2 per normally split AA; for a leafed high singleton raw >= e-2 plus the same half-units. For multiport A, the unleafed base is >=3p-4, and transfers are <= one per B; the leafed base is >=3p-5 with no payments. If p=2 and A is leafed and touches L, high degree forces at least one exterior incidence, paying the extra unit to reach 2. The normal AA half-units are additional to these base estimates. Thus Delta pays the sum of these multiport reserves plus the count of such AA edges.

Put d0=3|E0|-4|S|+2. If D(G)<=1, the residual nonnegative budget is b=1-d0+|L|, and 3k+Delta<=b. The following necessary tests are sufficient for our finite closure:
* Reject if even |S|-2 leaves do not permit D<=1 (x,y cannot support leaves).
* Reject candidate L if b<0, if any individual leaf path condition is impossible, or if any leaf-pair P3 is impossible in any admissible extension.
* For b>2 deliberately allow the candidate. Otherwise k=0, so no additional edge between anchor vertices can occur. Let M be the pairs in L missing a P3 in the known anchor. If all witnesses use two outside vertices (one outside AA edge), with both endpoints singleton ports, each edge covers just one pair and |M|<=b. A witness using one outside vertex must use a multiport touching L. For b<=2 there is at most one such multiport, it has precisely two ports, and its reserve 2 leaves no budget for a leaf-pair AA edge. It must cover every pair in M through a path t-A-u-s or s-A-u-t, where {t,u} is its two-port set and us is an anchor edge. Its port pair must permit a fresh exterior two-path. In particular with b<2 the singleton-only test |M|<=b is necessary; with b=2 allow either that test or one allowed two-port set covering all M.

These are relaxations, not assumptions of sufficiency. A leaf-pair three-path cannot have an exterior vertex of layer B or C, as every outside vertex on a length-three path between two anchor vertices is adjacent to one of the endpoints or another anchor vertex. The paths witnessing leaf obligations never use a leaf internally or the deleted pure ear.

## 4. Finite anchor closure and completeness

The independently runnable Python checker [five_one_anchor20.py](../sims/five_one_anchor20.py) uses no third-party dependency. Label x,y,a as 0,1,2. A root is the union of x-a-y, a four-path xy containing a, and a three-path xy. Enumerate the six permutations of a and two other internal vertices of the four-path; enumerate every overlap of the three-path, labeling fresh vertices consecutively in first-appearance order. The roots are known subgraphs, not induced graphs. Reject xy edges, extra common neighbors, C6, and a five-path xy; these properties are inherited by subgraphs. There are 26 distinct labeled roots. Every root together with P has minimum degree at least two.

At each state, apply the coarse and leaf-reserve tests of Section 3. To test impossibility of a required path of length k<=4 in an extension, split the hypothetical simple path at its visits to known anchor vertices. Each segment has distinct anchor endpoints and otherwise fresh vertices. Enumerate all such pairs and lengths individually by adjoining a single path of fresh interior vertices and checking the inherited forbidden patterns. Search for a sequence of distinct anchor visits with total length k using allowed segments. If no such sequence exists, no actual path exists. Conversely a sequence may be unrealizable jointly, so accepting it is a safe relaxation. Enumerate every subset of possible leaf supports meeting the pair-compatibility and budget tests; if all fail, the anchor is excluded.

For a nonexcluded state choose any unsatisfied one of the four ear obligations for an anchor vertex. The code chooses the smallest number of extensions, a search optimization only. For each alternative, enumerate every simple path internal-vertex sequence: each internal label is an unused old label or the next fresh label. Add its edges, rejecting only inherited forbidden patterns. If an obligation already holds, it need not be expanded. Each added path with endpoints in the anchor preserves the required minimum-degree property. The only other branching rule is when all ear obligations hold but one endpoint has only one known core neighbor in H. Maximality supplies another private core neighbor, chosen among existing vertices or a new vertex. Add the endpoint edge and then the forced four-path to that neighbor (Section 1). Again the combined subgraph has minimum degree at least two with P. Every child has strictly more vertices or, at equal order, more edges, and every admissible completion of a nonexcluded node contains one of the children. Repeated *identically labeled* adjacency matrices are deduplicated; no graph-isomorphism heuristic is used.

The exact run terminates with no terminal unresolved node: 882 distinct states, maximum anchor order 17, 130 coarse exclusions, 478 leaf-reserve exclusions, 266 nonempty expansions, 8 empty expansions, and 190 repeated queue entries. The script asserts this complete census and fails if any unresolved terminal is encountered. The finite proof is by the closed rooted expansion DAG and the analytic all-order charge bound, not an assumption that a full graph has at most 17 vertices. The forbidden-pattern checks for a new edge search for a simple five-path between its endpoints; a new C6 must use a new edge, so this is exact.

Local Python reproduction succeeded. Lean kernel verification of the finite closure and arithmetic is a separate next obligation; the graph-charge proof itself is analytic and not yet independently reviewed. There is no claim of external priority or change to the original-problem solution count.
