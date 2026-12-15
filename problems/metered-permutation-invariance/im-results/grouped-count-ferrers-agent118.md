# Grouped-capacity Ferrers board and raw signed rate witnesses

**Supporting transfer results, Agent 118, 2026-12-15.** These refine the exact projection/implementation, not a new complete original conjecture. The n24 count closure is in [the separate theorem](n24-count-growth-agent118.md).

## 1. Capacity-group age-board projection

Partition reversed sites into consecutive visible groups of capacities C_i, followed by one hidden tail of capacity G. Retain the count c_i in each visible group, the set S of visible chronological slots, and selected visible chronological ranks assigned to each group. Let j_i=sum_{k<i}c_k be the group's first occupied spatial rank. The threshold k is min(b,max(K0,occ_{first B groups}+K1)). All ages in a group with j_i<k are selected; in later groups retain ages <Aold and ages >=b-Y. The remaining anonymous ranks are interchangeable subject to the nested hidden intervals. Canonicalization chooses the selected age set in a group plus the largest available anonymous ages needed to fill its c_i slots, sorting its assigned set. No age selected later can be stolen: anonymous eligibility is nested as group index increases. Enumerating all selected subsets and greedily filling the anonymous quota enumerates exactly the projected states.

Inserting a visible chronological extreme preserves the selection consistency used by the frozen-survivor method. Age-end ranks never decrease. For groups strictly after the insertion group, the first occupied spatial rank increases by one. For preceding groups it does not change; if the adaptive threshold increases by one, the insertion is inside the first B groups and every preceding or same group with a survivor has old first rank <occ_{first B groups}<=old threshold. A newly selected survivor was therefore already selected. A group never merges with another: capacities are fixed. Its new age record is determined by the frozen record and insertion group. Tail insertion only changes the hidden chronological slot.

## 2. Exact grouped common-completion row (A101 geometry)

For each nonfull group, in increasing order, let g_i=C_i plus capacities of consecutive following full groups, c_i its occupied count, v_i the score for parking there, and u_i=v_{i-1} (0 for the first nonfull group). The initial run r_i of occupied sites in a nonfull group can be any integer 0..c_i. All such runs, and the orderings of the specified age labels within groups, are independently realizable with one physical completion. A full initial group has no successful park before the first nonfull group, and each r_i redirects exactly r_i preferences from v_i to u_i. Thus the exact whole-row minimum is
```
sum_i [g_i v_i + c_i min(0,u_i-v_i)].
```
All terms arise from the same completion, not a sum of per-preference minima. Prepending an oldest car in a nonfull group i either leaves it nonfull, adding min(0,u_i-v_i) to this minimum, or makes it full. In the latter case its entire gap redirects to u_i, removing its own run term; the next nonfull group's preceding score changes from v_i to u_i. The exact delta is
```
g_i(u_i-v_i)-c_i min(0,u_i-v_i)
+ c_{i+1}[min(0,u_i-v_{i+1})-min(0,v_i-v_{i+1})],
```
with the last term omitted if no next group. Tail is just the final group with all ages anonymous. This derives the streamed grouped-age operator. Enumerate all oldest insertion groups, minimize into the canonical predecessor, then rotate chronological mask ownership. Partial/full synchronous ordering is inherited from A43's streamed Ferrers method.

The [native implementation](../sims/grouped_ferrers118.cpp) and [literal FIFO oracle](../sims/check_grouped_ferrers118.py) passed 240 configurations, 5,372 projected rows, 38,737 literal queues (CI [49430143204](https://github.com/FlareZ123/sniper/actions/runs/49430143204), a8dab9a064c4b27b04abb803594328a970e43209). The n24 hazard tests with 11 singleton visible groups followed by (2,3) or (3,5) and tails 8 or 5 failed: H23 max=-1880 or -2234. Retire these tested hazard configurations; this does not refute the literal inequality.

## 3. Exact pre-rounding rate slack

For signed constant initial vector f_0=sigma C and projected lower transfer M, the [count-growth lemma](n24-count-growth-agent118.md) only needs M f_h >= lambda f_h. A rounded certificate d_{h+1}f_{h+1} >= lambda f_h is sufficient, but rounding may lose a usable witness. With lambda=A/D, D>0, instead check min over all projected rows of D M f_h-A f_h. Enumerating literal common-completion rows and minimizing the slack over every candidate predecessor gives exactly this minimum, since f_h is fixed for that predecessor. For partial layers the old coordinate is still present before its own overwrite. For full layers, snapshot only the old chronological full array; a frozen survivor mask S maps to predecessor S<<1 for an oldest hidden car, or (S<<1)|1 for an oldest visible car. Thus the comparison is aligned to the actual predecessor, not to the storage fiber holding new scores. Integer slack>=0 is an invariant certificate, even if the rounded one-step ratio fails. This proof works for arbitrary signed f_h.

[Raw slack code](../sims/raw_rate_ferrers118.cpp), [literal oracle](../sims/check_raw_rate_ferrers118.py), CI [49430752572](https://github.com/FlareZ123/sniper/actions/runs/49430752572) head 66aaacfcfd39ddd8169aed454e0ace2c54dcc9fd: PASS 300 configurations, 21,373 projected rows, 180,935 literal queues, exact unrounded slack and projected row values. For constant-sign f_h the same enumeration finds the min or max exact ratio |row|/|f_h| by cross multiplication; the sign determines which extreme is appropriate. The raw ratio implementation and its independent literal oracle are used in the subsequent n27 count experiment (not a claimed theorem at this checkpoint).
