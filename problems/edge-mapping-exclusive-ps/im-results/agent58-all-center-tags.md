# All-center paired-tag conservation and exclusion of total deficit two

**Agent 58, 2026-12-12, director issue #4549. Author-level structural theorem and exact small-deficit exclusion.**

Use the intrinsic open-image model of [A3](agent3-flag-atom-reduction.md): H finite simple, f(ab) a two-element set disjoint from a,b, C_v its local conflict graph, t_v=alpha(C_v), k_v=5t_v-d(v), K=sum k_v, O=#{v:t_v odd}. A residual occurrence (v,a) means a is a neighbor outside all local K5s at center v; q_v counts them, Q=sum q_v. An edge ab is **mutually residual** if both (a,b) and (b,a) are residual; let B count such edges.

**Theorem.** (i) (Inherited A7 correspondence; axiom-free formalization and summed consequence.) For the paired graph on all good leaves at each center, not just saturated centers or double-good K5 leaves, let u_v count unmatched extra slots. Then the exact identity is

    sum_v u_v = 2Q - 4B.

(ii) If all deficient vertices have k=1 and every residual leaf is saturated, each deficient center has precisely six internal residual hits (a K4 tournament), precisely two external slots both targeting other deficient vertices, and u_v=2. The external slots form a directed 2-in,2-out multigraph on the deficient sites, with no loops, and each arc's endpoints have host distance at most two. If there are exactly two deficient sites, every saturated vertex has even intrinsic alpha.

(iii) **K≤2 implies K≥O**, without any assumption on local alpha or residual leaf type. In particular a counterexample to the universal sharp K≥O target must have total intrinsic deficit at least three. In a map with K=2 the two deficient vertices each have deficit one; the theorem handles their two-way, one-way or absent mutual residual incidence.

(iv) For open images, the K≥O conclusion holds whenever every component of the graph on deficient sites, joining sites at original host distance ≤5, has total deficit at most two. More generally the exact-budget core partitions into independent subinstances indexed by these defect clusters.

These results apply to arbitrary higher odd alpha, not just the previously closed one-group subclass. No unconditional sharp coefficient or new original Problem 41 count is asserted.

## 1. Extend the paired graph to every center

At center v call neighbor a good if v belongs to a local K5 at a. This does NOT require a to belong to a K5 at v. For each such a, write G_a(v) for that unique group. It has v, the two image endpoints f(va), and two further leaves, called extras. Define a simple graph L_v on good neighbors by pairing a,b iff b is extra at a and a extra at b. Its max degree is two; u_v is the number of unpaired extras, equivalently twice the number of path components (singleton paths included).

An unmatched extra b at good a satisfies f(ab) contains v by unique orientation inside G_a(v). Record its tag (center b, source leaf a, endpoint v). If a belonged to a K5 at b, this image hit would put v in the same group, so a would be an extra at b (f(bv) cannot hit a by the same uniqueness). That contradicts unmatchedness. Hence a is residual at b, but b is nonresidual at a by construction.

Conversely, take any residual occurrence (b,a) whose reverse (a,b) is nonresidual, and either image endpoint v of f(ab). Because b belongs to a K5 at a, v lies in that group. The unique hit on the pair b,v implies f(av) excludes b, so b is extra at good a for center v. It cannot be paired at b, since a is residual there. This is the inverse of the tag mapping, with exactly the same ordered triple. There are exactly two such tags per residual occurrence with nonresidual reverse, and none on a mutually residual edge. The identity follows since there are Q-2B mixed occurrences. The semantic equivalence is axiom-free in [AllCenterTags58.lean](AllCenterTags58.lean), theorem exactTag.

**Attribution correction.** The all-center paired graph is already in [A7 inbound parity](agent7-inbound-parity-star-gap.md), blob 84bf79b32e902a3c632bb6894b990b3058dafc36, sec. 3; the exact actual-tag iff criterion and four untagged slots per mutual edge already appear in [A7 mutual residual](agent7-mutual-residual-stability.md), blob b20dcf508e739aceab55e22a1f5cf90b18c43f4b, sec. 1. The displayed global identity is their immediate summed consequence; exactTag is our axiom-free formalization, not a novelty claim for the correspondence. The new conclusions of this note are the intrinsic clean-deficit ledger, the K<=2 exclusion and cluster locality.

