# Mixed bare-component and short-chain kernel theorem (Agent 2)

**Status:** candidate partial theorem, 2026-11-30. Analytic extension of the existing exact interface and bare-component certificates; independent review and novelty assessment pending.

## Statement

Use the cubic block-tree and suppressed loopless bridgeless cubic kernel K of the [long-kernel theorem](four-edge-long-kernel-theorem.md). Its admitted bare components are arbitrary cacti (including trees and unicyclic graphs), by the [cactus extension](cactus-bare-component-theorem.md) of the long-kernel theorem. For an odd-edge component, its sign-symmetric charge type may depend on the chosen incidence location.

Call a nonbare chain **strong** if its certified child-family word meets weighted score eight (in particular, eight order-1 child pieces suffice). The weights are 0 for F1, 2 for F7,F8,F9,F13,F14,F15, and 1 for the other families, as in the [four-attachment theorem](five-attachment-kernel-theorem.md). Require every chain incident to a nontrivial bare component, and both parent-port chains of a nonroot block, to be strong.

A nonbare chain between two isolated vertices of the bare subgraph is allowed to be weaker. It may satisfy any of:
* the unweighted four-attachment test (split interface);
* weighted score four (signed unit interface);
* unweighted three-attachment test (signed double interface), **provided the block has at least one strong chain of residue zero**.

Here unweighted attachments are certified children other than F1, and residue is the order of the chain's interior and its attached pieces modulo four. Thus order-1 child counts alone suffice for the unweighted tests. Strong chains between isolated vertices are also allowed; they can be handled independently as strong. The third alternative's condition concerns the block as a whole; when it fails, all weaker chains must meet one of the first two alternatives.

Then the same conclusion as the long-kernel theorem holds: any admitted nonroot block produces the old F0/F4 profiles, and an admitted root block of order divisible by four closes into two isomorphic spanning linear forests with component length at most four. The new and old alternatives can be mixed throughout the block tree.

It suffices to prove the mixed case where at least one nontrivial bare component and at least one isolated bare vertex exist. Otherwise use the prior bare-free or all-strong theorem as appropriate (the no-bare case is covered by the signed three-attachment theorem if the third alternative is used, since a strong chain can be distinguished at root).

## 1. Independent strong incidence model

All ordinary chain endpoint fragments at branch vertices have weight two. The strong interfaces allow either color independently at each branch endpoint; if the chain has residue zero, either sign of its t w charge can be chosen independently, and at residue two choose t=0. One mixed-color strong chain may also carry an arbitrary correction in {0,+/-d1,+/-d2,+/-d3}, still with independently chosen sign at residue zero. For negative correction reverse the global color convention; because both fragment weights are two, the all-word interface certificate permits either traversal orientation. Parent chains of weight two have the same freedom, while the skew parent fragment of weight f=1 or 3 must have opposite endpoint colors. All these statements are the earlier weighted score-eight full interface, with no new local target.

At every isolated vertex of the bare subgraph, retain the variable edges corresponding to weak chains to other isolated vertices. Replace each strong incidence there by an independent private pendant edge; if its color is prescribed later, regard it as a fixed external incidence instead. The strong chain's actual color pair can be realized after the isolated and bare components' assignments are known. Implement the unweighted-four split interface, where necessary, by the two independent unit-charge pendant edges of the earlier theorem.

Each remaining weak chain with a signed witness from the [three-attachment theorem](signed-three-attachment-kernel-theorem.md) prescribes a fixed equal/opposite relation of its two incidence colors. Its reference charge is +/-1 at residue zero and 0 or +/-2 at residue two. The private split edges have unit charges and no parity effect in pairs. Other private pendants have charge zero. Thus the total weak charge T_w has parity q_w, the number of weak residue-zero chains.

The signed reconfiguration and balance proof in the three-attachment theorem applies to this auxiliary graph provided that at most two isolated vertices have fixed incidences (at most one each), and, if there are two, they are the two distinct branch endpoints of the original parent edge. To see this directly, the proof uses only the following structural conditions:

1. Each variable connected component has a vertex of odd variable degree (1 or 3).
2. A disagreement cycle cannot consist solely of degree-two fixed-port vertices.
3. No isolated component is a triple parallel edge between two cubic vertices.

Here the only degree-two vertices are the fixed ports. A degree-two-only cycle would consist of the two ports and two parallel weak edges. Since the two fixed incidences then came from the same parent edge, restoring that edge gives an isolated two-vertex original K, impossible in the mixed case. A triple-parallel cubic component also forces the original K to have exactly two vertices. Thus all three conditions hold. The original Euler trail existence and complement argument, majority/minority path or chord reversal, and balance argument apply independently across components (or directly to their disjoint union). In particular:

* When all weak charges are unit or zero, T_w can be zero if q_w even and either +/-1 if q_w odd.
* When double charges are permitted, if q_w even, either zero is attainable or both +/-2 are; if q_w odd, at least one of +/-1 is attainable.

These assertions hold for every fixed incidence-color choice permitted above.

## 2. Balancing all charges

Use the old bare-component charge types and notation B=-w-d2, C=-w-d1, and the odd w-type components. Pair B-type components with opposite B signs and C-type with opposite C signs. Write A,L for the two type-count parities, and h for the number of odd w-type components. Their signs can be chosen independently of any one prescribed incidence. The unpaired B and C charges sum to R as chosen by the old root/nonroot charge table. Keep that table: its output is a desired integer T in {0,+/-1} and a correction Kcorr in {0,+/-d1,+/-d2,+/-d3}, such that

    R + T w + Kcorr = desired residual.

