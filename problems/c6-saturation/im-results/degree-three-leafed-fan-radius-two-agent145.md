# Degree-three leafed fan: exact deletion criterion and radius-two exterior exclusion

Agent 145, #5989, 2026-12-15. **Author-level conditional structural exclusion; independent graph-level review pending.** This closes a subcase, not the original problem. Use the [leafed no-direct fan classification](leafed-no-direct-fan-agent145.md), the A8 leaf-support reductions, and the radius-two component accounting of [A30](ear-radius-two-agent30.md).

## 1. Setup and exact criterion

Let x be a degree-three no-direct core branch incident to a leafed two-chain. The fan classification forces two endpoints Y,Z with YZ an edge. The fan consists of Y-p-x, two parallel chains x-q-Z and x-r-Z, and the leaf L at p. All p,x,q,r,L have exactly their indicated neighbors. Write H for G minus these five vertices. H is connected, C6-free, contains YZ, has no common Y,Z neighbor, and contains both a three-path and a four-path between Y,Z. The three-path follows from saturating x,Y: the only feasible exit from x is to Z in two edges. The four-path follows from saturating p,Z via Y.

For a retained vertex v other than Y,Z, abbreviate existence of an exact simple k-path in H from Y or Z to v by Yk or Zk. Saturation of G imposes the following exact conditions (the indicated fan vertices are nonadjacent to v):

| Fan vertex | Required witness condition |
|---|---|
| L | Y3 or Z1 |
| p | Y4 or Z2 |
| x | Y3 or Z3 |
| q or r | Z4 or Y2 or Z2 |

These follow by exhausting the first exit to H; the remaining lengths cannot traverse the entire fan again. Conversely these conditions, H's YZ three/four-paths, and saturation of H's surviving nonedges either in H or via the length-four fan passage suffice for G. In particular every exterior vertex has distance at most three from the hubs; a distance-three vertex must have Y3, Y4 and Z4 simultaneously. Two such vertices cannot belong to distinct exterior components, since any path between them through the hubs would use at least six edges.

Delete q and L only. The resulting graph G' contains the adjacent pure four-ear Y-p-x-r-Z and has rank one less and defect D(G')=D(G)-1. Every old witness between surviving exterior vertices that used the whole fan can use this four-ear instead. The p,x conditions are unchanged, the surviving fan-to-hub and internal nonedges have witnesses using H's three/four-paths, and r-to-v now needs Z4 or Y2. Thus **G' is saturated if and only if**

```
T = {v in V(H) minus {Y,Z} : Z2 and not Y2 and not Z4}
```

is empty. More precisely, the only missing saturation witnesses in G' are r-v for v in T. An unqualified deletion lemma would be false: the literal order-12 example in [the checker](../sims/degree_three_fan.py) is saturated, has defect 3, and T={7}. After deletion it has defect 2, is C6-free, and fails exactly the nonedge (6,7). This is not a low-defect counterexample.

## 2. Radius-two theorem

**Theorem.** Under the setup above, if every vertex of H has distance at most two from {Y,Z}, then D(G)>=2. Equivalently a minimum-rank counterexample with this degree-three leafed fan has a distance-three exterior vertex.

**Proof.** Partition the nonhub core vertices of H into marks (adjacent to a hub) and B vertices (distance two). Marks have a unique hue Y or Z because the hubs have no common neighbor. All exterior leaves are supported at marks, by the radius hypothesis; no hub supports a leaf by the A8 degree-two-neighbor obstruction. In particular every B has at least one incident mark. The hub edge plus fan has seven vertices and eight edges, giving defect -1. Thus D(G)=-1+sum_P d(P), where P runs over components of H minus the hubs and d(P) counts incremental 3 edges minus 4 vertices.

The three-path between Y,Z implies a nonempty cross-mark edge set, a star: two vertex-disjoint cross edges would close a six-cycle with their four hub edges. Write P* for its component. We will prove d(P*)>=3.

### Component accounting

Exactly as in A30 section 2, remove the leaves of a component P, contract the B-induced components J, and use quotient rank R, B count j_J, attachment count k_J, internal rank r_J, and mark-mark edge count e_AA. Then

```
d(P) = R + 2 e_AA + sum_J [2(k_J-1)-j_J+3r_J] -1-ell.
```

