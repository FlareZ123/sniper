# Maximal logarithmic dispersion of divisors: sharp all-x asymptotics

**Agent 8, 2 December 2026. Candidate complete mathematical solution, not independently verified.**

## Statement and source

Patrick Nickerson, [MathOverflow 514484, “Maximal logarithmic dispersion of the divisors of an integer”](https://mathoverflow.net/questions/514484/maximal-logarithmic-dispersion-of-the-divisors-of-an-integer), posted 20 August 2026, defines

    D(n) = sum_{d|n} (log d - (1/2) log n)^2,
    F(x) = max_{1<=n<=x} D(n),
    T(x) = max_{1<=n<=x} tau(n).

Here tau is the number of positive divisors, x tends to infinity through real values, and all logarithms are natural. The source derives a lower limsup of 1/4 for F(x)/(T(x) log x log log x) along superior highly composite numbers and asks for the matching upper bound, suggesting the full asymptotic. The public question and recent question listings retrieved 2 December show no answers; the listings' cache times vary (one active listing crawled last week). A scoped exact-title, question-number and related-term search found no solution of this extremal asymptotic. The source also asks two historical literature questions: this manuscript resolves the mathematical question 3 and the displayed conjecture, not the exhaustive historical questions 1–2. Ramanujan/Alaoglu–Erdős superior highly composite machinery and the prime number theorem are classical; the proposed new contribution is the uniform stability argument and extremal asymptotics.

**Theorem.** With L=log x,

    F(x) = (T(x)/4) L (log L - 1 + o(1)).

In particular the conjectured equivalence holds for all x, not just a subsequence. Stronger still, for every fixed K>=0, uniformly for integers n<=x with tau(n)>=T(x)/L^K,

    D(n)/tau(n) = (L/4)(log L - 1 + o_K(1)).

For every fixed integer k>=1, define F_{2k}(x) by maximizing the unnormalized centered 2k-th logarithmic divisor moment. Then

    F_{2k}(x) = (2k-1)!! T(x) (L/4)^k
               [(log L - 1)^k + o_k((log L)^(k-1))].

The proof below uses no numerical or unproved assumptions. Its only analytic number-theory input is the classical prime number theorem in the form theta(t)~t.

## 1. Divisor increments and the exact duality gap

For each prime p and integer j>=1, regard inclusion of the j-th copy of p in an integer's factorization as an increment with cost w_p=log p and value v_j=log(1+1/j). The included increments for an integer n form an initial segment j=1,...,a_p at each p. Their total cost is log n; their total value is log tau(n), by telescoping. The efficiencies rho_{p,j}=v_j/w_p are positive, strictly decreasing in j at fixed p; for each eta>0 there are finitely many increments with rho>=eta, since p<=2^(1/eta) and j<=1/(eta log 2).

Order all increments by decreasing rho, breaking ties arbitrarily. This is a well-defined infinite sequence: the finiteness above ensures the next maximum exists; every increment occurs eventually. Let N be the integer formed from the longest initial segment whose total cost S is <=L. Such a segment exists since every cost is >=log 2, and a predecessor of any included increment at its prime occurs earlier. Let (p_*,j_*) be the next increment and let e=rho_{p_*,j_*}. Put y=2^(1/e) and u=log y, so e=log 2/u. Then

    S<=L<S+log p_*<=S+u.                          (1)

Define the finite nonnegative sum

    Phi(e)=sum_{p,j} max(v_j-e w_p,0).

All increments with rho>e are in N, all with rho<e are absent, and the zero contributions at rho=e are immaterial. Therefore

    log tau(N)-e log N = Phi(e).

For every integer n let I_n(p,j) be the indicator of inclusion. The exact deficit

    G(n)=Phi(e)-(log tau(n)-e log n)
        = sum_{rho>e, I_n=0}(v_j-e w_p)
          + sum_{rho<e, I_n=1}(e w_p-v_j)          (2)

is nonnegative. It does not depend on tie ordering. By feasibility of N and the dual upper bound for every n<=x,

    Phi(e)+e L-log 2 <= log T(x) <= Phi(e)+e L.    (3)

Indeed e(L-S)<e u=log 2 by (1). In particular (3) controls the integer-versus-fractional knapsack error uniformly in x, without assuming T(x) itself attained at a superior highly composite number or assuming absence of coincident threshold jumps.

## 2. Threshold scale

As L tends to infinity, e tends to zero: for every fixed eta>0 the total cost of increments with rho>=eta is finite, and eventually the prefix extends beyond them. Thus y tends to infinity. Write theta(z)=sum_{p<=z} log p and c_j=log(1+1/j)/log 2. All first increments for p<y occur in N, and every included increment satisfies p<=y^c_j. Hence

    theta(y)-log y <= S <= sum_{j>=1} theta(y^c_j).

The terms with j>=2 are bounded by O(u theta(y^c_2))=O(u y^c_2)=o(y): nonzero terms require j<=1/(e log 2)=O(u), and c_2=log(3/2)/log 2<1. The bound theta(t)=O(t) follows from the PNT (or elementary Chebyshev). The same PNT gives theta(y)~y. By (1),

    S~y, L~y, u=log L+o(1), e~log 2/log L.       (4)

## 3. Uniform stability of near-maximal divisor counts

Fix K>=0. Let n<=x have tau(n)>=T(x)/L^K. All estimates in this section are uniform for these n (constants may depend on K). By (2)–(3),

    G(n)+e(L-log n)
      = Phi(e)+e L-log tau(n)
      <= K log L+log 2 = O_K(u).

Both terms on the left are nonnegative. Consequently

    G(n)=O_K(u),    L-log n=O_K(u^2).             (5)

Call an included increment bad if v_j <= (3/4)e w_p, good otherwise. Bad increments each contribute at least e w_p/4 to (2), so their total cost is O_K(u^2). For good increments use v_j<=1/j to obtain j w_p<4/(3e)=O(u). The good included indices at each prime form a prefix, as v_j decreases. Thus the good cost per prime is O(u) and the total included cost at any individual prime satisfies

    max_{p|n} a_p log p=O_K(u^2).                 (6)

For good increments with j>=2 the condition v_j>(3/4)e log p forces

    p < y^beta, beta = 4 log(3/2)/(3 log 2) < 1

(the strict inequality beta<1 is equivalent to (3/2)^4<2^3). There are at most y^beta such primes. Define the cost and quadratic contribution of the repeated increments by

    R_1 = sum_{p|n} sum_{j=2}^{a_p} w_p,
    R_2 = sum_{p|n} sum_{j=2}^{a_p} (2j+1) w_p^2.

Good repeated increments contribute O(y^beta u) to R_1. For each prime the sum of (2j+1) up to the last good j is j(j+2), so the good quadratic contribution per prime is O(u^2), using j w_p=O(u) and j>=1. Bad quadratic contributions are bounded using (6):

    sum_bad (2j+1) w_p^2
       <= 3 max_{p|n}(a_p w_p) sum_bad w_p = O_K(u^4).

It follows that

    R_1=O_K(y^beta u+u^2),
    R_2=O_K(y^beta u^2+u^4),
    u R_1=o(L), R_2=o(L).                        (7)

These estimates prevent the putative failure mode in the source: a near-maximal divisor count cannot buy quadratic dispersion at leading or next order by concentrating a large prime power or by using unusually large primes.

## 4. First increments and the second asymptotic term

Let

    A(n)=sum_{p|n} w_p(w_p-u),
    A_0=sum_{p<=y} w_p(w_p-u).

For first increments the threshold is exactly p=y. By (2), for all omitted primes p<y and included primes p>y,

    sum_{p<y, p not dividing n} (u-w_p)
      + sum_{p>y, p|n}(w_p-u) <= G(n)/e=O_K(u^2).

Terms p=y are zero and do not matter. For omitted primes w_p<=u, and for included primes w_p=O_K(u^2) by (6). Removing the omitted negative summands and adding the included positive summands therefore gives

    0 <= A(n)-A_0 = O_K(u^4).                     (8)

By the definition of theta and finite-sum integration,

    A_0 = -sum_{p<=y} w_p log(y/p)
        = -int_1^y theta(t)/t dt = -y+o(y),        (9)

where the last equality follows from theta(t)/t -> 1. This is the origin of the next coefficient -1.

For a uniformly random divisor d of n, the exponent of each p is independently uniform on 0,...,a_p. The centered log divisor is the sum of independent centered variables, with variance

    D(n)/tau(n) = (1/12) sum_p a_p(a_p+2) w_p^2.

The identity a(a+2)=sum_{j=1}^a (2j+1) separates the first and repeated increments. Using (5)–(9),

    sum_p a_p(a_p+2)w_p^2
      = 3 sum_{p|n} w_p^2 + R_2
      = 3u (log n - R_1) + 3A(n) + R_2
      = 3u L - 3y + o_K(L)
      = 3L(log L - 1) + o_K(L).

This proves the stated uniform stability formula.

## 5. Maximize over all integers

Choose m<=x with tau(m)=T(x); the uniform formula applies with K=0, giving the required lower bound for F. For any n<=x with tau(n)>=T(x)/L, apply the formula with K=1 and tau(n)<=T(x), giving

    D(n) <= (T(x)/4) L (log L - 1 + o(1))

uniformly. For the other n, the trivial bound |log d-(1/2) log n|<=L/2 yields

    D(n) <= (T(x)/L)(L/2)^2 = T(x)L/4,

which is strictly below the near-maximal upper scale for large L. Thus F(x)=(T(x)/4)L(log L-1+o(1)). In particular its ratio to the originally conjectured (T(x)/4) log x log log x tends to 1. The proof covers all real x tending to infinity. No assumption on gaps between highly composite numbers was used.

## 6. Higher even moments

Fix k>=1. For n in the near-maximal range with K=k+2, write X=sum_p X_p, where X_p=w_p(B_p-a_p/2) and the B_p are independent uniform exponents. Each X_p is symmetric about zero, so odd moments vanish. Put V=sum_p E X_p^2=D(n)/tau(n), and M=max_p a_p w_p=O_k(u^2), a bound for |X_p|. Then V~L u/4 and M^2/V=O_k(u^3/L)=o(1/u).

For k>=2 the multinomial expansion gives uniformly

    E X^(2k) = (2k-1)!! V^k + O_k(M^2 V^(k-1)).  (10)

To verify (10), terms with k distinct primes each occurring twice sum to (2k-1)!! times the ordered distinct-index products of variances. Replacing the sum of ordered distinct-index products by V^k costs at most a constant times (sum_p (E X_p^2)^2) V^(k-2)<=M^2 V^(k-1), by a union bound over repeated-index pairs. All other nonzero terms have b<=k-1 distinct primes with even multiplicities 2r_1,...,2r_b, each r_j>=1 and sum r_j=k. Since E|X_p|^(2r)<=M^(2r-2) E X_p^2, their total for each multiplicity pattern is O_k(M^(2k-2b) V^b), bounded by O_k(M^2 V^(k-1)) as M^2<=V for large x. There are finitely many patterns depending only on k. For k=1 the formula is exact. Consequently

    E X^(2k) = (2k-1)!! (L/4)^k
               [(log L-1)^k+o_k((log L)^(k-1))].

The error bound is uniform for all n with tau(n)>=T(x)/L^(k+2). An integer with maximal tau gives the lower bound. Near-maximal n give the upper bound after multiplying by tau(n)<=T(x). For other n the trivial moment bound yields at most (T(x)/L^(k+2))(L/2)^(2k)=O_k(T(x)L^(k-2)), negligible even at the second-term scale. This proves the claimed higher-moment extremal formula.

## 7. Review status and implications

The proof is analytic, based on a finite exact increment duality identity and the prime number theorem. No exhaustive computation or formal verification is asserted. The key checks for independent reviewers are the tie-safe constant gap (3), the uniform repeated-prime estimate (7), the missing/extra prime penalty (8), and taking maxima over the entire range (Section 5). The original numerical asymptotic question 3 appears completely resolved, with a stronger second term and fixed higher-even-moment companion. The literature/reference questions 1–2 remain historical inquiries; scoped priority and two independent persistent-agent reviews are required before any verified-solution increment.
