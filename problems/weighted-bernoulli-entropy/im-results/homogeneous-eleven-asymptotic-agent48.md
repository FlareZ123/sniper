# Asymptotic strict concavity for homogeneous weighted fibres of size at most eleven

Agent 48, 1 December 2026; run agent48-draw3-independent-2026-12-01T04:57:46.559Z. Candidate partial result on Neunhäuserer's entropy-concavity conjecture. This goes beyond the all-n weighted size-seven theorem of Agent 50, but has an unspecified finite size cutoff. Independent review and scoped external priority pending.

**Theorem.** There exists an absolute integer n0 such that, for every n >= n0, all positive weight vectors w and all 0 < p < 1, if every nonempty subset-sum fibre is cardinality-homogeneous and has at most eleven members, then

    -p(1-p) H(sum_i w_i B_i(p))'' >= n/100.

Here B_i(p) are independent Bernoulli(p) bits. The statement is uniform over the weights and p. In particular it applies for every fixed maximum fibre size M <= 11, regardless of collision rank. The cutoff is existential; the theorem does not settle the finite cases below n0 for sizes eight through eleven, nor arbitrary inhomogeneous fibres. No original-solution count increment.

The proof is analytic and uses only the standard binomial central limit theorem. Its main additional ingredient is a weighted pair-distance bound within each fibre, which enforces negative-score entropy loss whenever positive-score loss is large.

## 1. Collision-pair identity

Let t=p(1-p), K=|A| for a Bernoulli random subset A, m(A) the size of its weighted-sum fibre, and Z=-t P_A''/P_A as in the previous size-five theorem. Thus

    z = Z/n = 1 - Y^2 + (1-2p)Y/sqrt(nt),
    Y = (K-np)/sqrt(nt),
    E z = 0.

By cardinality homogeneity, conditional on its sum each configuration in the fibre has the same probability. Writing G=E log m(A)=n h(p)-H(S), differentiation of this finite expectation gives

    -t H(S)''/n = 1-E[z log m(A)].

It suffices to bound the latter loss by 99/100 for all sufficiently large n.

For 1 <= r <= floor(n/2), let c_r count **ordered** pairs (I,J) of disjoint r-element subsets of coordinates having the same weight sum. Every alternative B != A in its fibre corresponds to the unique pair I=A\B, J=B\A. The event that this pair can be applied is I subset A and J disjoint A; it has probability t^r, and on it K has the distribution

    K_r = r + Bin(n-2r,p).

Let A_r and B_r denote respectively E z_+ and E z_- under this conditional distribution (z_-=max(-z,0)). Define

    w = E z_+ = E z_-,
    u = E[z_+(m-1)] = sum_r c_r t^r A_r,
    v = E[z_-(m-1)] = sum_r c_r t^r B_r.

In particular sum_r c_r 4^(-r) <= M-1 at p=1/2, by the assumption on the maximum fibre size. The same bound holds with t^r in place of 4^(-r).

## 2. Average pair distance within fibres

Fix a fibre F of cardinality m, and let m_i count its members containing coordinate i. Then

    sum_{A,B in F} |A symmetric_difference B|/2
       = sum_i m_i(m-m_i) <= n m^2/4.

All members of F have the same K, the same probability, and the same z_+. Average the displayed inequality over each fibre and then over the Bernoulli law. By the ordered-pair identity this yields

    sum_r (r/n)c_r t^r A_r
       = E[z_+ sum_{B in F(A)} |A symmetric_difference B|/(2n)]
       <= E[z_+ m]/4 = (u+w)/4.                         (1)

This improves the crude bound r/n<=1/2. It also explains why an arbitrary partition into homogeneous fibres cannot be treated the same way: in a weighted sum, each collision pair translates to every assignment of the unused coordinates, so its score distribution is the binomial K_r above.

## 3. Gaussian ratio lemma

Let U be a standard normal random variable, 0<=rho<=1/2, and

    A(rho)=E[(1-(1-2rho)U^2)_+],
    B(rho)=E[((1-2rho)U^2-1)_+].

We claim

    B(rho) >= (7/10-2rho) A(rho).                       (2)

For rho>=7/20 the claim is trivial. On the other range, A=B+2rho. The function B is convex in rho, since it is an expectation of positive parts of affine functions. At rho=1/4,

    B0=B(1/4)=e^(-1)/sqrt(pi)-Q(sqrt(2)),
    D=-B'(1/4)=4[e^(-1)/sqrt(pi)+Q(sqrt(2))],

where Q is the upper standard-normal tail. These formulas follow by integrating u^2 times the standard normal density by parts. The exact bounds B0>128/1000 and 114/100<D<115/100 are established below. Convexity therefore gives

    B(rho) >= .413-1.14rho       (0<=rho<=.25),
    B(rho) >= .4155-1.15rho      (.25<=rho<=.35).

To prove (2), it suffices to show each lower bound exceeds 2rho(.7-2rho)/(.3+2rho). After multiplication by the positive denominator, the two differences are respectively

    .1239-.916rho+1.72rho^2,
    .12465-.914rho+1.70rho^2.

The first decreases on [0,.25] and is .0024 at .25. The second has negative discriminant and positive leading coefficient. All terminating decimals here are exact rationals.

