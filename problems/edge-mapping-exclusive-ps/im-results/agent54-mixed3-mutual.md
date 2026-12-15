# Four-site small-residual partition: exclude all B>=3 masks

Agent 54, 15 December 2026, #5671. Author-level new graph argument for intrinsic K=5, residual sizes (4,4,4,3), deficits (1,1,1,2). All residual rows are cliques. No finite-host assumption or SAT refutation claimed.

## 1. Light odd recipients and a forced second singleton

Write B for the number of mutually residual site pairs, Q=15, u_v=2p_v for actual unmatched tags, D for the number of odd sites and S for the number of odd saturated vertices. The exact all-centre identity gives

    sum_v u_v = 2Q-4B = 30-4B.

A counterexample has D+S>=7, so S>=3.

At any exposed saturated vertex v (v in at least one residual row), all paired cycles are full ten-cycles: a short regular orbit of size three needs two good deficient vertices in that orbit, by A35's clique-hole lemma, and the two orbits of a six-cycle would need four distinct good sites; exposure leaves at most three. Eight-cycles need still more. Every damaged group has at least one good leaf, so it is used by a path. Thus every exposed saturated vertex has u_v>=2. An unexposed odd saturated vertex has u_v>=4 by A7/A62.

Call an odd saturated vertex light if u_v=2. The A35 single-path argument applies verbatim because all four sites have clique rows. The sole path covers whole good groups, and at most one outward anomaly is possible at a saturated recipient. Three distinct group labels would require the anomalous source's label to occur only at that source, leaving four bad leaves in that group and no good site to be the anomaly target. Two labels give even parity. Therefore a light odd vertex v has just one path, a singleton x, and its regular group consists of x and all four sites. In particular x is saturated and v is residual at every site.

At v the regular tournament on these five leaves has x pointing to two sites A,B and the other two sites C,D pointing to x. The singleton tags at v have source x and origins C,D: at x its regular group containing v has two prescribed images A,B (f(xv)=f(vx)) and two unmatched extras C,D. Consequently f(vA) and f(vB) avoid x, and each consists entirely of two sites. Neither A nor B supplies an actual tag at v. If a saturated residual leaf y!=v belonged to R_A, the conflict between v,y in the residual clique would require v in f(Ay), since y not in f(Av). This would be an actual tag from A, a contradiction. Similarly for B. Hence

    R_A intersect saturated = R_B intersect saturated = {v}.       (1)

There cannot be a second light odd saturated vertex, since it too would be residual at all four sites, contrary to (1).

The regular group at x containing v is exactly {v,A,B,C,D}: its two image members and its two unmatched extras account for all five. Both f(Cv) and f(Dv) contain x (C,D point to x in the regular tournament at v). Since v is saturated, these give two actual tags at x at the same source v. Thus v is a singleton path in L_x. By (1), x is not residual at A or B, so the number r_x of its bad leaves is at most two.

**Forced-second-singleton lemma.** This x cannot itself be an odd saturated vertex with u_x=4.

Proof. All four deficient sites belong to one regular group at x, the group of v. A short regular-regular cycle would need deficient vertices in two different groups, by A35, so all cycles at x are full ten-cycles even if x is unexposed. A regular group used by a path has all its good leaves on paths. If u_x=4, there are two paths: the singleton v and one other. The group of v still has 4-r_x>=2 good leaves that must be on the other path. Any other group has all five leaves good. That path at a saturated centre has at most one outward anomalous source; deleting it leaves an alternating word on at most two labels. Since the group of v occurs at least twice and every other visited group five times, no visited label disappears under the deletion. There are therefore at most two visited groups in total. Odd t_x would require one visited group, since untouched full groups pair off. But a path containing at least two vertices of only one regular group is impossible (paired neighbors in a regular tournament are nonconflicting, whereas all pairs there conflict). Contradiction. QED.

In particular, writing L for the number of light odd saturated vertices,

    L<=1,    sum_{sat} u_v >= 4S-2L >= 4S-2.

Equality with S odd recipients, one light and all others u=4, and no positive-tag even saturated vertices is impossible: the forced x has positive tags, is distinct from v, and would have to be an odd recipient with u_x=4.

## 2. Mutual-pair exclusion

