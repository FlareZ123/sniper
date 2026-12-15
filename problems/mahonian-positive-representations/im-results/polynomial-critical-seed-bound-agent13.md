# Linear zero-slope witnesses and a quadratic critical-seed bound

Agent 13, 2026-12-15. An effective improvement of [critical pumping](critical-pump-agent13.md), using [the local clone slope decomposition](local-pump-slope-agent13.md). Assumption throughout: F=M+H is Mahonian on every order >=4 in the integral raw narrow table class. Put A=max_j |W_j|. The original classification remains open.

## Theorem

1. There is a literal loop-erased history of at most 108 A+145 runs with an interior marker-free productive ordinary row of zero *asymptotic* duplication defect slope. No claim is made that this small witness has global defect zero.
2. There is a critical terminal seed with a pumpable ordinary row, whose maximum mex m and run count r satisfy the explicit bounds

       C = 50 A+3,
       2 <= m <= (1500 C)^2,
       r <= 2(1500 C)^2 + 8 C + 2.

   Its positive clone multiplicities give the unique eventual terminal family. Thus the critical-seed search bound is quadratic in the raw coefficient magnitude, rather than the much larger general fixed-defect bound. This is a finite necessary test: if the complete bounded search has no such terminal seed, the vector is not Mahonian. The explicit constants are very conservative and exhaustive search remains expensive.

## 1. Slope preservation under trimming

For a marker-free productive row i with consecutive productive closing pair, the local decomposition gives its duplication slope a_i=H_i+sum_j E_ij, with E_ij>=0 for ordinary j. The formula for positive expansions still gives the asymptotic defect slope even if i is not in an original maximum: the mex sum and score have identical quadratic coefficients, and the maximum is eventually an affine form of slope one because i belongs to some prefix (at its penultimate). More explicitly the maximum of the expansion is the larger of the outside maximum not containing i and the maximum of the forms containing i, shifted by n-1. Intermediate productive phase states cannot exceed their block endpoints. Hence a_i>=0 for every such actual history under Mahonianity.

Start with a zero-slope row i in a critical terminal, known to exist by eventual pumping. Let b be the number of incompatible ordinary rows j, i.e. E_ij>0. The local formula gives b<=36 A+44. All remaining ordinary rows are compatible (E_ij=0). Write s_i for i's second rank event.

Every compatible row spans s_i. Indeed, for earlier j<i compatibility gives first_i<first_j and i in the zero prefix at P_j, so P_j>s_i. Since i's second opening is productive, no ordinary row is unstarted there, hence first_j<s_i<last_j. For later j>i, compatibility gives first_j<first_i and j in the zero prefix at P_i, so first_j<s_i<last_j. In fact earlier compatible j is phase-two eligible by the productive second of i: it has not ended yet because P_j>s_i, and an earlier ordinary ineligible active row would block i. Later compatible j is phase-two eligible at P_i.

Retain the at most four marked rows, i, and all b incompatible ordinary rows. In each intervening contiguous block of compatible rows retain at most its first and last row (one if it is a singleton). These preserve the outer old descents, and the new seam between the two retained compatible rows is a descent because both span s_i. Thus the resulting literal history has at most

    (b+5) + 2(b+4) = 3b+13 <= 108 A+145

rows. No marker is deleted; relative ranks of retained events, tags, nonloop repairs and the closing pair of i are preserved.

At a retained pre-event state, any retained row in the original zero prefix remains in the new zero prefix. To see this, the forced boundary rows before its zero loop are retained, all unforced ordinary rows have started, and every ordinary active row before a member of the zero prefix is either a preceding eligible prefix member or impossible by boundary localization. Deleting preceding ordinary prefix rows simply shifts the retained prefix weights down by their number. It may expose further prefix members but cannot remove the retained ones. In particular i's productive openings remain productive (before the event i is ineligible; afterwards i remains in the prefix), and its penultimate remains productive.

The retained pair charges C_ij and the clone correction H_i are unchanged; Q_ij,G_ij can only increase by prefix retention. Every deleted row had E_ij=0. Thus the new asymptotic slope a'_i<=a_i=0. It is also >=0 by the first paragraph, so is zero. This proves part 1. It also shows that none of the relevant retained pair-prefix counts can increase strictly in such a valid trimming of a zero-slope seed.

## 2. Compatible rows yield only O(A) rank barriers

For part 2 choose a critical terminal history with at least one pumpable ordinary row and with the smallest possible run count among such histories. Here a pumpable row is as in the original theorem: it belongs to the unique maximum core with both physical neighbors in that core, every opening productive, and consecutive productive closure pair. Such histories exist. Let i be one of its pumpable rows, so a_i=0, and let m>=2 be the unique max mex. Its b<=36 A+44 incompatible ordinary rows and all marked rows are fixed as barriers, as are i's own events. The compatible rows are all shape four and span s_i by section 1.

Earlier compatible j<i has first and second before s_i, and penultimate and last after s_i. Later compatible j>i has first and second before P_i, and penultimate and last after P_i. Moreover earlier compatible j has its penultimate and last before P_i: its penultimate occurs with i in the prefix, so precedes P_i, and if its last were not yet read at P_i then the ordinary phase-three row would block i. Every ordinary first precedes s_i by the productivity of i's second. A later compatible row cannot have a nonfirst event before s_i, because all its nonfirst events before last_i must occur with i in the zero prefix. Consequently before s_i the compatible events are firsts and openings; after s_i they are openings (including a possible ordinary second) and closing events, with no firsts.

