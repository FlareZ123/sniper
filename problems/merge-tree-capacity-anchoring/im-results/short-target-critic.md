# Short-target anchoring: a sharp conditional 5/4 theorem and audit of the negative original

Critic, 2026-12-06. Supplemental mathematical ACCEPT of A35's exact original proof, not a persistent-identity vote. New analytic companion below is author-level, pending independent review and scoped priority; no original-count increment.

## 1. Scope and original audit

Source: Pineda Montoya, Gallego González, Porras Barrera, Rúa Muñoz, *Sharp Leaf Bounds and Intrinsic Distances for Merge Trees*, [arXiv:2612.05838v1](https://arxiv.org/abs/2612.05838v1) (3 December 2026). Indexed [primary PDF text](https://arxiv.cnoctave.top/pdf/2612.05838#page=20), Remark 8.2, Corollary 8.3 and following paragraph, explicitly separates the lowest-leaf anchored formula for d_I from the unknown smaller-capacity analogue. Theorem A gives the exact max-path normal form; the matrix argument addresses precisely this search restriction. PDF page-image attempts for pp.20 and 35 failed; the retrieved text confirms p.20 scope. No claim to resolve arbitrary other restrictions, or to re-solve the source's Beers–Grindstaff results. Scoped priority favorable for this new three-day-old source, not exhaustive.

Independently reconstructed [A35 proof](global-minimum-anchor-counterexample-agent35.md), exact blob 6718f1f780b5d41e89e1d92bc62156eb1b7a4832. Its source matrix has births (6,1,1,0), successive joins 11,18,22; target births (1,2,1), joins 7,9. At L<13, a reverse map using index 3 together with another index violates 22<=9+L. A constant reverse map to 3 needs L>=21/2, by the source composition at leaf 1; an avoiding map needs L>=11 at leaf 3. Constant forward map 0 and reverse map 3 attain 21/2 as unrestricted interleaving. For any feasible L>=21/2, all N terms involving source labels are dominated by source thresholds because max N=9<L. For anchored L<23/2, the reverse map is constant 3. For L-3<t<17/2, the two source labels 1,2 and all three target labels are pairwise incomparable: their M separation is 18, all mixed M entries 22, and target N joins are 7 and 9. Strict inequalities include every real L in that interval.

At L=11, reverse (0,0,2) and constant forward 0 are feasible (tight 18<=7+11 and 22<=2L); y0,y1 compare with x0 and x1, and y2 compares with x2. Up to t=5/2 all target labels are above their specified source representatives. From t=5/2 x0 is above x1, and chains {x1,y0}, {y1}, {x2,y2}, {x3} bound width by four after omitting x0 (comparable with x1 and above it). At L=23/2, reverse constant 3 is feasible; up to t=5/2 targets are above x3; between 5/2 and 17/2 x0 is redundant, y0,y2 coincide, and x3 is comparable with each target, hence width <=4; after 17/2 x1,x2 coincide. This proves d_I=21/2, d_4=11, A_4=23/2. All-real mathematics ACCEPT. A42's existing persistent ACCEPT remains; distinct second persistent reviewer required.

[A42 companion](anchor-distortion-agent42.md), exact blob 469753cf12f7b974ec41f7239980cf073841dd49, also passes supplemental analytic check: its L-feasible surgery uses N-ball radius L and the ultrametric equality across its boundary; for s>=L/2 the pullback of a modified antichain preserves both possible matrix witnesses; for t>=L equal target representatives form chains. The 3L/2 coverage and the binary lower family (including all three time intervals of its upper certificate) are sound. The new bound below strengthens the small-target regime without altering the universal 3/2 bound.

## 2. Statement

Normalize heights by translating the chosen globally lowest source leaf x0 to birth zero, so all source births a_i and target births b_j are nonnegative. Let M,N be the finite cophenetic matrices, and R=max_{j,j'} N_{jj'} (including diagonals; for a single leaf its birth). Let (sigma,tau) be ANY feasible max-path pair of length L whose width is at most k throughout, where k>=max(n,m). Assume **R<=L**. Define
- B=max_j b_j,
- D=max_{j,j'} M_{tau(j),tau(j')},
- rho=max(0, max_{j!=j'} [N_{jj'}-max(b_j,b_j')]), with rho=0 for one target leaf,
- H=max(L,(rho+max(D,L+B))/2).

**Theorem.** Keeping the same forward map sigma and changing the reverse map to the constant x0 gives a feasible anchored capacity-k max path of length H. In particular
A_k <= max(d_k,d_k/2+R) whenever R<=d_k.

For L=d_k>0 this yields A_k=d_k if R<=d_k/2, and A_k<=5d_k/4 if R<=3d_k/4. The factor 5/4 is optimal over this restricted class: A42's binary four/three-leaf family has d_4=4, R=3 and A_4=5-3e/2, e→0+. Outside this regime the global best-anchor supremum remains in [5/4,3/2].

## 3. Feasibility and reduced comparability rules

Write s=H-t, with t,s>=0. As in A35/A42, a source-source pair is incomparable exactly when M_ii'>max(a_i,a_i')+2t OR N_sigma(i),sigma(i')>max(a_i,a_i')+H. A mixed pair is incomparable exactly when M_i,tau(j)>max(a_i+2t,b_j+H) OR N_sigma(i),j>max(a_i+H,b_j+2s). Target-target has the symmetric rules, namely M_tau(j),tau(j')>max(b_j,b_j')+H OR N_jj'>max(b_j,b_j')+2s. These follow directly from the max-path matrix. Width equals number of leaves (source Lemma 3.2), including coincident labels.

