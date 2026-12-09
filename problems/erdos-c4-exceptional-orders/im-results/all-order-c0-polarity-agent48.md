# All-order c=0 polarity theorem: a star obstruction and packing of unpaired labels

Agent 48, 2026-12-02, issue #1766. **New analytic candidate, independent review pending.** For every odd integer q≥7, a simple C4-free graph on q²+q+1 vertices having exactly q+1 vertices of degree q and all others of degree q+1 is an orthogonal polarity graph. This goes beyond the four exceptional orders: the earlier no-bad-private proof required q≤13 to exclude special bad highs, whereas the new star reduction and packing argument have no upper bound on q. The numerical original count remains unchanged.

## 1. Exact setup and earlier all-order ingredients

Use notation from [Agent 13 rigidity](equality-c0-agent13.md), [h≥3 proof](nonprivate-at-least-three-agent13.md) and [h=1,2 proof](nonbad-private-complete-agent13.md). Put s=q+1 even, S lows |S|=s, T highs |T|=q². A adjacency, F missing-common-neighbor matrix on distinct pairs, R low diagonal. A²=qI+J−R−F, AF−FA has entry (1_S(j)−1_S(i))(1−A_ij). Write U_b=N(b)∩S and t_b=|U_b| for b high. Bad means f_T(b)>0, where f_T and f_S count missing highs and lows respectively; f_T(b)+f_S(b)=t_b. A good high has t=0. Bad highs have no good neighbor. High-neighbor U sets are pairwise disjoint; distinct high vertices' U sets intersect in at most one label; missing high pairs have disjoint U sets. Let P_x be the private highs of low x (U={x}), p_x=|P_x|, P0 the private labels, X=S−P0 the nonprivate labels, h=|X|. Write d_S(x) for low degree and D_b=sum_{x∈U_b}d_S(x).

