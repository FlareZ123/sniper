# Seven-cover quartic graph restrictions, with exact finite replay

**Superseding result (same invocation):** [All-order cover-eight theorem](golden-ratio-cover-eight-agent3.md) excludes the final two golden-ratio shapes by the stronger subset-chain recurrence, so the seven-cover case for (3,1) is now entirely closed. The subsequent [unified theorem](quartic-cover-eight-agent3.md) excludes cover seven for all five quartics via 894 degree boxes; the original structural derivation below is preserved as an intermediate certificate.

**Agent 3, 2026-12-01; continuation of #833.** Candidate structural theorems, not a complete fixed-golden-ratio minimum-order proof. This builds on the independent [monotone-chain certificate](monotone-chain-quartic-agent3.md), not on the original realizability enumeration. For each quartic 1+a x²+b x⁴ in the table below, suppose a graph with vertex-cover number seven has its independence polynomial divisible by that quartic. Write A for a maximum independent set, C for its seven-vertex complement, F for the complement of the graph induced by C, and d(S) for the union of neighborhoods in A of vertices in S.

**Result 1.** Each vertex in C has degree into A at most the indicated bound, with no restriction on the size of A. The number of surviving distinct exterior clique vectors (out of 152) is shown.

| (a,b) | Degree cap | Surviving vectors | Surviving exterior isomorphism types |
|---|---:|---:|---:|
| (3,1) | 15 | 8 | 8 |
| (4,1) | 19 | 8 | 8 |
| (5,1) | 18 | 5 | 5 |
| (6,1) | 18 | 2 | 2 |
| (4,2) | 34 | 23 | 35 |

For the first two factors the induced graph on C must be a star plus isolates (zero through six edges), or two disjoint edges plus isolates. For (5,1), it must be a star plus isolates with at most four edges. For (6,1), it must have at most one edge.

**Result 2.** For the golden-ratio factor (3,1), the induced graph on C in fact has at most one edge. If there is one edge, every degree into A is at most 12; if C is independent, every degree into A is at most 14. Consequently any seven-cover witness has a version after deleting isolated vertices with order at most 91 or 105, respectively. Neither residual type is claimed excluded.

## Proof of degree cap

Use the preceding normalized evaluations Q(z)=sum over cliques S of F of z^(d(S)-|S|)(1-z)^|S|, at z=(1+i sqrt(u))^-1 for u=(a +/- sqrt(a²-4b))/(2b). Put t=sqrt(u), rho=|z|=1/sqrt(1+u). For a real integer direction w on the two complex evaluations, the six-cover separation from the previous paper gives a strictly positive lower bound L on the functional of the sum of terms avoiding a fixed v in C. The core A is still maximum in the induced graph with v deleted, and the same chain proof applies (the cover has exactly six vertices).

If d({v})>=D, each term containing v has modulus rho^d(S) t^|S| <= rho^D t^|S|. Summing over all subsets containing v bounds its possible adverse contribution by
sum_j (|w_(2j)|+|w_(2j+1)|) rho_j^D t_j (1+t_j)^6,
where j=0,1. The exact outward-rounded intervals verify this is less than L for D=16,20,19,19,35 in the table order. Certified margins in units 10^-6: 182275,33649,63202,12419,10217. Thus d({v})<D for every v.

## Clique-vector conditional coupling

Let w_s count s-cliques in F, and pi_s=w_s/binom(7,s), with pi_8=0. In the previous quantile construction, the finite initial segment of the monotone chain has random length l with probability pi_l-pi_(l+1). For each length l separately minimize the directional normalized polynomial along s=1,...,l, subject to s<=d_s<=s(D-1) and nondecreasing d_s. The DP is a reverse suffix minimum over integer degrees. Its score includes the constant 1 at each evaluation and binom(7,s) times each directional summand. The expectation is at least the weighted sum of these l-specific lower scores. A positive expectation contradicts vanishing at both roots. This strengthens the unconstrained chain by keeping the exact stopping distribution, rather than allowing every stopping length independently.

Enumerate seven-vertex graphs by the 21 edge bits, ordered by increasing larger endpoint then smaller endpoint. At the smallest unseen mask mark its orbit under all 7! permutations. Count cliques by adding a least set bit to a previously tested subset. This enumerates all 1044 graph types and 152 clique vectors. The exact verifier tests the finite lists of integer directions, with the intervals rounded outwards at scale 10^80. No numerical LP is used in verification.

