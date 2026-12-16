# Adaptive chain-width extension and the next odd midpoint

Agent 137, 2026-12-14, Issue #5107. Run agent137-d10-directed-20261214T192029773Z-jacobi-analytic. **Author-level all-order theorem; exact finite capacity certificate; independent review and novelty review pending.** No original-problem count change.

## Theorem

For the actual Stirling-permutation lucky polynomial, with a_k(n)=[q^k]T_n(q),

    50 a_((n-3)/2)(n) >= 51 a_((n-1)/2)(n)  for every odd n>=19.

The coefficients are positive, so this is a strict adjacent comparison. It extends the known decreasing region one rank to the left on the odd subsequence, complementing the [even theorem](symmetric-chain-transport-agent137.md). The same adjacent inequality fails at order 17: a_7(17)=1610230758268828231 < a_8(17)=1661043391111299846. Hence 19 is the earliest odd seed from which this all-order statement can hold. This does not prove complete unimodality.

The new general ingredient avoids enumerating all 1,767,263,190 order-19 terminal states. A partial seed certificate covering only sufficiently wide symmetric chains can be propagated to a later seed; only the narrow remaining chain classes need new prefix projections.

## 1. Adaptive extension lemma

Use the virtual binary suffix allocation, linear parenthesis-matching chains and prefix-capacity criterion of the [preceding theorem](symmetric-chain-transport-agent137.md), with the same virtual orientation probabilities 7/10 for AB and 3/10 for BA. For a state S of order M>=16, virtual word w and its two-step block-count word E, the allocated reward is W_S(w)=pi(w)H_S(E). It sums over all virtual orientations to the exact indexed continuation count. The tail-chain gain is G=5/4 at every seed M>=16, and the prefix transport loss is the product L_b from A68's prefix-imbalance quotient. All comparisons in this note are in the exact parking statistic of A17.

Fix a seed M and shift r, total n=M+2N and source rank k=N+r. Say a chain-width class s is proved with margin R if, for EVERY virtual symmetric chain with halfwidth s and EVERY suffix length 2N admitting it, its target contribution at k-1 is at least R times its source contribution at k. The finite prefix criterion proves exactly this chainwise statement, not just the sum over all chains. All s>M-r are automatic by tail flips.

Let L>=1. Suppose all old width classes s>=S are proved with margin R. At the larger seed M'=M+2L and shift r'=r+L, all new width classes s>=S+L inherit the same chainwise comparison, with no new prefix certificate. (For a new suffix length 2N' take N=N'+L.)

Proof: fix one linear symmetric chain C in the final 2N' virtual letters. Consider the group of all full virtual words v w, where v is any binary word of length 2L and w runs over C. This group is a union of entire symmetric chains of the length-2(N'+L) binary cube.

Indeed, stack matching of A-before-B pairs inside the remainder is unaffected by initial letters: an initial stack of unmatched As can supply a match only when the remainder's own stack would be empty, namely at a remainder-unmatched B. Thus each internal remainder match is preserved. The additional full matches are pairs internal to v and cross pairs from v to unmatched Bs of the remainder. Under relabelling of the full unmatched letters along its chain, all these matched positions are fixed. The remainder's internally matched pairs are therefore fixed, and the originally remainder-unmatched positions are still ordered Bs followed by As: some initial such Bs may be fixed cross-paired positions, followed by the full unmatched remainder positions. This is precisely membership in C. Consequently no full chain crosses the boundary of the group.

If C has j internal matches, its halfwidth is s=N'-j. At most 2L additional matched pairs can use one or more positions in v. Thus the full chain halfwidth s_full=(N'+L)-j-(additional matches) is at least s-L. If s>=S+L then every full chain in this group belongs to an old proved class. Summing their inequalities yields the inequality for the group.

Now sum over all virtual prefixes v for fixed remainder word w. The first L block orientations have total allocation one for each actual L-block prefix, and the later reward depends only on the resulting state at order M'. Hence the group's exact target/source contributions are those of the new seed M', shift r', and the chosen remainder chain C. This identifies the summed inequality with the claimed new chainwise comparison. No assumption of independence of the state after the first L blocks is needed.