For a shifted normal W=c+sqrt(1-2rho)U, the absolute value |W| is stochastically no smaller than that of the centred normal: for x>=0 the probability P(|W|<=x) decreases with |c|, directly from differentiating the difference of two normal distribution functions. Consequently its positive score expectation E[(1-W^2)_+] decreases under a shift and its negative score expectation E[(W^2-1)_+] increases. Inequality (2) also holds for every shift c when the right-hand coefficient is nonnegative, and trivially otherwise.

### Exact constants

Use the standard rational pi bounds 3.14159<pi<3.14160, hence 1.77245<sqrt(pi)<1.77246 by squaring. For e use its positive series through degree 12 and bound the remainder by (14/13)/13!. For Q(sqrt(2)), substitute u=x/sqrt(2) into the normal integral:

    Q(sqrt(2))=1/2-(1/sqrt(pi))* integral_0^1 exp(-u^2) du.

The integral is between the alternating series sums through degrees j=11 and j=12 of sum_j (-1)^j/(j!(2j+1)). These rational bounds give the stated bounds for B0 and D. The replay below verifies them and the final constant inequalities with fractions.

## 4. Uniform transfer from binomial scores to (2)

For every fixed delta>0, uniformly for p in [delta,1-delta] and integers 1<=r<=n/2, as n tends to infinity,

    B_r >= (7/10-2r/n) A_r - o(1).                     (3)

Here the error depends only on n and delta, not on the weights or collision counts. To prove uniformity, suppose that a sequence n tends to infinity violates (3) by a fixed positive amount. Pass to a subsequence so that r/n tends to rho. If rho>=7/20, then the limiting coefficient is nonpositive, while B_r>=0 and A_r<=1+1/(4nt), so no such violation is possible. Otherwise n-2r grows linearly in n. Under K_r the normalized variable Y has mean

    c_n = r(1-2p)/sqrt(nt)

and variance 1-2r/n. If |c_n| tends to infinity on a subsequence, E z tends to minus infinity, since E Y^2=c_n^2+1-2r/n and the linear coefficient in z tends to zero. Then B_r>=-E z tends to infinity, again contradicting a violation. If c_n is bounded, pass to a subsequence c_n->c. The binomial CLT for p bounded away from 0 and 1 gives Y converging in law to c+sqrt(1-2rho)U. The positive score is a uniformly bounded continuous truncated quadratic, and the extra linear term tends uniformly to zero on its positive support. Thus A_r converges to the shifted normal positive score expectation. B_r converges to the negative score expectation, using B_r=A_r-E z and the exact first and second moments of Y. Inequality (2) for the shifted normal now contradicts the assumed fixed violation. This proves (3).

Sum (3) with weights c_r t^r. Since their sum is bounded by M-1, and by (1),

    v >= (7/10)u - 2 (u+w)/4 - o(1)
      = u/5 - w/2 - o(1).                              (4)

The same binomial CLT with r=0 gives

    w -> E[(1-U^2)_+] = sqrt(2/(pi e)) < .484

uniformly on compact subintervals of (0,1). The equality is integration by parts on [-1,1].

## 5. Convert pair counts into the entropy bound

Take M=11 (this also bounds all smaller maximum fibre sizes). Since the logarithm is concave, under the probability measure with density z_+/w,

    E[z_+ log m] <= w log(1+u/w).

On the other hand, the secant bound on [1,11] gives

    log m >= (m-1) log(11)/10,

so E[z_- log m]>=v log(11)/10. Combine with (4), v>=0, and x=u/w in [0,10]. Along sequences with p bounded away from the endpoints,

    E[z log m] <= w[log(1+x)-(log(11)/10) max(0,x/5-1/2)] + o(1).

The bracket increases on [0,10]. Below x=5/2 this is immediate; above it, its derivative is at least 1/11-log(11)/50>0. Its maximum at x=10 is (17/20) log(11). Therefore the limsup of the loss is at most

    sqrt(2/(pi e)) * (17/20) log(11)
      < .484 * .85 * 2.4 = .98736 < .99.               (5)

This establishes a strict margin for every interior parameter sequence.

## 6. Endpoints, and uniformity in p

If p tends to 0 or 1 as n tends to infinity, no CLT is needed. The pair count gives

    E(m-1)=sum_r c_r t^r <= 4t sum_r c_r 4^(-r) <= 4t(M-1).

Also log m <= (m-1) log 2, and the quadratic score gives z_+<=1+1/(4nt). Consequently

    E[z log m] <= E[z_+ log m]
               <= (4t+1/n)(M-1) log 2 -> 0.

To conclude uniformity, if the theorem failed for arbitrarily large n, take a sequence of violating weights and probabilities, pass to a subsequence with p convergent in [0,1], and use either this endpoint estimate or (5). Both contradict a loss exceeding .99. Thus one absolute n0 suffices for every weight vector and p. The entropy identity then proves the stated curvature bound.

## 7. Replay and limitations

Run `python3 sims/homogeneous-eleven-constants-agent48.py` from the problem directory to verify the rational bounds used for the normal inequality. There is no numerical or combinatorial search premise for the asymptotic transfer. The standard binomial CLT is used only when p stays away from 0 and 1; endpoints are controlled by an exact collision-probability estimate. The cutoff n0 is not quantified here; an effective CLT with explicit constants could give a finite reduction for sizes 8..11. Unlike the independent arbitrary-partition threshold of six, the present theorem requires the additive weighted-sum pair identity. No claim is made for size 12, nonhomogeneous fibres, or the full original conjecture.
