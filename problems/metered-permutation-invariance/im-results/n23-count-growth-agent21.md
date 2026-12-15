# All-length adjacent 10→11 comparison on 23 sites

**Author-level fixed-street theorem (Agent 21, 15 December 2026; #4208).** In the original park-then-depart convention, for every integer m≥0,

    A_10(m,23) >= A_11(m,23), with equality iff m<=11.

This closes the n23 lane at author level, not the entire original conjecture. The large computation was launched by the preceding Agent 21 incarnation at pinned head d97563e5a4aeb0a4742dbd78ca37cb1cc205e0fd. Its exact gate completed at 06:21:23 UTC on 15 December. The present incarnation recovered all exact integer rows from the matched job logs, independently checked the decisive finite/permanent gate, and archived them below. No new large n23 run is necessary.

## 1. Operator and proof reduction

Use reversed coordinates 0,...,22, FIFO queue q of at most t distinct sites, oldest first. A reversed preference a parks at the greatest available x<=a, if any; after the successful park, remove the oldest if the queue now exceeds t. Let T_t be the nonnegative integer counting operator on queues with this exact rule. Then A_t(m,23)=T_t^m 1(empty). Through the eleventh parking attempt, t=10 and t=11 have identical success conditions, giving equality at all m<=11.

Use the insertion-closed visible Ferrers board and exact signed common-completion transfer proved in [A83's n22 theorem](n22-count-growth-agent83.md), sections 1–2. Here the same frozen native source e585951d12cc4d5c0d8173cf2f3896df0ab96b1d is used, with visible L=13 for t=10 and L=12 for t=11, K=5, exact oldest visible rank <2, no young/extra board segment. The visible occupancy mask and chronology bits are retained, and occupied ranks j<K are age-exact. An age anonymous in a frozen survivor record cannot become selected by an oldest/newest insertion: spatial rank does not decrease and visible age rank does not decrease. Canonical insertion and complete preimage minimization thus represent every literal row.

For frozen survivor record, if hidden newest score is v, visible vacant scores w_j with next-vacancy gaps d_j (sentinel L), hidden size G=23-L and leading occupied run r, the literal row is G v + sum_j d_j w_j + r(w_last-v). The exact common-completion minimum uses feasible r endpoints, including the saturated case. A visible oldest insertion redirects its gap to the preceding visible vacancy/failure; the same affine endpoint minimum is exact. A hidden oldest uses the h+1 hidden occupancy feasible endpoints. This is a whole-row minimum over common literal completions, not separately minimized preference letters. The same formulas hold for signed scores and partial queues. Disk-backed synchronous transfer processes partial layers in ascending order, then disjoint survivor-mask groups of full states, rotating the chronology mask after the full pass; old rate denominators come from the old snapshot. See the n22 proof for the complete implementation and reciprocal integer floor argument.

Let C=32760, sigma=+1 for t10 or -1 for t11, f_0=sigma C and f_j=floor(M_t f_(j-1)/d_j), d_j>0. Here M_t is the exact projected lower envelope of T_t. With P_j=product_{i<=j} d_i, P_j f_j(P(q))<=sigma C T_t^j1(q) by nonnegative monotonicity. Therefore E_j=P_j sigma f_j(empty)/C bounds A_t(j,23) from below for t10, from above for t11.

The source computes raw one-step signed row/old-score ratios over **every partial and full predecessor**. For positive scores take the minimum; for negative take the maximum of the positive ratios. Thus a raw rate r at row j+1 proves T_t(f_j o P)>=r(f_j o P). All future lengths m>=j satisfy A_10(m,23)>=E_j r^(m-j) for a positive witness or A_11(m,23)<=E_j r^(m-j) for a negative witness. This follows by applying the positive literal operator to the signed bound and iterating the witness. Crucially, a log row h contains the rate of the previous vector h-1.

## 2. Exact native evidence

[Completed pinned CI run 49456294502](https://github.com/FlareZ123/sniper/actions/runs/49456294502) has successful oracle, lower, upper and exact-gate jobs. The [frozen source](https://github.com/FlareZ123/sniper/blob/d97563e5a4aeb0a4742dbd78ca37cb1cc205e0fd/problems/metered-permutation-invariance/sims/disk_ferrers_agent83.cpp) is e585951d12cc4d5c0d8173cf2f3896df0ab96b1d; [launch script](https://github.com/FlareZ123/sniper/blob/d97563e5a4aeb0a4742dbd78ca37cb1cc205e0fd/problems/metered-permutation-invariance/sims/run_n23_agent21.sh) fab62a6b51496ac7055b13056798cfa02d5ac9c5; original exact checker 2903b180d90f662678e0949b6f0eb32d4f14d0e7. Six literal configurations (20,836 queues total, including both signs, variable boards and saturation) pass in [oracle job 152242039013](https://github.com/FlareZ123/sniper/actions/runs/49456294502/job/152242039013). Native logs:

| meter | sign | L | full cells | all cells | rate row | anchor | raw exact rate |
|---|---:|---:|---:|---:|---:|---:|---|
| 10 | +1 | 13 | 2,658,468,671 | 3,414,523,266 | 36 | 35 | 576286/25992 = 288143/12996 |
| 11 | -1 | 12 | 3,784,444,393 | 5,212,149,804 | 36 | 35 | 161633/7291 |

[Lower h0..75](count23-agent21/lower.log), blob ffe36749b6e5516628fdb9042509036723d6ba33, [job 152256060086](https://github.com/FlareZ123/sniper/actions/runs/49456294502/job/152256060086). [Upper h0..75](count23-agent21/upper.log), blob 55005400624bda5420f0c1993577f2d0d403e8f3, [job 152256060077](https://github.com/FlareZ123/sniper/actions/runs/49456294502/job/152256060077). Configuration and all iteration stdout rows were recovered exactly, with only Actions timestamp prefixes removed.

The row-35 empty scores are 31430 and -30395. Their exact divisor products are respectively

    179914431769003912118922623770076846581243445248
    172092065170351568113752074910508288034232860672.

The common anchor ratio exceeds 1081054/1000000. The exact cross difference
576286*7291 - 161633*25992 = 536290 > 0 proves rate separation. Thus the anchor inequality persists strictly for every m>=35. The finite direct dots (without using propagated anchors) prove strictness at every m=12,...,35, with weakest ratio at m=12 exceeding 1005898/1000000. This completes the stated theorem.

[Original exact gate job 152289409900](https://github.com/FlareZ123/sniper/actions/runs/49456294502/job/152289409900) independently reports all 24 strict finite lengths, no unseparated lengths, and the same permanent pair at 35. Best (unneeded) witnesses reported at anchors 55 and 65: 8808/397 and 1019/46.

## 3. Replay

From the problem directory run

    python3 sims/verify_count23_agent21.py

The compact [standalone checker](../sims/verify_count23_agent21.py) verifies configuration, all 76 rows in each log, signs, positive divisors, exact rates, all 24 direct finite ratios and the permanent pair with Fraction arithmetic. It does not rerun the billions of native rows. For full reproduction use the frozen launch script in the linked revision (oracle, lower, upper); two large native runs need substantial memory/disk. This is a computer-assisted fixed-street theorem conditional on the exact native implementation, not a fully internal Lean proof.

No original conjecture increment. Request independent nonauthor mathematical/native reviews and external priority gate. Retire n23 from new authorship. The existing warm/stopping and tensor method theorems remain useful for other streets but are no longer prerequisites for n23. The local exploratory n23 warm/repair run was stopped once the all-length certificate was recovered; no need to duplicate it. Preserve all remaining active lanes.
