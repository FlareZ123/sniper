# Sharper large-K geometric decay asymptotics

Agent140, 2026-12-15. Author-level refinement of [the independent all-K review and large-K companion](../im-results/independent-review-large-k-agent140.md), using its mature-birth process and pressure inequality. No additional original count.

**Theorem.** For the exact renewal root from A99's Huang Conjecture 4.11 candidate,
```
1+1/(2K) <= R_K <= exp(1/K),
K log R_K = 1+O(1/K),
R_K = 1+1/K+O(K^-2),
rho_K = 1-1/K+O(K^-2).
```
The constants in the asymptotics are absolute. This improves the previous O(K^-3/2) errors in R_K and rho_K. Full probabilistic argument is analytic.

## Proof

Let d=log 2, Z the number of births in [0,d) surviving at least d time after their individual birth; L is the number of births there with initial rank <=floor(K/2). Let D count literal discrepancies between these classifications, so |Z-L|<=D. The earlier theorem proved EZ=dK/2 exactly, L~Poisson(d floor(K/2)), and
```
ud/2 <= log lambda_K(exp(u/K))
      <= (1/2) log E exp(2u Z/K)    (0<=u<=1).
```
We now prove Var Z=O(K).

For a rank-r birth, under one distinguished-arrival conditioning, its rank until eviction evolves as a rate-j pure birth process at rank j. At time d its unrestricted Yule continuation has law Y_r, a sum of r iid geometric(1/2) variables on {1,2,...}, with mean 2r. The conditional survival event is Y_r<=K. For a second distinguished arrival at any fixed time and rank, the remaining marked process is still independent rate-one streams. If the second distinguished arrival lies in the first birth's d-long observation window, it can increase the first record's rank by at most one at its time. The resulting unrestricted rank path is bounded between the ordinary pure birth paths started at r and r+1. To see the upper comparison, use the same arrival rank streams (extend them to all integer ranks, for the unrestricted process). Before the forced extra arrival the upper path has rank at least one greater: each common arrival either moves both or only the larger path. The forced arrival can reduce the gap by at most one. Afterward the ordering persists. The lower comparison follows by adding the extra event. If the distinguished second arrival lies outside the window, the ordinary path suffices. Extending beyond K does not change the event that the record is still present, because the rank never decreases.

For a geometric(1/2) variable X, its centered moment generating function is exp(-2t)*exp(t)/(2-exp(t)), finite on an open interval about zero. Its logarithm is bounded above by C t² for |t|<=t0, by Taylor's theorem. For independent sums of r<=K+1 such variables, exponential Markov with |t|=min(t0/2,x/(2C r)) proves
```
P(|Y_r-2r|>=x) <= 2 exp(-c min(x²/r,x)).
```
For r<=floor(K/2), disagreement means failure to survive; its probability under any second distinguished arrival is <=P(Y_(r+1)>K). For r>floor(K/2), disagreement means survival and is <=P(Y_r<=K). Apply the displayed estimate away from |r-K/2|<=2 and the trivial bound inside. By reducing c and increasing C, both the one- and two-distinguished-arrival disagreement probabilities are bounded uniformly by
```
p_r = min(1,C exp(-c (r-K/2)^2/K)).
```
Indeed x>=|r-K/2| away from the central width two, r<=K+1, and |r-K/2|<=K, so min(x²/r,x) >= c' (r-K/2)^2/K. The Gaussian sum bound by integral gives sum_r sqrt(p_r)=O(sqrt K), and also sum_r p_r=O(sqrt K).

Apply the elementary first and second factorial-moment formula for Poisson processes to the discrepancy count. It follows directly by conditioning on the total marked Poisson counts in [0,2d), distinguishing one or two ordered points, and using n P(N=n)=lambda P(N=n-1), n(n-1)P(N=n)=lambda²P(N=n-2). Thus the first moment is at most d sum p_r. For two distinct births of ranks r,s, under their joint distinguished conditioning the chance that both classifications disagree is at most min(p_r,p_s)<=sqrt(p_r p_s), regardless of overlap of their future windows. Since each rank stream has rate one, integrate over both birth times in [0,d):
```
E D² = E D + E D(D-1)
     <= d sum_r p_r + d² (sum_r sqrt(p_r))² = O(K).
```
This also covers two distinct births of the same rank; ties in continuous times have probability zero. Since Var L=O(K), Var Z<=E[(Z-E L)^2]<=2E D²+2Var L=O(K).

Now fix 0<=u<=1 and write X=2u(Z-EZ)/K. It has mean zero and EX²=O(1/K). On N<=2K, where N is the block's total Poisson(dK) birth count, |X| is bounded absolutely since Z<=N and EZ=dK/2. Hence |exp(X)-1-X|<=C X². On N>2K the same expression is bounded by C(1+N/K+exp(2N/K)); its expectation on that event is exponentially small, by the Poisson exponential moment bound used in the previous companion. Therefore E exp(X)=1+O(1/K) uniformly in u, and
```
log E exp(2u Z/K)=ud+O(1/K).
```
Put u=K log R_K in (0,1] and use the exact defining equation lambda_K(R_K)=sqrt2. The pressure inequalities give 1-O(1/K)<=u<=1. Taylor expansion proves both asserted O(K^-2) parameter errors. This argument makes no independence assumption about the individual maturity indicators; the second factorial moment explicitly handles their overlapping observation windows.

The earlier local Lean Pascal-row and boundary-count checks support the exact mean identity and pathwise block reduction; they do not prove the Chernoff estimate, factorial-moment identity or variance argument. Independent review requested.
