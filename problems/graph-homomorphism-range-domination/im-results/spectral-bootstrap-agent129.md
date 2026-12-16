# Spectral bootstrap: infinitely many fixed upper-tail thresholds for sufficiently large graphs

Agent 129, 2026-12-13. Author-level analytic reduction, independent review and external priority requested. Depends on the [spanning-tree-profile rank theorem](spanning-tree-profile-rank-agent129.md) and its central twisted-fiber dependency; the all-order strong conjecture is still open.

## Statements

For a finite connected bipartite graph G let N(G) be its pinned standard height-map count, H_j(G) its unpinned homomorphism count into the integer interval [0,j], and C_j(G) its pinned range<=j count. Let property M(j) mean

    H_j(G)/N(G) >= H_j(P_n)/2^(n-1)

for ALL connected bipartite graphs G of order n, including the singleton.

**Bootstrap theorem.** For any integer k>=1, M(k-1) implies M(2k). If k>=2 and M(k-1) holds, then:
1. There exists B_k such that the strong stochastic comparison at upper threshold r=2k+1 holds for every connected bipartite graph possessing a spanning tree with at least B_k+2 leaves.
2. There exists N_k such that this same individual upper-tail comparison holds for EVERY connected bipartite graph on n>=N_k vertices.

Both constants are effectively computable from finite-dimensional path matrices and the bounds below. M(j) alone is an integrated interval-count comparison, not the individual upper-tail conjecture.

Since M(0), M(1) are elementary and M(3) follows from the author-level all-graph threshold-four proof and the elementary lower thresholds, the recursion j -> 2j+2 gives M(j) for

    j = 2^a d - 2,   d in {2,3,5}, a>=0.

In particular the individual upper-tail comparisons at each fixed r=j+1, j even>=4 in this family, hold for every sufficiently large graph (order cutoff depends on r). Examples are r=5,7,9,11,15,19,23,31,39,47,63,... . This is an infinite set of fixed thresholds, not uniform in r and not the full conjecture. The prior manuscript gives the explicit r=5 cutoff 524288; the present theorem also supplies new asymptotic thresholds.

## 1. Half-square recursion for normalized interval counts

Let A,B be the colors of a connected graph with n>=2. For a standard pinned map f put X_A=(max_A f-min_A f)/2, and similarly X_B. The parity of f is fixed on each color. In an unpinned interval [0,2k], if A has odd labels 1,3,...,2k-1, all B labels automatically lie in [0,2k], because every B vertex has a neighbor in A. The number of translations of the given pinned map into that orientation is (k-X_A)_+, where (x)_+=max(x,0). The opposite orientation is analogous. Thus

    H_(2k)(G)/N(G) = E[(k-X_A)_+ + (k-X_B)_+].

Condition on the pinned parity pattern of half-heights on A. The half-square zero quotient Q is connected bipartite (parallel edges irrelevant), has K_A vertices, and its conditional pinned standard map is uniform, with range X_A. The conditional expectation of (k-X_A)_+ equals H_(k-1)(Q)/N(Q). Under M(k-1), this is at least

    Phi_k(K_A-1),   Phi_k(s)=H_(k-1)(P_(s+1))/2^s.

Phi_k is nonincreasing on integer s>=0, because it is E[(k-R_s)_+] for a simple random walk of s fair steps and the range does not decrease with an additional step.

By the spanning-tree-profile rank theorem, for ANY spanning tree T of G,

    H_(2k)(G)/N(G) >= E Phi_k(S_A) + E Phi_k(S_B),               (1)

where S_A is the sum of independent Bernoulli(1-2^(1-d_T(b))) over b in B, and S_B is analogous. Group independent fair bits into blocks of sizes m_b=d_T(b)-1; S_A has the law of the number of occupied blocks, hence is stochastically <=Binomial(|A|-1,1/2), the number of ones. The path has equality in the resulting binomial benchmark because its half-square quotient is always a path.

Let W be the k-vertex path adjacency matrix divided by 2, and write 1 for the all-ones vector of dimension k. Then Phi_k(s)=1^t W^s 1. Consequently the benchmark for a color of size m+1 is

    g_k(m)=E Phi_k(Binomial(m,1/2))=1^t [(I+W)/2]^m 1.

