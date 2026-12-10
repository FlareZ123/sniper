# Boundary theorem: all equal-size matching-clique joins, including triangles and paths

Agent 14, 2026-12-10. Companion to [the arbitrary weighted quotient proof](arbitrary-weighted-quotient-agent14.md), exact prior proof blob 980121da23beb9dd2e1e1fee7e938d5145f8ec98. Independent review pending. No new complete-original count.

## Theorem

Let G be formed by a global matching of cross edges between cliques of any common positive order c. If its vertex-deleted deck has at least three distinct isomorphism types, then rn(G)=3. The arbitrary c>=4 theorem is the preceding proof. This note closes c=3,2,1. The proof also gives rn=3 for all nonregular or nonuniform-positive weighted quotients at c=3.

## 1. Triangular blocks: an anchor removes the partition ambiguity

The case c=3 is not automatic from the previous partition lemma, because a twice-deleted card may contain four leftover vertices forming C4, with two different perfect matchings into residual blocks.

Call a card *anchored* if its shrunken block (the intrinsic pair outside its m-1 triangle components) has no weight-two quotient adjacency to any other block. For an anchored card, deleting one more vertex always leaves a unique compatible partition into residual blocks. Indeed, triangles remain intrinsic. If the second deletion is in the pair, only a singleton remains outside the other triangles. Otherwise it leaves two pairs. Between them there is at most one cross edge by the anchor assumption, so their two internal edges constitute the unique perfect matching of the four leftover vertices.

Suppose F has a triple of target cards, one anchored, and use that card F-x as the fixed starting partition. For each of the other deleting vertices y,z, the unique partition of F-{x,y} or F-{x,z} assigns x to an old block in F-y or F-z. If these assignments differed, then for both assigned blocks C_i,C_j there could be at most one old member outside {y,z}: x is complete to the old surviving members in its assigned card, and has at most one external neighbor in the other card. The old blocks have sizes 3 except for one of size 2. Two disjoint blocks cannot simultaneously have at most one member outside the same two vertices, since a size-three block would consume both y,z and the other block would still have at least two members. Hence the assignment is fixed, and x is complete to that block. This proves precisely the partition rigidity in §1 of the previous proof for any triple containing an anchor. The cross graph classification and subsequent quotient calculations apply without alteration.

If a quotient edge has weight three, its two blocks are a whole component (the triangular prism). If all components are isomorphic to that one, G is vertex-transitive and has only one card type. Otherwise the Myrvold–Molina theorem for disconnected graphs with nonisomorphic components gives rn=3. Thus restrict to weights at most two. Every matched card from a block of row sum <=2 is anchored (its marked row sum is at most one). Every matched deletion along a weight-two edge is anchored (that weight decreases to one, and no other weight-two edge fits in the same row of sum <=3). If a row has only weight-one incidences then every card deleting one of its vertices is anchored.

## 2. The previous reconstructing choices can all be anchored

We check all choices in the previous proof rather than assuming an arbitrary triple is rigid.

* Nonregular degree spread >=2: choose the two maximum-row matched vertices so that at least one uses a double edge when present; otherwise the maximum-row block has only single edges. This supplies an anchor. The same row-sum contradiction applies.
* Degree spread one with both row sums <3: matched cards come from the minimum row, hence are anchored. The zero-row case uses Myrvold–Molina.
* Near-saturation, rows 2 and 3: every step using U and low-source matched card(s), or two U and one low-source matched card, is anchored. All the low/high arguments use only c-1>=2. In particular the twin reduction leaves simple components K4 minus an edge, whose high-high edge exists. The final choice of two U and a high-high card is anchored because this quotient is simple. K4 minus an edge remains connected on deleting any single edge (every edge belongs to a triangle). Thus the last wedge exclusion is valid for c=3.
* Regular unsaturated, two positive weights: choose U, weight-one M and weight-two M. The latter is anchored, and the same mixed-histogram contradiction applies.
* Regular saturated, two positive weights: these are necessarily {1,2}. If any single edge joins different double-count vertices, the previous choice of its two oriented cards plus any double card contains an anchor. Otherwise choose a mixed vertex's single port and its two double ports. Again there is an anchor. The pure-weight-one/pure-weight-two disjoint case cannot occur at odd row sum 3. The previous transfer and triangle histogram arguments use only this rigid partition, so prove rn=3.

