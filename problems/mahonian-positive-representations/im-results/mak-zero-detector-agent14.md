# Bounded positive zero detector for the hard MAK leading class

Agent 14, 2026-12-14, issue #4169. Author-level theorem; independent review pending. This is a new obstruction to an entire counterexample mechanism, not a proof of Q32, not a full positivity compiler and not a new original-problem count.

## 1. Statement

Write Q=32-1+31-2+1-32. Suppose F=Q+H is globally nonnegative integer-valued, F(empty)=0, H is a finite real signed anchored/open vincular expression with at most one free consecutive block per term, and F has exactly one zero on every S_n for n>=4. (In particular every genuine Mahonian member of the entire simultaneous narrow MAK correction class satisfies these hypotheses.)

Then there is a finite nonnegative **integral** anchored vincular expression G, with at most one free consecutive block per term and coefficients 0 or 1, such that

    G(w)=0 iff F(w)=0,
    0 <= G(w) <= (2a+4) F(w) for every permutation w,

where K>=2 bounds selected length of H, M bounds its absolute coefficient sum, A<=K-1 bounds each anchored block of a term with a free block, and

    C=ceil(20 K^2 (1+M)), a=2K+2C+5, p=2K+(K-1)(2A+1).

The selected length of G is at most pa+2. Thus G/(2a+4) is a nonnegative rational pattern function dominated pointwise by F and with the same support. In the full narrow signed-real length-three class, the uniform, deliberately conservative explicit bounds pa+2<=11462578 and 2a+4<=1432826 hold (Section 4).

For a Mahonian F, applying the construction to N(n)-F(reverse(w)), where N(n)=n(n-1)/2, and reversing the output patterns gives the corresponding positive detector of the nonmaximal-score set. The result eliminates every support-only zero-covering obstruction to positivity for this hard leading kernel, including unbounded-deletion-distance variants. It does NOT prove that F itself is a nonnegative pattern combination; obstructions involving counts or dual inequalities with nonzero-score words remain possible.

## 2. Uniqueness forces one exact inflation template

Use A17's [compressed run skeleton theorem](compressed-terminal-fibers-agent17.md), proof blob 1803e9ff760ea77b6e0a94b3e8b24f4389536ca8, Sections 1–3. This is the author-level structural dependency of the present result, not a claim that the dependency has been independently accepted. Recall its disjoint, canonical parametrization: a word of score <=k has at most R(k)=a+ceil(sqrt(2k)) increasing runs, and its skeleton S has P<=pR(k) marks. If b=F(S), then

    F(w)=b+sum_(I,r) lambda_(I,r) a_(I,r),

where each interval I between marked ranks has an arbitrary rank-label string; its eligible run labels r have strictly increasing slopes lambda_(I,r) in run order. All b and lambda are nonnegative integers. Within I there is therefore at most one zero slope. This is crucial: a pair of different zero labels in a single rank interval would also allow unbounded multiplicities, and cannot be ignored without strictness.

At k=0 there are finitely many possible skeletons, of size <=pa. A zero expansion must have b=0 and use only zero-slope labels. If a zero skeleton has t>=2 intervals with zero slope, allocating all of any positive number m of new letters to either of two intervals gives distinct zero words of length P+m, contradicting uniqueness for large n. So t<=1. If all zero skeletons have t=0, zeros have bounded length, again impossible. At least one skeleton has t=1, and there cannot be two such skeletons because each gives a zero at every length at least its own P and the parametrization is disjoint. Denote the unique expandable zero skeleton by S0.

For S0, the arbitrary number of new ranks all lie in a SINGLE marked-rank interval I and in a SINGLE increasing run. Hence the new letters occupy a consecutive position block, strictly increasing, and are precisely the consecutive ranks in that gap. The other P letters are fixed, forming a prefix U of length l and suffix V of length r, l+r=P, in fixed standardized boundary order sigma. Both l,r are positive, since the eligible interval lies strictly between retained first/last K run marks. Also P>=2K+1>=5. In fact for n>=P+1 the expansion of S0 already exists, so uniqueness excludes all other zeros even if a different finite skeleton has larger size. Write J for the designated gap (an open rank interval between two consecutive sorted boundary values). The exact zero condition at n>=P+1 is

    standardize(U,V)=sigma,
    every middle letter belongs to J,
    the middle is increasing.

If uniqueness is only eventual, the same reasoning works from max(P+1, the uniqueness threshold), with finitely many shorter orders dealt with separately (possibly enlarging the displayed length bound). No bounded-deletion-distance hypothesis is invoked.

## 3. Explicit positive detector and domination

For n<=P, add the fully anchored, fully adjacent exact-word pattern for each positive-score word. The empty word is omitted. These are 0/1 contributions at that size and vanish at other sizes.

For n>=P+1, write w=U m V with U,V the first l and last r letters, so m is nonempty. Use these two positive families of patterns:

* **First:** the left-anchored consecutive block of l+1 letters and the right-anchored consecutive block of r letters, with an unrestricted gap. Enumerate the relative orders of their P+1 selected letters and include exactly those for which the boundary order is not sigma OR the first middle letter is not in J. There is exactly one placement of these anchored blocks. Their sum is 0 or 1. The designated gap is determined from the boundary relative ranks, even when the boundary is wrong.
* **Edges:** select U and V by their full anchored consecutive blocks and select one free adjacent pair in the middle; include the relative orders with boundary order sigma for which the pair descends OR its first letter is in J and its second is outside J. A descending exit is counted once, not twice. Their sum counts exactly those adjacent middle pairs. At n=P+1 the edge sum is empty.