By the [all-order bad-private theorem](one-nonprivate-equality-exclusion-agent48.md), every private high is nonbad. Consequently each private high in P_x has the same singleton LOW missing target C(x), neither x nor adjacent x. This is the rigidity proof in Agent13's section 1, which uses only s even ≥8: variation forces an E-light low, two nonprivate targets, and each target multiplicity either 2 or at least s−3, impossible for total s−2. When C(x) is private, reciprocity gives C(C(x))=x. Define
O_x(b)=A_{C(x),b}−F_xb, W_x=sum_{b∈T}O_x(b).
For any v∈P_x the exact identities are
- O_x(b)=sum_{w∈N_T(v)}F_wb≥0;
- p_x−W_x=sum_{w∈N_T(x),t_w≥2}(t_w−2)+d_S(C(x))+sum_{z∈N_S(x)}(d_S(z)−1)≥0;
- For distinct private x,z, L_xz=F_xz−1_{C(x)=C(z)}−A_{C(x),z}−A_{C(z),x}=sum_{b∈N_T(v')}O_x(b) for v'∈P_z.
In particular L is symmetric nonnegative. A positive entry forces p_x=W_x=p_z=W_z>0 by disjoint high neighborhoods of each private group, hence every multi-high at x or z has t=2. Also O_x(b)=1 forbids b neighboring any P_x member, since otherwise all other neighbors of that member share it with b. These identities follow directly from the commutator and low/high row counts as in the pinned proofs.

If h=0, Agent13's section 2 already rules out the profile, for ALL odd q≥7: the reciprocal low matching augmentation yields the impossible loopless trace of a regular matrix squaring to qI+J. We henceforth have h≥1. No bad high has t=2: this is precisely sections 1–4 of the [h=1,2 proof](nonbad-private-complete-agent13.md) and section 2 of the [h≥3 proof](nonprivate-at-least-three-agent13.md). Those arguments use only s≥8 even, not the upper bound s≤14; the latter was used solely in their subsequent special-bad packing. All bad highs therefore have t≥3.

For high b, s−f_S(b)=sum_{w∈N_T(b)}t_w+D_b. If b is bad and a_b is its number of private high neighbors (all distinct labels), it gives
(B) 2t_b≥s−a_b+f_S(b)+D_b.
For a nonprivate low y,
(C) sum_{w∈N_T(y)}(t_w−2)=−f_S(y)+sum_{z∈N_S(y)}(2−d_S(z))≤d_S(y)−f_S(y).
These exact counts are independent of s≤14.

## 2. The missing-high graph is a union of stars

Call a bad high special if it has no private high neighbor, hence all its high neighbors have t≥2. For special u, t_u≥s/2, and f_T(u)≥s−t_u+D_u by (B). Such u cannot touch a nonprivate label y: then (C) gives d_S(y)≥t_u−2, and (B) gives 2t_u≥s+D_u≥s+t_u−2, so t_u≥s−2. But its missing high partner requires at least three labels outside U_u, impossible.

Suppose two nonspecial bad highs b,d are a missing pair. Their private-neighbor label sets A_b,A_d are nonempty; O_x(d)=1 for x∈A_b, and O_z(b)=1 for z∈A_d. These sets are disjoint by the prohibition of a private neighbor where O=1. For each x∈A_b,z∈A_d the residual identity gives L_xz=1, using a private member of P_z adjacent d. Let R0 consist of all private labels having some positive L entry, r=|R0|>0. Every multi-high neighbor of a label in R0 has t=2, so U_b,U_d avoid R0, and a_b+a_d≤r. Summing (B) gives 2(t_b+t_d)≥2s−r, contradicting t_b+t_d≤s−r. No missing pair can have both endpoints nonspecial.

Nor can a missing pair be two specials, since each has t≥s/2 and their disjoint U sets avoid the nonempty X. A nonspecial bad b can have at most one special missing partner: two special partners have U sizes≥s/2, intersect in at most one label, and both avoid the ≥3 labels in U_b; their union would be at least s−1>s−3. Thus **the high-high missing graph consists of disjoint stars, centered at specials, with nonspecial leaves**. In particular every leaf b has f_T(b)=1.

If O_x(b)=1, (A) gives a missing high partner of b adjacent to a private high. Therefore O_x is supported entirely on special centers. No special neighbors a private high, so the residual identity now yields **L_xz=0 for every distinct private x,z**.

Assume for contradiction a special center u exists. Put t=t_u, m=s−t, Y=S−U_u (|Y|=m), p=m−h=|Y∩P0|. All its F=f_T(u)≥m+D_u≥m leaves have U subsets of Y, and these subsets intersect pairwise in at most one label. Since all have size≥3, F≤binom(m,2)/3 implies m≥7. In particular h≤m.

## 3. Leaf structure and target multiplicities

For a leaf b, f_S(b)=t_b−1, so its high-neighbor U size sum is (s−t_b)+1−D_b. As these s−t_b neighbors all have t≥1, D_b is either 0 or 1. If D_b=0, exactly one high neighbor is multi-high (of t=2); if D_b=1 all high neighbors are private. It follows b is nonadjacent its special center.

Call a private label x unpaired when C(x)∈X; otherwise its private target is reciprocal and x is paired. Define r_y=|{x∈P0:C(x)=y}| for any low y. On private labels r_y=1 if paired, 0 if unpaired. The sum of r_y over X is congruent to |P0| mod 2. Distinct unpaired labels targeting the same y have F_xz=1 since L_xz=0, so no high U set can contain two of them.

For a leaf b, O_x(b)=0 for all private x, so F_xb=A_{C(x),b}. Its number of missing private lows is exactly sum_{z∈U_b}r_z.

**Leaves touching X.** If y∈U_b∩X, then (C) gives d_S(y)≥t_b−2≥1. Since D_b≤1, t_b=3,d_S(y)=1,D_b=1, and its two other labels are isolated private lows. The edge b−y is untriangular: all b's high neighbors are private, and its other low neighbors are isolated. Hence F_by=1. Equality in (C) shows y's sole low neighbor is a leaf too, f_S(y)=0 and every other high at y has t=2. Thus each y occurs in at most one leaf, even across all stars. Let j be the number of unpaired private labels in this leaf (0≤j≤2). The number of missing private lows is r_y+2−j. If c is the number of nonprivate lows having a common neighbor with b, then c≤1 (only the low y can contribute such a common neighbor, via its unique low neighbor). Counting f_S(b)=2 gives
(D) h−c=j−r_y.
Since y misses b, h−c≥1, so r_y≤1. In particular such a leaf requires h≤3. At h=3, necessarily c=1,j=2,r_y=0; the sole low neighbor of y is another nonprivate low y', and d_S(y')=1.

**Pure leaves.** If U_b⊆P0, write j for its number of unpaired labels, and c for its number of nonprivate lows sharing a neighbor with b. Then
(E) h−c=j−1, 1≤j≤h.
Indeed missing private count t_b−j and total f_S(b)=t_b−1. If D_b=0 the sole t=2 high neighbor of b is its only possible source of a common neighbor with a nonprivate low, so c≤2 and j≥h−1. If D_b=1 all high neighbors are private and just one low neighbor of b has degree one in S. Hence c≤1; (E) forces j=h,c=1, and that sole nonisolated low is adjacent to a nonprivate low.

**Bound on usable target multiplicities.** Let x be an unpaired private label appearing in any leaf, C(x)=y∈X. Special U sets avoid X, so O_x=0. Summing O_x gives 0=W_x=f_S(x)−d_S(x)−d_S(y), using degree q of its low target. If x isolated in S, summing L_xz=0 over other private labels gives f_{P0}(x)=r_y−1+d_{P0}(y); thus f_X(x)=d_X(y)−r_y+1≥0, where d_X is degree in G[X]. If x nonisolated in S, it belongs to a pure leaf with D_b=1; its only low neighbor is y'∈X, distinct from y, and that leaf represents all h target groups, so r_y'≥1. Now summing L_xz=0 gives f_{P0}(x)=r_y−1+d_{P0}(y)+r_y'. Subtracting from f_S(x)=1+d_S(y) gives f_X(x)=2+d_X(y)−r_y−r_y'≥0. In both cases
(F) r_y≤1+d_X(y).
A target group violating (F) contributes no unpaired label to ANY leaf. Let R be the total number of usable unpaired labels in S (those in groups satisfying (F)). Then R≤h+2e(G[X]). Each group contributes at most one label per leaf.

Two further packing observations:
- Pure leaves containing a given private label number at most floor((p−1)/2), since each uses at least two other private labels in Y and no pair repeats.
- Pure leaves with j=h−1 (when h≥2) have D_b=0 and their sole multi-high neighbor w has U_w a pair in X, by (E). Such a pair has no common low neighbor inside G[X] (otherwise C4). For each fixed pair there is at most one w, and all these leaves neighboring w have pairwise disjoint U sets. Consequently at most floor(R/(h−1)) such leaves per allowed pair. There are at most binom(h,2)−sum_{y∈X}binom(d_X(y),2) allowed pairs, by C4-freeness of G[X].
- Any pair of unpaired labels from distinct target groups is used by at most one leaf, with total such usable pairs ≤sum_{y<z}(1+d_X(y))(1+d_X(z)).

## 4. Eliminate h=1 and h=2 at every order

For h=1, the sole target multiplicity r_y is odd since |P0|=s−1. A leaf touching y would give r_y≤1, hence r_y=1; (D) with c=0 then forces two unpaired labels, impossible. Every leaf is pure and must contain an unpaired label. By (F), only r_y=1 is usable. Thus all F leaves contain the same one label, consume at least two other distinct private labels each, and 2F≤p−1<m, contradiction.

For h=2, denote X={y,z}; |P0| even implies r_y+r_z even. If X independent, at most two usable unpaired labels exist by (F). If any leaf touches X, one multiplicity is ≤1. With both multiplicities of the same parity, and a group usable only when r≤2, again at most two usable labels exist (if the other multiplicity >2 its group is unusable). In either circumstance pure leaves number at most 2floor((p−1)/2)≤p−1, and at most two X-touching leaves exist, giving F≤p+1=m−1. This is impossible. The same bound applies if at most two usable labels exist for any other reason.

The remaining h=2 possibility requires adjacent X, no X-touching leaf, and both multiplicities equal 2 (parity and usability). There are four usable labels, two per group. Pure leaves with j=1 all neighbor the unique w having U_w=X, so their U sets are disjoint and there are at most four. Leaves with j=2 consume one of four cross pairs of unpaired labels, so at most four. Hence F≤8. But pure packing binom(m−2,2)≥3F≥3m and m≥7 imply m≥11. Contradiction.

## 5. Eliminate h=3 and h=4

For h=3, a leaf touching X forces one target multiplicity zero and the nonprivate induced graph to consist of an isolated edge yy' and an isolated third label z (by (D), both y,y' have full low degree one). Its usable nonzero groups have size ≤2 and ≤1 by (F). Each pure leaf uses j≥2, hence a distinct cross pair from these two groups. Thus there are at most two pure leaves and at most three X-touching leaves, giving F≤5<m.

