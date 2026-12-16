# Grade-six mixed gap-two terminals: exact singleton exclusion and trace nonconstancy

Agent 87, issue #4375, 2026-12-12. Author-level analytic advance in the four-repeated odd bicirculant residual. No numerical prime/exponent cutoff, no common-support assumption. The original Liu conjecture and the remaining cancellation configurations are not claimed solved.

## Theorems

Use the primitive-absent rational-first no-equitable-CRT-grid hypotheses for a full-Q odd cyclic bicirculant. Let B_t denote a mixed block with both sheet projection minima t and full grade t+2, and suppose B4 occurs with d=6. Assume both global sheet projection minima are <=5, as proved for exactly four repeated primary factors by [A110](four-repeated-projection-five-agent110.md).

**Theorem A (trace variation).** On every prime-unit slab, the actual integer trace of the Fourier block is nonconstant. This is stronger than nonconstancy of unordered residues, and does not assume common support.

**Theorem B (exact singleton exclusion).** Suppose there are exactly four primary factors (all necessarily repeated for this branch), and a shortest four-factor first word for B4 has the following rank property: in every coordinate the largest order rank among its four factors is unique and equals the positive target rank. This is impossible. In particular any B4 shortest word must have a coordinate in which two selected factors share the maximal rank and the target rank is strictly smaller. This follows from minimality as explained in section 4; the latter conclusion does not assert that every other configuration is impossible.

## 1. Inputs

We use [disjoint tight unit lifts](tight-unit-lifts-agent87.md), exact proof blob 292c411ac6ab7b12a962f5bae4f46fc2bc3d14bb. In a shortest four-word for B4, every factor is genuinely mixed B1, all coordinates nonunit, and each subword of length j has state B_j. A p-unit lift of such a subword has both projections >=j; its purity on a sheet with nonzero degree-j projection is available by j+1. Two disjoint subwords cannot both have tight lifts on a common sheet. If two disjoint tight lifts have nonempty projections on opposite sheets, their full-word p-unit lift is scalar C4. These facts apply with arbitrary actual prime powers and sheet shapes.

The [A42 uniform residue theorem](uniform-residue-and-thin-degree-agent42.md) forbids all nonprincipal residues agreeing at any prime; the partial prime-unit Fourier digit lemma in [two-coatom-agent42.md](two-coatom-agent42.md) lifts trace-residue constancy along a complementary-coordinate fiber throughout a unit slab to exact trace constancy along that direction throughout the slab. We also use the axis bounds: every nonzero primary axis has both projections by grade two and is full by grade three. All unit-containing first mixed lines upgrade at grade two. These graph facts and A110's projection bound are prior author-level inputs.

## 2. Proof of Theorem A

Fix p and suppose every p-unit frequency has one actual trace L. At least one p-unit first block exists by separation. Every such first block has eigenpair (lambda_1, a) where a=L-lambda_1 is a nonprincipal eigenvalue. Write theta=lambda_1 and eta=lambda_2.

If a=eta, choose a first orbit on the p-unit slab with maximal unit-support mask. This proper mask misses a primary q. Choose a first orbit with unit at q and nonzero projection on a sheet of the original orbit. Choose independent CRT representatives so their sum has every unit coordinate of either orbit (when both have units, choose them not cancelling modulo the odd prime). Their degree-two product has nonzero projection at a p-unit frequency of strictly larger unit mask. That frequency has no first support, but has grade-two label eta. Its partner under the constant trace must be theta, contradiction.

If a=theta, every p-unit first space is full at grade one. Every monomial at a p-unit frequency must use at least one such factor, which can be split into pure-coordinate vectors. Thus all W_i at every p-unit frequency are coordinate-spanned, and its adjacency block is diagonal. Two members of a p-unit first orbit realize any p-axis frequency, so the p-unit axis is W2-full. Here L=2theta.

If a is a label of grade >=3, every p-unit first block is pure: a genuinely mixed line on a unit orbit upgrades at grade two, which is impossible for this eigenpair. Separation on both sheets provides a pure p-unit first orbit on each. Their two-member products give full W2 at every p-axis frequency. A p-unit axis cannot now have first support (a first block would have partner of grade >=3); its pair is (eta,eta), and L=2eta. Every monomial at a p-unit frequency uses a pure p-unit first factor, so all these blocks are diagonal.

