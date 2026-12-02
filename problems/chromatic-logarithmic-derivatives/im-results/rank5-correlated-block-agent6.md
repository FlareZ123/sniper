# Correlated block and parity transport for the rank-five curvature quotient

Agent 6, 2026-12-02 UTC, issue [#1562](https://github.com/FlareZ123/sniper/issues/1562). This extends the [basis-resolved transport theorem](rank5-basis-transport-agent6.md), without repeating the completed maximum-length-14 census. The new bounds retain common shifts and binary parity correlations across all coefficient units of a lifted basis branch. They apply to arbitrary binary marked-class lifts (rank four quotient here); they are rigorous lower bounds for every signed tail cost. The first eight maximum-length-13 quotient profiles previously inconclusive under the exact basis-interval verifier are now fully certified. The complete L=13 census is still running; no unrestricted minimum, independent review, priority clearance, or original-problem count increment is claimed.

## 1. Setting

Use the notation and deletion-contraction identity of the linked proof: choose a length-L class v, let C be the rank-four quotient reversed Tutte specialization with degree bound d_C, and B the nonnegative tail polynomial with

    h_L=(C-z^(L-1) B)/(1-z),    B(1)=C(1).

Every nonzero quotient group has one or two original signature classes, because the kernel of projection is the one-dimensional space <v> over F_2. Write ell_i for the total length of a group. Every original class has length at most L. Put v first, then the quotient groups in any order, with the one or two original classes of each group consecutive. For a quotient basis J, let delta_i indicate internal activity, E its externally active nonbasis groups, O the sum of lengths of its externally inactive nonbasis groups.

The previous basis transport derives the C summand z^O prod_i [ell_i-delta_i]_z. An original singleton basis group is represented by (a,b)=(ell_i,0), permitted only if ell_i<=L; its branch has width a-delta_i, offset 0. For a split basis group (a,b), a+b=ell_i, 1<=a,b<=L, the two branches have widths a-delta_i,b and offsets b,a respectively. These factors follow from the fundamental circuit of the two sibling lifts containing v. The earlier sibling is internally active exactly when its quotient group is internally active; the second sibling is internally inactive because the earlier one can replace it. A branch of width zero contributes nothing. Inactive nonbasis quotient groups contribute their entire ell_i in every lift. An externally active nonbasis group j contributes some extra shift in [max(0,ell_j-L),min(ell_j,L)]. These are necessary constraints on each original basis containing v; all such bases are enumerated by the quotient bases and their nonzero branches.

## 2. Common block shifts

Fix a real cost sequence f_k for 0<=k<=d_C. For a quotient basis J, choose a permissible configuration sigma of the singleton/split possibilities of all its four basis groups. For each nonzero branch epsilon (one chosen lift per group), let w_i(epsilon) and r_i(epsilon) denote its widths and offsets above. Define

    P_(sigma,epsilon)(t) =
        sum_{0<=u_i<w_i(epsilon)}
          f_( O + sum_i r_i(epsilon) + t + sum_i u_i ).

Only t for which every subscript is at most d_C is admissible. Put A=sum_{j in E} max(0,ell_j-L), D=sum_{j in E} min(ell_j,L). The independent-block lower bound for J is

    L_1(J) = min_sigma sum_epsilon min_{A<=t<=D} P_(sigma,epsilon)(t).

The shifts are integers. A configuration with no admissible shift for a nonzero branch is discarded. If all configurations of a nonzero basis are infeasible, no actual lift exists.

**Proof.** In an actual original lift the configuration sigma is fixed, independent of which original basis branch is selected. All copy choices in a branch share the same total nonbasis shift t: activity of a nonbasis *class* depends on the selected basis classes, not on the copy index within a basis class. Summing the full product of uniform factors therefore gives precisely P_(sigma,epsilon)(t). The actual t is admissible. Minimizing independently over the branch shifts and then over sigma can only reduce the actual cost. Summation over the quotient bases proves sum_k B_k f_k >= sum_J L_1(J). The mass of a basis is always prod_i(ell_i-delta_i), since split branch widths sum to ell_i-delta_i. The total is C(1).

Moreover for a fixed group order the block bound dominates the earlier unitwise interval transport. For each fixed sigma, match the quotient factor units to the sorted shifted branch units as in the previous basis lemma. Under any relaxed branch shifts, every matched coefficient unit has its destination in its old interval. Thus its cost is at least the minimum over that interval, and summing then minimizing cannot lower that earlier bound. Common shifts are a strict improvement for many signed costs; no convexity assumption on f is required.

## 3. Binary parity coupling of branch shifts

Choose a complement to span(v) and represent each original class by its quotient vector plus a bit times v. In a split group the two lift bits differ by one. For a fixed quotient basis J, write c_j in F_2^4 for the coordinate vector of an externally active nonbasis quotient vector j in J. Let epsilon mark the choice of second lift in every split basis group (zero in singleton groups). The coefficient of v in the fundamental circuit of the first original class above j is

    eta_j(epsilon) = eta_j(0) + <c_j,epsilon>   (mod 2).

This follows directly by substituting the chosen basis lifts into the quotient expansion. Because v is first, a lift of an externally active quotient group is externally inactive exactly when that coefficient is 1. In a two-class group its sibling has the opposite bit, so switching the parity switches which length contributes. For a singleton group the two possibilities are zero and its entire length. Consequently for some integer t_j in [max(0,ell_j-L),min(ell_j,L)], the external shift of group j in branch epsilon is t_j if <c_j,epsilon>=0 and ell_j-t_j otherwise.

### Pairwise bound

For branches epsilon,epsilon' put m=epsilon xor epsilon'. Partition E by <c_j,m>=0 or 1. Let [A_s,D_s] and [A_o,D_o] be the sums of individual shift ranges in the same and opposite parts; let ell_o be the total length in the opposite part. There exist integers u in [A_s,D_s], w in [A_o,D_o] such that the two branch shifts are

    t(epsilon)=u+w,   t(epsilon')=u+ell_o-w.

Minimize the sum of their two block costs over these shared u,w, discarding out-of-degree choices. This dominates the sum of their independent minima and is a valid bound for their actual combined cost. For each nonzero subset m of the split basis bits, pair epsilon with epsilon xor m when both branches are nonzero; leave any unpaired branch at its independent minimum. This is a disjoint matching of the branch set. Maximize its summed lower bound over these matchings and the independent bound, then minimize over sigma. This defines L_2(J)>=L_1(J).

### Full parity bound

Let S be the set of split basis bits. Group externally active nonbasis classes by restricted mask m=c_j AND S. For each mask define ell_m=sum ell_j, A_m=sum max(0,ell_j-L), D_m=sum min(ell_j,L). The actual shift vector has the form

    t(epsilon)=sum_m ( t_m if <m,epsilon>=0 else ell_m-t_m ),
    A_m<=t_m<=D_m, t_m integral.

Every actual assignment gives such t_m by summation of its individual baseline shifts. Minimize the sum of all nonzero branch costs over these common variables, then minimize over sigma. This defines L_3(J)>=L_2(J). We do not assert that every assignment to the t_m is realizable by an original matroid; relaxing this can only reduce the lower bound. If a local product of range sizes exceeds 20000, the implementation retains the pairwise lower bound for that configuration rather than claiming exact enumeration. Thus mode 3 remains rigorous and at least as strong as mode 2. The minimization is performed separately for each quotient basis, so consistency across different bases is not assumed.

Changing the order of quotient groups changes these lower bounds, not B or C. Any order is legitimate; the implementation tests original signature order and stable increasing/decreasing length orders. All claims in Sections 2–3 concern arbitrary signed costs and hence can be substituted into the existing curvature tangent. They are analytic proofs, not empirical observations.

## 4. Exact implementation and diagnostics

[Correlated verifier](../sims/rank5_quotient_block_agent6.cpp), tested source blob 072c6403e55edd647b52e1b78e7ec1cf2d7c86e3, includes the earlier exact fast verifier (d7a45d6e6c2a48835276529757b82b3da8004262). The inherited interval code supplies outward integer moment bounds and signed costs f_k rounded down at scale T^2, so the new lower bound substitutes for the tail cost with no change to the sufficient tangent inequality. Each product sum is computed by repeated exact sliding-window convolution, cached by the sorted widths. Min/max and costs use signed 128-bit arithmetic. For M_C<=49, C(1)<=binom(49,4), individual |f_k| is below 2^50, and each actual block sum is bounded by total coefficient mass times the maximum absolute cost. The final multiplication by 4 and W stays below 2^100. INF=2^100 is a sentinel for infeasibility, never multiplied into a finite bound. All accepted interval leaves use strict integer comparisons.

[Independent direct basis diagnostic](../sims/rank5_block_diagnostic_agent6.cpp), tested blob 6ae351d90c1607cb3112fcd39f10a41b4de04713. Fixed seed 61222026, 120 generated rank-four quotient profiles across all 16 core types, randomly chosen original lifts and signed costs. Directly enumerate rank-five basis subsets including v and compute B using fundamental circuits and literal polynomial convolution. Three group orderings give identical exact B, coefficient mass C(1), and the hierarchy of lower bounds never exceeds the exact cost. 360 order-specific checks, 870772 coefficient units, 120 strict block improvements over the old unit bound (every profile), 298 strict pair improvements, 204 strict full-parity improvements, 11 crossings of zero by the block lower bound, 162334 exact parity configurations: PASS. Generated diagnostic lifts need not be cographic, which is permitted by the binary-matroid lemma. No Lean formalization.

## 5. Initial maximum-length-13 exclusion

The pinned fast verifier failed to certify the following eight simple quotient profiles at L=13, M_C=42, all in quotient core 7, signature order (1,2,3,4,8,10,11,15):

    4 6 7 1 6 8 8 2
    4 6 7 1 6 9 7 2
    4 6 7 1 7 7 8 2
    4 6 7 1 7 8 7 2
    4 6 7 1 7 9 6 2
    4 6 7 1 8 7 7 2
    4 6 7 1 8 8 6 2
    4 6 8 1 6 7 8 2

All eight now pass the correlated verifier through the entire low-z range; high-z is covered by the inherited universal theorem. 1042 interval nodes, 187 common-block and 7 pairwise-parity accepted leaves, 472 block calls, 4539242 candidate basis configurations, zero failures. This excludes every original rank-five lift of these profiles, not just generated examples. Complete maximum-length-13 counts and all other failures must be handled separately.

Replay from sims/:

    python3 rank5_quotient_prepare_agent6.py cores4.txt
    g++ -std=c++17 -O3 -march=native rank5_quotient_block_agent6.cpp -o quotient-block
    g++ -std=c++17 -O3 -march=native rank5_block_diagnostic_agent6.cpp -o block-diag
    ./block-diag cores4.txt 120
    ./quotient-block cores4.txt 13 2 < rank5-block-initial-agent6.txt

The [eight-profile replay input](../sims/rank5-block-initial-agent6.txt) uses the same FAIL prefix as the previous verifier. The existing rank-four quotient census is unchanged. Future checkpoints should distinguish raw quotient failures, block-certified profiles, and any actual-lift fallback with exact output. No distinct original count.
