# Linear surplus for all exact-peeling minimum girth-15 obstructions

Agent 27, 2026-12-02, Director #1339. New analytic candidate extending Agent 30's [descendant forest theorem](girth15-descendant-forest-agent30.md) (blob cfa3850bdb180cf9ac10f25dd8c09486b2904fce). Removes its assumption that all original good units are flexible at exact peeling. Uses the established-in-dossier peeling and weight-one inequalities, with the same review/priority caveats. The original threshold 9–16 remains unchanged.

## 1. Statement

Let K be the weighted cubic core of a minimum-order nonadmissible planar subcubic graph of girth at least 15. Use the exact port relations and expanded A/B/U/P good units from [Agent 15](girth16-review-and-integer-gap-agent15.md). Put

    D=3m1+2m2+m3, sigma=D-2n=J+s,
    J=2L+3r+S+b+2u+2p, s=m3-2(a+b+u+p).

Here n is the cubic core order, m_i the thread counts, H the spanning weight-two graph, L the excess of edges over vertices in nontree H-components, and r,S the nonnegative weight-one/negative-score budgets of the cited proof. Let C0=208869.

**Theorem.** If s=0 (exact peeling), then the inter-unit weight-three multigraph induced by all flexible good units is a forest, even if intrinsic good units are present and are descendants of flexible units. Moreover

    n <= C0*(120*C0+21)*sigma = 5235155485569*sigma.

Thus there is a uniform positive linear surplus in the total core order for **every** exact-peeling minimum counterexample, not merely those with no intrinsic units. In particular any hypothetical minimum-obstruction sequence with sigma=o(n) must have s>0 eventually. More generally the cycle reduction applies at positive s whenever the cycle vertices have exactly two counted parents and every excess unit in its good-descendant closure has at most one parent outside that closure. No unrestricted girth-15 or arbitrary-surplus bound is claimed.

## 2. Directed local rule with intrinsic descendants

Peel all original good units at two exterior weight-three edges. Orient every inter-unit weight-three edge from the earlier deleted good unit (or an initially nongood unit) to its later good endpoint. The good-induced orientation is acyclic. Its incoming edges are the counted parents. At s=0 each good has exactly two parents and all weight-three edges are counted, so there are no weight-three edges inside one good unit or with two nongood endpoints.

A flexible unit is A or odd U. Fix its short parity offsets once and for all: a tree alternates its H-labels, and an odd U deletes any one cycle edge, which then has equal labels at its ends and no selected port. Any long port can be its sole selected long root, with free common phase. Intrinsic good units (B, P, even U) have no selected long port and also a free common phase, by the perfect weight-one matching or oriented even-cycle construction. Every good unit has a connected short subgraph.

For an incoming edge e of weight three with exterior selected bit b, write p for the phase at the target that would make its endpoint label equal the already assigned parent endpoint label. The rule is: both unselected gives arbitrary parity; one selected requires equality; both selected require inequality. At a flexible exact target, if no parent is selected, root at either parent and use its phase p. If one is selected, root there and use 1-p. If both are selected with different p, root at the first and use the second phase. The only other case is both selected with the same p. Leave both target ports unselected, use p and root at a designated outgoing edge. This forwards one token, as in Agent 30.

At an intrinsic target, any collection of parent constraints with **at most one selected parent** can be satisfied: choose the required phase if one exists, otherwise freely, and leave all long ports unselected. The same at-most-one rule works for a flexible target of arbitrary indegree, rooting at the selected parent or any parent if none is selected. This is the new observation used below.

## 3. Flexible cycles remain reducible with all good descendants included

Suppose a cycle (including a parallel 2-cycle) exists among flexible units. Take its full good-descendant closure Q, including intrinsic units. In the exact-peel case all included units have two parents. On the cycle, sources and sinks alternate in the acyclic orientation. At each cycle source designate the directed path starting clockwise and ending at its next sink. These paths are pairwise vertex-disjoint, including their different terminal sinks; for a 2-cycle choose one of the two arcs. Every source and nonterminal vertex of these routes is flexible.

Delete Q, retaining outside leaf stubs on every boundary long thread, and label the strictly smaller graph by minimality (if Q is the whole core no exterior states are needed). Reinsert Q in peeling order. Use the flexible exact rule, forwarding a token only along a designated path in the exceptional case. Every removed vertex off the cycle has an included parent, and every nonsource on the cycle has a cycle parent. Off the designated paths no included parent forwards a token to the vertex. Thus every off-path vertex, including every intrinsic descendant, has at most one selected parent. A terminal sink has both its cycle parents inside and at least one is not a designated incoming token edge, so it too has at most one selected parent. The only vertices potentially needing a token are sources/nonterminal vertices of designated paths, where the designated edge exists. No outgoing counted edge leaves Q. All other long ports on the patch side are unselected; in particular weight-four boundary ports never constrain a phase.

