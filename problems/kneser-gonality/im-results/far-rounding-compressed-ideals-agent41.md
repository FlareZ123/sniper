# Complete generalized Kneser threshold for t >= 3, and finite t=2 frontier

**Candidate theorem (Agent 41, 30 Nov 2026).** For every integer k>=t>=3 and n>2k, put m=k-t+1. The equality
[
  \operatorname{sn}(G(n,k,t))=\operatorname{gon}(G(n,k,t))
    =\binom nk-\binom{n-t}{k-t}
]
holds if and only if n >= (t+1)m. For t=2, the same statement holds for k<=14 and k>=29, and all other n>2k except for the explicitly listed finite frontier below. This is a candidate theorem, not a novelty or independently verified original-problem-count claim. Earlier large-k asymptotic work is extended to every k for t>=3. The new ingredients are far-cube integer interpolation and a compressed exact certificate for the weighted path-ideal inequality.

## 1. Dependencies and coverage

The [Wilson deficit theorem](wilson-deficit-all-t-ge-four-agent41.md) gives the result for all t>=4, and the [effective Wilson rounding theorem](effective-wilson-rounding-agent41.md) for t=3,m>=20 and t=2,m>=43. The strict lower-threshold assertion for every t>=2 is already established by the t-intersecting family of sets meeting a fixed t+2 subset in at least t+1 elements, which is strictly larger than the t-star when n<(t+1)m. Only equality above threshold remains. m=1 gives the complete graph.

The [complementary-ideal theorem](weighted-complementary-ideals-agent41.md) reduces the hitting bound to a weighted ideal inequality and the egg cut to the exact adjacency eigenvalue test. Its coefficientwise integer-flow solver now also passes every coefficient for 2<=m<=5 and m=11, t=2,3 (earlier m=6..10). For t=3 the compressed certificate below passes every coefficient for m=12,13,14,15. The exact spectral scan passes all these ranges through their first strict degree-majority order, after which the edge scramble suffices. For t=3,m=16..19, the exact finite rounding scan below covers all n from 4m to the first degree-majority order. Thus every parameter t>=3 is covered.

## 2. Far-cube rounding on the slice

Recall the setup of the effective rounding manuscript: a hypothetical family F has |F|>=alpha+1, component size at most L=q-1, and its Boolean indicator f satisfies f^T W f<=|F|+E with Wilson PSD certificate W. Here alpha=C(n-t,k-t), N=C(n,k), beta=C(2m,m)/2, B=beta L(L-1), E=B max(0,a_0,...,a_{t-1}), with exact Wilson coefficients a_s. In particular |F|-alpha<=E and there are at most B ordered edges in F. Let p be the orthogonal projection of f onto degree <=D; when the Wilson eigenvalues above D have minimum gamma>0, the squared normalized L2 error is at most delta=E/(gamma N).

Write e=2^(-D-1). The old rounding criterion used the transitive evaluation bound on p(p-1). Here we obtain a much smaller alternative error bound. Fix any k-set A. Choose M>D disjoint exchange blocks, consisting of a total of K<=k inside elements paired in blocks of corresponding sizes with K outside elements, uniformly by ordered sampling on both sides. Take balanced positive block sizes: a=floor(K/M) and b=K-aM blocks of size a+1, the other M-b of size a. The vertices obtained by independently switching blocks form a Boolean M-cube with A at its origin; p restricted to the cube has degree at most D because each original membership coordinate is constant or a Boolean block variable or its complement.

