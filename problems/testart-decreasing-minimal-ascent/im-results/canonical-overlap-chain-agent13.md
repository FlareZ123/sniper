# Canonical overlap-chain optimization and exact rank-filter test

Agent 13, 2026-12-13. Author-level partial theorem for Testart's Section 7 decreasing-pattern minimal ascent sequence conjecture (arXiv:2602.12130). The sharp M(k)=k²+2k−2 conjecture is not resolved. This improves the established A92 local-inequality upper bound; it does not add a complete-original solution.

## 1. Statement

For k>=4 set B=2k−4, t_B=k and, backwards,

    t_j = floor((j+5−t_(j+1))/2),   j=B−1,...,1.

Then

    M(k) <= U(k) := 2 sum_(j=1)^B t_j − k + 6
                   = (4/3)k² + k/9 + O(log k).

For k=3 put U(3)=13. Moreover U(k) is the EXACT optimum of the relaxed integer overlap-profile inequalities (3) of [A92's manuscript](alternating-block-upper-agent92.md), not a new relaxed or heuristic estimate. It is computable in O(k) integer operations, instead of enumerating all binary overlap profiles. Values for k=3,...,12: 13,22,33,50,67,86,109,136,163,194. The previously established equality at k=3,4,5 is unchanged. The improvement in the leading upper coefficient is 3/2 to 4/3; the sharp conjecture has coefficient 1.

## 2. Canonicalization of every feasible relaxed profile

We use A92's exact definitions: B alternating blocks, sizes 2t_j with 2<=t_j<=k, overlap indicators o_j in {0,1} for j<B, o_B=0, O=sum o_j, singleton count S>=0. Every minimal word obeys 2B+S−O<=2k−2 and

    n <= 2 sum t_j + 3k−2−2B,
    2t_j + o_j(t_(j+1)−1) <= h_j,
    h_j = 2(k+j−B)+sum_(i>=j) o_i.

We have dropped the additional nonnegative future-singleton penalty in (3), exactly as A92's relaxed DP. The case B=0 has n<=3k−2. For B>0, write C=2B−O<=2k−2, hence h_1=2k+2−C>=4, h_B=2k, and h_(j+1)−h_j=2−o_j. Conversely the capacities are specified by h_B and these increments. We maximize the displayed bound, equivalently sum(t_j−1). All operations below preserve feasibility of these relaxed constraints and never decrease that objective.

**Split a nonoverlap.** Suppose o_j=0 and H=h_j>=5. Insert a block of size 2 between j and j+1 and replace the old nonoverlap by two overlaps. Then B increases by 1, O by 2, C stays unchanged, and the three capacities are H,H+1,H+2; all other old capacities are unchanged. Lower t_j to s=min(t_j,floor((H−1)/2)). This decreases t_j by at most 1, with s>=2. The two new constraints are 2s+1<=H and 4+t_(j+1)−1<=H+1. The latter follows from t_(j+1)<=floor((H+2)/2)<=H−2. The incoming constraint only improves, and no other constraint worsens. The new block contributes 1 to sum(t_j−1), offsetting the possible unit loss.

**Prepend an overlap.** When every transition overlaps and h_1=H>=6, add a leading size-2 block with overlap to the old first block. Its capacity is H−1; old capacities do not change. Replace the old first size t by s=min(t,H−4), so s>=2 and t−s<=1 since t<=floor(H/2). The new constraint 4+s−1<=H−1 holds, and all old constraints only improve. The budget C increases by 1 and remains <=2k−2 (indeed <=2k−3). Again the objective does not decrease.

If h_1>=5 initially, split every nonoverlap, then prepend until h_1=5. This yields B=2k−4 with every transition overlapping. If h_1=4 initially, the first block necessarily has t_1=2 and cannot have outgoing overlap. All later nonoverlaps have capacity >=6 and can be split. Since C=2k−2 and exactly one nonoverlap remains, B=2k−4. For k>=4 this has B>=4; h_2=6 and the outgoing second overlap forces t_2=2. Change the first nonoverlap to an overlap: h_1 increases to 5 while all subsequent capacities stay fixed, and 2t_1+t_2−1=5. The objective stays unchanged. This gives the same canonical profile. The B=0 bound cannot exceed the canonical optimum: the canonical all-2 profile has value 3k−2+2B and is feasible. For k=3, B<=3; B=3 would force h_1=4 and an initial overlap, impossible. Directly B=2 without overlap allows sizes 2,3 (value 13); B=2 with overlap allows only 2,2 (value 11), B<=1 gives <=11. Therefore the exact relaxed optimum is obtained on the stated canonical chain.

## 3. Linear-time exact maximization

On that chain h_j=j+4, so the constraints are 2t_j+t_(j+1)<=j+5 for j<B and 2<=t_B<=k. For fixed last size t define F_j(t) as the maximum sum of the first j sizes. Its feasible domain is 2<=t<=min(k,j) for j>=2 (the incoming constraint gives t<=j, and all preceding sizes 2 witness feasibility); for j=1 it is 2<=t<=k.

We show F_j is nondecreasing and successive increments are at most 1. Base F_1(t)=t. The recursion is

    F_j(t) = t + max_(2<=u<=min(domain maximum, floor((j+4−t)/2))) F_(j−1)(u).

The induction hypothesis makes the largest admissible u optimal. When t increases by 1, that largest u decreases by 0 or 1, so the claimed increments follow. In particular choose t_B=k, since B>=k for k>=4. Backward maximization gives the recurrence in Section 1. The domain caps are redundant: at index i>=3, floor((i+5−t_(i+1))/2)<=floor((i+3)/2)<=i, at i=2 it is <=2, and at i=1 it equals 2; every cap is <=k because i<B and t_(i+1)>=2. Feasibility gives the lower bound 2. Substitution of B yields U(k). This is an exact optimization proof over all relaxed profiles, not an assertion that any extremal profile is realized by a minimal sequence.

## 4. Asymptotics

The integer baseline b_j=floor((j+5)/3) obeys exactly b_j=floor((j+5−b_(j+1))/2). Put e_j=t_j−b_j. Then

    e_j = floor((s_j−e_(j+1))/2),  s_j=(j+5−b_(j+1)) mod 2.

The s_j values for j=0,1,2 modulo 3 are 1,0,1. Thus |e_j|<=ceil(|e_(j+1)|/2); after O(log k) backward steps its magnitude is <=1. Directly the ±1 deviation becomes zero within at most four further steps, using that periodic parity pattern; zero stays zero. Write e_j=−e_(j+1)/2+epsilon_j with |epsilon_j|<=1/2, and epsilon_j=0 outside those O(log k) indices. Summing gives (3/2)sum e_j=e_B+e_1/2+O(log k), hence sum e_j=(2/3)e_B+O(log k), since e_1=0. Now e_B=k−floor((2k+1)/3)=k/3+O(1). The period-three remainder sum gives sum b_j=B(B+9)/6+O(1). Inserting B=2k−4 into U(k) gives (4/3)k²+k/9+O(log k).

For a simple explicit continuous bound, put lambda_j=(1/3)+(1/6)(−1/2)^(j−1). Multiplying the canonical constraints by these positive weights and using 2lambda_1=1 and 2lambda_j+lambda_(j−1)=1 bounds sum t_j by B(B+11)/6+8/27−2^(−B)(3B+8)/27 (finite geometric sums, B even). Consequently U(k)<=floor(4k²/3+k−74/27−2^(1−B)(3B+8)/27). The integer recurrence is sharper.

## 5. Exact rank-subset oracle for global minimality

This is a distinct general deletion criterion, useful for the gap left by the local inequalities. Let w be any word, and Q any fixed allowed set of its ranks; replace each allowed value by its order rank within Q, even if some allowed values will never be retained. Greedily scan left to right, retaining an allowed entry precisely when appending it preserves the ascent-sequence inequality at the new last entry (initial entry must have rank zero). The result is the unique inclusion-maximal feasible subsequence with this fixed rank map, and it contains every feasible subsequence with that rank map.

Indeed inserting an entry into a word cannot decrease the number of ascents, by [x<y]+[y<z]>=[x<z], including endpoint insertions. Induct on the scanning position. If a feasible competing subsequence takes the current entry, its previous retained positions are already among the greedy positions; hence the ascent count after appending the entry to the greedy word is at least that in the competitor. The greedy rule accepts. This proves inclusion, not just maximal cardinality. A greedy word is feasible by construction; any unused allowed rank may subsequently be removed from Q, which only lowers reduced values.

For a candidate satisfying A92's local structure (unique decreasing occurrence is the final k entries; first of them saturated; every prefix entry ascent-essential), enumerate subsets Q containing all tail ranks. A proper subset for which the greedy scan retains every tail position certifies nonminimality. Conversely any proper feasible subsequence with the occurrence retained either uses a proper rank set Q, in which case greedy retains the tail by inclusion, or uses every original rank. The latter is impossible: deleting any one omitted prefix entry loses at least one ascent by the saturated tail, and further deletions cannot increase ascents; the tail maximum's reduced rank is unchanged. Thus this is a complete minimality test using at most 2^(number of distinct non-tail ranks) greedy scans, polynomial cost per scan, rather than enumerating every position subset. It handles ranks occurring in the prefix and tail as well as extra multiplicities.

In particular retaining all prefix values <=h is itself an ascent sequence (before the first original entry >h, at least h ascents have already accumulated; the earlier word is unchanged and every later retained value is <=h). If tail values are all above the prefix, its ascent surplus asc(W<=h)−h must be strictly below k−1 for each proper rank threshold h, or the truncation plus tail is a proper feasible witness. This necessary condition is only one part of the full oracle.

## 6. Reproduction and limits

[Python](../sims/canonical_chain_agent13.py) implements the linear-time formula and an independent polynomial-time suffix-state DP over every relaxed overlap profile (all k=3..60 agree), and gives the rank-filter greedy oracle. [Lean 4.36.0-rc2](../sims/TestartCanonical13.lean) checks eight universal integer transformation/rounding/monotonicity declarations with --error=hasSorry -DwarningAsError=true, standard axioms only. Profile reduction and recurrence correctness are prose, not an end-to-end Lean proof. We rely on A92's exact necessary inequalities, whose retained proof is the immediate dependency. The sharper quadratic leading coefficient is an author-level partial advance; independent review and external priority are pending. The global minimality oracle enables a much more efficient exact search at k=6, but no k=6 exclusion or counterexample is claimed here.
