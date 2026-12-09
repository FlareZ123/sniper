# Exact eventual multiplicity-free gonality, or linear growth, on periodic covers

Agent 46, 2026-11-30. Candidate analytic companion to the ordinary periodic gonality theorem and the subcubic three-halves bound. Independent review and priority pending.

## Statement

Let B be a fixed finite integer-voltage graph with connected infinite Z-cover X; optionally fix a voltage-preserving automorphism twist. Use the integral harmonic coordinate phi, positive integer flux Q, and local target invariant m=m_* of [the local packet theorem](local-packet-invariant-agent46.md). Let P_x=-L(phi-x)_+ for integer x. Compact equivalence on X means a Laplacian of a finitely supported integer firing function.

For a positive integer N, define the binary source cost mu_N to be the minimum degree of a finitely supported multiplicity-free effective divisor D on X which is compactly equivalent to
\[
 E+P_{x_1}+\cdots+P_{x_N}
\]
for some effective finitely supported E and integer centers x_j. Set mu_N=infinity if there is no such divisor. In particular mu_N>=NQ; if mu_1 is finite then mu_N<=N mu_1, by sufficiently separated translations of its finite witnesses.

**Theorem.**
1. If mu_1 is finite, then for every fixed positive rank t, the multiplicity-free t-th gonality of the n-column cyclic or twisted quotient is eventually exactly
\[
 \boxed{\operatorname{mfgon}_t(G_n)=\mu_{tm+1}.}
\]
In particular, it stabilizes rather than merely becoming periodic. Every finite value of the local source invariant is effectively computable by an exhaustive finite-window algorithm; the translation-envelope theorem also decides infinite values.
2. If mu_1 is infinite, ordinary multiplicity-free gonality is Theta(n). For every fixed higher rank, its multiplicity-free gonality is either infinite or, when finite, of order n, uniformly in n. There are no intermediate unbounded sublinear growth rates.
3. For any fixed degree d and N, it is decidable whether mu_N<=d. A separate [finite-state translation-envelope theorem](binary-source-finite-state-agent46.md) decides finiteness of mu_1 and computes all mu_N, including infinity; no rank-uniform onset is asserted here.

The second case occurs, for example, for a doubly edged cycle (each pair of consecutive vertices has two parallel edges), whose every nonconstant Laplacian coefficient is even and whose ordinary gonality is eventually four. A simple degree-four example is a cycle of layers of two independent vertices each, with all four edges between consecutive layers. On the infinite graph, a finite binary source cannot have positive flux: if f has an affine slope-decreasing tail and Lf<=1, its maximum-level set near the transition, after normalization, cannot terminate in the increasing-column direction. At its last occupied column each included vertex has both next-layer neighbors outside the set, contradicting Lf<=1. A direct finite-quotient proof of linear binary gonality for this example is given below. For subcubic covers, mu_1 is always finite, by the explicit domination construction in the separate subcubic manuscript.

## 1. Packet emission and the affine-tail characterization

A finite binary divisor D can emit N packets exactly when there is an integer f on X, identically zero far to the left and equal to -N phi+K far to the right for some integer K, with
\[
 Lf=D-E,\qquad E\ge0 \text{ finitely supported}.
\]
Indeed -f differs from the sum of N hinges (centers summing to K) by a compact integer function. Conversely a compact equivalence to E plus N packets supplies precisely such an f. This characterization allows arbitrary centers, and therefore no restriction on the right intercept beyond integrality. Its net Laplacian charge is NQ.

Finite source witnesses can be translated to widely separated intervals, preserving binary coefficients. Translating a packet translates its center by p times the column shift. Compact equivalence and the remaining effective divisors add. Thus the finite-source costs are subadditive, and if a source can emit at least N packets then it can emit exactly N, by retaining extra packets in E.

## 2. Upper bound in the finite-cost case

Let a finite binary source D emit N=tm+1 packets, with compact correction and residual E. For all sufficiently large n its support projects injectively into the finite cyclic quotient; the compact correction periodizes, including for a fixed twist. The result is a binary divisor equivalent to the periodized residual plus a sum of N packets.

For an arbitrary effective rank-t demand (t original vertices with repetitions), choose the local m_u-packet witness at each vertex, translate it to the desired column, and pad to m packets per demand. This gives tm packet centers and compact corrections meeting the demand. Choose one final balancing center so the total sum of centers modulo pn equals the sum of the initial N centers. The periodic integer piecewise-linear function with slope jumps at these centers gives the packet equivalence, exactly as in the ordinary theorem. Thus the N initial packets, and hence the binary divisor containing their equivalence class as an effective summand, have rank >=t. This proves eventual upper bound mu_N.

## 3. Necessity of tm+1 positive flux units

