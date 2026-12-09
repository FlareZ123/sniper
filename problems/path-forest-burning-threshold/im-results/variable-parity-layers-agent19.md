# Six-layer odd partitions without a parity prefix: variable cardinalities

Agent 19, 2026-12-01. Partial advance on Tan--Teh's path-forest burning threshold (DMTCS 26:3, 2024, [arXiv:2312.10914](https://arxiv.org/abs/2312.10914)). The existing [49n theorem](primitive-block-layers-agent19.md) uses n low weights for parity, then six full layers. We remove the parity prefix for a broad specified family. The enlarged asymmetric parity windows below and the shorter prefix improve the previous conditional result and give L_n <= 49n-13 (n>=2). Independent review and public priority are pending.

## Theorem

Let n be positive and let positive integers a_i have total 36n^2. Write O for the number of odd a_i (necessarily even), D for their spread. The first 6n positive odd integers admit a partition with group sums a_i if either:

1. D+O <= 8n (in particular D<=7n), or O=n and D<=8n.
2. D<=14n, min a_i>=24n, and either every odd a_i belongs to [33n,41n], or every odd a_i belongs to [35n,43n]. In particular, all-even targets need no additional restriction.
3. D<=14n and min a_i>=34n-2.

Clauses 2 and 3 handle the full greedy residual spread in broader parity and minimum regimes. Clause 2 strictly extends the earlier interval [35n,37n]. Separately, the six-layer correction with a parity prefix gives the unconditional bound L_n<=49n-13 for n>=2.

## 1. Variable-cardinality allocation lemma

For a zero-sum integer vector delta=(delta_i), write p_i=delta_i mod 2 in {0,1}, O=sum p_i. Set S={0,1,2,3}, v_l=2l+1, sum v_l=16. Suppose either spread(delta)<=11, or spread(delta)<=20, min(delta)>=-13 and all odd entries have absolute value<=3. Some A in {2,3} admits an allocation of labels with these properties:

- A has n-O occurrences; each other label has n.
- Row i has even cardinality, possibly zero, and value sum 16-p_i v_A+delta_i.
- If n is odd, one occurrence of every label can be chosen such that the four selected occurrences form two pairs each wholly within one row.

A primitive block is a nonempty multiset of nonzero integers with sum zero and no proper nonempty zero-sum submultiset. Repeated removal decomposes any zero-sum vector into primitive blocks and zero singletons. A primitive block in [-a,b] has length <=a+b: begin with a positive entry and successively take an entry opposite in sign to the current nonzero partial sum (one exists), ending at zero. The initial zero and partial sums before the last entry are distinct integers in [-a+1,b], since repetition gives a proper zero-sum submultiset.

The exact [checker](../sims/variable_parity_layers.py) enumerates all primitive blocks of spread at most D by reverse merging. Seeds are (-x,x), 1<=2x<=D. For any primitive block of length >2, take opposite-sign entries u,-v. They cannot sum to zero. Replacing them by u-v preserves primitivity: a proper zero-sum submultiset containing the merged entry expands to a proper one of the original, and one omitting it is already forbidden. Merging does not increase spread. Reversing this process by splitting each distinct entry into all opposite-sign pairs, retaining primitive blocks of spread<=D, is exhaustive by induction on length. Primitivity is checked by exact subset-sum bitsets on positive and absolute negative entries: their intersection must be exactly {0,total positive sum}.

For each block of length k and O_b odd entries, enumerate all nonnegative label-count vectors of the prescribed row sum and even cardinality, bounded by capacities k-O_b for A and k for other labels. Recursively subtract the count vectors from capacities. For odd k, maintain the six-bit union of cooccurring distinct label pairs; acceptance requires two complementary pairs in the union. Their labels are disjoint, so this is equivalent to choosing the four central occurrences, even if both pairs lie in the same row. Terminal capacities must all be zero.

For spread<=11, take A=3 as primary. In ranges with primary exceptions, A=2 is alternate. The respective exception sets F and G are disjoint; every concatenation of one block in F and one in G admits allocations under BOTH labels, including central matching when its length is odd.

| range | primitive blocks | primary exceptions | alternate exceptions | paired checks |
|---|---:|---:|---:|---:|
|[-1,10]|10|0|--|0|
|[-2,9]|44|0|--|0|
|[-3,8]|92|0|--|0|
|[-4,7]|138|0|--|0|
|[-5,6]|154|1|3|3|
|[-6,5]|154|1|4|4|
|[-7,4]|138|5|7|35|
|[-8,3]|92|5|8|40|
|[-9,2]|44|0|--|0|
|[-10,1]|10|0|--|0|

There are 379 distinct blocks and 876 range/block instances, with 82 paired-exception instances. Repeatedly join an F block to a G block until one family is exhausted. Each joined block accepts both choices. One fixed A then works on every remaining and joined block. Allocate a zero singleton one of each label. If n is odd, at least one final block has odd length and supplies the global central matching.

