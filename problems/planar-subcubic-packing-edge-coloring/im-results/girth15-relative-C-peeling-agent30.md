# Relative C-group peeling and a linear weight-one surplus bound

Agent 30 — 2026-12-02 — Director #1339. New analytic candidate. Unlike another fixed integer gap, this gives a surplus bound proportional to the number of short C groups and to the number of weight-one threads, with no bound on order. The unrestricted girth-15 problem and the original threshold interval 9–16 remain open. Independent review and scoped external priority pending; no new verified original-count increment.

## 1. Setting

Use the weighted cubic core and exact port table in [the first-gap proof](girth16-review-and-integer-gap-agent15.md). A minimum nonadmissible planar subcubic graph of girth at least 15 has connected simple cubic core with weights 1..4. Original good units are A,B,U,P as there; write g=a+b+u+p. A C group is a full short component of three H-trees linked by two weight-one edges in a path. Unlike previous global density-free C-labeling, we need a relative extension across a proper patch with *arbitrary* fixed exterior labels and port states.

For a C group with distinct middle attachment vertices, the two weight-one edges can both be selected, cutting the middle H-tree between its two roots. It is intrinsic: no long port selected, a free simultaneous flip. For a common-attachment C, the middle H-tree M has both joins at one vertex v; outer H-trees L,R each have exactly one weight-one incidence, and their long-port counts are |L|+1 and |R|+1. Call a leaf port safe if it belongs to a physical weight-four edge or to a weight-three edge reaching an **original good unit** (not another C or other non-good component).

For a set of common-attachment C groups require:

* each of their two outer H-trees has at least two safe ports;
* each original good unit is the target of at most two safe length-three leaf incidences from this set.

Distinct-attachment C groups may be added freely, without these requirements. Call the resulting family regular C groups.

## 2. Relative patch extension

**Theorem.** A union of original good units and regular C groups in a connected weighted cubic core is universally extendable if each included unit has at most one exterior weight-three edge. Exterior states are arbitrary; all other boundary edges have weight four. This includes whole-core labeling, except that a whole-core singleton original good unit may use its previously established whole-unit construction.

Proof. First assign original good units with an exterior weight-three edge. Flexible A/odd-U roots at that boundary port and chooses its flip to satisfy the exterior selection and label; intrinsic B/P/even-U selects no long port and matches the boundary label if its exterior port is selected. Every other port of such a unit on a long edge is unselected. Assign distinct-attachment C groups intrinsically, respecting their possible one exterior length-three constraint. These groups may subsequently serve as fixed anchors.

A common-attachment C with its unique exterior weight-three edge at an outer H-tree roots that outer tree at the boundary port, matches the other outer tree to M by the weight-one edge, and chooses its common flip to satisfy the boundary. All other long ports remain unselected. Such a unit needs no resource reservation. The remaining common-attachment C groups have either no exterior weight-three edge, or just one such edge at their middle H-tree. All their safe leaf weight-three ports necessarily reach included original good units.

Reserve one safe resource for **each** outer H-tree of every remaining common-attachment C. A resource is an original good target reached by weight three, or a physical weight-four edge. At most two candidate ports belong to any resource, by regularity and the two ends of a weight-four edge. Every leaf has at least two safe ports, so Hall gives distinct representatives simultaneously for all these leaves. A reserved port at an assigned good target has its other end unselected and a fixed label; if the C selects the port, the labels must agree. At an unassigned good target the free flip and possibly reverse root will later meet the request. A reserved weight-four port is compatible singly with arbitrary label at an unselected exterior end, and with its fixed label if the exterior end is selected. At an interior weight-four edge the other end will be unselected unless an unassigned good unit later roots there; that unit can choose its flip. Distinct resource reservations prevent two different C leaves from selecting both ends of a weight-four edge. Thus each reserved root is either freely compatible or requires one particular label at its actual vertex.

For a C with no exterior weight-three constraint, or with an unselected exterior port on its middle boundary edge, choose either reserved outer root, match the other leaf to M, and use the free flip to meet that reserved root's condition. The middle boundary edge, if present, has both ports unselected and imposes no label constraint.

It remains a C whose unique exterior weight-three edge meets M and whose exterior endpoint **is selected**. The elementary two-mode choice is the key:

* In mode 0, leave the middle boundary port unselected and set its label equal to the exterior label. Choose either outer leaf to expose, root it at its reserved port, and select the other leaf's weight-one join at both ends. All H-labels alternate. For each of the two possible exposed leaves its root label is now determined, independently of the position of its reserved port except for the known H-depth parity. If at least one reserved root is compatible, use that choice.
* If neither is compatible, in mode 1 select the middle boundary port and set its label opposite the exterior label. Select neither weight-one join. Root M at its boundary port and root **both** outer H-trees at their distinct reserved ports. The middle H-labels reverse relative to mode 0. For each outer leaf its attachment remains opposite the middle attachment, just as when it was exposed in mode 0. Thus the label of each of the two reserved root ports reverses relative to its own mode-0 exposed state. Each was incompatible, so each had a unique fixed required label; both are now compatible. The middle boundary thread has both ends selected and opposite labels, as required.

In either mode the full C short tree has consistent labels, every cubic vertex selects exactly one port, and every long port not specified above is unselected. Internal weight-three edges not chosen as safe resources are 00, which permits either parity. Internal weight-four edges may be selected singly (always permitted). No other exterior weight-three edge exists at this C.