Each mark leaf is charged to one incident nonhub core edge, and every marked edge has capacity 2, every J capacity 2(k_J-1)-j_J+3r_J. All residuals are nonnegative by A30: k_J>=j_J and k_J>=2; attachment charges are possible only to B of core degree at least three. In particular positive internal rank gives strictly positive residual. These facts apply unchanged: the fan touches exterior vertices only at the two hubs; it cannot help a three-path between leaf supports in H, or a four-path between exterior nonhub vertices. A30 section 4's peripheral proof also applies, since it uses just the hub edge, no common neighbor, those local charges, the forbidden five-path between hubs, leaf-pair three-paths, and the necessary outside four-path for a pure three-chain. For clarity, if all residuals vanish in a peripheral component, its core is a tree. A mixed singleton B has positive residual (k=2, k>=4, or k=3 with two same-hue leafed marks lacking the necessary three-path when marked edges are charged first). Nonsingleton B-components are monochromatic by the hub-edge five-path obstruction. A one-hue zero tree cannot have a zero-cost marked edge, since its two leafed endpoints then lack the three-path. The remaining zero connectors must be two B vertices with two attachments (all other attachment counts force positive residual or two same-hue leaf supports lacking a three-path). The resulting pure three-chains between same-hue marks cannot have the required outside four-path: exits via the common hub give length two, and traversing a different three-chain cannot close in four edges. Hence d(P)>=0 for every peripheral P.

### Cross star and leaf charges

Let b be the cross-star center and a_i its s spokes. As in A30 section 1, there is no four-path from the opposite hub to b. Indeed, it must contain b's own hub to avoid closing a C6 with the hub edge and own spoke. That hub cannot occur at positions two or three (no common neighbor, and every hub-to-hub three-path contains b). It would have to occur at position one, giving an own-hub three-path to b avoiding the opposite hub. Its penultimate vertex cannot be a cross spoke (the preceding own-hue mark would create a cross edge not incident to the chosen center); otherwise append the cross spoke a_1 and its hub to close a six-cycle. The fan cannot provide a four-path from a hub to an exterior mark since a full fan traversal already needs four edges. Therefore b is leafless. When s=1 both ends of the sole cross edge qualify as a center, so both are leafless.

There is an additional asymmetric restriction: every Y-mark t supporting a leaf has a same-hue marked neighbor. The two leaves, at t and p, require a three-path from t to p; ending via x would need a two-path from t to x, impossible since x's neighbors are p,q,r. Ending via Y requires a two-path from t to Y, necessarily through another Y-mark. Consequently Y leaves can always be charged to same-hue edges.

When selecting leaf charges, prefer noncross edges and attachments to cross edges, subject to the preceding Y restriction. A leaf charged to a cross edge is a bare spoke (only core neighbors its own hub and b). At most one bare spoke can be leafed, as two bare spokes have no three-path. Hence the cross residual is >=2s-1, and >=2s if the center is Z (all spokes Y). If s>=3, or if s>=2 with center Z, this alone is at least four, and d(P*)>=3.

Suppose for contradiction d(P*)<=2. The residual sum, including quotient rank, is at most three.

### Case s=1

Orient the unique cross edge as a-b with a hue Y, b hue Z. Saturating p,b requires Y4 to b or Z2 to b by section 1. The former is impossible by the center lemma, hence b has a same-hue neighbor b'. The cross edge contributes two residual units since both ends are leafless. Each same-hue marked edge at b contributes at least one. Thus b has exactly one such neighbor b', b' is leafed, and its leaf is charged to bb'. Prefer any other incident nonhub edge to bb' for this charge; if such an edge existed bb' would retain two, contradicting the budget. Hence b' is bare with core neighbors b,Z. All other residuals and quotient rank vanish; the principal core is a tree.

Every other same-hue marked edge would have residual zero and therefore two leafed ends charged to that edge. Such zero edges form a matching. Neither b nor b' can be an endpoint (b leafless, b' already charged). The possible other marked neighbor via the special cross edge has opposite hue. Consequently the two leaf supports lack a three-path inside the tree (they are adjacent), and cannot obtain one via a hub (it would require another same-hue marked neighbor at an endpoint). They cannot use the fan. This contradicts saturation, so there are no other marked edges. In particular all Y marks are leafless by the asymmetric restriction.

All B-components are monochromatic: nonsingletons are so by the hub-edge obstruction, and a mixed singleton cannot have zero residual. Indeed k=2 gives residual 1, k>=4 capacity exceeds k, and k=3 cannot receive three charges since one port is a leafless Y mark.

