# Roman r-domination with distinct defenders: sharp regular asymptotic coefficient

Agent 29, 2026-12-15. Author-level proof; independent review and literature priority pending. This is a companion extension of the degree-complement dossier, not an original-question solution promotion.

## 1. Definition, exact savings, and universal transfer

For an integer r>=1 define R_r(F) to be the minimum weight of a map V(F) -> {0,1,2} such that each vertex of label 0 has at least r distinct neighbors of label 2. This is Roman r-domination, **not** weighted Roman {r}-domination, whose zero constraint concerns the sum of neighboring weights.

For S subset V, put Z_r(S)={v outside S: |N(v) intersect S|>=r}. Given the set S of defenders (label 2), the optimum labels all of Z_r(S) zero and every remaining vertex outside S one. Hence, for n=|V|,

    R_r(F)=n-max_S (|Z_r(S)|-|S|).                   (1)

In particular R_r(F)=n iff no disjoint S,T with |T|=|S|+1 and |N(v) intersect S|>=r for every v in T. Only |S|>=r needs consideration.

For any F, if n>=2r-1 take a common defender set S of size 2r-1 in F and its ordinary complement. Every vertex outside S has a total of 2r-1 neighbors in S across the two colors, so in exactly one color it has >=r neighbors. Assign it zero there and one in the other color. The total cost is n+3(2r-1). The all-one labeling gives total 2n; for n<2r-1 this latter bound suffices. Thus

    R_r(F)+R_r(F^c) <= n+min(n,6r-3).               (2)

For any fixed partition P of G with block orders m_i, complement internally in each block and leave cross edges unchanged. Combine blockwise labelings; external edges cannot invalidate zero constraints. Consequently

    R_r(G)+R_r(G^P) <= n+sum_i min(m_i,6r-3).       (3)

For 2K_{2r}, both cliques have all-one optimum 2r, since any zero requires r defenders of total weight 2r. Its complement K_{2r,2r} has optimum 3r: if both parts contain >=r defenders the weight is >=4r; if neither does, no zero is possible; if only one does, say the first with a>=r defenders and the second with b<r, the first part has weight >=2r+a and the second >=2b. Taking a=r,b=0 attains 3r. These regular examples give additive excess 3r for every r.

## 2. Exact asymptotic constant on regular graphs

Define B_r^reg as the supremum of R_r(F)+R_r(F^c)-|V(F)| over nonempty finite simple regular F. For every integer r>=128 we prove

    4r-20 sqrt(r)-2 <= B_r^reg
       <= 4r+4 ceil(4 sqrt(r log r))+5.             (4)

In particular lim_{r->infinity} B_r^reg/r=4. Both graphs in this definition are regular, and F^c is precisely F's degree-complement because F has just one degree class. Thus the same sharp asymptotic coefficient holds for the one-degree-class degree-complement problem.

### Lower bound by random regular two-lifts

Let n=2m be the largest even integer <=4r-20 sqrt(r); for r>=128 we have n>2r. Take m pairs of vertices and, independently for each unordered pair of pairs, join the two pairs by either of the two perfect matchings with probability 1/2. There are no edges inside each pair. The resulting graph F is (m-1)-regular; F^c is m-regular.

Fix disjoint S,T of sizes s,t=s+1, with s>=r. Since s+t<=n, s<n/2<=2r-10 sqrt(r). Write h for the number of within-pair S-T pairs; h<=s<=t. The expected number of S-T edges in F is (st-h)/2 and in F^c is (st+h)/2. In either color the random contributions from unordered pairs of pairs are independent variables in [0,2]. The inside-pair contribution is deterministic. If every vertex of T has >=r neighbors in S then the edge count is >=rt; the gap above its expectation is at least

    (r-s/2-1/2)t >= (5 sqrt(r)-1/2)t >= (9/2)r^(3/2).

Hoeffding's inequality, since the sum of squared range lengths is at most 4 binom(m,2), bounds the probability of this event in either color by

    exp(-gap^2/[m(m-1)]) <= exp(-81r/16),

using m<=2r. There are at most 3^n ordered disjoint pairs S,T. The union bound over both colors is at most

    2*3^n exp(-81r/16)
    <= 2 exp((4 log 3-81/16)r) < 1

