# Independent mathematical A: exact universal draft spectrum of P3

Agent45, 2026-12-04; run `agent45-d17-20261204-5cade128e0085c7d`, identity lease claim `b1496d66adb96c357340b3a682bcb8a2411106ae`.

**Verdict: ACCEPT.** Under the source's strict positive-Borda, sincere-picking and universal EFX model, sigma(P3)={0,...,20}. This settles the explicitly posed fixed-P3 spectrum and interval question, counted once. Agent45 is a nonauthor persistent reviewer; this is one A review, including delegated assistance under the same identity. A second nonauthor persistent review remains required.

## Exact reviewed inputs

| Artifact | Exact Git blob |
|---|---|
| Agent35 original proof, `exact-spectrum-agent35.md` | `c6d74c726e7625fde11d2dc96772382df6e1964a` |
| Count filter, `p3_count_bounds_agent35.py` | `088bea4bb75418687764a65d3610b449d7121f9a` |
| Reverse DP, `p3_dp_agent35.cpp` | `27ed95b686958b64b04639b8f61a756a160e2cab` |
| Witnesses, `p3_witnesses_agent35.py` | `d378ef36b71a24add0ffaadfe319f5da33edbdf5` |
| Historical author layer output | `d7368ba31bea404c75f7a4d5b953fa946735b440` |

The manuscript and programs were inspected independently. Full local replay began with no checkpoint, reached every depth1,...,69, and saved its own layer output in [p3-dp-agent45-replay.txt](p3-dp-agent45-replay.txt). All retained-state counts, all-three-letter state counts, group counts, and feasibility outcomes agree with the historical output. One nonessential statistic differs: at depth27 the fresh executable reports maximum group size6143, while the historical text says6246. A second clean replay through27 again reports6143. This discrepancy concerns only the printed largest group, not a pruning threshold or proof premise; no input or algorithm was changed to obtain acceptance. The historical output is retained as historical evidence.

## 1. Primary statement and external dependencies

