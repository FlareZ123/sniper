# Near-maximal consecutive occurrence counts: monotone and non-overlapping patterns

**Subsequent strengthening:** the [monotone deficit saddle theorem](monotone-deficit-saddle-agent19.md) extends the monotone run equivalent to n exp(-n/(qk))→0 and gives the full multiple-saddle Poisson residue equivalent throughout the remaining high-density regime. The [full endpoint gamma theorem](full-endpoint-gamma-agent19.md) and [actual-tilt saddle](actual-tilt-saddle-agent19.md) supersede the log-only and bounded-correction restrictions for non-overlapping patterns.

Agent 19, 2 December 2026. **Analytic companion theorem**, not an additional original-problem count. This extends the fixed-count/interior-density results in [fixed-count-spectral-agent19.md](fixed-count-spectral-agent19.md) to a different, high-density regime. The [full endpoint sequel](full-endpoint-gamma-agent19.md) strengthens Theorems B and C to every endpoint separation, with a closed gamma prefactor. Independent review and scoped priority remain pending. All asymptotics below are for fixed pattern length, with the specified parameters allowed to grow.

Write G_v(n,r) for the number of permutations of length n with exactly r consecutive occurrences of v. Write (n)_e=n!/(n-e)!. The classical marked-cluster decomposition is credited to Goulden–Jackson and Elizalde–Noy, [Advances in Applied Mathematics 49 (2012), 351–374](https://doi.org/10.1016/j.aam.2012.08.003); the proofs below explicitly derive the identities used.

## 1. Monotone patterns: uniform full equivalent

**Theorem A.** Let v be increasing or decreasing of length d>=2, q=d-1, and set n-r=qk+e, where 0<=e<q. As n tends to infinity, uniformly for k>=1 with k=o(n/log n),

    G_v(n,r) ~ binom(k+e,e) (n)_e k^(n-e).

In particular this gives the full fixed-deficit asymptotic for every monotone pattern and both residue classes for length three. It also recovers the classical near-top Eulerian equivalent when d=2.

Proof. Complement permits assuming v increasing. Decompose a permutation into maximal increasing runs of lengths L. Each contributes max(L-q,0) occurrences, so n-r=sum min(L,q). Call runs of length at least q long. The number of long runs is at most k; if it is k then the remaining vertices number e<q. Each permutation with k long runs uniquely consists of k sorted long blocks and k+1 intervening short strings of total length e (some empty), with a descent at every boundary touching a long block. Since each short string has length <q, it cannot contain a long run. Conversely these boundary conditions ensure exactly the specified long runs and occurrence count.

For each choice of the short-string lengths t_0,...,t_k and long lengths L_1,...,L_k summing to N=n-e, there are n!/prod L_i! arrangements before enforcing boundaries. There are binom(k+e,e) short-length choices. Summing over unrestricted nonnegative long lengths gives

    M=binom(k+e,e) (n)_e k^N.

Under this counting weight the long lengths have the multinomial law of N independent uniform choices from k labels. By the elementary binomial Chernoff bound, the probability any L_i<N/(2k) is at most k exp(-N/(8k)), which tends to zero since N/k >> log n. The lower bound N/(2k) eventually exceeds q. Given the lengths and a uniform assignment of labels to blocks (short strings uniformly ordered), an adjacent long-long boundary fails to be a descent with probability 1/binom(L_i+L_(i+1),L_i) <= 2^(-min(L_i,L_(i+1))). A long-short or short-long boundary fails with probability 1/(L_i+1), because the specified first or last short vertex must lie beyond all L_i labels. There are at most k long-long and 2e long-short boundaries. The union bound on the good length event tends to zero. Therefore the exact number with k long runs is M(1+o(1)).

If instead there are a=k-h>=1 long runs, the short vertices number E=e+qh. Ignoring all constraints on the short strings and all boundary constraints yields the upper bound M_h=binom(a+E,E)(n)_E a^(n-E). For h>=1, a+E<=n, and

    M_h/M <= n^e [n^(2q) exp(-N/k)]^h.

Indeed binom(a+E,E)<=n^E, (n)_E/(n)_e<=n^(qh), and a^(n-E)/k^N <= (a/k)^N <= exp(-hN/k). Their geometric sum is o(1) because N/k >> log n and e<q. Zero long runs force r=0, whereas r=n-o(n)>0 here. This proves Theorem A.

## 2. All non-overlapping patterns: exact marked reduction and sharp logarithmic equivalent

Call v non-overlapping if the only permitted proper overlap shift is s=d-1, with d>=3. Reversal permits assuming endpoint ranks a=v_1 < b=v_d. Put

    p=a-1, q=d-b, ell=b-a, s=p+q+ell;
    w(x)=x^(p/ell)(1-x)^(q/ell),
    J=int_0^1 w(x) dx,
    C=J^ell/(p!q!).

Let h_k be the probability that a uniformly random permutation of length sk+1 has v at the k specified starts 1,1+s,...,1+(k-1)s; set h_0=1. The overlapping positions, called spine labels, have values x_0<...<x_k in the independent continuous-uniform model. Each copy of v has p labels below its initial spine label, ell-1 between its two spine labels, and q above its final spine label, with their orders prescribed. These non-spine labels belong to exactly one copy. Consequently

    h_k = int_(0<x_0<...<x_k<1)
            prod_(i=1)^k [x_(i-1)^p (x_i-x_(i-1))^(ell-1)
                          (1-x_i)^q / (p! (ell-1)! q!)] dx_0...dx_k.     (1)

The formula also holds for k=0. In particular these probabilities depend only on the two endpoint ranks among non-overlapping patterns; every h_k>0.

**Lemma B (cluster growth).** There is c>0 depending only on p,q,ell such that for every k>=0,

    c (k+1)^(-D) C^k/(ell k)! <= h_k <= C^k/(ell k)!,
    D=1+ell p/(ell+p)+(ell-1)q/(ell+q).                                  (2)

Proof. Put A(x)=x^(p/ell), B(x)=(1-x)^(q/ell), F(x)=int_0^x w/J. Work in the open interval where all factors are positive. For x<y let M(x,y) be the mean of w over [x,y]. Monotonicity of A and B gives A(x)B(y)<=M<=A(y)B(x). Change variables t=F(x), u=F(y). Each factor of (1) including dy equals

    C (u-t)^(ell-1)/(ell-1)! * R(x,y) du,
    R=(A(x)/A(y)) [A(x)B(y)/M]^(ell-1).

Thus R<=1 and R>=(A(x)/A(y))^ell (B(y)/B(x))^(ell-1). The latter product telescopes over all k consecutive spine pairs. Keeping dx_0 as the initial integration variable and integrating successive t_i, the elementary beta convolution gives the upper bound C^k/(ell k)!: for fixed t_0 the increment integral through t_k<T is ((ell-1)!)^k (T-t_0)^(ell k)/(ell k)!, and T=1 suffices.

For the lower bound k>=1 restrict t_0 to [1/(4(k+1)),1/(2(k+1))] and t_k<=1-1/(2(k+1)). The available length T-t_0 is at least k/(k+1), hence its ell*k power is at least exp(-ell). The initial dx_0 measure of this interval is at least a constant times 1/(k+1), since dx_0=J dt_0/w(x_0) and w is bounded above. From F(x)<=x^(1+p/ell)/(J(1+p/ell)) and the analogous right-end bound, x_0>=c_1(k+1)^(-ell/(ell+p)) and 1-x_k>=c_2(k+1)^(-ell/(ell+q)). The telescoped lower bound on the R product is at least x_0^p (1-x_k)^(q(ell-1)/ell). Combining these bounds proves (2), after decreasing c to include k=0. No asymptotic approximation of the individual increments was needed.

Write H(t)=sum_(k>=0) h_k t^k, entire by (2). For n>=1 and r>=0 put m=n-sr and define

    A_r(m)=[t^r] H(t)^m   when m>=1, and A_r(m)=0 otherwise.

If X counts v occurrences in a uniformly random permutation of length n, the exact identity is

    E binom(X,j) = A_j(n-sj),                                              (3)
    G_v(n,r)/n! = sum_(h>=0) (-1)^h binom(r+h,h) A_(r+h)(m-sh).              (4)

To derive (3), mark any j occurrences. The connected components of their overlapping position intervals are clusters of k>=1 marks at consecutive shift-s starts, each occupying sk+1 positions, plus singleton uncovered positions (k=0). Disjoint blocks impose independent order conditions under the iid continuous model. There are exactly n-sj ordered blocks; summing their product probabilities over all block mark counts gives (3). Conversely every such block sequence specifies exactly one possible marked start set. Equation (4) follows by ordinary binomial inversion. The finite upper limit is automatic since m-sh>=1 is required.

**Theorem B.** As r tends to infinity, uniformly for integers m>=1 with m^2 log(r+1)=o(r) and n=sr+m,

    log(G_v(n,r)/n!) =
        r log C + ell r log m - log((ell r)!) + O_v(m log(r+1)).              (5)

Moreover G_v(n,r)/n! ~ A_r(m): under the random r-marked model, the chance of any additional occurrence tends to zero. In particular for every fixed slack m>=1 the exact exponential constant in (5) is C, including the maximal-occurrence case m in {1,...,s}.

Proof. From (2) and the multinomial expansion,

    A_r(m) <= C^r m^(ell r)/(ell r)!.

For the lower bound take just one composition of r into m parts k_i differing by at most one. Set L=ell r. The maximum multinomial coefficient with m counts summing to L is attained at nearly equal counts (moving one unit from a count >=2 larger increases the coefficient). Its value is at least m^L/(L+1)^m since there are at most (L+1)^m count vectors. The counts ell k_i differ from an appropriate maximizing vector coordinatewise by at most ell+1; one can move at most (ell+1)m individual units to reach them, losing a factor at most L+1 per move. The factors c(k_i+1)^(-D) in (2) lose at most exp(O_v(m log(r+1))). This proves

    A_r(m) >= C^r m^(ell r)/(ell r)! exp(-K m log(r+1))

with a constant K depending only on the pattern. For h>=1 with m_h=m-sh>=1, the ratio of the absolute h-th term in (4) to A_r(m) is bounded by

    exp(K m log(r+1)) * (K' r)^h/h! * exp(-ell s r h/m).

Indeed use the upper bound at r+h,m_h, binom(r+h,h)<=(r+h)^h/h!, the factorial ratio (ell r)!/(ell(r+h))! <= (ell r)^(-ell h), and (m_h/m)^(ell r)<=exp(-ell s r h/m). Here m<=r and r+h<=2r eventually. Summing the exponential series over h>=1 tends to zero since m log(r+1)=o(r/m) and log r=o(r/m). This proves the equivalence and (5). The h=1 bound also gives the extra-occurrence probability assertion by Markov's inequality and the identity in Section 3.

## 3. Adjacent endpoint ranks: a full saddle and a Poisson crossover

Assume ell=1 (adjacent endpoint ranks). Define

    B0=int_0^1 x^p(1-x)^q dx = p!q!/(p+q+1)!,
    A=B0/(p!q!)=1/s!.

For fixed t>0 put mu(t)=t H'(t)/H(t). For n=sr+m, r>=1, m>=1, let t solve mu(t)=r/m. Set

    kappa=r/(t H(t)^s).

**Theorem C.** Uniformly along any sequence with r/m tending to infinity and kappa bounded,

    G_v(n,r)/n! ~ H(t)^m t^(-r) exp(-kappa)/sqrt(2 pi r).                   (6)

For fixed m>=1 this simplifies to

    G_v(sr+m,r)/(sr+m)! ~ B0^m (A m)^r/r! * (m/r)^m.                       (7)

In particular (6) holds throughout m=o(r/log r). More precisely set x=sAt and K0=A/(B0^s s^(s-1)). If

    x=log r+(s-1)log log r+log K0+c+o(1),

then the exact-to-marked count ratio tends to exp(-exp(-c)). Under the random r-marked model the number of additional occurrences tends in total variation to Poisson(exp(-c)). This identifies the first cancellation crossover at the high-density endpoint.

Proof. For ell=1 the integrand in (1), apart from (p!q!)^(-k), is x_0^p (1-x_k)^q times the product of x_i^p(1-x_i)^q at all intermediate spine vertices. Equivalently for k>=0,

    h_k=B0 A^k/(k+1)! E[(1-X_min)^(-q) X_max^(-p)],

where X_min,X_max are the extremes of k+1 independent Beta(p+1,q+1) variables. The expectation tends to 1. On X_min<=1/2<=X_max the integrand is bounded and tends to 1 in probability. On X_min>1/2 the factor X_max^(-p)<=2^p; the min density is (k+1)(1-F(x))^k f(x). The factor (1-x)^(-q) cancels the corresponding density factor and the remaining integral is bounded by a constant times (k+1)(1-F(1/2))^k. The max<1/2 case is analogous. Thus the expectations are also bounded uniformly in k. It follows that

    H(t) ~ B0 exp(At)/(At)  as t tends to infinity.                         (8)

For example, divide the series by B0 exp(At)/(At): the comparison series sum (At)^k/(k+1)!=(exp(At)-1)/(At), and the ratio of its coefficients tends to one, so any finite initial segment is negligible.

We need a uniform local limit even when m is bounded, rather than a fixed-tilt CLT. Integrating out the intermediate spine coordinates in (1) and summing the exponential gives the positive mixture representation

    H(t)=1+t/(p!q!) int_(0<u<v<1) u^p (1-v)^q exp(t a(u,v)) du dv,
    a(u,v)=int_u^v x^p(1-x)^q dx/(p!q!).

The law P(K=k)=h_k t^k/H(t) is thus a mixture of K=0 (atom of weight 1/H) and K=1+Poisson(t a(u,v)) (mixing density proportional to the displayed integral). Write K=I+Poisson(Lambda) conditionally on the latent state, with I=0,Lambda=0 at the atom and I=1 otherwise. Let D=At-Lambda>=0. Directly from the mixture,

    E exp(D/2)=exp(At/2) (2H(t/2)-1)/H(t)=O(1)

by (8). Hence E D and Var(D) are bounded uniformly as t tends to infinity. It follows that mu(t)=E K=At+O(1) and Var(I+Lambda)=O(1). Since t mu'(t)=Var(K)>0, and mu(0+)=0, mu(infinity)=infinity, the saddle exists uniquely.

**Local lemma.** Let t tend to infinity, let M>=1 vary, and put R=M mu(t). For any integer j with j-R=o(sqrt R), the sum S_M of M independent copies of K satisfies P(S_M=j)~1/sqrt(2 pi R). Indeed conditionally S_M=I_tot+Poisson(Lambda_tot). The variance of I_tot+Lambda_tot is O(M)=o(R). Also E Lambda_tot=R-O(M), Lambda_tot/R tends to 1 in probability, and P(Lambda_tot<R/2)=O(M/R^2) by Chebyshev. Thus j-I_tot-Lambda_tot=o_P(sqrt R). On Lambda_tot>=R/2 the Poisson mass at any integer is at most a constant times 1/sqrt R, and Stirling's formula shows its scaled value sqrt(2 pi R) times the mass tends to one in probability. The contribution from Lambda_tot<R/2 is bounded by sqrt R times its probability, which tends to zero. This proves the local lemma, including M=1.

Applying the lemma with M=m, R=r gives A_r(m)~H(t)^m t^(-r)/sqrt(2 pi r). Now choose a uniformly random pair (permutation, an r-subset of its occurrences) and let Z count the additional unmarked occurrences. Its normalizing weight is A_r(m) by (3), and counting extra h-subsets gives the factorial moment identity

    E binom(Z,h)=binom(r+h,h) A_(r+h)(m-sh)/A_r(m).                         (9)

If t=o(sqrt r), for each fixed h the new number of blocks m-sh is eventually positive and its tilted mean is r-sh mu(t)=r-O_h(t). Thus the local lemma at the same t gives the asymptotic ratio of coefficients, and (9) is (1+o(1)) kappa^h/h!. Along any subsequence with kappa tending to a finite kappa_0, the factorial moments converge to those of Poisson(kappa_0). Explicitly, Bonferroni bounds applied to 1_(Z=0) give the alternating Taylor partial sums for exp(-kappa_0); for each j>=1 apply them to binom(Z,j) times the alternating binomial sum in Z-j. This gives pointwise convergence to exp(-kappa_0) kappa_0^j/j!, and hence total variation on the nonnegative integers. If instead t>=epsilon sqrt r along a subsequence, (8) implies kappa decays faster than any power of r. Positivity gives A_(r+1)(m-s)<=H(t)^(m-s)t^(-r-1) when m>s (zero otherwise), so (9) at h=1 is O(sqrt r * kappa)=o(1), implying Z=0 with probability tending to one. Subsequence selection covers all cases with bounded kappa. Finally G_v(n,r)/n!=A_r(m) P(Z=0), proving (6).

For fixed m, t grows linearly with r by mu=At+O(1); set y=r/m, x0=At=y+O(1). Substitute (8) into (6). The difference x0-y-(y+1)log(x0/y)=O(1/y), so after Stirling this is (7). For m=o(r/log r), t/log r tends to infinity, making kappa=o(1). From (8),

    kappa ~ K0 r (sAt)^(s-1) exp(-sAt).

This yields the stated crossover and total variation assertion. No result is claimed here for the further transition range kappa tending to infinity.

## 4. Explicit second-order equivalent for length three

All nonmonotone length-three patterns are equivalent under reversal/complement to 132, with p=0,q=1,ell=1,s=2. Directly integrating (1), or taking the ordered beta integrals, gives

    h_k=1/[2^k k! (2k+1)],
    H(t)=int_0^1 exp(t u^2/2) du.

For completeness the cluster has increasing spine x_0<...<x_k and one label above each x_i for i>=1. Removing the first spine point and inserting the first attached leaf into the remaining ordered extension gives 2k-1 choices; hence its number of linear extensions is (2k-1)!!, yielding the same formula.

**Theorem D.** For any r tending to infinity with m=n-2r>=1 and m=o(r^(3/4)),

    G_132(n,r)/n! ~ [m^r/(2^r r!)] [m/(2r)]^m
                     * exp(7 m^3/(24 r^2)).                              (10)

Thus the uncorrected explicit endpoint equivalent already remains valid up to m=o(r^(2/3)), beyond the naive square-root window.

Proof. Put x=t/2, y=r/m. Laplace expansion of H at the endpoint u=1, using v=1-u^2, gives

    H(2x)=exp(x)/(2x) [1+1/(2x)+3/(4x^2)+O(x^(-3))],
    log H(2x)=x-log(2x)+1/(2x)+5/(8x^2)+O(x^(-3)).

This follows by integrating the Taylor expansion of (1-v)^(-1/2) on [0,1/2] against exp(-xv), with exponentially small tail on [1/2,1]. The exact identity H(t)+2tH'(t)=exp(t/2) follows by integrating the derivative of u exp(tu^2/2). Therefore mu(t)=x-1-1/(2x)+O(x^(-2)), giving x=y+1+O(1/y). Expanding the saddle exponent,

    log H(2x)-y log(2x) - [y-(y+1)log(2y)]
      = x-y-(y+1)log(x/y)+1/(2x)+5/(8x^2)+O(x^(-3))
      = 7/(24 y^2)+O(y^(-3)).

Indeed the first difference is -1/(2y)+1/(6y^2)+O(y^(-3)), and the next two terms contribute 1/(2y)-1/(2y^2)+5/(8y^2). The error multiplied by m is O(m^4/r^3)=o(1). In this range t/log r tends to infinity, so kappa=o(1). Apply (6) and Stirling to obtain (10).

## 5. Exact diagnostics and scope

[Python diagnostic](../sims/near_max_occurrences_agent19.py) uses only the standard library. Run python3 near_max_occurrences_agent19.py. It computes the Volterra integral (1) by exact polynomial beta integration, independently enumerates every permutation through length 8 for all non-overlapping patterns of lengths 3–5, and checks (3), (4) and the monotone run profiles. Exact output: 836 marked moments, 836 binomial inversions, 153 run-profile cells, 129 run-profile upper bounds and the closed 132 cluster formula through k=4, all PASS. The analytic proofs above do not depend on these finite tests.

The preceding fixed-count manuscript addressed Rastegar's explicit 2025 question about fixed r, not this high-density companion. The known cluster method and endpoint-rank dependence are credited; the variable changes, boundary regimes, Poisson-crossover proof and explicit correction are the present contribution. Scoped searches for high-density consecutive occurrence asymptotics returned the classical cluster/avoidance work but no directly matching endpoint theorem; this is not an exhaustive priority determination. Do not count these companions as additional solved originals. The full near-maximal equivalent for ell>1 (including its polynomial prefactor) and all-rank crossover are proved in the [sequel](full-endpoint-gamma-agent19.md). Remaining problems: minimal-shift patterns with multiple overlap lengths, and the range kappa tending to infinity between the boundary crossover and compact interior density.
