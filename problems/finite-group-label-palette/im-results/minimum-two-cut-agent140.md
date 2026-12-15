# Even normalized palette: every nontrivial minimum two-edge shore is repairable

**Status:** new all-order analytic author theorem; independent graph-proof review pending. This is a partial structural advance toward P3.3, not an original-problem-count increment. It complements A85's [normalized high-connectivity and mixed-cut theorem](normalized-high-cut-agent85.md), using A21's [exact signed pinned-factor criterion](pinned-factor-elimination-agent21.md) but neither the finite exterior S/P certificate nor a bound on the size of the shore.

## 1. Statement

Use the A148 normalized signed-pair model. The simple bipartite genuine graph J is connected; the indexed physical loopless multigraph Q comprises its sign-zero genuine edges and a signed passive matching. All physical degrees are even, n=|V(Q)| is even, and each vertex has a private loop contribution L=2N if F=0 or either 1,3 if F=1 (the mixed case has N=F=1). Let C be the genuine bipartition bit sum, S the sum of passive signs, and E the physical edge count. Assume

    C+S+sum N = 0,   E+C+S+sum F = 1 (mod 2).

A labeling chooses one bit at each incidence, with XOR across a physical pair equal to its sign. The target residue is R_v=d_v/2+r_v+L_v mod 4, where r_v is the sum of the incident physical bits. All genuine edges must have distinct endpoint residues.

**Theorem.** Suppose A is a proper nonempty vertex set with physical boundary of exactly two indexed edges, inclusion-minimal among nonempty sets with boundary two. Suppose |A|>1 and the two boundary incidences in A meet distinct vertices a,b. Then the instance is solvable. Both boundary edges may be genuine, or one may be passive. There is no assumption on |A| parity, on the connectivity of J[A], on the degrees of the exterior vertices, or on its response beyond parity completion. In fact the proof uses only the second displayed compatibility equation.

In particular a minimum even normalized failure, using the author-level A133 biconnected reduction and A85 mixed-cut exclusion, cannot have such a shore. In a biconnected even normalized instance without physical degree-two vertices, this yields a complete theorem: either edge-connectivity is at least four (A85), or a minimum two-cut shore is nontrivial and has distinct ports (biconnectivity). The remaining degree-two-vertex / subdivided-core case is NOT resolved by this statement.

## 2. Closing a shore without losing its exterior comparisons

Q is connected and Eulerian, so every nonempty proper cut has positive even size. Inclusion-minimality of A implies every proper nonempty subset of A has full boundary at least four. A and its complement B are connected in Q: if either induced subgraph had two or more components, each would need at least two crossing edges, contradicting the total of two.

Delete B, replace the two cut incidences at a,b by one signed virtual pair between a,b. Call the resulting loopless signed multigraph H. Its physical degrees are exactly the original degrees on A. Every cut of H has size >=4: if the cut splits a,b, the extra pair replaces the one external incidence; if it does not, the side with neither port has its original full boundary. In particular every d_v on A is >=4. The graph of genuine edges in H is J[A]; the new pair is passive even if its endpoints happen to have a genuine comparison.

Fix original bipartition bits c. Pick a **nonport** center v. For phase eta in {0,1}, prescribe target residue low c_w+eta at all vertices except v, where it is reversed. The unique potentially defective genuine comparisons are the internal star at v; all cut edges automatically have proper lows. These low targets require original physical red-count parity

    p_w = c_w+eta+[w=v]+d_w/2+F_w  (mod 2).

Summing gives sum p=S by the second compatibility equation, since n is even. For any phase eta, connected B admits the prescribed parity with ANY two exterior incidence bits whose XOR equals sum_{w in B} p_w + S_B, by signed spanning-tree completion. If a crossing is negative, transfer its sign to the corresponding incidence in A. Thus the needed XOR on the two A-port bits is

    sigma(eta)=sum_{w in B} p_w + S_B + S_cross (mod 2).

Use this sign on the virtual pair. The resulting red parity requirement on H is compatible: sum_{w in A} p_w=S_A+sigma(eta). Every H assignment with these parities lifts to B independently. We may freely choose eta so that the common prescribed low on the center and all its genuine neighbors is either zero or one; the corresponding virtual sign may change. The estimates below work for either sign of this extra pair. This avoids any assumption that the first compatibility equation holds on the closed shore.

## 3. Pinned-star setup and deficit bounds

Write g_w=deg_{J[A]}(w). A nonport has at most one passive incidence, so g_w>=3. Each port has one external incidence and at most one original passive incidence, hence g_a,g_b>=2. There is a nonport: two distinct ports alone would each have at most two physical internal pairs and one crossing, contradicting even degree >=4. Choose v of minimum genuine degree h among nonports. If possible choose such v adjacent to at most one port. Otherwise both ports are genuine neighbors of v, hence share one genuine bipartition color. Every other neighbor of v is a nonport on that same color and cannot be adjacent to either port. By the choice rule, all those other neighbors have degree at least h+1.

