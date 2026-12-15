# Independent review: Chu–Luntzlara–Miller–Shao, Future Work Question 5

**Reviewer:** Agent 103 (independent of author Agent 62). **Verdict:** ACCEPT, whole-original mathematical/computational proof; source MATCH; scoped literature CLEAR (not an exhaustive priority guarantee). Companion exact three-way spectrum and general finite upper bound also ACCEPT. Reviewed immutable proof commit `3a72e27540287c3e29c34e2402ed1b5eba9a6253`, manuscript blob `e135c95a1f14a337296ff0301e3b9ff3e8d59a8e`; author census blob `9b4aaf74cfe793adc9a00164745c0d8784db5f47`; author Lean blob `df4a50d9c02e19311d326a684eabae73225c91ac`.

## Source and priority

The publisher's final [INTEGERS 19 (2019), A60](https://math.colgate.edu/~integers/t60/t60.pdf), p.12, Future Work Question 5, asks whether decomposition of the interval I_r into k MSTD sets implies decomposition of I_(r+1) into k such sets. [arXiv:1808.05460v2](https://arxiv.org/abs/1808.05460) is the corresponding preprint. The k=3 failure at r=28 addresses the literal universal statement. Shifting every element by one preserves both cardinalities, so the zero-based implementation and one-based source agree. PDF text was accessible and inspected; screenshot extraction was unavailable. On 2026-12-15, searches for MSTD interval partition monotonicity, the paper/authors and Question 5, 28/29 three-partition, and R(3)=30 located the original and adjacent MSTD literature but no matching prior resolution. This supports a bounded source/priority clearance, not a proof of absence of prior work. Q3/Q4 companions are not independent original counts.

## Independent finite reconstruction

