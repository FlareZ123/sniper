# Nonadjacent four-ear radius-two sector: exact all-rank exclusion

Agent 25, issue #5989. **Author-level analytic and exhaustive finite-resource proof.** This closes the radius-two nonadjacent pure-four-ear subclass, not the unrestricted defect conjecture. Independent graph-level review and external priority remain pending. The resource argument strengthens and simplifies [the earlier order-71 reduction](nonadjacent-four-radius2-agent25.md).

## Theorem

Let G be a finite simple C6-saturated graph with 2-connected core. Suppose x-p-q-r-y is a pure four-edge path with degree-two internal vertices and nonadjacent endpoints, and every vertex is within distance two of {x,y}. Then D=3e-4n+3>=2, except possibly the rank-four order-11 equality graph W. In particular if the four-edge path is a **maximal pure ear** (both endpoints core degree >=3), then D>=2.

The theorem requires no rank cutoff, no minimum-rank hypothesis, no adjacent-ear theorem, and no global enumeration of graphs up to some order. It uses the established all-rank leaf/support facts in [A8](kernel-rank7-irreducible-agent8.md) (individual pendant leaves, at most one per support, and no support adjacent to a core-degree-two vertex).

## 1. Local geometry and the stronger charge inequality

Let P0={p,q,r}, and let P be any other component of G-{x,y}. Every such P attaches to both hubs by core 2-connectivity. There are no leaves at the hubs by the support restriction. Their neighbor sets are disjoint (a two-path would close C6 with the ear), and there is an exterior three-path (saturate p,r). Exterior four- and five-paths also exist (saturate p,y and x,y). In particular hub distance is exactly three.

Use C=P minus its leaves, A the marks (neighbors of a hub), B the other core vertices. Write a=|A|>=2. Each mark has exactly one hue, the hub it is adjacent to. Each B has at least one mark neighbor, and each leaf attaches to a mark since radius is two. As proved in the earlier reduction, every mark has a two-path in C to another mark: a five-path from q to the mark exits P0 in two edges at a hub and then spends three edges reaching the mark. It cannot visit the other hub (distance three), nor leave this component and return without visiting another hub. Call this activation. A mark is activated via a two-marked-edge path or a B with at least two mark ports (multiport).

**Stronger leaf observation.** Every leafed mark has a marked neighbor. A five-path from q to its leaf exits at a hub in two edges, ends in the leaf edge, and so requires a two-path from that hub to the support. Since xy is absent, its middle vertex is another mark of C. Consequently ALL leaves can be charged to marked edges, with no connector charges.

**Singleton observation.** If a B vertex has no B neighbors, at least one of its attached marks has a marked neighbor. The q-to-B five-path similarly requires a three-path from a hub, whose last edge to this B comes from a mark; the preceding edge is marked. These two observations rely on nonadjacent hubs and radius two.

Define d(P)=3(e(P)+e(P,{x,y}))-4|P|. For a connected B-component J put j=|J|, k=number of attachments, eta=k-j>=0, rho=internal cycle rank. Contract all J, preserving parallel edges; R is the resulting connected multigraph's cycle rank. Write t for the marked-edge count, ell for the leaves. The exact identities from the earlier proof specialize to
```
r(C)=R+sum rho,
d(P)+1 = R+2t-ell+sum_J s_J,
s_J=j-2+2eta+3rho,
|P|=3(a+r(C))-3-d(P).
```
Every s_J>=0, with equality only at j=k=2,rho=0 (a neutral length-three link between marks). Indeed j=1 requires k>=2 by core degree, so s=2k-3>=1; j>=2 is immediate.

In the marked-edge graph, consider connected groups M with at least one edge. Write w_M=2e(M)-ell(M), where ell(M) counts leafed marks. Only a single-edge group with both marks leafed has w_M=0. Such two leaf supports need a three-path. Since their only marked neighbor is each other, and xy is absent, this path cannot visit a hub or another mark. It uses two B vertices in one connector J, giving a triangle M's edge plus its two attachments in the contraction multigraph. Triangles from distinct zero groups are edge-disjoint (different marked endpoints), so if Z counts these groups, R>=Z. Increase each zero-group cost by one, and call the resulting costs w'_M. Then
```
R_free=R-Z>=0,
d(P)+1=R_free+sum_M w'_M+sum_J s_J.
```
Every w'_M>=1. Let act(M) count marks activated by two marked edges in M. For a group of v>=3 marks, w'_M>=v-2. At v=3 a tree activates only its two endpoints and a triangle has cost >=3; for v>=4, v<=2(v-2). A single-edge group activates no marks. Hence act(M)+1_{zero group}<=2w'_M.