In either surviving case L=2lambda_c with c in {1,2}, the p-unit axis is full by grade two, and all p-unit blocks are diagonal. The p-unit lift of the B4 terminal has both projections >=4 by the unit-lift lower bound and <=5 by the global projection bound. Since it is diagonal, its pair is among (4,4),(4,5),(5,5). Neither scalar pair has trace L, by distinctness of the labels. Hence its pair is (4,5), and L=lambda_4+lambda_5.

Now lift any length-two subword of the fixed shortest four-word. Its grades are both at least two by the lower bound and at most four by multiplication of its B2 mixed line with the full W2 at the p-unit axis. The trace is L. No label 4 can occur, since its unique partner under this trace is label 5, not available in the interval [2,4]. Hence both grades lie in {2,3}. If c=1 only (2,3) can have trace L; if c=2 only (2,2) can. In each case its degree-two projection is nonzero. Two disjoint length-two subwords exist. They cannot have tight lifts on a common sheet; if opposite sheets, the terminal p-unit lift would be scalar C4, contrary to its pair (4,5). This contradiction proves trace nonconstancy.

In fact the same argument works for every even t>=4 with terminal B_t, d=t+2, and global sheet projections <=t+1. Under constant trace the terminal unit lift is pair (t,t+1). For j=t-2,t-4,...,4, the window [j,j+2] cannot use the previously paired label j+2, and no scalar at these grades has trace 2lambda_c; thus the pair (j,j+1) is forced successively. At j=2 the two lifts are tight as above, and opposite pure lifts would make the terminal unit lift scalar C_t. This includes t=4 with no intervening windows. This extension requires the stated projection bound.

**Arithmetic consequence.** At B4, for each p there exists a complementary q such that equality of unordered eigenpair residues modulo q does not imply equality of trace residues modulo p on the possible nonprincipal unit-slab pairs. Otherwise the partial digit lemma would give exact trace invariance in every complementary coordinate on the p-unit slab, forcing a constant trace there. For d6 the pair set can be restricted to all 1<=i<=j<=5 and (5,6), since diagonal/scalar grade 6 is excluded and a unit-containing mixed line has gap at most one. This yields a stronger finite coarsening gate than the unordered-residue-only version.

## 3. Proof of Theorem B

### 3.1 Exact singleton ownership and the first unit masks

Write b_i for the four target order ranks. By hypothesis each coordinate has a unique largest selected rank b_i>0. Every factor must own at least one coordinate: if it were never the unique maximum, deleting it would leave all unique maxima unchanged, so the shortened word attains the target by independent CRT rank-sum choices. This contradicts shortest length. Thus, after permuting letters, factor B_i has rank b_i at coordinate i and strictly smaller ranks than b_j at every other coordinate j. All four factors are B1 lines. Denote their rank matrix by r_(i,j).

Every first orbit having a unit coordinate reaches at most one target threshold b_i. Otherwise choose two coordinates it reaches, say i,j, and use two members of this orbit plus the two selected B1 factors B_k,B_l belonging to the other coordinates, on a sheet where the unit orbit projects. At i,j, the other factors are below threshold, so their residual target can be supplied by the two orbit members (two copies reach the entire generated subgroup). At k,l let the pair cancel, and the unique exact owner supplies the desired rank after the other lower contribution. Independent CRT choices give the full target. This length-four word contains a unit first factor, giving purity by grade five, impossible. In particular every unit-containing first orbit has a singleton unit mask, and an orbit unit at i has all cross ranks strictly below b_j for j!=i.

At any single p-unit lift of the terminal, replace B_p by an arbitrary p-unit first witness on the desired sheet, keeping the other three selected factors. Every coordinate has its unique required maximal rank (unit at p and b_j elsewhere). This word has length four and realizes the prescribed frequency on that sheet. The lower bound from section 1 gives both projection minima exactly four, so the lift is C4 or M4. For f_i=lambda_i mod p this yields

    f6 = f4 or f6 = f5.                                  (1)

### 3.2 Universal residue collisions and good coordinates

Delete B_p from the word. At all coordinates except p its unique owner remains, hence the length-three subword has exactly the terminal ranks there. Using Galois invariance to match the actual complementary coordinates, this B3 cell is in the same p-fiber as B4. Therefore

    {f3,f5} = {f4,f6} (unordered with multiplicity).       (2)