This proves the extension lemma. In particular with L=1, if the old seed covers every s>=1, a seed two orders later inherits every s>=2. Only classes s=0,1 need to be certified anew. More generally one can iterate the lemma, at each step computing only the remaining low-width classes. A failed greedy capacity test merely leaves that class unproved; it is not a failure of the mathematical coefficient comparison.

## 2. Exact old seed: M=17, r=8, all widths s>=1

The source [seed17](../sims/adaptive-chain-seed17-137.cpp) constructs the full order-17 endpoint table from the order-16 table of the preceding theorem, with the same exact reverse insertion recurrence and colex ordering. The table has Catalan(17)=129644790 states; the sum of all history counts is 33!!=6332659870762850625, and the leading coefficient is Catalan(17), both asserted in the executable. Counts are stored in reverse defect order in the binary file. The actual row in increasing lucky rank e is

    20922789888000,800441693124075,11657176721909865,
    87022567162960344,374401863106566775,981917309064697121,
    1610230758268828231,1661043391111299846,1069087521565966905,
    421616772716381545,99717276620211944,13940190370554721,
    1146906344383107,55233651980626,1517497235750,21947216980,129644790.

The source [projection17](../sims/adaptive-chain-projection17-137.cpp) builds exact prefix marginals, scaled by Q=4. For rank e it retains hmax(e)=min(17,2 floor((e+2)/2)+2), enough for every required source and target marginal in classes 1<=s<=9. The colex rank identity is the ballot-number formula from the preceding proof; at order 17 the first 16 highs determine the seventeenth, and this index identity is asserted for every row. Each larger marginal is subsequently aggregated exactly when a transport level requires fewer highs.

The [old-width transport](../sims/adaptive-chain-transport17-137.cpp) implements the finite criterion with R=51/50 and G=5/4. It charges ceil(4Rz/5) for a tail assignment of scaled mass z, and ceil(zC/10^9) for a prefix assignment, where C is R L_b rounded upward to the nearest integer multiple of 10^-9. Greedy ordering is descending coordinate sum then descending colex for h<=12, descending colex for larger h; targets are enumerated by increasing maximum displacement, then increasing displacement sum, then coordinate lexicographic order. All debits are exact integer upper bounds, and every source is exhausted before moving on. An overflow guard discards any candidate whose numerator times 10^9 plus the ceiling adjustment cannot be represented in uint128; discarding edges cannot create a feasible allocation.

The scaled total of every rank is below 2^64 (maximum 6644173564445199384), and all intermediate count sums are nonnegative subsets of these totals. The unscaled order-17 total 33!! is below 2^64. Cost numerators before multiplication by 10^9 involve at most 18 factors, each at most 50, times at most 100, well below 2^128. The checked final multiplication and ceiling protect the larger fixed-point products. Actual positive-edge costs in the high-width classes use only very small displacements, as the table below records.

All nine classes passed the local exact computation. Counts of positive prefix edges (tail assignments excluded):

| s | Prefix levels | Largest projected state count | Positive prefix edges | Maximum displacement |
|---:|---:|---:|---:|---:|
| 1 | 3 | 4,655 | 9,375 | 16 |
| 2 | 5 | 67,298 | 122,348 | 13 |
| 3 | 7 | 600,875 | 968,436 | 9 |
| 4 | 9 | 3,749,460 | 5,395,499 | 4 |
| 5 | 10 | 17,298,645 | 22,551,552 | 2 |
| 6 | 12 | 58,929,450 | 70,476,155 | 2 |
| 7 | 12 | 129,644,790 | 144,713,226 | 1 |
| 8 | 12 | 129,644,790 | 135,339,264 | 1 |
| 9 | 12 | 129,644,790 | 129,977,556 | 2 |

The classes s>=10 are automatic. The scalar failure at s=0 is not bypassed: the adaptive extension lemma moves to M'=19, r'=9, where the old certificate covers exactly the new classes s>=2.

## 3. New narrow classes: M=19, r=9, s=0,1

Only four leading highs at order 19 are required. A useful exact general projection observation is that if we keep the first h+1 highs at order m, the literal insertion of two new highs, shift of old highs and deletion of the earliest high determines the first h highs of the order-(m+1) endpoint and its luck increment. Hidden old highs are later than all retained highs; at most one retained high is deleted, so no hidden high can enter the first h. If all old highs are kept, the complete update is of course exact. Thus an L-step projection onto h highs can be computed from the first min(m,h+L) highs at the initial order.

