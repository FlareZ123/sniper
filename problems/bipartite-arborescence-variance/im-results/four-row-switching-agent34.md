# A switching expansion: variance O(k^(-7/2)) and first-order mean

Agent34, 2026-12-03. Strengthens [elementary uniform bound](uniform-variance-agent34.md). All constants below are absolute or depend only on a fixed number of specified rows. No asymptotic enumeration of contingency tables is assumed.

## Theorem

With the notation of the earlier proof, for even n,m, k=min(n,m), uniformly as k grows,
```
Var(F) = O(k^(-7/2)),
E F = e [1 - 1/(2n) - 1/(2m) + O(k^(-2))].
```
The determinant F is exactly twice the arborescence count divided by its minimum. The same variance order holds for F/2. These bounds are not claimed sharp. We may transpose B to assume n>=m; write M=m.

## 1. Exact margin-transfer identity

For N even let W(c) count N by M binary tables having all row sums M/2 and column totals c=(c_1,...,c_M). Fix r=2 or 4 and require each c_j within r/2 of N/2, with sum NM/2. The following comparisons hold for all sufficiently large N,M with N>=M/2.

Consider a pair of totals a>=b and the more unequal pair a+1,b-1, all within the allowed interval. Put d=a-b. Given the other columns, let q rows require exactly one 1 in the chosen pair; the rows requiring two are fixed. The number of ways to complete the chosen pair is binom(q,(q+d)/2) in the smoother table and binom(q,(q+d)/2+1) in the more unequal table. Any pattern with no smoother completion also has no more unequal completion. Thus, for the uniform smoother table,
```
W(more unequal)/W(smoother) = E[(q-d)/(q+d+2)]
                            = 1-(2d+2) E[1/(q+d+2)].       (1)
```
Here q is the number of differing entries in those columns. This argument also proves the ordinary smoothing inequality for arbitrary column totals, and its transpose for row totals with arbitrary fixed column totals.

For given column sizes a,b, the overlap t of their 1-sets is stochastically no larger than the overlap t0 of independent uniform subsets of those sizes. Indeed, for prescribed two-column patterns, the number of completions depends only on t by row permutation symmetry. Increasing t by one replaces two singleton rows by a double-one and a double-zero row. The remaining required row sums change from (M/2-1,M/2-1) to (M/2-2,M/2), so ordinary smoothing proves that the completion-count weight is nonincreasing in t. A nonincreasing nonnegative tilt of a probability law makes it stochastically smaller (multiply the two oppositely monotone functions and use the elementary covariance inequality with independent copies). Thus q=a+b-2t stochastically dominates q0=a+b-2t0.

Write H=a-t0, hypergeometric with population N, K=N-b good positions, sample size a. The binomial identity
```
binom(K,h)/(h+1) = binom(K+1,h+1)/(K+1)
```
and Vandermonde give E[1/(H+1)] <= (N+1)/[(K+1)(a+1)] (extending the sum to all admissible terms only increases it). Since q0+d+2=2(H+1) and a,b lie within r/2 of N/2, this is O_r(1/N). Hence (1) lies between 1-C_r/N and 1. The central column vector is feasible by a checkerboard. Reversing any sequence of smoothing transfers to the center proves W(c)>0 for every allowed c when N is sufficiently large, and
```
|log W(c')-log W(c)| <= C_r/N                         (2)
```
for every one-unit transfer between two coordinates staying in the interval. Any transfer is either a smoothing, an extremizing transfer, or a permutation of the two totals.

## 2. Refined margin-transfer identity for abundant column types

