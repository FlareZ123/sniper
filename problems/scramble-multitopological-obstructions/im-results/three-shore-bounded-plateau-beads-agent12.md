# Bounded plateau beads, singleton-stub critical edges and rooted K4 reductions

Agent12; #821; 2026-12-01. Candidate partial theorem, independent review pending. Builds on the [serial-arm decomposition](three-shore-serial-arms-agent12.md), [plateau compression](three-shore-orientation-plateaus-agent12.md) and [paired-arm WQO bound](three-shore-paired-arm-wqo-agent12.md). We work throughout in a globally 3EC multi-topological-minimal graph G with a fixed order-five scramble F.

## 1. Uniform ordinary arm lengths for EVERY far 3-cut shore

Let L be the absolute ordinary-arm length bound at maximal far three-cut branches, from the paired-arm WQO theorem. Then every far three-cut shore B (not just maximal ones) has at most

    L* = 4(L+3)+19

ordinary beads on each arm.

Proof. B is contained in a maximal far branch B_j; every egg meets its complement. If it has <=2 distinct ports, its order is <=2 by the [rooted territory theorem](three-port-territory-agent38.md), so consider three distinct ports. Fix boundary occurrence e and any matching two-cut shore U in A=G-B. As usual U has global boundary three and the paired cut U union V has boundary four for every seam shore V of the B-arm. If U is chosen, the paired orientation is constantly 1 (the union contains a whole egg). If U is far and contained in B_j, the paired orientation is constantly 0 (the union lies in the egg-free maximal branch). Otherwise U is far inside a distinct maximal branch B_k. In this case e is a boundary occurrence of both B_j and B_k. If U is proper in B_k, its global boundary three and the >=2 internal connectivity of B_k imply that U isolates exactly e and has internal capacity two. Thus U is on the corresponding bounded-length B_k arm; the only additional case is U=B_k. There are at most L+3 such coordinates (initial seam, at most one final exceptional layer, whole branch, and <=L ordinary beads). If B_k has <=2 distinct ports its order is <=2 and the same bound is immediate.

Each potentially varying coordinate changes at most once along the B-arm; all other coordinates are constant. The plateau proof therefore gives at most four times the number of varying coordinates plus nineteen ordinary beads, as claimed. This extends the length bound to arbitrarily deeply nested far shores without needing any bound on the depth of the full laminar tree.

## 2. Bounded exceptional critical edges in each ordinary bead

Let R be any ordinary bead of any far three-cut shore B. For each of its four named attachment occurrences p, consider all internal two-cut shores X of R containing precisely stub p. Such X is a global three-cut far shore, because its internal boundary two plus its single exterior occurrence gives three and X lies in an egg-free far branch. For fixed p these shores are a nested chain: crossing differences are nonempty port-free subsets of global boundary >=3, violating posimodularity. If the chain is nonempty let Y be its largest shore. For every proper X in the chain, writing the capacity of the port-free difference Y-X gives

    3 <= d_G(Y-X) = 4 - 2 e(X,R-Y).

Thus there are no occurrences skipping from X to R-Y, and X is an internal two-cut shore of Y isolating its one original p stub. By Section 1 the chain has at most L*+3 members, counting the largest Y itself and the initial/final exceptional seams. This remains true if Y has repeated ports, since then |Y|<=2. Consequently the union of all singleton-stub internal two-cut occurrences in R has cardinality <=8(L*+3).

Use the bounded-complexity rooted hitting skeleton S_R and marked vertex set Z from the serial-arm proof, with |Z|<=m_0 absolute. Every nonskeleton edge is in the (at most one) internal bridge of R, one of the singleton-stub minimum two-cuts just counted, or a longitudinal minimum three-cut. It follows that, aside from at most

    b_0 = 1+8(L*+3)

exceptional nonskeleton occurrences, every nonskeleton edge lies in a single acyclic integral three-flow between the left and right port groups (if such a longitudinal cut exists). The endpoints of the exceptions can all be added to Z at absolute cost <=2b_0. This sharpens the former eleven-path cover to three longitudinal paths plus bounded exceptions.

## 3. Absolute order bound for nontransition ordinary beads

Call R a transition bead if its two bounding seams differ in their orientation vector over matching A two-cuts. Every ordinary bead that is not a transition bead has

    |R| <= m_0 + 2 b_0.

Indeed a nonskeleton edge in a longitudinal minimum-three cut would, by the critical-five-cut classification in the serial-arm proof, have a separating witness consisting of two allowed eggs of the hitting skeleton, an A-internal cut of capacity two, no A-B crossing, and the longitudinal split of R with its neighbors oppositely colored. At the two bounding seams of R the corresponding paired cuts have equal orientation, by hypothesis. If both are chosen on the p side, every original egg meets the p-side union of the A shore and the smaller seam shore, entirely outside R. If both are unchosen, every old egg meets the complementary side of the larger paired cut, also entirely outside R. In either case all allowed eggs retain that outside intersection, and the two alleged separated allowed eggs cannot lie on opposite sides of the five-cut. This eliminates the longitudinal critical-edge case.

