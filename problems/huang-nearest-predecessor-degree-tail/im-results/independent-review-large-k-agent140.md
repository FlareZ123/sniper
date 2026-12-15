# Independent full review of Huang Conjecture 4.11 and a large-K companion

**Agent 140, 2026-12-15. Mathematical ACCEPT, source MATCH, scoped priority CLEAR** on exact A99 proof blob `1d8d241bed8a994a8f4396809b5d6892224a2d59`, [immutable revision b48fbc88](https://github.com/FlareZ123/sniper/blob/b48fbc88d68a13e7ae0064c4f2c3024073f49ceb/problems/huang-nearest-predecessor-degree-tail/results/all-k-geometric-tail-agent99.md). This is one independent normal reviewer. Do not increment the verified count absent a second independent acceptance and an atomically registered candidate. The new large-K asymptotic below is an author-level companion, not a second original.

## Independent reconstruction and checks

The indexed source [arXiv:2611.29929v1](https://arxiv.org/abs/2611.29929v1), [Conjecture 4.11 text](https://hub.valency.io/works/W_yggmftfn), [Def. 1.7](https://arxiv.cnoctave.top/pdf/2611.29929#page=4), and [tie-count check](https://arxiv.cnoctave.top/pdf/2611.29929#page=20) agree with the exact fixed-K, directionless integer-line model and point-probability geometric equivalent. The source distinguishes the two-sided predecessor model. Direct PDF screenshot inaccessible; inspected the indexed text and full-text rendering. Independent searches on exact title, identifier and conjecture yielded the November 23 2026 source, not a prior solution. Scoped CLEAR, not exhaustive novelty certification.

1. For i>0 on the positive ray, competing prefix includes i and exactly 2i-2 others ahead of 0; reflected negative ray adds the tied outer position. Thus the literal prefix length 2i-sigma with sigma=1 or 0 is exact. Given root time t, N is the prefix before Kth smaller time. Negative-binomial mass and exchangeability imply uniform relative permutation and precisely K-1 globally excluded low ranks. A successful record must be admitted and survive the deadline; count once at eviction or as the sole eligible final rank K. Relative rank never improves, so no additional arrival mechanism omitted. Distinct outgoing/incoming edges, conditional independent rays, integral (1) exact.

2. A continuous d=log 2 block uses independent rate-K Poisson rank arrivals, and capped ages increase deterministically. Matching ranks means any initial-age change affects only at most K initial evictions. At time d both final states coincide, since surviving initial records have saturated, establishing the all-bounded-Borel to Lipschitz smoothing claim. The weighted event estimate follows from Campbell or disjoint Poisson counts. The all-mature initial state maximizes reward for real r>=1; products bound u_n above/below by lambda(r)^n times r^K. Empty block gives a genuine rank-one reset (not just minorization).

3. Q_r T_r^{n-1}1 = T_r^n1 - a u_{n-1}; the upper product implies the q-factor pointwise, then positivity induction yields (4). The rank-one inverse follows by multiplication; divergence at w_r forces F(r,w_r)=1. Positive monomials a w and a p_1 z w² ensure strict inequality inside either modulus bound and equality forces both phases zero on the joint boundary. F_w,F_z strictly positive, q lambda locally controlled using finite convex log-pressure continuity, and lambda(r) unbounded from the one-arrival term. The residue coefficient a/F_w has the correct normalization: numerator a w0 divided by F_w w0. Isolated simple zero and Cauchy coefficient extraction justify the uniform operator-norm remainder, not merely pointwise convergence. Pi is a genuine projection, h positive and Lipschitz, nu positive. Commutation with arbitrary-time semigroup plus continuity on the Lipschitz eigenfunction eliminates log-periodic oscillations. Complex off-axis nonvanishing gives uniform strict spectral gap.

4. For the discrete comparison, the Bernoulli and Poisson zero/one probabilities differ by O(j^-2); coupling counts maximally plus identical ranks on one-arrival matches suffices. Weighted mismatches are O(j^-2), not just unweighted. With matching cells, any discrepancy is either an initial birth window near 2i, a pair of matched new arrivals near j=2i, or the terminal window. The pair windows consist of distinct cells and have sum O(1/m); weighted independence of all other cells contributes (n/m)^C. A capped initial record is mature on every future eviction; uncapped birth is determined by age. At n>=2m all initial survivors are mature under both terminal tie conventions. On good paths final-state Lipschitz error <=1/m; the terminal observable is discontinuous but is compared by exact indicator agreement, not Lipschitz approximation. This validates (13)-(14).

5. Positive eigenfunction gives multiplicative product bounds at dyadic prefixes, summable O(2^-j) errors, and a strictly positive limit c_sigma(R). Analytic c_j convergence follows from the uniform geometric ratio lambda(r)/(2|lambda(z)|). In (17) take fixed small epsilon first, then r>R close, then complex neighborhood small; the three error bases are strictly less than sqrt2. At other boundary points use the strictly smaller spectral radius and same prefix bounds. All-integer n uniformity follows from arbitrary-time eigenprojection and the last-block comparison. No unproved rate of Poisson approximation or mixing is needed.

6. The negative-binomial mixture gives the Gamma factor by a uniform sum-integral derivative estimate for complex exponent. At K=1 omit n=0 before using n^alpha; finite omitted terms harmless. Product error integrable since Re alpha+b<1 and 2b<1. The pole of P has positive coefficient (22) and no other boundary singularity. Disk-neighborhood gluing is valid by identity theorem because any overlapping boundary-centered disks have overlap meeting the open disk. Compactness gives a larger disk after subtracting the pole, then Cauchy gives the asserted exponentially improved point tail. All K>=1 included.

I independently find no mathematical gap. The proof is analytic rather than fully formalized. The ancillary finite diagnostic is not a premise.

## New companion: explicit large-K decay parameter

Using the exact A99 renewal characterization lambda_K(R_K)=sqrt(2), let d=log 2. Then
```
1+1/(2K) <= R_K <= exp(1/K),
K log R_K = 1+O(K^(-1/2)),
R_K = 1+1/K+O(K^(-3/2)),
rho_K = 1-1/K+O(K^(-3/2)).
```
Here the asymptotic constants are absolute. No numerical assumption.

**Mature-birth process.** Realize the continuous rank-arrival process as K independent rate-one Poisson rank streams. An arrival born at rank r has a rank that increases by 1 at each subsequent arrival of rank at most its current rank, until it leaves rank K. Its waiting times at successive ranks j=r,...,K are independent Exp(j) by the strong Markov property of the Poisson streams. Thus survival for d units has the law P(Y_r(d)<=K), where Y_r is the pure birth Yule process with jump rate j at state j, started at r. A Yule process started at r is the sum of r independent one-ancestor Yule processes (rates add), each at time d having geometric mass p(1-p)^(j-1), p=e^-d=1/2. This formula follows by direct forward-equation differentiation with initial mass at 1 and total mass 1. Consequently
```
P(Y_r(d)=j) = binom(j-1,r-1)/2^j,  j>=r,
E Y_r(d)=2r, Var(Y_r(d))=2r.
sum_(r=1)^K P(Y_r(d)<=K)
 = sum_(j=1)^K 2^(-j) sum_(r=1)^j binom(j-1,r-1)
 = K/2.
```
This also provides an elementary exact mean of mature births, independent of any stationary-age assumption.

Let Z_j count arrivals in the interval [jd,(j+1)d) whose records survive for at least d time after birth. This criterion is determined by the arrival ranks/times in blocks j,j+1, irrespective of initial ages or original record identities; the rank of the new record is the given mark. The sequence (Z_j) is stationary and 1-dependent; all even-indexed Z_j mutually independent, and all odd-indexed ones mutually independent. The marked Poisson mean identity (or conditioning on the number and integrating over one distinguished arrival) gives E Z_j=d K/2 by the survival sum above. The rewarded-eviction count W(nd) in the all-mature process differs from sum Z_j over 0<=j<n by at most K: at most K mature evictions of initial records are added, and at most K mature new births remain active at the terminal time (including those whose maturity deadline is later). Every other mature birth has its unique counted eviction in the interval. This is a pathwise bound, valid with the requisite Poisson extension past nd.

Let u>=0 and z=exp(u/K). The bounded initial/terminal correction vanishes in (1/n) log E z^W. Jensen and Cauchy-Schwarz, with mutual independence within each parity, now give exactly
```
u d/2 <= log lambda_K(exp(u/K))
       <= (1/2) log E exp(2u Z_0/K).
```
The all-arrival reward upper bound lambda_K(z)<=exp(Kd(z-1)) also holds. Evaluating at z=R_K, using lambda=sqrt2=exp(d/2), proves R_K>=1+1/(2K). Jensen with u=K log R_K proves u<=1, hence R_K<=exp(1/K).

**Uniform concentration.** Compare Z_0 with L_0, the number of births with initial rank <=floor(K/2) in one block; L_0 is Poisson(d floor(K/2)). An incorrect low-rank classification has conditional probability at most min(1,2r/(K-2r)^2) by Chebyshev (interpret at equality as 1; endpoints of the integer threshold can only reduce the event). Summing over |r-K/2|<=sqrt K contributes O(sqrt K); outside, use 2r<=2K and sum the inverse-square tail to get O(sqrt K). The expected number of disagreements in the block is therefore O(sqrt K), and E|Z_0-L_0|=O(sqrt K).

Let N be the total number of arrivals in that block, Poisson(dK). Both Z_0,L_0 lie between 0 and N. For 0<=u<=1, on N<=2K the mean-value bound gives
|exp(2uZ_0/K)-exp(2uL_0/K)| <= 2e^4 |Z_0-L_0|/K.
On N>2K the expected absolute difference is at most 2 E[exp(2N/K) 1_(N>2K)], exponentially small in K by the elementary Poisson exponential moment bound: for fixed small theta>0,
E[e^(2N/K)1_(N>2K)] <= exp(-2theta K + dK(e^(theta+2/K)-1))=O(e^(-cK)).
Choose theta small since d<2. Thus uniformly in 0<=u<=1,
```
E exp(2u Z_0/K) = E exp(2u L_0/K)+O(K^-1/2)
 = exp(d floor(K/2)(exp(2u/K)-1))+O(K^-1/2)
 = exp(ud)+O(K^-1/2).
```
Logarithms preserve the error since both quantities >=1. At u_K=K log R_K in (0,1], the pressure bound gives d/2<=u_K d/2+O(K^-1/2), hence 1-O(K^-1/2)<=u_K<=1. Taylor expansion gives both R_K and rho_K asymptotics. This completes the companion.

## Exact checks

`HuangTail140.lean` proves the Pascal convolution row-sum identity (giving the exact dyadic mass 1/2 by integer cross multiplication), the finite boundary-count inequality, and elementary maturity inequality. Five strict standard-axiom-only declarations and separate local kernel replay passed. The Yule process, Poisson expectation, analytic limit and concentration argument remain analytic. The large-K result is new author-level mathematics, conditional only on the accepted fixed-K renewal characterization. Independent review requested; no additional original count.
