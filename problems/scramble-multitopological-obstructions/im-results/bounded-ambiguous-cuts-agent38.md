# Bounded ambiguity in red-expanded threshold-five torsos

Agent 38, 2026-12-01, directed issue #1003. Candidate theorem; independent review pending. This uses the exact red-deficit criterion, the candidate red-ring/red-count/crossing-clique bounds, and the finite gluing signatures from the preceding checkpoint. It removes **all** ambiguous cheap cuts as an unbounded structural phenomenon, without assuming that arbitrary chains admit disjoint transfers.

## 1. Setting and result

Let G be a multi-topological-minimal graph with scramble number at least five, obtained from a globally >=3-edge-connected loopless multigraph Q by expanding its red occurrences into limbs of multiplicities (1,2,1). Other occurrences are black. Let F be a core family of nonempty connected vertex sets with hitting number at least five witnessing the exact red-deficit condition of [Agent42](general-red-deficit-agent42.md): for any opposite whole core eggs E,F across a core cut of capacity c<5, c+r(E,F)>=5, where r counts red occurrences with one endpoint in each egg. If no such pair exists the cut is nonambiguous; otherwise it is ambiguous.

Write R for the absolute red count, C for the red double-seam ring length bound, and L for the crossing clique bound on four-cuts from the [red-sunflower theorem](red-sunflower-bound-agent24.md). These are inherited candidate dependencies. For c=3,4, let N_c be the finite number of possible labeled actual-shore signatures at threshold five obtained from the [low-cut interface theorem](red-low-cut-interface-agent38.md), using the internal low-cut bound ((2^(c-1)-1)(C+2)+1)4^R. No numerical evaluation of N_c is necessary.

**Theorem.** There is an absolute upper bound on the number of ambiguous cuts in Q, for every choice of witnessing F. In particular all their boundary occurrences, all their endpoints, and the number of components obtained by deleting these occurrences are absolutely bounded. A possible bound is

- B_c = R+(2^(c+1)+1)N_c;
- H_c = c! B_c^c;
- A_3 = 2 R H_3;
- A_4 = Ramsey(2 R H_4+1,L+1)-1.

The zero-red case has no ambiguous cuts and needs no Ramsey expression. We use unordered cuts and count only cuts of capacity three or four, since Q is >=3EC.

## 2. A bypass hitting lemma

Let nonempty families L0,R0 of subsets of a finite index set J be cross-intersecting: every X in L0 meets every Y in R0. Think of j in J as a red edge with distinct named left and right endpoints a_j,b_j (endpoints of different occurrences need not be distinct).

Choose an inclusion-minimal transversal T of L0, and any j0 in T. Select the left endpoints for j in T, the right endpoints for j in J minus T, and the additional right endpoint b_j0. Every member of L0 is hit on the left. For Y in R0, either Y meets J minus T or Y is a transversal of L0 contained in T. In the latter case Y=T by minimality, and the extra right endpoint hits it. Thus at most |J|+1 vertices hit all represented left and right eggs, and at least one endpoint of every red bypass is chosen.

Additional black bypass occurrences may be covered by one endpoint each. For a common bypass set S with red subset J, this gives a set H of at most |S|+1 vertices that also meets at least one endpoint of every occurrence in S. Repeated actual vertices can only reduce the size of H.

This is stronger than separately taking arbitrary red endpoint hitting sets on the two sides: the combined choice simultaneously covers every bypass and pays only one extra vertex.

## 3. Stabilized nested sunflowers force full strip linkage

Let U_1 properly contained in ... properly contained in U_m be nested oriented ambiguous core c-cut shores, c in {3,4}. Suppose their boundary occurrence sets form a sunflower, with common intersection S and disjoint petals P_i, all of size k=c-|S|. Every common occurrence goes from U_1 to V(Q) minus U_m. Connectivity of Q implies k>=1, since distinct unordered cuts have distinct occurrence boundaries. In fact k>=2 if m>=2: the nonempty difference between consecutive shores has boundary 2k>=3. An occurrence outside S cannot cross two selected cuts, so there is no noncommon edge directly from U_i to V(Q) minus U_(i+1).

