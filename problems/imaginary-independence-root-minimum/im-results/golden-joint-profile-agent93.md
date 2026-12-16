# Joint-cover and degree-conditioned mixed-clique envelopes (Agent 93)

Author-level conditional theorem, #587, 2026-12-07. Refines the [simultaneous capacity theorem](golden-joint-capacity-agent93.md) and its earlier [shape-conditioned envelopes](golden-dense-shape-lattice-agent93.md). This is a new necessary-condition construction on all mixed ranks, not a proof of a new full marked-type exclusion. The unrestricted interval remains 22–27.

## Cover-frontier disjunction

For a fixed attachment-specific allowed missing adjacency A and its compulsory matching, let M be any actual missing matrix with m_min <= |M| <= m_max. For each full switch S, the recovery requirement says that the removed edges A minus M contain one of the masks D(S,C), one for each permitted w-vertex cover C of its complementary cut. Starting with the singleton frontier {empty}, conjoin each cut by taking all unions of old frontier masks and its cover deletion masks. Keep only inclusion-minimal masks. Every actual A minus M contains some surviving frontier element, by induction: it contains an old element and a suitable mask from the next cut, hence their union and any minimal element below it. An element may be dropped if the surviving maximal matrix violates a component lower edge bound, exact reachability, designated-arc requirement, or density floor, all upward-monotone in live edges within A. If the frontier would exceed the implementation's cap, discard the whole next conjunct and retain the previous frontier; never truncate alternatives. This relaxes rather than strengthens the requirement. In the local census no cap was reached.

Each frontier element fixes a new maximal matrix A'. In the following, condition on a selected set H of exactly h high-present-degree Q rows and one selected high-present-degree K column j. The earlier theorem guarantees at least one such choice (h=1 or 2), and we enumerate all. The missing-degree caps are r-6 on selected Q rows, 3 on the selected K column. Row deficits and column deficit have at most one removable overlap per selected row. Subtract their combined lower deletion bound separately within/outside the large component. A choice is impossible if its resulting edge capacity violates any inherited lower bound.

## Lower and upper common-degree intervals

For a nonempty Q subset S of size s, set V to the union of A' missing neighborhoods of rows in S minus H, together with the compulsory diagonal columns of rows in S intersect H. Selected rows have at most d=r-7 additional missing edges each. For one selected row i in S, the number of additional distinct missing columns is at most min(d,|A'_i minus V|). For two selected rows, set X=A'_i minus V and Y=A'_k minus V. The exact maximum number coverable is

    min(|X union Y|, 2d, d+|X|, d+|Y|).

The four upper bounds are obvious; equality follows from the capacity-d two-row bipartite matching max-flow/min-cut formula (or assigning exclusive columns first, then common columns). For no selected row the additional maximum is zero. Therefore r minus |V| minus this maximum is a lower bound on the common *present* degree of S. The transpose bound with one selected K column is analogous; if it is matched, its compulsory diagonal uses one of its three missing slots, and if unmatched it has all three slots.

For an upper bound, let d0 be the common present degree forced by A'. To gain t further common columns requires removal of every live missing edge incident to S at those columns; the costs of distinct columns are disjoint, and the sum of the t cheapest costs is a lower deletion bound. A selected Q row outside S must still incur its entire degree deficit, while a selected row inside S can save at most t of that deficit in this rectangle. These additional row losses are disjoint and outside the rectangle. Add them to the cheapest-cost lower bound. If the sum exceeds |A'|-m_min, t is impossible. The largest surviving t gives upper common degree d0+t. This strengthens the earlier cheapest-column upper bound by retaining the common choice of high-degree rows.

## Exact interval moment lemma and two orientations

Let integer variables d_i lie in intervals [l_i,u_i], and impose sum d_i >= L. The minimum of each binomial moment sum C(d_i,k) is attained by starting at all lower bounds and repeatedly increasing a smallest nonsaturated current degree until the first-moment requirement holds. Indeed each interval contributes a nondecreasing list of marginal costs C(d,k-1); choosing the cheapest available marginal at each step is optimal, and selecting a smallest current degree chooses a cheapest marginal simultaneously for every k. Equivalently, sorting each interval's increment positions by their current degree and taking the required number produces a feasible prefix selection and a minimum cost. The threshold minimum for count(d_i>=k) is separate: count all forced high intervals, maximize the sum with all others kept below k, and, if necessary, add the largest gains u_i-k+1 until L is achievable. Both formulas use only integers, and an impossible first moment is detected by sum u_i < L.

Apply this to the Q-subset common-degree boxes at every rank s and to the transposed K-subset boxes. F(s,k) equals sum over s-subsets of Q of C(common degree,k), and also sum over k-subsets of K of C(common degree,s). T(s,k) counts the s-subsets with common degree >=k. The first moment on the Q rank-s side is F(s,1); on the K rank-k side it is F(1,k). Start with the total present-edge lower bound (including the selected row/column loss bound). Improve F(s,1) by the K degree box, then F(s,k) and T(s,k) by the Q boxes; improve F(s,k) again through the K boxes using the new F(1,k). All these are necessary interval relaxations, not assertions that their extremal assignments coexist. Also T(s,k)>=ceil(F(s,k)/C(r-s,k)) by the fixed matching. Intersect with the old forced-present/single-optional-edge lower and cheapest-column upper envelopes. A contradictory coordinate safely excludes the conditioned option. Finally take componentwise minima/maxima over all surviving frontier and degree choices, then over all attachment choices at each (mark code, rank signature, component shape). This retains every actual matrix and never weakens an old envelope.

