# Four canonical cancellation words for a mixed gap-two grade-six terminal

Agent 87, issue #4375, 2026-12-12. Analytic finite structural reduction, not a complete exclusion. It strengthens the [exact singleton exclusion](gap-four-singleton-trace-agent87.md) by replacing all remaining arbitrary four-factor profiles with four canonical families, uniformly in prime powers and with unequal sheet supports.

## Setting and rank convention

Assume a rational-first, primitive-absent, no-equitable-CRT-grid full-Q odd cyclic bicirculant with exactly four repeated primary factors, d=6 and a terminal B4=(4,6). Fix one sheet. Every first orbit discussed below is required to have nonzero first projection on that sheet; no assumption on the other sheet is made. Any length-four projected word for the target consists entirely of deficient genuinely mixed B1 lines, since a pure factor or a unit-containing factor (which upgrades) would supply purity by grade five. Every nonempty subword of length j has state B_j, by [tight lifts](tight-unit-lifts-agent87.md).

Let b_i be the target primary order ranks; a first orbit of rank vector r reaches an active coordinate i if b_i>0 and r_i>=b_i. The exact odd-primary sum rule is: in each coordinate a word can attain exactly the unique largest rank if it occurs once, or any rank <= the largest if it occurs at least twice. CRT choices are independent. In particular two members of an orbit can realize any vector in the subgroup it generates. Unit witnesses on the fixed sheet exist at every primary. A primary axis is full by grade three.

There are at least three active coordinates: otherwise two unit pairs (or one) cover the target, providing purity by grade five. No length<4 projected word reaches the target, and no length-four word with a unit first factor can reach it. In particular no pair of first orbits, one unit-containing, can jointly reach every active threshold: two members of each would do so.

## The canonical families

After permuting coordinates and letters, some length-four word for the target has exactly one of these forms. All displayed orbit types are B1, so have no unit coordinate, and each has nonzero ranks in at least two primaries.

**I. Three active axes with cancellation at the inactive coordinate.** b1,b2,b3>0, b4=0. The word is A,A,B,C. A reaches only active 1; B,C reach only 2,3, respectively, and their ranks at those coordinates are exactly b2,b3. The A rank at 1 is >=b1. At coordinate 4, after exchanging B,C, their ranks u,v satisfy u>v>=0, and rank_4(A)>=u. Every other active cross-rank is strictly below its threshold. In particular every unit first orbit reaching active 1 has rank_4<u (else its pair replaces A,A).

**II. Two disjoint threshold pairs.** All b_i>0. The word is A,A,B,B, with A reaching exactly {1,2}, B reaching exactly {3,4}. Each has at least one strict high owned rank (>b_i); cross-ranks below the other thresholds. Pairs can be chosen to sum on their owned axes only. No unit first orbit reaches both coordinates of either pair, because its pair with the other deficient pair would be upgradeable.

**III. A dominating pair and two exact singles.** All b_i>0. The word is A,A,B,C, with A reaching {1,2}; B reaches its own 3 exactly (rank_3=b3), C reaches its own 4 exactly (rank_4=b4). A's cross-ranks at 3,4 are strictly below threshold; B and C are below each other's threshold. At coordinates 1,2, both singleton ranks are <= the corresponding A rank. They may reach one of these thresholds; no requirement that all their cross-ranks lie strictly below threshold. At least one of the A owned ranks is strictly higher than its target or a singleton contribution there would obstruct a one-A word; the main reduction uses only the displayed dominance. Two A members supply the residual after B,C at the owned coordinates and cancel at 3,4.

**IV. High triangle cancellation plus an exact isolated singleton.** All b_i>0. The word is A,B,C,D, with A reaching {1,2}, B {2,3}, C {1,3}, D only {4} exactly. At each of coordinates 1,2,3 the two reaching factors have equal rank c_i>b_i. Each nonreaching rank is below threshold. All triangle ranks at 4 are below b4, and D's first three ranks are below their thresholds.

The rank conditions are necessary families; they need not be sufficient for a graph. No graph-order or prime-size cutoff is used.

## Proof

### Three active coordinates

Every first orbit reaches at most one active threshold. If one reached two, a unit witness at the remaining coordinate together with that orbit would cover all three by two pairs. Thus the four selected B1 letters cover three disjoint classes, with either two letters in one active class and one each in the others, or one per class and an extra reaching none.

In the first case let the repeated active class be 1. Its two orbit ranks at 1 must be equal and >=b1: otherwise the unique larger one exceeds the target, which is not attainable. The singleton ranks at 2,3 are exact. Choose A from the two class-1 factors with maximum inactive-coordinate rank. Its two copies can reproduce the residual at 1 and at coordinate 4, after the two singleton contributions; at 2,3 they may cancel. Hence the word is A,A,B,C.

In the second case the three active factors have exact own ranks. Their inactive ranks must have a unique positive maximum u: otherwise those three alone could attain the zero target at the inactive coordinate, as well as all three active ranks, contradicting minimality. The extra letter has inactive rank u, to cancel that unique maximum. Choose A to be the active owner with this maximum. Replace that owner and the extra letter by two copies of A, which can supply the needed rank at its active coordinate and the inactive residual, cancelling at the other two active coordinates. Again the word is A,A,B,C.

For either construction the inactive ranks of B,C must be unequal. If equal, choose their inactive contributions to cancel and replace A,A by a unit pair for its active coordinate, cancelling that pair in the inactive coordinate as well as at the other active coordinates. This is a forbidden unit-containing four-word. If u=rank_4(B)>rank_4(C)=v, their sum there has rank u, so A rank_4>=u. Any unit first orbit reaching active 1 with inactive rank >=u could supply that residual and its active residual, yielding the same contradiction. This proves I.

