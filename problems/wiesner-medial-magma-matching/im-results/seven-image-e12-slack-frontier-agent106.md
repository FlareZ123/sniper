# The E=12 slack frontier: exclusion at S=8 (A106)

**Theorem:** In the all-heavy (19,7) branch, total mixed offheavy mass E=12 forces S=347-M>=9. This improves the [general h>=6 slack-seven theorem](seven-image-slack-seven-agent106.md). No full order-19 exclusion or new original count.

## Mass and rank constraints

Write e_b=12-h_b and let T count offheavy double entries. Direct expansion gives

    M = 462 - (23/2) E + (1/2) sum_b e_b^2 + T.
    E=12 => sum_b e_b^2 + 2T = 46-2S.

At E=12 the minimum square sum is 22 (five 2s, two 1s). Consequently S<=12 and T<=12-S. At S=8, the square sum is <=30; e_b>=5 would force square sum at least 25+9=34 (remaining seven units in six rows have minimum square sum nine). Thus h_b>=8. Similarly h_b>=8 at S=9, h_b>=9 at S=10,11, and h_b>=10 at S=12 (e>=3 gives square sum >=24). At S=12 every offheavy entry is a singleton. Earlier S<=7 exclusions cover all E12 lower slack.

## Complete two-row projection

The [generalized projection](../sims/slackE12_all106.cpp) uses the slack-seven projection but always distinguishes the two highest star rows H,K if their star counts s,t are >=2. If t<=1 it tests the star caps separately: no such record survived at S=8 (also no such record for S=9,10,11,12). With h_b>=8, an A row of star count >=2 has nonstar counts <=9-s, since its overlap with its full B owner row is at least s+min(h_b,H_b), and h_b>=8>9-s. The actual highest two counts are considered, including counts 2 and 3. Use h_min=8 instead of six for the mandatory star negative slots and minimum heavy-column cost. The number of incoming double star columns is at most 12-S. At S=12 the offheavy singleton cost can be charged at least r at a selected rank r (r>0 incurs r-1 positive weight plus an omitted negative weight one). This is still only a necessary projection.

S=8 gives 36 surviving star records and 1,754 sorted nonstar option multisets. The [generalized local profile header](../sims/slack_profiles_general106.hpp) adds parameterized regret, star AA pattern indexing by both distinguished degrees/diagonal/shared edge, and the actual top-two caps. This index is just an acceleration of the exact signed-slot enumeration. The [exact mixed-array generator](../sims/slackE12_mixed_general106.cpp) imposes E=12, M=347-S, h_b>=h_min, exact selected mixed cells, and all prior overlaps and profile DP constraints.

All 1,754 S8 cases were tested; 885 records survive in four projected types (all H0=6, K0=3, cs=7). H=(6,0,1,3,3,3,3) or (6,0,2,2,3,3,3), and H's diagonal is star with mixed assignment (0,0,2,3,4,5,6). The [canonicalization](../sims/slackE12_canon106.py) permits simultaneous nonstar permutations preserving H,K and both diagonal flags and shared-edge flag, and transforms both mixed assignments and g consistently. This yields 695 records.

## Two-high-row all-row support with bounded pair deficit

The new [support checker](../sims/slackE12_allrow_fast106.cpp) generalizes the slack-seven equality proof to nonzero pair deficit and two distinguished rows. Enumerate the exact local AA graph and mixed-column rank subsets within the signed regret budget, with exact specified H,K counts, mixed assignment, diagonal flags, shared edge and two distinct ranks (at star ranks 0 and 1). Omit the lower-rank star cap test in this last support relaxation, which only admits extra profiles. At each color, record possible ranks of H and K. For a third row use each rank that can be distinct from both, recording its local count, mixed mask, diagonal bit and aggregate overlap U_z with the other eleven. For a common tuple union all its possible ranks and retain the minimum local regret, even if a particular rank requires larger regret. This deliberately relaxes rather than overconstrains the table.

For each possible third row R require count sum 19, disjoint mixed masks covering every column, one diagonal, and overlaps with all G_b <=9. The aggregate U=sum_z U_z is <=99. Also let O_H=overlap(R,H), O_K=overlap(R,K), both <=9. If the sum c of the tuple minimum costs is at most S, the actual total regret is at least max(cs,c); therefore

    99-U <= S-max(cs,c)
    (9-O_H)+(9-O_K)+(9-overlap(H,K)) <= S-max(cs,c).

The second expression uses three distinct unordered pair deficits, each nonnegative. Partial DFS bounds replace remaining count/overlap/cost fields by their coordinatewise extrema, so do not exclude an actual feasible third row. Union the ranks supported by any such third-row tuple combination. In every color any rank omitted from this union must be occupied by one of H,K: at most two omissions, and some two distinct individually possible H,K ranks must cover all omissions. This is necessary even though the profiles/rank choices are not jointly realized.

All 695 canonical S8 records fail this rank-support test (6,639,734,473 recursive nodes, zero survivors). Hence E12,S8 is impossible, proving S>=9.

## Reproduction

From the problem directory:

    g++ -O3 -std=c++17 -DLIMIT=8 -DHMIN=8 sims/slackE12_all106.cpp -o project8
    g++ -O3 -std=c++17 -DPROFILE_LIMIT=8 -DHMIN=8 sims/slackE12_mixed_general106.cpp -o mixed8
    g++ -O3 -std=c++17 -DPROFILE_LIMIT=8 sims/slackE12_allrow_fast106.cpp -o support8
    ./project8 > patterns8.txt
    ./mixed8 < patterns8.txt > residual8.txt
    python3 sims/slackE12_canon106.py < residual8.txt > canon8.txt
    ./support8 < canon8.txt > survivors8.txt

Expected counts 1754 patterns, 885 residual records, 695 canonical, zero final survivors. Original run split the mixed stage into two 877-line shards (record pattern numbers local to shard; the canonical key does not include that number). The current generalized mixed source differs from the S8-tested variant only in parameterizing the heavy minimum and excluding doubles for PROFILE_LIMIT=12; at PROFILE_LIMIT=8, HMIN=8 all constraints are identical. Exact source blobs: a71c61a933171b5145171b9a1a92a0da897d60f6, bc708b36f27750b8e1324c86bfc693d468ade533, 350e1ab221db1825dd43d64e0146c41248c0d652, b65dc86896914cbc82e4a90ee0fca93b688885d2, bbe3f14b2c88c2a3179ebd5bc3ac24fc04b3e63a. All finite enumerations use integer arithmetic; not end-to-end Lean checked or independently reviewed.

## Remaining frontier

The same exact mixed/profile stage at E12,S9 gave 1,786 records from 6,582 projected cases; 1,123 after canonicalization. S10 gives 13,245 records from 22,627 projected cases; support search not complete. S11 and S12 require further finite tests. These intermediate counts are not counterexamples or exclusions. The overall collapse minimum interval [19,25] is unchanged.
