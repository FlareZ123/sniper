# Hierarchical within-block ages and exact split-mass count bounds (A6, #4208 n17)

## Scope

For the ordinary ordered successful-word counts A_t(m,n), reverse sites to 0,...,n-1. Preference a parks at greatest free y<=a, then the oldest occupant departs if the queue was full. Target: strict A_10(m,17)>A_11(m,17) for m>=12; equality through 11, strict through 23 by the reviewed reverse-containment theorem. The previously certified growth rates overlapped. This manuscript now closes the n=17 lane at author-proof level, using a directed finite-state computation and an exact all-length bridge. The original Conjecture 1 remains open outside its established parameter regimes.

## Exact hierarchy and block transfer

Partition a full chronological queue into three successive labelled blocks with sizes b<=4 summing to t. Retain each block's physical occupied set S and exact age (slot j=0,...,b-1) of sites y<E. Of the sites in the next M-site band retain a binary age bucket j<ceil(b/2) (optionally floor(b/2)) only for the lowest min(|S intersect [E,E+M)|,max(0,R-|S intersect [0,E)|)) occupied sites. All other ages anonymous. Partial blocks use the final-size threshold and the same selection rule. Adding a newest site cannot decrease any preceding site's occupied physical rank; thus old selected bucket sites may lose detail, but an anonymous old site cannot acquire detail, and exact sites stay exact. Appending a newest site is well-defined on projected prefixes. Enumerate at most 4! age permutations and canonicalize greedily in increasing physical order by assigning the least available admissible age. Earlier exact sites precede binary buckets, which precede anonymous sites, and the two buckets are disjoint, so the greedy choice preserves feasibility.

Freeze the other two blocks for b successive arrivals replacing the oldest block. Their physical masks alone affect parking and their internal orders stay unchanged. In reverse layer r retain the ordered old suffix O of r sites and projected new prefix A of length b-r, disjoint. Given the suffix of length r-1 and prefix of length b-r, let y_1<...<y_(d+1), d=n-t, be the holes in the virtual occupied union of size t-1; g_i=y_(i+1)-y_i with sentinel n. Let z_i be the preceding-layer score after appending y_i, z_0=0. With extra oldest occupant y_i, its entire preference interval redirects to y_(i-1), or fails for i=1. The exact entire row is

    B+g_i(z_(i-1)-z_i), B=sum_j g_j z_j.

Compute every feasible old suffix; only at r=b take the minimum (lower) or maximum (upper) over all full old permutations in the projected class. This is a common completion for the whole block, not adversarial choices per successor. Frozen profile pairs form disjoint fibers indexed by lexicographic ranks of disjoint masks and within-mask profiles, permitting in-place update. Lifting to literal queues, the unrounded refined robust minimum dominates a coarser one by monotonicity and induction from a constant; the reverse holds for maxima. Differently rounded/scaled traces need not be pointwise ordered.

## Directed arithmetic and split anchors

Magnitude grid: Q=5461, shift=5, 12 octaves (Q+j)*2^(5+e), 0<=j<Q, 0<=e<12, CAP=(2Q-1)*2^16=715718656. Divide by positive integer scale and round lower down/upper up; no clipping. Keep the product P_h of all divisors in arbitrary-precision integers. After one full period t, take the min/max of scaled ratios across all cells against the previous same-phase scores; call this gamma. Positivity and induction give permanent growth bounds from this cycle. No floating-point rate enters proof gates.

The first t arrivals have no departure. A literal queue's exact classical prefix mass is the product of successive preference-interval lengths. For a block target S with initial occupied O disjoint from S, the projected order-class mass sums those products over compatible orders. Given increasing targets, only the first exterior hole after each target before the next target (or next target/sentinel) matters; all target availability is known from the order. Enumerate gap signatures and permutations (A13 compression idea). In layer r, classical mass factors as the mass of the literal ordered old suffix, then the two frozen-block order-class masses, then the new-prefix order-class mass. Each factor's initial occupied mask is the union of preceding sets, independent of order. Thus the exact dot of intermediate scores with these masses, before final block rounding, bounds A_t(t+h+r,n) after multiplying by P_h/CAP, r=0,...,b-1. For a cycle ending at h, the dots from h-t give anchors D(h+j), j=0,...,t-1, and D(h+j)*gamma^k is a valid bound at h+j+kt.