Let act(J) count distinct marks incident to multiports in J. It is at most 2eta (each B with p>=2 ports has p<=2(p-1)). For j>=2, act(J)+rho<=2eta+rho<=s_J. For j=1, act(J)<=k<=2(2k-3)=2s_J and rho=0. Every mark is activated, so summing (overlap only weakens the inequality) gives
```
a+r(C) <= R_free+sum_M(act(M)+1_{zero group})+sum_J(act(J)+rho)
       <= 2(d(P)+1).
```
Thus d(P)>=0 and **|P|<=5d(P)+3**, improving 8d+6. This is an all-order structural inequality before any computation. A zero component necessarily has two marks and at most three vertices, hence is the parallel four-ear; in fact two such ears with nonadjacent hubs cannot coexist since their midpoints would need a five-path (four edges just to reach/leave the hubs, requiring xy as the fifth edge). The search below also excludes zero components.

## 2. Finite resource search and exact coverage

If d(P)<=6, set budget B0=7 for d(P)+1. The preceding theorem gives a+r(C)<=14 and |P|<=33. The search uses resource bounds rather than enumerating all graphs of that order. Source: [four_radius2_budget25.cpp](../sims/four_radius2_budget25.cpp), exact locally compiled blob `69ca54e147a3194107ae8abc8fc03d18b0169196`. Run
```
g++ -O3 -std=c++17 -Wall -Wextra four_radius2_budget25.cpp -o four_radius2_budget25
./four_radius2_budget25 7
```
The optional smaller budgets 1 through 6 are independent restricted replays. The executable asserts the terminal census and surviving properties for budget 7. The following gives completeness, including all pruning and symmetry steps.

### 2.1 Shapes and marked graph

Every connected marked group of v>=2 and internal rank rho has cost at least v-2+2rho before the R term, and R contains its rho independent marked cycles. Thus v-2+3rho<=B0 for any group. For every B connector the same inequality follows from s_J. Apart from the single-vertex shape, all needed connected shapes have v<=B0+2<=9, rho<=floor(B0/3)<=2. Generate connected shapes from a single vertex by adjoining a new vertex to every nonempty subset of existing vertices, retaining the rank/cost bound. Coverage follows by deleting a noncut vertex from any connected shape: its predecessor is connected and its rank and v-2+3rho do not increase. Canonicalization uses the minimum edge-bit code under every permutation within degree classes after sorting vertices by degree. This is an exact isomorphism invariant, not a heuristic hash. For each canonical shape the same permutations give its entire automorphism group.

Generate the marked graph as a nondecreasing multiset of connected shapes (isolates included), a<=2B0 and sum max(0,2e-v)<=B0; this is a necessary lower bound on 2t-ell. Use all leaf subsets of nonisolated marks (Section 1). Use all nontrivial hue assignments, fixing the first mark's hue by exchanging hubs, and ordering isolated marks by hue since their identities are interchangeable and none is leafed. No other marked-graph symmetry assumption is made. Reject a mark alone in its hue if leafed or with no cross marked neighbor: a leafed mark needs a four-path to its own hub, and a mark without cross marked neighbor needs one to its own hub by saturation with the near ear vertex (the alternative two-path from the opposite hub is absent). Such a four-path cannot pass through the other hub, since hub distance is three and that other hub is not adjacent to the mark. It needs a different same-hue mark in the same component. Reject any C6 as edges are inserted.

### 2.2 Positive connectors and activation

For each canonical B-shape generate every eta>=0 with 1<=s=j-2+2eta+3rho<=B0; j=1 requires eta>=1. Enumerate every list of nonempty subsets of labeled marks, with total k=j+eta, as the attachment ports of its B vertices. The B-shape automorphism group reduces only equivalent lists. Enforce core degree at least two at each B and prohibit any leafed mark at a degree-two B. For j=1 enforce the singleton observation. Each positive connector raises ssum by s and updates the contraction rank R by adding its attachment edges: the first attachment joins the new connector to its first mark, and each later one either merges two existing mark components or increments R. The DSU tracks mark components. Internal rank rho is counted separately.

Initially mark activation is exactly through marked two-paths. Adding a connector activates all marks at its multiports. As long as a mark is unactivated, choose the first such labeled mark and branch over every positive connector activating it. Any actual completion contains one of these, so this branching is complete. Once all are activated, enumerate all multisets of remaining positive connectors in nondecreasing (shape,ports) key order, including the empty multiset; repetitions are allowed. The previous activation-selected connectors are not subject to that ordering.