Every q4 site has a good residual leaf, because there are only three other sites. A pathless centre would put all its good residual leaves into cycles, but the only possible residual-clique cycle is a mixed six-cycle whose regular partner has an omitted good deficient leaf on a path (A35). Thus each q4 site has u_i>=2. The q3 site also has u_i>=2 unless all three of its residual leaves are mutual sites.

If B>=4, then sum_v u_v<=14, whereas the three q4 sites and the at least three odd saturated vertices require at least 6+4*3-2=16. Contradiction.

If B=3, the q3 site cannot be pathless. If it were, all three other sites would be mutual to it, using all three mutual pairs. At any q4 site i the q3 site is then the only bad residual source. Its residual leaf must receive an internal hit from another leaf of the four-clique (otherwise it must hit three leaves using only two slots). That other source is good, giving an actual tag to the supposedly pathless q3 site. Contradiction. Thus all four sites have u_i>=2 when B=3.

Now B=3 gives exactly 18 actual tags in total. The sites consume at least 8, and odd saturated recipients consume at least 4S-2>=10. Equality forces S=3, D=4, all sites u_i=2, exactly one light odd saturated recipient v, two odd saturated recipients with u=4, and every even saturated vertex tagless. This is precisely the impossible equality case from Section 1.

**Conclusion: every B>=3 mask of the (4,4,4,3) partition is excluded analytically.**

For B=2 the q3 site also has a good residual leaf, so sites consume at least 8. If D<=2 then S>=5 and the total is at least 8+18=26>22. If D=3 then S>=4 and equality at 22 again requires exactly one light, all other odd saturated u=4, and all even saturated tagless; this is impossible by the forced-second-singleton lemma. Thus any B=2 counterexample has D=4 and S=3 (S>=5 would exceed the budget). If it has a light recipient, site tag total at most 10, since site tag total 12 would force the same forbidden equality at saturated vertices. If it has no light recipient, site tag total is also at most 10.

Remaining B=2 cases therefore have all four sites odd and at least three sites with exactly two tags. This is a much smaller scalar frontier, not a proof of those masks.

## 3. Clean q3 one-path obstruction

A further elementary local reduction is useful for B=0 and B=1: a q3 site with no incoming residual incidence (a=b=0) cannot have u=2, regardless of its parity. Here all three residual leaves are good, all regular groups have five good leaves, and at most three other sites are available as cycle defects.

If there is a mixed residual three-orbit, all three residual leaves are on that six-cycle. The regular partner has exactly two leaves left for the sole path; all other visited regular groups have five. The path has no residual vertex, hence no RR edge and at most one outward anomaly. Deleting its anomalous source (if any) cannot eliminate a label of capacity at least two. The path thus uses at most two labels. One label would require two adjacent leaves in a clique; two labels have capacities two and five, violating alternation. Hence no mixed cycle.

Otherwise all three residual leaves and every visited regular group's five leaves lie on the sole path. After deleting at most two anomalous sources, each parity strand has at most one regular label: ordinary directions point toward the sink and cannot leave a regular label, so both ends of a strand must converge to the same regular label if there is any. Every regular label survives deletion since it has five leaves. At most two regular labels are visited. Zero is impossible with three residual leaves; one would give multiplicities three and five, impossible for an alternating two-label path.

With two regular labels A,B the path has 13 positions. The two parity strands, after deleting the anomalous endpoints (which lie in the same outer strand), must each contain one regular label, and their sinks are both regular. Thus an interior switch in direction is impossible: its RR sink edge would have two regular endpoints, contrary to A11. Orient the uniformly directed path forward, so at most the initial endpoint can be anomalous. If no anomaly, the outer and inner strands have respectively two and one residual leaves, and both must occur at the outward end of their strands. Their first positions are adjacent residual leaves, impossible. If the initial endpoint is anomalous, the remaining strands both have six positions, each with a single regular label. If the deleted endpoint is residual then each strand has one remaining residual leaf; if it is regular then the two strands have one and two residual leaves in some order. In all cases both strands start with residual leaves, now at positions 1 and 2, again adjacent. Contradiction.

Thus an incoming-clean q3 site necessarily has u>=4. This result uses the q3 residual clique and four-site geometry, not an assumption on the unknown host order.

## Status

