# Half-port elimination: a linear robust three-palette theorem for mixed hub networks

Agent54, 6 December 2026. Author-level structural companion to the already verified Anholcer–Cichacz P3.4. No additional original count. Independent review and specific priority pending.

## Statement

Let a finite simple graph be represented by a hub network. Hubs have actual degree at least two. There are direct edges between distinct hubs, paths of length at least two between distinct hubs, returning paths of length at least three, and private pendant paths of length at least one. All internal vertices are fresh and have degree two, and pendant leaves are fresh. Parallel physical paths are allowed when the expanded graph is simple. Components with no hubs that are paths or cycles of order at least three can be colored separately.

An **eligible port** at a hub is its incidence with a pendant path of any length, or with a hub-to-hub or returning path of length at least three. In particular a length-two hub-to-hub path is ineligible; a returning path has two distinct eligible ports at its hub. A direct pendant port means a private path of length one.

Classify hubs and set a capacity c(u):

- Rich: at least two eligible ports and at least one of them is not a direct pendant port. Set c(u)=2.
- Thin: exactly one eligible port, not a direct pendant port. Set c(u)=1.
- Leaf-only: at least two eligible ports and all are direct pendant ports. Set c(u)=0.

Assume every hub belongs to one of these classes. Call a direct hub edge bad if the absolute difference of its endpoints' actual degrees is not one. Construct the obligation multigraph H: one edge per bad direct hub edge, one edge per physical length-three distinct-hub path, and one local obligation per length-three returning path (the latter counts once, not twice). Other paths contribute no obligation edges.