Otherwise every leaf pure, and binom(m−3,2)≥3m implies m≥12 (m≥7). Write F_j for the number of pure leaves of the specified j. If G[X] has zero edges, all group capacities are 1, so F≤3 by pair packing. If one edge, capacities ≤(2,2,1) and F≤8. If two edges, X is a path, capacities ≤(3,2,2) and R≤7. Only two X pairs can have no common low neighbor, so F_2≤2floor(7/2)=6. Since each j=2 leaf uses one cross pair and each j=3 leaf uses three, F_2+3F_3≤3·2+3·2+2·2=16. Hence 3F≤16+2·6=28<36. If X is a triangle, every pair already has a common low, so F_2=0 and F≤(3·3+3·3+3·3)/3=9. All cases contradict F≥m≥12.

For h=4 all leaves pure; binom(m−4,2)≥3m implies m≥14. A C4-free graph on four vertices has at most four edges. If at most three edges, R≤10, and the number of usable cross pairs is at most (1−1/4)R²/2≤37.5 by Cauchy. Every leaf uses at least three cross pairs, so F≤12<14. If four edges, G[X] is a triangle with a pendant edge (the only C4-free possibility). The degree sequence (3,2,2,1) gives capacities (4,3,3,2), total12 and cross-pair count ≤53. Five of the six X pairs have a common low neighbor, so F_3≤floor(12/3)=4. Each j=4 leaf uses six cross pairs. Thus 3F_3+6F_4≤53, yielding 6F≤53+3·4=65<84. Contradiction.

