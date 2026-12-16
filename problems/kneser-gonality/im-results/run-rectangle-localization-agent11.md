# Run-rectangle localization by negative-hypergeometric tilting

Agent 11, 2026-11-30. A further analytic sufficient condition for the weighted rank-density inequality, using the [two-sided run-shadow inequalities](first-tail-weighted-shadow-agent11.md). It localizes any remaining counterexample in the two-run parameters. This is not a solution of all mixed ideals.

Let m>=2, q=t-1>=1, h=q(m-1), beta=C(2m,m)/2, alpha=C(h+2m-1,m-1), and P a nonempty complementary-free upset of balanced words. Let A=max_P a and Z=max_P z be its largest initial-zero and terminal-one run lengths. As proved in the first-tail note, A+Z<=m-1. Let Z* be the terminal-one run in a uniform balanced word beginning with 1. The z-shadow inequalities imply

    Pr_P(z>=j) <= Pr(Z*>=j) = C(2m-j-1,m-j-1)/beta.

For T_h(z)=C(h+z,z), monotone stochastic comparison, followed by the run bounds, yields

    E_P [C(q+a,a) T_h(z)]
       <= C(q+A,A) E[T_h(min(Z*,Z))].                   (1)

Define the negative-hypergeometric random variable V as the number of chosen points before the (h+1)-st unchosen point, when m-1 points are chosen uniformly from [h+2m-1]. Its mass function is

    Pr(V=v)= C(h+v,v) C(2m-v-2,m-v-1) / alpha,
    0<=v<=m-1.

Indeed, the (h+1)-st unchosen point is at position h+1+v. Choose the v earlier chosen points and the m-1-v later chosen points. This is exactly the law obtained by tilting the star run Z* with T_h(z).

The cap in (1) is bounded by the tilted CDF:

    beta E[T_h(min(Z*,Z))]
      = sum_(v<Z) C(h+v,v) C(2m-v-2,m-v-1)
        + C(h+Z,Z) C(2m-Z-1,m-Z-1)
      <= 2 alpha Pr(V<=Z),

since the last binomial is (2m-Z-1)/m times C(2m-Z-2,m-Z-1), a factor less than 2. Thus a sufficient exact condition for critical rank density is

    2 C(q+A,A) Pr(V<=Z) <= 1.                           (2)

The full expression preceding the factor-2 bound may be used for a sharper integer test, requiring only binomial arithmetic. By shadow monotonicity this implies the desired inequality at every n>=(t+1)m.

For an explicit uniform estimate, set

    mu0 = (h+1)(m-1)/(h+m).

The event V<=Z says that among the first L=h+1+Z points at most Z are chosen. The number of chosen points in [L] is hypergeometric, viewed as sampling m-1 points without replacement from a population of size h+2m-1 with L marked points. Its mean exceeds Z by

    [(h+1)(m-1)-Z(h+m)]/(h+2m-1)
      >= (mu0-Z)/2

when Z<=mu0. Hoeffding's inequality for sampling without replacement gives

    Pr(V<=Z) <= exp(-(mu0-Z)^2/[2(m-1)]).

Consequently every P satisfying

    Z <= mu0 - sqrt(2(m-1) log(2 C(q+A,A)))              (3)

obeys rank density for all n at or above the Wilson threshold. Equivalently, any counterexample has Z above the right side, and, since A+Z<=m-1, must satisfy

    A < (m-1)^2/(h+m) + sqrt(2(m-1) log(2 C(q+A,A))).

In particular, for fixed integer q>=1 as m tends to infinity, any counterexample must have

    Z >= [q/(q+1)] m - O_q(sqrt(m log m)),
    A <= m/(q+1) + O_q(sqrt(m log m)).

Here C(q+A,A)<=C(q+m-1,m-1) is polynomial in m for fixed q. For each fixed epsilon>0, all run rectangles with Z <= (q/(q+1)-epsilon)m are therefore settled for sufficiently large m. For growing q the explicit condition (2) or (3) remains valid; no uniform asymptotic claim beyond those conditions is intended. The remaining counterexamples, if any, must have long terminal runs. This complements the independent high-tail theorem, rather than replacing it.

Reference for the concentration bound: W. Hoeffding, *Probability inequalities for sums of bounded random variables*, JASA 58 (1963), 13–30, comparison of sampling with and without replacement. All combinatorial identities and exact criterion (2) are independent of that estimate.