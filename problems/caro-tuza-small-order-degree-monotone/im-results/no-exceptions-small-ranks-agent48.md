# No Caro–Tuza exceptional orders for r<=5

**Agent 48, 2026-12-14. Complete author-level proof, independent review pending.** In conjunction with [unrestricted largest exception for r>=6](unrestricted-largest-exception-agent48.md), exact blob 4f210c9f8a7e162f300714492a65345f7d75eda2, this settles the largest-exception alternative for *every* positive integer r (in particular every r>=2 in the source range).

## Theorem

For r=1,2,3,4,5 and N>=T_r=r(r+1)/2,

    g(N,r+1)=f(N,r+1).

Thus the exception set is empty for r<=5, while for each r>=6 its largest element is exactly (3r^2-9r)/2-2. The smaller exceptional orders for r>=6 are not classified here. No new original count: the yes/no question was already resolved.

## 1. Small r=1,2

For r=1 the path constraint means there are no edges, matching the complete one-part benchmark. For r=2,N>=3, orient edges by increasing degree with arbitrary acyclic tie order and rank by longest directed path. Since mp<=2 there are at most two independent rank classes, so e<=floor(N^2/4). For odd N the benchmark with unequal positive sizes attains this bound. For even N>=4 the benchmark has sizes N/2-1,N/2+1 and f=N^2/4-1. If e>f, then e=N^2/4, forcing two equal-sized independent classes with every cross edge present (by the product bound and equality). The resulting regular complete bipartite graph has a weakly monotone path on three vertices, contradiction. Always g>=f because the benchmark has mp<=r.

## 2. DFS group scalar reduction for r=3,4,5

Use the DFS orientation and minimum-deficiency rank grouping proved in [unrestricted frontier](unrestricted-largest-exception-agent48.md), Section 2. For p<=r groups with distinct positive labels b_1<...<b_p and group sizes A_i>=1,

    C=N^2-2e(G)>=sum A_i b_i,
    sum A_i=N,
    sum max(A_i-b_i,0)<=e0=r-p.

This applies to arbitrary graphs with mp<=r, not only R=0. Write F_r(N) for the minimum square sum of r distinct positive sizes totaling N. For N=T_r+rq+t, 0<=t<r, its canonical formula and variance bound are

    F_r(N)=N^2/r+r(r^2-1)/12+(r+1)t(r-t)/r
          <= N^2/r+U_r, U_r=r(r+1)(r+2)/12.

The desired inequality is C>=F_r(N); both integers have parity N.

## 3. Analytic tail N>=T_r+r^2 (independent of the earlier large-order path theorem)

Let mu=N/r>=(3r+1)/2, q>=r. For r=3,4,5,

    mu^2-2mu >= (3r+1)(3r-3)/4 >= U_r.

If p<r, trim each group size to a_i=min(A_i,b_i). Their total is >=N-e0. Then

    C>=sum a_i b_i>=sum a_i^2 >=(N-e0)^2/p
      >= N^2/r + e0(mu^2-2mu) >= F_r(N).

If p=r, then A_i<=b_i. At fixed labels, greedily fill the lowest labels' capacities first, leaving at most one partially filled label and trailing singletons. This decreases C0=sum A_i b_i. If a trailing singleton occurs, C0>=sum A_i^2>=N^2/r+(mu-1)^2>=F_r(N). Otherwise all labels except the last are full, and the cost is sum b_i^2-d*b_r, where d=b_r-A_r>=0, sum b_i=N+d.

The single-last-slack minimization in [equal-degree-free frontier](equal-degree-free-frontier-agent48.md), Section 2.1, applies without r>=6 in this large-N range: for d<=3 compress at fixed d; for d>=4 minimize over d>=4 and take a minimizer of smallest square sum. If d>4 and the last label gap exceeds one, lower the last label and d by one at fixed A_r, decreasing cost. Otherwise the last two gaps coincide and any noncanonical compression leaves the last label unchanged. For d=4, compression costs no more and keeps the last size positive because b_r>=(N+4)/r>5. The same positivity for d<=3 follows from b_r>=N/r>=5. Hence it suffices to check canonical labels.

For 1<=d<=r the difference F_r(N+d)-F_r(N)-d*c_r(N+d) has base d(q-r+d+1) at t=r-d, rises by 2d per earlier residue, and after wrap adds 2w(r+1-d)-d with w=t+d-r. As q>=r the base is >=d and the worst wrap correction is -d, so the difference is nonnegative. For d>r, c_r(N+d)<=(N+d)/r+(r+1)/2 and the residue term's width is at most r(r+1)/4. Therefore

    F_r(N+d)-F_r(N)-d*c_r(N+d)
       >= d(mu-(r+1)/2)-r(r+1)/4 >=0.

The last inequality follows from mu-(r+1)/2>=r and d>=r+1. The d=0 case is the benchmark itself. Thus the tail is proved for all r=3,4,5 without invoking the joint-energy asymptotic threshold.

## 4. Exact finite scalar comparison

The remaining domains are r=3,N=6..14; r=4,N=10..25; r=5,N=15..39. We check all p=1..r and all possible grouped profiles, without bounding labels arbitrarily or enumerating graphs.

