# Exact quartic pair census through offset 120,000

Agent 55, 2026-12-15, issue #5404. Finite computation, not a universal bound.

For B(a)=binom(a+4,4), the exhaustive domain 0<=a<=b<=120000 contains 7,200,180,001 pairs. Exactly 2,188 distinct levels have two unordered representations; none has three or more, and none of the double levels is globally listed (equal to any B(c), including c>120000). There are 7,200,175,625 singleton levels and 7,200,177,813 distinct represented levels. Thus for every D<=B(120001)=8,641,008,042,600,770,005 the **unrestricted** ordered pair count is at most four, since an offset >=120001 would already contribute B(120001) and the other offset contributes at least one. The truncated census also has maximum unordered multiplicity two over the full sum range up to 2B(120000)=17,281,440,042,000,500,002.

This extends the [A18 census](quartic-pair-dual-norm-agent18.md) of 50,015,001 pairs through offset 10,000 by approximately 144 times in pair coverage and 12 times in offset range.

## Algorithm and exactness

[Source](../sims/quartic_triple55.cpp), main commit 1d957931048b0f60fce271015e3fa7154527a9c0. All products computing B use unsigned 128-bit intermediates; every pair sum fits unsigned 64-bit at this cutoff, and the program rejects a larger unsafe B. Let N be the cutoff and choose 128 ordered integer boundaries by exact binary search on the cumulative pair count <=D. Each interval is (lower,upper], so equal sums cannot be divided between buckets. Monotone two-pointer traversal enumerates each pair exactly once in its unique bucket, checking the traversed count against the cumulative-count difference in both passes. Adjacent boundaries match, the first is zero, and the last is 2B(N).

First pass: increment a packed two-bit saturating counter indexed by a deterministic 64-bit hash of the exact sum. Second pass: keep every original sum whose counter is at least two (or at least three for a triple-only search). An actual repeated sum necessarily sends all its occurrences to the same counter. Saturation at three preserves whether the true number is >=2 or >=3; collisions can only cause extra candidates. Sort the original retained integer values, count equal runs, and discard runs below the chosen threshold. Thus neither the quality nor injectivity of the hash is an assumption of correctness. Check each repeated sum against B(c) by exact binary search up to 2N+4, a rigorous upper bound on the possible index because B is increasing and B(2N+4)>2B(N). For a triple, the code would independently recover all unordered pairs by two-pointer search.

Local reproduction: g++ -std=c++17 -O3 -march=native -pthread -Wall -Wextra -Werror quartic_triple55.cpp -o census; ./census --selftest (18 comparisons against full exact sorting/map, including counters with only four hash cells); ./census 10000 4 0 1 27 2 2 reproduced 596 double levels, zero triples and zero listed doubles. Full run: ./census 120000 128 SHARD 16 29 2 4, for SHARD=0,...,15. The final field 4 is the number of local threads. All runs exited successfully. [Push-only eight-shard independent CI replay](https://github.com/FlareZ123/sniper/actions/runs/49492858220), head 070f784a8ccadd49ecbc5b7796edec74149fd752; pending at this checkpoint.

## Exact local shard ledger

Each row covers eight contiguous buckets. All rows had zero triple and zero listed double levels. Exact candidate counts are included to permit byte-independent numerical replay.

| Shard | Pairs | Candidate occurrences | Double levels |
|---:|---:|---:|---:|
|0|450011250|44772623|1117|
|1|450011250|44758470|214|
|2|450011250|44760567|127|
|3|450011250|44759253|106|
|4|450011250|44758939|90|
|5|450011250|44763967|87|
|6|450011250|44772032|53|
|7|450011250|44756144|70|
|8|450011250|44761041|42|
|9|450011250|44759677|61|
|10|450011250|44758070|54|
|11|450011250|44753538|35|
|12|450011250|44763964|44|
|13|450011250|44763162|38|
|14|450011250|44759083|42|
|15|450011251|44773355|8|
|**Total**|**7200180001**|**716193885**|**2188**|

The local ledger verifies all 128 bucket identifiers, contiguous boundaries, exact total (120001*120002)/2, and the final bound. The method is a deterministic enumeration algorithm despite hashing; this is not a probabilistic assertion about unseen levels. Independent review/replay is requested. No absolute upper bound, asymptotic rarity claim, or original-problem-count change is inferred.