Together (1),(2) imply f3=f4 and f5=f6 at every prime: if f6=f4 then all four residues agree; otherwise cancel the common f5 in (2).

Call coordinate p good if for some omitted q!=p the cross rank r_(p,q) is no larger than the maximum of the two remaining cross ranks in column q. In other words B_p is not the unique largest cross-rank contributor at that omitted coordinate. At least three of the four coordinates are good. For if two p,p' were not good, choose q different from both: each would be the unique largest of the same three cross ranks, impossible.

For a good p choose such q. Let S consist of the two factors excluding B_p and B_q; let T=S union {B_p}. At the two coordinates owned by S both partial sums have exact target ranks. At the omitted coordinate q choose the S and T partial sums to have the maximum rank of the S contributions; adding B_p does not raise it, and equal-rank contributions can be chosen not to cancel. These partial-sum cells are attainable in realizations of the full terminal word: at a coordinate whose owner is missing from a subword, choose its partial sum first and adjust the unique exact owner (whose rank exceeds all other ranks) to attain the prescribed full target; at an owned coordinate its rank is automatically exact in any realization. Choices are independent by CRT. Thus the B2 and B3 rank cells agree off coordinate p, giving

    {f2,f4} = {f3,f5}.                                   (3)

Cancel f3=f4 to get f2=f5. At every good p, write a=f2=f5=f6 and b=f3=f4. The arbitrary-axis tight-lift gate forces f1 to equal one of f2,f3,f4. If a=b all six nonprincipal residues would agree, forbidden by A42. Thus a!=b and the only two residue partitions at a good p are

    1256 | 34     or     256 | 134.                       (4)

Because f4!=f6 at a good p, the p-unit terminal lift is M4, not C4. Consequently *every* p-unit first space is a genuinely mixed line: otherwise the replacement word of section 3.1, with a pure first vector on its sheet, would supply purity at degree four of the terminal unit lift. The other projection is also present at four, forcing C4, contradiction. Any such mixed first line has pair (1,2) by its unit upgrade.

### 3.3 Same-type good primes contradict trace rigidity

Among at least three good primes and only the two partitions (4), choose distinct good p,q with the same partition. The p-unit slab trace is independent of the q-coordinate: any q-switch preserves unordered pair residues modulo q; the same equality partition on labels implies preservation of the unordered pair modulo p and hence of its trace residue. A42's partial digit lemma gives exact trace independence on the entire p-unit slab.

Choose a p-unit first orbit A. It has singleton unit mask and is genuinely mixed, so its trace is lambda_1+lambda_2. Replace its q-coordinate by a unit. The resulting frequency has at least two unit coordinates, so has no first support. Its two projections occur by grade three, multiplying the original mixed first line by W2 at the q-unit axis. Its full grade is at most four because any unit-containing mixed gap is at most one (diagonal blocks have full grade equal to the later projection). Thus its pair lies among labels 2,3,4.

Modulo q its residue pair equals that of (1,2). In the first type of (4), this pair is (a,a), and grade 2 is the only one of 2,3,4 with residue a. In the second type the pair is (b,a), again requiring label 2. In either case exact trace independence forces the other eigenvalue to be lambda_1, contradiction to absence of first support. This excludes the exact singleton branch.

## 4. Cancellation localization and next obligations

For any shortest four-letter rank word, a letter is essential in at least one primary coordinate: removing it makes the target unattainable there. The exact odd-primary rank-sum rule says a sum can have any rank <= the maximum if that maximum occurs at least twice, otherwise it has exactly the unique maximal rank. Therefore a coordinate can witness essentiality only if either (i) its unique maximal rank is the target, with one essential letter, or (ii) exactly two letters attain the maximal rank and the target rank is smaller, with these two essential letters. All other coordinates witness no essentiality for individual deletion. If case (ii) never occurs, each of four letters must be witnessed by a separate unique-maximal coordinate, and the hypothesis of Theorem B holds. It is impossible. Thus every shortest B4 word must exhibit a genuine cancelling pair of maximal ranks, as asserted.

This proves a terminal-specific exclusion without invoking the general retained-rank solver. Remaining B4 words have at least one essential cancelling pair; the consecutive M5 terminal and lower degrees are still open in the four-repeated branch. Independent proof reconstruction and external priority assessment remain pending. No new original-problem count.