Suppose in the smoother table each possible total in [N/2-r/2,N/2+r/2] occurs at least gamma M times, for fixed gamma>0. Encode the table by signs X. For the chosen pair let S_ij be its column dot product. Since overlap is dominated by independent subsets,
```
E S_ij <= (2a-N)(2b-N)/N <= r^2/N.
```
Every row of X sums to zero, so sum_{j!=i} S_ij=-N deterministically. All columns of a given total have the same expected correlation with fixed column i (excluding i). The abundance assumption and the preceding universal upper bound therefore imply E S_ij >= -C_(r,gamma)(N/M+1/N) for every pair. In particular E(q-q0) in a monotone quantile coupling lies in [0,C_(r,gamma)(N/M+1/N)], because q=(N-S_ij)/2. As 0<=q-q0<=N in that coupling,
```
E(q-q0)^2 <= C_(r,gamma)(N^2/M+1).
```
The independent hypergeometric q0 has mean N/2+O_r(1/N), variance O(N), and probability of falling below N/4 at most exp(-c_r N). For the last bound, expose a uniform permutation generating one of the subsets: transposing two positions changes overlap by at most one, so the permutation exposure martingale has bounded increments and Azuma-Hoeffding applies. These same facts imply
```
|E(q-N/2)| <= C_(r,gamma)(N/M+1),
E(q-N/2)^2 <= C_(r,gamma)(N+N^2/M),
Pr(q<N/4) <= exp(-c_r N).
```
For x=q+d+2, use the exact identity
```
1/x = 2/N - 4(x-N/2)/N^2 + 4(x-N/2)^2/(N^2 x).
```
On q>=N/4 the last term is bounded by C(x-N/2)^2/N^3; its expectation on the complement is exponentially small, as x>=2. Thus
```
E[1/(q+d+2)] = 2/N + O_(r,gamma)(N^(-2)+(NM)^(-1)).
```
Taking logarithms in (1), we obtain
```
log W(more unequal)-log W(smoother)
    = -4(d+1)/N + O_(r,gamma)(N^(-2)+(NM)^(-1)).       (3)
```
The change in sum_j(c_j-N/2)^2 is exactly 2(d+1). Consequently the function
```
L(c)=log W(c)+(2/N) sum_j(c_j-N/2)^2
```
changes by at most C_(r,gamma)(N^(-2)+(NM)^(-1)) per allowed transfer whose endpoint smoother vector has all types abundant.

## 3. Second-order law of a fixed number of rows

Let P0 be the law of r independent uniform balanced sign rows of length M. Let P be their joint marginal in a uniform n by M fully balanced sign matrix, where r=2 or 4, N=n-r even. For the r-row pattern, write s_j for its column count of +1 and c_j=N/2+r/2-s_j. Then the density dP/dP0 is W(c)/E0 W(c). Define the row dot products S_ab and T=sum_{a<b} S_ab. We prove
```
dP/dP0 = 1 - T/N + (T^2-E0 T^2)/(2 N^2) + R,
||R||_(L^2(P0)) = O_r(M^(-3/2)),                      (4)
```
uniformly n>=M as M grows. Also the density is uniformly bounded above by a constant depending only on r.

Here are the histogram details ensuring the error in (4). Put H_l=#columns with s_j=l, l=0,...,r, and p_l=binom(r,l)/2^r. Then E0 H_l=M p_l. Generate each row by an independent uniform permutation of a fixed balanced sign vector. Expose its positions successively. Changing the next revealed permutation symbol can be coupled to a swap of two symbols of the remaining permutation, changing H_l by at most 2. Hence the conditional expectation martingale has increments of magnitude <=2, and rM steps give E0(H_l-M p_l)^2=O_r(M) and Pr(|H_l-M p_l|>delta M)<=2 exp(-c_(r,delta) M) for each fixed delta>0. This proof works with distinct permutation labels even when signs repeat.

Choose one reference pattern whose squared histogram deviations sum to O_r(M), which exists by the preceding expectation. Let c* be its residual vector. Both W and L are invariant under column permutations. Align c and c* by matching as many equal totals as possible. They can then be joined by at most D=(r/4)sum_l |H_l-H_l*| one-unit transfers, since the unmatched number is half that sum, each mismatched coordinate differs by at most r, and each transfer decreases the L1 distance by 2. Choose a sufficiently small fixed delta depending only on r and p_min=min p_l. On the good event that all |H_l-M p_l|<=delta M, the starting and reference histogram counts are >=p_min M/2, and the number of transfers is <=p_min M/8 for large M. Along the path each step loses at most two entries from any one histogram class, so all intermediate histograms have every class count >=p_min M/4. Use (3) along this path. Since E0 D^2=O_r(M), while the complement of the good event has exponentially small probability, we get
```
||L(c)-L(c*)||_2
    <= C_r [sqrt(M)/N^2 + 1/(N sqrt(M)) + exp(-c_r M)].
```
For the exceptional event use (2) along a path of O_r(M) transfers, and the direct bound O_r(M) on the difference of the squared-deviation sums. This bounds |L(c)-L(c*)|=O_r(M/N)=O_r(1) globally. The same global bound in (2) proves uniform density comparability.

Now sum_j(c_j-N/2)^2 = rM/4 + T/2. Accordingly W(c)=K exp(-T/N+E(c)), with K a constant independent of the pattern and E(c)=L(c)-L(c*). The exponents are uniformly bounded, so replacing E(c) by 0 incurs the preceding L2 error up to a constant. For independent balanced rows, E0 T=0, and E0|T|^p=O_(r,p)(M^(p/2)) for each fixed positive integer p: condition on one row for each dot product, use the same permutation bounded-increment argument for the other balanced row, and sum the fixed number of terms. Taylor expansion through degree two has L2 remainder O_r(M^(3/2)/N^3), using the sixth moment. Dividing by the expectation of the expansion centers T^2; the additional products of the normalizing correction O(M/N^2) with T/N have L2 size O(M^(3/2)/N^3). All errors are O_r(M^(-3/2)) for N=n-r>=M/2 and n>=M. This proves (4).