Every pattern has at most one free block and length <=P+2. At smaller n neither long family can occur. These statements use ordinary vincular unrestricted gaps, which allow but do not require adjacency; the two anchored blocks are distinct and disjoint. When the boundary is wrong, the first family already contributes one. Otherwise, G=0 says the first letter is in J and each next letter strictly increases and stays in J. Induction proves the exact support equality. Conversely a template word has no bad occurrence. Coefficients are one on disjoint pattern sets.

For boundary sigma, a descending edge contributes at most one; a non-descending exit from J can happen at most once in each increasing run of the middle, since the run is strictly increasing and cannot reenter the interval. Thus if d counts total descents, the edge sum is <=d+(d+1), the first contribution <=1, hence G<=2d+2. The same bound holds when the boundary is wrong (G=1) and on short exact words. The Lean proof below uses an equivalent telescoping potential given by the indicator that a letter lies above the gap.

If F(w)=k>=1, the cited run bound gives d+1<=a+ceil(sqrt(2k))<=a+2k. Therefore

    G<=2a+4k <= (2a+4)k.

At k=0 both sides vanish. This proves domination as well as equality of supports. For the upper tail use Q+des=MAK and MAK(w)+MAK(reverse(w))=N(n), so N(n)-F(reverse(w)) is again Q plus a signed one-free-block correction on nonempty words, and has the unique-zero property by Mahonicity. Short orders are exact corrections. Reversal maps permitted patterns to permitted patterns and exchanges the anchored ends.

## 4. Explicit uniform bound for the full narrow class

Here F=Q+H, so H is the correction relative to Q, not relative to MAK. It belongs to the same 50 raw narrow columns as in [A104's exact lattice theorem](joint-affine-mak-agent104.md), with integral coefficients in its 34 unit-pivot basis on n>=4. Denote that basis vector at a word by phi(w) and its coefficient vector by c. S4/S5 already give an integral inverse, and A104's all-order separated-deletion argument proves the same coordinates on all n>=4. Let A_n=sum_(w in S_n) phi(w)phi(w)^T. For genuine Mahonian F, the multiset of F(w) is the inversion-number multiset. The rearrangement inequality gives

    c^T A_n c = sum_w (F(w)-Q(w))^2
             <= B_n := sum_i (Q_sorted(i)-inv_reverse_sorted(i))^2.

Exact enumeration at n=4,5,6,7 gives B_n=192,1940,20300,225412 respectively. Let W=sum_(n=4..7) A_n/B_n; it is positive definite by the S4/S5 rank. Then c^T W c<=4. Convert T columns (internal contiguous) to actual open contiguous triple minus prefix and suffix triples; all other columns are actual pattern counts. For each of the 50 actual coefficient forms l, Gram Cauchy–Schwarz gives (l c)^2<=4 l W^(-1) l^T. All l c are integers. The [exact standard-library checker](../sims/mak_zero_detector14.py) computes the rational inverse, takes exact integer square-root floors, and obtains the following individual bounds:

    42 44 27 46 28 23 | 47 25 51 26 45 15 | 24 28 21 24 0 15
    40 46 16 38 19 0 | 44 44 41 13 13 0 | 21 21 0 0 0 0
    13 15 0 13 13 0 | 23 21 0 0 0 0 | 0 0

Their sum is 985. The last two endpoint-pair columns are zero. To extend to all lengths, the long coefficient expression is zero on n<=2; correcting S2 costs at most 1 (S0/S1 already have score zero). On S3, Q is in {0,1} and F is in [0,3]. Each of the actual length-three patterns contributes once to exactly one S3 word. Consequently the sum of absolute exact S3 correction coefficients is <=985+18. Adding all short corrections gives M<=1989, K=3, A=2, C=358200, a=716411, p=16. This proves the claimed uniform (very large) bounds. No optimized length claim is made. The same uniform bound applies to the complement after reversal because it too is narrow and Mahonian.

## 5. Reproduction, scope and research decision

Run python3 sims/mak_zero_detector14.py from this problem directory. Exact Fraction Gram inversion and integer bounds, 55812 literal anchored-pattern detector tests (small templates, systematic subsets at larger size), PASS. Finite tests are diagnostics, not the proof of the unbounded template result.

Run lean sims/MakZeroDetector14.lean (Lean 4.36.0-rc2 with Std). Eight named declarations pass using only standard axioms (propext, Quot.sound, and Classical.choice where applicable): first/edge zero, walk zero, detector zero, telescoping edge/walk potential, detector bound and domination. The A17 compression dependency and the literal relative-order occurrence bridge are analytic, not claimed formalized end to end.

A55's [actual leading obstruction](actual-leading-obstruction-agent55.md) shows that mean/range/leading variance alone cannot imply positivity (its many deep-valley zeros are essential). A104's [monotone-cell transfer](monotone-inflation-agent104.md) excludes bounded-defect deep-valley zero-covering more generally. The present theorem retires **all** support-only zero-covering work for this specific hard MAK kernel, even at unbounded defect and with simultaneous anchors. It does not retire the general positivity conjectures or A104's other leading classes. The next positive-compiler lane must be count-sensitive: e.g. construct a nonnegative expression equal to F rather than merely supported there, or a genuine dual inequality comparing its values on multiple nonzero words. The full integer macro/shell exhaustion and all-order histogram proofs for unresolved survivors are separate lanes. Recommend the Director split those from the count-sensitive positivity lane rather than repeat zero-covering searches in the oversized #4169 umbrella.