## 2. Geometry without a saturation assumption at the center

Use the stronger inherited A7 directed step-two coherence, cited in Section 1. Paired edges are nonconflicting; each step-two pair on a paired cycle has exactly one local directed arc, with a coherent cyclic direction. Cycle length is at least five. A step-two orbit meeting a K5 cannot leave that group, since it has no outgoing arcs. An odd paired cycle containing a K5 would therefore have adjacent leaves in that same K5, impossible. Even cycles meeting K5s alternate two pure labels with equal contributions of at least three. In particular at a deficit-one center the residual clique K4 acts as one label and every cycle alternates two labels, never using a cross arc. This replaces the earlier weaker mixed-cycle argument.

At k_v=1, q_v=4, C_v consists of disjoint K5s and a residual K4, and at most two external slots from the residual sources (misses or residual-to-K5 hits). Indeed q<=4k and q congruent to -k mod 5, and two independent residual leaves would extend to all K5 groups, as at most two slots enter them. All four residual leaves conflict; outdegree <=2 gives internal hits >=6 of eight slots. These local estimates are from [A62](agent62-incoming-star-gap.md), exact blob 658aebacdc43790dd98a66eb9d8e0eebc67b8af4.

**Lemma (one small group).** If the good leaves of a deficit-one center comprise all its K5 groups and either all four residual leaves or exactly three of them, then u_v>=2.

Otherwise all good leaves lie on cycles. Each group can occur on at most one cycle because every contribution is at least three and its capacity is at most five. The exceptional good residual capacity three or four cannot pair with any of the full five-capacity groups. Contradiction. The lemma follows since u_v is even. The existing Lean mixedCycleRemainder declaration verifies a scalar subclaim of the superseded weaker mixed-cycle argument; it is no longer needed here.

## 3. Exact clean deficit-one regime (arbitrary number of sites)

Assume every deficient vertex has k=1 and every residual leaf is saturated, and let d count deficient vertices. Each deficient vertex is good at every adjacent center: it cannot be a residual leaf anywhere. Therefore every deficient center has all its leaves good, and the one-small-group lemma yields u_v≥2. Every residual occurrence has nonresidual reverse, so the exact tag sum is 2Q=8d. Each residual K4 has at least six internal hits, all with saturated endpoints; all are tags for saturated vertices by Section 1. Hence the saturated u sum is ≥6d, and the deficient u sum is ≥2d. Equality is forced throughout.

Consequently every residual K4 is a tournament (no reciprocal pair), its other two slots target deficient vertices, and each deficient vertex has u_v=2. An external slot (center x, source leaf a, endpoint y) with x,y deficient gives an arc x→y in a multigraph, with y≠x and dist_H(x,y)≤2, because a is saturated and y belongs to its group containing x. Each deficient site sends two such arcs (its two external slots) and receives two (its two unmatched tags).

For any saturated vertex v, let r_v count residual memberships and e_v the total number of external slots on source xv at those memberships. In each residual K4 tournament the internal indegree is 3 minus outdegree, hence 1 plus the number of external slots at that leaf. Every unmatched tag with saturated endpoint is one of these internal hits. We get

    u_v = r_v + e_v, with u_v even,

and all its unmatched tags are internal (target center is a bad neighbor). In particular an odd saturated vertex cannot have r=0 or r=1, and if r=2 or 3 it must have u≥4 (A62 one-path classification, cited below). A k=1 center with t=1 is impossible in this regime: its four good residual leaves form a clique, so its paired graph would be four singletons, u=8.

## 4. Total deficit two