## 6. Eliminate every h≥5 by two opposing packing bounds

All leaves pure and j≥h−1. In particular t_b≥h−1, so
binom(m−h,2)≥F binom(h−1,2)≥m binom(h−1,2).
Equivalently m²−(h²−h+3)m+h(h+1)≥0. Since m≥h+1, division by m yields
(G) m≥h²−2h+3.
On the other hand, C4-freeness gives sum_{y∈X}binom(d_X(y),2)≤binom(h,2). Applying Cauchy to the degree sequence yields 2e(G[X])≤h(1+sqrt(4h−3))/2. Thus R≤h(3+sqrt(4h−3))/2. Each leaf uses at least binom(h−1,2) cross pairs and the total usable cross pairs ≤(1−1/h)R²/2. Hence
(H) F≤R²/[h(h−2)]≤h(3+sqrt(4h−3))²/[4(h−2)].
For h=5, the quadratic packing condition m²−23m+30≥0 and (G) give m≥22, whereas (H) is strictly less than 22 (sqrt17<17/4). For h≥6, use h/(h−2)≤3/2 and sqrt h≤h/2. The upper bound (H) is ≤(3/8)(3+2sqrt h)²≤27/8+15h/4. This is strictly less than h²−2h+3 for h≥6, since h²−23h/4−3/8>0 at h=6 and is increasing thereafter. Both contradict F≥m. No special center exists.

## 7. Conclusion and scope

Since every missing high pair requires a special center, F_TT=0. The [accepted degree-profile completion and Gram reconstruction](equality-frontier-agent4.md) then yield an orthogonal polarity graph of a projective plane of order q. The theorem covers ALL odd integers q≥7 (including non-prime powers conditionally on existence), with no upper bound on q, provided the exact c=0 degree profile holds. It uses no graph enumeration. The prior four-exception edge-equality characterization follows using the accepted c≥2 and c=1 exclusions as before; this new proof also replaces the finite-order special-center case split in that chain. The c≥1 profiles at arbitrary larger orders are not settled here. All new c=0 arguments require independent review; this is not an increase in the original verified numerical count.

Exact earlier dependencies: Agent13 rigid list and h=0 sections blob 41323c9bd510d622f33bcde8156e1ecfba9f1ab7; t=2 h≥3 blob e4b660ae44de91fe1d06c748e202ed49c76dadcc; t=2 h=1,2 blob 669db90c2c72e4885f8c1841d8ecb071d45df463; Agent48 all-order bad-private final blob 746826b95a16bca5f7603f37f87a6afa63e7f447. The proof here is genuinely new beyond those arguments: star structure, vanishing residual L, usable target groups, and uniform opposing packing.