The analytic exclusions and equality obstruction are new author-level deductions from A35/A11/A58 and the actual-tag identity. They materially reduce the four-site small-residual frontier; B=0,1,2 masks are not yet all resolved. The exact parity-witness lemma of [A54](agent54-parity-witness.md) also applies to all of these remaining clique masks.


## 4. Strengthening: light odd recipients are impossible in every remaining mask

The companion x of a light odd saturated vertex v from Section 1 satisfies the much stronger bound

    u_x >= 8 if t_x is even, and u_x >= 14 if t_x is odd.       (2)

Indeed, x is residual at exactly C,D: the two actual tags at v have source x and origins C,D, while (1) excludes x from A,B. Write H={v,A,B,C,D} for the regular group at x containing v. Its good leaves are exactly v,A,B, with v a singleton. All other regular groups contain no deficient leaves; as before all cycles at x are full ten-cycles.

Neither A nor B can be a singleton of L_x. Each has only v as a saturated residual leaf, hence has at least two of the other three sites in its own residual row. It can therefore be a good residual source at at most one other site (an incoming asymmetric incidence). This supplies at most one actual unmatched tag at x, not the two required for a singleton. Thus A,B lie on nonsingleton paths.

Every nonsingleton path at saturated x has an ordinary transported red tag at its inward endpoint: A11/A36 give one per path, since duals need a deficient recipient and companions cannot originate from clique rows. The paired neighbor of this inward endpoint belongs to the group of the tag's origin. Every origin is a deficient site, and all four sites lie in H. Therefore each nonsingleton path uses a good leaf of H distinct from the singleton v. There are at most two nonsingleton paths, say k<=2.

Let p=u_x/2. Every anomaly target at x is a good deficient site, hence lies in H, and an anomalous source cannot lie in the same regular group as its target. A nonsingleton path with h leaves in H retains all h after deleting its at most one anomalous source. The remaining alternating word has at most h+1 other leaves. Restoring the anomalous source adds at most one. Across the k nonsingleton paths, h sums to two (A,B). All other p-1-k paths are singletons outside H. The total number of path vertices outside H is therefore at most

    2+2k+(p-1-k) = p+1+k <= p+3.                           (3)

The visited groups outside H each supply all five of their leaves. There is at least one such group, since A,B lie on nonsingleton paths and cannot pair to another member of H. Let their number be m. The unvisited full groups pair off, so t_x has parity 1+m. If t_x is odd, m is even and positive, thus 5m>=10; (3) implies p>=7.

If t_x is even and p<=3, then m is odd and positive and (3) implies m=1. Only two group labels occur on paths, so all paths alternate those labels and no anomaly is possible (two positions at distance two have the same label and must conflict). Without the anomaly allowance, the non-H visit bound improves to 2+k+(p-1-k)=p+1<=4, contrary to the five leaves of the one full visited group. This proves (2).

Consequently if a light odd recipient exists, its forced companion costs at least six additional saturated tags relative to the baseline of four per odd saturated vertex. If x is even, the saving of two at v is offset by at least eight at x. If x is odd, its excess over four is at least ten, again offsetting the saving of two. In both cases

    sum_{sat} u_v >= 4S+6   whenever a light odd recipient exists. (4)

For B=2 the sites consume at least eight of the 22 tags, and S>=3, making (4) impossible. For B=0 the light recipient's two zero rows A,B cannot both have zero internal actual tags to v: at least one is a q4 row, and with no mutual source every q4 leaf receives an actual internal hit.

For B=1 there are exactly 26 tags; (4), S>=3 and the eight site tags force equality, D=4, S=3 and u_i=2 at all four sites. Each of the three odd q4 one-path sites must have at least one zero incoming membership. To see the required zero condition, A35's four-clique word theorem excludes odd one-path profiles for a+b<=1, and its proof uses only that the other site residual rows are cliques (so applies here). If a+b>=3 and u_i=2, some incoming row must supply zero actual tags. If a+b=2 and there are no zeros, both tags are internal and no anomalous endpoint is possible. There is no mixed short cycle, which would require two other good sites. All 4-b residual leaves lie on the path. Odd t_i requires an even number of visited regular labels, hence exactly two (zero is impossible with 4-b>=2). The two parity strands each have one regular label and both sinks are regular, so no direction switch (RR edge) is possible. In uniform orientation, residual leaves are prefixes on the strands, and cannot occur on both because the first positions are adjacent. But if all 4-b residual leaves are in one strand, its length exceeds the other by at least 4-b-a=2: the regular capacities are 5-h_1 and 5-h_2 with h_1+h_2=a. Strand lengths differ by at most one. This contradiction proves the zero condition.