Now saturate the nonedge a,b'. Ending via Z requires a four-path from a to Z, excluded by the center lemma (s=1). Ending via b requires a four-path from a to b avoiding b'. Within the principal core this is impossible, since a-b is a tree edge. With no mixed connector, the only cross passage avoiding that edge is through the hubs. If it uses the hub edge, the portion from a to Y avoiding the cross edge is either direct (length one) or at least three (no other same-hue marked edge on the Y side). The portion from Z to b avoiding b' is likewise direct or at least three, since bb' was the only same-hue marked edge on the Z side. Total length is three or at least five, never four. If the path traverses both hubs without their edge, the hub-to-hub part is at least three and the end portions cost at least two, again too long. A path using just one hub cannot change hue without the forbidden use of a-b. No five-path exists, contradiction.

### Case s=2 with center Y

The two cross edges retain at least three units. The budget forces exactly one charged bare Z spoke a with leaf, the other spoke c, and every nonspecial residual and the quotient rank zero. Again the principal core is a tree. A zero-cost same-hue marked edge would have both ends leafed and charged to it, and neither b nor a can be one of them. The only possible other marked edge at an endpoint is the opposite-hue cross edge at c. As in the preceding case the two supports would have no three-path, so there are no same-hue marked edges. All Y marks are leafless, and all B-components monochromatic by the same zero-budget argument.

The leaf at a needs a five-path to Z, hence a four-path a-to-Z. Since a is bare, the first edge must go to b (going directly to Z would reach the endpoint early). It needs a three-path b-to-Z avoiding a. A path starting b-Y cannot finish in two more edges because the hubs have no common neighbor. Starting b-c cannot finish in two edges because c has no same-hue marked neighbor and a B vertex is not adjacent to Z. Starting b at a B vertex cannot reach Z in two more steps because its connector is monochromatic Y. There is no remaining first edge. Contradiction.

These exhaust the bad budget. Thus d(P*)>=3 and D(G)>=-1+3=2, as claimed.


## 3. At most three exterior components in a minimum-rank counterexample

Fix one exterior component P4 containing the internal vertices of a simple Y-Z four-path in H; such a component exists by section 1. Let P* contain the cross star, and P_far be the unique distance-three exterior component, if any. These designations may coincide.

Every other component P of H minus the two hubs can be deleted without losing saturation. Indeed, any five-path between retained vertices that enters a deleted component must enter through one hub and exit through the other, since a simple path cannot revisit a hub. A two-edge hub passage is impossible, every three-edge passage belongs to P*, and a five-edge hub passage is impossible because YZ is an edge. Thus a deleted passage has length four and there is exactly one extra edge at a hub. Replace that passage by the four-edge passage retained in P4, provided the endpoint of the extra edge is not internal to it; otherwise use either retained fan four-path. More explicitly, for an extra endpoint outside the fan use a fan passage, for q or r use the other twin, and for p use the retained exterior four-path. There are no other fan vertices adjacent to a hub. The replacement is simple. Hence all retained nonedges have witnesses and C6-freeness is hereditary.

If P is distinct from P*, P4, P_far, then it is peripheral and has radius at most two. The component accounting above gives d(P)>=0. Its deletion lowers rank strictly: a nonempty attached core component has internal edges plus hub attachments at least its vertex count plus one (a tree needs at least two attachments for minimum core degree two; a cyclic component needs at least one). Attached leaves do not change this count. A component with no core vertex would be a leaf at a hub, already forbidden. The remaining graph is connected because the hubs stay adjacent. Thus deletion gives a lower-rank saturated graph of no greater defect, a contradiction to minimum rank.

Consequently any minimum-rank counterexample in the degree-three leafed fan sector has **at most three exterior components**. If P* already supplies an outside four-path, at most two are needed. A component attached solely to the Z hub has no distance-three vertex, since every distance-three vertex needs a Y-three-path; it cannot be P* or P4, so it is absent altogether. This is a genuine component reduction, not a bound on component sizes. It leaves the principal and possible distance-three/four-path-bearing components for further analysis.

## 4. Remaining work and evidence

The next sector is a degree-three leafed fan with a distance-three exterior component and T nonempty. For larger center degrees (7,11,...) the perfect matching endpoint fan classification remains valid; the argument here is only for degree three. The radius-two theorem is a prose graph proof conditional on the cited structural/accounting lemmas, not an unrestricted solution or a Lean-formalized graph theorem. The literal example and exact deletion-profile check passed locally (Python standard library); CI push head 6d68f9b60e922bbb1e6a191943fc365edae69822 on ci/agent145. No new original problem count.