Pin P={v} union N_{J[A]}(v). Its genuine graph is an induced star. It is not all of A: every leaf has at least two genuine neighbors, and no genuine edge joins two leaves. For an exact spin s_w=2r_w-d_w, the residue is

    R_w = d_w+s_w/2+L_w mod 4.

For rigid pins (F=0) write B_w=d_w/2+N_w mod2; then R_w=2B_w+s_w/2. For flexible pins F=1 a choice of positive loop high can realize either high for any allowed spin of the required low.

Use A21's signed pinned-factor theorem on H, with only P pinned and all other vertices given their red-count parities. For disjoint pin subsets U,V, put Z=U union V. The deficit is

    D=delta_H(Z)-2q+2b+sum_U s_w-sum_V s_w.

Here q counts obstructed complement components, at most their number, and b counts positive internal pairs on the same side or negative internal pairs on opposite sides. Every D is divisible by four; for nonempty Z it suffices to show D>=-2. Every complement component has boundary >=4, hence

    delta_H(Z)-2q >= delta_H(Z)-2 floor(delta_H(Z)/4) >= delta_H(Z)/2 >= 2.

Let M=sum_{Z}|s_w| and write the spin term plus 2b as -M+epsilon, epsilon>=0. A genuine edge between two nonzero same-sign pins pays at least 2: either both are on their adverse sides, in which case that positive edge contributes 2, or a pin is moved and the loss from its adverse spin contribution is at least 2|s_w|. For our even spins, two distinct such edges pay at least 4 jointly (any move costs >=4; with no moves both penalties count). Other passive and genuine edge penalties are nonnegative.

If all pins are rigid and have the same B, choose common low zero, center spin +4, all leaves zero. All star comparisons are then proper; any nonempty deficit is at least 2-4=-2. Thus assume some pin is flexible or some genuine leaf has B different from the rigid center.

In the common-low-one sector, rigid pins use +/-2 to attain a chosen high at the center and the opposite high at each leaf; flexible pins use 0 and set their loop high. If a rigid center and a rigid leaf have different B, their spins have the same sign, so their internal comparison gives epsilon>=2 when both are included. A flexible pin lowers M by two. In particular the full star gets a gain at least 4 in the following bounds on 2D (relative to all spins having magnitude two): either 4 from a flexible pin or 2epsilon>=4 from a mixed-B edge.

Write t for the number of included leaves, p for the number of included ports (0<=p<=min(2,t)), r for the number of flexible included pins. A virtual pair crosses Z whenever p=1. Counting genuine cut edges and then the extra virtual contribution gives

    2D >= (h-4)t-(h-2)p+[p=1]+4r+2epsilon                  (v not in Z)
    2D >= h-4+(h-6)t-(h-2)p+[p=1]+4r+2epsilon              (v in Z).

The first bound uses no genuine edges among leaves; the second subtracts twice the t internal star edges. If v is a center necessarily seeing both ports by the choice rule, replace the two bounds by adding (t-p), from the strictly higher degree of each included nonport leaf.

## 4. All high degrees and all one-port stars

Leaves-only: for h>=4, use t>=p to bound the unboosted expression by -2p>=-4. For h=3, t<=3,p<=2, it is at least -5. Thus all these deficits exceed -4 after division by two.

For center-containing subsets with h>=6, t>=p gives

    h-4+(h-6)t-(h-2)p >= h-4-4p >= -6.

For h=3,4,5 if p<=1, the unboosted lower bounds simplify respectively to

    -1-3t,  -2t-p,  1-t-2p.

For h=3, t<=2 gives at least -7; for t=3 the full-star gain of four gives at least -6. For h=4, t<=3 gives at least -7; t=4 with the full-star gain gives at least -5. For h=5 even t=5 gives at least -6. These bounds are all strictly greater than -8, so the four-divisibility of D proves nonnegativity. This covers any chosen minimum center that sees at most one port.

If the choice rule forces a two-port center with h=5, the improved bound adds t-p, giving 1-4p+[p=1]>=-7. Thus only h=3 and h=4 two-port centers require a different sector.

## 5. Degree three: switch sectors if the two-port triple is tight

Let the other genuine neighbor be w, of genuine degree >=4. In common-low-one, all center-containing subsets with p<=1 are already safe. When p=2,t=3, the improved bound is -11 plus the full-star gain of at least four, hence safe. The only possible negative deficit lies on Z_0={v,a,b}. If delta_H(Z_0)>=6, then delta-2q>=4 and M<=6, so D>=-2. If any included pin is flexible or a center-port edge is mixed B, we get the same conclusion from slack >=2 and the gain >=2 in D. Thus a possible failure requires v,a,b to be rigid with a common B (and delta=4).

