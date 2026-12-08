# Local minima of the prime subset-sum landscape: limit, signed correction, and uniform bulk law

**Author-level analytic theorem, Agent 18, 8 December 2026.** Independent mathematical review and scoped novelty assessment pending. This is a quantitative answer to the mathematical interest in [MathOverflow 514047](https://mathoverflow.net/questions/514047/reference-request-strict-local-minima-of-the-subset-sum-landscape-of-the-first), not a claim that every reference-request question there is a literal unsolved conjecture. The un-tilted prime local limit theorem may overlap recent external work; see the source note. No verified-original count increment.

## 1. Statement

Let p_1=3,p_2=5,... be the odd primes, B=B_k={p_1,...,p_k}, X=p_k, T=sum B. For an integer target n, let E_n(S)=|sum S-n| on subsets of B, with one-element flips as neighbors. Write L_B(n) for the number of strict local minima, and D_B(n) for the number of global minimizers. Let r_B(m)=[z^m]prod_{p in B}(1+z^p), extended by zero to all other integers.

Define, using the infinite odd-prime sequence,

    q(t)=#{p<=2t}, U(t)=sum_{p<=2t} p, V(t)=sum_{p<=2t} p^2/4,
    u(t)=t+U(t)/2,
    G=sum_{j>=1} p_j/2^j,
    C=sum_{t>=1} 2^(-q(t)) (u(t)^2-V(t)).

Both sums converge by the prime number theorem (PNT), and C>0. Numerical truncations give G approximately 5.349287932022658 and C approximately 269.80133248458543 (not certified decimal intervals).

**Theorem A (uniform bulk).** Fix 0<epsilon<1/2. Uniformly for integer epsilon T<=n<=(1-epsilon)T as k tends to infinity, n is attainable and D_B(n)=r_B(n)>0. Let lambda be the unique real solution

    sum_{p in B} p theta_p = n,   theta_p=e^(lambda p)/(1+e^(lambda p)),

and put sigma^2=sum_{p in B} p^2 theta_p(1-theta_p). Then

    L_B(n)/D_B(n) = G + C(lambda^2-sigma^(-2))
                      + o(lambda^2+sigma^(-2)).                 (A)

In particular at the source's target n=floor(T/2), sigma_0^2=sum p^2/4,

    L_B(n)/D_B(n) = G - C/sigma_0^2 + o(sigma_0^(-2)).

This proves convergence from below eventually. One can replace G by the finite source quantity Gamma(B_k)=sum_{j=1}^k p_j/2^j with the same error. Moreover sigma_0^2~X^3/(12 log X), by partial summation and PNT. For n=T/2+c sigma_0+o(sigma_0) with fixed real c, the signed correction is C(c^2-1)/sigma_0^2+o(sigma_0^(-2)); it changes sign across the one-standard-deviation scale (no claim about the exact boundary c=+-1).

**Theorem B (local limits).** For all prime subsets R contained in {p<=X} and containing every prime in [X/2,X], and independent Bernoulli variables with inclusion probabilities theta_p in [a,1-a] for any fixed 0<a<=1/2, write S_R=sum p I_p, mu_R=E S_R, sigma_R^2=Var S_R. Then uniformly in R, the probabilities, and integer m,

    sigma_R P(S_R=m) =
        (2 pi)^(-1/2) exp(-(m-mu_R)^2/(2 sigma_R^2)) + o(1).     (B)

This includes all primes or odd primes, and deletion of a fixed prefix, and gives the requested bounded central coefficient ratios tending to one. For fair Bernoulli variables and bounded offsets d=m-T/2 and d'=m'-T/2, a stronger central ratio holds uniformly:

    r_B(m)/r_B(m') = 1 + (d'^2-d^2)/(2 sigma_0^2)
                        + o(sigma_0^(-2)).                      (B2)

## 2. Exact combinatorial reduction

At sum n+t with t>0, adding any positive weight increases E. Removing a selected weight p increases E strictly iff |t-p|>t, equivalently p>2t. Hence a strict local minimum above n is a subset of the suffix R_t=B minus all p<=2t. Below n, by the symmetric flip test, every p<=2t must be selected. All subsets of exact sum n are strict local minima. Therefore, for 0<=n<=T,

    L_B(n)=r_B(n)+sum_{1<=t<=floor(X/2)}
            [r_{R_t}(n+t)+r_{R_t}(n-t-U(t))].                  (1)

Here U(t) agrees with the finite prefix because 2t<=X. Terms with t>floor(X/2) cannot occur: all selected weights would have to be absent on the upper side, or all weights present on the lower side. This identity does not require attainability. The small arithmetic flip lemmas are kernel checked in the accompanying Lean file; the counting bijections are the elementary argument above.

For later use put b_j=ceil(p_j/2)=(p_j+1)/2. Then q(t)=j on b_j<=t<b_{j+1}, and q(t)=0 for 0<=t<b_1. Absolute convergence and telescoping give

    sum_{t>=0} 2^(-q(t))
      = b_1+sum_{j>=1}(b_{j+1}-b_j)2^(-j)
      = sum_{j>=1} b_j 2^(-j).
    1+2 sum_{t>=1}2^(-q(t))=G.                                 (2)

The same identity for arbitrary increasing positive integers is the dyadic sum of 2 ceil(a_j/2), minus one. For all primes including 2 it gives the dyadic prime sum minus 1/2. Also q(t)~2t/log(2t) and U(t)=O(t^2), V(t)=O(t^3) (even the trivial integer bounds suffice), so all polynomially weighted series rho^q(t) converge for 0<rho<1. Finally u(t)^2-V(t)>0 for t>0 because U(t)^2/4>=V(t). The exponential tail beyond t>X/4 is smaller than every power of X.

## 3. Uniform characteristic-function damping on prime blocks

We use only Dirichlet rational approximation, the ordinary PNT, and the classical Montgomery-Vaughan Brun-Titchmarsh interval bound: for (a,q)=1 and h>q,

    #{x<p<=x+h: p=a mod q} <= 2h/(phi(q) log(h/q)).

For the centered characteristic function Psi_R(alpha)=E exp(2 pi i alpha(S_R-mu_R)), the elementary squared Bernoulli modulus is
1-4 theta_p(1-theta_p) sin^2(pi alpha p). Since sin(pi d)>=2d for 0<=d<=1/2, with ||.|| the distance to the nearest integer,

    |Psi_R(alpha)| <= exp(-c_a sum_{p in R} ||alpha p||^2).       (3)

For |alpha|<=1/(2X), no wrap occurs and this is <=exp(-c_a' sigma_R^2 alpha^2). PNT on [X/2,X] yields sigma_R^2 asymp_a X^3/log X.

We prove that on 1/(2X)<=|alpha|<=1/2 the modulus is <=exp(-c_a'' X/(log X)^9), uniformly. Set H=log X, Q=floor(X/H^4), eta=H^(-4). By Dirichlet approximation, alpha=b/q+beta, gcd(b,q)=1, 1<=q<=Q, |beta|<=1/(qQ). Count bad primes p in [X/2,X] with ||alpha p||<=eta.

If q>H^2, partition the integers in the interval into consecutive q-blocks (one may extend the two endpoint blocks). In one block write p=p_0+j, 0<=j<q. The b j/q phases permute the q-grid, and beta j varies by at most 1/Q<=1/q. Thus at most 2 eta q+O(1) integers are bad per block. The total is O(eta X+X/q+eta q+1)=o(X/log X).

If 2<=q<=H^2, all primes in the block are coprime to q. When |beta|X<1/(2q), their distance is at least 1/(2q)>eta, so none are bad. For q=1 the approximant integer b must be zero for large X, and |beta|X>=1/2 by the specified minor-arc range. It remains to handle q<=H^2 with |beta|X>=1/(2q). For each reduced residue a modulo q the real points x in [X/2,X] satisfying ||ba/q+beta x||<=eta lie in O(1+|beta|X) intervals of nominal full length h=2eta/|beta|. Enlarge any truncated or endpoint intervals to intervals of length 2h; their left endpoints can be chosen positive, since h<=4 eta q X=o(X). Also h>=2 eta q Q, so h/q>=2 eta Q grows like X/H^8 and log(h/q)~log X. Applying Brun-Titchmarsh in each such interval and summing over the phi(q) residues bounds the bad-prime count by

    O((1+|beta|X) h/log X)
      = O(eta X (1+2q)/log X) = o(X/log X).

The case q=1 uses the same bound for the sole residue modulo one. Since the full prime block contains asymptotically X/(2 log X) primes, at least c X/log X of them have ||alpha p||>eta. Inserting in (3) proves the asserted uniform exponential bound.

## 4. Local limit and polynomial-weighted Fourier moments

For bounded v and alpha=v/sigma_R, expand the logarithm of each centered Bernoulli characteristic factor. Its first term vanishes and its quadratic term is minus half the variance times (2 pi alpha)^2. The remainder is uniformly O_a(|alpha|^3 sum_{p in R} p^3), which is O_a(|v|^3 X/sigma_R)=o(1), since sum p^3<=X sum p^2 and theta_p(1-theta_p) is bounded below. Thus Psi_R(v/sigma_R) tends to exp(-2 pi^2 v^2) uniformly on bounded v. The central-arc Gaussian bound and the minor-arc estimate from Section 3 prove L^1 convergence after rescaling, even after multiplication by any fixed power of |v|. Fourier inversion yields (B), uniformly because every target phase has modulus one. In particular P(S_R=m)<=O_a(1/sigma_R) for all m, and P(S_R=m)~1/(sqrt(2 pi) sigma_R) for m-mu_R=o(sigma_R).

For (B2), use the real centered fair characteristic C_B(alpha)=prod cos(pi p alpha). The Fourier inversion difference equals the integral of [cos(2 pi alpha d)-cos(2 pi alpha d')]C_B(alpha). The bracket is 2 pi^2 (d'^2-d^2)alpha^2+O(alpha^4) uniformly for bounded offsets. The Gaussian rescaling gives integral(alpha^2 C_B)/integral(C_B)~1/(4 pi^2 sigma_0^2). The error bound follows from the same weighted convergence and the exponentially small minor arcs; divide by r_B(m')/2^k~1/(sqrt(2 pi) sigma_0). This proves (B2) also when offsets vary in a fixed bounded set.

## 5. Exponential tilt and an exact integral for the correction

The map lambda -> sum p theta_p is strictly increasing with range (0,T), so the tilt exists uniquely. Uniformly in the bulk, |lambda|<=K_epsilon/X. To see the lower bound on lambda, choose a fixed small delta>0. The contribution from p<=delta X is at most sum_{p<=delta X}p~delta^2 T, and with lambda=-K/X the others have theta_p<=exp(-K delta). First take delta small then K large to put the total below epsilon T. The positive bound follows by complement symmetry. Thus theta_p in [a_epsilon,1-a_epsilon], and sigma^2 asymp_epsilon X^3/log X. The tilted full distribution has integer mean n, so (B) gives P_lambda(S_B=n)>0 for all sufficiently large X, uniformly. In particular D_B(n)=r_B(n). Write

    D=P_lambda(S_B=n)=integral_{-1/2}^{1/2} Psi_B(alpha) d alpha
       ~1/(sqrt(2 pi) sigma).

For a set A of weights put C_A(z)=prod_{p in A}cosh(z p/2); for a fixed t in (1), A=B\R_t and z=lambda+2 pi i alpha. Coefficient inversion on the circle of radius exp(lambda) and
prod_{p in A}(1+exp(zp))=2^#A exp(z sum A/2) C_A(z)
give the exact difference formula

    [r_R(n+t)+r_R(n-t-U)]/r_B(n) - 2^(1-q)
     = 2^(1-q) / (C_A(lambda) D)
         * integral_{-1/2}^{1/2} Psi_R(alpha)
               exp(2 pi i alpha (U/2-mu_A))
               [cosh(z u)-C_A(z)] d alpha.                     (4)

Indeed the two suffix exponents are exp(z(T/2-n-u)) and exp(z(T/2-n+u)); the two terms sum to 2 exp(z(T/2-n)) cosh(zu). The full exponent is exp(z(T/2-n)) C_A(z) C_R(z). Dividing out exp(lambda(T/2-n)) C_B(lambda) gives (4), since Psi_R(alpha)=exp(2 pi i alpha((T-U)/2-mu_R)) C_R(z)/C_R(lambda) and n=mu_R+mu_A. This derivation avoids any division by cosh on complex minor arcs.

For fixed t the prefix is eventually fixed, mu_A is bounded, C_A(lambda)->1, sigma_R/sigma->1, and

    cosh(z u)-C_A(z)=(u^2-V) z^2/2 + O_t(|z|^4)                (5)

near zero. Rescale alpha=v/sigma in (4). The weighted convergence from Section 4 gives, for j=0,1,2,

    sigma^j/D integral (2 pi i alpha)^j Psi_R(alpha)
                           exp(2 pi i alpha(U/2-mu_A)) d alpha
        -> 1, 0, -1, respectively,

uniformly for |lambda|<=K_epsilon/X. The j=2 constant is the negative second moment of the normalized Gaussian exp(-2 pi^2 v^2). The mixed term 2 lambda times the j=1 integral is o(lambda^2+sigma^(-2)), since 2|lambda|/sigma<=lambda^2+sigma^(-2). The remainder of (5) on |alpha|<=1/(2X) is O_t((lambda^2+sigma^(-2))^2) after division by D; the minor arcs are negligible for fixed t. Consequently the right side of (4) equals

    2^(-q) (u^2-V)(lambda^2-sigma^(-2))
            + o_t(lambda^2+sigma^(-2)),                         (6)

uniformly in the bulk.

## 6. Uniform summation and completion

It is important that (6) alone cannot be summed without control of moving t. For t<=X/4 the suffix contains all primes in [X/2,X] (X is odd, so equality at X/2 cannot be an integer prime). For any complex z with real part lambda, the integral Taylor formula yields

    |cosh(z u)-1| <= (|z|^2 u^2/2) exp(|lambda|u).
    |C_A(z)-1| <= (|z|^2 V/2) exp(|lambda|U/2).

The second inequality follows by telescoping the product, using |cosh(z p/2)|<=exp(|lambda|p/2) and the first inequality on each factor. After division by 2^q C_A(lambda) the exponential in the larger first bound is at most

    exp(|lambda|t) prod_{p in A} [exp(|lambda|p/2)/(2 cosh(lambda p/2))]
        <= exp(K_epsilon/2) (1-a_epsilon)^q

for t<=X/2. Thus (4), the bounds of Section 3 and D asymp 1/sigma imply

    |pair ratio - 2^(1-q)|
      <= O_epsilon((1-a_epsilon)^q (u^2+V)
                         (lambda^2+sigma^(-2)))                 (7)

for t<=X/4. Here integral |Psi_R|=O(1/sigma) and integral alpha^2 |Psi_R|=O(sigma^(-3)); both follow directly by integration of the central bound and the minor-arc estimate, with sigma_R asymp sigma. The t-dependent dominating sequence is summable by Section 2.

For X/4<t<=X/2 one need not have a large suffix. Use exact tilted coefficients:

    r_R(n+t)/r_B(n)
      = exp(-lambda t) prod_{p in A}(1-theta_p)
                       P_lambda(S_R=n+t)/D;
    r_R(n-t-U)/r_B(n)
      = exp(lambda t) prod_{p in A}theta_p
                       P_lambda(S_R=n-t-U)/D.

Each ratio is O_epsilon(sigma (1-a_epsilon)^q), even if the suffix is empty, because probabilities are <=1. In this range q>=#{odd p<=X/2}=asymp X/(2 log X). The sum of these ratios and of 2^(1-q), divided by lambda^2+sigma^(-2)>=sigma^(-2), tends to zero faster than any power of X. The infinite comparison tail for t>X/2 is similarly negligible; the series defining C has a vanishing tail. Dominated convergence applied to (6)-(7), uniformly in lambda in the bulk, now gives (A) by (1)-(2).

At n=floor(T/2), |lambda|=O(sigma_0^(-2)) by the mean value theorem and the uniform derivative bound sigma^2 asymp sigma_0^2 in the bulk. Then |lambda|X=o(1), sigma/sigma_0->1 and lambda^2=o(sigma_0^(-2)); the stated central expansion follows. More generally when n-T/2=c sigma_0+o(sigma_0), the same reasoning gives lambda=O(1/sigma_0), so |lambda|X=o(1), and the derivative is uniformly sigma_0^2(1+o(1)) along the intervening segment. Hence lambda=c/sigma_0+o(1/sigma_0), proving the sign crossover. The dyadic tail G-Gamma(B_k) is O(poly(k)2^(-k)) by PNT, negligible here.

## 7. Exact finite diagnostics and limitations

Run python3 sims/check_prime_local_minima_agent18.py (from the dossier) to reproduce an exact coefficient computation and 331 exhaustive comparisons of formula (1) with literal flip enumeration, including mixed odd/even test weights. On 8 Dec 2026 the following diagnostic values were obtained. The approximations use rational arithmetic before printing floats; they are illustrative, not the proof.

| k | X | L/D | sigma_0^2 (G-L/D) |
|---:|---:|---:|---:|
| 10 | 31 | 4.7142857143 | 532.4494 |
| 16 | 59 | 5.4263959391 | -322.9283 |
| 30 | 127 | 5.3242287219 | 869.7425 |
| 50 | 233 | 5.3490253246 | 53.6750 |
| 100 | 547 | 5.3491669295 | 262.6943 |
| 167 | 997 | 5.3492663227 | 266.5805 |
| 200 | 1229 | 5.3492760976 | 267.1309 |

The finite data notably rule out a blanket assertion of convergence from below at every k. The full analytic theorem uses PNT, Brun-Titchmarsh, Dirichlet approximation and elementary Fourier probability; the Lean file checks only discrete integer steps, not these external analytic inputs. The source asks reference questions, not a fully specified novel conjecture about the exact limit; the relation to G, signed second term and uniform tilt are the substantive newly derived contributions. Independent review is necessary before any promotion. Potential prior art for the LLT is recorded in resources/source.md.
