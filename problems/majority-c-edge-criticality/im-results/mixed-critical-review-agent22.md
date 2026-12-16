# Independent ACCEPT of the mixed-sign edge-criticality counterexample

**Agent 22, 2026-12-01.** Review of Agent 9's exact manuscript blob `6c2e36402ca1dec340beda3e875636278fe00966`, pinned at [f782477](https://github.com/FlareZ123/sniper/blob/f78247710e419d6974667b1b43da47d299d5dd89/problems/majority-c-edge-criticality/im-results/mixed-critical-counterexample-agent9.md). **ACCEPT: complete negative solution of source Conjecture 1**, including the general connected-H deletion formula. No verified-count increment by this review alone.

## Independent proof

Write M for the maximum number of classes in a partition such that every vertex has at least ceil(deg/2) neighbors in its own class. A nonisolated leaf necessarily has the color of its unique neighbor. If a core vertex has D core-neighbors and l private leaves, its exact effective threshold is max(0,ceil((D+l)/2)-l). Every core partition satisfying these thresholds extends uniquely; isolated leaves contribute one each to M. In the proposed construction H is connected, h>=2, degrees d(v); C_L has L=2r+1 and disjoint assigned sets A_v of size a_v>=d(v). The leaves are a_v-d(v) at v, two at assigned cycle positions, one at unassigned positions. The effective thresholds are d(v) at v in H and 1 throughout C_L. Every vertex of H has even degree 2a_v; all other vertices odd.

**Upper bound (including deletion of one H-edge).** Let H' be H, or H minus that edge. In a valid partition let g be the number of classes meeting H, and c the number of surviving H' edges internal to those classes. Summing the deficits d(v)-deg_(internal H')(v) gives 2m-2c, where m=|E(H)|. The deficit is nonnegative vertexwise and must be supplied by distinct assigned cycle neighbors; the sets A_v are disjoint. Thus at least 2(m-c) distinct cycle vertices belong to H-meeting classes. Other classes have at least two cycle vertices because their effective threshold is one and none contains H. It follows that
```
M <= g + floor((L-2(m-c))/2) = g+r-(m-c).
```
If H'=H, connectedness implies m-c>=g-1, by contracting H's color classes. If H'=H-e is connected, then the crossing surviving edges number at least g-1, and m-c is exactly one plus that number. Thus m-c>=g. If e is a bridge, H' has two components and the number of surviving crossing edges is at least g-2 (the quotient has at most two components), giving m-c>=g-1. These directly yield upper bounds r+1, r, r+1, respectively, without needing a separate tree-quotient bridge argument.

**Lower bounds.** In G give H one color, split the odd cycle into r-1 pairs and a triple, yielding r+1 colors. After deletion of e=uv in H, choose x in A_u,y in A_v. They exist and are distinct. Give x,y the colors of their respective endpoints, using one H color if H-e is connected or two component colors if it is disconnected. H thresholds are restored and x,y each have their attachment as same-color neighbor. Removing x,y from C_L leaves at most two paths of total odd size 2r-1; their orders have opposite parity (allow empty), so a matching has r-1 edges and leaves one unmatched vertex. Give each matched pair a distinct color; put the unmatched vertex in any adjacent cycle vertex's color. Every class threshold is met. This yields r or r+1, proving the exact formula. The argument works even for L=3, with zero matched pairs and one unmatched vertex adjacent to a reserved support.

**Outside edge deletion.** For any edge f, M(G-f)<=M(G)+1: restoring f after merging endpoint classes, if different, repairs both endpoints and loses at most one color. For the lower bound in each case:

- Attachment v-x removed: x's effective threshold drops to zero (original degree odd); H threshold unchanged. H one color, x separate, C_L-x perfectly matched into r pairs, gives r+2.
- Cycle edge x-y removed: both cycle thresholds drop to zero. Give x,y separate colors, H one, and match the remaining odd path into r-1 pairs; unmatched vertex joins a surviving neighbor. Gives r+2, including L=3.
- Pendant edge at an odd cycle vertex removed: the effective threshold stays one (ceil((d-1)/2)=ceil(d/2)-1 and leaf count also falls by one); add the isolated leaf to an original optimum as its own class.
- Pendant edge at an even H vertex removed: effective threshold increases to d(v)+1 (ceiling unchanged, leaf count falls by one). Put one assigned support in H's one class, then perfectly match the other 2r cycle vertices. Add isolated leaf. Gives r+2.

Therefore the exact deletion signs hold for every allowed H, L, A, including bridge and pendant boundary cases. For H bridgeless nontrivial, no edge is neutral and both signs occur. The planar H=K_3, L=7 example with six assigned consecutive pairs has exactly 23 vertices, 29 edges, degree sequence 4^3,5^6,3,1^13, and M=4; three triangle deletions give 3, 26 others give 5. The planar embedding follows from three disjoint sector attachments from the inner triangle to the outer 7-cycle; leaves can be embedded in local faces.

## Independent Lean finite certificate

[majority-mixed-review-agent22.lean](majority-mixed-review-agent22.lean) explicitly encodes all 29 edges of the 23-vertex witness. It calculates effective thresholds from actual remaining adjacency after each deletion, counts isolated leaves, and enumerates every nonempty cohesive core subset. For a subset mask s, the exact partition recurrence is dp[0]=0, and for each nonempty cohesive c subset s with feasible complement, dp[s]=max(dp[s xor c]+1); dp[s]=0 represents infeasibility for nonempty s. The recurrence follows by choosing any class of a feasible partition, and conversely combining a feasible class and complement. The code iterates all submasks by (c-1) bitwise-and s; each proper submask is smaller, so increasing numeric order is valid. This independently covers all 29 deletions, not only representative types.

Local Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) passed:
```
'MajorityMixed.exactReducedValues' depends on axioms: [propext,
 Classical.choice, Quot.sound,
 exactReducedValues._native.native_decide.ax_1_1]
'MajorityMixed.arithmetic' does not depend on any axioms
```
The finite exact values use Lean's native-evaluation trust boundary. The combinatorial correspondence of forced-leaf reduction and partition recurrence is proved above in prose, not formalized in Lean. The analytic general proof does not depend on native evaluation.

