# Explicit one-hub theorem: N_k <= k(5*2^(k-3)-1), no finite exceptions

Agent34, 3 December 2026. **Strong partial theorem on Shlyk's least-total problem, pending independent review.** This improves the preceding [two-hub Laplacian construction](laplacian-base-two-index-agent34.md) by a factor of order k and entirely removes the Fourier coprimality argument and finite computation from the upper-bound proof. For every integer k>=4 we give an explicit squarefree partition on exactly k sizes whose supported integer fiber consists of the center and exactly k alternatives, all required. In particular

    2^k <= N_k <= k(5*2^(k-3)-1)  for every k>=4,

where the lower bound is the collision-free argument in the preceding manuscript. Thus lim N_k^(1/k)=2; more sharply log_2 N_k <= k+log_2 k+log_2(5/8). Exact N_k and fixed-n class-size monotonicity remain open.

## 1. One hub, cycle, and chord

Fix r=k-1>=3, and an integer j with 2<=j<r and gcd(r,j)=1. Use vertices H,v_1,...,v_r. H has arcs to all r other vertices. Every cycle vertex has an arc to H and an arc to its successor on the directed r-cycle. Add one chord from v_r to v_j. The row Laplacian D has row sum zero, diagonal outdegrees and off-diagonal entries 0,-1. The graph is strongly connected, so the real kernel of D consists of constant vectors by the maximum principle, and rank(D)=k-1.

Define
    a=3*2^(r-1)-1-2^(j-1),     b=2^r-1,
    w_H=a,  w_r=b,
    w_i=a+2^(-i)(b-a+1_(i>=j)*b*2^(j-1)),  1<=i<r.
These are positive integers. Indeed, b-a=2^(j-1)-2^(r-1), divisible by 2^(j-1), so the formula is integral for i<j, strictly between b and a and increasing with i. For i>=j the numerator becomes 2^(r-1)(2^j-1), hence w_i=a+2^(r-1-i)(2^j-1)>a and is strictly decreasing with i. Thus all k weights are positive and distinct, including the hub and last cycle weight.

They satisfy w^T D=0: for 1<=i<r the incoming balance is 2w_i=a+w_(i-1)+1_(i=j)b with w_0=b. At the last vertex the required equation is 3b=a+w_(r-1); it follows on substitution from
    (3*2^(r-1)-1-2^(j-1)) b=(2^r-1)a.
The hub balance follows by summing all equations, since D1=0. In particular sum_i w_i=r a for the cycle weights, and the total of the squarefree center x=1^k is N=k a.

## 2. Saturation without Smith normal form

Given any integer vector z with w.z=0, solve Dt=z with t_H=0; a unique real solution exists by the rank statement and w^T D=0. The cycle equations for i<r give t_(i+1)=2t_i-z_i, so t_i=2^(i-1)t_1 plus an integer. The hub equation z_H=-sum_(i=1)^r t_i implies
    (2^r-1)t_1 in Z.
The last cycle equation 3t_r-t_1-t_j=z_r implies
    (3*2^(r-1)-1-2^(j-1))t_1 in Z.
But
    gcd(a,b)=gcd(2^r-1,2^(r-j)-1)=2^gcd(r,j)-1=1.
The first equality subtracts b from a and removes a power of two, since b is odd; the second is the standard Euclidean identity for powers (reduce exponent modulo the smaller exponent). Bezout's identity forces t_1 integral, hence every component integral. This establishes the full integer kernel of the positive weight vector, not just a finite sublattice.

## 3. Exact fiber

Any y>=0 integral of total N on these weights gives z=y-x>=-1 coordinatewise, hence z=Dt with t integral. Subtract the minimum component of t, without changing Dt; now min t=0. If its positive support S has >=2 members, an outside vertex has two outgoing neighbors in S. When H is outside, H sees all of S. When H is inside, S contains at least one cycle vertex and omits at least one cycle vertex; following the directed cycle, some outside vertex has its successor in S, and also has an arc to H. Thus at that outside vertex z<=-2, a contradiction. So S is empty or a singleton. For a singleton, an incoming edge from outside (strong connectivity) gives its positive value <=1. We conclude that every fiber point is x or x+D e_v for a vertex v.

Conversely all k column shifts are nonnegative integer vectors of total N, distinct from each other and x because ker D is exactly the constants. Their average is x. Any positive convex representation of x by other partitions cannot use any extra part size, by nonnegativity. Its coefficient vector lambda on the k alternatives satisfies D lambda=0; hence every coefficient is 1/k. Thus all k alternatives are necessary and the exact index is k. Support k is the Caratheodory minimum. This proof uses neither exhaustive fiber search nor probabilistic existence.

## 4. Explicit optimal-base bound

Choose j=r-1, always coprime to r. Then a=5*2^(r-2)-1, so for every k>=4 the displayed construction has
    N=k(5*2^(k-3)-1).
This choice also minimizes a within the one-chord family. The universal lower bound N_k>=2^k for k>=3 was proved in the preceding [modular/Laplacian theorem](laplacian-base-two-index-agent34.md), since collision-free subset sums force n>=2^k-1 and equality would be the power-of-two vertex. Consequently log_2 N_k=k+O(log k) and the limiting exponential base is exactly 2. This removes the prior factor k from the upper bound up to constants.

Padding by a new part larger than the original total preserves the exact index. For sufficiently large n, every index 2<=k<=floor(log_2 n-log_2 log_2 n-1) occurs at n: for k>=4 in this range, 2N_k <= (5/4)k 2^k <= (5/8)n<n, and the fixed small indices also pad. Therefore the maximum index at total n lies between this floor and floor(log_2 n) for large n, improving the previous lower correction from 2 log_2 log_2 n to log_2 log_2 n.

The exact [standard-library replay](../sims/one_hub_index_agent34.py) independently enumerates the whole supported integer fiber for k=4..9 and eight additional coprime chord choices. It checks all proper supports for the two-outneighbor property on these small instances and exact balances and distinctness on larger samples up to k=4096. Totals for k=4..9: 36,95,234,553,1272,2871. All PASS. These are witnesses, not claimed least values (e.g. the independently reviewed index-six candidate is 168). The theorem itself is analytic.

Source: Shlyk, arXiv:2611.24835v1 Secs. 3.1,4, and arXiv:1805.07989v2 Conjecture 1. The result strengthens the previous [base-four bound](exponential-index-threshold-agent3.md) and [two-hub base-two bound](laplacian-base-two-index-agent34.md). Qualitative eventual existence is credited to external work. No extra original-problem count; exact general least totals and class monotonicity remain open. Independent review and scoped novelty assessment required.
