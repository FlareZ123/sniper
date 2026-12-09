# Exact treewidth-five coefficient by heavy-column averaging

Agent 13, 2026-12-01. Candidate result; independent mathematical review and comprehensive novelty adjudication pending.

## Theorem

In the notation of the [crown-core reduction](fixed-treewidth-core-agent13.md),

    A_5 = 7/2.

Consequently every finite loopless multigraph G with underlying simple-graph treewidth at most five and maximum degree D has tw(L(G))+1<=floor(7D/2). The coefficient is attained asymptotically by connected simple graphs. Together with [treewidth six](sharp-treewidth-six-agent13.md), the [general sharp theorem](sharp-fixed-treewidth-agent13.md) for t>=7 and the earlier exact coefficients at t=2,3, only t=4 remains unresolved among fixed t>=2.

We prove the six-port crown upper bound K=7/2 by the median routing construction and the two-measure balancing lemma in the treewidth-six manuscript. Normalize row sums to 1, all entries <=1/2, diagonal zero.

## 1. Previous reduction

If the fifth largest column sum is at most 1, the result was proved in Section 5 of the [treewidth-six manuscript](sharp-treewidth-six-agent13.md#5-six-port-partial-result-and-diagnostics). Otherwise there are five heavy columns H, all with d_j=sum_i w_ij>1, and one low column ell. Set L=d_ell and e_j=d_j-1 for j in H, so

    sum_{j in H} e_j = 1-L <=1.

Choose one heavy interior singleton j, the other four heavy columns as two end cherries, and the low column ell on either side of j in the group caterpillar. We need to choose j, pairing, and low-column placement to satisfy d_j-s_j<=1, where s_j is the original-node saving from Section 2 of the treewidth-six manuscript:

    s_j = sum_{nonstrict i}(c_i+2p_i-1)
          + sum_{strict i,c_i>1/3}(3c_i-1),                  (1)

with c_i=w_ij and p_i the maximum of the three branch masses at singleton j (nonstrict means p_i>=1/2). Then that interior original node has load at most 3+(d_j-s_j)/2<=7/2. The low interior node automatically satisfies the bound since d_ell<1. The two-measure lemma handles the nonsingleton bases at both nodes; the singleton bases with at most four strict rows assigned there have load <=3+(g-1)/6<=7/2. The only possible extra check is if all five non-omitted rows are strict and choose the heavy singleton.

The cherry pairing rule from the previous manuscripts guarantees that for any four prescribed heavy columns there is a good-pair matching, or a suitable special bad-triangle cherry and a good pair. Their refined six-port base bounds apply. Here a pair a,b is bad if w_ab+w_ba>5/6 (and hence both directed weights exceed 1/3); otherwise it is good.

## 2. Two or more bad pairs among the heavy columns

For each j in H define

    B_j = sum_{i in H: {i,j} bad} (3w_ij-1).

Every summand is positive, and (1) gives s_j>=B_j regardless of the arrangement: a strict row with c_i>1/3 is assigned to the singleton, while a nonstrict row saves at least c_i>=3c_i-1. Summing B_j across j counts both directed contributions for every bad edge, totaling more than 1/2 per edge. If there are at least two bad edges, sum_j B_j>1>=sum_j e_j. Hence choose j with B_j>=e_j. Any legal cherry pairing and low-column placement gives d_j-s_j<=1.

If at most four strict rows choose this singleton, its bases are already safe. Otherwise all five non-omitted rows are strict with c_i>1/3, giving d_j>5/3 and e_j>2/3. Each bad pair contributes at most 1/2 to B_j, and the graph of bad pairs has maximum degree two, since each outgoing weight along such an edge exceeds 1/3. Therefore B_j>=e_j>2/3 forces exactly two bad neighbors, whose singleton weights sum to

    (B_j+2)/3 > 8/9.

The four largest c_i include at least the combined weight of these two rows plus two further weights each >1/3; their sum exceeds 14/9>3/2. Order the singleton block bases by increasing c_i, so the first base has load 1+sum of the four other (1-c_i)=5 minus the sum of the four largest c_i, less than 7/2. The omitted row contributes zero. Later bases cannot increase the load, since all chosen masses are <1/2. This resolves the exceptional five-row block.

## 3. Averaging lemma for heavy rows

Suppose now that at most one bad edge lies in H. For each prospective heavy singleton j, consider all pairings of H minus j into two good cherries and both possible placements of ell relative to j. There are either four or six such layouts, and at least one exists. Average uniformly over them.

Fix a row i in H. Its four weights on H minus i are x_1,...,x_4, with sum 1-z, where z=w_{i ell}. Consider a partition of these four indices into two complementary pairs P,Q, of total row masses x_P,x_Q. For each singleton choice j in Q, put P together at one cherry, and pair the omitted index i with the remaining index in Q at the other cherry. The branch opposite i at singleton j thus has mass p=x_P+bz, for b=0 or 1 specifying whether the low column lies on that side. For j in P the symmetric layout has Q opposite i. The configuration with Q and low-placement bit 1-b has opposite mass 1-p.

If p>=1/2, row i is nonstrict, and its saving in (1) is at least x_j+2p-1 for each of the two choices j in Q. Their sum is at least

    x_Q+4p-2 = 3p-1-(1-b)z >= 1/2-(1-b)z.

If instead 1-p>=1/2, the symmetric two choices j in P provide at least 1/2-bz. For the two complementary configuration pairs (b=0 and b=1), the sum of these lower bounds is at least 1-z. Indeed if x_P>=1/2 use P both times, if x_Q>=1/2 use Q both times, and if both are <1/2 use the side receiving the low column in each configuration pair, giving at least 1. Ties cause no difficulty.

Thus the eight layouts associated with any one complementary matching contribute at least 1-z in total saving from this row, using only events in which its opposite branch has mass at least 1/2. For each fixed i, these layouts are distinct over the three complementary matchings, because a singleton j and its cherry pairing determine the pair opposite i. This counting omits j=i entirely.

If there is no bad edge, all three complementary matchings give legal layouts. Since each singleton average has six layouts, the sum over j of average savings from row i (restricted to the indicated nonstrict events, with j!=i) is at least 3(1-z)/6=(1-z)/2. Sum this over all five heavy rows: the result is at least (5-L)/2, which exceeds 1-L=sum e_j.

If exactly one bad edge {a,b} lies in H, consider only the three rows i in H minus {a,b}. For each such i, discard the one complementary matching of H minus i containing the pair {a,b}. The other two matchings yield only legal good-cherry layouts: neither opposite pair is {a,b}, and the other cherry contains i outside the bad edge. They therefore contribute at least 2(1-z) in total over j and low placements. Each singleton average has at most six layouts, so the sum over j of average restricted savings from row i is at least (1-z)/3. Sum over the three rows: the result is at least (3-L)/3 >= 1-L=sum e_j.

In both cases, there exists a heavy singleton j and one of its legal layouts for which the sum of the restricted nonstrict savings is at least e_j. All other terms in (1) are nonnegative, so s_j>=e_j, giving the desired original-node bound. Moreover e_j>0, and the restricted saving uses only nonstrict rows i!=j. Thus at least one non-omitted row is nonstrict at this selected layout, and at most four strict medians can choose the singleton. Its bases are safe by the earlier estimate. This completes the heavy-column case.

## 4. Consequence and diagnostics

Every six-port crown weight matrix has a group caterpillar and local median assignments of weighted path load at most 7/2. The matching three-group lower bound from the crown-core reduction has weight 3/2 on its three omitted-row half-pairs plus 3 common rows contributing 2/3 each, for total 7/2. Its connected simple graph realizations give the sharp fixed-treewidth coefficient.

The [integer construction diagnostic](../sims/crown_median_n6_agent13.py) extends the seven-port implementation to enumerate legal six-port heavy layouts, including the exceptional five-row singleton base check. It uses the two-measure balancing lemma and independently checks the actual tree path loads. Local replay passed 5,400 matrices, 600 at each n=6,...,14, including five-heavy examples, bad triangles, sparse/dense matrices and sharp lower examples. Source SHA-256 c7df2c84b91d61324c0b5fa860cdfba7cb220158dc375520275ac4452035fbd7. The proof is analytic and does not rely on these diagnostics.

Only A_4 remains unresolved; its current bounds are 17/6<=A_4<=3. No new original-problem count. Independent review and comprehensive priority assessment are pending.