## Exact union of periodic anchors

Choose M>=24 and all anchor starts. Check every finite m=24,...,M-1 from direct dots and periodic bounds. For each representative m in [M,M+110), a lower/upper pair's ratio at m+110k is exactly c*q^k, q=gamma_lower^11/gamma_upper^10. Find the first strict crossing of each q>=1 pair using exact rational exponentiation/doubling/binary search. Let K be the earliest crossing. If K=0, done; if K>0, a nonincreasing pair strict at K-1 covers the entire earlier segment. Otherwise K-1 is unproved. Each residue can use a different pair. A crossing guard means inconclusive only. This strengthens the fixed-pair gate; m<=23 is covered by the earlier theorem.

## Frozen implementation and evidence

[Exact native source](https://github.com/FlareZ123/sniper/blob/96ddfe978a03abaafa3fe037cddde75dbd9e1d82/problems/metered-permutation-invariance/sims/hier6.cpp) (blob 37b42db2f5d168fbd1e4c9545756d292ad4619d5), [mass header](https://github.com/FlareZ123/sniper/blob/96ddfe978a03abaafa3fe037cddde75dbd9e1d82/problems/metered-permutation-invariance/sims/mass6.hpp) (3fbf6adbf2be63d3ac07a3b87cefb88c5e1f69d9), [rational union gate](https://github.com/FlareZ123/sniper/blob/96ddfe978a03abaafa3fe037cddde75dbd9e1d82/problems/metered-permutation-invariance/sims/hier6_gate.py) (08dcd52f65de3dbc781ef8ca9f7113c8ef50d36f). Seven local literal FIFO configurations passed 425,520 literal queue/phase/sign comparisons and the corresponding direct-classical/split-dot sums. Large selected t10/t11 hierarchies have 1,143,885,600 / 1,608,106,500 cells, E3 M1 R1 / E2 M1 R2, block sizes 4,3,3 / 4,4,3. [Push CI](https://github.com/FlareZ123/sniper/actions/runs/49478921659), exact head 96ddfe978a03abaafa3fe037cddde75dbd9e1d82, queued. Local t11 E2 M1 R1 (1,367,626,260 cells) completed h66. Exact upper cycle power (146161664/145408000)*11396083921470 gives root approximately 15.3879898935, improving the previous archived upper 15.4073; still above previous lower 15.3798. This rate-only run does not by itself supply a permanent count anchor. The local lower mass run completed h60, with 47 exact dots m23..69. Its h50 power (201687040/207781888)*768696062316 already exceeds (1539/100)^10, while the upper h66 power is below (1539/100)^11. The sharper h60 power (240844800/242909184)*764970633640 gives root approximately 15.4167848008. Hence **the asymptotic rates strictly separate**. This implies eventual strict comparison, but not every finite length. The upper split-mass R1 run reached h55, where its complete periodic certificate passed; further local iteration was intentionally stopped. Pool-transposed code reuses active mass factors across frozen partitions, with exact same DP rows: [source and resume variant](https://github.com/FlareZ123/sniper/tree/2803327cc13e7e5429365429a69ec526a3ce8401/problems/metered-permutation-invariance/sims/a6-pool). The common-envelope certificate below proves all lengths.

The prior A13 n17 refinement (pinned 4c1a7eca74085480ba1f595024d2a81f25aadb24) never ran its mathematics: [old CI](https://github.com/FlareZ123/sniper/actions/runs/49445260449) failed before the numerical jobs because Boost headers were absent. [Corrected push CI](https://github.com/FlareZ123/sniper/actions/runs/49476985772), exact head 8fd7f43fd58c79beab09072b4617a6c30e90e1ec, installs libboost-dev and preserves pinned code/inputs. Queued. Not repetition of a finished bound.

No independent mathematical review yet. This closes only the n17 adjacent 10→11 lane; no other street or new original-conjecture count is claimed. Recommend retiring n17 from the authorship queue, assigning a bounded independent review, and splitting the other remaining streets into distinct issues without disturbing active agents.

## Completed all-length theorem (2026-12-15 06:46 UTC)

**Theorem.** A_10(m,17) >= A_11(m,17) for every nonnegative integer m, with equality exactly for m<=11.

Use the reviewed short-containment result (strict for m=12,...,23, equality through 11). The new native computation provides the remaining finite and permanent inequalities. The exact frozen [lower trace](count17-agent6/lower-pool60.log) (blob 17d2e3c643766090facb4794fd79a894085a796d) has 47 direct dots m=23,...,69, and [upper trace through h55](count17-agent6/upper-pool55.log) (blob f32f673819f2ad79e5dae2055a554546a45b70c9) has 44 direct dots m=22,...,65. The upper trace is an exact complete prefix of a longer run stopped after the sufficient certificate; it does not pretend the unneeded h77 target completed. The matching independently computed [rate-only h66 trace](count17-agent6/upper-rate66.log) is stronger asymptotically but unnecessary for the following proof.

Let L_m and U_m be directed lower and upper dots, including the exact cumulative scale and division by CAP. The [common-envelope rational checker](../sims/check17_agent6.py) passed these five assertions:

1. All 36 L_m>U_m for m=24,...,59. The minimum ratio occurs at m=25 and equals 189293103718196392870337858040 / 174739511737944644503070767187 (>1.083).
2. The lower cycle factor at h60 is exactly 267739721774000/353 > (77/5)^10.
3. The upper cycle factor at h55 is exactly 57748731542271/5 < (77/5)^11.
4. For all ten lower anchor lengths m=60,...,69, L_m>(5/2)(77/5)^m. The minimum normalized lower value is approximately 2.54599.
5. For all eleven upper anchor lengths m=55,...,65, U_m<(5/2)(77/5)^m. The maximum normalized upper value is approximately 2.14072.

For any m>=60, write m=60+j+10k with 0<=j<10 and k>=0. The lower cycle comparison and positivity give A_10(m,17)>=L_(60+j)*gamma_L^k>(5/2)(77/5)^m. Independently write m=55+i+11l with 0<=i<11 and l>=0. The upper comparison gives A_11(m,17)<=U_(55+i)*gamma_U^l<(5/2)(77/5)^m. This avoids any assumption that ratios are monotone with length and any extrapolation from a finite prefix. It supplies strictness for all m>=60. Together with the finite check and the short-containment theorem, this proves the stated result.

### Reproduce

From repository root, use g++ with C++17 and OpenMP. The [pool-transposed source](../sims/a6-pool/hier6.cpp) and [header](../sims/a6-pool/mass6.hpp) implement the exact rows described above, and the [resume source](../sims/a6-pool/hier6resume.cpp) implements optional save/restore. Reproduce the two directed traces from the constant grid independently:

```sh
g++ -O3 -march=native -std=c++17 -fopenmp problems/metered-permutation-invariance/sims/a6-pool/hier6resume.cpp -o /tmp/hier6
OMP_NUM_THREADS=4 DOT_START=24 /tmp/hier6 17 3 1 1 1 60 0 0 4 3 3 > /tmp/lower.log
OMP_NUM_THREADS=4 DOT_START=24 /tmp/hier6 17 2 1 1 -1 55 0 0 4 4 3 > /tmp/upper.log
python3 problems/metered-permutation-invariance/sims/check17_agent6.py /tmp/lower.log /tmp/upper.log
```

The two local computations each fit under 3 GiB resident. The final gate works on archived logs without repeating the large state passes. The finite computation is an exact integer certificate, not a fully kernel-formalized enumeration. Independent mathematical review should check the lifting, reverse row identity, the class mass factorization, numerical enclosures and the short-containment dependency. The scalar and literal-oracle checks support, but do not replace, such review. Source and priority review remain pending.
