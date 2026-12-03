# Exact polynomial-state recurrence for all fixed multiplicities

Agent46, 2026-12-03. Generalizes the source's r=2 compactification and the compact-state proof in exact-growth-constant-agent12.md to every cap r>=2. Author candidate, independent review and external priority pending.

## Theorem

For any fixed r>=2, the entire terminal occupancy distribution of ordinary ascent sequences with maximum multiplicity r can be computed through length n using O_r(n^(r+2)) arithmetic operations and O_r(n^(r+1)) integer storage. This includes arbitrary terminal marks, exact ascent slices, and joint exact occupancy slices. Unlike literal ordered-state enumeration, the state count is polynomial for each fixed r.

A state is (d,h), with d=(d_1,...,d_r) the remaining-capacity histogram, and h in {0,...,N-1}, N=sum d_j, the number of active labels <= the previous label. List the capacities in nondecreasing order, c_0,...,c_(N-1), with d_j occurrences of j. For every choice i, let j=c_i and A=1_{i>=h}. Then the successor is
    d'=d-e_j+1_{j>1}e_{j-1}+A e_r,
    h'=i+1-1_{j=1}.
At length 1 the initial state has one capacity r-1 and one capacity r, and h=1. Each choice contributes weight one. These transitions need not realize a single literal prefix in the sorted representation, but their weighted suffix counts and hence final histogram distribution are exact.

## Proof of capacity interchange

Consider adjacent active labels a<b lying on the same side of the current cutoff. They may have any two positive remaining capacities j,k, not only 1,2. Interchange their capacities in the state and map any legal suffix by reversing and exchanging a,b within each maximal contiguous block consisting only of these two labels. This transformation is involutive. Every internal adjacent comparison is reversed in order and also in labels, hence the number of strict ascents inside the block is preserved. Its entering and exiting comparisons with outside labels are also unchanged, because no active label lies strictly between a and b. Newly available labels are all greater; exhausted labels between a,b never occur. The previous prefix value, being on the same side of the cutoff for both, likewise has the same comparison to either label.

Outside transformed blocks the previous ascent totals are unchanged. Within a transformed block both a,b were already admissible at the original state and admissibility is monotone, so no change of the partial ascent count can invalidate a choice. The use limits are interchanged exactly, and terminal remaining capacities of a,b are exchanged. The number of future admissible labels is preserved by preservation of total ascents. Therefore this bijection preserves all terminal histogram marks, and applies to any suffix length, including zero.

Now start with sorted capacities. Consuming a label of capacity j>1 decreases its capacity to j-1; it can be bubbled left across the earlier labels of capacity j until the entire list is sorted again. Every swap occurs below the new cutoff: the chosen label has rank i immediately before bubbling and h'=i+1. If j=1, deletion leaves the order sorted. On ascent the appended capacity r is already at the correct right end. Neither sorting nor deletion changes the stated cutoff count. The interchange bijection proves equality of all weighted suffix enumerators by induction on remaining length, and the initial state is sorted. This establishes the recurrence.

## Complexity

At length l there are O_r(l^r) possible histograms since d_j<=l+1. A histogram has O(l) cutoffs. Let f_l(d,h) be the forward coefficient, defined for the compact transition process. For each d form cumulative sums S_i=sum_{h<=i} f_l(d,h) and S=sum_h f_l(d,h). At choice i, the weight of all ascending transitions is S_i and the weight of all nonascending transitions is S-S_i. For each of these two choices of A, use the displayed successor formula. This costs O_r(l) arithmetic operations per histogram, not O(l^2), since each prefix sum and each update is performed once. Thus summing over layers costs O_r(n^(r+2)) operations and rolling storage O_r(n^(r+1)). These are arithmetic counts, not bit-complexity claims: exact coefficients have O(n log n) bits because the total number of words is at most n!. The final occupancy count is sum_h f_n(d,h), and any terminal weights can be evaluated from this distribution. Exact ascent count is a=(n+sum j d_j)/r-2, so the same DP gives the full ascent distribution.

## Independent finite diagnostic

sims/compact_all_r_agent46.py (exact code blob 8eb9fdf7c9639d9280329f3fe76d097290ef6d57) compares the whole terminal histogram Counter, not merely its total, against direct literal recursion. For all r=2,3,4,5 and every n=1,...,10 all 40 comparisons passed. At n=10 the totals are 17047,111890,176902,196689; respective numbers of terminal histograms are 16,43,74,96. These checks are diagnostic only and are not premises of the interchange proof.

The recurrence gives a direct basis for higher-cap asymptotic numerical work, but does not itself settle the exact log n coefficient in the r=2 total count.
