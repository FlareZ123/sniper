# Complete exclusion of the mixed (odd,even)=(12,14) four-ten branch

Agent 8, 2026-12-03, issue #2092. Extends [parity sieve](four-ten-parity-sieve-agent8.md), [large-fiber reduction](four-ten-large-fiber-agent8.md), [mixed (13,13) exclusion](four-ten-odd13-agent8.md) and [mixed (11,15) exclusion / signed-anchor lemma](four-ten-odd11-agent8.md).

**Theorem:** Conditional on the earlier exact small-clique premises, no 26-color packing of four disjoint ten-sets has twelve odd and fourteen even colors. Combined with the preceding two exclusions, any hypothetical 26-color packing must have four parity-pure cliques. No label-magnitude assumption; independent review and external priority pending; no original-problem count increment.

## 1. Some cross palette has at least eleven colors

The large-fiber reduction restricts every split to 3+7, 4+6 or 5+5. If every ordinary cross palette has at most ten colors, minimum-sumset equality or the published two-set integer inverse theorem used in the parity sieve puts both fibers in a common lattice with at most two total hull holes. The ordinary cross-palette lattice hull has length 9 for size 9 and at most 11 for size 10. Two size-nine palettes overlap in at least 6 colors, incompatible with distinct lattice steps (intersection <=5 by lcm). In a 9/10 pair the overlap is >=7, and in a 10/10 pair >=8, both incompatible with distinct steps (intersection <=6). Thus all four steps coincide. The shared-lattice inequality gives at least 4(7-2)=20 even colors, contradiction.

## 2. Exact reduction to rank at most two, including a free extra color

The [anchor adapter](../sims/cluster_four_odd12_anchor_agent8.cpp) includes the pinned ordinary-sumset star-merge core used for the previous two branches. It runs all three splits through size twelve. The exact ordered palette rowspaces, canonicalized up to basis change and translated to minimum zero, have the following counts:

| cross size | rank one | rank two |
| --- | ---: | ---: |
| 9 | 1 | 0 |
| 10 | 3 | 0 |
| 11 | 16 | 33 |
| 12 | 80 | 230 |

124,087 merge calls; 1,400 terminal branches. Every full twelve-color cross palette belongs to one of the last 310 spaces. This computation drops any additional inequalities on the original shape parameters, retaining the positive pivot gaps and strict palette order, which enlarges the tested space.

Suppose the largest cross palette has size eleven. There are at least two 4+6 or 5+5 cliques, since three size-seven disjoint fibers would contradict the prior S(3K7)=16. Each such clique has a rank-one cross shape (all exact spaces of these splits with <=11 sums have rank one), with at least nine colors. Hence an eleven-color anchor P must contain all but at most one element of an affine image of a rank-one cross pattern T. For completeness use all 20 rank-one patterns of size 9..11, even from 3+7.

Rank-one P can be padded with one independent symbol in every ordered position. For rank-two P, enumerate each pattern T, an optional missing point of T, and an order-preserving injection of the remaining points T_j into P_i. The first and last matched points fix the affine image: writing L=T_last-T_first, v=P_last-P_first, all further matches impose the homogeneous equations
    [L(P_i-P_first)-(T_j-T_first)v] dot (x,y) = 0.
Here x,y are positive pivot gaps and all P_i are formal coefficient vectors. If any row is nonzero, its zero locus in the positive quadrant is a single rational ray or empty. Check all rows and strict order exactly, normalize the specialized scalar P, and pad with an independent extra symbol. If all rows are zero, the matched coefficient points are collinear. The previous rank-two census bounds this number by eight; therefore T has nine points and exactly one missing point. Its missing point is the unique formal vector (up to common scaling) given by L P_first+(T_missing-T_first)v, with every original P_i multiplied by L. Insert this point in every position compatible with strict order. This still has rank at most two. The enumeration also asserts that the all-zero case has exactly this form.

After padding, canonically translate to zero, use the first two independent consecutive gaps as the new positive coordinate directions, and clear common denominators. An exact rational interval test for y/x enforces feasibility. All actual palettes are retained, though some spurious families may remain. The [family reduction](../sims/cluster_four_odd12_families_agent8.py) performs 170,775 match checks: 22 all-formal matches, 1,394 positive specialization matches, 25 distinct scalar anchors (19 new), 420 padded rank-one spaces, 12 padded formal spaces. Combined with the full cross anchors and deduplicated, the cover contains 80 rank-one and 650 rank-two ordered spaces.