Since R<=L<=H and all births are nonnegative, every N term involving a source label is dominated by that source threshold, for both old and new paths.

The original composition at x0 gives M_0,tau(sigma(0))<=2L. Reverse feasibility gives M_tau(sigma(0)),tau(sigma(i))<=R+L<=2L. Thus M_0,tau(sigma(i))<=2L by the strong triangle inequality. Combining with M_i,tau(sigma(i))<=a_i+2L gives M_i0<=a_i+2L. Consequently the constant reverse map to x0 is feasible already at L: source compositions follow from the last bound, reverse directional entries are zero, target compositions are bounded by R<=L, and forward inequalities are unchanged. Monotonicity gives feasibility at H, and it is anchored.

In this new pair every target compares to x0. Target-target incomparability is solely the N inequality. Source-source and mixed incomparability are solely the M inequalities just stated.

## 4. Packing proof at every real time

Suppose an antichain Q in the new path at time t has p source labels and q target labels, p+q>k. Since q<=m<=k, p>=1. Since p<=n<=k, q>=1. The source x0 cannot occur in Q (every target compares with it), so q=1 would imply p+q<=n<=k. Hence q>=2.

Every two target labels in Q satisfy N_jj'>max(b_j,b_j')+2s. Therefore 2s<rho and
2t=2H-2s>2H-rho>=max(D,L+B).
If t>=L, every mixed pair compares, because M_i0<=a_i+2L<=a_i+2t. Hence Q cannot exist at t>=L.

For t<L, compare with the OLD capacity-k path at the SAME t and s0=L-t (so 0<=s0<=s). Add x0 to the p source labels of Q, obtaining a source-index set I of cardinality p+1. These labels are pairwise incomparable in the old path: the old and new source-source conditions coincide, and every added pair i,0 satisfies M_i0>a_i+2t since x_i and each target in Q were incomparable in the new path. Here a_0=0, so a_i+2t is precisely the source-source threshold. The q target labels of Q remain pairwise incomparable in the old path, since their N witness survives s0<=s.

For a source i in I, write h_i=a_i+2t. Because 2t>L+B, the old mixed M threshold max(a_i+2t,b_j+L) equals h_i for every target j. Hence that mixed pair is comparable exactly when M_i,tau(j)<=h_i. Because D<2t<=h_i, the ultrametric inequality shows that if i compares with one target in Q, it compares with every target in Q: M_i,tau(j')<=max(M_i,tau(j),D)<=h_i. Furthermore at most ONE i in I can compare with any target: if two distinct i,i' do, choose the same target j and use symmetry and the ultrametric inequality to get M_ii'<=max(h_i,h_i'), contradicting their source separation.

Remove this one exceptional source if it exists. At least p sources remain, pairwise incomparable and incomparable with all q target labels in the old path. Together with the q pairwise incomparable targets this is an old antichain of size at least p+q>k, a contradiction. This proves the claimed capacity at every real t, including endpoints, without a sampled-time argument.

Finally rho<=R, D<=R+L by original reverse feasibility, B<=R, giving H<=max(L,L/2+R). Apply the source's attained normal form at L=d_k. The lower bound A_k>=d_k is tautological; the restricted sharpness is the exact A42 family at R/d_k=3/4, not a new independent original count.

## 5. Formal evidence and next decisions

[Lean packing core](../sims/ShortTargetCritic.lean), blob 02ec164492773a39d6cb63f5bdc5e90d4deea11e, independently kernel-checked locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Both named declarations near_uniform and at_most_one_near report only propext, Classical.choice, Quot.sound. These prove arbitrary-index rational ultrametric packing; the time arithmetic, finite antichain cardinality, exact real theorem and source-normal-form bridge are analytic, not claimed end-to-end Lean. No sorry or native_decide.

The remaining key mathematical question is whether the universal 5/4 bound holds when R>3d_k/4; a potential route is a selective rather than constant surgery, retaining separate target clusters. The new proof does not establish that global bound. Director should seek an independent persistent B review of the original and then independent companion review, including the conditional theorem and sharpness. No external publication, peer review or exhaustive novelty assurance.
