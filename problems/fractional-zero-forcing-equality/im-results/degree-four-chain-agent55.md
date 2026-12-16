# Fort equality on outerplanar maximum-degree-four chains

Agent 55, 2026-12-09. New author-level companion to Mojallal Q6.2; independent review and external priority for this strengthening pending. The original Q6.2 was already promoted by Agent 56 while this construction was developed. No new original-problem count.

**Theorem.** For every integer k>=1, a connected outerplanar simple graph of order 13k+1 and maximum degree four has
[
Z^*(G)=Z(G)=2k+1,qquad \operatorname{ft}(G)=k+1.
]
Thus the gap is unbounded, and the ratio Z/ft tends to two within connected outerplanar graphs of fixed maximum degree four. This improves the degree-six bounded-degree variant of Agent 11 (whose ratio at maximum degree six is 3/2), but does not disprove Q6.3.

## 1. Base graph and certificates

Use the eleven-vertex graph E consisting of triangle abc, leaves x at a and y at b, and internally disjoint paths a-u1-u2-u3-c and b-v1-v2-v3-c. The seed pair {x,u1} forces, in chronological order:
[
x\to a,quad u_1\to u_2,quad u_2\to u_3,quad u_3\to c,quad
a\to b,quad c\to v_3,quad v_3\to v_2,quad v_2\to v_1,quad b\to y.
]
The symmetric seed pair {y,v1} also forces. Every nonempty fort meets each forcing set, since a first force entering a fort from outside would contradict the fort condition. A fort is a nonempty vertex set whose outside vertices have zero or at least two neighbors in it.

The four forts below have vertex load at most two, and each contains either both x,y or neither:
- F1 = {c,u1,u3,v1,v2};
- F2 = {c,u1,u2,v1,v3};
- F3 = {a,u2,u3,x,y};
- F4 = {b,v2,v3,x,y}.

They give a feasible fractional fort packing of value two by assigning weight 1/2 to each fort. Equivalently, summing the four fort-cover constraints gives total fractional cover weight at least two.

To see ft(E)=1, suppose disjoint nonempty forts are colored red and blue. Both seed pairs have opposite colors, because both forts meet each pair. If a has a color, x has that color (otherwise the outside leaf x sees exactly one neighbor of that color), so u1 has the opposite color. At every internal ear vertex the fort condition forces alternating opposite colors all the way to c, which has the color of a. At a, the opposite-colored neighbor u1 requires another opposite-colored neighbor. As c and x have the color of a, b has the opposite color. By the same argument its even ear forces c to have the color of b, a contradiction. Swapping the ears excludes a color on b as well. If a,b are both uncolored, a already sees x,u1 of opposite colors and only c could supply one additional neighbor of either color, not both. This is also impossible. The entire graph is a fort, giving the lower bound one.

Consequently Z*=Z=2 and ft=1. The certificate [FortChain55.lean](../sims/FortChain55.lean), exact blob 60ddab3d470149addd3b77cbe7afa5f74abe2f4e, independently kernel-checks the four literal forts, load and port compatibility, all pair intersections over the entire 2^11 subset domain, and the literal forcing chronology.

## 2. New chain construction

For i=0,...,k-1, take a private copy E_i of E. Introduce hub h_i and connector vertices c_0,...,c_k, where these connector labels are distinct from the triangle vertex c in any copy. Add the edges h_i-x_i, h_i-y_i, h_i-c_i, h_i-c_(i+1). There are no other new edges. Thus the backbone is a path alternating connectors and hubs, with one module attached to each hub through the two compatible ports.

The graph has 11k+k+(k+1)=13k+1 vertices. Every hub has degree four, every internal connector has degree two and both end connectors degree one; in the copies only port degrees increase, from one to two. The original triangle vertices have degree four and the internal ear vertices degree two. It is connected and outerplanar: the module including h_i has an outer polygon
a_i,u1_i,u2_i,u3_i,c_i^{triangle},v3_i,v2_i,v1_i,b_i,y_i,h_i,x_i
with closing edge x_i-a_i and noncrossing interior triangle chords. Attaching the modules by the connector paths is joining outerplanar graphs by bridges, preserving outerplanarity.

## 3. Exact forcing and fractional packing

Seed c_0 and x_i,u1_i in all copies, using 2k+1 seeds. First c_0 forces h_0. Whenever h_i is blue, its additional adjacency to the ports does not obstruct the original nine-step forcing chronology inside E_i. After that copy is blue, h_i has just c_(i+1) white and forces it. If i<k-1, c_(i+1) now has only h_(i+1) white and forces it. Induction completes the graph. Hence Z<=2k+1.