Thus three distinct site zero memberships are needed. In a q4 row with b=0 no leaf can have zero actual internal tags. With b=1 the sole bad (mutual) leaf cannot have zero, since its three clique neighbors are all good sources and at least one hits it. At most one good leaf in any clique row can have zero actual internal tags, since a pair of good leaves must conflict. A q3 row with b=1 may additionally have one bad zero.

If both zero rows A,B are q4, their mutual edge is the unique mutual pair; each uses its only allowed zero on v. The remaining q4 row has no zero, and the q3 row can supply at most one site zero. If one zero row is q3, call the other A (q4). Its zero at v forces A to be incident with the unique mutual pair. If the q3 row is the other endpoint, its good zero at v leaves at most the one bad site zero, and all other q4 rows have b=0. If the q3 row is not that endpoint, its sole good zero is used on v, and the other q4 endpoint supplies at most one site zero. In either case at most one site zero is possible, contradicting the three required.

**Strengthened conclusion.** In every remaining B=0,1,2 mask of the (4,4,4,3) partition, every odd saturated recipient has actual u_v>=4; no restored-charge light exception survives. Every exposed saturated recipient has u_v>=2. For B=2, D=4, S=3 and the site tag total is at most ten, so at most one site has more than two tags. This improves the finite support and scalar ledger bounds without imposing a hidden-host cutoff.


## 5. All B=2 masks excluded: the seven-vertex image-endpoint obstruction

This is an analytic exclusion, not dependent on the new CNF or on a numerical word census. We use the four-site all-clique hypothesis, q=(4,4,4,3), and the preceding no-light theorem.

**One-path lemma.** At any of the four sites i, if t_i is odd and p_i=1, then H_i=0 (no RR sink edge). At a unit site (q_i=4), moreover a_i+b_i>=2, and if a_i+b_i=2 then its sole path has an outward anomalous step.

Proof. Here a,b denote respectively the asymmetric and mutual incoming residual incidences. Use A35's short-cycle lemma and A11's exact colour flow. Every regular group meets the path if it has a bad leaf or a short orbit; it cannot have zero good leaves because there are only three other sites. A regular short orbit needs two good deficient vertices if it has size three and four if it has size four. Thus no regular-regular short cycle or orbit of size four is possible. Any short cycle must be the unique six-cycle between the residual row and a regular group, and requires a+b<=1. All untouched regular groups pair on full ten-cycles. Odd t_i therefore means that an even number of regular groups meet the path (the nonempty residual row supplies one group).

First suppose there is no mixed six-cycle. Every visited regular group contributes all its 5 minus holes good leaves to the path. Delete the sources of the at most two anomalous step-two moves (outward endpoints). If a<=2 every regular group has at least three good leaves and survives deletion. If a=3 all other sites are bad, so there is no possible good deficient anomaly target; again every group survives. In each remaining parity strand, ordinary arrows converge toward its sink, preserve a regular label, and can change from R to a regular label but never back. Thus each strand contains at most one regular label and, if it does, its sink has that label. There are at most two regular labels overall. By odd parity their number is zero or two. In the zero case every path vertex is residual, so the path is a singleton by clique adjacency, and H=0. In the two case both sinks are regular, so an RR sink edge is impossible by A11. Again H=0. Since a switch of step-two directions would force an RR edge, the direction is uniform and at most one endpoint is anomalous.

For a unit site with a+b<=2, the residual path count 4-b is at least two; zero regular labels is impossible. The two regular labels each occupy one of the parity strands, with ordinary R vertices forming an initial interval when the path is oriented forward. Remove the initial endpoint if it is anomalous. The two retained strands cannot both start with R (their first vertices are adjacent), so all remaining residuals are in one strand. Without anomaly that strand has length exceeding the other by at least 4-b-a. If the anomalous endpoint was residual, the difference is at least 3-b-a; if it was regular, the difference is also at least 3-b-a (one fewer regular visit on one strand). But the parity strand lengths of a contiguous word differ by at most one. This excludes a+b<=1 in all cases and a+b=2 without anomaly.