Every previously unassigned original good unit receiving a used C weight-three reservation has exactly one such request. Make a flexible one select the reverse port and give opposite labels; make an intrinsic one leave the reverse port unselected and give equal labels. Any unused reservation imposes no constraint. Assign remaining intrinsic units arbitrarily. Remaining flexible good units with any weight-four port use one as an anchor. If its other end is already selected, choose equal endpoint labels; doubly selected length-four edges between two new anchors form a matching on units and are accommodated by their free flips. Every still-unassigned flexible good unit has no exterior weight-three edge and no weight-four port. Its inter-unit weight-three edges either reach an assigned unit, whose port there is unselected (otherwise this unit would have received a request), or another unassigned flexible unit, with the reverse port available. Assign along shortest paths toward anchors, selecting the outgoing port and matching the assigned neighbor label; in a remaining component not reaching an anchor start with a reciprocal pair selecting both ports and opposite labels. Connectedness ensures a usable inter-unit edge unless the entire core is one original good unit. The latter case is covered by the whole A/U construction in [the density-free theorem](short-group-density-free-agent20.md), or by intrinsic B/P. All unused long threads have both ports unselected, so no additional parity equations arise.

This proves the relative extension, including arbitrary selected weight-four boundary ports. For a proper patch in a minimum counterexample, replace boundary threads by their exterior one-edge leaf stubs, delete the patch, label the smaller subgraph by minimality, and extend as above. Thus no such proper patch survives. For a whole-core patch the construction itself labels the graph.

## 3. Linear surplus in C groups

Use the original peeling of good A,B,U,P units at two exterior weight-three edges; all original good units must peel in a minimum counterexample. As in the preceding work put

    D=3m1+2m2+m3,  s=m3-2g>=0,
    J=2L+3r+S+b+2u+2p,  D-2n=J+s.

Here L is total excess edges over vertices in nontree H-components, r counts length-one edges not counted by tree groups, and S sums negative tree-group score magnitudes. Write q for uncounted weight-three edges (within an original good unit or having no original good endpoint). At the original peeling, each good unit counts c_i>=2 exterior length-three edges, counted once each; hence q<=s and sum(c_i-2)=s-q. Every length-three edge from a C group to an original good target i is counted at that target's deletion, so the total number of candidate C leaf incidences at i is <=c_i.

Let C be the total number of three-tree C groups, including distinct-attachment ones. We can choose a regular family of size R satisfying

    R >= C-s-q.                                           (1)

Indeed keep every intrinsic distinct-attachment C. For common-attachment C groups first omit those with a leaf of fewer than two safe ports. A leaf of order t has t+1 long ports, so such a leaf has at least t>=1 unsafe ports. Every unsafe port is on a weight-three edge with no original good endpoint, thus uncounted. Choosing one bad leaf per omitted group gives disjoint bad leaves and a total of at most 2q unsafe incidences; at most 2q groups are omitted (indeed their chosen bad-leaf orders sum to <=2q). Next, at any original good target having more than two remaining candidate C leaf incidences, remove an incident common-attachment C group. Each removal decreases the total overcapacity sum_i max(0,d_i-2) by at least one, where d_i counts those candidate incidences. Initially that sum is <=sum_i(c_i-2)=s-q. Thus at most s-q further groups are removed. This yields (1).

Now peel the original good units **together with** the chosen regular C family, again at two exterior length-three edges. If any survive, their union meets the relative patch theorem: each surviving unit has at most one exterior weight-three edge and the regularity conditions are hereditary. No short edge leaves the union. This contradicts minimality (or directly labels the whole core). Therefore all these g+R units peel. Counted length-three edges remain distinct, giving

    m3 >= 2(g+R),  s >= 2R.

Together with (1) this proves the all-size necessary inequality

    2C <= 3s+2q <= 5s.                                    (2)

In particular **an exact-peel minimum counterexample (s=0) cannot contain any C group**, even in the presence of arbitrary other non-good short components. This is not just the previously known global labeling of an all-A/C core. If q=0, the stronger 2C<=3s holds.

## 4. Linear weight-one bound

The tree groups have scores 2k-3e, with k H-trees and e incident weight-one edges counted once. A,B,C contribute e=0,1,2 respectively. Every negative-score group has magnitude h=3e-2k>=1 and e>=k-1, so k<=h+3<=4h; hence e=(2k+h)/3<=3h. Consequently

    m1 <= b+2C+3S+r
       <= b+3S+r+3s+2q
       <= 3J+3s+2q
       = 3(D-2n)+2q
       <= 5(D-2n).                                      (3)

This gives a genuine positive linear surplus in the number of weight-one threads, not a further integer-order cutoff. For any subclass with m1>=epsilon*n, it gives D-2n>=epsilon*n/5. If q=0 the denominator improves to three. At girth 15 the Euler upper bound D-2n<=n/4-15 also gives m1<=5n/4-75 (or 3n/4-45 when q=0). These upper bounds are not by themselves a contradiction for all cores.

The outstanding global issue is whether every minimum nonadmissible core has linearly many weight-one threads or another defect already charged by J+s. An arbitrarily large region of A units and a small nonforest H-component is not excluded by (3). No uniform positive linear surplus in the entire core order n, new numerical threshold, or complete original solution is claimed.

## 5. Exact local replay

[Standalone JS diagnostic](../sims/girth15-relative-C-peeling-agent30.js) exhaustively checks the two-mode local boundary rule for all eight parity-offset triples, two exterior labels, two exterior selected bits, four types of reserved-resource compatibility and both target labels on each leaf. All 2,048 cases pass: 1,024 free-boundary, 960 standard fixed-boundary, and 64 requiring the double outer root fallback. The full patch proof and global count are analytic and do not rely on testing.
