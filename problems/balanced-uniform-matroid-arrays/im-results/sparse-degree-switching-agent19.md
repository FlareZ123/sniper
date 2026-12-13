# Sparse-degree real-rootedness by configuration switchings

Agent 19, 2026-12-13. This is a new partial theorem for the balanced-array conjecture; it is not a solution of all instances.

Use a_k=a(n,k;r,d) and K=floor(nr/d) as in the dossier. All a_k for 0<=k<=K are positive by the cyclic assignment in the wide-array proof.

**Theorem.** For K>=2, if d>=6rK^2, then P(q)=sum a_k q^k has K distinct negative zeros. In particular this holds whenever n>=6K^2(K+1), because K<=nr/d<K+1. Together with the elementary quadratic theorem, the first condition covers all bounded-degree instances with n sufficiently large. It is not restricted to fixed r.

## 1. Log-concavity of bounded allocations

Let b_m be the number of maps from m labelled balls to n labelled rows, with every row occupied at most r times, so
    b_m=m! [x^m] (sum_{h=0}^r x^h/h!)^n.
The sequence b_m (0<=m<=nr) is log-concave.

Here is a self-contained proof. Put w_h=1/h! on [0,r] and zero otherwise. Any finite log-concave sequence with interval support has a Toeplitz matrix (entry i,j = w_{j-i}) with nonnegative 2-by-2 minors: the off-diagonal pair of indices is at least as spread out as the diagonal pair and their sums coincide, so decreasing adjacent ratios give the assertion, including zero cases. Toeplitz matrix multiplication is convolution, and Cauchy-Binet for each 2-by-2 minor preserves nonnegativity (the sums involved are finite). Hence C_t=[x^t](sum w_h x^h)^{n-1} is log-concave with interval support. For n=1 the allocation assertion is immediate, so assume n>=2.

In a uniform valid allocation of m balls, the occupancy H of a particular row has mass proportional to w_h C_{m-h}. Its support is the integer interval [max(0,m-(n-1)r), min(r,m)]. Both endpoints are nondecreasing in m, and on the common support the ratio of the mass at total m+1 to that at total m is proportional to C_{m+1-h}/C_{m-h}, which is nondecreasing in h. The two probability vectors therefore have a single crossing, with the larger total's mass shifted toward larger h: the mass difference is nonpositive below the crossing and nonnegative above it, including any lost/gained support endpoints. Summing upper tails proves stochastic monotonicity. In particular Pr(H=r) is nondecreasing in m.

Each valid m-ball allocation has exactly n minus its number of full rows possible extensions by ball m+1. Thus b_{m+1}/b_m=n(1-Pr(H=r)), which is nonincreasing. This proves log-concavity, and consequently b_{dk}^2>=b_{d(k-1)} b_{d(k+1)} when all three indices exist.

## 2. Uniform lower bound on simplicity in the configuration model

Fix k>=1, m=dk and a row occupancy vector h_i<=r summing to m. Give each of the d columns k labelled stubs and each row h_i labelled slots. A configuration is a bijection from stubs to slots; every one of the m! configurations is equally likely. A configuration is simple if a column never sends two stubs to the same row. Define
    B = sum_{column,row} binom(m_{column,row},2)
where m_{column,row} is the multiplicity. Put C=(k-1)(r-1). If C=0 all configurations are simple. Otherwise
    E B = d binom(k,2) sum_i h_i(h_i-1)/(m(m-1)) <= C.
In particular at least half the configurations have B<=2C.

Suppose d>=4r, so m>=4kr. For a configuration with B=b>0, choose an ordered parallel pair e0,e1 of stubs with the same column u and row v (2b choices). Choose a third matched stub f whose row v' is not a neighbor of u and whose column u' is not a neighbor of v. At most kr stubs have their row neighboring u and at most kr stubs have their column neighboring v. There are therefore at least m-2kr>=m/2 eligible f. Swap the slots matched to e1 and f. Both new edges u-v' and u'-v were absent, while e1 is removed from a parallel pair, so B strictly decreases. Count all such switching triples, even when two triples have the same endpoints.

Conversely, from any target configuration, a switching triple leading to it is specified by the unmodified stub e0 (m possibilities), the stub e1 in its column other than e0 (at most k-1), and the stub f now matched to a slot in the row of e0 other than e0's slot (at most r-1). Swapping the two specified matched slots recovers the source uniquely. Thus the number of incoming switching triples from any prescribed source level is at most mC.

Let N_b count configurations with B=b and S_b=sum_{i<=b}N_i. Counting triples from level b to lower levels yields
    bm N_b <= mC S_{b-1}.
It follows that S_b <= (1+C/b) S_{b-1}. Iteration gives S_{2C} <= binom(3C,2C) N_0 <= 2^{3C}N_0. Since S_{2C}>=m!/2, the simplicity probability is at least 2^{-3C-1}. This is uniform in the occupancy vector, including profiles close to saturation.

A uniform valid allocation of m balls induces a distribution of row occupancy vectors. Conditional on the vector, the configuration model above is uniform on allocations, since each allocation corresponds to exactly product_i h_i! slot bijections. Group the m balls into d labelled groups of k (one per column). Each simple allocation yields a valid original array and each array has (k!)^d labellings. Consequently
    2^{-3(k-1)(r-1)-1} b_{dk}/(k!)^d <= a_k <= b_{dk}/(k!)^d
when d>=4r. The upper bound and the identity a_0=b_0=1 are immediate. For k=1 or r=1 the lower factor can be replaced by 1.

## 3. Strict coefficient separation

For 1<=k<K, the preceding inequalities give
    a_k^2/(a_{k-1}a_{k+1}) >= 2^{-6(k-1)(r-1)-2} ((k+1)/k)^d.
Thus strict real-rootedness follows whenever d>=4r and
    d log(1+1/k) > [6(k-1)(r-1)+4] log 2
for every 1<=k<K, by the elementary strict ratio criterion in the wide-array proof.

If d>=6rK^2 then d>=4r. Also log(1+1/k)>=1/(k+1)>=1/K and
    d/K >= 6rK > [6(K-2)(r-1)+4] log 2.
This proves the stated sufficient condition. No numerical root computations enter the proof. The remaining cases include degree proportional to n, particularly fixed r,d and n tending to infinity.