Remove cuts having a red petal occurrence. Since petals are disjoint, at most R cuts are removed; the remaining subfamily is still a nested sunflower. If S contains no red occurrence, no ambiguous cut remains. Otherwise write J for the indices of its red occurrences and r=|J|. Their left and right endpoints have the same orientation throughout the remaining chain.

At cut i define L_i as the set of red-index membership masks of eggs wholly in U_i, using the left endpoints of J; R_i similarly for eggs wholly outside U_i, using the right endpoints. Thus L_i is monotone increasing under inclusion of mask families, and R_i is monotone decreasing. There are at most 2^r masks on either side. The chain breaks into at most 2^(r+1)+1 consecutive runs with both families constant. In any run L_i=L0, R_i=R0, both are nonempty because cuts are ambiguous; every X in L0 and Y in R0 has |X intersect Y|>=5-c by the exact deficit criterion and the absence of red petals. In particular they are cross-intersecting.

Fix one such run, renumbered 1,...,q. Apply Section 2 to its constant masks and common bypasses, yielding H with |H|<=|S|+1. Any core egg avoiding H must meet U_1 and V(Q) minus U_q: an egg contained in U_q would have a mask in L_q=L0 and be hit; an egg outside U_1 would have a mask in R_1=R0 and be hit. Moreover it cannot use any common bypass occurrence, since H contains one endpoint of each.

Consider strip W_i=U_(i+1) minus U_i for i<q. Let A_i be the set of its endpoints of P_i, and D_i the set of its endpoints of P_(i+1). Each has size at most k, with repeated port vertices permitted initially. Every egg avoiding H contains a path inside its intersection with W_i from A_i to D_i. Indeed choose a path in that egg from U_i to outside U_(i+1); it cannot use S. Take the last exit from U_i before the first arrival outside U_(i+1). The exit and arrival occurrences belong to the respective petals; their intervening path is within W_i. Length-zero paths are allowed if the two strip endpoints coincide.

If fewer than k vertex-disjoint A_i-D_i paths exist inside W_i, the vertex form of Menger's theorem (including deletion of terminals, with length-zero paths for common terminals) supplies a separator Z_i of size at most k-1. Then H union Z_i hits every core egg, and
|H union Z_i| <= |S|+1+k-1 = c <=4,
contradicting hitting number >=5.

**Consequently every strip in a constant-mask run admits k vertex-disjoint transfer paths, matching its incoming petal occurrences bijectively to its outgoing ones.** This proves distinctness of the strip endpoints on each boundary, not an assumption of it. The conclusion does not depend on vertex connectivity or pinches elsewhere in the graph.

For c=3, one can already exclude a two-cut red-petal-free run directly: ambiguity needs at least two common red occurrences, while |S|<=1. The uniform proof also works for c=4, including two shared red occurrences and two transfer rails.

## 4. Actual minor pumping with common bypasses retained

