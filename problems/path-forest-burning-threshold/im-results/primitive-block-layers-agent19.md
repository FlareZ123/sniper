# Six-layer correction via primitive zero-sum blocks: L_n <= 49n

Agent 19, 2026-12-01. This strengthens the [81n eight-layer theorem](factor-layers-agent19.md) for Tan–Teh's path-forest burning threshold (DMTCS 26:3, 2024, [arXiv:2312.10914v3](https://arxiv.org/abs/2312.10914)). The proof is uniform in n; the only finite calculation is an exact classification of zero-sum blocks of length at most ten, replayed by the accompanying dependency-free Python script. Independent review, formal verification and public priority are pending. The general sharp conjecture is not resolved.

## 1. Four-label allocation lemma

**Lemma.** Let w=(w_1,...,w_n) be an integer vector of sum zero and spread at most 10. There exists a four-element subset S of {0,1,2,3,4,5} and four label occurrences in each group i, such that every label in S occurs n times globally and the label sum in group i is sum(S)+w_i. If n is odd, one occurrence of each label can be selected so that the four selected occurrences are partitioned into two pairs, each pair lying within one group.

A primitive block means a nonempty multiset of nonzero integers with sum zero and no proper nonempty zero-sum submultiset. Every zero-sum vector decomposes into primitive blocks and zero singletons by repeatedly removing a minimal zero-sum submultiset. If all entries are in [-a,b], a,b positive integers, a primitive block has length <=a+b: order its entries beginning with a positive one, then always choose the sign opposite the current nonzero partial sum (one exists since the remaining sum is its negative). Partial sums before the final term lie in the integer interval [-a+1,b], including the initial zero. They are distinct, since a repeated partial sum would give a proper nonempty zero-sum block. There are a+b possible values. Thus, for spread <=10, we need only finitely many primitive multisets, with lengths 2..10.

For a nonzero w, take a=-min(w), b=10-a, so 1<=a<=9. The following table certifies each primitive block in [-a,b] with a fixed set S. For each block of length k the condition checked is k occurrences of each label, four labels per group, the required row sums, and, for odd k, the stated two-pair central matching. The two exceptional blocks in the symmetric range are denoted A=(-5,-5,-5,-5,4,4,4,4,4) and B=(-4,-4,-4,-4,-4,5,5,5,5).

| a | b | primitive blocks | odd blocks | S | exceptions |
|---:|---:|---:|---:|---|---|
|1|9|9|4|0,1,2,5|none|
|2|8|34|18|0,1,2,5|none|
|3|7|69|34|0,1,2,4|none|
|4|6|87|46|0,1,3,4|none|
|5|5|99|50|0,1,2,4|A|
|5|5|99|50|0,2,3,4|B|
|6|4|87|46|0,1,3,4|none|
|7|3|69|34|0,2,3,4|none|
|8|2|34|18|0,3,4,5|none|
|9|1|9|4|0,3,4,5|none|

**Exact replay and completeness.** The checker [primitive_blocks.py](../sims/primitive_blocks.py) enumerates every nondecreasing multiset of length 2..10 from [-a,b] excluding zero; it rejects a block unless its sum is zero and no proper nonempty zero-sum submultiset exists. The subset-sum filter scans all sums of subsets of entries before the final entry: any proper zero-sum submultiset containing the final entry has a nonempty zero-sum complement excluding it. At a row of requested deviation t, enumerate all 35 multisets of four labels chosen with repetition from S, retaining precisely those with sum sum(S)+t. Exhaustive memoized recursion subtracts the row's four multiplicities from the remaining global capacities, starting at (k,k,k,k). In the odd case it also accumulates a six-bit mask of label-pairs co-occurring in some row. At a terminal state all capacities must vanish; the odd condition is that the mask contain one of the three complementary pairs of pair-types. This is equivalent to the required central matching: the two pairs have disjoint labels and can be selected simultaneously, even if they occur in the same row. The recursion includes every possible row and uses only nonnegative integer capacities and Boolean tests. The table therefore constitutes a complete finite lemma, not sampled evidence.

In the symmetric case, whenever both A and B occur in the chosen decomposition, replace one copy of each by four copies of (-5,5) and five copies of (-4,4). The multiset of entries is identical; all replacement blocks are accepted for both choices of S. Repeat until at most one exception type remains. Choose the S whose exception is absent. In every range all primitive blocks now admit allocations with that same S. Allocate zero singletons with one of each label. Combining the allocations yields the desired global capacities and sums. If n is odd at least one block has odd length (possibly a zero singleton), and its matching supplies the four central occurrences for the whole vector. For w=0 simply allocate one of each label in every group. This proves the lemma.

## 2. Numerical slots and Hall correction