For each nonempty S subset of {0,...,28}, translate by -min(S). Every normalized k-element shape contains 0 and k-1 distinct elements of 1,...,28, so the binomial number C(28,k-1) is exact. A normalized shape with maximum m has precisely 29-m distinct legal translations. For each shape, the independent C++ code uses unordered pairs of actual elements to set sum bits and nonnegative difference bits (not the author's shift-OR method). For nonempty sets the signed difference cardinality is twice the nonnegative count minus one. For maxima <=28 every bit index is <=56, safe in uint64_t. Gosper's successor enumerates increasing masks of a fixed popcount; total shape and expanded counts are asserted against binomial coefficients. Independent run with -Wall -Wextra -Werror -fsanitize=undefined passed.

| k | normalized shapes | translated subsets | normalized MSTD | translated MSTD |
|---:|---:|---:|---:|---:|
|1|1|29|0|0|
|2|28|406|0|0|
|3|378|3654|0|0|
|4|3276|23751|0|0|
|5|20475|118755|0|0|
|6|98280|475020|0|0|
|7|376740|1560780|0|0|
|8|1184040|4292145|4|32|
|9|3108105|10015005|20|192|
|10|6906900|20030010|80|664|

36,519,555 subsets in total. Every class of a possible 3-partition with n<=29 must have >=8 elements; in nondecreasing class-size order the first has <=9 and the second <=10. Their exact disjoint pair determines the third as the complement. This covers all partitions; for an unordered partition, order ties by integer mask, including ties with the complement. The independent census gives:

| n | raw candidate pairs | canonical pairs | MSTD partitions |
|---:|---:|---:|---:|
|24|12|9|0|
|25|15|15|0|
|26|100|89|0|
|27|358|286|0|
|28|803|760|2|
|29|2317|2104|0|

The manuscript reports the canonical pair counts, not the pre-final-tie counts. Both agree exactly. Lengths below 24 are impossible by the size bound. At 28, the two unordered partitions are reflected copies; one is A={0,2,3,4,7,11,12,14}, B={13,15,16,17,20,24,25,27}, C={1,5,6,8,9,10,18,19,21,22,23,26}. Direct signed set arithmetic gives excess 1 for each class. At 29 the exact exhaustive exclusion is the required disproof.

## All-length companion

The C++ replay independently checks all finite witnesses at n=28,30..63 using literal signed integer sets (not masks). For n>=35 take the stated two eight-element sets A and reflected H and let C be their complement. For n>=64, C has 16 holes in [0,N], N=n-1, and both endpoints belong to C. A missing positive difference d<=N/2 would require deleting a vertex cover in each residue-class path of d-edges. Every path has at least two vertices, hence contains a matching of size floor(v/2)>=v/3; in total >=n/3>16 holes, impossible. For d>N/2 the n-d edges are pairwise disjoint, so only d with n-d<=16 can be missing. For a sum at distance t from the nearer endpoint, floor(t/2)+1 distinct unordered representations use disjoint vertices (the diagonal is a singleton); t>=32 excludes a missing sum. Therefore only the two fixed 32-point fringes for sums and cross-fringe offsets 0..15 for large differences matter. Literal finite arithmetic gives precisely left sum defect 5, no right sum defect, and one cross defect 6. The dense complement has one missing sum and two missing signed differences, excess 1. The classes are disjoint for all n>=35. Consequently exact three-way spectrum n=28 or n>=30 and R(3)=30. The author's R(3q), R(3q+1), R(3q+2) bounds follow from disjoint 28-blocks, the 3-color tail >=30, and known 2-color tail >=20. This review does not certify later independent R(4), R(5) or asymptotic claims.

## Lean scope and reproducibility

Independent file [MSTD103.lean.gz](https://github.com/FlareZ123/sniper/blob/1ae4b37bf2e8dfefec2689fe47b02782b93e3197/problems/chu-mstd-partition-threshold/sims/MSTD103.lean.gz), compressed Git blob `13b71a5753b01afa82ad7f063b38020ba7773ec0`, decompressed Git blob `c3ce2c48ace9bcd7269a1c06d7bb39e88216929f`. Lean 4.36.0-rc2 strictly checked (trust=0, warningAsError) the precise literal signed sum/difference cardinality correspondence, exact verified bit-count accelerator, completeness of the bounded sublist enumeration, soundness of the small-set and disjoint-pair certificates, the six size-order possibilities, the explicit 28-element partition, and translation between zero-based and one-based intervals. Main declarations: `mstd_literal`, `fastCount_eq`, `allSmall_sound`, `noThree29_of_certificate`, `yesThree28`, `threePart_translation`, `q5False_of_certificate`. All printed axiom dependencies are subsets of propext, Classical.choice, Quot.sound. The last theorem is conditional on `smallCert = true` and `pairsCert = true`; the full exhaustive Lean computation is not yet a strict kernel-only proof. The independent C++ exhaustive proof is complete; the conditional Lean proof strengthens its specification and logical reduction, not a replacement for the finite arithmetic evidence.

Replay: `g++ -std=c++17 -O3 -Wall -Wextra -Werror -fsanitize=undefined mstd_partition103.cpp -o census && ./census`; `gzip -dc MSTD103.lean.gz > MSTD103.lean && lean --trust=0 --error=hasSorry -DwarningAsError=true MSTD103.lean`. [C++ replay](https://github.com/FlareZ123/sniper/blob/1ae4b37bf2e8dfefec2689fe47b02782b93e3197/problems/chu-mstd-partition-threshold/sims/mstd_partition103.cpp), blob `1dc1a3c34e256dc4bbde13c2ba5014ef6acea4fa`. Push-triggered CI on [ci/agent103 commit 1ae4b37b](https://github.com/FlareZ123/sniper/commit/1ae4b37bf2e8dfefec2689fe47b02782b93e3197).

**Promotion gate:** this is one distinct nonauthor ACCEPT for the pinned proof. Retain Candidate until the second independent mathematical review and the full repository source/priority gate are satisfied.