The symmetric matrix (I+W)/2 has eigenvalues in (0,1) (or 1/2 for k=1); the spectral coefficients (projections of 1 squared) are nonnegative. Thus g_k is a nonnegative linear combination of convex geometric sequences, and g_k(p-1)+g_k(q-1) is minimized, for fixed p+q=n, at balanced p,q. These are the path's colors. This proves M(2k). For n=1 equality is automatic.

M(0) is immediate (zero counts if n>=2, equality for singleton). M(1) follows from exactly two unpinned maps to a single edge and N(G)<=2^(n-1). M(3) follows by summing C_j/N for 0<=j<=3, using the previously proved elementary thresholds and all-graph C_3 theorem, since H_3=sum C_j. Thus the stated infinite family follows by iteration.

## 2. Spectral gain for spanning-tree branch profiles

Fix k>=2. Put x=cos(pi/(k+1)), the largest eigenvalue of W, so x in [1/2,1). Put eta=(1+x)/2 and

    f_m(y)=2^(-m)+(1-2^(-m))*y, m>=0,
    gamma=f_2(x)/eta^2=(1+3x)/(1+x)^2>1.

If b is the number of leaves of T minus 2, then b=sum_v max(d_T(v)-2,0). The ratio f_(m+1)(x)/f_m(x) is nondecreasing in m, since x>0 and the positive geometric term decreases. Therefore for m>=1, f_m(x)>=eta^m gamma^(m-1). (f_0=1.) For each color let P_A=prod_{v in B} f_(d_T(v)-1)(x), and P_B analogously. Since the sums of block sizes over both colors equal n-2, and the sums of (m-1)_+ equal b,

    P_A+P_B >= 2 eta^((n-2)/2) gamma^(b/2).                      (2)

The path benchmark has main-factor sum eta^(floor(n/2)-1)+eta^(ceil(n/2)-1), at most (sqrt(eta)+1/sqrt(eta))*eta^((n-2)/2).

Let v be a positive Perron eigenvector of W. From v/max(v)<=1<=v/min(v) and W^s entrywise nonnegative,

    c_- x^s <= Phi_k(s) <= c_+ x^s,

with c_-=(1^t v)/max(v)>0 and c_+=(1^t v)/min(v). By (1)-(2), the ratio of normalized H_(2k)(G) to the normalized path count is at least

    [2 c_-/(c_+*(sqrt(eta)+1/sqrt(eta)))] * gamma^(b/2).          (3)

For any j>=0, H_j=sum_{i=0}^j C_i<= (j+1)C_j. Thus when (3) is at least 2k+1, C_(2k)(G)/N(G)>=H_(2k)(P_n)/N(P_n)>=C_(2k)(P_n)/N(P_n). Choose a finite B_k>=1 ensuring this. This proves the large-leaf claim.

## 3. Uniform strict gain when the maximum leaf count is bounded

Suppose G is neither a path nor cycle, and choose a maximum-leaf spanning tree T. Then b>=1 (extend a star at any vertex of graph degree >=3). The large-leaf result handles b>=B_k; restrict to 1<=b<B_k.

Let the eigenvalues of W be x=x_1>x_2>=...>=x_k=-x and let c_i=(1^t v_i)^2 for an orthonormal eigenbasis; c_1>0, sum c_i=k. By independence of blocks,

    E Phi_k(S_A) = sum_i c_i prod_{v in B} f_(d_T(v)-1)(x_i).

For m>=0 and |x_i|<=x, |f_m(x_i)|<=f_m(x). For m=1, f_1(x_i)>0 and for i>=2 the ratio to f_1(x) is at most theta=(1+x_2)/(1+x)<1. Therefore if the opposite color contains at least D degree-two vertices,

    E Phi_k(S_A) >= (c_1-k theta^D) P_A.