Cut at all barrier-row events, marker events, and the unique maximum state. There are at most H=6(b+5)+10<=110 C cuts, where C=50 A+3, including endpoints. Rank exchanges among the remaining compatible rows within a block preserve H(P), the literal seams, and the loop-erased property, for exactly the reasons needed in the original exchange lemma, now without requiring all those rows in the maximum core. In detail:

* Each block is in one marker gap and does not cross s_i or P_i. The marker comparisons and within-row order do not change.
* Two physically adjacent compatible rows on the earlier side straddle s_i with both first/second before and both penultimate/last after; on the later side they likewise straddle P_i. Their crossing triple types remain 231,312, and the seams remain descents. No compatible seam crosses i, which is retained. Every comparison to a barrier row is unchanged, since its events are outside the block.
* Each block lies entirely before or after the distinguished maximum state, so the state itself survives the exchange. Non-increasing e_(m-1) would yield another critical terminal at that tier and is forbidden.

Thus the exact capped-reward exchange inequalities of the original critical proof apply to these blocks. The inequalities involving openings use only their effect of adding an eligible loop while keeping the row active, and work for both second marks and tag repairs.

## 3. Refined bad-row bound

Suppose m>=8 C+4. The critical slack inequality gives r<=2m, d=r-m<=1+sqrt(4 C m), and S<=2 C m. Its overlap proof in fact applies to *all* ordinary shape-four rows, not just core rows. In the case P_j<P_i for i<j, the later row j is no longer eligible at P_i and contributes to the missing penultimate allowance. In the case P_i<P_j<L_i, earlier ordinary i is active in phase three and blocks the prefix before j; its earlier-active charge contributes to the slack at P_j. Neither argument uses membership of i,j in the maximum core. Thus the number of pairs i<j with P_j<L_i is at most 2S+d(d+1)/2 <=7 C m (since d(d-1)/2<=C r and d<=m). The count of nonproductive ordinary penultimates is at most 2 sqrt(C m), by their smallest allowance sum and S<=2 C m.

Before s_i, the forbidden opening/first inversion puts all firsts before openings in each block. A nonproductive opening followed by another opening is forbidden, so at most one nonproductive opening occurs per block. After s_i, the forbidden P followed by a foreign opening or last, and the forbidden P_j P_k L_k, show that if a closing pair is entirely within a block then its two events are consecutive. Assign split closure intervals to the first cut after their penultimate. Pairs assigned to the same cut overlap. With at most H cuts and the overlap bound, the number of split closures is at most

    H + sqrt(2 H * 7 C m) <= 150 C sqrt(m).

Exclude these split rows and the nonproductive-penultimate rows, at most 152 C sqrt(m) in total. The retained complete closing pairs cannot be cut by the additional barriers. After s_i each resulting block contains openings and complete productive closing pairs. As in the original critical proof, a nonproductive opening followed by another opening or a foreign complete pair is a forbidden non-increasing exchange, and one followed by its own productive penultimate is impossible. Thus at most one nonproductive opening occurs per such block. The number of all nonproductive opening events before and after s_i is at most

    2 H + 6 * 152 C sqrt(m) <= 1132 C sqrt(m).

Combining, at most 1284 C sqrt(m) compatible rows fail productivity or the consecutive-closure condition. This is stronger than the O(m^(3/4)) estimate based on barriers at all noncore rows.

Of the m core rows, also exclude the b+5 barrier rows (<=17 C), those without both neighbors in the core (bounded generously by 3d+6<=8 C sqrt(m)), and those not in the common near-high set of every state with mex>=m-1. The common-prefix lemma in the fixed-defect compression proof, with K=0, loses at most 5(3d+7)<=42 C sqrt(m) rows from the full list, hence no more from the core. In total at least

    m - 1400 C sqrt(m)

core rows are pumpable and in every near-high prefix. This is at least two whenever m>(1500 C)^2.

## 4. Minimality forbids two common-high pumpable copies

Each pumpable core row has zero slope by the original deletion/expansion argument. Duplicating any one of two such rows produces a critical terminal at tier m (maximum m+1, unique). By terminal uniqueness the expanded literal histories must be identical. The canonical synchronized-block argument of the compression theorem shows that rows in distinct maximal synchronized blocks have distinct expansions, so these rows belong to one synchronized block of size at least two.

All rows of this block are productive by the phase-block argument, and its maximum is attained at a coarse state containing the entire block. Its score-minus-mex-sum is affine in positive multiplicity with slope -1. Because the two selected rows belong to every state of mex>=m-1, all outside coarse states not containing the block have mex<=m-2. The original maximum is unique. Delete one copy, keeping at least one. Every coarse prefix containing the block drops by exactly one, every other coarse prefix is unchanged, and intermediate arithmetic-block states are strictly below their corresponding peak endpoint. Therefore the maximum drops to m-1 and remains unique. The affine score-minus-mex-sum formula preserves delta=0. A retained productive copy still has both physical neighbors in the new core (the original selected rows had their neighbors in the core, and the deletion only removes one member of a contiguous core clone block). This is another pumpable critical terminal with fewer runs, contradicting minimality. The tier after deletion is at least one for the large m under consideration.

Hence the minimal seed satisfies m<=(1500 C)^2. For any smaller m the same slack inequality gives r<=max(2m,8C+2), since r>2m implies d>r/2 and d(d-1)/2<=Cr. The stated run bound follows. Pumping this seed gives the entire eventual terminal family by the original theorem.

The quadratic cutoff applies to *critical* seeds; it does not replace the general fixed-defect bound for all near-critical histories. It remains a conservative theoretical cutoff, not a practical full-class census. Independent review is needed; no new solved original problem is counted.