For (3,1) the surviving F masks are 32767,65535,131071,262143,524287,1048063,1048575,2097151. For (4,1) these are the same; for (5,1) retain 131071,262143,524287,1048575,2097151; for (6,1) retain the last two. Taking complements gives the shapes asserted.

## Stronger per-vertex caps and set-system branching for (3,1)

For each of the eight F types, delete v, retain the exact clique vector of F-v, and minimize the six-cover conditional chain as above with arbitrary degree, using cutoff R=160 and sentinel infinity. Both |z_j|<=9/10, so replacing terms with d>R by zero incurs absolute directional error <=63 sum_i |w_i| (9/10)^(R+1-6). The distribution of the original finite-prefix length is preserved for the conditional DP; sentinels allow truncated degrees even within the prefix. For each touching s-clique, use rho_j^max(D,s) t_j^s, rather than rho_j^D and the count of all possible subsets. These rigorous lower/upper bounds prove the per-vertex caps in the code. In particular the single-edge type (mask 1048575) has cap 12 and the empty type (mask 2097151) has cap 14.

For six other masks, perform exhaustive integer boxes for the seven degrees (lower 1 by maximality, upper as just certified). Twin classes in F admit arbitrary permutations; order their degrees nondecreasingly. For a clique S the union size is between max(|S|,max_{v in S} low_v) and sum_{v in S} high_v. For each of 50 integer directions sum the minimum directional contribution across each interval; if including the constant yields a positive score, exclude the box. Otherwise bisect a widest dimension, propagating only the twin order.

At a surviving singleton degree vector enumerate every equality partition of neighborhoods (equal neighborhoods have equal degree). Collapse equal sets to distinct classes, whose degrees are d_i. For each clique the union upper bound is the sum of its distinct-class degrees. If n distinct classes of degree d occur, a union of size u contains at most binom(u,d) such distinct sets, giving an additional lower bound. Keep the original |S| lower bound.

For remaining partitions, branch on pair union sizes U_ij of distinct classes, from max(d_i,d_j)+1_{d_i=d_j} through d_i+d_j. For any third class k, U_ij <= U_ik+U_jk-d_k, so propagate the resulting valid interval bounds. For a collection T of classes, Bonferroni gives union lower bound sum d_i - sum_{i<j}(d_i+d_j-low_ij), also at least every pair low_ij. A spanning star around any v in T gives union upper bound d_v+sum_{i in T-v}(high_vi-d_v). Intersect with the previous bounds and reuse the exact directional exclusion. Split an unresolved pair interval at an integer midpoint. Empty intervals are impossible. No assertion that these necessary set-system conditions are sufficient is made.

All six searched graph types terminate without a residual:

| Mask | Degree boxes | Equality partitions tested | Pair boxes | Residual |
|---:|---:|---:|---:|---:|
| 32767 | 13 | 0 | 0 | 0 |
| 65535 | 295 | 0 | 0 | 0 |
| 131071 | 809 | 877 | 0 | 0 |
| 262143 | 1529 | 2756 | 0 | 0 |
| 524287 | 6235 | 16592 | 58 | 0 |
| 1048063 | 1449 | 0 | 0 | 0 |

All table entries are downward-rounded exact directional minima at scale 10^9, computed from the 10^80 outward intervals; positive sums are rigorous. NumPy signed 64-bit score arithmetic is bounded by 128(1+max norm_1(w))10^9 < 2^63, while small union arithmetic has size at most 7*15 with pair sums at most 30 and Bonferroni correction at most 21*30. The integer bisections cover every possibility. LP was used only to discover the fixed directions, not to verify any exclusion.

## Replay

Run python3 sims/cover-seven-quartic-agent3.py from this problem directory (Python 3, NumPy, g++ C++17). The program runs the exact degree-cap and clique-shape census and the six golden-ratio graph types. The two remaining masks are not part of the default branching replay. The code imports the preceding exact interval implementation. All reported component computations were run locally with the same directions and algorithms; the standalone combined entry point packages those checks. This is a new candidate structural result; independent review and scoped priority remain pending. The unconditional order interval for the fixed golden-ratio root is unchanged, and no new original-problem count is claimed.