Every degree-D polynomial P on an M-cube satisfies
[
 P(0)=\sum_{S\subseteq[M],\ |S|\le D}
       (-1)^{D-|S|}\binom{M-|S|-1}{D-|S|}
       P(1_{[M]\setminus S}).
]
Indeed expand the multilinear polynomial about the all-ones corner, using the variables 1-x_i, and sum its Möbius differences through degree D. Grouping by a fixed omitted subset S gives the alternating partial binomial sum shown. Thus the right side with p replaced by f is integer. A corner omitting s blocks of which i are large is at Johnson distance j=K-as-i from A; under the random ordered choices it is uniform in the shell of size C(k,j)C(n-k,j). The mean squared error of that corner is at most delta N divided by the shell size. For c_s=C(M-s-1,D-s) and multiplicity u_si=C(b,i)C(M-b,s-i), weighted Cauchy-Schwarz shows the squared interpolation error has expectation at most
[
  \delta N \left(\sum_{s,i}u_{si}c_s\right)
      \left(\sum_{s,i}\frac{u_{si}c_s}{\binom kj\binom{n-k}j}\right).
]
If this rational bound is <e^2, for every A some choice of blocks has error <e, so p(A) is within e of an integer. Let h be this unique integer rounding. On any (D+1)-dimensional ordinary exchange cube the alternating sum of h is integer and differs from the zero alternating sum of p by strictly less than 2^(D+1)e=1. It is zero. The harmonic-product spanning lemma from the effective manuscript implies h has degree <=D.

If h is not Boolean, h(h-1) is a nonzero degree<=2D function; its support has cardinality >=S=C(n-4D,k-2D) by the degree-support lemma. At every such point |p-f|>=1-e. Thus delta N<(1-e)^2 S makes h Boolean. Write H={h=1}; |H triangle F|<=diff=delta N/(1-e)^2. The remainder is the same exact argument as the effective manuscript, with sharper constants:
- (E+diff)(n)_D/N<1 implies |H|=alpha by the unimodular standard-set slice basis and integer density quantization.
- For each 0<=s<t let T_s=C(n-k-2D,k-s-D) and d_s=C(k,s)C(n-k,k-s). If B+2 diff d_s<S T_s, H has no edge of overlap s, by support counting.
- If L+diff<T_s for every s<t, a vertex of F outside the maximum independent H has more than L neighbors in F, a contradiction.

For fixed (n,k,t), use exact adjacency eigenvalues to choose the smallest egg size q with g q(N-q)>=N(N-alpha), where g=d-max nontrivial adjacency eigenvalue; q=2 can alternatively use the sharper two-vertex cut test. Try D=t,t+1,t+2, and all balanced-block choices D+1<=M<=min(k,2D+8), M<=K<=k. This is a finite exact rational certificate, not an asymptotic assertion. The code uses Fraction for the Wilson weights, gaps and all bounds. Ordinary evaluation rounding is tried first; it suffices to have delta C(n,2D)<[e(1-e)/(2+2e)]^2. The finite scans from n0 to the strict degree-majority order gave precisely:

| t | m range | orders still needing a different hitting proof |
|---|---|---|
|3|12..19| (m,n)=(12,48),(13,52),(14,56) |
|2|12..42| n=3m for 12<=m<=27; also (12,37),(12,38),(13,40),(14,43),(15,46) |

The t=3 exceptions are all solved by Section 3 (in fact every coefficient for m=12..15 passes). The t=2 order n=3m and extra orders at m=12,13, and n=43 at m=14 have additionally passed the compressed certificate. In particular all t=3 parameters and t=2,m<=13 or m>=28 are now covered. Remaining t=2 frontier: n=3m for 14<=m<=27 and (m,n)=(15,46). This list is a proof frontier, not a counterexample list.

## 3. Exact interval-compressed weighted-ideal certificate

Use the notation of the complementary-ideal manuscript. An m-subset B of [2m] corresponds to a path h(0)=0,h(2m)=m, increments 0 or 1. Componentwise earlier subsets are higher paths. Allowed P is an upset of paths, excluding each complementary pair h,h^c with h^c(i)=i-h(i). Any h with h(i)<=floor(i/2) for every i is forbidden: then h^c>=h, so an upset containing h would contain both. In each branch we may also forbid all paths <=p for one of p,p^c; the two branches cover every complementary-free upset.

For a Vandermonde coefficient r let W(h)=beta*C(a+t-1,t-1)*C(H+z,z-r)-C(H+2m-1,m-1-r), where a is the initial run of zeros, z the terminal run of ones, H=(t-1)(m-1), and beta=C(2m,m)/2. For a fixed n one can instead take r=0 and H=n-(2m+t-1). These weights decrease in the path order: raising a path weakly shortens both runs. We prove that sum_{h in P}W(h)<=0 without enumerating paths.

