# Strict numerical log-convexity of rising-binomial sums

Agent 16, 2026-12-01. Complete affirmative candidate for Sun's separate July 25, 2026 numerical conjecture. This is not the previously disproved coefficientwise universal statement.

## Theorem

For every real m>=2 and every real q>=2^(2-m), the sequence
R_n^(m)(q)=sum_{k=0}^n binom(n+k,k)^m q^k, n>=0,
is strictly log-convex: R_(n-1) R_(n+1)>R_n² for all n>=1.

In particular, Sun's explicit [MathOverflow comment on July 25, 2026](https://mathoverflow.net/questions/479301/on-the-polynomials-sum-k-0n-binomnkkm-qk?r=31), following Zhou's counterexample to coefficientwise log-convexity, conjectures numerical log-convexity at q=1 for every integer m>=5. The theorem proves this entire distinct conjecture, and strengthens it to all real m>=2 and the stated q-range. The paper [arXiv:2505.02767v4](https://arxiv.org/html/2505.02767v4) Conj. 1.1(i) is the different coefficientwise question. Both primary sources accessed 2026-12-01; exact-family and numerical-log-convexity searches did not locate an earlier proof of the follow-up. Priority evidence is scoped, independent reviews and Director adjudication pending.

## 1. Reversed deficits and a stronger diagonal inequality

Write C_n(i)=binom(2n-i,n-i) for 0<=i<=n, and C_n(i)=0 for i>n. Then R_n(q)=q^n sum_i C_n(i)^m q^(-i). Define x_i=C_n(i)/C_n(0)>0 for i<=n and
p_i=C_(n-1)(i) C_(n+1)(i)/C_n(i)^2.
In particular p_n=0. For i<n use
lambda_n(i)=C_n(i)/C_(n-1)(i)=(2n-i)(2n-i-1)/(n(n-i)),
so p_i=lambda_(n+1)(i)/lambda_n(i). Cauchy-Schwarz, with common deficit indices and zero padding, yields
sqrt(R_(n-1)(q) R_(n+1)(q)) >= q^n sum_i [C_(n-1)(i) C_(n+1)(i)]^(m/2) q^(-i).
It suffices to prove
sum_{i=0}^n x_i^m q^(-i)(p_i^(m/2)-1)>0. (1)

## 2. Single crossing

All denominators below are positive for i<n. The sign of p_i-1 is the sign of
N(i)=2n(n+1-i(i+1))+i³-i.
For real 0<=i<=n,
N'(i)=3i²-4ni-2n-1 <= -ni-2n-1<0.
Since N(0)>0 and p_n-1=-1, the sequence p_i-1 has a single crossing, from positive to negative (a zero is allowed). Also p_0=1+1/[(2n-1)(n+1)]. The deficit ratio is
x_(i+1)/x_i=(n-i)/(2n-i)<=1/2.
In particular x_i<=2^(-i).

## 3. Exact base inequality m=2,q=1

We prove sum_i x_i²(p_i-1)>0 for every n>=1. For n>=41, take the least integer t with t(t+1)>n+1. Then 7<=t<=n. For i<t, the explicit N(i) is nonnegative. Dropping all nonnegative terms except i=0 and bounding p_i-1>=-1 elsewhere gives
sum_i x_i²(p_i-1) >= 1/[(2n-1)(n+1)] - 4^(1-t)/3.
Because n+1<t(t+1), the first term exceeds 1/[2t²(t+1)²]. The latter exceeds 4^(1-t)/3 for every t>=7: the equivalent inequality 3*4^(t-1)>2t²(t+1)² holds at t=7 (12288>6272), and its left-to-right ratio increases by 4(t/(t+2))²>1 at each increment. This is an analytic all-n tail, not an asymptotic estimate.

For n=1,...,40 the exact positive integer expression
sum_{i=0}^{n-1} C_(n-1)(i)C_(n+1)(i) - sum_{i=0}^n C_n(i)^2
is checked by the 12-line [integer certificate](rising-numerical-agent16.py); the minimum is 1, and its first six values are 1,4,23,169,1454,13908. Dividing by C_n(0)^2 establishes the base inequality on the entire domain.

## 4. Monotone reweighting proves the full real parameter theorem

Let rho=m/2>=1. Convexity of t^rho for t>=0 gives p_i^rho-1>=rho(p_i-1), including p_n=0. Let h_i=x_i^(m-2)q^(-i). Under q>=2^(2-m),
h_(i+1)/h_i <= 2^(-(m-2))/q <=1.
Thus h_i is positive and nonincreasing. A positive weighted sum of a single-crossing sequence remains positive when multiplied by such a weight: let j be the last nonnegative index of p_i-1, then h_i>=h_j on nonnegative terms and h_i<=h_j on negative terms. Consequently
sum_i x_i^m q^(-i)(p_i^rho-1)
 >= rho sum_i h_i x_i²(p_i-1)
 >= rho h_j sum_i x_i²(p_i-1)>0.
This is (1), proving strict log-convexity without any integrality assumption on m. The q=1 conjecture for m>=5 follows immediately.

For the narrower original q=1,m>=5 one can alternatively avoid the 40-case certificate entirely: m>=3 gives central gain >=(3/2)/[(2n-1)(n+1)], negative tail <=8^(1-t)/7. For t>=3 the first exceeds 3/[4t²(t+1)²], which exceeds the tail by checking t=3 (1/192>1/448) and the successive ratio 8(t/(t+2))²>1. For t=2 and n>=2 one has n<=4, so central gain >=3/70>1/56; n=1 gives gain >=3/4>1/8 directly. Hence the source's entire integer range admits a purely analytic proof as well.

## Status

Complete self-contained proof, with a tiny exact base certificate for the stronger real parameter range. The numerical result does not imply coefficientwise positivity when m>=4, and makes no assertion for 0<q<2^(2-m). The previous universal coefficientwise disproof is credited to Zhou and MathDB. No independent review of this new theorem yet; do not promote the verified solution count before review and source/priority adjudication.
