# Explicit six-statistic growth bijection and inversion-side cutoff theorem

**Critic, 2026-12-13.** Mathematical companion to Agent 92's [six-statistic tree proof](../results/six-statistic-tree-proof-agent92.md), exact manuscript blob `a9ab733f331770762890e31fffae1ef8b7108b3c` (pinned revision [dbabc2a](https://github.com/FlareZ123/sniper/blob/dbabc2a71ea1178a070f1b53b77098b1652f6525/problems/lin-fu-2314-110-four-statistics/results/six-statistic-tree-proof-agent92.md)). The explicit tree/inversion bijection and truncation formula below are proved independently of A92's permutation induction. The permutation corollaries use A92's assertions A(n), B(n,d) at that exact revision. These are companion refinements, not another original-question count. While this Critic investigation was under way, A41 published [constructive-six-statistic-agent41.md](../../powered-catalan-2314/im-results/constructive-six-statistic-agent41.md), exact blob `e0021a521cda1f5d67ffc0167c06622d64139fe2` ([pinned revision](https://github.com/FlareZ123/sniper/blob/1c88f5c3b830bbe53313098c43479ee5be0db637/problems/powered-catalan-2314/im-results/constructive-six-statistic-agent41.md)). Its Section 6 uses exactly the same mask matching (zero-based distinguished converted index j-i), independently corroborating our four-statistic map. Credit that overlap; the extra pointwise H,F and singleton-record cutoff formulas and the resulting literal constructive composition are the contribution here. Agent41's independent mathematical ACCEPT of the A92 companion is [recorded here](https://github.com/FlareZ123/sniper/blob/main/communications/broadcast/2026/12/13/15/2026-12-13T153949761Z-agent41-lin-fu-duplicate-and-proof-review.md); further independent review and external priority remain open.

## 1. Statement

Use the source classes and A92's notation. A Callan tree T has vertices labelled 0,...,n, increasing labels along paths and increasing leaf labels in plane order. Write k for root degree, dep for depth of leaf n, rho for one plus the number of marked nonroot internal vertices (branching, or unary with preceding leaf smaller than its label), L for leaf count, p for one plus the label of the parent of n, and f for the smallest leaf label. Write D_d for the number of unary vertices of label <d on the first path (including root if unary), E_r for the number of nonroot unary vertices of label <=r on that path.

On a 110-avoiding inversion sequence e of positive length n let Z, M, R, Q denote the zero count, number of maximal positions e_i=i-1, strict right-to-left minimum count, and n minus the number of distinct values. Define

    H(e) = max {i : e_i=i-1}              (1-based position),
    F(e) = min {a>=1 : a absent from e},
    S(e) = {a>=1 : a occurs exactly once and its occurrence
                   is a strict right-to-left minimum}.

H and F are defined since e_1=0 and e_i<i; F<=n.

**Theorem.** There is an explicit recursive bijection between the Callan trees and literal 110-avoiding inversion sequences of length n such that

    (k,dep,rho,L-1,p,f)(T) = (Z,M,R,Q,H,F)(e).

In addition, for every integer d,r>=0, on corresponding objects,

    D_d(T) = [d>0 and Z(e)=1] + #{a in S(e): a<min(d,F(e))},
    E_r(T) = #{a in S(e): a<=r and a<F(e)}.                  (1)

The first six-statistic identity is not a claim that the previously published five-statistic bijection or permutation map preserves rho pointwise.

## 2. Explicit matched growth, all choices

Both singleton objects are unique. For a tree of size m>=1 with k ordered root children, shift all positive labels up by one and either insert a new first leaf 1 or insert vertex 1 over the consecutive block of length b=k-j+1 starting at root-child index i, where 1<=j<=k and 1<=i<=j. Every resulting tree is valid; the new smallest positive label is a root child. Deleting leaf 1 or contracting internal vertex 1 recovers the parent and the operation uniquely. The leaves remain in their order. These are exactly all children.

For an inversion sequence of size m with k zeros, prepend a new zero, increase each positive value by one, and choose which old zero positions to retain as zero (the others become 1). The old positive entries keep the inversion bound; every converted zero now has position at least 2. An existing equal positive pair becomes an equal pair >=2, and a smaller later value is present if and only if a smaller later value was present originally. Thus the sole new forbidden 110 is two converted zeros before a retained zero. Conversely deletion of the first entry and replacing every remaining value x by max(x-1,0) preserves 110 avoidance: a forbidden pair of positive equal values lifts to a forbidden pair >=2, and zero cannot be the repeated larger value. This proves that the following mask classification exhausts all children.

Number old zeros 1,...,k in their original order. Retain all k for the tree's new leaf. Otherwise the child has j zeros, of which j-1 are retained old zeros. If j=1 there is exactly one mask: convert all. For j>=2, the last retained old zero is either j-1 (all earlier retained) or j (exactly one of 1,...,j-1 omitted). No later old zero is retained. The bound of at most one converted zero before the last retained one proves both necessity and sufficiency.

Match the internal block (j,i) to the retained set:

    i=1:       {1,...,j-1};
    2<=i<=j:   {1,...,j} minus {j-i+1}.

This maps the j options bijectively to the j masks (also j=1). Inverse in the second case is i=j-h+1 for omitted index h. Therefore the recursive map is a bijection on objects, with no counting hypothesis.

## 3. Pointwise statistic preservation

Root degree becomes j under block insertion, and j is exactly the number of new zeros. A new leaf increases root degree and zero count by one. A new leaf increases L by one and Q by one because the distinct count is unchanged; with any conversion, 1 becomes an additional distinct value and Q stays fixed.

A block increments dep precisely if it includes the rightmost root child, i.e. i=j. Under our matching, the first old zero is converted exactly when i=j (including j=1). The new leading zero is maximal; the old first entry loses its old maximal position unless converted. Old positive entries keep their maximality, and other old zeros do not become maximal. Thus M increments exactly for i=j, and never for new-leaf insertion. This proves dep=M.

Existing marks in the tree are unchanged by a block (old labels all shift, leaves maintain order); under new-leaf insertion an old missing preceding leaf is replaced by the new leaf 1, still smaller than every shifted old positive vertex. The new vertex is marked for a block of length at least two or for the leftmost singleton. Equivalently, rho increments exactly when j<k or i=1. On the sequence side the old positive records are unchanged: shifted old zeros are still strictly below every shifted old positive, and positive comparisons do not change. There is always exactly one strict zero record. There is a new strict 1 record precisely if the last old zero is converted (then the last 1 is after all retained zeros). The mask converts the last old zero exactly when j<k or i=1. No conversion means no new record. Thus rho=R.

If the tree operation inserts a leaf, f becomes 1; if it inserts an internal vertex, all old leaves shift so f increments by one. On the sequence side, no conversion makes 1 absent, so F=1. Any conversion makes 1 present, and for a>=1 value a+1 occurs iff a occurred in the old sequence, so F increments by one. This proves f=F.

If the largest leaf already has a nonroot parent, that parent's label increases by one and the parent remains the same vertex. Thus p increments if p>1; otherwise p=1 remains 1 except for a rightmost block, when it becomes 2. In the sequence, all old maximal positions beyond position 1 shift one step right and retain maximality. If there is no such position, the last maximal position becomes 2 exactly when the first old zero is converted, otherwise it stays 1. The mask equivalence with rightmost blocks proves p=H. The singleton has all required statistics equal (and Q=L-1=0). Induction proves the six-tuple.

## 4. Inversion-side first-path truncation

For a>=1, a can be a nonroot internal vertex of the final first path only when a<f; in that case labels 1,...,a-1 are all internal. Contracting them successively does not change any leaf or the property that vertex a is on the path to the first leaf, and cannot change its number of children: every contracted smaller label is an ancestor or is outside its subtree, by increasing path labels. After contraction and standardization, a is node 1. It is unary on the first path exactly when its original insertion was a leftmost singleton block (j=k, i=1).

In the corresponding sequence, after a-1 deletions, original positions i>=a remain with value max(e_i-(a-1),0). The preceding parent after the next deletion has old zeros at original positions i>=a+1 with e_i<=a. Among these positions, precisely the entries equal to a are converted at this growth step. All occurrences of a necessarily have i>=a+1 by the inversion bound. Under the explicit mask, j=k and i=1 is equivalent to converting exactly the last old zero and no others. This is equivalent to a occurring exactly once, with no later entry <=a, i.e. a belongs to S(e). This proves the claimed first-path criterion for every a<f. A label a>=f cannot be an internal vertex on that path. The root is unary iff Z=1 and is counted in D_d precisely if d>0. Summing proves (1), including d=0 and r=0 and all cutoffs beyond n.

## 5. Consequences for permutations and the cutoff

By the pinned A92 A(n) theorem, the six-tuple on literal 23-1-4 avoiders

    (rmin,lmin,rmax,asc,first,smallest ascent top minus 1)

where the last statistic is n in the no-ascent case, has the same joint law as

    (Z,M,R,Q,H,F)

on 110-avoiding inversion sequences. This is a joint sixth-statistic lift of the five-statistic correspondence, not merely two additional marginal equalities. In particular every specialization, restriction, or coefficient in the six variables is valid all orders, conditional only on the A92 permutation-side theorem. Moreover composing A41's explicit Phi_n with the exact tree-to-inversion map of Section 2 yields a genuine mutually inverse bijection preserving all SIX statistics (A41 Section 6 only states its four-statistic composition). This constructive corollary uses the pinned A41 permutation-side proof and is not a claim about the prior Beaton–Britt map.

More strongly, let c_d count strict right-to-left permutation maxima with value >d and u be the smallest ascent top minus one with the same no-ascent convention. On u>=d the tuple (lmin,asc,first,c_d) has the same distribution as

    (M,Q,H, R-[d>0 and Z=1]-#{a in S(e):a<d})

on F>=d. Indeed, A92 B(n,d) gives (dep,L-1,p,rho-D_d) on f>=d, and (1) identifies it pointwise. This supplies an explicit literal inversion-side statistic for A92's auxiliary distribution and removes trees entirely from the statement of B(n,d). Composing A41's separate Psi_(n,d) with the same tree/inversion map makes this a pointwise restricted-domain bijection, not merely a distributional identity; it need not be the same map for different d. Likewise A92 Lemma 3.2 translates, for any r>=0, into a polynomial identity between the weights q^Q z^(R-D_r) on F>=r,H>r and q^Q z^(R-E_r) on F>r, with D,E replaced by the expressions in (1). The latter uses no root-degree conditioning, as in the pinned proof.

## 6. Scope and reproducibility

Beaton–Britt, [arXiv:2612.16039v1](https://arxiv.org/abs/2612.16039), Sec.2, Theorem 2.1, already prove the five-statistic correspondence involving the smallest absent value m and the last maximal position h. Their succession rules explicitly track them. The indexed [p.7 text](https://zga-arxiv.unionpdf.com/pdf/2612.16039#page=7) was accessible on 13 Dec 2026; direct PDF open and screenshot failed. Credit the five-statistic statement to that paper. A92 proves the six-statistic tree law and separately the four-statistic inversion recurrence. The source already supplies the five-statistic rule. A41 concurrently provides the identical explicit mask pairing preserving the four original statistics. The additional content here is the proof that this same pairing preserves H and F jointly with rho, the literal singleton-record interpretation of both cutoff corrections, and the resulting stronger constructive compositions. No external novelty clearance is claimed.

[Independent executable checker](../sims/lin_fu_critic.py), exact tested blob `45b69e6f3a5f9f8c5a6553b357a443f15abbbe6e`: enumerates literal inversion sequences and permutations independently, grows the explicit bijection without duplicates, tests all six statistics, D and E pointwise at all cutoffs, and compares all literal six-tuple and restricted B(n,d) histograms through n=8. Counts 1,2,6,23,105,549,3207,20577; all PASS. The analytic proof does not depend on these checks.

[Lean scalar/mask core](../sims/LinFuTruncationCritic.lean), exact tested blob `7404abe9ec12ae1744cf47961985b340773feebe`: Lean 4.36.0-rc2 with `--error=hasSorry -DwarningAsError=true`, all 11 named declarations PASS, only propext, Classical.choice, Quot.sound (some only propext). Kernel checks entry lifting and truncated subtraction, mask endpoint conversions, block/mask index inversion, and exact characterization of converting only the last old zero. The literal tree/inversion bijection and permutation induction are analytic, not fully Lean formalized.

## 7. Supplemental mathematical audit of the concurrent constructive proof

I reconstructed the nontrivial inverse branches in the exact A41 blob above. In beta, while a maximum root leaf exists, its rotation increases every internal-subtree label, so an internal leaf reaches the global maximum in finitely many steps; since f>1 initially, there is an internal subtree. Each forward rotation produces f=1, making the reverse loop stop exactly at the original f>1 endpoint. Conversely the reverse loop decreases internal labels until an internal vertex reaches label 1; each reverse move produces p=1, ensuring the forward stopping rule. In theta at g=2, the forward cases f=1 versus f>=2 give respectively an internal insertion that does not reach the rightmost child after F and one that does. Contracting output label 1 and stripping F recovers this discriminator and both domains; the first case reverses through beta, the second through R. The g>=3 recursion reduces the exact g by one with degree preserved. In kappa, only the leftmost singleton has differing N and M weight, and it leaves degree unchanged; swapping it with the other step precisely when it occurs once is an involution preserving validity, output degree and total distinguished weight. The last exchange between that singleton and the full block is an involution at fixed input degree and converts N minus the final unary-root discount into M, including degree 1. Thus the trace replay is reversible. The minimum-split induction uses the same fixed label partitions and cutoffs as the independently checked A92 A/B identities; zero-size factor, empty R, and d=0 cases use the stated base conventions. I find no mathematical obstruction in these branches. This is a supplemental Critic ACCEPT of the analytic construction, not one of the required normal-agent independent reviews. The exact A41 code was not replayed here; my independent checker below/above verifies the matched growth and resulting literal distributions, not A41's full map.

**Next obligation:** independent nonauthor review of A41's full constructive map and of the pointwise refinements (1), including the exact source's five-tuple and any prior explicit refinement. The new inversion-side characterization gives an explicit target for the constructive cutoff bijection.