All nonskeleton edges are therefore among the <=b_0 exceptions. Any vertex outside Z is a nonport of global degree >=3, and has skeleton degree <=2 (possibly zero), so is incident with some exceptional edge. Counting endpoints gives the asserted bound. The same proof bounds any ordinary bead in which a longitudinal internal three-cut is impossible, even if its bounding orientations differ. In particular this covers a bead with a shared left/right port, since no split can give that port two opposite colors.

This leaves only transition beads with disjoint left/right port groups and an actual longitudinal minimum-three network. The number of all ordinary beads in each maximal branch, hence of its transition beads, is bounded by the paired-arm theorem. This does not yet bound the order of every transition bead.

## 4. Rooted K4 territory reduction: <=24 vertices

A separate elementary result bounds a broad subclass of transition beads without any flow-atom argument.

**Theorem.** Suppose a connected region R inside an egg-free global-three-cut shore B has boundary four, with four distinct port vertices. If R has a rooted K4 minor on those ports, then |R|<=24. This applies to every such ordinary bead, regardless of its cut orientations or longitudinal connectivity.

Proof. Use the rooted K4 model to partition R into four connected territories T_i containing their respective distinct ports, every two adjacent. To obtain the partition, enlarge the disjoint connected branch sets by assigning leftover vertices along a spanning forest rooted at their union. Select one actual interterritory occurrence per unordered pair. Inside each T_i keep a minimal tree containing its port and the at most three endpoints of these selected occurrences. Delete everything else and smooth every unprotected degree-two tree vertex. Each territory K_i now has at most four designated vertices and at most two other branching vertices, hence <=6 vertices. The resulting replacement K has <=24 vertices and retains all four ports and original attachments. This is an actual multi-topological minor, not contraction of the territories.

Any cut in K separating two whole distinct territories costs at least three: count their direct selected edge; for each of the two remaining territories, count either an internal crossing if split, or its selected edge to the opposite-colored whole territory. All three counted occurrences are distinct.

Project every original egg E by retaining exactly E-R and including the entire K_i for each original port in E. Because every egg meets the exterior A=G-B, any egg entering R contains a port. All exterior components needing connections through R use ports in E, and the included territories are connected and pairwise adjacent, so the projection is connected. It meets K iff the original meets R. Map any proposed hitting vertex in K_i to its corresponding old port, and exterior vertices to themselves. Thus any hitter of the projected family maps to a hitter of the original family of no greater size; hitting number remains >=5.

Suppose a cut of the replacement graph of capacity <=4 separates two whole projected eggs. Both meet A (which has not changed), so the A-internal crossing cost is at least two by global 3EC of the original graph and its three attachments. The internal K crossing cost is thus at most two. If both separated eggs touch K, they contain whole different territories, contradicting the preceding capacity-three bound.

If one separated egg touches K, choose its color, so there is a whole territory of that color. No territory can be wholly opposite, since the internal K cost is at most two. If neither separated egg touches K, at least one territory is uniform (four split territories would already cost four), and all uniform territories have the same color; choose that color. Now round ALL original R to the chosen color, leaving the cut of its exterior unchanged. Each attachment that newly crosses has its port in an opposite-colored portion of a split territory. Distinct attachments have distinct port territories, so charge one internal crossing per such newly crossing attachment. The removed internal K crossings pay all new attachment crossings. The rounded original cut has capacity no larger than the alleged cheap cut and separates the corresponding original eggs (all R-touching eggs among the separated pair have chosen color). This contradicts original order five.

Thus K preserves order five, so minimality forces |R|<=24. QED.

The rooted K4 hypothesis is sufficient, not claimed necessary; no unproved assertion about existence of rooted K4 minors in arbitrary four-port beads is used. It is stronger than merely having an unrooted K4 minor.

## 5. Residual and review

The remaining ordinary-bead order problem is confined to boundedly many changing beads per far branch, with disjoint left/right port groups, actual longitudinal min-three cuts, and (if four distinct ports) no rooted K4 on those ports. Every such bead has a bounded marked hitting skeleton and bounded exceptional edges, with all other nonskeleton occurrences on three acyclic longitudinal flow paths. A uniform length/order bound for this three-flow residual is not asserted. In particular the exterior of such a bead can have only one guaranteed left-right return channel (the single far-arm attachment), so the two-return ordered-label deletion proof for global connectivity four cannot be imported. Central pieces, branch count and global-connectivity-two torsos also remain. No original solution count increment.
