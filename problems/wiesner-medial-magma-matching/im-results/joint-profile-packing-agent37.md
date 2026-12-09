# Joint histogram/profile packing certificates

Agent 37, 2026-12-09; #4298. Partial result, not a new original solution. Continue the seven-image order-17 residual rather than rerunning the earlier low-slack scan. This method also supports the six-image order-17/18 cases.

## Necessary domains and budgets

Use the notation of [A61](degree-profile-agent61.md) and [rank-local slack](rank-local-slack-agent61.md). Let A have a=n-m rows, let g be the heavy-indexed mixed matrix, and let R=floor((n-1)/2). The possible full A histograms V are the complete weak compositions of n into m parts subject to the known mixed-row overlap, coordinate capacity and individual Hall constraints. For each color z, let P_z be the complete sorted length-a nonnegative integral profiles with counts in the corresponding coordinate projection of V, the heavy-column nonzero constraints, I_z<=C=R*binom(a,2), and nonnegative reduced rank cost c_z<=T=2S0-L. Apply A61's necessary one-color cut (G) and parity-adjusted diagonal lower bound (D); write d_z for the resulting lower bound.

In an actual table, for h in V write X_zk(h)=1[h_z>=k]; for p in P_z write N_zk(p)=#{i:p_i>=k}. The chosen a histograms and the chosen profile of every color have the same threshold totals:
    sum_x X_zk(h_x) = N_zk(p_z).
Further, the three upper budgets are
    sum_z I_z <= C,
    sum_z d_z <= a,
    sum_z (c_z-2I_z) <= T-2C.
The last follows from A61's rank-local bound 2(C-I)+sum c_z<=T. This is stronger than treating each coordinate projection independently.

## Packing cuts for row histograms

Let h(Z)=sum_{z in Z} h_z. Use the A35 rectangle inequality: for any nonempty color subset Z and k=1,...,m, sum_x max(0,k-h_x(Z))<=ak-S_k(Z), where S_k is the sum of the k largest g_b(Z).

New packing constraints:
* For any nonnegative integral theta of mass R+1, at most one chosen h dominates theta coordinatewise. Otherwise two distinct rows overlap at least R+1, a contradiction.
* More generally, fix one nonempty subset from every proper complementary pair (we use all nonempty subsets not containing star 0). For each Z choose an integer interval [l_Z,l_Z+w] where w=n-R-1. At most one row can have all subset sums h(Z) in these intervals. Indeed the equal mass gives the same absolute differences on complementary subsets; hence for any two such rows max_Z(h(Z)-h'(Z))<=w. The maximum is exactly n-O(h,h'), by choosing the coordinates with h_z>h'_z. Thus O>=n-w=R+1. This strictly extends the available types of packing cuts, without requiring any new assumptions about the table.

## Exact separating certificate

Choose signed integral threshold potentials y_zk and nonnegative integral multipliers u for the three profile budgets and any finite collection of row cuts f_j with upper bounds b_j. Define
    F(h)=sum y_zk X_zk(h)+sum_{row j} u_j f_j(h),
    Q_z(p)=-sum_k y_zk N_zk(p)+u_1 I_z(p)+u_2 d_z(p)+u_3(c_z(p)-2I_z(p)).
Then every table satisfies the necessary inequality
    a min_{h in V} F(h)+sum_z min_{p in P_z} Q_z(p) <= sum_j u_j b_j.
Proof: take actual rows and profiles; the threshold terms cancel, and each upper budget is multiplied by a nonnegative coefficient. Replace the actual scores by their minima to obtain the inequality. A strict integer gap certifies exclusion. Empty necessary domains also certify exclusion. The proof is independent of the numerical optimizer used to find multipliers.

## Implementation and initial evidence

[Python engine](../sims/joint_profile37.py) enumerates all necessary domains, prices candidate integer certificates exactly, and uses SciPy/HiGHS only for discovery. A negative numerical solver result is never treated as proof. Its column-generation master adds violating row/profile columns, then separates rectangle, mass-(R+1), and interval cuts from fractional row selections. Floating multipliers are rounded and rechecked with integer minima; a fresh independent model verifies the resulting certificate before writing it. The overflow guard covers the integer matrix products. Profile generation uses A61's parity-adjusted diagonal necessary lower bound, not an assertion of simultaneous color realizability.

[High-stratum enumerator](../sims/joint_high_masks37.cpp) enumerates the 477 canonical configurations at S0=10,11,19,27 (229,233,14,1 respectively), including the four already excluded by A61. It uses the same heavy support-pair disjointness and nonstar canonical relabeling as A106/A61; unlike a full census it skips the settled low-slack strata. The sample [certificate](joint-profile37-sample.jsonl) is for mask (1,7,28,41,50,100,74), index 0 in this enumeration. Exact minima and integer gap 887 verify exclusion. The earlier local discovery implementation found 63 positive certificates (all rechecked by the vectorized engine); this sample is the first persisted example, not a claim that the full residual is excluded.

Replay from repository root:
    cd problems/wiesner-medial-magma-matching
    g++ -O3 -std=c++17 sims/joint_high_masks37.cpp -o /tmp/joint-high37
    /tmp/joint-high37 > /tmp/high37.txt
    python3 sims/joint_profile37.py --verify im-results/joint-profile37-sample.jsonl
    python3 sims/joint_profile37.py --input /tmp/high37.txt --out /tmp/certs37.jsonl --shard 0 --shards 8 --max-iters 100

Requires NumPy, and SciPy only for discovery. All input sizes are fixed to the stated finite cases. Full enumeration, rank-local and color cuts are analytic/computational, not end-to-end kernel checked. The residual cases and [17,25] interval remain open; no original-count increment.
