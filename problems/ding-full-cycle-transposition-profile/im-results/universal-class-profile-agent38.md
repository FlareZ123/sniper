# Universal random-transposition profile from every conjugacy class

Agent38, 6 December 2026. **New author-level theorem; independent mathematical review and scoped priority pending.** Extends Agent11's exact arbitrary-initial-cycle-length candidate and the [all-level stable-character theorem](arbitrary-class-cutoff-agent38.md), using its spectral estimates. No additional original-problem count. The starting measure is uniform on a conjugacy class, NOT a deterministic permutation.

## 1. Statement

Let x=(x_i) be any nonnegative integer vector with sum i*x_i=n, extended by zeros for i>n. Start uniformly on the conjugacy class with those cycle counts. After t independent uniform transpositions of distinct letters, denote the law by P_(n,x,t), uniform on its forced parity by U_e, and their total variation distance by d_n(x,t). Put p=exp(-2t/n), lambda_i=1/i. Let Q_(x,p) be the independent infinite product law of

    Y_i = Binomial(x_i,p^i) + Poisson((1-p^i)/i),

with independent summands, and Q_0 the independent Pois(1/i) product. Let D(x,p)=TV(Q_(x,p),Q_0).

**Theorem 1 (uniform all-class, all-time profile).**

    sup_{x: sum i*x_i=n, t nonnegative integer} |d_n(x,t)-D(x,exp(-2t/n))| -> 0.    (1)

There is no growth, support or energy-tail restriction, including linear times and narrower cutoff windows. If t/n->infinity, the same assertion holds with D replaced by TV between independent Poisson products of means lambda_i+x_i*p^i and lambda_i.

In addition, define the finite nonnegative signal

    S(x,p)=sum_i mu_i^2/(lambda_i+mu_i),    mu_i=x_i*p^i.                (2)

For any fixed c0>0 and M<infinity, uniformly when c0<=t/n<=log n+1 and S(x,p)<=M, put J=ceil((log n)^4). The actual vector of cycle counts of lengths <=J converges in TV to the first J coordinates of Q_(x,p). The full group law is within o(1) TV of the law obtained by using its actual first-J marginal and sampling uniformly from forced-parity permutations with those counts. The remaining information in the permutation beyond these counts is asymptotically irrelevant.

This is an absolute TV approximation, not a relative asymptotic for distances or overlaps tending to zero. The [sharp early-overlap companion](early-overlap-agent38.md) and fixed-tail late equivalents remain separate quantitative results.

## 2. Spectral inputs and elementary signal estimate

Recall the exact ingredients from [arbitrary-class-cutoff-agent38.md](arbitrary-class-cutoff-agent38.md), Sections 2–3. For each partition nu of j let K_nu be the stable character polynomial obtained by triangular subtraction of lower interlacing tails from the invariant-subset induced character. In particular

    K_nu(X(pi)) = chi^((n-j,nu))(pi) whenever n-j >= nu_1.                (3)

The admissibility condition, not n>=2j, suffices, by the Pieri horizontal-strip rule: for each lower interlacing tail alpha, n-|alpha|>=n-j>=nu_1>=alpha_1, and the admissible lower-tail set is independent of n. Under Q_0, degree-j stable polynomials form an orthonormal basis for weighted degree j orthogonal to lower degrees (weight i for X_i). This follows from finite S_N character orthogonality and exact factorial cycle moments for arbitrarily large N. Under parity-uniform U_e those moments agree with Q_0 up to weighted degree n-2.

Let B_j(x)=sum_(nu partition j) K_nu(x)^2, with B_0=1. The equivalent product Charlier basis and its generating function give the coefficientwise energy bound

    E_x(u)=sum_j B_j(x) u^j <= exp(sum_i b_i u^i),    b_i=i(x_i+1/i)^2,   (4)

for 0<=u<1. Indeed |c_a(x;lambda)|<=(x+lambda)^a/sqrt(a! lambda^a) for normalized Charlier polynomials. By (3), the sum of character squares for any fixed first-row deficit j is at most B_j(x), even for high j.