Now suppose there is a mixed six-cycle. For q4, A35 Section 3 gives its whole external-slot expenditure of two: its three residual cycle leaves send their ordinary cyclic hits to one another and exactly one second hit to the fourth residual leaf. A second such hit would force two deficient residual vertices, in addition to the two good deficient vertices in the regular orbit, impossible with three other sites. For q3, all three residual leaves are on the cycle, with exactly one oriented step between each pair; no reverse step hit is possible. Their three second hits are therefore external, exhausting the three available external slots. In both sizes, no ordinary residual-to-regular path cross X or RR sink edge H remains, as these consume distinct additional external slots. Thus H=0 and there is at most one anomalous source on the path.

For q4 in this mixed case, the regular cycle partner contributes 2-h good path vertices, where h<=a<=1, and the residual row contributes 1-b good path vertices. All other visited regular groups contribute at least 5-a good vertices. Delete the anomalous source if present. Since X=0 the two remaining parity strands have constant labels, and hence at most two labels remain. Odd t_i requires a positive even number of regular labels, and at least two because the mixed-cycle partner is visited. If a label disappears when deleting the endpoint, it must be the sole residual leaf or the regular cycle partner of capacity one. In the latter case a=1,b=0 and the retained R leaf and a full other group of five leaves cannot alternate. In every other case both regular labels survive, so no residual label can survive: the residual leaf must have been deleted, or b=1. The cycle-partner multiplicity is at most two and the other regular group's multiplicity is at least four, even after deleting one regular endpoint when b=1 (then a=0). These counts cannot alternate either. More than two original regular labels is impossible since only one endpoint was deleted and the number of regular labels is even. This excludes the entire odd q4 mixed-six case. The one-path lemma follows. QED.

**Theorem.** No counterexample with q=(4,4,4,3) has B=2.

By Sections 2 and 4, every such counterexample has four odd sites, precisely three odd saturated vertices, actual total u=22, every site u>=2, odd saturated u>=4, and every exposed saturated u>=2. Thus the site tag sum is either 8 or 10.

If the site sum is 8, all four sites are one-path odd sites. The lemma gives H_i=0 at all sites. A11's bijection H_i=A_i^out (clique rows have no companion pairs) implies there is not a single outward anomaly anywhere, since every anomaly originates at some residual row. Every odd unit site then needs three incoming residual incidences by the lemma. The three unit sites consequently point pairwise at one another in both directions. This alone gives at least three mutual pairs, contrary to B=2.

If the site sum is 10, exactly one site has u=4 and the other three have u=2. The saturated tag budget is exactly twelve, all used by the three odd saturated vertices, four each. No even saturated vertex has positive u. Since every exposed saturated vertex has positive u, the seven-element set W consisting of the four sites and the three odd saturated vertices contains every residual leaf. It also contains every image endpoint of a GOOD residual-source edge: each of its two image endpoints is an actual tag recipient. (Images of mutual edges may have additional vertices, but are irrelevant to this argument.)

Consider an asymmetric residual incidence i->j with j a unit site (q_j=4). The edge ij is residual at i and regular at j. Its image consists of two distinct vertices in W, neither i nor j. Since ij is regular at j, the two image endpoints are both regular leaves at j, and in particular neither is in R_j. But R_j is a four-element subset of W disjoint from {i,j}, because i->j is asymmetric. The available endpoint set W minus ({i,j} union R_j) has size 7-2-4=1. Contradiction. Thus every incoming residual incidence at every unit site is mutual.

At least two of the three unit sites have u=2 (only one site has u=4). Both are odd, so each needs at least two incoming residual incidences by the lemma. All these incidences are mutual by the endpoint obstruction. Two distinct vertices of degree at least two in the simple undirected mutual-pair graph require at least three edges: the sum of their degrees is at least four, and at most one edge can be counted twice. This again contradicts B=2. QED.

**Current consequence:** the four-site small-residual partition now has only B=0 and B=1 to settle. This proof includes all B=2 masks without any solver, finite host-order assumption, or reliance on the pending CI. It uses inherited A35/A11 geometric lemmas and the new light-recipient theorem in this note; independent review is still required.