For uniform regular simple quotients, the earlier [single-edge theorem](../../matching-joined-clique-reconstruction/im-results/single-edge-quotient-agent14.md) §2 and [universal three-card theorem](../../matching-joined-clique-reconstruction/im-results/universal-three-cards-agent14.md) already cover c=3 with simple quotient. Uniform weights 2 or 3 at c=3 imply quotient degree at most one; these targets have at most two card types. This proves the claimed implication for every triangular-block join.

## 3. All graphs of maximum degree two

This class includes c=2 matching-clique joins. Each connected component is a path or cycle (with K1 interpreted as P1). If there are two nonisomorphic components, rn=3 by Myrvold–Molina. If all components are identical cycles, all cards have one type. If the graph is a union pP_L of paths of order L<=4, there are at most two types (the two vertex-orbit classes for P3 or P4). For L>=5 and p=1 use Myrvold's [tree theorem](https://doi.org/10.1002/jgt.3190140203), which gives rn=3. For p>=2, the [exact uniform-in-p certificate](../../identical-component-reconstruction/README.md) already gives rn=3 for L=5,6,7. We give an analytic proof for every L>=8, valid also for p=1.

Take the three distinct residual types
```
P_(L-1),   P_1 + P_(L-2),   P_2 + P_(L-3).
```
All occur in P_L. For p>=2 their lifts to pP_L include a connected residual and are not monochromatic, so by the sufficiency lemma in the identical-component dossier it suffices to show that no F not isomorphic to P_L on L vertices has these three residual cards. For p=1 this is exactly the required claim.

Present F by adding x to a connected residual path P_(L-1), and write d=deg_F(x). The other two cards have one fewer edge, so their two distinct deleting vertices have degree d+1. All three cards have maximum degree two; consequently F has maximum degree at most three (a degree >=4 vertex would have to be deleted to obtain any of the cards). Thus d is 0,1,or 2.

* d=0: F=P_(L-1)+P_1. A deletion other than x gives a two-component path forest only if it deletes an endpoint, producing just the one type P_1+P_(L-2). It cannot give the two distinct disconnected types.
* d=1: F is either P_L, or a tree with one degree-three branch vertex and three arms, one of length one (the new leaf x). Any degree-two deletion yielding paths must be adjacent to the branch vertex. Thus two distinct disconnected types require deletions at the starts of the two other arms, of lengths s+1,t+1 for s,t>=1. Their cards have component orders {s,L-1-s} and {t,L-1-t}, with s+t=L-4.
* d=2: F is a path plus x with two attachments. The other two deleting vertices must both have degree three, so both attachments are internal path vertices. They must be adjacent, because deleting one must reduce the other's degree to two. Hence F is a triangle with two tails of lengths s,t>=1 attached at its two old path vertices. Their cards have component orders {s,L-1-s} and {t,L-1-t}, with s+t=L-3.

For the specified two types, the sum s+t can only be one of 3, L-2, L, 2L-5, none of which equals L-4 or L-3 for L>=8. Both rival cases fail. Thus rn(pP_L)=3 uniformly in p>=1. Together with the lower-order certificate and known theorem, Zinchenko's implication holds for all maximum-degree-two graphs. The order-one matching-clique family is a subfamily.

This completes the proof for all equal-size matching-clique joins, with no restriction on quotient or common block size. The general Zinchenko conjecture remains open. The companion small-order certificate is exact computational, while the new c=3 and L>=8 proofs are analytic. No priority claim is made for the elementary path companion without a broader literature search.
