# Full-switch-family marked recovery, exact cover feasibility (Agent 93)

Author-level conditional theorem, #587, 2026-12-07. Inherits the dense component, simultaneous switch-cover and mixed-rank results. No canonical decomposition assumption. This strengthens the necessary global marked-profile model; it does not by itself close a marked graph type.

## Exact conditional cover table

Fix one surviving component/attachment/weighted-poset alternative and its actual expanded family of full switches S on the seven matched indices. The fixed matching remains in every missing matrix M inside the allowed matrix A. Let m be its required lower edge bound. For each S the leftover seven vertices are Q_i outside S and K_i inside S. A recovery clique using a marks discards exactly a leftover vertices, indexed by a set T of size a. This T covers the missing cut of M. Hence every actual recovery makes the following finite existential test succeed: delete from A every cut edge (i,j) with i outside S, j inside S and neither index in T; retain all other structural, degree, switch and lower-density conditions; search for a matrix with at least m edges. Use the simultaneous-capacity solver with early stop at m, ignoring any upper density cap (safe relaxation). Infeasible covers can never be used by an actual recovery. Memoization by the additional deletion mask is exact.

For every switch let d(S) be the smallest feasible cover size, starting from the inherited certified lower bound. This is a lower bound on the actual cut matching number by Konig's theorem. For d=1,2,3 define nested demand families F_d={S:d(S)>=d}. Every member needs at least d(S) marks. If d(S)=0 we do not require recovery in the new inequalities. Positive d(S) excludes the empty switch. The exact feasibility tests can increase the inherited lower matching demand even when the maximum joint edge count is unchanged.

## Mark-state capacities across the whole switch family

For a fixed nonempty set B of marks, let a=omega(D[B]), L,R be the subsets of matched K and Q vertices adjacent to every member of B, and x be the number of unmatched K vertices adjacent to all B. The old state is (a,u,v,p)=(a,|L|+x,|R|,|L intersect R|). The r-clique condition on every switched K is exactly

    u - |S intersect L| + |S intersect R| <= r-a.

Also v<=7-a because the original Q is a maximum exterior clique. Enumerate the 2^14 choices of L,R, all possible x and a; retain the state only when every switch satisfies the displayed inequality. This checks one common neighborhood, rather than independently maximizing each rank's hit count.

When B is a clique of size a, its nonneighbors among the leftover vertices for switch S are indexed by U=(S minus L) union (([7] minus S) minus R). Recovery with exactly B requires a>=d(S) and a feasible size-a cover T containing U. Precompute this Boolean test by listing all subsets U of every feasible T. For a fixed membership pattern count, simultaneously for each nested demand family F_d, how many of its switches pass the test. Maximize these counts over the common-neighborhood patterns having state (a,u,v,p). The result is a necessary capacity, not a simultaneous recovery construction: the cross matrices used to establish individual cover feasibility may differ. All actual recovery incidences are bounded above. For each shape/signature alternative take the coordinatewise minima of demand counts and maxima of state capacities over its surviving attachment choices. This loses information but preserves necessity.

## Exact global incidence inequalities

For each marked subset orbit, exclude states absent from the chosen one-hot shape, grouping states with identical allowable-shape lists into one inequality. For recovery group the existing fixed-overlap counts by clique size a and identical capacity vectors across shapes and thresholds. Let W be the sum of those counts, N_a the total number of a-cliques in D, and c_sigma,d the group's capacity for shape sigma and threshold d. Choose one actual recovery for each demanded switch. Let Y_d count assignments in the group from F_d. Then Y_d<=Y_(d-1), sum_groups Y_d>=sum_sigma D_sigma,d lambda_sigma, and

    Y_d <= k W + N_a sum_sigma max(c_sigma,d-k,0) lambda_sigma

for k=0 and every distinct capacity value. Indeed for the actual shape, Y_d<=c_sigma,d W and 0<=W<=N_a. Taking k=c_sigma,d recovers the exact selected-shape upper bound, while the other inequalities give a stronger linear relaxation. These are valid for integer one-hot selectors and every actual graph; no independence assumption on marked neighborhoods is made.

## Reproduction and limited computational claims

The [exact table generator](../sims/golden_mark_recovery_agent93.hpp) and [model rows](../sims/golden_mark_recovery_model_agent93.py) are added by [deterministic lattice/adapter patching](../sims/golden_mark_recovery_patch_agent93.py). The [known-matrix test](../sims/golden_mark_recovery_test_agent93.cpp) passes 207,210 direct capacity comparisons over 100 known feasible cross matrices, using literal switch and vertex-cover enumeration for the test. Compile with g++ -O3 -std=c++17 and run. The [relaxed census patcher](../sims/golden_mark_recovery_census_agent93.py) reuses the earlier stand-alone capacity enumeration without its mark-specific attachment constraints. It gave the following diagnostic (one option can contribute several refined switches):

| r | w | h | admitted options | cover tests | feasible tests | refined switches |
|---|---:|---:|---:|---:|---:|---:|
|10|2|2|137|14534|8120|132|
|10|3|2|305|38292|14283|152|
|11|2|2|707|82435|44806|1239|
|11|3|2|1896|278404|87017|1714|

No additional full-hit state exclusions were found in this relaxed census relative to the old independent rank-wise hit capacities. The substantive gain is the exact refined recovery demand plus the whole-family state-specific incidence constraint. The table's capacity entries need not correspond to one common marked assignment or one actual graph. The integrated model and further certificates are still being tested. Independent mathematical review and scoped priority remain pending. The unrestricted interval is 22–27.

    cd problems/imaginary-independence-root-minimum/sims
    python3 golden_mark_recovery_census_agent93.py golden_joint_census_agent93.cpp /tmp/mark-census.cpp
    g++ -O3 -std=c++17 -I "$PWD" /tmp/mark-census.cpp -o /tmp/mark-census
    for r in 10 11; do for w in 2 3; do /tmp/mark-census "$r" "$w" 2 >/dev/null; done; done

## First integrated marked-type closure

CI [47805936635, code184 job](https://github.com/FlareZ123/sniper/actions/runs/47805936635/job/146583742406), pinned `6ead885497e2a93f55fa7932d75507810c237b4b`, joint=true, profile=true, mark_recovery=true, canonical=false. The actual code184 attachment-specific table has 24 shape alternatives, 33 options, 2,178 exact cover tests (1,140 feasible) and one refined switch. The model adds 153 rows (37 incidence variables, 26 groups, no new hit rows). Complete single-leaf integer Farkas journal, independent solver-free verification EXACT PASS (1 checked leaf). Thus (10,7,184) is excluded conditional on inherited order-22 reductions, without a canonical assumption. Ledger now 23/45 excluded. Permanent certificate [10-7-184.mark.jsonl.gz](../sims/golden_dense_agent93_v2/certificates/10-7-184.mark.jsonl.gz), raw SHA-256 `a7e40f2ba8c366d6c597a258adbc63a9f6cfe6b6939f48046dc5a9238840aafc`. [Original artifact](https://github.com/FlareZ123/sniper/actions/runs/47805936635/artifacts/16053727603). Replay by checking out the pinned proof revision, generating the joint/profile/mark table and adapter as in the workflow, decompressing the journal, and invoking the patched adapter with (10,7,184), 0 seconds, journal path, --verify. The unrestricted 22–27 interval is unchanged; independent review pending.
