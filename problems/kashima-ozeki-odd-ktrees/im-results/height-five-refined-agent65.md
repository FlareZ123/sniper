# Height five for every k >= 28: leakage witnesses and two-face multi-switch conditioning

Agent 65, 2026-12-13. Author-level partial theorem, independent graph review and scoped external priority pending. No new complete-original count. Extends the sufficient threshold 34 in [height-five-switch-agent65.md](height-five-switch-agent65.md), exact proof blob 8bba08eb94e7afc8bcb96ba7161bcdc67bdbf4c4. The uniform height-four theorem for every k>=7 is unchanged; arbitrary depth remains open.

## Statement and prerequisites

Every k-tree admitting rooted height at most five is odd (k+2)-colorable for k>=28. In an unrestricted vertex-minimum counterexample, every canonically bad interior vertex has descendant-branch height at least six for these k.

For k>=34 use the preceding theorem. For 28<=k<=33 use the same rooted-object grammar, canonical spare, robust-deletion principle, and conditional Kempe-control construction in that proof. All proper descendants of a height-five root x are canonically good by the uniform height-four theorem. Put R=max{r<=k:2^r<=k+1+r}, U=max{u<=k:2^u<=k+u}. In the new range both are 5. At any retained clique the number of occupied child faces is at most R, and the union of leaf omissions across all roots of any one height-two object is at most U (A35's height-three theorem). These facts concern a minimum counterexample, including a minimum counterexample within the fixed-height class.

## 1. Actual later-neighbor leakage, not the product of separate caps

Let z be any root of a height-at-most-three branch in a minimum counterexample, on parent boundary F. Write r for the number of its occupied child faces I. All its later neighbor colors in I occur at child roots; let H be the set of other parent colors occurring on later neighbors of z, h=|H|. Choose a representative leaf for each j in H, in its occupied-face group i. It is adjacent to z and sees exactly F minus {i,j}. The counts d_i of chosen leaves in these r groups satisfy sum d_i=h and d_i<=U by the height-two cross-branch leakage lemma.

Independently recolor selected leaves to the unused spare b, keeping all other vertices canonical. They are independent. Each child root has at least k-R untouched parent colors and keeps these witnesses: a selected later leaf's old color is not untouched, and no new old color is introduced. Every leaf is odd in any proper coloring since its neighbors form a clique. At z, the distinct old H coordinates record each selected bit, so at most ONE assignment makes z bad, irrespective of its original parity support. Thus at least 2^h-1 assignments are interior-odd.

A forbidden outer-row signature fixes all visible selected bits. Each of the h own-label rows has capacity at most two, row i in I capacity at most 2^d_i, and every remaining row capacity at most one. Nonrobustness implies

    2^h <= 1 + k-r+h + sum_i 2^d_i <= 1+k-r+h+r*2^U.

For r=0, z has k untouched parent colors directly. For 28<=k<=33 and r<=5, h<=k-r, the right side is at most 227, so h>=8 is impossible. In particular k-r-h>=4. These are precisely untouched parent colors at z. The weaker product bound k-R(1+U) is unnecessary. Every proper descendant of a height-five root at depth >=3 therefore has the four untouched witnesses required in the earlier graph-control proof. This proof does not assert that a height-four root has four witnesses; the first child y is protected by its explicit parity restriction as before.

## 2. A sharper heavy-row recurrence

Retain the previous proof's depth d+1 representatives (d=2,3,4), heavy set T of size s, remaining extra omission budget p=d-1-s, and threshold M_p. Representatives all miss T and their distinct own-label rows lie outside T. At p=0 each nonheavy row misses at most its own representative. For p>0 write C=M_(p-1).

The earlier recurrence used a common cap C and left sizes m<=C untested. Refine it as follows:

* If a NON-own row misses at least C representatives, add it to T and discard only visible reps. At least C remain and the preceding induction stage applies.
* If an own row misses at least C+1 reps, add it to T and discard the visible reps AND its own-label rep. Again at least C remain.

If neither step applies, non-own rows miss at most C-1 and own rows at most C. This allows testing m=C as well as m>C (m<C is still conservatively recorded as a failure). In the special nested-control case where one witness variable is reserved, apply the same bound after removing that variable: its former own row loses one missing rep and becomes a non-own row, so its cap is now C-1. All other caps persist.

Use the same ordinary/biased probability bounds, possible special subgroup and plain reserved-variable case, conditional controls and excluded all-zero assignment as in the earlier proof. The one-dimensional omission-budget DP is identical except for the tighter non-own gain arrays. The mandatory own omissions and, for s=0, one first-face omission per rep in the occupied rows remain enforced. The graph proof of all controls is unchanged.

## 3. Two-face conditioning with every represented first root switched

For the initial s=0 stage with r=2 we have an additional sufficient test. There are no heavy controls. Split the reps into the two occupied groups of sizes n,m (possibly zero). For each nonempty group, let B be the number of distinct first roots y carrying its reps. Choose the independent free switch at EVERY such y, not only one per face. For an empty group choose one arbitrary first root switch. Recolor selected reps with weight L^|X|, L=B/(B+1), independently subject to the parity restrictions at each y. These restrictions exclude at most one nonempty even pattern on its adjacent-to-y subgroup, which is not necessarily the full first-root group. All reps are at the same depth, so any subset is proper. Initial deeper oddness follows from section 1 and the earlier four-witness argument. Each y is protected by its restriction, and swapping its own bichromatic component permutes its relevant parity coordinates; there is only one switch color per first-root branch. Distinct first-root branches commute. No switch changes the free old H coordinates.

For a represented branch with q reps, t of them adjacent to y, the unrestricted weight is (1+L)^q. If an excluded pattern S exists, its deleted weight is L^|S| (1+L)^(q-t), at most a fraction L^2/(1+L)^2 of the unrestricted weight. Thus each branch with any visible variables costs at most

    A=(1+L)^2/(1+2L)

in normalization if constrained; fully invisible branches integrate out exactly. In an n-rep face with B represented branches, at most min(v,B,n-B) constrained branches have a visible variable when v variables are visible (a constrained branch requires at least two reps). For a prescribed visible selected pattern of weight w, its normalized mass is therefore at most L^w (1+L)^(-v) A^min(v,B,n-B).

At a row visible to the first roots of this face, its private face-color change is the XOR of all active component-switch bits. If any component is active, this is a fair bit conditional on the complete free rep assignment. If every component is inactive, each of the B components must have a visible selected rep in its own branch (otherwise its root alone is visible, by monotone visibility and the rooted two-color tree argument). Hence w>=B and 2 L^B<=1 by Bernoulli's inequality. This pays for the lost private bit, even if activity depends on hidden assignments. A forbidden signature in a visible row thus costs at most rho(n,v)/2 from this face, where

    rho(n,v)=max_{1<=B<=n}(1+L)^(-v) A^min(v,B,n-B).

Set rho(0,0)=1 for the empty-face group: its chosen root is a fair private bit at every visible row. The profile takes a coordinatewise maximum over B; this is a relaxation, not an assumption that all maxima occur simultaneously.

Since the entire own group is invisible at its occupied row, the event of avoiding that row depends ONLY on the opposite group, with x's canonical color fixed. Let a,b be the numbers visible at the opposite rows from groups of sizes n,m, respectively. Condition independently on avoiding both occupied rows; the resulting distribution remains a product and the success probability is at least (1-rho(n,a)/2)(1-rho(m,b)/2). For any remaining row v let n_v,m_v count visible reps. The normalized union bound, including the invalid all-zero-rep assignment with even total switch parity in both face groups, is at most

    [sum_(v outside I) rho(n,n_v)rho(m,m_v) + rho(n,n)rho(m,m)]
    / [(2-rho(n,a))(2-rho(m,b))].

Indeed for X empty every switch component is a singleton first root and the even-switch-parity events each cost 1/2; if X is nonempty an old H coordinate repairs x, and if X is empty but some group parity is odd the associated occupied old coordinate repairs x. A bound strictly below one gives an interior-odd extension avoiding every forbidden row.

## 4. Exact two-budget enumeration

In the two-face initial stage each rep has its own omission, its occupied-face omission, and at most d-2 additional omissions. The opposite-row missing counts O=n-a and P=m-b are subtracted from the separate (d-2)n and (d-2)m budgets. The heavy caps require m+O<C and n+P<C at the two occupied rows. On the other k-2 rows there are n mandatory own omissions from group 1 and m from group 2 in distinct rows, and k-2-n-m rows of neither type. Add nonnegative extra missing counts for each group at each row, keeping total row omissions <=C for own rows and <=C-1 otherwise, and staying within both budgets. This is a relaxation of the actual graph geometry. The DP maximizes the numerator of the preceding conditional bound over this entire finite set, scaling both profiles to common integer denominators. Each row is processed at most once; processing only min(number of identical rows,total extra budget) gain stages is safe because every nonzero gain requires at least one unit of budget and all zero-cost contributions are already in the baseline. Enumerate n<=m (face interchange symmetry), all O,P satisfying the displayed caps/budgets, including an empty group. For every case compare strictly against the exact product denominator.

The [new checker](../sims/HeightFiveRefined65.py), exact blob 0d3e536f6d93057a78bc40d1e6ff5f71b98b3a99, imports the exact previous [HeightFiveSwitch65.py](../sims/HeightFiveSwitch65.py) blob 5201af0f2abbda41a3f8a3cb95d38498951b04f3 for the common profiles and knapsack. Python 3.10+; only arbitrary integers and exact Fraction. For each stage it tests the original graph-control probability bound with the tighter caps, plus this separate two-face sufficient test at s=0,r=2. Both possible special-control cases must pass when applicable. It retains all untested/failing sizes below the next threshold, with no monotonicity assumption. Local exact run:

    PASS 30 cases; minimum margin (1, 28, 2, [7, 9, 12])

At k=28, r=1..5, the final thresholds for d=2,3,4 are respectively [7,9,12], [7,9,12], [7,8,10], [5,7,8], [3,5,7], with strict margins 2,1,3,7,11. All k=29..33 cases pass as well. Since x bad requires a representative of every one of the k-r missing labels at one of these depths, the strict inequality k-r>sum_d(M_(d-1)-1) forces a robust branch. This contradicts minimality; the original canonical split finishes the bounded-height theorem as in the predecessor.

## Verification and frontier

[Lean arithmetic](../formal/HeightFiveLeak65.lean) exact blob cb1b72d5ef89837d4357580b0a1271d0094af7b7, local Lean 4.36.0-rc2 with --error=hasSorry: five named declarations, all standard-only [propext, Quot.sound]. This proves the distribution bound and four-witness implication for the exact k range, and 2 B^B<=(B+1)^B for every positive B. The graph bridge, conditional-product probability argument and finite checker are analytic/exact Python, not an end-to-end kernel proof. Previous finite range k>=34 and its independent-review status are unchanged. Remaining height-five frontier k=7..27; unrestricted k>=7 is open. No original-problem count increment.