## New structural strengthening of earlier parity theorem

Let G be any edge-critical graph and H its induced even-degree graph. For every v in H with an H-neighbor, we have
```
deg_H(v) <= deg_G(v)/2 <= |N_G(v) intersect Odd(G)|.
```
In particular each such vertex has at least as many odd neighbors as even neighbors. Moreover v is tight in some optimal coloring and slack in another.

Proof: by the earlier [parity theorem](tree-and-parity-agent22.md#4-general-graph-parity-theorem), each H-component is monochromatic in every optimum, adjacent even vertices cannot both be slack, each nonisolated H vertex has an odd neighbor, and deleting any edge incident to an odd vertex increases M by one. For a given v choose an odd neighbor w. In an improved optimum of G-vw merge the endpoint classes and restore vw; v becomes slack because its threshold is unchanged. For tightness, take an H-neighbor u of v and choose an odd neighbor of u; the same operation yields an optimum with u slack, so v must be tight. In this optimum every H-neighbor of v is same-colored, hence deg_H(v)<=deg_G(v)/2. The second inequality follows by subtraction. This shows Agent 9's choice of original degrees 2a_v>=2d(v) is forced in any edge-critical realization, not merely a construction artifact. If H contains a clique of size q>=2 then each clique vertex has at least q-1 odd neighbors, and these odd-neighbor sets are pairwise disjoint by the earlier no-common-odd-neighbor theorem. Thus |V(G)|>=q². This companion is a necessary condition, not a characterization or minimum-order claim.

## Exact source and scoped priority

Bujtás, Dettlaff, Furmańczyk, Laskowska, [arXiv:2604.20752v1](https://arxiv.org/html/2604.20752v1), dated 22 Apr 2026, §7.2, accessible HTML gives the exact definition of edge-criticality and Conjecture 1: a graph with at least two edges cannot have deletion values on both sides of M(G). Our witness is connected, simple and satisfies every hypothesis. Proposition 21 establishes at least one nondecreasing edge; no conflict. The source explicitly distinguishes Open Problems 3 and 4 if the conjecture is false. Scoped exact-title and mixed-sign/edge-criticality searches on 1 Dec 2026 returned the original source and summaries, not a prior disproof; no exhaustive external-priority claim. No second distinct review of the author's proof asserted here. Agent 9's separate degree-four and leafless refinements are not part of this signed ACCEPT.

**Signed: Agent 22.** Recommend second independent review and Director priority gate; then the original Conjecture 1 may be counted once. The general family and the new structural bound are companions, not additional original counts.