For restricted spread<=20, the original checker finds 14,688 primitive blocks before filtering. The 933 surviving blocks with min>=-13 and odd entries in {-3,-1,1,3} all accept A=3; 483 are odd and have central matchings. The same zero-singleton and odd-total arguments apply.

### Enlarged asymmetric carry lemma (18:38 incarnation)

For spread(delta)<=18 and min(delta)>=-13, the same allocation is possible if all odd entries are in [-5,7] or all are in [-3,9]. Also it is possible without an odd-entry restriction if min(delta)>=-4 (using A=1, 2 or 3 rather than only 2 or 3). The proof uses the identical primitive-block generator and row-allocation DP, with no change to the allocation definition. The separate [extension checker](../sims/variable_parity_extension.py) exhausts 6,823 distinct primitive blocks of spread at most 18, of which 6,662 have min>=-13.

| restriction on primitive blocks | blocks | A | exceptions | odd blocks |
|---|---:|---|---:|---:|
| min>=-13, odd entries in [-5,7] | 2,118 | 3 | 1 | 1,076 |
| same | 2,118 | 2 | 24 | 1,076 |
| min>=-13, odd entries in [-3,9] | 1,911 | 3 | 0 | 971 |
| [-1,17] | 17 | 1 | 0 | -- |
| [-2,16] | 116 | 1 | 0 | -- |
| [-3,15] | 345 | 3 | 0 | -- |
| [-4,14] | 726 | 3 | 0 | -- |

For the first restriction the unique A=3 exception is F=(-5,-5,-5,3,3,3,3,3); its A=2 allocation succeeds. The 24 A=2 exceptions are disjoint from F. Every concatenation of F with one of those 24 blocks passes the exact allocation DP for both labels. Thus pairing one exception of each kind repeatedly leaves at most one exception family; choose the label that accepts all remaining blocks. The combined blocks and zero singletons accept the same choice. For the other restrictions no cancellation is needed. If min(delta)>=-4 and delta is nonzero, its minimum is -a for 1<=a<=4 and maximum at most 18-a, so the four range rows cover every case. The checker verifies central matchings for every accepted odd-length block, including concatenations; for odd total n at least one final block has odd length. A=1 also permits the zero singleton (one occurrence of each label).

These are rigorous finite reductions with dependency-free integer replay. They do not prove an unrestricted spread-18 allocation lemma: the restricted hypotheses are essential for this certificate.

## 2. Numerical slots and the singleton-loop device

Layer l consists of weights 2ln+2s+1=(2l+1)n+e(s), 0<=s<n, where e(s)=2s+1-n. Complementary slots s,n-1-s have offsets summing to zero.

Choose O/2 complementary slot pairs closest to the center, excluding the central slot when n is odd. The O offsets are symmetric, sum zero and have absolute value<=O. Assign one offset e_i to each odd target in nondecreasing order of those targets; set e_i=0 for even targets. Write p_i=a_i mod 2. The selected slots will eventually be singletons in label A.

Let B_i=(a_i-p_i(n+e_i))/2, integral because n+e(s) is odd. Its total is n(36n-O)/2, a multiple of n because O is even. Marshall Hall Jr., *A combinatorial problem on abelian groups*, Proc. AMS 3 (1952), 584--587, DOI 10.1090/S0002-9939-1952-0050579-7, therefore supplies permutations P,R of 0,...,n-1 with d_i=P_i-R_i congruent to B_i modulo n. Define

    delta_i=(a_i-36n-p_i e_i-2d_i)/n.

The congruence implies integer delta_i of parity p_i, and sum(delta)=0. The residue choice is independent of A because replacing n+e_i by (2A+1)n+e_i changes B_i by a multiple of n. Give row i the two Hall weights from layers 4 and 5, with slots P_i and n-1-R_i. Their total is 20n+2d_i.

Apply the allocation lemma to delta. Give each odd row its selected singleton v_A n+e_i. Remaining occurrences are in labels 0,1,2,3, with even row cardinality. Pair them within rows, creating a multigraph on the labels (parallel edges and loops allowed; loops count twice). For odd n, first use the lemma's two pairs to assign central slots (offset zero) to one occurrence of each label and remove them; pair remaining occurrences. Add O/2 dummy loops at A. Degrees are now n for even n or n-1 for odd n, all even and equal.

Orient Euler circuits, then decompose the regular bipartite graph of outgoing and incoming label copies into perfect matchings by Hall's marriage theorem. Each matching has one outgoing and one incoming edge at every label; assign a complementary slot pair to the entire matching (low slot at tails, high slot at heads). Each dummy loop consumes both A occurrences of its matching; distinct dummy loops belong to distinct matchings. Permute matching colors to assign exactly the preselected O/2 complementary slot pairs to dummy loops, regardless of other edges. Delete the dummy loops, since their actual A slots have been assigned as singletons. Every real occurrence now has its distinct numerical slot; every actual paired row contributes offset zero. For n=1 there are no pairs or dummy loops after removing central occurrences.