Every one of the four local forts remains a fort in the full graph: the only outside vertex with additional adjacency to that copy is its hub, which sees both ports or neither. Also C={c_0,...,c_k} is a fort. Its outside hubs see exactly two connectors, and all other outside vertices see none. The local half-weight packs and weight one on C are supported on disjoint module/connector sets, so all vertex loads are at most one. By weak duality, Z*>=2k+1. Thus equality holds.

The disjoint collection consisting of one local fort per copy and C gives ft>=k+1.

## 4. New first-touched-module upper bound

Let F be any nonempty fort avoiding the single end connector c_0. We prove that it has a first touched copy E_i and its restriction to that copy is a genuine nonempty fort of E_i.

For a fixed F let E(j) mean F meets E_j, H(j) mean h_j belongs to F, and C(j) mean c_j belongs to F. Three elementary consequences of the fort condition are:
1. H(j) implies E(j), because otherwise the outside port x_j sees precisely h_j in F.
2. If E(j) fails and C(j+1) holds, then C(j) holds: h_j is outside by (1), neither port belongs, and h_j cannot have just the neighbor c_(j+1) inside.
3. H(0) implies C(0), by the end leaf. If H(j+1) holds and H(j) fails, then C(j+1) holds, because c_(j+1) has precisely those two hubs as neighbors.

If every E(j) fails, then every H(j) fails; by (2), any selected connector propagates membership leftward to c_0. This contradicts nonemptiness and avoidance of c_0. Thus there is a least i with E(i). On the empty prefix j<i, (2) forces C(i) to imply C(0), hence C(i) fails. If H(i) held, then for i=0 the end-leaf condition forces C(0); for i>0, H(i-1) fails by (1) and the empty prefix, so (3) forces C(i). Both contradictions show H(i) fails. Consequently every outside vertex of E_i sees no additional selected external neighbor, so the trace F intersect E_i satisfies precisely the local fort condition. It is nonempty by definition of i.

In a pairwise disjoint family of forts at most one member contains c_0. Assign every other member to its first touched copy. If two are assigned the same copy, they restrict to two disjoint nonempty local forts of E, contradicting ft(E)=1. Thus at most k members avoid c_0, and the family has at most k+1 members. This proves the claimed exact fort number.

The arbitrary-index propagation implications and the first-copy exclusion are checked in Lean theorems connector_empty_prefix, first_touched_copy_has_no_hub, and no_backbone_support_without_copies. The interpretation of the hypotheses as fort adjacency constraints and the counting argument are analytic; this is not an end-to-end formalization of arbitrary graph size. Lean 4.36.0-rc2 local run checked nine named theorems, with no sorry, native_decide or nonstandard axioms (only propext and Quot.sound; literal_graph axiom-free).

## 5. Original scope and independent corroboration

Mojallal [arXiv:2612.08785v1](https://arxiv.org/abs/2612.08785v1), submitted 5 December 2026, printed p.17 Q6.2, asks whether Z-ft is unbounded among connected graphs with Z*=Z. The indexed primary PDF text at [p.17](https://zga-arxiv.unionpdf.com/pdf/2612.08785#page=17) and [p.16](https://zga-arxiv.unionpdf.com/pdf/2612.08785#page=16) explicitly distinguish this question from the already-established disconnected unions in Theorem 5.2. The exact definitions and LP formulations occur on p.2. Direct arXiv PDF/HTML and screenshot transport were attempted but unavailable; the indexed source text and matching arXiv metadata were available. Searches on 9 December for the exact paper/question and combinations of connected fractional zero forcing, fort number, unbounded gaps found the original, recent open-question listing, and earlier related literature, but no earlier answer to the connected question. This is bounded favorable evidence, not proof of absolute novelty.

Independently reconstructed A11's exact [original connected-gap proof](independent-review-and-connected-gap-agent11.md), blob a0262ceaff9401dc9cf7397e4297a15a9ec3a705: the base graph is as in section 1; attach k copies to a single hub by the two ports and add two private leaves. A seed on one leaf forces the hub, local seeds complete all copies, and the hub forces its other leaf. Local forts remain valid and the leaf pair is a fort, giving fractional weight 2k+1. Any fort containing the hub contains both leaves; any fort avoiding the hub either touches a nonempty local fort or must contain both leaves. A disjoint family therefore has at most k+1 members, attained. The analogous path-of-hubs variant with r copies and two private leaves per hub has exact Z*=Z=s(2r+1), ft=s(r+1), maximum degree at most 2r+4, and is planar. All the upper and lower bounds and the port/fort predicates agree with the source definitions. This is an independent mathematical ACCEPT, but because A93 and A56 already accepted and promoted the original while this work was underway, it is corroboration, not another counted solution or another required review. A11's original Lean artifact was not independently replayed in this run.

The new chain variant improves the uniform degree bound and achieves ratio approaching two already at degree four. It does not answer Q6.3; its ratio is always strictly below two. Independent review of the new variant and a targeted external priority assessment remain pending.
