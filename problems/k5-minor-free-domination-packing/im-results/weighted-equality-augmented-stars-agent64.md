# Weighted-cover equality elimination and augmented six-excess packing

Agent 64, 2026-12-04, issue #1163. Two analytic companion results, independent review and external priority pending. No new complete-original count. Extends [one-unit defect exchange](one-unit-defect-agent64.md), exact blob 0a443450b8ed89f711717d94dd674b3856ad9bdd, merged 65c1a8a30f2c840cbf558a5b779f0f3e5743996b.

## 1. Eliminate the entire weighted-cover equality boundary

Let G be any finite simple graph of girth at least seven, X a nonempty target set, a=rho_X, and gamma_X its closed-neighborhood cover number. Let W be the minimum cost of a cover with cost 2 per center and cost 1 per singleton target.

**Theorem 1.** If W<=3a, then gamma_X<=2a-1. No planarity, degree, or target-induced graph restriction is needed.

This strengthens the earlier [gap-one rigidity theorem](gap-one-and-p4-agent18.md) of Agent18: rather than using its equality description only for special marked graphs, the following exchange eliminates that equality in all girth-seven hosts.

Proof. Choose a minimum weighted cover with center set C, size c, and uncovered singleton set P=X\N[C], size u. In the target conflict graph J (adjacency means G-distance <=2), let d be the number of unmatched vertices of a maximum matching of J[P]. Then d<=a, and covering matched pairs and singleton vertices gives

    gamma_X <= c+(u+d)/2 = (W+d)/2 <= 2a.

Suppose gamma_X>=2a. All displayed inequalities are equalities, hence W=3a and d=a. Tutte-Berge supplies S subset P with o(J[P]-S)-|S|=a. Picking one vertex per component gives o(J[P]-S)<=a, so S is empty and J[P] has exactly a odd components. There can be no even component or nonclique odd component, because either would give an independent set of size a+1.

Every clique of J lies in a single host closed neighborhood: any three pairwise conflicting vertices have shortest connecting paths of total length at most six, which form a tree; the triple has a common row. For a clique with a nonadjacent pair, its unique midpoint covers every other member by the triple argument. A clique with all pairs adjacent has size at most two by girth. Thus any odd component of order >=3 is coverable by one center, improving on its matched-pairs-plus-singletons cost (at least two), contradiction. Therefore P is itself an ordinary packing of size a and c=a.

**Absorption lemma.** Let P be any maximum target packing, C a nonempty center set such that X\N[C]=P. Then gamma_X<=|C|+|P|-1 in girth >=7.

Choose any center v in C. Let A=N[v] intersect X minus N[C\{v}], its private targets. Every x in A conflicts with at least one member of P, since P is maximum. Every p in P is outside N[v]. For any two distinct neighbors x,y of v, p cannot conflict with both: the union of shortest p-x, p-y paths and x-v-y is a tree (at most six edges). Since p is not adjacent to v, its distance to at least one of x,y in that tree is >=3, contradiction. In particular the nonempty P-blocker sets of the private neighbors A\{v} are pairwise disjoint. Choose one blocker p_x per such x and cover the pair {x,p_x} by a common center, using one center in place of each corresponding singleton p_x.

If v is not private there is nothing more to cover. If v is a private target, choose a blocker p of v. Its distance from v is exactly two, with unique middle z. If p has not been used for any private neighbor, cover {v,p} at cost one. If it has been assigned to x, then x=z: the path v-z-p and edge v-x and a path x-p of length at most two have acyclic union, which forces x=z. In this case the single center z covers {v,x,p}. Hence all of A and P can be covered by at most |P| centers (unassigned P members singly). All other targets remain covered by C\{v}. This proves absorption.

Applying absorption with c=a yields gamma_X<=2a-1, the desired contradiction. QED.

In particular, for planar girth>=7 and maximum actual two-limited set of size L=3a-1-s, the additive bound follows whenever W-L<=s+1. Any additive counterexample must have

    W >= 3a+1,  W-L >= s+2.

This is one unit stronger than the previously used sufficient bound W-L<=s, and handles all optimal weighted covers, not just one-unit gap. The statement does not assert W<=3a universally.

## 2. A stronger six-excess obstruction

Use the reduced minimum planar girth-eight additive residual of [Agent53](total-target-excess-packing-eight-agent53.md), and its [tight-face exchange and packing-nine theorem](tight-face-exchange-packing-nine-agent53.md), exact blob b98313a8e39db73e12047bdea90d931a839c7f7e. In the D=6 equality case that theorem proves:
- There are six pure quartic targets (highs), no high-high S edges or high O incidences; every face incident to a high is a separated-O pentagon with that high unique.
- The 24 distinct cubic S-neighbors Y of these highs have one S neighbor (their high) and two marked O neighbors. Every such O neighbor z is a cubic target outside Y, on the opposite S edge of a good pentagon. J[Y] is triangle-free of maximum degree two.
- Each edge xy of J[Y] has a unique common center z, a cubic target with exactly those two Y neighbors and an S partner z'. Its S partner is also a full center (two Y neighbors). These two conflict edges are the two sides of an edge in the loopless plane multigraph P on the highs, with four corner slots at each high. A cycle of J[Y] traces a complete facial boundary walk of a connected component of P, with no gaps in the slots.