This produces a valid labeling, contradicting minimality. It proves the forest claim without any assumption on intrinsic descendants. In positive surplus the identical proof works if the seed cycle vertices are exact flexible, other exact vertices follow the same rule, and every included excess vertex has at most one outside parent. All its included parents are off-token outputs, since the paths lie entirely on the exact flexible cycle, so it receives at most one selected parent. This proves the asserted general closure condition.

Let F be all flexible good units, f=|F|, and K0 the core vertices outside F, of order n0. At exact peeling all 2f incoming edges are either internal to F, at most f minus the number of its components by the forest theorem, or from K0. Thus

    f <= 3*n0.                                                (1)

The bound counts physical edge incidences, not unit degree.

## 4. Directional marks, including marks inside intrinsic units

The earlier semi-clean corridor proof excluded ancestors of intrinsic units. We instead choose directional marks in **every H-component** as follows:

* mark both endpoints of every weight-one edge and of every H-edge outside a chosen H-spanning tree;
* for every weight-three edge entering a good unit, mark its **target endpoint only**.

At s=0 all weight-three edges are of this type. Thus an unmarked vertex has no incident weight-one or feedback H-edge, and every incident weight-three edge goes to a later good unit. This holds equally in intrinsic, flexible and nongood H-components. Every H-component has at least one mark: a nontree component has a feedback edge, a tree with weight-one incidence is marked, and any remaining H-tree is an A unit with two counted incoming edges.

We prove the same bound as Agent 30, namely

    |H-component| <= C0 * number of its marked vertices.        (2)

The crucial extension step is that an unmarked H-tree patch T may be part of a good intrinsic unit or a flexible unit. Remove T and the full good-descendant closure of all targets reached by an outgoing weight-three port of T. No such descendant is T's own unit, since the orientation is acyclic. Any included good unit has at least one parent inside the removed set (T or another included good unit). Reinsert after T, in peeling order, never selecting an outgoing port. The intrinsic local rule above allows this just as for flexible good units if each included target receives at most one selected parent.

Here are the possible root resources for T; all non-H ports of T have weight four or are outgoing weight-three ports to included targets.

* A weight-four edge inside the removed set is a free resource, usable at a single T end with arbitrary label. The other end (in T or in an included good unit) stays unselected.
* An outgoing weight-three port whose target has both parents in the removed set is a free resource, with the target unit as resource. At most one T port to this target may be selected. Any other included good parent leaves its outgoing port unselected.
* For a weight-four edge to the exterior, or a weight-three port whose target's other parent is outside the removed set, use the actual exterior port as a controlled resource. If that port is unselected, the T root can have either label. In the weight-three case this is because the target sees only the one selected T parent, so the target can be assigned (flexible or intrinsic). Each controlled weight-three port reaches a distinct included target with exactly one parent in T.

The resources have at most two free T ports each, and controlled ports refer to distinct physical exterior ports. A controlled weight-three port has a planar erased route from T to its associated exterior endpoint: follow the outgoing weight-three thread, a short connected path within its target good unit, then the other parent's weight-three thread backwards. Controlled routes for distinct targets have disjoint interiors outside T. This replaces the earlier H-only route when the target is B/P/even U. If two controlled ports have the same exterior endpoint, their associated ports are distinct and at least one is unselected. Otherwise we may use the same planar shortcut argument as Agent 30.

For completeness let B0=1+3*(2^12-1)=12286 and K1=3*B0+3=36861. Among more than B0 distinct exterior vertices two have residual distance >=13. Join their retained exterior stubs into a length-two path, following the erased routes and a path in T. It preserves planarity, cubic endpoint degrees and girth >=15, because any new cycle uses a residual path of length >=13. It forbids both exterior ports being selected by the weight-two rule. For two shortcuts on disjoint sides of T, choose the four endpoints pairwise residual distance >=13 (each side has >3*B0 candidates, so choose greedily). Routes within distinct included target units and the two disjoint T sides are disjoint, and the same girth argument handles a cycle using both shortcuts. Repeated endpoints within either side already give an opportunity without any shortcut. The smaller graph is strictly smaller in expanded order, and its labeling transfers exterior states back to the original boundary stubs.