## 4. Cancellation for disjoint squared overlaps

Set g_ab=S_ab^2/M and mu=E0 g_ab=M/(M-1). Indeed the covariance matrix of one uniform balanced row is M/(M-1) times the orthogonal projection onto the zero-sum subspace, and the conditioned first row has squared norm M. Let z_ab=g_ab-mu. All their fixed moments under P0 are uniformly bounded by the permutation bound just used. Under P0 any two different squared overlaps are independent, even when sharing one row (condition on that common row; the overlap distribution does not depend on the conditioned balanced row). Every z and every product of z's is invariant under reversing the sign of any individual row. Therefore its expectation against T vanishes, by row sign symmetry. Equation (4) gives E_P z_ab=O(1/M), and covariance O(1/M) for distinct overlapping row pairs, using Cauchy-Schwarz, E0 T^4=O_r(M^2), and uniform fixed moments.

For disjoint pairs 12,34, the quadratic term also cancels:
```
E0[z_12 z_34 T^2]=0.
```
Every cross term S_ab S_cd with different unordered pairs changes sign under some individual row sign flip. For a square S_ab^2, if ab is one of 12 or 34, the other centered factor is independent with mean zero. Otherwise ab is a cross edge between the pairs. Condition on rows a,b: the remaining two rows are independent, and each centered factor has conditional mean zero. Thus every summand vanishes. Also E0[z_12 z_34]=0. Consequently (4) and Cauchy-Schwarz show E_P[z_12 z_34]=O(M^(-3/2)); subtracting the product of means changes it by O(M^(-2)). The covariance of any two disjoint squared overlaps is O(M^(-3/2)).

Let Z be the average of g_ab over all n choose 2 unordered row pairs. Each pair has O(n) distinct overlapping pairs and O(n^2) disjoint pairs. Individual variances are O(1) by the density bound. Thus
```
Var(Z) = O(n^(-2) + 1/(nM) + M^(-3/2)).
```
Writing C=B^tB/(nM), Q=tr(C^2), we have exactly
```
Q=1/n+(n-1)/(nM) Z.
Var(Q)=O(M^(-7/2)).
E Q=1/n+1/M+O(M^(-2)).
```
In particular E Q^2=O(M^(-2)).

## 5. Determinant variance and mean

The eigenvalues of C are nonnegative and sum to 1. Write log F=1-Q/2+U, where 0<=U<=tr(C^3)/3 <=||C|| Q/3 by the scalar logarithm Taylor bound. The [first proof](uniform-variance-agent34.md), with u=A, gives ||C||=O(log M/M) outside an event of probability <=2 exp(-A), A>=(n+M)log 9. On that exceptional event U<=1/3. Hence E U^2=O(log^2 M/M^4), and
```
Var(log F) <= (1/2) Var(Q)+2 E U^2=O(M^(-7/2)).
```
Exponentiation is e-Lipschitz on the range log F<=1; applying the independent-copy variance identity gives Var(F)<=e^2 Var(log F).

For the mean with a smaller remainder, tr(C^3)=(nM)^(-3) sum_{i,j,l} S_ij S_jl S_li. For three distinct rows, under P0 the expected triangle product equals tr((E0 x x^t)^3)=M^3/(M-1)^2=O(M), where x is one balanced row. The product is invariant under each row sign flip, its L2 norm is O(M^(3/2)) by the sixth moments, so (4) with r=4 (include one dummy row) changes its expectation by at most O(M^(1/2)) using the quadratic term and remainder. If exactly two row indices agree, the product is M S_ab^2 with expectation O(M^2); if all three agree it equals M^3. Counting these cases gives E tr(C^3)=O(M^(-2)+1/(nM)+n^(-2))=O(M^(-2)). Thus E U=O(M^(-2)). The scalar expansion of exp(-Q/2+U) on its bounded interval, with E Q^2=O(M^(-2)) and 0<=U<=Q/3, proves the asserted mean expansion.

## Status

This improves the previous logarithmic variance upper bound to O(k^(-7/2)) and gives the first deterministic-order correction to the mean. It remains a theorem for the explicitly normalized F, with original Q3.4 correspondence pending the primary definition, not an asserted sharp variance asymptotic. The crucial four-row cancellation is exact, and every error bound is uniform for n>=m; transpose handles the other aspect ratios. Independent review, primary-source check and external priority are pending.