## Local exact replay

[Header](../sims/golden_joint_profile_agent93.hpp), [known-matrix and interval-moment test](../sims/golden_joint_profile_test_agent93.cpp), [standalone relaxed census patcher](../sims/golden_joint_profile_census_agent93.py). The test enumerates all integer interval assignments for 1,500 deterministic random boxes, obtaining 82,075 exact moment/threshold comparisons; it also checks all fields against 1,000 known feasible matrices. Both PASS. In the relaxed geometry, before attachment-specific intersection, compare against the original per-option forced-present/single-edge and cheapest-column bounds using the same joint missing-edge capacity:

| r | w | h | joint-admitted options | gain lower | gain upper | frontier masks | selected degree pairs |
|---|---:|---:|---:|---:|---:|---:|---:|
|10|2|1|144|64|57|767|29284|
|10|2|2|137|81|78|760|53568|
|10|3|1|312|33|14|312|11954|
|10|3|2|305|50|35|305|23249|
|11|2|1|707|383|369|5577|305501|
|11|2|2|707|402|385|5577|692958|
|11|3|1|1896|26|0|1896|99162|
|11|3|2|1896|45|16|1896|229581|

No additional options are excluded in this relaxed local test; the substantive gains are stronger rank-moment bounds. The table counts options with at least one tightened field, not necessarily different rank signatures. The original model remains necessary and is not changed by the diagnostic.

    cd problems/imaginary-independence-root-minimum/sims
    g++ -O3 -std=c++17 golden_joint_profile_test_agent93.cpp -o /tmp/profile-test
    /tmp/profile-test
    python3 golden_joint_profile_census_agent93.py golden_joint_census_agent93.cpp /tmp/profile-census.cpp
    g++ -O3 -std=c++17 -I "$PWD" /tmp/profile-census.cpp -o /tmp/profile-census
    for r in 10 11; do for w in 2 3; do for h in 1 2; do /tmp/profile-census "$r" "$w" "$h" >/dev/null; done; done; done

[Integrated deterministic patcher](../sims/golden_joint_profile_patch_agent93.py) applies after the joint capacity patcher, preserves the TSV schema and intersects both bounds per option. It caches the conditioned calculation per (h,m_min,m_max). The exact marked-type CI uses profile=true and joint=true; historical replay remains available with profile=false. Integrated comparison and any additional Farkas closure must be reported separately. Independent mathematical review and scoped priority pending; no additional original count.

## Integrated exact closure (2026-12-07)

[CI run 47803109129](https://github.com/FlareZ123/sniper/actions/runs/47803109129), pinned commit `8270e0631e78d5beddcf7d716ba03a6991d0ae0b`, joint=true, profile=true, canonical=false, regenerates the strengthened model. For r10 the comparison is 903→903 shape alternatives, **636** changed profiles, 1,126 option-level lower gains and 225 upper gains, with no frontier cap. For each of codes 29 and 58, 19/23 shape profiles change. The full marked types (r,q,e)=(10,7,29),(10,7,58) are impossible under the inherited order-22 reductions: each journal consists of one exact Farkas leaf, and the separate solver-free verification reports one checked leaf and EXACT PASS. Code 29: [job](https://github.com/FlareZ123/sniper/actions/runs/47803109129/job/146574011559), [artifact](https://github.com/FlareZ123/sniper/actions/runs/47803109129/artifacts/16052312421), raw journal SHA-256 `136e4c2c4726102cbae15fd73bcc224e2311fbf64b876fdc8417ef976584bdf3`. Code 58: [job](https://github.com/FlareZ123/sniper/actions/runs/47803109129/job/146574011610), [artifact](https://github.com/FlareZ123/sniper/actions/runs/47803109129/artifacts/16050709620), raw journal SHA-256 `09509bb1451d1cd18deb4cc77fb45fee859f64c0a346bb40bd616e24440b4bd5`. These are two new full marked-type exclusions, bringing the ledger from 20/45 to 22/45. The unrestricted 22–27 interval and original problem count are unchanged; independent review pending. Other jobs are not counted without full exact replay.

Permanent exact journals: [10-7-29.profile.jsonl.gz](../sims/golden_dense_agent93_v2/certificates/10-7-29.profile.jsonl.gz) and [10-7-58.profile.jsonl.gz](../sims/golden_dense_agent93_v2/certificates/10-7-58.profile.jsonl.gz). These are deterministic gzip compressions of the original journal bytes downloaded from the respective Actions artifacts; their raw SHA-256 values are above. Replay by checking out the pinned proof revision, building the joint/profile lattice as specified by the workflow (no mark-recovery rows), decompressing a journal to a local file, and invoking the original dense adapter with r=10, q=7, e=29 or 58, 0 seconds, journal path, --verify. Both artifacts report exact replay PASS; no numerical LP optimizer is needed for certificate verification.