The parity equation from the earlier proof is T congruent to q_w+q_s+h modulo two, where q_s counts the strong residue-zero chains, including both parent chains when present. The old table does not require the individual contributions to T to come from particular chains.

We can obtain the chosen T even with the weak chains.

First prescribe the signs of the h w-type bare components to give a sum H of 0 if h is even, or +/-1 if h is odd, choosing the sign of T when T is nonzero and either sign when T=0. Then |T-H|<=1. This choice, as well as all B/C signs, can be made before choosing isolated incidence colors.

If q_s=0, all weak interfaces have unit or zero charges by hypothesis. Then T-H has parity q_w, so it is attained by the exact unit balance. If q_s>0, apply the weak balance for charges up to two. Put Y=T-H. The strong chains provide the sum S of q_s independent signs, with the same parity as q_s. We show Y=T_w+S:
* If q_w even, either T_w=0 occurs, or both +/-2 occur. In the first case choose S=Y (allowed by parity and q_s>=1). Otherwise, for Y=+/-1 use T_w=2Y and S=-Y; for Y=0 use either double sign and the opposite S. The latter case has q_s even, hence q_s>=2.
* If q_w odd, take any attainable T_w in {+1,-1}. If Y=0, q_s is odd and choose S=-T_w. If Y=+/-1, q_s is even and at least two; Y-T_w is 0 or +/-2, so choose S=Y-T_w.

Thus after choosing the signs of the bare components, any allowed fixed isolated colors still permit all required global balancing. This order of decisions avoids a dependency on the sign chosen by a weak interface.

## 3. Correction placement and fixed incidences

Preselect the locations of the one-incidence constraints and correction carrier described below before choosing charge types and signs in Section 2; the full unicyclic extension proves this location-first order is sufficient even when the charge type depends on the specified incidence. The eventual color does not affect the available sign-symmetric type. A designated carrier may be used with zero correction as well. All chosen bare-component charges then have single-incidence freedom at their selected locations. Isolated vertices instead obey the signed-incidence model above. We show that the old correction placement can be made using only strong chains and at most the allowed fixed isolated colors.

**Root.** If Kcorr=0, no incidence color needs prescribing. Otherwise, a proper nontrivial bare component has a nonbare edge to a different bare component by connectedness of K. This chain is strong by hypothesis. Use it for Kcorr and prescribe opposite colors at its two branch ends. At most one endpoint is isolated, so at most one isolated fixed incidence is required. Each nontrivial endpoint component has only one prescribed incidence. If the bare component spans K, there is no weak chain and the earlier theorem applies.

**Nonroot, both parent weights two.** For a singleton or f=2 mixed profile, when Kcorr is nonzero use a parent chain whose root fragment is blue and prescribe red at its branch end. The other weight-two parent allows either branch color. At most one isolated fixed incidence is used. If Kcorr=0 no color needs prescribing.

**Nonroot, skew f=1 or 3.** Prescribe blue at the branch end of the chain with red root fragment of weight f. If Kcorr=0 this suffices. Otherwise:
* When the two parent branch endpoints belong to different bare components, prescribe red at the other branch endpoint and put Kcorr on its strong weight-two parent chain. This requires at most one prescribed incidence per nontrivial component, and at most two isolated fixed incidences, precisely at the two branch endpoints of the parent edge.
* When both parent endpoints belong to the same proper bare component P, it is nontrivial. First choose its coloring with the prescribed skew incidence and its already selected charge sign. Choose a strong branch-to-branch chain leaving P for another component Q. Its incidence color at P is now determined; prescribe the opposite at Q and use this chain for Kcorr. If Q is isolated, this is the only fixed isolated incidence. Otherwise Q has just one prescribed incidence.
* A spanning bare component has no weak chains and is covered by the earlier theorem.

The signs of all bare components were already selected in section 2, so prescribing these colors cannot introduce a circular dependence. In particular if a correction chain leaves a component whose skew incidence was already fixed, its other endpoint is adjusted only after that component has been colored.

After all prescribed isolated incidences are determined, choose a signed isolated coloring whose T_w can be combined with strong-chain signs to give the selected T. Then assign every remaining bare component using its sign and at most one prescribed incidence. Strong chain endpoints whose colors were not prescribed are now determined by these component colorings and isolated vertex colorings; the full strong interface realizes them, with the chosen signs and correction. There is no further compatibility constraint.

## 4. Closure

The local cancellation at isolated vertices is the same as in the earlier kernel theorem, and the relative charges of nontrivial bare components are exactly their established B, C, w or zero values. All weak and strong chain fragments are disjoint at their ends. Their gluing to bare components therefore produces only paths of order at most five, not new monochromatic cycles. The old correction table supplies the required root residual zero, or the required F0/F4 residual after adding the parent-root contribution. The old terminal lemma and bridge-tree induction complete the proof.

## 5. Scope

This genuinely allows short (three- or four-attachment) chains and arbitrarily large admitted bare trees/unicyclic components in one block; only chains incident to nontrivial bare components and parent chains must remain strong. The proof uses the prior exact certificates without new enumeration. In the no-bare case the earlier signed theorem has lower parent threshold seven. This mixed theorem does not claim that short chains incident to arbitrary bare components work, and the double-charge alternative has the explicit strong residue-zero condition. The unrestricted connected Wormald and bounded-length conjectures remain open.