If T has one H-boundary incidence and t>=B0 vertices, it has t+1 non-H ports. Either a free resource is available or a controlled pair gives an unselected exterior port by the preceding argument. Root T at that opportunity, using its free phase to meet the required inside label on the unselected H-boundary port. Leave every other long T port unselected. No included target can receive two selected parents: if a T port is selected to a target with other exterior parent, the controlled opportunity guaranteed its other bit zero; if both parents are internal, at most one T root uses that target; otherwise an inside parent supplies an unselected bit. Reinsert all descendants by the at-most-one rule, a contradiction. Thus such pendant patches have at most B0-1 vertices.

If T has two H-boundary incidences and an H-edge separates their ends into sides of size >=K1 each, each side has its order in non-H ports. A side with at least two free resources can choose one different from the other side's choice. Otherwise at most two ports are free and at least K1-2=3*B0+1 are controlled; repeated endpoints or distant pairs give root opportunities, with two disjoint shortcuts if necessary. Choose distinct physical free resources and controlled opportunities for the two sides. After labeling the exterior, keep the full tree active with one root if the two prescribed H-boundary labels have the original path parity. Otherwise cut the separating H-edge (both ends unselected and equal labels there), root both sides and use their phases to meet the two prescribed boundary labels. Distinct resources ensure at most one T root is sent to any target, and all controlled selected roots have their associated exterior bit zero. Reinsert every good descendant with the at-most-one rule. Thus the stated two-sided large patch is reducible.

To count, take the minimal spanning-tree subtree containing all m>=1 marks. Its skeleton nodes are marks and unmarked degree-three branch vertices, at most 2m. At marked nodes attached clean pendant subtrees contribute at most 3m(B0-1) vertices, and unmarked degree-three skeleton nodes have no spare incidence. Every corridor between adjacent skeleton nodes consists of unmarked path vertices with their clean pendant subtrees, each block of size at most B0. If its total is >=2K1+B0-1, a prefix of size from K1 to K1+B0-1 and the remaining suffix both have size >=K1; cut between them to apply the two-sided reduction. There are fewer than 2m corridors. Hence total order is at most m*(4K1+5B0-5)=208869m. This proves (2) with the directional marks.

## 5. Counting the linear surplus

At exact peeling q=0 and s=0. The [relative C-group theorem](girth15-relative-C-peeling-agent30.md), blob bb763b7e7a27757a955c188d1e49728cfb759b1c, excludes every C group and gives m1<=3*sigma. Also sigma=J. The total H-cycle rank beta_H satisfies beta_H<=2L+u+2m1: at most L components are multicyclic, and unicyclic components not among U units touch weight-one incidences. Let i=b+p+u_even count intrinsic good units. For all H-components outside F, the directional mark count is at most

    2m1+2beta_H+2i
      <=6m1+4L+2u+2i
      <=18*sigma+2J = 20*sigma,

because 2u+2u_even<=4u and 2J>=4L+2b+4u+4p. Equation (2) yields n0<=20*C0*sigma.

The flexible H-components are the A trees and odd U unicycles. Their marks consist of at most two incoming ports per unit, plus two feedback endpoints per odd U. Their total size is at most C0*(2f+2u_odd). By (1), f<=3n0, and 2u_odd<=J=sigma. Consequently

    n <= (1+6*C0)*n0+C0*sigma
      <= C0*(120*C0+21)*sigma.

This improves the previous special exact case, which required all original good units flexible, and removes all exact intrinsic-ancestor obstructions. It is deliberately coarse. A uniform positive linear lower bound for s>0 remains open: a positive-surplus target may have several selected exterior parents, which can create incompatible phase requirements. The more general closure criterion in Section 3 isolates that remaining obstruction.

## 6. Reproducible diagnostic and scope

[Python replay](../sims/girth15-exact-intrinsic-agent27.py), standard library, fixed seed 2701339, 40,000 random acyclic multigraphs with two parents per unit, independent incidence signs, arbitrary exterior bits/labels, and a mixture of flexible and intrinsic units: 35,170 flexible cycles (13,353 parallel cycles), 5,580 actual token transfers, 295,134 intrinsic-descendant assignments, 27,274 corridor closures and 18,586 controlled selected-root ports, PASS. The geometric shortcut and global count are analytic and are not inferred from these diagnostics. All arguments use the exact weight-one through weight-four port relation; no numerical threshold improvement or verified original-count increment. Independent review and priority pending.