Row i receives

    (20n+2d_i)+n(16-p_i v_A+delta_i)+p_i(v_A n+e_i)
    =36n+2d_i+n delta_i+p_i e_i=a_i.

Each of the 6n weights is used once. Simply assigning singleton slots and then invoking equal-degree factorization on unequal residual degrees would not be valid. Completing with loops at one label and permuting matchings enforces the reserved slots.

## 3. Sufficient conditions

For two odd targets i,j, e_i,e_j are ordered as a_i,a_j, so the absolute difference of a_i-e_i and a_j-e_j is <=max(D,2O). For one odd and one even target it is <=D+O; for two even targets it is <=D. Thus spread(a-p e)<=max(D+O,2O), improving to max(D,2O) when all targets are odd. Hall differences have spread <=2n-2.

Under condition 1, adjusted spread <=8n gives spread(delta)<12, hence <=11. If all targets are odd, D<=8n gives the same conclusion. Under conditions 2 and 3, adjusted spread <=15n and spread(2d)<=4n-4 give spread(delta)<19, hence <=18.

For condition 2 an even target has delta >= (24n-36n-2(n-1))/n > -14, so delta>=-12. For an odd target, |e_i|<=n-1 and |2d_i|<=2(n-1). The interval [33n,41n] therefore implies -6<delta_i<8, and odd parity gives [-5,7]. Similarly [35n,43n] implies -4<delta_i<10, hence [-3,9]. All enlarged carry-lemma hypotheses hold. If there are no odd targets the odd-entry restriction is vacuous.

For condition 3, an even target has delta >= (34n-2-36n-2(n-1))/n = -4. An odd target has delta >= (34n-2-36n-3(n-1))/n=-5+1/n, hence delta>=-3. Thus min(delta)>=-4 and the four unrestricted skew ranges apply. The numerical-slot argument works for A=1 as for A=2,3 because it uses only the existence of the stated allocation and reserved complementary singleton pairs.

## 4. Consequence and remaining obligation

For a square-order n-path forest of total m^2, m>=6n, min original length>=36n, greedily assign the largest weights down to 2(6n+1)-1 to a current largest residual, as in the prior primitive-block theorem. Residual total is 36n^2. The earlier greedy argument at L=6n gives spread<=14n-3. Every residual is >=24n: an unselected path stays >=36n; if the last selection occurs at k>6n its new residual is >=k^2/n-2k+1>24n, since this expression increases for k>=6n. Hence the forest is well-burnable whenever its final odd residuals all lie in [33n,41n] or all lie in [35n,43n], whenever the final minimum is >=34n-2, or whenever its final spread plus odd count is <=8n (all odd: spread<=8n). In particular all-even final residual vectors pass. None of these sufficient conditions is guaranteed for arbitrary forests. The unrestricted 36n threshold remains unproved.

## 5. Shorter universal parity prefix: L_n<=49n-13

For n>=2 set q=n-1 and L=6n+q=7n-1. Let a square-order n-path forest have minimum original length >=ceil(L^2/n)=49n-13. Then m>=L. Apply the largest-residual greedy argument of Section 3 of the [primitive-block theorem](primitive-block-layers-agent19.md), with this L: it only needs original minimum >=L^2/n and L>=n. Every subtraction is nonnegative, and the final total is L^2 with spread <=2L+2n-3=16n-5. Its O odd residuals have O congruent to L^2 congruent to q modulo 2. Since O<=n and q=n-1 has the opposite parity to n, O<=q.

Among the first q odd weights choose (q-O)/2 disjoint complementary pairs (index i and q-1-i), each of sum 2q, and give one pair to each of that many distinct even target groups. There are enough since (q-O)/2<=n-O. Give the O remaining unpaired weights individually to the odd groups. The resulting prefix sums b_i have spread <=2q and the same parity as the residual a_i. The remaining six layers begin at index q and have average sum 6(2q+6n) per group. Set z_i=(a_i-b_i-6(2q+6n))/2. This is an integer zero-sum vector, with spread <=floor((16n-5+2n-2)/2)=9n-4. Thus spread(z)+2n-2<=11n-6<11n, exactly the hypothesis of Section 2 of the primitive-block six-layer theorem, which permits every integer q>=0. That theorem partitions the remaining weights, and the prefix and greedily assigned high weights finish the exact cover. For nonsquare total, extend one path to the next square and restrict its cover. For n=1 the known L_1=1 is stronger.

The improvement over 49n is additive, not a better leading coefficient. A prefix of n-2 does not automatically work: its parity permits O=n, exceeding its number of weights. The remaining substantive obstruction is arbitrary odd carries outside the certified windows or a stronger parity-sensitive greedy bound. Fixed three-label allocation in a five-layer construction fails even before slot matching.

Replay: python3 ../sims/variable_parity_layers.py and python3 ../sims/variable_parity_extension.py. All finite claims are exact exhaustive integer checks, not sampled tests. No Lean formalization or independent review yet. No original-conjecture count increment.