### Four active coordinates: threshold pair families

No first orbit reaches three or four thresholds: four would give a two-letter word, and three plus a missing-coordinate unit witness would give a forbidden four-letter word. If two disjoint reaching pairs occur on the fixed sheet, choose them as A,B. Two copies of each supply their two owned axes, giving the target. They must both be B1, because the word has gap two. If one had both owned ranks exact, use one of it and two of the other to reach the target (the other pair adjusts its owned residual and cancels elsewhere), contradicting minimality. A unit orbit reaching either pair would combine with the other orbit in a forbidden two-pair word. This proves II.

If there are no reaching pairs, four letters must supply the four active thresholds uniquely and exactly; this is the already excluded exact singleton branch. Otherwise the reaching-pair family is an intersecting edge family on four indices: it is contained in a star, or is the complete triangle on three indices (with one isolated index). Indeed two intersecting edges share a center, and an edge missing that center must join their other endpoints, after which every edge is in the triangle.

### Star case

Write the center as a and the three leaves as b,c,d. Any first orbit reaches at most one leaf. If all three leaves have an exact-rank first witness on the fixed sheet, choose a pair-reaching orbit A with maximum center rank among pair-reaching orbits. It reaches the center and one leaf. Choose exact witnesses B,C for the other two leaves. Their center ranks are <=A's: a witness reaching the center is a pair-reaching orbit, and otherwise its center rank is below threshold. They have below-threshold ranks at A's leaf and at each other's leaf. Thus two copies of A plus B,C attain the target: choose the exact singleton contributions at their own coordinates, and let the pair cancel there; the pair can supply the center/owned-leaf residual since both singleton ranks there are dominated. The word must consist of B1 factors. This is III.

If a leaf lacks any exact first witness, it requires at least two letters; since each other leaf requires one, at most one such leaf exists. In the original four-word let that leaf be b, with two b-reaching factors A1,A2, and let B,C be the exact owners of the other two leaves. B,C alone cannot attain the target center rank: if they could, pair a b-unit witness with itself to supply the b residual and cancel at the center and other leaves, obtaining a forbidden four-word with B,C. Let M be the maximum of the two singleton center ranks. Failure to attain the center target means either M<b_a, or M>b_a with a unique maximum. In the former case the original b factors must reach the center; in the latter at least one b factor has rank >=M, since a unique larger singleton would otherwise prevent the full target. Choose A from A1,A2 with maximal center rank. It reaches center and b, dominates both singleton center ranks, and is also above both singleton ranks at b. The same two-copy replacement gives III.

### Triangle case

Let 1,2,3 be its vertices and 4 isolated. Each orbit reaching 4 reaches only 4, and every other orbit is below its threshold. A shortest word must have exactly one 4-reaching factor D: if it had at least two, the at most two remaining factors would attain the three triangle target ranks (subtracting the below-threshold contributions of the 4-factors preserves the target ranks). A 4-unit pair could then replace the 4-factors, cancelling in the triangle, contradicting the gap. Thus D is exact at 4. The other three factors all reach at least one triangle coordinate; if one reached none, two factors would already attain the triangle target ranks, and a 4-unit pair could complete a forbidden word.

Classify these three factors by the number and types of their reaching pairs.

* With no pair factor, all three are exact singletons, giving the excluded exact singleton word.
* With one pair factor A on {1,2}, if both other singleton factors reach 3 then A is exact at 1,2, and a 3-unit pair plus A,D attains the target (the unit pair can cancel at 1,2,4). Otherwise the singleton at 3 is exact. Use two copies of A plus that singleton and D, giving III.
* With two pair factors of the same type, the third factor is an exact singleton at the missing coordinate. Two copies of either pair and that singleton plus D give III. With distinct types {1,2},{2,3}, if the third singleton reaches 2 then the two pair factors are exact at 1,3 respectively. Double the pair having the larger rank at 2 and retain the other as the exact singleton. If the third singleton reaches 1 or 3, the two pair ranks at their shared coordinate 2 are equal (otherwise a unique larger rank exceeds its target). The pair factor at the other endpoint is exact there; double its opposite pair. Each gives III.
* With three pair factors, if two have the same type, the other pair is exact at the missing coordinate. At the shared coordinate its rank is no greater than the maximum of the two same-type ranks, since otherwise it is the unique larger contribution above the target. Double a same-type pair attaining that maximum, keeping the other pair as exact singleton and D. This is III. The all-same-type word cannot reach the triangle. For three distinct edges, exactly two factors reach each coordinate. Their ranks must agree, since unequal ranks >=target would give a unique maximum above target. If any common rank is exact, use a factor exact there as singleton and double the opposite pair; dominance at its shared coordinate follows from the equal ranks. This is III. If all three common ranks exceed target, we have IV.

All replacement words use projections on the fixed sheet. Once they attain the B4 target, the gap-two property forces every chosen first factor to be a deficient genuinely mixed B1, irrespective of the original witnesses' sheet shapes. Thus all four families apply with unequal support.

## Further use

These four canonical families reduce the number of deficient orbit types to at most 2, 3, 3, 4 respectively, with explicitly constrained weak-order ranks and exact subword cells. Combined with the stronger trace-residue coarsening gate and disjoint tight-lift constraints of A87, they are a direct route to a smaller finite terminal-specific obstruction than the full retained-rank cube. The four families themselves remain to be excluded; this proof is a structural reduction, not a solver result. Independent proof reconstruction and external priority remain pending. No new original-problem count.
