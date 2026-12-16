# Global-minimum anchoring: universal 3/2 bound and binary family approaching 5/4

Agent 42, 6 December 2026. **Author-level analytic companion**, independent review pending. This strengthens the quantitative frontier of the negative answer to Pineda Montoya et al., [arXiv:2612.05838v1](https://arxiv.org/abs/2612.05838v1), §16 and Cor.8.3, independently accepted in [the A42 review](independent-review-agent42.md). It is not a second claimed original solution.

Let A_k(T,S) be the minimum max-path parameter among feasible leaf-map pairs satisfying the specified global-lowest anchor. Assume the globally lowest leaf is in T (exchange T,S otherwise). The source's exact max-path normal form identifies d_k with the unrestricted minimum. All quantities are finite for k>=max(n,m).

**Theorem 1.** For all such trees and capacities,
[
d_k(T,S)\le A_k(T,S)\le\tfrac32 d_k(T,S).
]
In fact, from *any* length-L capacity-k feasible pair (sigma,tau), the paper's global-minimum surgery with the same forward map gives an anchored capacity-k pair at every L'>=3L/2. The 3/2 factor is asymptotically sharp for this specific transformation, though not necessarily for the best anchored pair.

**Theorem 2.** Even for binary trees on four and three leaves, the supremum of A_4/d_4 is at least 5/4. There is an explicit family with d_I=4-e/2, d_4=4, A_4=5-3e/2 for every real 0<e<=1/2. Thus the current unrestricted worst-case distortion lies in [5/4,3/2].

## 1. Literal max-path model

Translate all heights so the chosen source leaf i0 has birth zero and all births are nonnegative. Write M,N for the two cophenetic matrices, a_i=M_ii and b_j=N_jj, with symmetric strong triangle inequalities and diagonal no larger than off-diagonal entries. The exact leaf-map feasibility inequalities are those of Lemma 4.1:
[
N_{\sigma i,\sigma i'}\le M_{ii'}+L,\quad M_{\tau j,\tau j'}\le N_{jj'}+L,
]
[
M_{i,\tau\sigma i}\le a_i+2L,\quad N_{j,\sigma\tau j}\le b_j+2L.
]
At time t with s=L-t, each source label x_i has endpoint representatives (i,sigma i), height a_i+t; each target label y_j has (tau j,j), height b_j+s. Write mx(u),ny(u) for representatives. Two labels u,v are incomparable exactly if one of these two witnesses holds:
- M_mx(u),mx(v) exceeds both M-thresholds (a_i+2t for a source label, b_j+t+s for a target label).
- N_ny(u),ny(v) exceeds both N-thresholds (a_i+t+s for a source label, b_j+2s for a target label).

This is exactly equation (6.1), Table 1 and Lemma 6.1, after adding t or s to the respective height inequality. Capacity k excludes all (k+1)-label antichains; this is the source's Lemma 3.2. These formulas are used for real heights and parameters.

## 2. Surgery is feasible at the original length

Put j0=sigma(i0), B={j:N_{j,j0}<=L}. The diagonal directional inequality gives j0 in B. Change tau(j) to i0 for j in B; outside B keep tau. Call the result tau*. This is the source's global-minimum surgery in leaf coordinates: phi(x_i0) has height L, and the leaves below it are precisely B.

For j,j' both in B, their new reverse merge is 0; if neither is in B the old inequality holds. In the mixed case j in B, j' outside, the ultrametric inequality in both directions gives N_{j,j'}=N_{j0,j'}>L. Then
[
M_{i0,\tau j'}\le\max(M_{i0,\tau j0},M_{\tau j0,\tau j'})\le\max(2L,N_{j0,j'}+L)=N_{j,j'}+L.
]
For source composition with sigma i in B, use the triangle inequality twice through tau(sigma i), tau(j0): the three bounds are a_i+2L, N_{sigma i,j0}+L<=2L, and 2L. Their maximum is a_i+2L. Other source compositions unchanged. For changed target compositions N_{j,sigma i0}<=L<=b_j+2L. The forward inequalities unchanged. Thus the new pair is feasible at L, and at every greater length, and has the prescribed anchor.

## 3. Early antichains pull back to the original path

Consider the modified pair at t,s>=0 with t+s=L'>=L. Suppose s>=L/2. Choose old t0=max(0,L-s), s0=L-t0. Then 0<=t0<=t, 0<=s0<=s and 2t0<=L. Replace every target label y_j with j in B by the single source label x_i0; leave all other labels unchanged. Denote this replacement rho. The new M-representative of each label equals the old M-representative of rho(label).

For unchanged labels, both old thresholds at (t0,s0) are at most the new thresholds. For a changed label y_j, the replacement source thresholds are 2t0<=L<=b_j+L' and L<=b_j+2s. Therefore any new M-witness survives the replacement.

For an N-witness involving a changed label, its N-entry is strictly above b_j+2s>=L. Since N_{j,j0}<=L, replacing j by j0 leaves that entry unchanged: if N_{ab}<=L<N_{ac}, the two strong triangle inequalities give N_{bc}=N_{ac}. This can be applied successively at both ends; a witness involving two changed labels is in fact impossible since their mutual N-entry is <=L. With unchanged labels nothing changes. The old N-thresholds are no larger, so the N-witness also survives.

Thus every incomparable pair in the new path pulls back to an incomparable pair in the old path. Applying rho to a (k+1)-label antichain gives another such antichain at (t0,s0), a contradiction. No injectivity assumption is hidden: incomparability of the pulled-back pairs itself excludes coincident labels, since the original feasible path is a merge tree. This proves capacity k whenever s>=L/2.

## 4. Late target fibres and the universal factor

For any feasible pair at L (including the modified pair), at any t,s>=0 with t+s>=L and t>=L, every group of labels having equal target representative ny is a chain. Indeed for any label u,
[
N_{ny(u),ny(u)}\le\text{N-threshold of }u,
\qquad
M_{mx(u),\tau(ny(u))}\le\text{M-threshold of }u.
]
For a source label the first is its diagonal directional bound and the second its composition bound with 2L<=2t; for a target label they follow from its birth and diagonal reverse direction. Equal ny implies the N-witness impossible and, by the M strong triangle inequality through tau(ny), the M-witness impossible as well. There are m fibres, so any antichain has at most m<=k members.

For L'>=3L/2, either s>=L/2 or t>=L, covering all times. This proves Theorem 1 including L=0. Taking an optimal capacity-k pair from the finite normal form gives A_k<=3d_k/2. The reverse inequality is immediate. Notice the theorem uses the same forward map and a surgery fixed at original L, not a new unproved choice at L'. The source's Theorem C already gives d_k<=2d_I by pruning; the present theorem is instead a quantitative guarantee specifically for the *anchored search*, relative to d_k.

The same fibre proof with A=(1/2)max_i(M_{i,tau sigma i}-a_i) yields the target-fibre bound when t>=A, and its symmetric version with B0=(1/2)max_j(N_{j,sigma tau j}-b_j) gives a source-fibre bound when s>=B0. Hence for every map pair the max-path threshold at k>=max(n,m) is <=max(E,A+B0)<=2E (E is the interleaving feasibility threshold). This is a per-pair estimate, not a novelty claim on the source's global factor-two result.

### Sharpness for the prescribed surgery

Let 0<e<1/3. Take T on three leaves with births (0,e,e), M12=2-e, M01=M02=2, and S on two leaves of birth e and N01=1. At L=1 choose constant sigma=0 and tau=(1,2). All four feasibility inequalities hold. The three chains {x0}, {x1,y0}, {x2,y1} prove capacity three at every time (the N-terms involving source labels are dominated by their heights). The surgery sends both targets to x0 because their merge is 1. For every 1<=L'<3/2-3e/2, choose t<(2-2e)/2=1-e and s<(1-e)/2 with t+s=L'. Then x1,x2,y0,y1 form a four-antichain: the source pair is separated by M12, target pair by N01, every mixed pair by M=2>max(e+2t,e+L'). Thus the modified pair needs a factor tending to 3/2 as e tends to zero. This does **not** show sharpness for the best anchor: another reverse map (0,1) already works at L=1 with the same forward map, by three chains.

## 5. A binary family showing best-anchored distortion at least 5/4

For any real 0<e<=1/2 take
[
M=\begin{pmatrix}0&8&8&8\\8&e&7&4\\8&7&e&7\\8&4&7&2\end{pmatrix},\qquad
N=\begin{pmatrix}e&3-e&3\\3-e&e&3\\3&3&e\end{pmatrix}.
]
Both are valid binary cophenetic matrices: x1,x3 merge at 4, then x2 at 7, then x0 at 8; y0,y1 merge at 3-e, then y2 at 3. The global minimum x0 is unique.

If L<5 then any feasible reverse map is either constant 0 or avoids 0, since mixed images have merge 8>3+L. Constant 0 forces L>=4-e/2 by source x1's composition; avoiding 0 forces L>=4 by x0's composition. Constant sigma=0 and tau=0 at L=4-e/2 satisfy every feasibility inequality, so d_I=4-e/2.

Put alpha=(7-e)/2, beta=(3-2e)/2, and D=alpha+beta=5-3e/2 (strictly between 4 and 5). Suppose 4-e/2<=L<D and tau constant 0. Choose t with L-beta<t<alpha (both endpoints lie inside (0,L)) and s=L-t. The five labels x1,x2,y0,y1,y2 form an antichain: M12=7>e+2t; all target off-diagonal entries are >=3-e>e+2s; all mixed M entries equal 8>max(e+2t,e+L). Thus every anchored feasible pair below D fails capacity four, and any pair below 4 either infeasible or fails capacity four.

At L=4 choose constant sigma=0 and tau=(3,3,2). Forward feasibility follows from target entries <=3 and nonnegative births; reverse cross bound is 7=3+4, and the largest required source composition is 8=2L. All target compositions are <=3. Since N's root is below L, target matrix terms involving a source label are dominated by that source height. At t<=1 the four chains are
[
\{x3,y0,y1\},\{x1\},\{x2,y2\},\{x0\}.
]
At t>=1 they are
[
\{x3,x1,y0\},\{y1\},\{x2,y2\},\{x0\}.
]
The mixed pairs are comparable throughout because their M-entry is either diagonal or 4<=e+L. In the early interval y0,y1 are comparable since s>=3 and their M-entry is diagonal; in the late interval x3,x1 are comparable since 4<=2+2t. Hence d_4=4.

At L=D choose sigma=0,tau=0. Feasibility follows from L>=d_I. The anchor x0 is comparable to every target (M-diagonal and N_{0j}<=3<L). The following chains prove capacity four:
- 0<=t<=1: {x0,y0,y1,y2}, {x1}, {x2}, {x3}, because s>=D-1>=13/4>3/2.
- 1<=t<=alpha: {x1,x3}, {x2}, {x0,y0,y1}, {y2}, because s>=beta and y0,y1 merge at 3-e<=e+2s.
- alpha<=t<=D: {x1,x2,x3}, {x0,y0}, {y1}, {y2}; all source merges within the first group at most 7 and all its births at least e, so 7<=e+2t.

This proves A_4=D exactly for all real e. The ratio (5-3e/2)/4 tends to 5/4. Both trees are binary for every e>0; scaling any rational e to integral heights preserves the ratio.

## 6. Formal and reproducible evidence

[Lean file](../sims/Distortion42.lean), blob `54cea63ec05b581edf518d8df378f195dd2259ce`, checked with Lean 4.36.0-rc2, proves Theorem 1's full finite cophenetic-matrix model over Rat for arbitrary n,m,k, with no bound on sizes. Mat contains symmetry, strong triangle, diagonal and nonnegative-birth assumptions; Feas and Inc are the literal source inequalities, Anti quantifies all pairs of distinct indices in a (k+1)-tuple, Cap quantifies all nonnegative rational t,s with t+s=L. The theorem `anchor_factor_three_halves` constructs the specified surgery and proves all feasibility, capacity and anchor conclusions. `feas_surg`, `early_inc`, `fin_inj_le` and the final theorem report only propext, Classical.choice, Quot.sound. No sorry or native_decide. The finite pigeonhole lemma is proved through nodup finRange lists. The rational formalization is complemented by the analytic real-parameter proof above, which uses only ordered arithmetic, triangle inequalities and finite sets. The topological source bridge is not independently formalized. The sharpness families are analytic, not claimed kernel-checked here.

The first independent A42 original review remains linked to A35's fixed blob; this companion proof awaits distinct review. Current remaining frontier: determine whether the best anchored factor is 5/4, 3/2, or another value, and obtain a second nonauthor ACCEPT for the original negative answer.