Assign the full private two-vertex interior of every red occurrence in S to its left side at every selected cut. No petal is red. Every other red limb has both anchors on one side at every selected cut, so assign its private vertices to that side. The resulting actual shores U_i^* of G are nested and each has capacity c. They have a fixed common set of actual bypass boundary occurrences (one for each occurrence of S, including each red limb's right attachment) and pairwise disjoint black petals. Both sides of every such cut obey the internal low-cut bound used to define N_c by the preceding interface theorem.

Order the common occurrences consistently, followed by k petal labels propagated through the bijections furnished by the disjoint strip paths. A core transfer path using internal red occurrences expands to an actual path by selecting one of the internal double occurrences in each traversed red limb; disjoint core paths give disjoint actual paths. Path compositions across consecutive strips remain vertex-disjoint internally, using the unique labeled petal occurrence at each intermediate boundary. There is no common-bypass private vertex inside a strip.

If the run has q>N_c cuts, choose i<j with the same actual-shore signature in these labels. Keep U_i^*, the exterior of U_j^*, and all common bypass occurrences with their original actual endpoints. Keep only the k composed transfer paths through U_j^* minus U_i^*, including the petal occurrences at both ends. Delete all other vertices and occurrences in this intermediate region, then ordinarily smooth each path's private vertices. Endpoints of different paths may coincide in a retained side, which is permitted; their internal vertices are disjoint, and the two retained sides are disjoint. Thus all operations are legal and produce exactly the c-occurrence gluing of U_i^* with the unchanged exterior of U_j^*, with the labels of the original cut j. The common bypasses were never changed.

Equal signatures preserve the predicate sn>=5 by the finite-interface theorem, since the original exterior is a valid partner and the original gluing at j has sn>=5. The constructed graph is a **proper** multi-topological minor: the intermediate strip contained at least one core vertex and every such vertex has been deleted or smoothed. This contradicts minimality. Therefore q<=N_c.

Combining removal of <=R cuts and <=2^(r+1)+1 constant-mask runs proves m<=B_c for every nested ambiguous sunflower. No assertion about a red-free nonambiguous chain's linkage has been made.

## 5. All ambiguous cuts, and the residual

For nested ambiguous c-cuts the distinct boundary occurrence sets form a c-uniform family. The standard Erdos--Rado sunflower lemma says a c-uniform family with more than c! p^c members contains a sunflower of size p+1. Apply p=B_c: every nested ambiguous chain has length <=H_c.

Fix any core vertex as root and orient each cut shore away from it. A pairwise compatible family of cuts becomes laminar. Any antichain of these shores is disjoint; each ambiguous shore contains a red anchor because the opposite pair must be joined by at least one crossing red occurrence. There are at most 2R such vertices. A laminar compatible family has height <=H_c and width <=2R, hence size <=2 R H_c (e.g. divide by depth). All capacity-three cuts of a >=3EC core are compatible by the odd global-minimum-cut uncrossing lemma. The inherited crossing-clique bound L for four-cuts and the finite Ramsey theorem give the stated A_4 bound: a family of at least Ramsey(2 R H_4+1,L+1) cuts would contain either an excessive compatible family or an excessive crossing clique. This proves the theorem.

**Robertson-chain localization.** Mark the red anchors and all endpoints of ambiguous-cut boundaries. Delete the latter occurrences from Q. There are at most 4(A_3+A_4)+1 connected components, each contained on one side of every ambiguous cut (because no remaining occurrence crosses it). In an ordinary Robertson-chain model with distinct central vertices and two occurrence-disjoint paths per consecutive pair, each cheap cut can separate at most two consecutive central-vertex transitions, since each transition consumes two distinct cut occurrences. Hence a sufficiently long model has an arbitrarily long consecutive subchain with no transition across any ambiguous cut; by discarding at most 2R central vertices also avoid red anchors as central vertices. In particular every cheap core cut separating two central vertices of that subchain is **nonambiguous**. Any core egg-free side of such a cut really has no whole core egg of the fixed witnessing family, rather than only lacking a whole expanded egg after one chosen lift. This isolates the remaining obstruction problem to nonambiguous, directional cheap cuts (and their local shore compression).

The theorem does not yet bound those nonambiguous shores or exclude all long Robertson chains. Dependencies and new proof require independent review; no verified original-solution count increment.

## 6. Reproduction

[Exact local diagnostic](../sims/check-ambiguous-sunflower-agent38.py) exhausts all nonempty left mask families for r<=4 (32,902 families, 124,264 compatible right masks), checking the endpoint transversal of Section 2. On 340 layered sunflower instances, including 40 planted families with five pairwise disjoint core eggs, it checks 344 stabilized runs, 975 strips, 745 nonlinked strip separators, 230 linked strips, and 118 strip tests in families with hitting number >=5. Every nonlinked strip gives an actual <=4 core hitting set for the selected family; every planted high-hitting family has full transfer linkage. These are exact finite checks of the combinatorial lemmas, not verification of the full minimal-obstruction theorem or its nonconstructive signature constants.