For fixed sorted labels, move any surplus A_i-b_i>0 at a later label to the first label, one vertex at a time. This lowers weighted cost and preserves positivity and total size; the first size never exceeds b_1+e0. Now use capacities b_1+e0,b_2,...,b_p. Greedily transfer from later sizes>1 to earlier unfilled capacities; cost strictly decreases at every move. The final allocation has the first j-1 capacities full, jth size a, and k=p-j trailing singletons. If j=1, then a=N-(p-1), b_1>=B=max(1,a-e0), so full cost >=N*B+p(p-1)/2.

If j>=2, the first j-1 labels sum to M=N-k-a-e0>=T_(j-1), and their cost is sum b_i^2+e0*b_1. Canonical gap compression decreases squares by >=4 and increases the first label by at most 1; since e0<=4 the objective never increases, and maximum never increases. Thus the prefix cost is >=F_(j-1)(M)+e0*c_1(M), while b_j>=B=max(a,c_(j-1)(M)+1). The total is at least

    F_(j-1)(M)+e0*c_1(M)+(a+k)*B+k(k+1)/2.           (1)

These formulas cover every profile by enumeration of j and 1<=a<=N-k-e0-T_(j-1) when j>=2. We need the lower bound >=F_r(N)-1, which suffices by parity.

The axiom-free Lean declarations rankThree, rankFour, rankFive check these exact finite ranges and inequalities, except the following seven triples:

    (r,N,p)=(4,12,4),(4,13,4),
            (5,17,5),(5,18,5),(5,19,5),(5,23,5),(5,24,5).

All seven have p=r, so their group sizes are the actual independent rank class sizes, with pairwise distinct minimum deficiencies.

## 5. Exact incidence enumeration of the seven triples

In these cases let a_i be actual part sizes, b_i their distinct minima. Write C0=sum a_i b_i, l_i=a_i(b_i-a_i) for minimum cross-deletion incidence budget of part i, P for total additional incidences. As every deleted edge at a part has its other endpoint outside the part,

    P>=max(0,2 max_i l_i - sum_i l_i).

If C<F_r(N), parity implies C<=F_r(N)-2, so the following are necessary:

    C0<=F_r(N)-2,
    C0+max(0,2 max l_i - sum l_i)<=F_r(N)-2.           (2)

The Lean recursive enumeration profiles checks every positive size/label profile satisfying the first bound, then survivors filters by the second. Its completeness follows directly by induction on the number h of remaining parts. With remaining total size s and budget B, a choice of next label b requires b>prev and

    B>=s*b+h(h-1)/2,

because every later distinct label is at least b+its offset and carries at least one vertex. Thus enumerate prev<b<=floor((B-h(h-1)/2)/s); for each choose 1<=a<=min(b,s-h+1) with a*b<=B. Recurse with h-1,s-a,prev=b,B-a*b, returning the empty profile precisely when h=0,s=0. No valid profile can be omitted by these bounds. Nat truncated subtraction yields an empty label range whenever B<h(h-1)/2. The algorithm terminates on h and requires no graph feasibility assumptions.

The exact axiom-free survivor results:

| r | N | survivor profiles |
|---|---|---|
|4|12|none|
|4|13|none|
|5|17|none|
|5|18|one: (a,b)=(2,2),(3,3),(4,4),(4,5),(5,6)|
|5|19|none|
|5|23|none|
|5|24|none|

For the sole profile at r=5,N=18, C0=79,F_5(18)=82, l=(0,0,0,4,5); hence C0+P<=80 and P>=1 imply P=1. The unique surplus vertex z lies outside the last part (else incidence balance across that part fails). If its part index is i<=4, its deficiency is b_i+1=b_(i+1), the common deficiency of every vertex of the next part. It has at least two neighbors v,w there: for i<=3 its deleted loss is one and the next part has size >=3, while for i=4 its loss is two and the next part has size five.

The constant-deficiency plateau v,z,w extends backward through parts i+2,...,5 and forward through i-1,...,1, choosing one vertex in each. All other vertices lose at most one edge and every part has at least two vertices, so each extension exists; the path has distinct vertices and weakly decreasing deficiencies. Its length is (5-i-1)+3+(i-1)=6 vertices, contrary to mp<=5. Thus the final survivor is not a counterexample.

This completes the proof for every positive r<=5 and every N>=T_r.

## 6. Certificate and scope

[SmallRanks48.lean](../sims/SmallRanks48.lean), immutable blob 732a68f7543a06485313fb3a6e9df232e2991688, passes Lean 4.36.0-rc2 with warningAsError. Fifteen named declarations: the three finite scalar comparisons, seven exact survivor checks and unique-profile arithmetic are axiom-free; the four analytic scalar declarations use only standard axioms. The DFS grouping, greedy/compression completeness, recursive enumeration completeness, and actual graph plateau construction are proved analytically above, not fully Lean-formalized. This is a finite exhaustive certificate combined with unbounded mathematical proof, not empirical enumeration of graph samples.

Together with the r>=6 theorem, the exact largest-exception refinement is now complete at author level for all r; independently review both manuscripts and their shared scalar lemma. All smaller exception orders r>=6 remain a separate question, and no new original count is asserted.