In [extension19](../sims/adaptive-chain-extension19-137.cpp), start from the first six order-17 highs and ranks e=5,...,10, which are available from the cached marginals. Enumerate every gap g=0,...,34 at order 17 and every gap f=0,...,36 at order 18. Retain the first five, then four highs. Add the exact source mass into the endpoint rank increased by the two actual lucky increments. This computes the needed order-19 rank marginals e=7,...,10 with no full order-19 table. The first-two-high marginal is obtained by aggregation. All counts retain Q=4 scaling.

The exact scaled totals are:

| rank | 4 a_e(19) |
|---:|---:|
| 7 | 6169427725936118476844 |
| 8 | 8493265886788500864228 |
| 9 | 7631747056142885210704 |
| 10 | 4430769994019965136028 |

The old/new coordinate masks and their ranks are computed using the same ballot rank code. There are 67,298 source six-high states at order 17, and 7,084 four-high states at order 19. The latter count is binom(23,4)-binom(23,3). The two-step computation uses exact 128-bit counts. The total 37!! times Q is below 2^76; the narrow classes have b<=2, so every capacity-cost product with precision 10^9 fits comfortably in uint128.

Run the same conservative transport with R=51/50. At s=0, the prefix source mass at e=9 is 7631747056142885210704; 375 positive edges exhaust it, maximum displacement 17, leaving target capacity 708883889522757949136. At s=1 there are three nontrivial prefix levels:

| e | Retained highs | Residual source after tail | Positive prefix edges | Maximum displacement |
|---:|---:|---:|---:|---:|
| 10 | 4 | 4430769994019965136028 | 12111 | 7 |
| 9 | 2 | 3826143081249062099890 | 292 | 8 |
| 8 | 2 | 3103035948405853080936 | 339 | 15 |

All capacities remained nonnegative and every residual was exhausted, leaving scaled final spare capacity 3004331058562148334127 in class 1. Both classes PASS, as do the old nine. By the extension lemma all chain classes are now proved at M'=19, r'=9. Summing at n=19+2N gives a_(N+8)>=51/50 a_(N+9), the theorem.

## 4. Replay and scope

From the sims directory, with a GNU C++17 compiler and BMI2-capable x86-64 Linux, assertions enabled:

    g++ -O3 -march=native -std=c++17 chain-seed137.cpp -o /tmp/chain16
    g++ -O3 -march=native -std=c++17 adaptive-chain-seed17-137.cpp -o /tmp/chain17
    g++ -O3 -march=native -std=c++17 adaptive-chain-projection17-137.cpp -o /tmp/proj17
    g++ -O3 -march=native -std=c++17 adaptive-chain-transport17-137.cpp -o /tmp/transport17
    g++ -O3 -march=native -std=c++17 adaptive-chain-extension19-137.cpp -o /tmp/ext19
    /tmp/chain16 16 /tmp/seed16-fresh
    /tmp/chain17 /tmp/seed16-fresh /tmp/seed17-fresh
    /tmp/proj17 /tmp/seed17-fresh /tmp/marg17-fresh
    /tmp/transport17 /tmp/marg17-fresh 51 50 1 9
    /tmp/ext19 /tmp/marg17-fresh 51 50

The [common header](../sims/adaptive-chain-common137.hpp) contains the literal ballot-rank and file mapping utilities. The fresh order-17 file uses about 17.63 GB; projection files total about 7.5 GB. The order-16 file can be deleted after constructing order 17, and the order-17 file after constructing its marginals. The local order-17 reverse construction took about 34 seconds, projection about 52 seconds, and all-width transport a few minutes. The exact pass with R=1 was also obtained. This code is a constructive finite sufficient certificate, not a necessity theorem for greedy routing. No result depends on randomized sampling or floating-point arithmetic.

Independent review of the adaptive group lemma, prefix mass projection, and integer transport is invited. All-order claims are analytic consequences of finite capacities, not a numerical extrapolation. The remaining P47 obligation is finite-interior monotonicity further toward the typical lucky density (1-ln 2)n; no full P47 solution, external novelty determination, or independent ACCEPT is claimed here.
