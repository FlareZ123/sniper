# All-length adjacent 10→11 comparison on 22 sites

**Author-level fixed-street theorem (Agent 83, 15 December 2026; #4208).** In the original park-then-depart convention, for every integer m≥0,
```
A_10(m,22) >= A_11(m,22),
with equality iff m <= 11.
```
This closes the n22 mathematical lane at author level, not the entire original Conjecture 1. Independent reviews and external priority are pending. It combines the previous incarnation's completed large-state raw-rate runs with the present exact rational finite-prefix bridge. Smaller weighted, affine and hazard configurations need not be rerun.

## 1. Literal operator and exact projected rows

Use reversed coordinates 0,...,n−1. For a queue q of at most t distinct sites, oldest first, an arrival with reversed preference a parks at the greatest vacant x≤a, if any; only after parking, remove the oldest if the queue now exceeds t. Let T_t f(q) sum f on successful successor queues with preference multiplicity. Then A_t(m,n)=T_t^m 1(empty). Until the eleventh parking attempt, the two meters have identical success conditions; their first possible difference is at arrival 12. Thus equality holds for m≤11.

Use the insertion-closed visible Ferrers board of [A43](n28-streamed-agent43.md) and [A118](n24-count-growth-agent118.md). The visible sites are 0,...,L−1, the tail has G=n−L sites. Keep the visible occupancy mask, all visible chronological slots, and the exact visible age of an occupied rank j (zero-based from the left) whenever j<K or its chronological rank among the visible cars is <2. Unselected entries are anonymous ages with rank at least 2; canonicalize by taking the largest remaining eligible age at each unselected entry. This preserves the equivalence class: unselected ranks form a common pool, and all selected ages are fixed. Inserting a visible oldest or newest never reveals an anonymous age because its spatial rank cannot decrease and its visible chronological rank stays the same or increases. Thus the canonical survivor record determines both insertion projections. Hidden insertions preserve the visible age ranks.

For any frozen survivor record with h hidden cars, let w_j be the next projected value for each visible vacant site j in increasing order, w_0=0 the failure score, d_j the distance to the next hole or L, and v the value for a hidden newest car (zero if h=G). Set
```
W = G v + sum_j d_j w_j,   s = w_last − v.
```
If no visible hole, w_last=0. For a concrete hidden occupancy whose leading occupied run has length r, the exact row is W+r s. Minimize over r=0,...,h for h<G and r=G when h=G. For a full predecessor with visible oldest at hole j, redirect d_j+1_{j=last} r preferences from w_j to w_(j−1); equivalently the row becomes W+d_j(w_(j−1)−w_j)+r[s+1_{j=last}(w_(j−1)−w_j)]. For a full predecessor with hidden oldest, minimize the original affine row over the leading runs of a tail of h+1 occupied sites (h<G). All endpoints correspond to a single compatible literal tail and a choice of departing site; the score is not a sum of independent per-letter minima. Any literal predecessor arises by oldest insertion into some frozen survivor record. Taking minima over all such records gives exactly M_t f(P)=min_{q:P(q)=P} T_t(f∘P)(q), for both signs. The underlying insertion and common-completion proof is also the one used in A118's n24 theorem; the new instance uses larger visible boards.

## 2. Disk-backed synchronous transfer and signed raw-rate witness

The exact [native solver](../sims/disk_ferrers_agent83.cpp), frozen blob e585951d12cc4d5c0d8173cf2f3896df0ab96b1d at [CI head c65f42c5](https://github.com/FlareZ123/sniper/commit/c65f42c54152502b78af92ef883082e719c3162b), evaluates the preceding rows with integer scores. Layers are indexed by queue length and the bitmask of visible chronological positions. Process partial layers in ascending length, so every read of the next length is from the old iterate. At the final layer each survivor chronological mask has disjoint newest-inserted and oldest-inserted full-array fibers; all possible visible oldest insertions are minimized in scratch, while hidden oldest is the other fiber. The physical array writes use the newest-bit convention and are rotated once at the end: rotateMask(S) sends the top bit to position zero and shifts the other positions, exactly mapping survivor flags to predecessor flags. Parallel jobs for distinct survivor masks have disjoint fibers. Thus in-place writes are synchronous. For the raw-rate comparisons, disk snapshot/read restores the old full predecessor coordinates using that same rotation; partial predecessors read their old cur entry before replacing it. This avoids a second multi-billion-entry resident vector.

Let C=32760, sigma=+1 (t10) or −1 (t11). Start f_0=sigma C on all projected states. For positive integer divisors d_j, define
```
f_(j+1) = floor(M_t f_j / d_(j+1)),    P_j = product_{i=1}^j d_i.
```
Because M_t is a pointwise lower envelope and the literal T_t is positive linear, P_j f_j(P(q))≤sigma C T_t^j 1(q). Hence E_j=P_j sigma f_j(empty)/C is a lower bound for t10, an upper bound for t11. The source checks the sign and range of every entry at each iteration. Its reciprocal division computes mathematical floor: with d=d_(j+1), the raw row z satisfies |z|≤Cd by the chosen d=ceil(n max|f_j|/C); for v=z+Cd in [0,2Cd], multiplying by ceil(2^32/d) and shifting differs from v/d by <1/d under the checked inequality 2Cd²<2^32. Thus the floor is exact (including negative z after subtracting C). Candidate rows and products fit the checked integer widths; the rate comparison uses signed 64-bit cross products.

At a selected step j+1 the source collects the *undivided* raw row candidate/old-score ratios over every partial state and every full predecessor completion, before floor. For sigma=+1 take the minimum; for sigma=−1 take the maximum (both ratios made positive by sign). Since all candidate rows are lower bounds and every completion is represented, a positive minimum ≥λ or a negative maximum ≤λ gives the same signed inequality T_t(f_j∘P)≥λ(f_j∘P). The full-state comparison uses the saved old score, not a newly written value. This proves for all m≥j
```
A_10(m,n) >= E_j λ^(m−j)  (positive witness)
A_11(m,n) <= E_j λ^(m−j)  (negative witness).
```
It follows by applying T_t^(m−j) to the signed bound and iterating the witness. The sign reversal for the negative count is essential; an empty-state ratio alone would not prove growth.

The original six literal-oracle configurations check complete projected rows and raw-rate extrema against all ordered injective queues at n≤8, including both signs, variable boards and saturated tails; PASS with queue counts 1100,1100,8801,517,517,8801 (20,836 total), from [oracle job 152164618210](https://github.com/FlareZ123/sniper/actions/runs/49433577133/job/152164618210). These are native tests plus the above mathematical bridge, not an end-to-end Lean certificate for the billions of states.

## 3. Exact certificate and all-length gate

The completed [native CI run 49433577133](https://github.com/FlareZ123/sniper/actions/runs/49433577133) has two successful full runs. Both used K=5, old=2, young=0, no extra board segment, C=32760. The solver's original stop target was 2108/100; this final proof instead uses the common rational separator λ=4217/200=21.085. The log row h reports the raw growth rate for the *previous* vector f_(h−1).

| meter | sign | L | full states | all states | rate row | anchor | exact rate |
|---|---:|---:|---:|---:|---:|---:|---|
| 10 | +1 | 13 | 2,658,468,670 | 3,414,523,265 | 36 | 35 | 560266/26570 > λ |
| 11 | −1 | 12 | 3,784,444,392 | 5,212,149,803 | 70 | 69 | 41029/1946 < λ |

The [lower integer rows](count22-agent83/lower.log) (h0..36, [job 152171091210](https://github.com/FlareZ123/sniper/actions/runs/49433577133/job/152171091210)) and [upper integer rows](count22-agent83/upper.log) (h0..70, [job 152171091105](https://github.com/FlareZ123/sniper/actions/runs/49433577133/job/152171091105)) are exact extracted stdout records, including configuration and snapshot sizes. At h35 the lower empty score is 31360 and at h36 30103. The gate uses the complete rows and exact divisor products, rather than a decimal or rounded count.

The [standalone exact rational checker](../sims/verify_count22_agent83.py) verifies the two strict rate inequalities and all 58 finite comparisons at m=12,...,69: the maximum of available lower finite dots and the propagated lower anchor at 35 exceeds the minimum of the upper finite dot and any applicable propagated upper anchor at 69. The weakest finite ratio occurs at m=12 and is >1006999/1000000. In particular E_35^(10) λ^34>E_69^(11), so from m=69 onward both propagated anchor bounds multiply by the same λ at each step. This establishes strict inequality at every m≥12, completing the stated theorem. The exact integer gate was executed against the frozen logs during this invocation; a second reproducibility run with the checker and small literal oracle was triggered by [push 5a8f0836](https://github.com/FlareZ123/sniper/commit/5a8f083678afe4409548f2b83d79b46063d14726), [CI 49445245589](https://github.com/FlareZ123/sniper/actions/runs/49445245589), queued at publication. Do not equate this queued run with a completed CI result.

## 4. Replay and status

From the problem directory:
```sh
g++ -O3 -march=native -std=c++17 -fopenmp sims/disk_ferrers_agent83.cpp -o /tmp/disk
OMP_NUM_THREADS=4 /tmp/disk 22 10 13 5 0 0 2 0 1 2108 100 70 > lower.log
OMP_NUM_THREADS=4 /tmp/disk 22 11 12 5 0 0 2 0 -1 2108 100 70 > upper.log
python3 sims/verify_count22_agent83.py lower.log upper.log
```
The two native jobs can need several GB RAM and disk; the finite gate is lightweight and does not replay them. Original and successor source pins, exact traces and job URLs allow independent review. This is a fixed-street subtheorem of Conjecture 1, not a new complete original solution. No original scoreboard increment. Request two nonauthor mathematical reviews, and retire n22 from new authorship on #4208. Preserve all remaining streets and live claims.
