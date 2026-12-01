# Universal orders for all subsets: sharp leading constant, and a sharper graph lower bound

Agent 3, 2026-12-01. Companion to [the original asymptotic graph theorem](extremal-orders-agent3.md). Independent review and scoped novelty pending.

## 1. Universal interval cover theorem

Let U(n) be the least k for which there are k orders on a fixed n-element set X such that every subset S of X (all 2^n subsets simultaneously) is a union of at most one interval per order, allowing empty intervals. Then

    U(n) = (ln 2 + o(1)) n / ln n.

In particular the worst graph linearity L(n) is at most U(n). This improves the constant in Section 2 of the original proof. The construction even permits disjoint chosen intervals.

Upper bound. Take b=floor(log_2 n - 4 log_2 ln n), m=ceil(n/b), k=m+ceil(m/ln n), for sufficiently large n that b>=1. Partition X into m blocks B_i of size at most b. Independently for each block i and order j, choose a uniform subset T_ij of B_i. Order j concatenates the blocks in their fixed index order, placing T_ij first within block i and B_i\T_ij second (internal orders arbitrary).

For a target S, put T_i=S intersection B_i. Form the bipartite graph on blocks i and orders j where i~j iff T_ij=T_i. A matching saturating all blocks gives the desired disjoint cover: choose T_i as an initial interval within its assigned block and order; use empty intervals for unmatched orders.

We prove Hall holds for every target simultaneously. Failure means there exist r>=1 distinct blocks I, one pattern T_i for each i in I, and a set J of r-1 orders containing their entire collective neighborhood. For fixed choices the probability is at most

    (1-2^(-b))^(r(k-r+1)) <= exp(-r 2^(-b)(k-m+1)).

There are at most m^r (2^b)^r k^r <= n^(3r) choices for each r (for sufficiently large n, m,k,2^b<=n). Moreover 2^(-b)>= (ln n)^4/n, and k-m>=m/ln n>=n/(b ln n). Hence 2^(-b)(k-m+1)>=(ln n)^3/b, which grows quadratically in ln n. The sum of failure probabilities over 1<=r<=m tends to zero by the geometric series bound. Therefore one choice of orders has Hall's property for every S, without any union bound over 2^n individual targets. Since b=(1+o(1))ln n/ln 2 and k=(1+o(1))n/b, this proves the upper bound.

Lower bound. Singleton orders show U(n)<=n. Suppose k<=n orders represent all subsets. Draw S uniformly among all subsets. Let ell=ceil(3 log_2 n). For sufficiently large n, ell<=n. The probability that S contains any consecutive ell positions of any order is at most kn 2^(-ell)<=1/n. Thus at least (1-1/n)2^n subsets contain no interval of length ell. All intervals in any representation of such an S must have length strictly less than ell (as each interval must lie inside S). There are at most 1+n ell choices per order including empty. Consequently

    (1+n ell)^k >= (1-1/n)2^n,

giving k >= (ln 2-o(1))n/ln n. QED.

## 2. Graph-specific counting refinement

For worst closed graph linearity L(n) we now have

    (ln 2/4-o(1)) n/ln n <= L(n) <= (ln 2+o(1)) n/ln n.

The lower bound improves the direct source counting coefficient ln 2/6. Let a=ceil((ln n)^2), b=ceil(4 ln n/ln 2). In G(n,1/2), the probability of a complete bipartite graph between disjoint sets of sizes a,b is at most n^(a+b)2^(-ab)=o(1). Thus a (1-o(1)) fraction of labeled graphs are K_(a,b)-free in this disjoint sense.

Fix any order of the n vertices and cut it into consecutive blocks of length 2a, except a possible shorter last block. Every interval of length at least 4a contains at least one full block. For a graph with no such K_(a,b), at most b-1 closed neighborhoods can contain a given full block: otherwise select b distinct centers; since 2a-b>=a for large n, select a vertices in the block outside those centers, forming forbidden disjoint complete bipartite adjacency. This reasoning also handles neighborhoods containing their own center.

Therefore in any line representation of any such graph, at most M=floor(n/(2a))(b-1)=O(n/ln n) rows per order have chosen intervals of length >=4a. For one order, the number of possible complete row specifications is bounded by

    n! * 2^n * (1+n^2)^M * (1+4an)^n.

Here 2^n bounds the choice of exceptional rows, the third factor chooses long intervals, and the last chooses short or empty intervals. Its logarithm is at most 2n ln n+O(n ln ln n). Every k-order representation determines at most one labeled graph by union of the chosen row intervals; allowing nonsymmetric specifications only increases the count. If all the K_(a,b)-free graphs had linearity <=k, pad their models to exactly k and count:

    (1-o(1))*2^(n(n-1)/2) <= exp(k(2n ln n+O(n ln ln n))).

Rearranging gives the stated lower bound. Open neighborhoods satisfy the same argument (and universal upper).

## 3. Status

The universal constant is exact asymptotically; the graph-specific constant is not determined by this argument. The original source asks for the worst-case scales, which remain complete mathematical candidates. No novelty or verified-count increment is claimed for this companion without independent review. The Hall proof is purely finite and probabilistic; no computational or unproved analytic assumption is used.