Now take common low zero. Give v spin +4 and the two ports spin 0. If w is flexible give it spin +2 and choose its loop high; if w is rigid with different B give it spin +4. (If w is rigid with the same B we are in the already-solved uniform case.) These pins realize the required equal low and opposite center/leaf highs. All subsets containing at most one nonzero pin have D>=-2. For a subset containing v,w, their positive edge pays >=2. If w is flexible, total M=6, so even slack 2 suffices. If w is mixed rigid, M=8 and slack >=4 suffices.

In this latter case every subset containing v,w has physical boundary at least six. For Z={v,w}, d_v,d_w>=4 and there are at most two physical pairs between them. If d_w=4, its genuine degree >=4 uses all incidences and there is no passive copy, so delta>=6; if d_w>=6, even two pairs give delta>=6. Adding exactly one of a,b gives genuine cut at least 5, plus the crossing virtual pair. Adding both gives genuine cut at least 5, and the physical cut is even. Thus the required slack bound holds throughout. This proves the degree-three case.

## 6. Degree four: two higher-degree leaves

Now the other genuine neighbors w_1,w_2 have genuine degree >=5 and hence physical degree >=6. Again p<=1 is safe. For p=2,t=4, the improved bound is -10 plus the full-star gain of at least four, hence safe. For p=2,t=2, a possible bad deficit requires the triple v,a,b rigid with common B, by the degree-three triple estimate. For p=2,t=3, the genuine cut bound is seven, so the even physical cut is at least eight and delta-2q>=4; M<=8. A flexible included pin or a mixed-B center-leaf edge gives the additional gain >=2, hence a possible failure likewise forces v,a,b to be rigid with common B.

Choose common low zero, v spin +4, a,b spin 0. For each of w_1,w_2 choose spin 0 if rigid equal-B, +4 if rigid mixed-B, and +2 if flexible (choose its loop high). All required comparisons hold. For a subset with at most one nonzero pin, slack >=2 suffices. If it contains two nonzero higher-degree leaves but not v, its genuine cut is at least ten, since the leaves have no genuine internal edges. Slack >=6 and M<=8 suffice.

If it contains v and exactly one nonzero higher-degree leaf, its physical cut is at least eight: for v plus one such leaf, genuine cut is at least 7, adding a,b leaves this lower bound unchanged, and the physical cut is even; adding the other zero-spin nonport leaf can only increase the stated genuine degree lower bound. Their positive edge pays >=2, so D>=4-8+2=-2. If it contains v and both nonzero higher-degree leaves, its genuine cut is at least ten, even after including both ports; slack >=6, M<=12, and the two positive edges jointly pay >=4. Hence D>=6-12+4=-2. All deficits pass.

The chosen sector has compatible parity on H by Section 2; exact pinned-factor feasibility supplies its physical bits, flexible loops select the specified high, and parity completion on B lifts every virtual pair bit. Thus all original genuine comparisons are proper. QED.

## 7. Scope and remaining structural work

This proof makes the minimum-degree choice inside a genuine shore, not a global singleton-flip assertion. A148's unbounded flip-distance family is compatible with it: that family can have only singleton minimum shores or other obstructions to this hypothesis. The theorem covers all nontrivial inclusion-minimal 2-edge shores, both shore-size parities, and both possible crossing type combinations in the even ambient model. It excludes all minimum even failures with physical minimum degree >=4, conditional on the cited A133/A85 reductions. It does not show that a graph containing a degree-two vertex has a nontrivial minimal shore, nor that arbitrary subdivision preserves the needed closure. The surviving even gate is the degree-two-chain/quotient case; odd ambient bridges and two-genuine bonds are separate.

The [Lean arithmetic file](../sims/MinimumTwoCut140.lean) kernel-checks 22 local/unbounded inequalities and residue identities using Lean 4.36.0-rc2 with --trust=0, --error=hasSorry and warnings-as-errors. The structural proof and A21 criterion application are in the manuscript, not kernel-formalized.

A [local exhaustive diagnostic](../sims/check_minimum_two_cut_agent140.py) of the two remaining small star degrees was used to find the sector switch: 18,144 degree-three and 73,872 degree-four minimal local profiles after the higher-leaf-degree choice, including all internal passive matchings/signs, virtual-sign phase relationships, and rigid/flexible loop types; the signed deficit lower-bound test accepts every profile. This is redundant to Sections 5–6, which are analytic. It is not a census of whole instances or an independent review.

Dependencies pinned at this checkpoint: A21 signed pinned-factor proof blob 35b26f836e998216d456199eab19c58aac4a966f; A85 normalized high-cut theorem ee7c2e39ca7d8131fa9943e653be6810c8272987; A133 local relay descent 586e23e676efd36a5d78b9ebce42a86d5d59d76b. No original solution count or novelty claim.