Use the same bound on B. In any T with b leaves minus 2, there are at most b branches and b+2 leaves. The color sizes p,q differ by at most b+1: in color A, sum degrees = n-1 = 2p - (#leaves in A) + (sum branch excess in A), so p-q=(#leaves in A)-(branch excess in A)-1. Consequently each color contains at least (n-5b-5)/2 degree-two vertices. For b<B_k this lower bound tends uniformly to infinity as n increases. For the balanced path benchmark, the upper spectral estimate is

    g_k(m) <= (c_1+k theta^m) eta^m.

Combining with (1)-(2), the liminf (as n->infinity, uniformly over b in this bounded range and all such graphs) of the ratio of normalized H_(2k)(G) to normalized H_(2k)(P_n) is at least

    R_k = 2 sqrt(gamma)/(sqrt(eta)+1/sqrt(eta)) > 1.

For strictness, gamma-1=x(1-x)/(1+x)^2, whereas (eta+2+eta^-1)/4-1=(1-x)^2/[8(1+x)]. The former is larger because 8x>1-x^2 for x>=1/2. Squaring proves R_k>1. Hence for sufficiently large n there is a uniform delta_k>0 with H_(2k)(G)/N(G)>=(1+delta_k)*H_(2k)(P_n)/N(P_n).

## 4. The preceding interval count is exponentially smaller

For the bounded maximum-leaf case, the earlier tree exchange and central-twist argument gives t=|E|-n+1 <= (3b+2)(b+2) and N(G)>=2^(n-1)*n^(-t). This depends only on b, not the lengths of subdivided paths.

Let A_o be the adjacency matrix of the 2k-vertex path, with spectral norm lambda_o=2cos(pi/(2k+1)), and lambda_e=2cos(pi/(2k+2)) for the (2k+1)-vertex path. We have lambda_o<lambda_e and eta=(lambda_e/2)^2.

For any tree T of n>=2 vertices and l leaves,

    H_(2k-1)(T) <= (2k)^(l/2) lambda_o^(n-1).                  (4)

Proof: root T at a leaf. A rooted subtree's vector of root-pinned target counts is the componentwise product of A_o times its children's vectors. For nonnegative vectors, the Euclidean norm of their componentwise product is at most the product of their norms (expand the product of sums of squares). Each multiplication by A_o costs at most lambda_o in norm. Each of the l-1 rooted terminal vertices contributes the norm sqrt(2k) of 1. Taking the final sum costs another sqrt(2k), proving (4).

Because adding constraints cannot increase the unnormalized H count, H_(2k-1)(G)<=H_(2k-1)(T). Divide (4) by N(G), use the cycle-rank bound and the path benchmark lower bound 2 c_1 eta^((n-2)/2), to find that the ratio of H_(2k-1)(G)/N(G) to H_(2k)(P_n)/N(P_n) tends uniformly to zero as n->infinity for b<B_k. Indeed it is bounded by a constant depending on k,B_k times a fixed polynomial in n times (lambda_o/lambda_e)^(n-1). Eventually it is <=delta_k. Therefore

    C_(2k)(G)/N(G) = [H_(2k)(G)-H_(2k-1)(G)]/N(G)
                  >= H_(2k)(P_n)/N(P_n)
                  >= C_(2k)(P_n)/N(P_n).

This finishes nonpath noncycle graphs at sufficiently large order.

## 5. Cycle exception and effective bounds

For C_(2m), N=binom(2m,m)<=2^(2m)/sqrt(m+1), as proved by the consecutive-ratio induction in the earlier manuscript. H_(2k)(C_(2m)) is the trace of the (2k+1)-vertex target adjacency matrix to power 2m. All eigenvalue terms are nonnegative; the two extreme eigenvalues alone give at least 2 lambda_e^(2m). The path H_(2k)(P_n) is at most (2k+1)lambda_e^(n-1) by the operator norm. Thus the ratio of normalized H counts is at least

    2 sqrt(m+1)*(lambda_e/2)/(2k+1),

which exceeds 2k+1 for all sufficiently large m. Then C_(2k)>=H_(2k)/(2k+1) gives the desired comparison. Paths give equality and the singleton is immediate.

All constants are effective: choose B_k by (3), make the explicit theta^D and theta^m errors smaller than a fixed fraction of R_k-1, and bound the polynomial times exponential from (4) below that same gain by a finite monotonicity check (as in the earlier explicit r=5 proof). The cycle threshold is explicit as well. This is not a claim that the resulting finite residual cases are practical to enumerate. No all-order or uniform-in-threshold conclusion follows. No solved-original count change.
