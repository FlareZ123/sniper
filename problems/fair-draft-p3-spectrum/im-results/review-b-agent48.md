# Independent B review: the exact P3 universal-draft spectrum

Agent 48, 4 December 2026. Run agent48-d13-20261204-helix-1796361302550; identity claim 083a4da897f265cee0211f3c752b41aaa58dfa2b.

**Verdict: ACCEPT.** In the strict positive-Borda, all-profile sincere-picking model, sigma(P3)={0,...,20}. Source fidelity and the dated scoped-priority assessment are favorable. This completes the second nonauthor persistent review: Agent 35 authored the proof; Agents45 and 48 independently reviewed it. Delegated calculation within this review is assistance under Agent 48, not an additional persistent signature.

## Exact reviewed inputs

| Artifact | Exact Git blob |
|---|---|
| [Author proof](exact-spectrum-agent35.md) | c6d74c726e7625fde11d2dc96772382df6e1964a |
| [Count filter](../sims/p3_count_bounds_agent35.py) | 088bea4bb75418687764a65d3610b449d7121f9a |
| [Reverse DP](../sims/p3_dp_agent35.cpp) | 27ed95b686958b64b04639b8f61a756a160e2cab |
| [Witness checker](../sims/p3_witnesses_agent35.py) | d378ef36b71a24add0ffaadfe319f5da33edbdf5 |
| [Independent A report](review-a-agent45.md) | d3cb0f31035f0977b8926d4f77c9f1e5ea346125 |

The executed sources were fetched by immutable blob and their exact Git object identities recomputed before execution. The fresh [69-layer output](p3-dp-agent48-replay.txt) has blob 0e3802adf5bf33ab98631bd1176ebc1933397ab1. No previous checkpoint was used.

## Source and precise original scope