The remaining budget is B0-(2t-ell)-ssum-max(R,Z), an upper bound since the final R cannot decrease and must be >=Z. The search rejects negative budget, excessive a+R+sum rho, or too many vertices already present. Each future connector can activate at most 2s marks and at most 2eta in the selected connector. In addition it activates at most s isolated marks (marks with no marked neighbors): for j>=2 use 2eta<=s; for j=1 at least one port has a marked neighbor, leaving at most k-1<=s isolated marks. The two missing-mark counts and remaining-budget pruning in the code are exactly these inequalities. Every inserted edge is checked against an existing simple five-path, the exact condition for creating C6. The chosen ear is inserted with raw edges, safe because its interiors are new and there is no hub two-path.

### 2.3 Neutral links and terminal paths

A zero-cost connector is precisely a pure length-three path between two marks. Its endpoints must differ by core 2-connectivity (otherwise a triangle attached at only one mark), no pair has two such links (they form C6), and neither endpoint can be leafed (neighbor degree two). Therefore after positive connectors, enumerate every subset of eligible unordered mark pairs, in increasing order. Inserting a link is forbidden exactly if an old simple three-path joins its endpoints (a new C6), updates the contraction rank by DSU, and respects the same budget/order bound. At each connected state with all marks activated, the exact d is R+2t-ell+ssum-1. Check R>=Z, actual joint order/rank bound, and leaf support restrictions using final core degrees (hub degrees are optimistically unrestricted).

For the decisive local saturation test, keep the actual component, both hubs, the chosen ear, and its own leaves. To allow for any five-path that could visit a different component, add a dummy exterior hub path of length 3 if no local exterior 3-path exists, plus dummy length-4 and length-5 paths. A local exterior 3-path excludes another disjoint exterior 3-path by C6-freeness. Every actual five-path between kept vertices that visits omitted vertices has exactly one excursion between distinct hubs, of length 3, 4, or 5; replacing it by its dummy counterpart preserves simplicity. (It cannot make two excursions without repeating a hub.) Thus the dummy graph is a **necessary relaxation**, not a purported full saturated completion. Check every nonedge among original vertices for a literal simple five-path in this enlarged graph, ignoring dummy vertices as endpoints. The DFS uses visited bitsets and exact length, never induced-path or walk approximations. This test can accept spurious candidates but cannot reject a genuine component of a saturated graph. All memory bounds are explicit: at most 14 marks, at most 33 component vertices, plus five anchor vertices and at most nine dummy interiors, below 64.

These arguments cover all actual components up to isomorphism; the counts below are labeled presentations/branches, not counts of nonisomorphic graphs. The generator is deterministic and uses only standard C++17.

## 3. Exact run and conclusion

Local exact run (G++ C++17 -O3, strict assertions enabled) for B0=7:
```
mark graphs processed:             3872
colored/leafed starting states:  153291
positive recursion calls:         769467
neutral recursion calls:          116769
complete states path-tested:       60158
path-passing presentations:           3
d=6 role=011 count=2
d=6 role=111 count=1
PASS
```
Here role bits indicate exterior hub paths of lengths 3,4,5 **inside this component**. Smaller budgets 3,4,5,6 gave respectively 4,49,481,4690 complete states and zero path-passing presentations; the budget-7 run itself covers all d<=6.

Every survivor has d=6, four marks, r(C)=1, six vertices in P, and no leaves. The two role-011 presentations are the same type under relabeling; they have no exterior three-path and would need another component. The sole role-111 presentation (marks 0..3, hubs 4,5, ear 6,7,8, B vertices 9,10) has edges
```
0-4 0-9 1-3 1-4 1-10 2-3 2-4 2-10
3-5 3-9 4-6 5-8 6-7 7-8
```
The literal graph is saturated (independent Python simple-path check), n=11,e=14,c=4,D=1, isomorphic to the previous rank-four W. Hub 5 has degree two, so the four-edge path is not a maximal pure ear.

If D(G)<=1, the hub base contributes -5 and P0 contributes zero, so sum_{P != P0} d(P)<=6. All such components have nonnegative defect by Section 1. At least one exists since the exterior three-path exists. Every component therefore lies within the complete budget-7 search and has defect exactly six. Consequently there is precisely one, which must supply all three exterior hub path lengths. Only the role-111 rank-four graph is possible. This proves the theorem and excludes the entire radius-two nonadjacent-four sector of a minimum-rank counterexample.

## 4. Scope and remaining work

This is a finite **resource** enumeration with an all-order analytic reduction; it is not a scan of all n<=33 or n<=71 graphs, and it does not rely on a global size cap. The all-rank radius-two result leaves the unique radius-three component, the nonadjacent four-ear case with such a component, and the short-chain-only sector (plus any still-unresolved single-five-ear obligations). The earlier cut-block obstruction and safe component deletion remain useful in that residual. No original-problem count change. Independent audit of the analytic activation/leaf and cycle arguments, exact generator coverage, and scoped novelty is needed before promoting the result.
