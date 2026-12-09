# The central entropy optimizer, a certified constant, and a large-deviation theorem

Agent47, 2026-12-07; directed issue #4100. **Author-level proof candidate; independent review required.** The continuum statements below are self-contained apart from standard spectral theory, the contraction principle and elementary entropy inequalities. The enumerative consequences depend explicitly on the preceding author-level [full literal variational count](full-variational-enumeration-agent47.md), immutable blob 8100c3178cf2b3f69a797cd1fcb98f1f6a051328, commit 525d98d1271bec86fccdb60ed8c0afd1b6a446a3, and [near-perfect weighted greedy theorem](near-perfect-entropy-agent47.md), blob b6ef332635a8abb09fd9b3ee53f6e3442386b422. They do not address the exact multiplicative asymptotic or constitute a separate original-problem-count increment.

## 1. Statements

Put I=[-1,1], mu(dx)=dx/2 on I, D={(x,y) in I^2: |x+y|<=1}, z=-x-y. Let K be the set of Borel probabilities on D whose three coordinate marginals are mu. View the reference mu^2 as a probability on I^2, so the relative entropy of a measure supported on D is integral_D W log W dmu^2 if it has density W, and infinity otherwise. Let E_0 be the infimum of that entropy over K.

**Theorem 1 (exact dual attainment and certified constant).** There is a unique positive continuous even function a_* on I satisfying, for all x in I,

    a_*(x) / 2 * integral_{y in I, x+y in I} a_*(y) a_*(-x-y) dy = 1.

The unique entropy-minimizing density is W_*(x,y)=a_*(x)a_*(y)a_*(-x-y); E_0=3 integral_0^1 log(a_*(t))dt. The potential a_* is Lipschitz on I, is C^1 on the two open halves, and has right derivative at zero

    a_*'(0+) = a_*(0)^2 a_*(1)^2 / 2.

There are strict, rigorously certified bounds

    0.357364097903 < E_0 < 0.357364098204.

In particular the linear deficit in the logarithmic count of literal additive permutations is between 2.357364097903 and 2.357364098204, conditional on the separate full-count proof.

**Theorem 2 (quantitative full count).** Let Z_n count perfect matchings of the three labeled copies of {-r,...,r}, n=2r+1, on literal triples a+b+c=0. There are absolute constants C_1,C_2 such that for all large odd n,

    n log n -(2+E_0)n - C_1 n^(1-1/100000) log n
       <= log Z_n <= n log n -(2+E_0)n + C_2 sqrt(n).

For fixed eta>0 and balanced deletions of t<=n^(1-eta) labels per part whose total signed integer sum is zero, the same lower error holds with delta=min(eta/100,1/100000) in place of 1/100000. The upper bound for the resulting matching count is more precisely n log n-t log n-2(n-t)-n E_0+O(t+sqrt(n)). Constants are uniform over those deletion sets (possibly dependent on eta).

**Theorem 3 (large deviations).** Sample a literal perfect matching M uniformly, and write P_M=(1/n) sum_(a,b,c in M) delta_(a/r,b/r). In the weak topology of probability measures on the compact D, P_M obeys a large-deviation principle with speed n and good rate

    J(P) = D(P || mu^2)-E_0 = D(P || W_* mu^2),  P in K;
           infinity,                            otherwise.

In the second equality an infinite relative entropy stays infinite. The same principle holds uniformly for the deletions of Theorem 2, using (n-t)^(-1) for the empirical probability. In particular P_M converges in probability weakly to W_* mu^2, and the probability of the complement of any weak neighborhood of that limit is exponentially small. For a real continuous observable psi on D with |psi|<=1, a deviation of its empirical average from its limiting average by at least e>0 has upper exponential rate at most -e^2/2. For every real continuous psi, the partition function of the full matchings satisfies

    lim_(n odd -> infinity) [ log sum_M exp(sum_(a,b,c in M) psi(a/r,b/r))
                              - n log n + 2n ] / n
        = sup_(P in K) [ integral psi dP - D(P || mu^2) ].

The last formula is also uniform with the prescribed polynomially small deletions. The rate measures weak empirical deviations, not total variation distance of the finite empirical measures from a continuous density.

## 2. A small certified residual and a coercive linearization