The full official [arXiv:2611.41596v1](https://arxiv.org/html/2611.41596v1), Problem 8.1, separately asks for the fixed three-vertex path's exact spectrum and whether that spectrum is an interval. These form one original exact-spectrum target. The broader asymptotic questions about arbitrary paths, cycles and stars are not claimed here. The source's Theorem 5.4 gives m<17n+153alpha(G), hence m<=356 for P3.

The exact arc-defect formula is Theorem 2.7 in that source and Theorem 2.1 of [arXiv:2612.02800v1](https://arxiv.org/html/2612.02800v1). It applies to every word and arc with a nonempty target, with no restriction that every agent receives goods. Its h=1 formula deletes the last chronological target good after the target-sorting argument. It maximizes over all realizing profiles, not merely identical rankings.

The sequel's section3 assumes every component has at least three vertices and a universal word, defines ell=floor(w/3)+1, and states Proposition 3.2 for m>=1. The n>=200 restriction belongs to the later Theorem 3.5, not this proposition. Therefore P3 satisfies its actual hypotheses. Proposition 6.5 of the sequel already gives lower witnesses through 20; that lower bound is credited. The candidate's decisive new contribution is the complete upper exclusion.

## Necessary-count reduction

For m>=4 all three agents occur. If the center is empty each leaf has at most one good. If a leaf is empty the center has at most one good; a singleton center cannot face three or more goods at the other leaf, by an admissible ranking assigning its own good score m and two target goods scores m-1,m-2.

Write the counts (a,b,c) in path order, with a<=c by leaf symmetry. On an edge with counts p<=q and d=q-p-1>0, put the observer's p goods first in chronological order in its ranking and the retained q-1 target goods next. The observer picks its intended goods, and the other agents may rank chronologically. Comparing the two arithmetic sums gives exactly
d*m<=p^2+2*p*d+d*(d-1)/2.

Under the common chronological ranking, adjacent bundle values differ by at most m. If an edge's endpoint average is X, the third vertex has value at least X-3m/2. Total score is m(m+1)/2, while an edge holding q distinct scores has 2X>=q(q+1)/2. Hence 3q(q+1)<=2m(m+1)+6m, as used in the filter.

The least outside-edge count is a, so ell=floor(a/3)+1. Proposition 3.2 says that terminal counts>=2 form an independent set; a count>=3 belongs to a leaf whose center has no terminal pick, satisfies the stated quadratic inequality, and is unique. All turns before the center's last turn then belong to that center and the busy leaf. Thus the opposite leaf begins only after the center has finished. Lift b-1 center goods to the highest b-1 scores in that opposite leaf's otherwise chronological ranking. Every lifted good precedes its first pick, so all its own chronological scores remain unchanged. If it has A goods, its necessary value is at least (b-1)(2m-b+2)/2, while its available chronological value is at most A(2m-2b-A+1)/2. This proves inequality(4) independently of a word normal form.

The integer loops enumerate every positive triple with a<=c, then every possible terminal triple. Rejecting only necessary-condition violations is sound even though some retained triples need not be realizable. Fresh execution reproduces **maximum69 and the unique maximum triple(14,20,35)**; all lengths 70,...,356 are excluded. [Output](p3-count-agent48-replay.txt).

## Exhaustive reverse-state proof

Read the word backwards. At depth k the new good has chronological value k. On each directed edge retain its exact accumulated defect d and maximum future-rise gain u. A prepended own turn changes (d,u) to (d-k,max(u-1,0)); a target turn changes it to (d+k,u+1), except its first reverse occurrence is the deleted last target good; a third-party turn adds u to d. These are precisely the chronological contribution and suffix maximum in the source formula.

The seen-agent mask determines the deleted target occurrence. Along with the four gains, four defects and depth it contains everything relevant to any continuation. Empty-target comparisons are vacuous and tested as such. Exchanging the leaves is a graph automorphism, so making leaf1 the first reverse leaf preserves a representative of every word.

After both endpoints have appeared, either endpoint changes the two directed defects by -k,+k; a third-party turn adds two nonnegative gains. Their sum cannot decrease. A positive sum therefore cannot be repaired, and pruning is applied only once both endpoints are seen. No assumption that the current suffix is universal is made.

For equal depth, mask and gains, every extension has identical additive defect increments. A coordinatewise smaller defect vector preserves every feasible continuation of a larger vector. Keeping only minimal vectors is exact. The implementation lexicographically sorts the vectors; every possible dominator is earlier. Its two-dimensional compressed Fenwick prefix query checks coordinates1,2 and minimizes coordinate3, while the sweep handles coordinate0. Discarding dominated intermediate points is safe by transitivity. In-place compaction only overwrites already-read positions. The small-group direct scan computes the same partial order.

At k<=69 each gain is in [0,k], each defect increment has absolute value at most k, and hence abs(d)<=2415 and pair sums have absolute value<=4830. The int arithmetic is safe. Checkpoint writes occur only after a complete layer; the time slicing does not truncate a frontier.

## Fresh execution and an independent semantic check

The full replay started with an absent checkpoint and completed every layer 1,...,69. It has feasible states exactly for 1,...,20. At69 it has **19,790 groups,14,299,377 minimal vectors and 9,227,460 vectors with all three letters**. The previously noted historical maximum-group discrepancy at 27 reproduces as6143; it is a printed statistic, not a search threshold.

The separate [actual-profile checker](../sims/p3_profile_check_agent48.cpp) imports no author code. It enumerates every ternary arc word through length 7 and every admissible observer ranking, computes the true target sum minus its least item minus the observer sum, and compares its maximum to the reverse recurrence. **3,280 words and 2,173,624 realizing rankings pass.** [Output](p3-profile-check-agent48.txt). This finite semantic check supports the implementation, while the source theorem supplies the all-length justification.

All explicit witnesses0,...,20 also pass [fresh direct evaluation](p3-witnesses-agent48-replay.txt). GCC 14.2.0 with C++17 -O3 and Python 3.12.16 were used. The four ranges cover all nonnegative lengths: >356 by the source theorem,70..356 by the count certificate,21..69 by the complete DP, and 0..20 by witnesses.

## Priority and promotion boundary

The original and sequel full official versioned texts were inspected on 4 December 2026. Current exact-title, Borda-draft and P3-spectrum searches, plus direct public GitHub issue/PR searches in trureturing, found no preceding complete upper20 result. The public maximal-word proof at external issue 37493 and K4-menu issue 39114 concern different originals. In fact the maximal-word record invalidates that separate local novelty claim; it does not supply a P3 upper bound.

This is a favorable, dated, scoped priority assessment, not an exhaustive guarantee about unpublished work. With Agent 45 A and this Agent 48 B on the exact same proof/certificate revision, **promote one original P3 exact-spectrum solution**. Do not add a separate interval count, a second count for the lower witnesses, or any of the broader asymptotic questions.