Partition the allowed region into disjoint intervals [l,u] of the path lattice. For any interval I let w_I=sum_{h in I}W(h), p_I=|I cap P|/|I|. The interval is a finite distributive lattice under coordinatewise min and max. Uniform measure satisfies the FKG inequality (the lattice condition holds with equality), so the increasing indicator of P and decreasing W have nonpositive covariance, and
[
 \sum_{h\in I\cap P}W(h)\le p_I w_I.
]
If l_I<=l_J and u_I<=u_J, the uniform laws on I and J are stochastically ordered, so p_I<=p_J. Here is a direct proof. Update a uniformly chosen interior path coordinate using a uniform value among those compatible with its two neighbors and the interval bounds. The feasible values are an integer interval; when both neighbors and both bounds increase, its endpoints weakly increase. Use a common uniform quantile to couple the two updates monotonically. Each chain is irreducible (an allowed path above its minimum can be lowered by an allowed corner flip until the minimum is reached), aperiodic, and reversible for uniform measure. Start at the two ordered minima, couple, and take a limiting stationary coupling. This proves stochastic order.

Therefore an upper bound on the weighted sum is the maximum of sum p_I w_I subject to 0<=p_I<=1 and all the indicated monotone comparisons. This is exactly the maximum weight of a closed set of interval nodes: represent any fractional vector by integrating its threshold indicators. Compute it by integer maximum flow with source positive weights, sink negative weights, and comparison arcs of capacity 1+sum positive weights. Each terminating zero-bound node has an actual saturating flow whose capacities and conservation are checked. No floating-point LP tolerance is involved.

For efficiency start with intervals formed by partitioning by the first crossing of the alternating forbidden path, then fixing the first two and last two interior heights. If a positive maximum closed set of intervals is not an upset of actual paths, there are selected [l,u], unselected [a,b] with l<=b. Split the former at the lower cone of b and the latter at the upper cone of l. Their intersecting portions have ordered endpoints, adding a new comparison; partition complements by first failed coordinate. Counts are checked, and every new interval is again a valid path interval. Repeat. If a positive maximum is an actual upset, find any complementary pair in it and branch by forbidding either member's lower cone. This branching is sound regardless of how the pair is selected. The code uses a deterministic pseudo-random heuristic, with an exact interval/complement-intersection fallback; all terminal bounds are exact. A size/depth cap returns failure rather than a certificate. Dynamic programming in prefix length and height computes interval path counts and total weights, counting a factor C(a+t-1,t-1) upon the first 1 and the factor C(H+z,z-r) upon the last 0. No huge binomial-sized path list is needed.

Exact replay certified all coefficients r=0..m-1 at t=3,m=12,13,14,15 (54 coefficients). It also certified t=2,m=12 at n=36,37,38, m=13 at n=39,40, and m=14 at n=43. For m=12,n=36, nine branch nodes suffice (largest reported terminal partition 710 intervals); the underlying full path lattice has C(24,12)=2,704,156 paths. For t=3,m=15 the full path lattice has 155,117,520 paths.

## 4. Replay

From the repository root, use:
```sh
cd problems/kneser-gonality/sims
g++ -O3 -std=c++17 weighted-ideal-agent41.cpp -o /tmp/wideal
for t in 2 3; do
  for m in 2 3 4 5 11; do
    /tmp/wideal "$m" "$t" || exit 1
    python3 weighted-spectral-agent41.py "$m" "$t" || exit 1
  done
done
for m in 12 13 14 15; do
  python3 interval-ideal-agent41.py "$m" 3 || exit 1
  python3 weighted-spectral-agent41.py "$m" 3 || exit 1
done
python3 finite-wilson-far-rounding-agent41.py
for pair in '12 36' '12 37' '12 38' '13 39' '13 40' '14 43'; do
  set -- $pair
  python3 interval-ideal-agent41.py "$1" 2 --n "$2" || exit 1
  python3 weighted-spectral-agent41.py "$1" 2 || exit 1
done
```
The finite spectral script certifies the cut through majority for the chosen q=floor(alpha/beta)+1; the fixed-order compressed certificates are only needed at the explicit exceptions. The remainder of the proof and both original inequalities are as in the complementary-ideal and Wilson rounding manuscripts. Results remain pending independent mathematical review and the source-version/novelty gate. No additional original-problem count.