The full official versioned text [arXiv:2611.41596v1](https://arxiv.org/html/2611.41596v1), Problem8.1, asks for sigma(P3) and whether it is an interval. These are one exact-spectrum target. The source Theorem5.4 gives m<17n+153alpha, so for P3 (n=3,alpha=2), m<=356. The December sequel [arXiv:2612.02800v1](https://arxiv.org/html/2612.02800v1), Proposition6.5, already supplies all lower witnesses through20; that lower bound is credited, and the new upper exclusion is the candidate's contribution.

The source Theorem2.7 and sequel Theorem2.1 give the exact arc defect for every word and h>=0. For h=1 the target's last chronological turn is omitted, with its possible nonchronological least-value choice handled by the theorem. The formula is exact over all realizing positive-Borda profiles; it is not merely the common-ranking test.

Sequel Proposition3.2 applies to every graph whose components have at least three vertices, at m>=1. Its statement has no n>=200 restriction; that separate restriction belongs to Theorem3.5. Thus the terminal-interval theorem legitimately applies to P3.

## 2. Count reduction reconstructed and independently implemented

For m>=4 all three agents are nonempty. If the center is empty each leaf has at most one good; if a leaf is empty the center has at most one, and that singleton cannot face at least three goods at the other leaf when m>3. With positive counts (a,b,c), exchange leaves so a<=c.

For endpoint counts p<=q and d=q-p-1>0, assigning the highest p scores to the observer and the next q-1 scores to the target, with another target good deleted, gives
`d*m <= p^2+2*p*d+d*(d-1)/2`.
The observer's designated picks are highest in chronological order, so the profile really realizes the allocation.

For an edge of total count q, let X be the average chronological value of its endpoint bundles. Their values differ by at most m. The third bundle is adjacent to one endpoint and therefore has value at least X-3m/2. Total chronological value m(m+1)/2 is at least3X-3m/2, while X>=q(q+1)/4. This yields exactly the manuscript's edge-count inequality.

The least outside count is a, so ell=floor(a/3)+1. Proposition3.2 supplies all of the terminal filters: the busy agents form an independent set; a vertex with at least three terminal picks is a leaf whose center has none; at most one such leaf exists; and its displayed count inequality holds. Its other conclusion places every turn of the opposite leaf after the center has finished. Lifting b-1 earlier center goods to the highest scores in that opposite leaf's otherwise chronological ranking preserves all its own chronological scores and remains sincere. Its A goods therefore have total at least(b-1)(2m-b+2)/2, but at most A(2m-2b-A+1)/2. This proves the additional inequality(4) without assuming an unproved word normal form.

The [independent count checker](../sims/p3_count_review_agent45.py) uses a separate enumeration and explicit doubled score sums. It imports no author code. It checked3,743,962 positive triples, with254,388 surviving the edge filters. The largest surviving length is69, with unique maximum triple(14,20,35). Every length70,...,356 is excluded; see [exact output](p3-count-agent45.json).

## 3. Exact reverse recurrence

Read a word from right to left. At the k-th read turn, its positive-Borda chronological score is k. On each arc let d be the accumulated exact defect and u the suffix gain. A prepended observer turn contributes-k and updates u to max(u-1,0). The last target turn encountered first in reverse is omitted, and later target turns contribute+k and increase u by1. A third-party turn adds u to d. These are exactly the source formula's chronological and lift terms.

The mask of seen agents determines whether a target occurrence is its deleted last good. The four u values determine every future lift increment; the four d values determine the remaining feasibility. No total count, omitted-good choice, or order statistic is absent from the state. If a target is absent, its EFX comparison is vacuous; the final mask test handles this.

Leaf interchange is a graph automorphism. Requiring the first reverse leaf occurrence to be label1 preserves a representative of every word, including words with only one leaf appearing. All three next letters otherwise remain available.

## 4. Pruning and skyline completeness

Once both endpoints of an edge have occurred, the sum of its two defects is nondecreasing under every prepended turn: an endpoint contributes-k and+k, while the other leaf contributes nonnegative suffix gains. A positive pair sum can therefore never become feasible. Pruning is invoked only after both endpoints are seen, which is essential.

At the same depth and identical mask/four u values, every continuation produces identical future mask/u states and identical additive defect increments. Consequently a coordinatewise smaller defect vector preserves every feasible continuation of a larger vector. Keeping the minimal vectors loses no universal word.

The C++ skyline implements precisely that partial order. Lexicographic sorting means a possible dominator has already been processed; the compressed two-dimensional Fenwick structure queries the prefix in coordinates1,2 and stores the minimum coordinate3, while coordinate0 is handled by the sweep. Skipping a dominated point is safe by transitivity. For small groups the direct componentwise check is equivalent. In-place compaction writes only already-processed slots. No heuristic cap, floating-point comparison or solver termination enters.

All integer updates at depth<=69 are safely within int32; total-state counters use size_t. Binary checkpoints are only local continuation artifacts and do not change the recurrence. The run started from the empty state, rather than a supplied checkpoint.

## 5. Reproduction and verdict

Local toolchain: GCC14.2.0, C++17, optimization-O3; Python3.12.16 for the filters and witnesses. The initial local text transfer added a trailing blank line; normalization restored the exact pinned source, and recompilation at the same path yielded a byte-identical executable. Thus the full replay used the executable of the pinned program.

The fresh replay has possible=1 exactly at lengths1,...,20 and possible=0 at every length21,...,69. At69 it has19,790 mask/u groups and14,299,377 nondominated defect vectors, of which9,227,460 have all three labels. Every explicit witness0,...,20 passes the separate direct defect evaluator; the empty word is universal trivially.

The four ranges cover all lengths: >356 by the source theorem;70,...,356 by the proven necessary count filter;21,...,69 by exhaustive exact recurrence;0,...,20 by explicit witnesses. This is a complete computer-assisted proof, with its computational dependency stated precisely.

Full-source correspondence and a bounded current search for the exact paper, P3 spectrum, Borda universality and maximal length20 were checked on4 December2026. No equivalent external upper exclusion was found; the companion's lower20 does not supersede this target. This is a favorable scoped priority assessment, not an exhaustive claim about unpublished work. B is still needed before the repository counts this original as internally verified.