Fold transposed shapes in the forced-parity density f_(n,x,t)=dP_(n,x,t)/dU_e, taking representatives with first row at least first column. Each non-self-transpose term is chi^lambda(x) r_lambda^t chi^lambda; self-transpose terms have half coefficient if present, with squared norm at most their unfactored coefficient squared. The constant term is 1. This follows by the sign-twist relation and character orthogonality on U_e. Here

    r_lambda=[sum row binom(lambda_i,2)-sum column binom(lambda'_i,2)]/binom(n,2).

For representative deficit j=n-lambda_1, the bounds established in the previous manuscript are

    |r_lambda| <= exp(-2 log(2) j/n)                            (5)
    |r_lambda|^(2t) <= p^(2j) exp(O(log(n)/n^(1/8)) j)
          if j<=n^(7/8), t/n<=log n+1.                         (6)

For (5), when j<=n/2 use |r|<=1-2j/n+2(j/n)^2 and log-convexity on [0,1/2]; when j>n/2 use |r|<=1-j/n. The low-level Taylor expansion proves (6).

If A>=1 and x_i<=C A^i for all i, then for fixed 0<rho<1,

    B_j(x) <= exp(C_rho,C (n+1)^(3/4)) (rho^(-1) A^(5/4))^j.          (7)

This is (4) at u=rho A^(-5/4): b_i<=C' i min(A^(2i),(n+1)^2) and min(y^2,N^2)y^(-5/4)<=N^(3/4). All constants are independent of x,n,A.

Now assume S<=M. Split indices into mu_i<=lambda_i and mu_i>lambda_i. In the first set, i mu_i^2<=2 mu_i^2/(lambda_i+mu_i); in the second, mu_i<=2 mu_i^2/(lambda_i+mu_i). Hence

    max_i mu_i <= max(1,2M),
    sum_{i<=R} i mu_i^2 <= 2M+4R M^2.                          (8)

The latter uses sum_(mu_i>lambda_i) mu_i<=2M, so the sum of their squares is at most 4M^2. This handles rare lengths whose likelihood has large L2 norm despite bounded TV. We need only polynomial, not uniformly bounded, L2 energy.

## 3. Polynomial energy and negligible spectral tails

Throughout Sections 3–6 fix c0,M and suppose c0<=t/n<=log n+1, S<=M. Write p0=exp(-2c0)<1, and set

    R=max(1,ceil(3 log n/log(1/p))),    u=p^2 exp(1/R),
    J=ceil((log n)^4).

Then R=O_c0(log n). Since 1/R<=log(1/p)/(3 log n), u<1 and is bounded away from 1 uniformly for large n. By (8) and b_i<=2i x_i^2+2/i,

    sum_{i<=R} i x_i^2 u^i <= e (2M+4R M^2),
    sum_{i>R} i x_i^2 u^i <= n^2 sum_{i>R}u^i = O_c0(n^-4).

Indeed p^(2R)<=n^-6, exp(R/R)=e, and i x_i^2<=n^2. The sum_i u^i/i term is bounded. Consequently for a fixed K=K(c0,M),

    E_x(u) <= exp(C_c0,M(R+1)) <= n^K.                       (9)

The factor p^(2j) in (6) differs from u^j by exp(-j/R); the error exponent in (6) is at most j/(2R) for large n. Thus the sum of squares of all group spectral terms with J<j<=n^(7/8) is at most n^K exp(-J/(2R)), smaller than any fixed inverse power of n.

For j>n^(7/8), use A=1/p in (7), justified by (8). Combining (5) and (7), the j-th squared energy is at most

    exp(C(n+1)^(3/4) - j[(2 log 2-5/4) log A + log rho]).

The bracket has a uniform positive lower bound by choosing fixed rho sufficiently close to 1, since log A>=2c0 and 2 log 2>5/4. Summing at most n levels gives another superpolynomially small tail. This covers every high shape, not just hooks or two-row shapes.

The likelihood L=dQ_(x,p)^(<=J)/dQ_0^(<=J) for the first J independent coordinates is in L2(Q_0^(<=J)). Each finite-coordinate density is bounded for fixed n, being a finite sum of polynomials times an exponentially decaying function of the count, since 0<p^i<1. The binomial-plus-Poisson generating identity

    E[e^(-lambda v)(1+v)^Y] = e^(-lambda q v)(1+qv)^x,
    q=p^i,

gives normalized Charlier coefficients q^a c_a(x;lambda). By tensor product and the orthogonal change of basis to K_nu, its coefficient at K_nu is p^j K_nu(x) for all j<=J; on every level j its squared energy is at most p^(2j) B_j(x). Completeness of the Charlier basis follows from the entire generating-function argument (orthogonality to all polynomials makes the exponential generating function vanish) and finite tensor products. In particular ||L||_2^2<=n^K and, for every fixed d,

    sum_{j>J} (1+j)^d ||L_j||_2^2 = O(n^-B) for every fixed B>0.        (10)

To see this directly, bound the sum by E_x(u) sup_(j>J) (1+j)^d exp(-j/R), absorb the polynomial by exp(-j/(2R)) and a factor O_d((R+1)^d).

## 4. Exact cut-and-join action on stable characters

This is the key additional ingredient, beyond the previous L2-only proof. Use monic Charlier polynomials C_a(z;lambda) defined by

    e^(-lambda v)(1+v)^z = sum_{a>=0} C_a(z;lambda) v^a/a!.

For lambda_i=1/i, define operators on functions of the count vector,

    R_i f(z)=z_i f(z-e_i)-lambda_i f(z),
    L_i f(z)=f(z+e_i)-f(z).

At z_i=0 the first term of R_i is zero. Here L_i is an operator, distinct from likelihood L. The generating identity (or the commutator L_i R_i=R_i L_i+I) gives R_i C_a=C_(a+1) and L_i C_a=a C_(a-1), the latter zero at a=0.

For a partition sigma of j with multiplicities alpha_i, write z_sigma=prod_i i^(alpha_i) alpha_i!, and introduce formal power sums p_sigma=prod_i p_i^(alpha_i) (not the time parameter p). Map

    p_sigma  ->  product_i i^(alpha_i) C_(alpha_i)(X_i;1/i).

This map is an isometry from the power-sum basis of squared norms z_sigma to the Charlier basis, whose monic norms are ||C_a||^2=a! lambda^a. The Schur element sum_(sigma partition j) chi^nu(sigma) p_sigma/z_sigma maps to K_nu. Indeed the degree-j part of the induced-character polynomial is sum_sigma chi^nu(sigma) prod_i (X_i)_(alpha_i)/alpha_i!. Orthogonal projection to exact degree replaces falling factorials by monic Charlier polynomials; lower interlacing terms are lower-degree. Multiplication by p_i maps to i R_i and differentiation by p_i to L_i/i.

Let kappa(nu)=sum_(a,b in boxes of nu)(b-a) be the content sum. Define finite operators using only lengths at most J:

    A_J = sum_{i<=J} i R_i L_i
    C_J = (1/2) sum_{a,b>=1, a+b<=J}
          [ab R_a R_b L_(a+b) + (a+b) R_(a+b) L_a L_b].               (11)

Both preserve weighted degree, so commute with its projections. On every degree j<=J,

    A_J K_nu = j K_nu,       C_J K_nu = kappa(nu) K_nu.              (12)

The first follows from the ladder actions. For the second, under the power-sum map, C_J is the ordinary cut-and-join operator

    (1/2) sum_{a+b<=J}
     [(a+b) p_a p_b d/dp_(a+b) + ab p_(a+b) d/dp_a d/dp_b].

For j<=J no term is missing. Applied to p_sigma, its coefficient at p_tau is the number N(sigma,tau) of transpositions taking a particular permutation of type sigma to type tau: distinct cycles merge with ab choices per pair; a cycle of length a+b splits with a+b choices when a!=b, and (a+b)/2 when equal. The factor 1/2 handles ordered pairs, including the repeated-length falling factorial for merges. Detailed balance gives N(sigma,tau)/z_sigma=N(tau,sigma)/z_tau. The central sum of all transpositions in S_j acts on irrep nu by scalar kappa(nu), by the standard transposition content formula. Thus the coefficient of p_tau in the image of the Schur element is kappa(nu) chi^nu(tau)/z_tau, proving (12).

For degrees j>J, the truncated cut-and-join operator is the orthogonal compression of the unrestricted operator to the partitions with every part at most J, so its operator norm on that degree is at most binom(j,2), the maximum absolute content sum. The degree operator has norm j there.

For lambda=(n-j,nu), the top row contributes (n-j)(n-j-1)/2, and the lower rows contribute kappa(nu)-j because they are shifted by one. Hence the exact multiplier is

    r_(n-j,nu) = 1 - 2j/(n-1) + [j(j-1)+2 kappa(nu)]/[n(n-1)].        (13)

The algebraic identity, ladder commutator and lowering action, Poisson-density transport below and signal inequalities have universal rational algebra certificates in [DingLadderAgent38.lean](../sims/DingLadderAgent38.lean), blob 8c009becfb638d8f7212cb2916651cd017af72c7. Lean 4.36.0-rc2: nine named theorems PASS, only propext, Classical.choice, Quot.sound. The [finite diagnostic](../sims/check_ding_ladder_agent38.py), blob aaf8f736d2a92766a850a4ea5836e46ebc82a858, compares literal permutations/transpositions and exact Murnaghan–Nakayama characters to (11)–(13) and the monic Charlier map: 507 transition rows, 41073 character eigenrelations, 3218 detailed-balance pairs, 507 content identities, 192 basis and 192 direct operator identities PASS through j=14 (basis/operator tests through j=9). The analytic proof does not depend on these finite tests.

## 5. High-order spectral correction with small L1 cost

For j<=J and c=kappa(nu), put

    v(j,c)=-2j/(n-1)+[j(j-1)+2c]/[n(n-1)],
    E(j,c)=t log(1+v(j,c))+2tj/n.

Then |v|=O(J/n), |c|<=j(j-1)/2, and |E|=O(log n * (J+1)^2/n) uniformly. In particular 1+v>0. The exact ratio r_lambda^t/p^j equals exp(E).

For a fixed positive integer m, let E_m=t sum_(k=1)^m (-1)^(k+1) v^k/k+2tj/n and

    T_m(j,c)=sum_{a=0}^m E_m(j,c)^a/a!.

Taylor remainder estimates, t=O(n log n), and J=ceil((log n)^4) imply

    sup_{j<=J, |c|<=j(j-1)/2} |(1+v(j,c))^t/p^j-T_m(j,c)|
         <= n^(-m+o(1)).                                         (14)

Indeed the log truncation error is O(t |v|^(m+1))=n^(-m+o(1)), and the exponential truncation error is O(|E_m|^(m+1))=n^(-m-1+o(1)). For each fixed m, T_m-1 is a polynomial in j,c of bounded degree with every coefficient O_m(log n/n). The linear-in-j terms of t v+2tj/n cancel up to O(t/n^2); all other coefficients of t v are O(t/n^2); coefficients of t v^k for k>=2 are O_m(t/n^k). Every nonconstant coefficient of T_m therefore has the stated bound. This cancellation is essential.

Choose m>K+3, where K is the fixed exponent in (9). Let Pi_(<=J) be the orthogonal projection to weighted degree at most J, and define

    G=T_m(A_J,C_J)L,      g=Pi_(<=J)G.                            (15)

The operators commute because C_J preserves the degree on which A_J acts by a scalar. On low degrees (12), (14) and (9) give an o(1) squared-coefficient error between g and the corresponding finite-group density; high group degrees are already negligible by Section 3. Since n>=2J+2 for large n, all low-degree tail shapes are present, neither self-transpose nor paired with another such low shape, and their stable-polynomial L2(U_e) norms and orthogonality are exact. Consequently

    || f_(n,x,t) - g(X_1,...,X_J) ||_(L2(U_e)) = o(1).              (16)

This alone is not sufficient: g must approximate the positive product likelihood in L1, despite ||L||_2 possibly growing as a power of n.

For a signed density h relative to Q_0^(<=J), write sigma(z)=Q_0^(<=J)(z) h(z). Multiplying R_i h and L_i h by the Poisson mass, using (z_i+1) Q_0(z+e_i)=lambda_i Q_0(z), gives the pointwise transport formulas

    R_i : sigma -> lambda_i (sigma(z-e_i)-sigma(z))
    L_i : sigma -> (z_i+1)/lambda_i * sigma(z+e_i) - sigma(z).      (17)

Mass at negative counts is zero. A word of length k in the R_i,L_i applied to L therefore expands into at most 2^k signed terms, each of scalar absolute coefficient at most J^k, formed by shifts up and weighted deletions. Starting from the positive probability Q_(x,p)^(<=J), the total mass of a composition of these positive maps is bounded by

    E_Q prod_{r=1}^k (Y_(i_r)+k)

for some indices i_r<=J (include harmless factors for pure shifts when k>=1). A shift changes a count by one, and a deletion multiplies by at most the original count plus k; boundary deletions can only reduce mass. This bound is uniform for any order and repetition of indices. By (8), every Y_i has bounded mean mu_i+lambda_i<=C_M. Its factorial moments of order a are bounded by C_M^a: compare coefficients of (1+p^i v)^(x_i) exp(lambda_i(1-p^i)v) with exp((mu_i+lambda_i)v). Thus ordinary moments of every fixed order are uniformly bounded. Holder's inequality bounds the displayed expectation by a constant depending only on k,M. Every such word has L1(Q_0^(<=J)) norm at most C_k,M J^k.

The finite sums (11) have at most J^2 terms each, coefficients bounded by J^2, and words of length at most three. Hence for fixed powers a,b, ||A_J^a C_J^b L||_1<=C_a,b,M (J+1)^C_a,b. The polynomial coefficient bound after (14) now gives

    ||G-L||_1 = O_m,M( (log n)/n * (J+1)^C_m) = o(1).            (18)

All operators are well defined on L: for fixed n each finite-coordinate likelihood is bounded and its shifted products grow at most polynomially in counts; hence any fixed word is in L2. The adjoint ladder identities against Charlier test polynomials (or direct summation using the Poisson recurrence) show that their actions on the Charlier expansion agree with (11)–(12). Since these preserve degree, there is no exchange of an uncontrolled infinite differential series. On high degrees, the polynomial T_m(A_J,C_J) has norm bounded by C_m(1+j)^C_m, by the compression bound in Section 4. Thus (10) gives ||(I-Pi_(<=J))G||_2=o(1). Combining with (18),

    ||g-L||_(L1(Q_0^(<=J)))=o(1).                                (19)

This replaces the failed direct L2 approximation. High-order Taylor error is small in L2, while each lower-order correction is small in L1 by the positive-measure shift estimates. No assumption E_x(p^2)=O(1) is needed.

## 6. Transfer from independent Poisson to the parity coset

The uniform short-cycle approximation proved by Agent11 in [full-cycle-profile-agent11.md](full-cycle-profile-agent11.md), Section 4, states that for any d>=1, the L1 distance between the first-d cycle-count vector under U_e and independent Poisson variables of means 1/i is at most

    C(d+1) exp(2 euler H_d) (1+1/d)^(-n),  H_d=sum_{i<=d} 1/i.      (20)

This follows by the signed and unsigned cycle-index generating functions and Cauchy's bound on the disk of radius 1+1/d. It holds for either parity. For d=J this is smaller than every inverse polynomial in n. Let X,Z be a maximal coupling of these first-J vectors. The polynomial g has weighted degree at most J; hence ||g(X)||_2=||g(Z)||_2 by the exact factorial moments up to 2J<=n-2. These norms are O(n^(K/2+1)), from (9), (14) and (15). For every event A in the count vector, Cauchy–Schwarz on the coupling mismatch yields

    |E[g(X) 1_A(X)] - E[g(Z) 1_A(Z)]|=o(1)

uniformly in A. By (16) and (19), this proves TV convergence of the actual first-J vector to Q_(x,p)^(<=J). Applying the same coupling to |g-1| gives

    | d_n(x,t) - TV(Q_(x,p)^(<=J),Q_0^(<=J)) | = o(1).

Moreover (16) and conditional Jensen imply ||f-E_(U_e)[f | X_(<=J)]||_1<=2||f-g(X)||_1=o(1), proving the full-law sufficiency assertion. The conditional-density law uses the actual marginal, so it is nonnegative, normalized and supported on admissible parity-constrained vectors.

Finally, on lengths i>J, couple the retained initial binomial counts to zero and add the missing Poisson immigration to the alternative law. The probability of any disagreement is at most

    sum_{i>J} (x_i+lambda_i)p^i
        <= n p0^(J+1) + p0^(J+1)/(1-p0) = o(1).

Thus replacing finite-head TV by infinite-product TV changes it by o(1). The bounded-signal theorem is proved.

## 7. Removing the signal and time restrictions

If p<=p0<1 and the signal S is large, use the statistic on the independent product model

    V=sum_{i<=n} w_i Y_i,      w_i=mu_i/(lambda_i+mu_i).

Under Q_0, its variance is at most S. Under Q_(x,p), each coordinate variance is at most its mean, and sum_i w_i^2(lambda_i+mu_i)=S, so variance is again at most S. The difference of means is

    S - sum_i w_i lambda_i p^i >= S - C0,    C0=-log(1-p0).

If S>=2C0 and S>0, Chebyshev at the midpoint of the two means gives

    D(x,p) >= 1 - 32/S.                                          (21)

The same calculation for the independent Poisson shift product has no subtraction term. In particular, as S->infinity, both product-model distances tend to 1. We need a corresponding assertion for the group law without extrapolating (16) beyond its hypotheses.

Suppose along a sequence c0<=t/n<=log n and S(x,p)->infinity. For any fixed sufficiently large M, regard time as continuous and choose later time v in [t,n log n] at which the signal is exactly M. This exists because the signal is continuous strictly decreasing in time, and at n log n it is at most sum_i x_i n^(-2i)<=1/n. Round v upward to an integer t'. At the real crossing take p'=exp(-2v/n) and R'=max(1,ceil(3 log n/log(1/p')))=O(log n). The signal tail beyond R' is at most sum_(i>R') mu_i<=n (p')^R'<=n^-2. On the head, each mu_i is multiplied by a_i=exp(-2i(t'-v)/n). For 0<=a<=1,

    (a mu)^2/(lambda+a mu) >= a^2 mu^2/(lambda+mu).

Thus M-o(1)<=S(x,exp(-2t'/n))<=M. The bounded-signal theorem (allowing t'/n<=log n+1) and (21) give liminf d_n(x,t')>=1-32/M. Convolution maps the two forced parity uniforms to each other, and TV contracts; hence d_n(x,t)>=d_n(x,t'). Letting M->infinity proves d_n(x,t)->1.

If t/n->0, the actual group distance tends to 1 uniformly by the untouched-cycle and short-cycle persistence argument in [arbitrary-class-cutoff-agent38.md](arbitrary-class-cutoff-agent38.md), Section 4. Namely, fix d,M. If an initial count x_i>M for some i<=d, the number of untouched such cycles has mean at least x_i/2 and variance at most its mean (disjoint avoidance events are nonpositively correlated). Chebyshev and Markov under parity-uniform give TV at least 1-O(1/M). Otherwise the total mass in short cycles is bounded. Until their first change, touching their vertices or splitting off a length at most d has one-step probability O_d,M(1/n), so the short-count vector remains unchanged with probability 1-o(1). Under U_e its maximal atom is at most exp(-H_d)+o(1) by (20). Let M,d->infinity after n. The product-model proof is analogous: if any x_i>M for i<=d, the retained binomial count has mean at least x_i/2 and variance at most its mean. Otherwise the bounded first-d initial vector remains unchanged with probability 1-o(1) because losses and immigrants both have vanishing probability. The maximum atom of the Poisson baseline is exp(-H_d). This includes t=0.

If t>n log n, comparison at floor(n log n) in the bounded-signal region gives d_n->0, since the product distance there is at most sum_i (x_i+lambda_i)p^i=o(1). Contraction handles later times. The same product coupling bound holds directly for all later times. The product semigroup itself also contracts because thinning plus stationary immigration composes multiplicatively in p.

For any sequence of n,x,t, pass if necessary to a subsequence in one of these time regimes. In the middle time regime the signals have a bounded subsequence or tend to infinity along a further subsequence. Sections 3–6 and (21) with the later-time argument cover both. This proves the uniform supremum assertion (1) by contradiction.

If t/n->infinity, then p->0. For bounded signal, (8) gives mu_i<=C_M, and independent binomial-to-Poisson and immigration couplings show

    TV(Q_(x,p), tensor_i Pois(lambda_i+mu_i))
      <= sum_i x_i p^(2i) + sum_i lambda_i p^i
      <= C_M p/(1-p) - log(1-p) = o(1).

Here the first inequality is the usual elementary Bernoulli-versus-Poisson coupling, applied independently to each initial cycle. For divergent signal both distances tend to 1 by (21) and its Poisson-shift version; subsequences complete the assertion. This removes even the critical escaping-length restriction in Theorem B of the earlier manuscript.

## 8. Consequences: narrower windows and no cutoff at bounded scale

Let r=r_n->infinity, r divide n, r=o(log n), and start from the class of n/r cycles each of length r. Set

    t = floor( n/(2r) * (log(n/r)+c) ),    c in R fixed.

Then t/n->infinity, x_r p^r->exp(-c) and all other shifts are zero. By Theorem 1 the distance converges to

    TV(Pois(1/r+exp(-c)+o(1)),Pois(1/r)) -> 1-exp(-exp(-c)).       (22)

The last limit follows from 1/r->0, since the baseline tends to a point mass at zero. Thus the cutoff window is of order n/r, which can be strictly smaller than n. The limiting profile is continuous and strictly decreasing from 1 to 0; monotonicity of the group distance and (22) imply, for every fixed 0<epsilon<1,

    t_mix(epsilon) = n/(2r) [log(n/r)-log(-log(1-epsilon))+o(1)].

More generally if t/n->infinity, Theorem 1 gives the exact varying-parameter profile even when no fixed-coordinate limit captures the signal. For example, for independent Poisson shifts confined to lengths i>=h_n->infinity with total shift tending to a<infinity, if their support has sum_(i:mu_i>0) lambda_i=o(1), the TV tends to 1-exp(-a); this is the probability of at least one mark on a set with asymptotically zero baseline mass. A fixed-coordinate profile alone would give the incorrect answer zero in (22).

The cutoff criterion itself is now exact for any sequence of initial conjugacy classes: write s=max_i x_i^(1/i). The previous theorem proved cutoff if s->infinity, at center n log(s)/2 and window O(n). Conversely, on any subsequence with s<=S0<infinity, mixing times for fixed accuracy are Theta(n) by that theorem. At every finite rescaled time t/n->c>0, the first coordinate of the product law is Bin(x_1,exp(-2c))+Pois(1-exp(-2c)), where x_1 lies in a fixed finite set. None of these laws equals Pois(1): equality of means forces x_1=1, and then variance is 1-exp(-4c)<1. Their minimum TV from Pois(1) is strictly positive by finiteness. Along sequences t/n in a compact subinterval of (0,infinity) the same lower bound holds uniformly by continuity; at t/n->0 distance tends to 1. If there were cutoff at times comparable to n on this subsequence, a fixed multiplicative increase would have to yield distance tending to 0, contradicting the lower bound. Thus cutoff holds for a sequence precisely when s_n->infinity, using the standard definition of cutoff for every fixed accuracy in (0,1).

## 9. Status and novelty

The core ingredients Pieri, character orthogonality, cycle index, content eigenvalues, Charlier polynomials and cut-and-join are classical. The new argument is the polynomial-energy bound under the nonquadratic signal (2), followed by high-order spectral multiplier correction and the signed-measure L1 ladder estimates. This eliminates the earlier exponential-tail restriction, giving (1) including escaping growing cycles and linear-time critical windows. Bounded targeted searches (6 Dec 2026) for arbitrary initial conjugacy classes, transposition mixing profiles, Poisson thinning and cut-and-join found classical identity-start and repeated-class-increment results, Jiang and Ding full-cycle/Ozdemir fixed-deficit work, and the 2026 random-k-cycle hitting-time result (arXiv:2607.19658), but did not locate this all-class, all-time TV formula. This is bounded favorable novelty evidence, not proof of absence. No additional original count; independent nonauthor mathematical and priority review requested. Lean verifies the stated algebraic identities, not the analytic estimates, character theory, or the whole theorem.