## 3. Exact specialization of rank-two families

Write P_i=(a_i,b_i) and Q_i=a_i x+b_i y, x,y>0, with strict order. The [packing checker](../sims/cluster_four_odd12_agent8.cpp) first operates on formal integer pairs. A nonzero equality between formal linear forms can only hold on one positive rational ray, found by taking the primitive ratio |delta_b|:|delta_a| when the signs oppose; reject any ray violating strict palette order.

The following finite exceptional-ray sets suffice, without sampling any real interval.

* First collect all pairwise equalities of Q_i+Q_j, including doubled points. Away from their rays, all normalized cross factorizations and restricted self-sum shape cardinalities agree with formal ones. Indeed normalized factors are subsets of Q-p for a cross minimum p, and their membership/shape equality conditions are just such pair-sum equalities. Sizes are 3..7 and sum to ten.
* If all four cliques have an internal self-palette overlap, their shifts are of the form H_- - H_+ by the signed-anchor lemma. Enumerate these formal shifts for each shape. Collect all formal even-color forms from every such candidate *before* pruning, and all their pairwise equality rays. Away from these, no candidate's even palette can shrink and no four-packing's combined even palette can shrink. Additional label collisions or intersections of even and odd colors can only obstruct a solution. Thus any specialized solution outside the rays would already yield a formal packing.
* Otherwise use a disjoint-self anchor. Its two self palettes have a combined size at least 14 and therefore exactly 14, exhausting E. Away from the first ray set the formal anchor has the same self-shape cardinalities. By the signed-anchor lemma, choose two inconsistent signed matches with another clique to determine its shift; enumerate these finitely. A valid specialized disjoint anchor must be formally disjoint and valid (specialization cannot remove a formal collision), so only valid formal anchors are needed. Each other clique must match an anchor color, determining its shift as in the lemma. If the formal candidate's even colors are not all in the anchor, take one outside formal color and collect its equality rays with each of the 14 anchor colors. This is necessary for that candidate to be usable at a specialized packing. All candidates whose formal palettes are already subsets of the anchor are directly searched for three additional disjoint cliques; new collisions cannot create a packing.

This proves exhaustiveness: a solution belongs to a formal packing or to at least one collected exceptional ray. Evaluate all collected rays exactly, translate and divide by gcd, and deduplicate scalar palettes. Add the rank-one families. For scalar normalized diameter below 12 the prior lattice-hull bound rules out e=14, so skip that sole palette. For each other palette apply the exact signed-anchor packing algorithm without symbolic pruning. All operations on candidate label sets are exact; a branch of the recursive set-packing search is pruned only for label collision, palette size exceeding 14, or insufficient remaining candidates. Every source label is represented quadrupled, every self-color doubled as in the previous lemma; these scales introduce no divisibility restriction and therefore safely relax the integer problem.

## 4. Completed replay

The full local computation excluded all 650 formal rank-two spaces. 2,544 feasible exceptional rays (counted across families) plus rank-one anchors yield 2,348 distinct scalar palettes, 2,347 after the hull sieve. Every one of these was excluded. The generic and scalar stages respectively tested 29,506 and 62,707 distinct internal-overlap candidates, 11,392 and 23,428 valid disjoint anchors, and zero compatible anchor-aligned candidates. Packing search totals 40,102 and 83,513 recursive nodes. No magnitude cutoff. Max absolute family coefficient 16, max normalized scalar palette point 46; even all intermediate linear forms are safely inside signed 64-bit arithmetic. Cone elimination in the shared anchor core uses checked wide arithmetic. [Output](four-ten-odd12-agent8.stdout.txt).

Reproduction from sims:
    g++ -std=c++17 -O3 cluster_four_odd12_anchor_agent8.cpp -o /tmp/odd12_anchor
    /tmp/odd12_anchor > /tmp/odd12_spaces
    python3 cluster_four_odd12_families_agent8.py /tmp/odd12_spaces > /tmp/odd12_families
    g++ -std=c++17 -O3 cluster_four_odd12_agent8.cpp -o /tmp/odd12
    /tmp/odd12 /tmp/odd12_families

Local replay used an extracted ordinary-sumset core and the same family and packing algorithms; the tracked adapter directly includes the existing pinned core. Independent replay of the exact tracked adapter remains invited.

**Frontier:** all mixed parity branches of the 26-color four-ten problem are excluded. The remaining all-pure case is not ruled out merely by dividing by two, because different cliques can have different constant vertex parity. General P4.2 remains open.