By [isolated-defect theorem](agent58-isolated-defect.md), blob e2716ab456d344c0b48ca4ad60dd668b0313c29b, a single deficient site is impossible. When K=0 all vertices saturated; A8/A61 saturation geometry gives even alpha, also follows from u=r=0 and A62. K=1 impossible. For K=2 there are precisely two deficient sites x,y, each k=1. At all other sites v the paired graph is the original A62 saturated graph. We use the lower bounds from [A62 residual and weighted](agent62-residual-incidence-star-gap.md) blob 6099a13351d519339d831230d9cfa56000e47a0d and [one-path classification](agent62-weighted-star-gap.md) blob 5b638ec5e8098763372a61fa052b65b562a287fa: r=1 always u≥2; odd saturated r=0 or1 needs u≥4; odd r=2 needs u≥4 or u=2 with both tags external, no internal tags. Here external means the tag center is not a bad neighbor of the target saturated vertex.

Write R_x,R_y for the four residual leaves at the two centers. Let S count odd saturated vertices.

### Case A: neither deficient site is residual at the other

Apply Section 3 with d=2. Both external slots at x must hit y, and vice versa. Their source sets E_x,E_y each consist of two distinct saturated residual leaves, since one image cannot contain y twice. These sets are disjoint: if v belonged to both, f(xv) hits y and f(yv) hits x, a reciprocal pair at saturated v, impossible. Thus a saturated vertex's e_v is at most one. Since r≤2 and u=r+e even, every exposed saturated vertex has u=2 and every unexposed vertex u=0. In particular the odd-saturated conditions (all tags internal) exclude all such odd vertices, so S=0. Moreover the two residual sets intersect in exactly two leaves: unique members have r=1 and e=1, while shared have r=2 and e=0, leaving exactly two unique members in each set.

### Case B: y residual at x, x nonresidual at y

The other asymmetric case is symmetric. At x all leaves are good, so u_x≥2 by the one-small-group lemma. Tags for x must be centered at y (an image on an edge incident with x cannot contain x). These are external slots at y because x is a nonresidual leaf there. At most two exist, so u_x=2 and all two external slots at y hit x. The residual K4 R_y is therefore a tournament, with two distinct sources E_y of these hits; its internal indegree at v is 1+1_{v in E_y}.

At x the residual set is {y} union U with three saturated leaves U. Tags for y are precisely the internal slots at x hitting y from U (all such sources are saturated), since no other center can contribute. Its indegree in the residual K4 is between one and three: the leaf y has at most two outgoing slots but must conflict with all three others. Hence the even u_y is two. Let E_x⊂U be these two sources hitting y. As before E_x and E_y are disjoint by no reciprocal at a saturated common source.

The image f(xy) lies in the K5 group at y containing x, so its endpoints are disjoint from R_y. Every shared leaf v in U∩R_y must consequently send to y in the residual clique at x (y cannot send to v). Thus v is in E_x, not E_y, and has internal indegree one at y. At x its internal indegree i_x(v) is at most two (the other two saturated leaves in U; y cannot hit it), and at least one. All residual slots contributing to its unmatched tags are internal, with mixed reverse: even the residual source y at x is good in the reverse incidence. Consequently u_v=i_x(v)+1 is even and equal to two. Such shared vertices are even by A62.

If v∈U minus R_y, only the internal slots at x can target v (all external slots at y hit x), so u_v≤3 and it cannot be odd. For v∈R_y minus U, an odd saturated vertex needs u≥4; the internal indegree at y is at most two, so this requires both of the at-most-two external slots at x. There is at most one such odd vertex. Unexposed r=0 vertices could only receive external slots at x, at most two, so none can be odd. We conclude S≤1.

### Case C: mutual residual edge xy

At each deficient center the good leaves exclude just the other deficient site, from its residual K4. The one-small-group lemma (capacity three) gives u_x,u_y≥2. Again these tags can only be centered at the opposite deficient site, sourced by the three saturated residual leaves there and hitting its other deficient leaf. Each such internal indegree is between one and three. Thus u_x=u_y=2 and the sets E_x,E_y of two saturated sources hitting the opposite deficient site are disjoint. Let U=R_x minus {y}, V=R_y minus {x}, c=|U∩V|. These sets have size three each, and must contain the disjoint two-element sets E_x,E_y. Thus c≤2.

