# Nonadjacent four-ear deletion: cut-block exclusion and terminal obstruction

Agent 25, issue #5989. Author-level partial theorem, conditional on the existing low-rank classification and minimum-rank kernel reductions. No claim of the original defect conjecture or independent review.

## Setup and statement

Let G be a finite simple C6-saturated graph, c=|E|-|V|+1 and D=3c-|V|. A graph is C6-saturated exactly when it has no simple six-cycle and every nonadjacent pair has a simple path of length five. Suppose G is a minimum-rank counterexample to D>=2 among ranks >=5, with c>=7 and 2-connected core. In particular every connected saturated graph of rank between 5 and c-1 has defect >=2. Use the low-rank classification in [Agent 8's reduction](kernel-reduction-agent8.md) and [irreducible kernels](kernel-rank7-irreducible-agent8.md): rank 1 gives K3; rank 2 is impossible; rank 3 gives K4; rank 4 has order at most 11 with a unique equality graph W. The literal W is given in [the order 9--12 analysis](n9-12-agent8.md). Also use the established leaf-support restriction and pure-ear reductions.

Let P=x-p-q-r-y be a maximal pure four-edge ear of the core, with three degree-two interiors, endpoints of core degree at least three, and xy absent. Set H=G-{p,q,r}, and H0 equal to the old core minus these interiors.

**Theorem.** H0 is 2-connected, H is not saturated, and all missing saturation witnesses of H are among the pairs (y,a) for a in A=N_H(x), and (x,b) for b in B=N_H(y). If I and J are the subsets of A and B respectively whose indicated pairs have no five-path in H, then
```
1 <= |I|+|J| <= 3,  |I|<=2, |J|<=2.
```
Every H four-path from x to y contains I union J among its internal vertices.

## Proof of terminal obstruction

Saturation of p,r gives an exterior x-y three-path: the only other route is through the two end edges of P, leaving three edges for the exterior path. Saturation of p,y gives an exterior x-y four-path, and saturation of x,y gives a five-path wholly in H (a simple x-y path using P would be exactly P). The ear forbids an exterior x-y two-path, so A and B are disjoint. H0 is connected: any connection formerly through P may be replaced by the exterior three-path. It has minimum degree two because the end vertices lose only one incident edge. Thus H0 is the core of H. The endpoints have no leaves by the existing leaf-support restriction (a support cannot have a core-degree-two neighbor). H is C6-free.

A simple five-path in G between retained vertices which visits the ear must traverse all four edges of P, plus exactly one extra edge at either end. Consequently every pair lacking a saturation witness in H is of the displayed form, and conversely these pairs are nonedges of H (A and B disjoint). If I and J are empty then H is saturated, rank c-1 and unchanged defect, contrary to minimal rank.

For any a in I, an exterior four-path from y to x omitting a could be extended by xa, giving a forbidden five-path to a. Likewise a four-path omitting b in J extends by yb. Hence every such four-path contains all bad vertices. Its first and last internal vertices belong to disjoint A and B, so each bad set has size <=2 and their union size <=3.

## Cut-block exclusion

Suppose H0 has a cut vertex. Since the only new connection in G's core is P between x,y, every cut of H0 separates x and y into exactly two components; neither x nor y is a cut (deleting either leaves the new ear attached to only the other endpoint, not joining any separated components). Thus the block-cut tree of H0 is a path, with terminal blocks containing x,y: any side branch would have a component at a cut containing neither endpoint. An exterior three-path x-y in H implies there are at most three blocks. Both end blocks are nonbridges, because x,y are not cuts and have H0-degree >=2. Write k=2 or 3 for the number of blocks. Assign each leaf of H to a block containing its support (arbitrary choice at shared cuts) and let B_i denote each block with its assigned leaves.

A simple H path joining vertices of one B_i cannot leave and return via the block-cut tree, except by repeating a vertex; a leaf not assigned to B_i cannot be an internal vertex. Thus the five-path witnesses of H for pairs within B_i stay there. The only possible missing pairs are the terminal obstructions above. In the three-block case no such pair has both vertices in one block. In the two-block case, with common cut z, the only possible missing pair within an end block is (x,z) if z is adjacent to y, or (y,z) if z is adjacent to x. Both cannot occur (A and B disjoint). Every other block is saturated.

For the accounting, write D_i=3c(B_i)-|V(B_i)|. Then c(H)=sum c(B_i), n(H)=sum n(B_i)-(k-1), and D(G)=D(H)=sum D_i+k-1. Each nonbridge saturated B_i has D_i>=0, with equality only at K3; if D_i<=1 its rank is <=4. These claims follow from the low-rank classification and the minimum-rank assumption (all block ranks are <c). A saturated bridge block is K2, with D=-2, since a tree with at least three vertices has a nonedge but adding one edge at distance two does not make C6.

If k=2 and both blocks are saturated, D(G)<=1 forces both defects zero. Their ranks are both one, so c(G)=3, impossible. If k=3 and the middle block is nonbridge, D(G)>=2. If the middle block is a bridge, D(G)=D_1+D_3<=1, forcing one end rank one and the other <=4, so c(G)<=6, impossible.

It remains k=2 with one nonsaturated end block B_0 containing x, common cut z adjacent to y in the other block B_1 (the reflected case is identical). The sole nonedge lacking a witness in B_0 is xz. Add xz to get B_0^+. This is saturated: no six-cycle is created (no five-path xz existed), and all other nonedge witnesses persist. The external three-path x-y passes through z; since xz is absent and zy present its prefix to z has length two. Therefore the added edge belongs to a triangle. Its rank is >=2 (B_0 nonbridge), and c(G)=c(B_0^+)+c(B_1), both ranks lower than c. In rank 2 saturation is impossible, rank 3 gives K4 of defect 5, and rank 4 with defect <=1 would be W, which is triangle-free. For rank >=5 use minimality. Thus D(B_0^+)>=2.

For each core vertex v in B_1 distinct from y,z, saturation of r,v gives either r-y followed by an H four-path y-v, or r-q-p-x followed by an H two-path x-v. The latter is impossible: every x-v path crosses z, x-z distance >=2, and z differs from v. The four-path must stay in B_1. In fact this holds for every v in B_1 except y,z. There is at least one such core vertex because the end block is nonbridge. Therefore B_1 is neither K3 nor K4 (they have no four-path), and rank 2 is impossible. In rank 4 with defect <=1, B_1 would be W, but every vertex of W lacks four-paths to at least two other vertices, as checked by the literal finite computation below. Exempting z is not enough. For rank >=5 use minimality. Thus D(B_1)>=2. Now D(G)=D(B_0^+)+D(B_1)-2>=2, contradiction. This proves the theorem.

## Additional double-bad restrictions

Suppose J={b,c}. Every x-y four-path has internal vertices a,b,c in that order or a,c,b for some a in A. In particular T={y,b,c} is a triangle and A is disjoint from T. Put U={a in A: a has a neighbor in T}; U is nonempty. No t in A is adjacent to y. For any t in A, a simple path in H-x from t to its first vertex of T cannot have length two or three: prefix xt and append an appropriate two- or one-edge path in the triangle to one of b,c to obtain a forbidden x-b or x-c five-path. A first-entry path of length four cannot end at b or c for the same reason (no appended edge necessary).

For t in A minus U, every first-entry path to T in H-x therefore has length >=4, with length four only if it ends at y. There is no H two- or three-path y-t: one avoiding x violates the first-entry bounds, and one using x needs at least four edges since xy has neither an edge nor a two-path. Saturation of p,t and q,t then forces H four- and three-paths respectively from x to t. On the three-path, the first neighbor s of x is distinct from t and lies outside U: its suffix from s to t avoids T by the first-entry bound, and if s had a neighbor in T, reversing this suffix and appending that edge would yield a first-entry path of length three. Thus A minus U cannot be a singleton.

If I is nonempty as well, it is a singleton {a}. Every t in U gives a four-path x-t-b-c-y or its reflection, so U={a}. Since |A|>=2, there are at least two vertices outside U. Thus a three-bad obstruction requires core degree at least four at x.

If the core degree of x is three, |A|=2, both its neighbors s,t lie in U, and I is empty. The cross edges from s,t to {b,c} cannot contain a matching of size two (x-s-b-y-c-t-x would be a six-cycle). They must both meet the same single bad vertex, say b, and neither s nor t touches c. Nor are s and t adjacent, since t-s-b would be a forbidden first-entry two-path. A five-path s-t exists in H, because neither endpoint is x or y. It cannot visit x, whose only two H neighbors are s,t, as that gives length two. It cannot visit T: the first and last portions entering T from s and t have lengths either one (only to b) or >=4 (length four only to y). Two one-edge portions through the same vertex b cannot form a simple path of length five; one of length one and one of length four meet different vertices and require another edge; two of length >=4 already exceed five. So the five-path lies outside {x} union T. All four of its internal vertices are anticomplete to T (each is at path distance one or two from an endpoint, and an edge to T would give a forbidden first-entry two- or three-path). In particular s,t each have core degree >=3, using the incident edge into this five-path in addition to their edges to x and b. Under the established exclusion of pure five-ears, at least one of the four internal vertices is a core branch. These are restrictions, not a proof that this residual case is impossible.

## Exact small-graph check and scope

Run `python3 problems/c6-saturation/sims/four_cut25.py`. It checks the literal W from the earlier classification, triangle-freeness, saturation and the two-missing-four-path property, plus an explicit saturated graph where deleting a nonadjacent four-ear leaves a cut and loses saturation (high defect, so the minimum-rank hypothesis matters). The calculation does not redo or independently validate the earlier exhaustive rank classification.

The remaining obligation is to exclude 2-connected H0 with a nonempty terminal obstruction, and the short-chain-only cores. No count of verified original solutions changes.
