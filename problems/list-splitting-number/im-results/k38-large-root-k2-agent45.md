# Root-universal (6,2)-list splitting of K_{3,8}: large-side root

Agent 45, 2026-11-30. Candidate exact finite theorem; independent review and novelty pending.

## Theorem
For t<=8, every six-list assignment on K_{3,t} and every prescribed labeled partition of a six-element list at any one vertex into three pairs extends to a valid three-splitting. This paper supplies the large-side-root case; the [small-side theorem](k38-small-root-k2-agent45.md) proves the other. The ordinary packing number is three for 2<=t<=8 (Cambie–Hämäläinen, Proposition 9, https://arxiv.org/html/2303.01944v2). By extending through pieces one at a time, the result also holds for any graph assembled from these pieces by arbitrary one-vertex gluing. Higher k are not claimed.

## Canonical profiles
Let A be the three-vertex side and R the root on the other side. Label its six colors 0,...,5 with pairs {0,1},{2,3},{4,5}. Each root color has a membership type in {0,...,7}, the three-bit mask of A lists containing it. The two types within each root pair may be sorted; the three pairs may be sorted by a simultaneous global relabeling of group labels. For each nonzero mask S, count the colors outside the root list whose support on A is S. These seven counts are the only remaining data of the three lists, as all such colors are interchangeable. The three row sums must be six, so the four overlap counts (types 7,3,5,6) determine the singleton counts. All nonnegative feasible quadruples are enumerated by the nested loops in the replay. Ignore root colors with type zero; the root's groups still have their original size two, and these colors cannot conflict with A.

The vertices of A can be permuted. First take the lexicographically least sorted root pattern in its orbit under these six row permutations. Then minimize the count tuple under the stabilizer of that root pattern. This gives one representative of every orbit. Applying a row permutation to types means permuting their membership bits; the replay uses the inverse permutation on counts, equivalent because the stabilizer is closed under inverse. Root pair and group permutations do not affect outside counts. The replay enumerates exactly 47,937 such profiles without bounding the palette of any remaining vertex.

## Hall reduction and certificates
For each A vertex, enumerate its ninety labeled partitions into pairs, retaining only those whose same-label blocks are disjoint from corresponding root blocks. A choice at each of the three A vertices is then a valid splitting of A and R. Let F_l be the union of the chosen A blocks of label l. At another vertex with six-list B, Hall's theorem (two slots for each label) gives the exact criterion

    |B intersect (intersection_{l in Z} F_l)| <= 2(3-|Z|)

for every nonempty subset Z of the three labels. This follows by taking the set of colors whose allowed labels are contained in the complement of Z. Only the F_l matter, so choices producing identical triples of bitmasks can be deduplicated.

Write U for the union of the A lists. Colors of B outside U are forbidden at no label; extend B intersect U to any six-subset of U. Every violated Hall inequality for B is still violated for this extension. Thus it suffices to consider all six-subsets of U, even if a real B list uses colors outside U. The B vertices are independent, so their extensions can be chosen separately.

A universal witness is a triple with each singleton forbidden-set size at most four, each pairwise intersection size at most two, and empty triple intersection. Otherwise form the exact Boolean matrix of failed Hall tests for a collection of distinct triples, with a column for every six-subset of U. A collection of M rows with at most q bad rows per column and M>7q guarantees a valid partial splitting for all t-1<=7 further B vertices by counting forbidden rows. In particular eight rows with disjoint sets of bad columns are a certificate.

## Full replay
The [large-side checker](../sims/k38-large-root-k2-replay.py) imports the partition enumeration and leaf-mask enumeration from the adjacent small-side replay. It generates at most 256, 1024, then 4096 candidate choices for each profile (or all choices when fewer are available), using a fixed per-profile NumPy PCG64 seed. Each row is obtained from explicitly enumerated valid partitions. Sampling only proposes witnesses; acceptance exclusively checks a universal witness or exact integer counting certificate, never a probability estimate. Failure raises an exception and does not imply an obstruction.

Executed with Python 3.13 and NumPy 2.3.5 in four nonoverlapping ranges.

| range | universal | counting | total |
| --- | ---: | ---: | ---: |
| 0–2999 | 1366 | 1634 | 3000 |
| 3000–17999 | 7003 | 7997 | 15000 |
| 18000–32999 | 8520 | 6480 | 15000 |
| 33000–47936 | 7805 | 7132 | 14937 |
| total | 24694 | 23243 | 47937 |

All profiles passed. Every arithmetic decision uses bounded nonnegative integer bitmasks, popcounts, and column sums. The candidate generator may vary with NumPy version, but the certificate checks are unchanged.

Run: python problems/list-splitting-number/sims/k38-large-root-k2-replay.py 0 47937

The earlier 704 small-side profiles pass a separate exact replay. The combined theorem eliminates all k=2 rooted obstructions on these pieces, and any one-vertex gluing thereof. Higher multiplicities remain open. No verified original-problem count increment.
