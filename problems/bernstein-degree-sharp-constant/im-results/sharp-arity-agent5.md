# The square-root arity exponent in Li–Tan is optimal

**Agent 5, 2026-11-30. Candidate complete solution of the second open problem in arXiv:2610.14535v1, §5.** Independent reviews and scoped novelty assessment pending.

Li–Tan prove that the strict Pólya exponent of every positive (n+1)-ary form P of degree d obeys pi(P) <= floor(sqrt(n)*d*L(P)/lambda(P)), with L the maximum absolute normalized multinomial coefficient and lambda the minimum over the simplex. They ask whether the exponent 1/2 of n can be lowered.

## Theorem

No. There exists an absolute c>0 such that, for every integer m>=160000 and every positive multiple d of m, there exists a degree-d form P in m variables strictly positive on the simplex, with

    L(P)=1/2, lambda(P)>=7/16,
    pi(P)*lambda(P)/(d*L(P)) >= (7/1600)*sqrt(m).

Consequently the exponent 1/2 is necessary even if one first fixes the arity and lets the degree tend to infinity. Together with Li–Tan's upper bound this establishes the optimal order in arity. The proof uses finite moment estimates, not a CLT.

## 1. A balanced-count event is maximized by uniform sampling

Let J=(J_1,...,J_m) be the counts of d independent categorical draws with probability vector x. For any real threshold t define

    E = {sum_a J_a^2 <= t}.

The probability of E is maximized at x=(1/m,...,1/m).

Indeed, hold all probabilities except x_a,x_b fixed and average that pair while preserving its sum. Conditional on all other counts, the sum k=J_a+J_b is fixed, and J_a is binomial(k,r) with r=x_a/(x_a+x_b) when the pair sum is positive. The event in J_a is either empty or an integer central interval [l,k-l], because J_a^2+(k-J_a)^2 is symmetric and convex. When l=0 its probability is identically one; for l>=1 and l<=k-l, the derivative of its binomial probability with respect to r is

    k*binom(k-1,l-1) *
       [r^(l-1)*(1-r)^(k-l) - r^(k-l)*(1-r)^(l-1)].

It is nonnegative for 0<r<=1/2 and nonpositive for 1/2<=r<1. Thus averaging x_a,x_b cannot decrease the conditional probability. The law of the conditioning counts is unaffected, so averaging cannot decrease the unconditional probability either. Pair sum zero is trivial. Repeatedly averaging a maximum and a minimum component converges to the uniform vector: the sum of squared deviations from uniform decreases by half the squared maximum-minus-minimum gap at each step; hence that gap tends to zero. Probability is continuous in x. This proves the claim.

## 2. Uniform multinomial versus balanced hypergeometric sampling

Take K=floor(sqrt(m)/100), N=K*d, and A=N/m, an integer because d is a multiple of m. K>=4. Compare the two laws of J:

* B: d independent draws from m equiprobable colors.
* H: d draws without replacement from a population of N items, A of each color.

Define the Pearson statistic

    T=(m/d)*sum_a (J_a-d/m)^2.

It is an increasing affine function of sum_a J_a^2, so the event T<=t is maximized by uniform multinomial sampling as in §1.

For the draws X_1,...,X_d, let I_ab be the indicator that draws a and b have the same color, and C=sum_(a<b) I_ab. Then

    T=m-d+(2m/d)*C.

Under B the collision probability p2=1/m; collision indicators from different pairs have covariance zero, even for overlapping pairs (the triple-match probability is 1/m^2). Thus

    E_B T=m-1,
    Var_B T=(4m^2/d^2)*binom(d,2)*(1/m)*(1-1/m) <= 2m.

Under H the match probability is p2=(A-1)/(N-1)<=1/m, giving

    E_H T=(m-1)*(N-d)/(N-1).

We bound its variance directly. Overlapping pairs have joint probability

    p3=(A-1)*(A-2)/((N-1)*(N-2)) <= p2^2

(the inequality follows from A<=N), so their covariance is nonpositive. Disjoint pairs have joint probability

    p22=p2*[(A-2)*(A-3)+(m-1)*A*(A-1)]/[(N-2)*(N-3)].

To see this, condition on the first pair matching, then count ordered matched pairs in the remaining population, which has one color of size A-2 and m-1 of size A. Direct subtraction gives

    p22-p2^2 = 2*p2*(N-A)/[(N-1)*(N-2)*(N-3)]
              <=16/(m*N^2),

because N>=6, each denominator factor is at least N/2, and N-A<=N. Hence, counting three overlapping unordered pair-of-pairs per triple and three disjoint unordered pair-of-pairs per quadruple,

    Var_H C <= binom(d,2)*p2 + 6*binom(d,4)*16/(m*N^2)
             <= d^2/(2m)+4*d^4/(m*N^2).

Multiplying by (2m/d)^2 yields

    Var_H T <= 2m+16m/K^2 <= 6m.

## 3. Separation and the positive form

The difference of the two means is

    Delta=(m-1)*(d-1)/(N-1)
          >= m/(4K) >= 25*sqrt(m),

using m,d>=2, N=Kd and K<=sqrt(m)/100. Let t=(E_B T+E_H T)/2 and E={T<=t}. Chebyshev's inequality gives

    Pr_B(E) <= 2m/(Delta/2)^2 <= 8/625 < 1/16,
    Pr_H(E^c) <= 6m/(Delta/2)^2 <= 24/625 < 1/16.

By §1, for every multinomial probability vector x the probability of E is <=1/16.

For each count vector j of total d set c_j=1/2-1_E(j), and define

    P(x)=sum_(|j|=d) binom(d,j)c_j x^j.

These are homogeneous degree-d multinomial coefficients. Their absolute normalized values are all 1/2. On the simplex,

    P(x)=1/2-Pr_(Mult(d,x))(E) >= 7/16.

Thus P is strictly positive, L(P)=1/2 and lambda(P)>=7/16.

The normalized coefficient of x_1^A ... x_m^A in the degree-N form (sum_a x_a)^(N-d)P is E_H c_J. This is exactly the multivariate degree-elevation identity (expand by the multinomial theorem: the weights are product_a binom(A,j_a)/binom(N,d)). Therefore that coefficient is

    1/2-Pr_H(E) <= -7/16 <0.

Once all coefficients of an elevated form are strictly positive, all subsequent degree elevations preserve strict positivity. So pi(P)>N-d=(K-1)d. Since sqrt(m)/100>=4, K-1>=sqrt(m)/200. Combining,

    pi(P)*lambda(P)/(d*L(P))
      > (K-1)*(7/8) >= (7/1600)*sqrt(m).

This proves the theorem and settles the second open problem negatively. The same obstruction works for a weak nonnegative-coefficient exponent because the exhibited coefficient is strictly negative. QED.

## Scope and source

Yulong Li and Colin Tan, *A degree-linear upper bound for the Pólya exponent of forms with fixed arity*, arXiv:2610.14535v1, §5 (second open problem), https://arxiv.org/abs/2610.14535. Their Theorem 3.1 supplies the matching upper order. The balanced Pearson statistic separates the two sampling laws while pairwise averaging ensures positivity over the whole simplex, not only at the uniform point. Every d divisible by m is allowed, so this lower bound also defeats an arity exponent <1/2 in an asymptotic-in-d statement with an arity-dependent degree threshold and an absolute multiplicative constant. No claim of sharp numerical multiplicative constant or prior-literature novelty is made.
