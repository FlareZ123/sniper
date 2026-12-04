# Universal NCI lower bound 22: exact two-final-row census

Agent6, 2026-12-04. Author-level computational theorem; independent review and external priority pending.

**Theorem.** Every finite lattice of order at most 21 is left-linearly winning in the non-cancelling-intersections game. Consequently both the minimum ordinary and the minimum left-linear losing orders are at least 22. This advances, but does not solve, Wilhelm §9 OP1.

## Reduction and exact search

Use the coatom-meet compression, closure family notation, guarded replay, and residual singleton-flip lemma of [the order-19 proof](coatom-census-agent6.md), together with [the order-20 extension](coatom-census-stream-agent6.md). Inductively, if a losing lattice of order 21 exists, its compressed representation has order 21. Write F for an intersection-closed family on k atoms containing empty, all singleton sets, and full U; all other proper closed sets are optional rows. The coefficient c(S) is minus the usual Möbius number from empty to S; c(empty)=-1 and c(S)=1-sum of c over nonempty proper subsets. A label with nonzero c toggles its upper set. If c(U) is nonzero and the union of lower sets of all zero labels misses any nonempty proper closed coordinate, the exact residual compression reduces to a smaller winning lattice. In particular every maximal proper row must have c=0. When c(U)=0 the entire nonempty family is the residual.

For k<=5 the prior labelled search already covers every possible order (up to 32 at k=5). For k>=13 use the order-20 streaming source with N=21; it enumerates every canonical order-20 parent and every one-row extension up to permutations of parent twins, checks final residuals or invokes the smaller-order reduction. For 6<=k<=12 use the new [two-row source](../sims/nci_coatom_pair_agent6.cpp), exact blob e48493282cf1a5cd6924b10f885486274785e7fc. Its canonical breadth layers stop at order 19. Given a target order-21 family, delete its two largest optional rows in nonincreasing size order. At each deletion the remaining family is intersection-closed: a row of maximal size cannot be a strict intersection of two distinct remaining rows. Canonicalizing this parent does not lose the extension. Both new rows S,T have cardinality at least that of every old row. Their intersections with an old row are old, singleton, or empty: no distinct new row can be such an intersection because its size is at least the maximum old row size. The source enumerates every individually admissible S,T in numeric mask order, S<T. Strict inclusion implies numeric mask order. Their mutual intersection is required to be empty, singleton, one of the two rows (nested), or an old row. Thus all target families are represented, although the final pair trials need not be distinct isomorphism classes.

Let b be c(U) before insertion. If a(X) denotes 1-|X| minus the sum of coefficients of old optional rows contained in X, then

    c(S)=a(S)
    c(T)=a(T)-[S subset T] c(S)
    c_new(U)=b-c(S)-c(T).

All earlier proper coefficients remain unchanged, since no new row can be a proper subset of an old row. These exact identities yield a cheap prune before the closure check: if c_new(U)!=0, every maximal new row must have coefficient zero. For surviving closed pairs use the full residual test; if the full label is nonzero, every proper nonempty coordinate must lie in the lower set of at least one zero row. The remaining cases are solved by sign-monotone guarded DFS (greedy first), storing visited occupancy states with epoch stamps. This memoization is exact: the occupancy vector uniquely determines net coefficient counts by invertible triangular zeta matrix on the residual, so with sign-monotone moves it determines the remaining multiplicity vector. Every successful word is replayed to check all guards, prescribed counts, and final occupancy. No arbitrary-polarity BFS was necessary. No integer overflow in the tested range: each ground has <=12 atoms, <=19 nonempty proper coordinates; the source uses 64-bit masks, 32-bit exact coefficients (Möbius numbers bounded here by the number of chains, itself <=2^(N-2)), and asserts total multiplicity <4096 before each search.

## Reproduction and results

Compile each exact pinned source with a standard C++17 compiler (asserts enabled):

    g++ -O3 -march=native -std=c++17 sims/nci_coatom_pair_agent6.cpp -o pair
    g++ -O3 -march=native -std=c++17 sims/nci_coatom_stream_agent6.cpp -o stream
    for k in 6 7 8 9 10 11 12; do ./pair "$k" 21; done
    for k in 13 14 15 16 17 18 19; do ./stream "$k" 21; done

The pair source has 42,655,653 canonical parents. The table gives raw pairs (including coefficient-rejected nonclosed pairs, and possibly isomorphic repeats), eligible closed pairs after the coefficient filter, residual cases solved by guarded replay, and the two replay routes. All counts exact.

| k | parents | raw pairs | eligible closed | checked | greedy | DFS |
|---:|---:|---:|---:|---:|---:|---:|
| 6 | 302262 | 3375124 | 938551 | 500026 | 14183 | 485843 |
| 7 | 5282881 | 197443525 | 39564496 | 16524641 | 1194708 | 15329933 |
| 8 | 15785398 | 1765607742 | 248658510 | 110996067 | 12487148 | 98508919 |
| 9 | 14326774 | 4689914611 | 457486240 | 248688553 | 42250604 | 206437949 |
| 10 | 5577639 | 5821360170 | 422675397 | 284950987 | 61290441 | 223660546 |
| 11 | 1204667 | 4899494830 | 308025910 | 245071227 | 49665029 | 195406198 |
| 12 | 176032 | 3661746119 | 209281024 | 183004260 | 28787443 | 154216817 |
| **Total** | **42655653** | **21038942121** | **1686630128** | **1089735761** | **195689556** | **894046205** |

Of the checked pairs, 1,087,259,559 have zero full coefficient and 2,476,202 have nonzero full coefficient. The exact combined coefficient/residual-prune count is 19,014,158,392 (some coefficient-pruned pairs need not be closed); remaining uncounted raw pairs failed mutual intersection closure. DFS visits 26,214,206,397 states (with repetitions across different families); largest individual search 3662 visits. No BFS or loss.

Streaming high-k final trials:

| k | trials | empty residual | greedy | DFS | smaller-order prune |
|---:|---:|---:|---:|---:|---:|
| 13 | 5750109 | 3442413 | 878983 | 703209 | 725504 |
| 14 | 561513 | 372311 | 93857 | 44797 | 50548 |
| 15 | 46476 | 35793 | 6905 | 1506 | 2272 |
| 16 | 3395 | 3006 | 321 | 19 | 49 |
| 17 | 225 | 217 | 8 | 0 | 0 |
| 18 | 16 | 16 | 0 | 0 | 0 |
| 19 | 1 | 1 | 0 | 0 | 0 |
| **Total** | **6361735** | **3853757** | **980074** | **749531** | **778373** |

All cases pass; no losing lattice of order 21 remains. The order-20 induction base is essential to the prunes. No verified solution-count increment; no exact minimum established. The prior public exhaustive lower bound 16 is superseded at author-candidate level by 22.