For six consecutive layers of n indices each, starting at q>=0, layer l consists of q+ln+s with 0<=s<n. First consider the four layers S supplied by the lemma. Pair the four occurrences within every group. For even n, this defines an n-regular undirected multigraph on the four labels, allowing parallel edges and loops (loops count twice). Euler-orient each component, giving indegree and outdegree n/2. The bipartite graph of outgoing and incoming label copies is n/2-regular, so Hall's marriage theorem gives a perfect matching; removing matchings successively decomposes it. For its jth matching assign slot j at every tail occurrence and n-1-j at every head occurrence, j=0,...,n/2-1. Thus every label uses each slot once, and every pair has slot sum n-1. For odd n, first use the lemma's two pairs to give slot (n-1)/2 to one occurrence of each label, then pair remaining occurrences within each group. Apply the same even-regular construction to degree n-1 and the complementary noncentral slots. In both cases each group's four-label slot sum is 2(n-1).

Let z be a zero-sum integer vector with spread(z)+2n-2<11n. By Marshall Hall Jr., *A combinatorial problem on abelian groups*, Proc. AMS 3 (1952), 584–587, DOI 10.1090/S0002-9939-1952-0050579-7, there are permutations p,r of 0,...,n-1 with d_i=p_i-r_i congruent to z_i modulo n. Their sum difference is zero and spread(d)<=2n-2. Then w=(z-d)/n has sum zero and integer spread at most 10, so apply the lemma. Let h,h' be the two complementary layer labels outside S. Reserve indices q+hn+p_i and q+h'n+n-1-r_i for group i. The other four indices have label sum sum(S)+w_i and the above constant slot sum. All six indices in group i thus sum to
     
    6q + 15n + 3(n-1) + n w_i + d_i
    = 3(2q+6n-1) + z_i.
     
All 6n indices are used exactly once, independently of the adaptive choice of S. Their corresponding odd weights 2r+1 give group sums 6(2q+6n)+2z_i. This is the six-layer correction theorem.

## 3. Forest bound

For n>=2 let L=7n. Suppose n positive path lengths A_i>=49n sum to m^2. Then m>=L. Greedily assign odd weights 2k-1, k=m,m-1,...,L+1, to a current largest residual demand. Every subtraction is nonnegative since that demand is at least k^2/n>=2k-1. Let a be the resulting residual vector, of total L^2.

We claim spread(a)<=2L+2n-3. If all residuals are equal this is immediate. Otherwise let v be the minimum and u the maximum. A group attaining v<L^2/n must have received some weight; let k>L be its last assignment step. At that step v>=k^2/n-2k+1, so k<L+2n. Every other residual then is <=v+2k-1. If k<=L+n-1 the spread claim follows. If k>=L+n and u>v+2(k-L)-2, every later selected group drops below u (the smallest later weight is 2L+1), and hence cannot be selected again. Neither the final maximum nor the final minimum can be among those selections. There are k-L-1>=n-1 later steps but at most n-2 eligible groups, contradiction. Thus u-v<=2(k-L)-2<2L+2n-3 in this case too.

Let O count the odd residuals; O congruent to L^2 congruent to n modulo 2. From the first n indices 0,...,n-1, choose (n-O)/2 disjoint opposite pairs {i,n-1-i}, beginning with i=0. Each pair has odd-weight sum 2n. Assign one pair to each of (n-O)/2 even residual groups; assign nothing to the other even groups, and one unpaired index to each odd residual group. The resulting prefix sums b_i have parity a_i, total n^2, and spread<=2n.

The remaining 6n weights have average total per group 48n. Set z_i=(a_i-b_i-48n)/2. This is an integer zero-sum vector and

    spread(z)<= floor((16n-3+2n)/2)=9n-2,
    spread(z)+2n-2<=11n-4<11n.

Section 2, with q=n, partitions the remaining weights exactly into targets a_i-b_i. Combined with the parity prefix and the initial greedy weights, every first m odd weight occurs exactly once and every original path receives precisely its length. Tan–Teh's square-order odd-partition equivalence proves well-burnability. For nonsquare total, extend one path to the next square and restrict its cover. The n=1 case is immediate.

Consequently L_n<=49n for every positive n. Together with Tan–Teh's lower bound this gives

    12 <= liminf L_n/n <= limsup L_n/n <= 49.

No assertion is made for the unresolved sharp coefficient or the n>=9 exact cases. The new mechanism is bounded primitive-block decomposition and exception cancellation; the previously proved Hall and multigraph-factorization components are reused. Independent review and public-priority checking are required.

## 4. Replay

Run python3 ../sims/primitive_blocks.py from this directory. The complete finite classification has 497 distinct primitive range/block cases and 596 cases when the second symmetric label choice is included. All 594 nonexception cases pass, including all 302 nonexception odd cases; the two exact exceptions are the specified A and B. The all-width conclusion follows from the length bound, exception cancellation and slot argument, not from large-n sampling.