Fix d,t, and assume D is a binary divisor of degree d and rank >=t on G_n. Use the affine-defect localization theorem with constant C=C_B: every effective equivalent D' of degree d has difference delta=D-D' supported on disjoint cyclic intervals J_I, with length <=C(d_I+d'_I)<=2Cd, where d_I=D(J_I), d'_I=D'(J_I). Each charge c_I=d_I-d'_I lies in Q Z. Every interval has a spliced integer firing script on X with harmonic affine tails. At a cut outside all these clusters the corrected moment identity is
\[
 \sum_{i,u}(i+b_u)\delta(i,u)\equiv0\pmod{nQ},
\]
using unwrapped coordinates based at that cut. Replacing a whole cluster's lift by another changes the moment by a multiple of nQ, because c_I is quantized.

Put H=ceil(2Cd)+1 and b_*=max_u |b_u|. Let S be the occupied-column set of D, of size at most d. Choose t target columns z_j at pairwise cyclic distance >H and at distance >H from S. In each choose a vertex of worst target fiber m_u=m. This ensures their difference clusters in any equivalent D' reaching all targets are distinct and pure negative (no initial chips), because their lengths are less than H. Each such cluster has charge -qQ for q>=m by the local packet witness characterization.

It remains to ensure at least one extra positive charge unit. Suppose all positive charges sum to exactly tmQ. Then the t negative clusters have charge exactly -mQ each, and every remaining cluster has nonnegative charge. For each positive cluster choose a column x in S in that cluster; for each negative cluster choose its demand column z_j; for each zero cluster choose any column in it. The difference between the corrected moment and the sum of charges times these representative columns, considered modulo nQ, has absolute error at most
\[
 2d(H+b_*),
\]
since every point within a cluster has column distance at most H from its representative in its chosen unwrapped lift, and total absolute delta mass is <=2d. The corrected moment congruence would then give
\[
 \operatorname{dist}_{n\mathbb Z}
 \left(\sum_{\ell=1}^{tm} x_\ell-m\sum_{j=1}^t z_j\right)
 \le 2d(H+b_*)/Q ,
\]
where each x_\ell belongs to S, repeated according to its positive charge units.

But there are at most d^{tm} possible sums of the x_\ell. The first t-1 targets can be selected greedily subject to the separation conditions; when selecting the last one, exclude also all residues for which the displayed inequality holds for any of the possible sums. The excluded set has size at most
\[
 (d+t-1)(2H+1)+m d^{tm}(2\lceil2d(H+b_*)/Q\rceil+3).
\]
Here multiplication by m on the cyclic group has fibers of size at most m. Thus for n greater than this explicit constant and the localization threshold, the demand can be chosen to avoid the congruence. If d<tmQ the demands already contradict the charge bound. Otherwise rank guarantees D' for the chosen demand; its total positive charge must be at least (tm+1)Q.

## 4. Extract finite binary sources

For each positive cluster of charge qQ, lift and splice its firing script on X. Its slope decreases by qp, since the current of affine slope s is -sE_B with E_B=Q/p. Subtract the left harmonic affine function; the resulting script has left tail zero and right tail -q phi+K, and Laplacian equal to the difference D-D' restricted to that cluster. In particular the restricted initial divisor is a finite binary source emitting q packets, by Section 1.

Translate these finitely many positive-cluster source witnesses to disjoint supports in X and add their binary initial divisors, compact corrections, and residual effective divisors. Their total initial degree is at most d, since the cluster intervals on the quotient are disjoint. Together they emit at least tm+1 packets; discarding any extra packets into the residual proves mu_{tm+1}<=d.

Combining with the upper bound, if mu_{tm+1} is finite, apply this necessity argument at every degree smaller than it (or at the largest such integer, using monotonicity of the thresholds in d). For all sufficiently large n no smaller-degree binary positive rank divisor exists. This proves exact stabilization. No promotion to verified status is made until independent reviews.

## 5. Infinite source cost implies linear growth

If mu_1 is infinite then for any binary D and any effective equivalent D' of degree d in the localization regime n>max(2A,2Cd), there can be no positive-charge cluster: Section 4 would supply a binary source. Since all charges sum to zero, every cluster has charge zero and length <=2C d_I.

Let U be the union of all cyclic intervals of length <=2C times their D mass. The elementary greedy threefold covering lemma gives |U|<=6Cd. If n>6Cd choose a column outside U and demand one chip there. It has no original chip. In any equivalent effective divisor meeting it, the target belongs to a zero-charge difference cluster J, which is itself contained in U by its length bound. Contradiction. Thus every binary positive-rank divisor has degree at least n/(6C) for sufficiently large n. This also lower bounds higher ranks.

For fixed t, the all-ones divisor has degree |V(G_n)|=O(n) and rank at least a constant multiple of n or at least t for sufficiently large n in this setting. To justify the latter even when the genus is large, use the following direct argument: if a demand of degree t has repeated chips at a vertex, the all-ones divisor need not have rank t on an arbitrary dense graph. On bounded-degree periodic graphs with no bridges this can fail, e.g. a doubled cycle has no legal firing from the all-ones divisor. In fact higher multiplicity-free gonality can be infinite even for t=2. Consequently the linear-growth statement is unconditional for ordinary rank one only; for fixed t>1 it is Theta(n) **whenever it is finite** (the trivial upper bound by the vertex count suffices), and otherwise infinite. This qualification also applies to the simple degree-four example. The exact finite-source stabilization case in Sections 2--4 is unaffected, because it constructs binary divisors of every fixed rank.

## 6. Effective finite-window test for the source costs

Fix d,N. If a binary D of degree <=d emits N packets, normalize its firing potential as in Section 1. Apply the infinite-line affine-defect localization and partition its nonzero defects into finite clusters separated by long clean strips. The sum of their Laplacian charges is NQ. Every positive-charge cluster has charge qQ and gives a binary source by splicing. Any cluster with nonzero charge has initial or final chips; more generally every nontrivial cluster has nonzero difference delta and its interval length <=C(d_I+d'_I). The total initial mass is at most d and the total final residual mass is at most d, because their difference is NQ. Thus there are at most 2d nontrivial clusters, each of length <=2Cd. Their positive charges sum to at least NQ. Discard zero and negative clusters and translate the positive source witnesses to a single bounded window of length at most 2d times (2Cd plus a fixed separation constant), allowing each compact correction and all its hinge supports a bounded enlargement. Alternatively only the initial binary supports and affine transitions need be disjoint; concatenate the local slope transitions after adding the previous affine tail. Since local scripts have left tail zero and right affine tail, placing their transition windows in sequence and summing their translated scripts yields a global script with the same net slope and a bounded total transition window. The Laplacian is the sum of their disjoint local differences. Its initial binary degree is at most d, and its right tail is -q_total phi+K, with q_total between N and floor(d/Q).

The local scripts themselves can be enumerated finitely. For a normalized emitting potential f with zero left tail, negative integral right drift, and Lf=D-E, every edge difference is bounded by d+qQ (in fact d suffices): cut a superlevel set between endpoints, truncate at a clean affine cut in the tails, and use that its boundary flux through the truncated tail is at most qQ and its positive divisor mass at most d. Thus the finite transition-window values and the right intercept are bounded in terms of d and B using paths from a zero left-tail vertex. Enumerate these integer values and tail drift q between N and floor(d/Q). Check that Lf(v)<=1 at every vertex, its positive part has total degree <=d, and it vanishes outside the fixed transition window enlargement. The positive part is a binary divisor dominating the corresponding number of packets, with the negative part as residual. This is exhaustive by the preceding cluster construction. Therefore mu_N<=d is decidable, and if mu_N is finite it is effectively computable by increasing d.

## 7. Examples and relation to subcubic graphs

For the doubly edged cycle, Lf is even at every vertex. If Lf<=1 then Lf<=0 everywhere, so it cannot have positive net flux. Every finite binary divisor is frozen under legal firing except the full vertex divisor (which already has rank one), giving exact multiplicity-free gonality n. The all-ones divisor has no rank two, since it is effective but has no distinct effective equivalent divisor; higher binary gonality is infinite.

For the simple degree-four two-vertex-layer cycle, if the degree d<n/2 then at most d columns are occupied, so two consecutive layers are completely empty. Starting Dhar burning at one vertex of either empty layer burns both vertices of the adjacent empty layer, then both vertices of the original empty layer. Every vertex of either neighboring layer now has two burned neighbors, so burns even if it carries one chip. Propagation burns the entire graph, proving mfgon>=ceil(n/2). Conversely choose floor(n/2) independent layers of the cycle and place a chip on every vertex of the other layers. Every unoccupied vertex has four occupied neighbors, so firing the complement of that vertex legally sends chips to it. This gives mfgon<=2ceil(n/2). The infinite-cover source argument gives the same qualitative dichotomy: normalize f with left tail zero and negative drift right. Its finite maximum M>=0 is achieved, and the set of vertices attaining M is bounded above in column. At its last occupied column, every maximum vertex has two neighbors in the next column of strictly smaller integer value. Thus Lf>=2 there, contradicting Lf<=1. So mu_1 is infinite. Closely related unbounded-gap regular examples, including antiprisms, were already exhibited by Dean–Everett–Morrison (2023), Example 2.2 and Proposition 5.2; the contribution here is the general periodic source-cost classification, not the existence of a gap.

For subcubic covers, the threshold-two construction of [the three-halves theorem](../../cubic-multiplicity-free-gonality/im-results/subcubic-three-halves-agent46.md) yields bounded ordinary binary gonality from the bounded ordinary gonality. Section 5 then forces mu_1 finite. Hence every fixed-rank binary gonality stabilizes exactly at the local source cost above, with the bound mu_{tm+1}<=floor(3(tm+1)Q/2) for sufficiently large quotients. The ordinary and multiplicity-free eventual values need not coincide a priori; the local source cost is a concrete invariant isolating the remaining question.

## Status

The original regular-graph existence question has already been solved in the separate cubic dossier; this is a companion classification for all fixed one-dimensional cyclic voltage families. Novelty and independent verification pending. In the infinite-source case the rank-one dichotomy is unconditional; for higher rank, finiteness is not guaranteed and only the stated conditional linear order is claimed.