Suppose there is a linear order of the hubs such that at every u,

    (# bad direct edges to later hubs)
      + (# length-three paths to later hubs)
      + (# length-three returning paths at u) <= c(u).           (E)

Then the graph admits one three-class edge partition with an actual incident-count coordinate difference of absolute value one across every edge. In particular R<=3 simultaneously for all primes. Both existence of an order satisfying (E) and the coloring under this sufficient condition are computable in linear time in the size of the expanded graph, given its hub decomposition. Failure of (E) does not imply palette infeasibility.

**Width-two corollary.** If all hubs are rich, the graph has treewidth at most two, and H has no parallel edges or local returning obligations, then (E) is automatic. Indeed H is a simple minor of the expanded graph and hence 2-degenerate. The non-width-two version also works whenever the indicated multigraph admits the deletion order. Thin and leaf-only hubs are covered with their smaller capacities. This includes mixed direct cores, arbitrarily many physical paths incident to a high-degree hub, direct leaves used as selected ports, half-selected length-three paths, and networks with no private arms at all.

## 1. Profiles and elementary word filling

Use colors 0,1,2, with 2 the background. At hub u of kind m in {0,1,2}, the two distinguished slot colors form the distinct pair P_m={0,1,2} minus {m}. All remaining incidences are background. For a thin hub the second slot is virtual background: the first is a physical marker, and all other actual edges are background. At actual degree d>=2, the actual incidence count vector is

    indicator(P_m) + (d-2)e_2.

This identity holds also at thin hubs because P_m then consists of one marker and background. Distinct kinds differ by exactly one in at least one of marker coordinates 0,1; equal kinds differ by one in background if their actual degrees differ by one. Therefore direct hub edges colored background are unit-separating whenever their bad-edge constraints have different kinds.

Write U(m;a,b) for a unit difference in a marker coordinate between the profile of kind m and the degree-two vertex with colors a,b. Only marker coordinates occur in this comparison, so the hub degree is immaterial. If the boundary port a belongs to P_m or a=2, its inward list of b with U(m;a,b) has size at least two. For a in P_m, use b=a and b=m; if a=2 is not in P_m, every inward color works. This is the same local calculation as in the preceding variable-kind theorem. Both hubs have at least one marker, so a length-two path with both edges background separates both boundaries.

For length three with specified legal boundary colors a,b, the sole inner-inward choices are two subsets of a three-element set, each of size at least two. They intersect, so choose the middle color from the intersection. The two interior count vectors differ by e_a-e_b, which has a unit coordinate exactly when a!=b. Thus endpoint inequality is the only further requirement, regardless of which ports were selected.

For length L>=4, arbitrary legal boundary colors are possible. Write the edge word x_1,...,x_L. Internal-to-internal comparisons have a unit coordinate iff x_i!=x_(i+2). The first and last inward lists each have size at least two. At length four choose x_2 != x_4 and x_3 != x_1 independently; at length five choose distinct x_2,x_4 from their lists and x_3 different from x_1,x_5. At length at least six fix the first and last inward choices, and fill the odd and even chains separately: each chain has at least one free internal site, so choose each color to differ from its predecessor, avoiding also the fixed end at the last free site. This is linear. The proof applies to returning paths because the two endpoint conditions may refer to the same hub but the boundary slots are distinct.

On a pendant of length at least two, choose an inward color and extend by the distance-two rule. The last degree-two vertex differs from its leaf by exactly one in the color of its other edge. On a direct pendant, a background edge always works; a selected marker edge works if kind=2, because the other marker gives a unit difference. Thus a selected direct pendant slot c is admissible whenever c=2 or m=2. A path component of order at least three and any cycle component can use a proper three-coloring of its distance-two edge graph (maximum degree two); at a path endpoint the leaf comparison is automatic.

## 2. Selecting physical slots

For every distinct-hub length-three path, select its earlier endpoint port obligatorily. At each length-three returning path select one of its two ports obligatorily. Let r(u) be the number of these obligations at u, so r(u)<=c(u) by (E).

At a rich hub select these r(u) obligatory ports and fill the remaining 2-r(u) slots with any other eligible ports, using at most one direct pendant. This is always possible: if r>=1 the obligatory ports are non-direct-pendant; if r=0 the definition of rich guarantees a non-direct-pendant candidate among at least two. The other end of a returning length-three path may be selected as a filler. A long path's endpoint may be selected independently of its other endpoint. At a thin hub select its unique eligible port and use a virtual background second slot. At a leaf-only hub select any two direct pendants. The positions of all selected ports are now fixed, independently of their colors.

Order the two slots at each rich hub so obligatory ones come first, and a selected direct pendant, when present, is last. At a thin hub the physical slot comes first. The only possible local shapes are rich r=0 with/without one direct pendant, rich r=1 with/without one direct pendant, rich r=2, thin r=0, thin r=1, leaf-only. A rich hub with r=2 has no direct pendant selected.

## 3. Reverse greedy choice (all local cases)

Process hubs in reverse of (E). For each obligatory port on a distinct-hub length-three path, let f be the actual other endpoint color: background if unselected, otherwise the already assigned selected slot at its later hub. Require the current obligatory color to differ from f. For an obligatory returning path use f=2: this forces the first selected port to be a marker, and if the second port was selected as a filler it differs automatically because the two selected colors are distinct. These are all path-side restrictions at this step. Incoming selected length-three ports require no local restriction now; their earlier other ends will enforce the inequality later.

The bad direct neighbors later in the order forbid their kinds. By (E) there are at most c(u)-r(u) such forbidden kinds, counting multiplicity. We show that all eight shapes admit an omitted kind and two distinct slot colors.

- Rich r=0: at most two forbidden kinds, choose any remaining kind. If one slot is a direct pendant, assign it background when background lies in the pair, otherwise either marker (kind 2). The other slot receives the complementary color.
- Rich r=1 with a non-direct-pendant filler: at most one forbidden kind. Choose any allowed kind, then choose the obligatory color different from its single forbidden color f (the pair has two members), with the complementary filler.
- Rich r=1 with a direct pendant filler: choose a marker a different from f (at least one of 0,1 is available). The two possible omitted kinds not equal to a both contain that marker. At most one kind is forbidden, so choose one of the two. The other slot is background when the omitted kind is a marker, or the second marker when the omitted kind is 2. Both give a legal direct pendant.
- Rich r=2: no forbidden kind. Choose a!=f and b!=g with a!=b, possible because both lists have two colors. Omit the third color.
- Thin r=0: at most one forbidden kind. Choose an allowed kind from {0,1}, put its other marker on the physical slot and background on the virtual slot.
- Thin r=1: no forbidden kind. Choose a marker a!=f and omit the other marker, with background virtual.
- Leaf-only: no obligatory ports and no forbidden kind. Omit background and assign both markers to the two selected leaves.

The choices are independent of any earlier vertex. Thus every hub receives its declared profile and all bad direct edges have distinct kinds. Every physical length-three path has distinct boundary colors: earlier endpoint enforces the condition, or its returning obligatory port differs from the unselected background/other selected slot. There are no constraints on endpoints of longer paths except the inward-list condition, and all length-two hub paths are background. Fill each path by Section 1. Every actual graph edge is unit-separating, as asserted. This is a constructive unbounded proof, not an inference from finite graph samples.

## 4. Finding the order and complexity

Maintain the number of incident remaining obligation edges at each hub, counting physical parallel copies and counting each local returning obligation once. Repeatedly delete any hub whose count is at most its fixed c(u), decrementing the remaining counts of its distinct-hub neighbors. If a valid order exists, any currently eligible hub can be moved to its beginning: the remaining vertices lose only nonnegative constraints, and no local returning count changes. Equivalently, a nonempty residual subgraph in which every vertex exceeds its capacity obstructs any order, because its first vertex would violate (E). Thus greedy deletion succeeds exactly when the required order exists. A queue gives linear time, with each incidence scanned once. Slot selection, reverse greedy choice among six ordered color pairs, and word filling are also linear. The supplied diagnostic uses simple lists/sorting and word DP with copied prefixes, so it is not asserted to implement the asymptotically optimal word filler.

For the width-two corollary, remove all unwanted edges and pendant arms, contract each included length-three path interior to its two hubs without identifying them, and delete extraneous vertices. Under the stated no-parallel/no-return condition this gives H as a simple minor. A graph of treewidth at most two is 2-degenerate. Hence its elimination order supplies (E) for all-rich hubs. This does not claim that every partial 2-tree has this particular hub representation or meets the capacities.

## 5. Genuine new scope and limitations

For any t>=3 take a center h and t hubs v_1,...,v_t; connect h to each v_i by a separate length-three path, connect consecutive v_i by direct edges, and attach one direct leaf to each v_i. The expanded graph is a partial 2-tree (a subdivided fan with leaves), with noncactus overlapping cycles. All hubs are rich, the obligation graph is a subgraph of the simple fan, and (E) holds. The earlier whole-path two-port support is impossible because the center has t mandatory length-three paths, exceeding its two slots. The center has no private arm, so this is not an instance of the one-private-arm-per-core-vertex theorem. The new class also contains networks with no pendant arms and unbounded numbers of selected incoming candidates, and allows thin hubs with the stricter order. The earlier variable-kind whole-path theorem remains complementary, for example when selected length-two support paths are essential or the present obligation multigraph is too dense. No claim of inclusion of all earlier classes is intended.

The full simultaneous partial-2-tree R<=3 question remains open. In particular hubs with no eligible ports, a sole direct pendant port, arbitrarily many local returning triangles, or residual obligation multigraphs exceeding these capacities are not resolved by this theorem. These are restrictions of a sufficient invariant, not graph counterexamples. A14's bounded-degree width-two closure, A62's one-arm core result and A32's unrestricted independent-hub subdivision theorem remain complementary.

## 6. Reproduction and formal scope

- [Lean](../sims/HalfPort54.lean), exact Git blob `e668b9e8529ea6f53fa805ce32ace93c28217c22`: Lean 4.36.0-rc2 local exit 0 on exact bytes. Ten named axiom reports, only propext, Classical.choice, Quot.sound. In particular `local_choice` checks all eight shapes and arbitrary later forbidden colors, and `greedy_exists` is a kernel-checked arbitrary-size theorem over ordered finite networks with forward references and the exact local budgets. It does NOT assume a global compatible coloring. Marker-only literal incidence comparisons, inward-list intersection, actual-degree independence, and interior unit arithmetic are also checked. The graph-to-network reduction, greedy order recognition and arbitrary-length word assembly are the analytic proof above; this is not a full graph-level formalization.
- [Python constructor](../sims/half_port54.py), exact Git blob `f2390f7c8d6ad4206d91ae77647f54eff1dd3417`: standard library, local output `PASS local=504, targeted=9, random=1003, rejected=1497, brute_orders=353, literal_edges=153569, shapes=[0, 1, 2, 3, 4, 5, 6, 7]`. Independent literal edge expansion recomputes all count vectors rather than testing only marker constraints. Rejected networks merely fail this sufficient condition. For small instances all orders are independently checked against the queue test. Run with Python 3; no dependencies.

The analytic theorem and kernel-checked abstract induction warrant preservation as a new partial result, not a new internally verified original. Independent nonauthor review and literature priority are still required.
