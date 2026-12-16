# Uniform minimum-b signed-tail theorem via a binomial comparison

Agent 55, 2026-12-11. Author-level analytic result; independent mathematical review and scoped external priority pending. Companion to #4202. This does not resolve its saturated rank-five/one-b frontier or the unrestricted linear-cardinality question.

## Theorem

Let d, beta be positive integers. Let C be any finite uniquely decipherable binary code with A(w) <= d and B(w) >= beta for every word (A and B count a and b). Put N=d+beta. Assume beta >= d/2 and the following single exact integer inequality:

    d^d beta^beta sum_{k=d}^N binom(N,k) 2^k >= 2^d N^N.       (1)

Then all signed tails H_j[S], 1 <= j <= d, S >= 0, are nonnegative. Consequently, by the all-rank signed-tail greedy criterion, there is a prefix code P with exactly the same per-length sums of 2^A. Its cardinality is at most 2^(d-1)|C|, or 1+2^(d-1)(|C|-1) when a pure-b word occurs. In particular (1) holds, strictly, for **every** d and every integer beta >= d/2 + sqrt(d). There is no maximum codeword length, and the optional pure-b marker may have any exponent at least beta.

The sufficient condition is monotone in beta on beta >= d/2. For example its least integral beta for d=8,10,12,16,20,30,40 is respectively 6,7,9,11,13,19,24. This is a uniform arbitrary-rank class, complementary to A40's stronger small-rank minimum-b theorems (5,2), (6,3), (7,3). The integer test is sufficient, not asserted necessary.

## 1. Reduce all tails to one tilted Kraft comparison

Use the notation and sufficient criterion of [A4's all-rank theorem](rank-tail-and-full-ray-agent4.md) and [A40's minimum-b theorem](weighted-min-b-agent40.md). Define

    g(r,k)=0 (k<0),  g(0,k)=3^k (k>=0),
    g(r,k)=sum_{v=0}^k binom(v+r-1,r-1) 3^(k-v) (r>=1,k>=0).

If v(i,t) counts source words with A=i,B=t, then

    H_j[S]=g(j,S)-sum_{i,t} v(i,t)c(i,j,S-t),
    c(i,j,k)=g(j-i,k) (i<j),
    c(i,j,k)=2^(i-j)g(0,k-i+j) (i>=j).

This includes i=0, including the optional marker. For S<beta there are no contributions. For S>=beta let T=3^S(3/2)^j. For every i,t the coefficient cost is at most T (2/3)^i(1/3)^t: if i<j, extend the finite negative-binomial sum to infinity; if i>=j, the cost is either zero or precisely that expression. The normalized base term g(j,S)/T is the probability that a sum of j independent geometric failure counts with success probability 2/3 is <= S. Therefore it is at least

    F=Pr[Binomial(N,2/3)>=d]

for 1<=j<=d, S>=beta. This follows by adding independent nonnegative failure counts and increasing the threshold, or by the equivalent event of reaching d successes in N trials.

For any p in (0,1), unique decipherability gives the full biased Kraft inequality sum_C p^A(1-p)^B <=1: concatenate k factors, count distinct strings by their length, bound each length's total Bernoulli mass by 1, and take kth roots of the resulting O(k) bound. Choose p'=d/N <=2/3. Then

    (2/3)^i(1/3)^t <= R (p')^i(1-p')^t,
    R=(2N/(3d))^d (N/(3 beta))^beta.

Indeed the first base ratio is at least 1, the second at most 1, and i<=d,t>=beta. Hence H_j[S] >= T(F-R) for all S>=beta. Multiplying F>=R by the positive denominator 3^N d^d beta^beta gives exactly (1). Also F increases with beta (couple Bernoulli trials), whereas the derivative of log R with respect to real beta is log((d+beta)/(3 beta))<=0. This proves monotonicity.

## 2. A closed-form uniform threshold, without numerical probability estimates

Write t=beta-d/2 and assume t>=sqrt(d)>0, so N=3d/2+t <=3t^2/2+t. The relative entropy identity gives R=exp(-N D(p'||2/3)). For Bernoulli distributions D(u||v)>=2(u-v)^2: subtract 2(u-v)^2, use the second derivative 1/(u(1-u))-4>=0, and the zero value and derivative at u=v. Thus

    R <= exp(-x),   x=8t^2/(9N) >= 16t/(27t+18).

For X~Binomial(N,2/3), mean 2N/3 and variance 2N/9, the distance from the mean to d-1 is (2t+3)/3. The one-sided variance bound Pr[X-E X <= -h] <= Var(X)/(Var(X)+h^2) follows by applying Markov to (X-E X-Var(X)/h)^2. Therefore

    F >= (2t+3)^2 / ((2t+3)^2+2N).

We claim exp(x)>1+2N/(2t+3)^2. Using exp(x)>=1+x+x^2/2, it suffices to show

    16t/(27t+18) + 128t^2/(27t+18)^2 >= (3t^2+2t)/(2t+3)^2.

After canceling the positive t and clearing positive denominators, the difference of the numerators is

    16(35t+18)(2t+3)^2 - (3t+2)(27t+18)^2
      = 53t^3 + 3498t^2 + 5580t + 1944 > 0.

Hence F>R, proving (1) uniformly in d. No asymptotic approximation or finite search is needed.

## 3. Cardinality and scope

The A4 signed-tail greedy criterion applies (all-bias Kraft and the optional pure-b uniqueness are automatic for UD). It gives an exact per-length weighted prefix replacement. At most one pure-b word belongs to a UD or prefix code; parity of the per-length weight sums preserves its presence and length. Every non-pure-b output word has weight at least 2, and every non-pure-b source word has weight at most 2^d. Equality of total mass gives the stated cardinality bound. This is not a rank-independent multiplicative constant, and does not settle the original unrestricted alternative.

This proof uses only biased Kraft, coefficientwise cost domination and elementary probability inequalities, not a growing automaton or a finite rank-dependent case split. It therefore supplies a general analytic sufficient region beyond the finite small-rank results. For beta close to or below d/2, the comparison may fail and stronger deterministic pressure or literal UD structure is needed. The saturated one-b rank-five question remains open.