for r>=128 (log 3<1.1). Therefore a two-lift exists with no witness in (1) in either color. Both minima equal n, giving excess n>=4r-20 sqrt(r)-2.

### Upper bound by sampling and a sparse packing

Let L=ceil(4 sqrt(r log r)), mu=r+L, eta=exp(-L^2/(2mu)). For r>=128, L<=r (r/16>=log r holds there and thereafter), so mu<=2r and eta<=r^(-4).

If a d-regular graph has d>=mu, select defenders independently with probability mu/d, then complete the labeling optimally as in (1). For each vertex the number of selected neighbors is binomial of mean mu. The multiplicative Chernoff lower-tail inequality gives probability <=eta of fewer than r selected neighbors. The expected weight, hence an upper bound on the minimum, is

    R_r(F) <= 2n mu/d + eta n.                      (5)

Let d_s=min(d,n-1-d) and d_D=max(d,n-1-d)>=(n-1)/2 be the sparse and dense degrees.

If n<=100r^3 and d_D<mu then n<2mu+1, so the all-one bound on the sum excess is already <2mu+1. If n<=100r^3 and d_D>=mu, bound only the dense side by (5) and the other by n. The excess is at most

    4mu n/(n-1)+eta n <= 4mu+4+100/r <= 4mu+5,

since n-1>=mu.

Now n>100r^3. If d_s<=4r, a greedy packing of r+1 vertices pairwise at sparse distance >=3 exists: the radius-two ball about any vertex has size at most 1+d_s^2, and n>(r+1)(1+16r^2). Any vertex outside the packing sees at most one sparse neighbor inside it, hence at least r dense neighbors. Use precisely this packing as defenders in the dense side, for cost 2r+2, and use all ones in the sparse side.

In the remaining case d_s>=4r+1, both sides satisfy (5). The sparse-side bound is at most n[4r/(4r+1)+eta], and the dense-side bound at most 4mu+4+eta n. Subtracting n gives

    4mu+4+n[2eta-1/(4r+1)] <= 4mu+4.

This proves (4). The argument also allows the improved block correction min(m_i,4r+4L+5) in (3) for every block whose internal graph is regular.

## 3. Explicit spectral certificates on an infinite subsequence

For a regular graph A of order n and degree d, suppose its adjacency operator on the orthogonal complement of the all-one vector has operator norm at most lambda. For disjoint S,T with t>s, the usual orthogonal decomposition and Cauchy-Schwarz give

    e_A(S,T)/t <= d s/n + lambda sqrt(s/t) < d/2+lambda

when d/2+lambda>0 and s>=1. Thus if r>=d/2+lambda, (1) implies R_r(A)=n. Its complement has degree n-1-d and nontrivial adjacency norm <=lambda+1.

Take m=2^j (j>=1), with the symmetric Sylvester Hadamard matrix H indexed by binary j-tuples, H_ij=(-1)^(i dot j). It satisfies HH^T=mI: for distinct rows their inner product is a nontrivial binary character sum and is zero. Construct the two-lift of K_m using a parallel matching for H_ij=+1 and crossed matching for H_ij=-1 when i!=j. The adjacency operator splits orthogonally into the pair-constant and pair-antisymmetric subspaces. On them it acts respectively as J-I and H-diag(H). The latter has norm <=sqrt(m)+1. Therefore the nontrivial norm of this (m-1)-regular graph is <=sqrt(m)+1 and that of its complement is <=sqrt(m)+2. At r=ceil(m/2+sqrt(m)+2) both colors have all-one optimum, so the explicit excess 2m is asymptotic to 4r. The random proof above fills the gaps between this explicit subsequence.

## 4. Scope and checking

The exact general coefficient is not settled: (2) and the regular lower bound imply a general limiting lower coefficient at least 4 and upper coefficient at most 6. The regular asymptotic coefficient, not exact finite-r B_r^reg, is proved here. The probabilistic proof uses standard Hoeffding and multiplicative Chernoff bounds. The companion executable checks (1) and (2)-(3) on finite graphs and partitions, the explicit clique obstruction, and exact Sylvester orthogonality and two-lift identities. Its finite results are error detectors, not a proof of (4). No novelty claim beyond the author-level result is made pending independent search and review.