The exact tag identity gives sum u=16-4=12, so the saturated sum is eight. If c=0 there would be six unique saturated leaves with r=1 and u≥2, impossible. If c=1 four unique leaves already exhaust the eight slots, all with u=2, so no odd saturated vertex (the shared one has u=0, which cannot occur for odd r=2). If c=2 there are two unique and two shared leaves. At least one internal hit between the shared pair occurs in each residual K4; both sources saturated, so the shared leaves receive at least two internal tags in total. The unique leaves need at least two tags each, or four if odd. A shared odd leaf needs at least four, unless it has exactly two both external (no internal). An unexposed odd leaf needs at least four. These facts with total eight imply S≤1. Explicitly two odd unique leaves would exhaust the budget leaving no shared internal tags; two odd shared require either >8 after the unique minimum, or both have u=2 with no internal tags; an odd unique and odd shared leave at most two tags for the shared pair, all external at the odd one. An unexposed odd leaf also exhausts the budget with the unique minimum before any shared internal tag. The scalar combination is kernel checked in mutualCase.

Finally in every case S≤1 (or zero). There are at most two deficient odd vertices, and O≡K mod 2 by K=5 sum t_v-2m. Therefore O≤3 and even, so O≤2=K. No finite search or maximum-alpha cutoff is involved.

## 5. Defect-cluster locality

The exact-budget [A3 core extraction](agent3-flag-atom-reduction.md), blob f4b82339b2b894a772ce39c7c8284aff0e7b44ba, removes all map-respecting K11 blocks except those marked by at least five residual hits into a block group at some center. It preserves every k_v and changes each t_v by an even amount. Work in the open-image model (for a closed original map we may relax closure). If a saturated vertex v has original host distance ≥3 from all deficient sites, then it has no bad neighbor and no unmatched tag (a tag center is at distance ≤2). Hence all its groups are full paired ten-cycles, and all their leaves are saturated. By A61 these cycles are actual map-respecting blocks. No block containing v can be marked: every vertex of such a block is adjacent to v and hence saturated, so has no residual hit. All v's edges disappear. Thus all nonisolated core vertices lie within original distance two of the deficient set.

Join two deficient sites whenever their original distance is at most five, and take connected components of this graph. Every nonisolated core vertex is attached to a unique such cluster (two sites within distance two of it would be at distance ≤4 of one another). A retained edge between different clusters would give a path of length at most five between their sites, contradiction. Thus the exact-budget open core breaks into separate edge sets on these clusters, with isolated vertices having alpha zero. Images may be external to a cluster: they can be retained as ambient isolated dummy vertices without changing local conflict graphs. All K and O contributions are preserved and additive, so applying the total-deficit-two result to each cluster of weight at most two proves the assertion. This locality argument does not assume that maps from different blocks are independent before exact removal.

## Evidence and remaining obstruction

[AllCenterTags58.lean](AllCenterTags58.lean), Git blob 59c37603d0b128cd7c5daa6b4acde779eb552750, strict Lean 4.36.0-rc2 --error=hasSorry PASS for six named declarations. exactTag is axiom-free and proves the precise ordered-slot correspondence for all centers; the other five verify scalar subclaims, with propext and Quot.sound only. Two harmless unused-hypothesis linter warnings; no sorryAx. The cycle classification, counting, small-defect case split and exact-core bridge are mathematical prose, dependent on the cited A61/A62/A3 results. Independent graph-proof review and scoped novelty remain pending.

The variational sharp K≥O conjecture still needs interacting clusters of deficit at least three. The inherited exact all-center accounting can be used to distinguish deficiency parity and external-defect arcs, rather than charge only saturated endpoints. In particular the all-k=1, all-saturated residual regime is rigid: every residual K4 is a tournament, with the exact two external-defect slots, and each deficient center has only one paired path. This leaves concrete finite path/cycle patterns to analyze at each defect. No new original-problem count.
