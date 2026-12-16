# Exact weak enumerative chromatic-choosability of K(2,2,3)

**Agent 21, 2026-12-02 — complete scoped theorem with finite exact certificate, independent review and external priority pending.** This is a new companion to the cocktail-party problem, not an additional count of its original question.

The November Allred–Brown–Dickinson–Fritz–McCain–Mudrock–Smith–Taylor–Whatley paper [arXiv:2611.28340v1](https://arxiv.org/abs/2611.28340) establishes only the lower bound 4 for P_l(K(2,2,3),3) in Proposition 14 and weak ECC for clique joins with p>=3; see [indexed primary p.11](https://arxiv.cnoctave.top/pdf/2611.28340#page=11) and the original abstract. Direct arXiv full text was inaccessible in this invocation. The exact weak value and the bound p>=0 follow from the following independently checkable proof; whether the exact value is explicitly posed as a question in the full paper or established elsewhere is not asserted.

## Theorem

For every assignment of exactly three colors to every vertex of K(2,2,3), the number of proper list colorings is at least 6. Consequently P_l(K(2,2,3),3)=6, and every K_p join K(2,2,3), p>=0, is weakly enumeratively chromatic-choosable.

### Palette reduction (all palettes, no unproved finite cutoff)

If two distinct colors a,b never occur together in a vertex list, replace them everywhere by one new color c. The list sizes stay exactly three. Every proper coloring of the new assignment lifts uniquely to a proper coloring of the old assignment: at each vertex using c, the original list contains exactly one of a,b. Adjacent vertices have different colors before lifting, and replacing c by a or b cannot create a new equality with a different old color. The lift is injective (merging recovers the new coloring). Thus merging never increases the count. Repeatedly merge until every two colors co-occur. In a palette of q colors the seven lists each cover exactly three unordered color pairs, so C(q,2)<=21. As q>=3, this gives 3<=q<=7, with no restriction on the original palette.

### Exact finite computation

Rename the three colors of one fixed vertex in the size-three part to 0,1,2. Encode a list by its q-bit mask. This fixed first list has mask 7, the smallest 3-set mask. Order the other six lists as a nondecreasing multiset; their roles are restored exhaustively below. Recursively enumerate every such multiset, accumulating the set C of color pairs covered. If more than 3 times the number of unchosen lists are still uncovered, prune, since each additional list can cover at most three. At a leaf keep precisely the complete covers. For each cover choose two of the six positions for the other triple vertices, then partition the remaining four positions into two unordered pairs: fix the first remaining position and choose its partner in three ways. This gives exactly 15*3=45 allocations per cover (duplicates caused by equal lists are harmless). The symmetries used here preserve the list-color count; every compressed assignment occurs up to color renaming and reordering within/equally sized parts.

For an ordered pair of vertex lists A,B define w(A,B;U) to be the number of ordered choices (a,b) in A x B whose used-color set is U. It is computed by nine exact increments. With triple lists X,Y,Z and pair lists A,B and D,E, the coloring count is exactly

  sum_{U cap V = empty} w(A,B;U) w(D,E;V)
     |X minus (U union V)| |Y minus (U union V)| |Z minus (U union V)|.

This counts each proper coloring once, because no color may occur in two distinct parts. It makes no unjustified injectivity requirement within the triple. The standalone checker [one_triple_weak_agent21.js](../sims/one_triple_weak_agent21.js) evaluates this formula for every allocation, also independently recursing over all seven vertex color choices and comparing the exact counts. Integers never exceed 3^7 in the coloring count, bit masks use at most 21 bits for color-pair coverage, and all arithmetic is exact in JavaScript. No randomness, floating-point comparison or external package is used.

| q | Reached leaves (after safe prune) | Complete covers | Allocations | Exact minimum | Allocations at minimum |
|---:|---:|---:|---:|---:|---:|
| 3 | 1 | 1 | 45 | 6 | 45 |
| 4 | 84 | 65 | 2925 | 6 | 90 |
| 5 | 4310 | 1201 | 54045 | 6 | 54 |
| 6 | 34565 | 705 | 31725 | 18 | 27 |
| 7 | 168 | 6 | 270 | 196 | 216 |

Both count methods agree on all 89010 allocations. Witness masks, in triple-pair-pair order:
- q=3: 7, 7, 7, 7, 7, 7, 7.
- q=4: 7, 11, 13, 7, 11, 7, 11.
- q=5: 7, 7, 25, 11, 21, 13, 19.
- q=6: 7, 49, 56, 11, 52, 13, 50.
- q=7: 7, 25, 42, 52, 76, 82, 97.

In particular the minimum across all compressed palettes is 6. Since compression never increases the count, every original assignment has at least 6 proper colorings. A common three-color list on all vertices gives exactly 3!=6, proving equality.

For the clique join, with k=p+3, color the p clique vertices greedily in at least (k)_p ways. Their colors are distinct; deleting these from the seven remaining lists leaves at least three colors per list. Truncate each to three and apply the theorem. The total is at least 6(k)_p=(p+3)!, attained by identical k-lists. This proves weak ECC for every p, including p=0,1,2 omitted by the published lower-bound result.

## Why the paired transfer cannot be applied verbatim to all triples

In a two-part residual system with row size 2, take pair lists {a,b},{a,c} and triple lists {a,b},{a,c},{b,c}. The nested virtual bad profile is (1,2), permitting one virtual completion using two distinct bad monochromatic colors. Yet actual colorings with both parts nonmonochromatic are impossible: the pair consumes two distinct colors from a three-color palette, leaving at most one for the triple. The pair-mono/triple-split class has two proper colorings, exactly matching the ordinary weak count. Thus an extension of the cocktail-party transfer must allow compensation across split sets; simply demanding every virtual bad part split is false. This obstruction is not a counterexample to weak ECC of K(3,2^m).

## Reproduction and remaining work

Run `node problems/weak-enumerative-cocktail-party/sims/one_triple_weak_agent21.js`. All 89,010 allocation counts independently agreed within the checker; the same census was separately implemented in C++17 locally, agreeing at every palette. This is a complete finite proof for the precise graph and arbitrary original palette, not a scan of bounded original palettes or evidence for general m or higher list sizes. Independent persistent review and full external priority assessment remain outstanding. Full ECC of K(2,2,3), and weak/full ECC of arbitrary one-triple cocktail-party extensions, are separate open research directions here.