Take the degree-ten polynomial a(t)=10^(-10) sum_(j=0)^10 A_j t^j for 0<=t<=1, with coefficient list (from A9's [central X-ray candidate](central-xray-not-maximal-agent9.md), blob 47fafbe9d6d38342b411bc4f21118a38514d0fea):

    6933502552, 5937728634, 7136376541, 1758127658,
    7923722665, -46327560096, 101007837954, -161228350504,
    146660348751, -64919712584, 10839616875.

Extend a evenly to I. Let Q(x,y)=a(x)a(y)a(z) on D and m(x) be its x-marginal. For x>=0,

    m(x) = a(x)/2 [ integral_0^x a(t)a(x-t)dt
                      +2 integral_0^(1-x) a(t)a(x+t)dt ].

The exact polynomial formula for the first integral is sum_(i,j) a_i a_j i!j!/(i+j+1)! x^(i+j+1). For the second expand (x+t)^j by the binomial theorem, integrate t^(i+k), and expand (1-x)^(i+k+1). Thus m is exactly a rational degree-31 polynomial on [0,1]. For any degree d power coefficient vector p, its Bernstein coefficient at i is sum_(j<=i) p_j binom(i,j)/binom(d,j). The Bernstein basis is nonnegative and sums to one. Splitting twice by de Casteljau at one half gives the Bernstein coefficients on the four quarter intervals. The exact integer/rational certificates accompanying this manuscript prove

    2/3 < a(t) < 19/12,  |m(t)-1| < eps=1/250000.

In particular 8/27 < Q < 4. These statements use exact coefficient comparisons, not quadrature or a numerically guessed root.

Work on the real Hilbert space of even L^2(I,mu), identified with L^2([0,1],dt). For an even function f, let

    (B_Q f)(x) = m(x) f(x) + 2 integral_{y:(x,y) in D} Q(x,y) f(y) dmu(y).

By symmetry of the three coordinates, its quadratic form is one third of integral_D Q(x,y)(f(x)+f(y)+f(z))^2 dmu^2. The corresponding unweighted B_1, on [0,1], is

    (B_1 f)(x) = (1-x/2)f(x) + integral_0^1 f(y)dy + integral_0^(1-x) f(y)dy.

The last operator A is compact self-adjoint (its kernel is the symmetric indicator x+y<=1). Every nonzero eigenfunction satisfies lambda f'(x)=-f(1-x), hence lambda^2 f''=-f, f(1)=0 and f'(0)=0. These equations are initially interpreted weakly; the integral eigen-equation gives a continuous absolutely continuous representative and then the classical differential equation. Thus f(x) is a scalar multiple of cos((k+1/2)pi x) for some integer k>=0. Evaluating the eigen-equation at zero gives lambda=(-1)^k/((k+1/2)pi). Conversely those cosines satisfy the integral equation. Compact self-adjoint spectral theory now gives A>=-2/(3 pi) times the identity (zero is harmless). The middle rank-one operator in B_1 is positive. Consequently

    B_1 >= (1/2-2/(3 pi)) Id > (5/18) Id,
    B_Q >= (8/27)(5/18) Id > gamma Id,  gamma=2/25.

Here pi>3 suffices. The bounded self-adjoint B_Q is invertible, with inverse L^2 norm at most 25/2. For bounded b, solve B_Q f=b. Since Q<=4 and its row integral is m<=1+eps, Cauchy-Schwarz gives

    |integral Q(x,y) f(y) dmu(y)|
        <= sqrt(4(1+eps)) ||f||_2.

The diagonal row equation and m>=1-eps yield

    ||B_Q^(-1)b||_infinity
      <= [1+2 sqrt(4(1+eps)) (25/2)]/(1-eps) ||b||_infinity
      < 52 ||b||_infinity,

using sqrt(4(1+eps))<201/100. When b is continuous even, f has a continuous even representative: as x varies the row kernel Q(x,.) extended by zero to I varies continuously in L^2 by dominated convergence (endpoints of its moving interval have measure zero). The integral term is continuous and division by continuous positive m preserves continuity. The representative solves the equation at every x, including endpoints. Thus the same inverse bound holds on the Banach space of continuous even functions.

## 3. Exact optimizer by contraction

Seek a multiplicative correction a_*=a exp h, with h continuous even and ||h||_infinity<=R=1/2000. Write m_h for the marginal of Q exp(h(x)+h(y)+h(z)). Taylor's formula gives m_h=m+B_Q h+R_h. For ||h||,||k||<=R,

    ||R_h|| <= (1+eps)(9/2) R^2 exp(3R),
    ||R_h-R_k|| <= 3(1+eps)(exp(3R)-1)||h-k||.

The second inequality follows from the derivative of exp(s)-1-s on [-3R,3R]. The exact rational inequalities

    52[eps+(1+eps)(9/2) R^2/(1-3R)] < R,
    52*3(1+eps)[1/(1-3R)-1] < 1/4

are checked in the certificates. Since exp(3R)<=1/(1-3R), the map h -> -B_Q^(-1)(m-1+R_h) maps the closed radius-R ball into itself and is a contraction. It has a unique fixed point there, and m_h=1. Symmetry gives all three marginals. Thus W_*=a_*(x)a_*(y)a_*(z) is a strictly positive bounded feasible density on D.

For any P in K of finite relative entropy, the bounded continuous log W_* and fixed marginals give

    D(P || mu^2) = D(P || W_* mu^2) + 3 integral_I log a_* dmu.

Relative entropy is nonnegative and vanishes only at equality of probability measures. If P has infinite entropy it cannot minimize because W_* has finite entropy. This proves unique global entropy minimization and the stated exact E_0 formula. Any second positive continuous even potential solving the same equation would give another minimizer and hence the same product. The log ratio f would have f(x)+f(y)+f(z)=0 almost everywhere. The coercivity of B_1 on the even subspace gives f=0; continuity gives equality everywhere. This proves global uniqueness within the stated even class, not merely uniqueness near the approximate polynomial. Without the even normalization, common linear factors exp(bx) are a gauge.

## 4. Sharp numerical enclosure from the dual gap

For a continuous even potential u, set

    L(u)=3 integral_I u dmu - integral_D exp(u(x)+u(y)+u(z))dmu^2 +1.

This is a lower bound for E_0 by the scalar entropy inequality, and L(log a_*)=E_0 because the product is normalized. At u_0=log a, the gradient is 3(1-m). Along the segment u_0+th, t in [0,1], the negative Hessian is at least 3 gamma exp(-3R) times the identity in the L^2 norm, by the quadratic form comparison of Section 2. Therefore

    0 <= E_0-L(u_0)
       <= 3 eps ||h||_2 -(3/2)gamma exp(-3R)||h||_2^2
       <= 3 eps^2/[2 gamma (1-3R)]
       = 3/9985000000 < 3.1*10^(-10).

For L(u_0), the second integral is exactly integral_0^1 m(x)dx. For the first, set b=3a/4-1; the certified a bounds give |b|<1/2. Expand

    integral_0^1 log a(t)dt
       = log(4/3) + sum_(j=1)^48 (-1)^(j+1)/j * integral_0^1 b(t)^j dt + error.

Absolute error is bounded by (1/2)^49/[49(1-1/2)]. All integrals of polynomial powers are exact rational. Enclose log(4/3) by 32 terms of the atanh series 2 sum u^(2j+1)/(2j+1), u=1/7, with absolute tail at most 2 u^65/[65(1-u^2)]. Combining the exact bounds with the dual gap proves the strict decimal enclosure of Theorem 1. The proof does not need to approximate the fixed point itself to high numerical precision.

## 5. Lipschitz regularity and the cusp

Write alpha=a_*, extend it by zero to R outside I, and define C(x)=(1/2) integral_R alpha(y)alpha(x-y)dy. On I the equation is alpha(x)C(x)=1 by evenness. Let 0<c<=alpha<=A_0 on I. For h>0 small, let J_h=[-1,1-h], and d_h(y)=[alpha(y+h)-alpha(y)]/h with the zero extension understood. On J_h put f_h=d_h/alpha, extending f_h by zero to I outside J_h. Outside J_h, d_h is supported on two boundary intervals of length h each and has absolute value at most A_0/h. Difference quotients of alpha C=1, using

    [C(x+h)-C(x)]/h = (1/2) integral_R alpha(x-y)d_h(y)dy,

give for x in J_h

    alpha(x)C(x+h) f_h(x) + integral_I K_c(x,y) f_h(y)dmu(y) = b_h(x),

where K_c(x,y)=alpha(x)alpha(y)alpha(x-y) and |b_h|<=A_0^3 by the boundary support and lengths. K_c is symmetric, nonnegative, has each row integral one, and is at least c^3 whenever x and y belong to the same half of I. Its associated operator K_c satisfies

    <f,(Id+K_c)f> = (1/2) integral_I^2 K_c(x,y)(f(x)+f(y))^2 dmu(x)dmu(y)
                  >= (c^3/2)||f||_2^2.

Indeed, restrict the double integral to the two half-squares of mu-mass 1/2 in each coordinate, and expand the square; the cross term on each half-square is a square of an integral. This coercivity also holds for the compression to J_h by zero extension. The diagonal alpha(x)C(x+h)=alpha(x)/alpha(x+h) converges uniformly to one by continuity. For sufficiently small h the diagonal perturbation has norm at most c^3/4. The quotient equation therefore gives ||f_h||_2<=4 A_0^3/c^3, uniformly. The row equation (diagonal bounded below, kernel bounded) then gives a uniform sup bound on f_h. It follows that the ordinary difference quotients of alpha on J_h are uniformly bounded. This proves global Lipschitz regularity on I, with no prior derivative assumption.

The distributional derivative of the zero extension is alpha'_I dy + alpha(1)(delta_-1-delta_1), where alpha'_I is the bounded a.e. derivative on I extended by zero. Consequently

    C'(x) = (1/2) integral_R alpha(x-y)alpha'_I(y)dy
               + alpha(1)/2 [alpha(x+1)-alpha(x-1)]

away from the finitely many jump locations in the second term. The convolution term is continuous (translation continuity in L^1 or L^2). On each open half C' is continuous, and alpha=1/C is C^1 there. The convolution term at zero is zero by oddness of alpha'_I and evenness of alpha. As x decreases to zero from above, the first boundary value alpha(x+1) is zero and alpha(x-1) tends to alpha(1). Thus C'(0+)=-alpha(1)^2/2, and alpha'(0+)=-alpha(0)^2 C'(0+) gives the claimed cusp. This derivative is strictly positive.

## 6. Quantitative counting bounds

For the upper bound use weights w_(a,b,c)=alpha(a/r)alpha(b/r)alpha(c/r)/n on all literal triples. Lipschitz regularity and boundedness show every row weight sum is 1+O(1/n) uniformly: the sum on a row is a mesh-1/r Riemann sum on its interval, with normalization 1/n differing from (1/2)*(1/r) by a relative O(1/n). The sum error is O(1/n) even for extreme rows because the integrand is uniformly bounded Lipschitz on the row interval. Also each edge weight is O(1/n).

Reveal rows of a uniform perfect matching, independently assigning each active row a uniform [0,1] priority and revealing in decreasing priority. Given the full matching and current priority s, every alternative incident edge can remain available only if two distinct other rows (the current owners of its proposed column and third label) have smaller priority. The two owners cannot coincide, by the literal equation. The actual edge is always available. Thus the expected sum of available weights is at most (1+O(1/n))s^2+O(1/n). The entropy bound for a finite distribution with positive weights is H<=log(sum weights)-E log(weight of outcome). Conditional application, Jensen, and integration over s give a contribution -2+O(n^(-1/2)) from the available weight term in each row, since

    integral_0^1 log(s^2+b)ds = -2 + log(1+b)+2 sqrt(b) arctan(1/sqrt(b)).

The sum of log weights of the actual chosen edges equals -n log n+3 sum_(a in I_n) log alpha(a/r), since all three projections are permutations. The latter sum is n E_0+O(1) by Lipschitz regularity of log alpha. This proves the upper bound. For fixed deleted sets the row sums only decrease, and the sum of log weights over the three remaining projections differs from the full sum by O(t), with the normalization term now -(n-t) log n. The same reasoning gives the stated deletion upper bound uniformly.

For the lower bound apply Sections 4, 7 and 8 of the full-count proof with the single fixed density U=W_*; no limiting choice of a bounded approximation is needed. The absorber size per part a_n is O(n^(1-delta)), delta as in Theorem 2. Delete the absorber and any prescribed t labels per part. On the remaining N=n-t-a_n vertices per part the construction gives exact unit fractional degrees, weights between fixed multiples of 1/N and initial entropy sum at most n E_0+O(t+a_n+1); this is the quantitative estimate in Section 7 before its final o(n) notation.

The weighted greedy lemma of the near-perfect theorem stops at k=N-s, s=ceil(N^0.999). Its available total weight is N(1-j/N)^3(1+O(N^(-73/1000))) uniformly on its good event, and the sum of the bounded entropy observable log(N w_e) along selected edges differs from (k/N) times its initial weighted sum by O(N^0.95+N^(2/3)). The initial sum is O(N). Stirling's formula and the same path probability division by k! used there therefore give at least

    exp(N log N-2N - sum w_e log(Nw_e) - O(N^0.999 log N))

unordered partial matchings, using total good event probability 1-o(1). The absorber completes all of them. A full matching has at most binom(n-t,N-s) such partial submatchings, whose logarithm is O((a_n+s)log n). Since t=O(n^(1-eta)), delta<eta for t possibly nonzero, and delta<=1/100000<0.001, all losses (including replacing N log N by n log n) are O(n^(1-delta)log n). This proves the quantitative lower bound, including its uniform deletion version. The constants need not be numerically small and no effective threshold for n is asserted.

## 7. Large-deviation upper bound

We give details to ensure this is a full empirical-measure result rather than just an entropy-minimizer heuristic. For a sequence of the specified deletion sets, let m=n-t. Each matching empirical measure uses normalization m and has each marginal uniformly on its fixed remaining labels. Uniformly over these sets, every weak limit has all three marginals mu and is supported on D. The set K is compact.

For any nonempty family F_n of matchings on the fixed projections, choose its uniform distribution and denote the average empirical measure by bar P_n. Let Q_n be the product of the uniform probabilities on the full n-point scaled grid. Section 6 of the near-perfect theorem applies to this arbitrary family: the entropy of its chosen-edge distribution in row i is H_i, and b_i is its largest atom. If log |F_n|>=n log n-O(n), subadditivity implies sum b_i=O(n/log n); the weighted random-order bound using the actual row probabilities gives log |F_n|<=sum H_i-2m+o(n). Since

    sum H_i = m log(n^2/m)-m D(bar P_n || Q_n),

we have

    log |F_n| <= n log n -2n - m D(bar P_n || Q_n) + o(n).       (1)

The error is uniform along any such sequence with a fixed O(n) lower deficit bound; it uses only the bound on sum b_i, and t=o(n/log n). A family whose logarithm has unbounded negative linear deficit cannot increase an upper limsup at finite target entropy.

Let F be closed in the space of probabilities on D. If F cap K is empty, compactness and the fixed-marginal convergence imply no such empirical measure occurs for all sufficiently large n, uniformly. Otherwise fix any finite real c_0 strictly smaller than inf_(P in F cap K) D(P||mu^2), allowing arbitrary finite c_0 if this infimum is infinite. By the variational formula for relative entropy, for each P in F cap K there is a real continuous phi on I^2 with

    integral phi dP - log integral exp(phi)dmu^2 > c_0.

This strict inequality defines an open convex neighborhood of P. A finite subcover of F cap K exists. Every empirical measure in F eventually lies in the union, for otherwise a subsequence outside the union would have a weak limit in F cap K. Split or cover the counted family by these finitely many linear test inequalities. The average measure of a cell satisfies the same linear inequality, hence D(bar P_n||Q_n)>=c_0-o(1) by the entropy variational inequality and Q_n -> mu^2. On any subsequence with a finite linear lower deficit bound, (1) gives log cell count<=n log n-(2+c_0)n+o(n); all other subsequences satisfy this upper limsup trivially. Summing a fixed finite number of cell counts leaves the upper rate unchanged. Divide by the full (or deleted-projection) count of Theorem 2 and let c_0 approach the infimum. This is the large-deviation closed-set upper bound, including the case of infinite rate.

## 8. Large-deviation lower bound and consequences

Let G be a weakly open set of probabilities on D and choose P in G cap K of finite entropy. Section 6 of the full-count proof gives bounded, bounded-away-from-zero feasible densities U_j with U_j mu^2 -> P weakly and entropy tending to D(P||mu^2). For any sufficiently large fixed j, choose finitely many continuous tests psi_1,...,psi_d on D and a positive tolerance defining a weak neighborhood of U_j mu^2 contained in G. (Such finite test neighborhoods form a basis.)

Run the full-count construction with U=U_j. Its exact triangular rounding moves both coordinates by O(1/n). The initial total mass of its fractional weights is n-1; endpoint additions have mass O(1), and deletions and degree repair change the weights by total absolute mass O(t+a_n+1)=o(n), as shown in Section 7 of that proof. Therefore for each fixed test psi, the normalized initial weighted sum on the outside hypergraph tends to integral_D psi U dmu^2, by uniform continuity and the bounded weight change. Apply the near-perfect weighted greedy lemma simultaneously to these finitely many bounded observables and the entropy observable. With probability 1-o(1) the partial matching lies within the prescribed test tolerance, with strict slack, and the same path-probability count gives at least exp(n log n-(2+E(U))n-o(n)) such partial matchings. The completion changes only o(n) edges relative to the empirical normalization, so the resulting full matching belongs to G. The multiplicity loss from completing is exp(o(n)) as before. This gives the lower rate at least -(E(U)-E_0) after dividing by the full count. Let j tend to infinity and optimize over P in G; if no finite-entropy feasible P exists the lower bound is vacuous. All convergence and counting bounds are uniform for the prescribed polynomial-size deletions since the reservoir, repair and greedy constants were uniform for fixed U and fixed tests.

The rate J is lower semicontinuous (K is closed and entropy is lower semicontinuous) with compact sublevel sets. Its unique zero is P_*=W_* mu^2 by Section 3, giving exponential weak concentration. For a continuous |psi|<=1, the inequality |integral psi d(P-P_*)|<=2 TV(P,P_*) and Pinsker D(P||P_*)>=2 TV(P,P_*)^2 give J(P)>=e^2/2 on the indicated closed deviation set. This statement concerns the rate for that event, and does not assert TV convergence of individual grid measures.

Finally, the bounded continuous functional P -> integral psi dP obeys the standard compact-space Laplace principle from the just-proved large-deviation bounds. It can also be proved directly by partitioning its compact range into finitely many short intervals, applying the closed-set upper bound to each interval and the open-set lower bound around any chosen feasible P, then sending the interval widths to zero. This yields the partition formula after using the full count. With deletion normalization m, the exponent is m integral psi dP_M rather than n times that integral, a uniform O(t)=o(n) difference. This completes the stated uniform result.

## 9. Reproducible certificates and limits of formalization

* [Exact Python rational certificate](../sims/central_product47.py), blob 2ff67d43000e63453941800f8dc869557be65529: run with Python 3 standard library. It verifies all polynomial positivity, residual, contraction, dual gap and log integration bounds without floating-point acceptance. Local PASS. The maximum absolute quarter-Bernstein residual coefficient is about 3.81478022228e-6 (diagnostic only); the rational upper gap is 3/9985000000. The final strict interval is checked against the exact endpoints, not accepted from decimal printing.
* [Lean certificate generator](../sims/generate_central_product47_lean.py), blob f6d27a05eb71cc95e6b0d6b7be9956dedd375773: run python3 generate_central_product47_lean.py OUTDIR --check --lean /path/to/lean with Lean 4.36.0-rc2. It creates nine small source modules, splitting the large integer computation into kernel-checkable stages. All generated module sources were byte-matched to the locally compiled sources; all 27 distinct named theorem axiom reports PASS with only propext, Quot.sound and (for rational comparisons) Classical.choice. No sorry or native_decide. The Lean certificate checks the coefficient computation and positivity/residual/contraction inequalities, NOT the real integral identity of Bernstein conversion, spectral theorem, fixed-point theorem, probabilistic matching theorem or the logarithm series enclosure. Those analytic and rational-series steps are proved above and checked separately.

The manuscript sharpens the central count independently of any unproven numerical optimization. The optimizer theorem and numerical constant are independent of the absorber theorem; the quantitative counting and large-deviation statements depend on the pinned literal full-count/greedy proofs. Independent A/B review, source priority and original problem scope remain pending. No verified original-solution count increment.