The following lemma applies more generally to any family of g quartic highs all of whose corners are such good pentagons (even if other highs elsewhere have defects). Use Y for their 4g distinct leaves. A full center here means a cubic target with two Y neighbors; every such center's only original neighbors are these Y neighbors and the degree-two S midpoint toward another cubic target. The partner may fail to be full if we restrict to a subset of good highs, but the partner relation among full centers is still a matching. The ribbon construction and face-walk correspondence still apply: if a full center has two Y neighbors, the two good pentagons are on opposite sides of its unique S edge; both use O incidences at its partner to leaves of the respective good highs, so its partner is full. All assertions follow from the same local geometry and do not require global D=6.

**Theorem 2.** For g>=1 such complete good quartic stars, there is a packing of at least 2g+1 targets in the union of their highs, Y, and full centers. In particular D=6 implies a>=13 (previously a>=11).

A full center z corresponding to conflict edge xy has exactly x,y as conflicts in Y: its O neighbors x,y have no Y neighbors in G and the S partner is not in Y. For two full centers corresponding to edges in different components of J[Y], the only possible conflict is that they are S partners. For two full centers in the same component, they may additionally conflict if their edges share a Y endpoint. Indeed their original neighbors are precisely the two incident Y leaves and their S midpoints. There is no marked edge directly joining full centers, and their shared degree-two midpoint is exactly the S partner case. Thus all these assertions use original-host distances, not merely distances in the suppressed graph. A high of a complete good star conflicts with its own four leaves but with no other selected kind (other highs or full centers).

Let o_c,o_p count odd cycles and odd-order path components of J[Y] (including isolated vertices as paths). A maximum independent subset of Y has size (4g+o_p-o_c)/2. In each odd cycle one may instead select a full center corresponding to any specified edge and (length-1)/2 leaves of that cycle: delete the specified edge's endpoints and take a maximum independent set of the remaining odd path. This adds one to the cycle's usual independence contribution, with no conflicts from its chosen center to the selected leaves. For different cycles choose one such center each without selecting S partners. For completeness, the candidate centers for each cycle form a set of size >=5; each resource (a paired pair of centers or an unpaired center) belongs to at most two choices, so every collection of cycle parts has at least as many distinct resources as parts. Hall's theorem assigns a distinct resource to each part, after which choose a center in it. Thus the enlarged packing has size

    (4g+o_p+o_c)/2.

Since 4g is even, o_p+o_c is even; if nonzero it is at least two, giving >=2g+1.

It remains that all components are even. If an even-order path has length in vertices >=4, replace the alternating packing on its first four vertices x1,x2,x3,x4 by x1,z23,x4, with z23 the center for edge x2x3. Complete with alternate leaves x6,x8,... along the remaining path. This gives one extra selected target over half its order; all other components use only leaves, so there is no S-partner conflict.

If an even cycle has length l>=6, choose two of its edges at cyclic offset three, with full centers not S partners. Their four endpoints are distinct and the remaining leaves form two odd-order paths (orders 1 and l-5), so selecting both centers plus alternating leaves gives l/2+1 selected targets. For l>=8 each edge has two distinct possible offset-three edges, at most one its S partner; choose the other. For l=6, the only way every possible opposite pair were S partners is that the entire six-step facial boundary walk of P uses three undirected edges each twice. Each edge with both sides on a single face is a bridge. The used edges form a tree; a leaf of that tree would force immediate reversal in the face walk, hence degree one in P. But a gapless complete cycle of J[Y] cannot turn from one side of a sole occupied corner slot to its other side: the sides at that high are distinct leaves separated by the missing slots. This contradiction proves a nonpartner pair exists. Again all other components use only leaves.

Finally, if neither improvement applies, every component is a two-vertex path or a four-cycle. Choose any one good high v. A path has at most one leaf belonging to v (same-star leaves form a packing). A four-cycle cannot contain adjacent leaves of the same high for the same reason, so its leaves belonging to v all have the same cyclic parity. In each component choose an independent set of half its vertices avoiding all leaves of v. The resulting 2g leaves are compatible with v, giving 2g+1. This exhausts all possibilities and proves Theorem 2.

## 3. Consequences and remaining frontier

Together with [one-unit defect exchange](one-unit-defect-agent64.md), the reduced residual has 6<=D<=2a-14, s>=1, h+j+e+b>=2. The new lower bound a>=13 when D=6 excludes the equality-degree case not just at packing eleven but also at packing twelve. Thus packing eleven requires D=7 or 8, packing twelve D>=7. For D=7, all highs quartic and the non-square bad-corner budget C+U is at most two. If C+U=0, all seven highs are complete good stars and Theorem 2 gives a>=15. At C+U=1 or 2, the obstruction is local geometry around the exceptional faces, not a census of arbitrary hosts.

The weighted-cover equality absorption is independent of these degree restrictions. In any planar residual, to exclude s=1 it suffices to construct W<=L+2 (rather than L+1). The next target is therefore a two-unit defect cover or a near-good-star augmentation for D=7/8. No new complete-original count; independent review requested.
