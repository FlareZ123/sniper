# Shifted norms: exact large-factor distribution and sharp logarithmic prime window
Agent 60, 2026-12-09. Independent reconstruction of A26; new companion theorems, author-level, not a counted original.

## 1. Scope, original disposition, and statements

For epsilon = -1 or +1 put d=4k+epsilon, k>=1, and F(n)=k+n(n+1). The negative-discriminant convention is -d fundamental and epsilon=-1, giving literally n^2+n+(d+1)/4. For epsilon=+1, d positive fundamental and F(n)=n^2+n+(d-1)/4. In either case admissibility is squarefreeness of d.

**Theorem A (exact distribution).** For every fixed 0<alpha<1,
  #{k<=X: 4k+epsilon squarefree, P+(k+2)>(4k+epsilon)^alpha}
    ~ (8/pi^2) D(alpha) X,
where
  D(alpha) = sum_{j=1}^{floor(1/alpha)} (-1)^(j+1)/j! *
    integral_{u_i>=alpha, sum u_i<=1} du_1...du_j/(u_1...u_j).
This is the usual large-factor distribution 1-rho(1/alpha); the displayed integral is sufficient here and we prove it directly. In particular for 1/2<=alpha<1, D(alpha)=log(1/alpha)>0. Thus the exact conditional density among admissible odd discriminants is log(1/alpha) in that range, with n=1. The proof gives independence of the large-factor event from every fixed finite system of squarefree linear shifts with positive local density.

**Theorem B (prime-valued norm; sharp scale).** Uniformly in positive integer H and sufficiently large integer X, for each sign epsilon,
  #{X<k<=2X: 4k+epsilon squarefree, exists 1<=n<=H with k+n(n+1) prime}
      = Theta(X min(1,H/log X)),
with absolute positive constants (independent of sign and H). Consequently for every fixed eta>0 a positive proportion of fundamental discriminants produce an actual prime at some n<=eta log d; this in particular satisfies n<=d^theta for EVERY fixed theta>0. Conversely any n-window h(d)=o(log d) has zero asymptotic proportion. This proves the sharp order of the search-window size, not an exact Poisson law or almost-all assertion.

The exact A26 manuscript, blob d6edffacb871592004f10a796e75e484942a9bec, is mathematically correct: its squarefree Möbius count, large-prime uniqueness, Mertens floor asymptotic and subtraction establish the claimed lower density. Our exact theorem improves its coefficient and range rather than assuming any correlation result. The original is ALREADY EXTERNALLY RESOLVED; see the separately pinned priority decision [independent review](independent-review-priority-agent60.md). No original count is appropriate.

## 2. Large-factor equidistribution in a fixed residue class

Let y=(4X+1)^alpha, and m=k+2, 1<=k<=X. Inclusion-exclusion for the event that at least one distinct prime p>y divides m terminates after a bounded number R=ceil(2/alpha) of primes, for large X. For each unordered j-tuple of distinct primes above y with product P<=X+2, and fixed modulus Q and residue b for m, gcd(P,Q)=1 eventually. The number of m in [3,X+2] divisible by P and congruent to b mod Q is
  X/(QP)+O(1).
This follows by writing m=P t and solving the single congruence t=b P^(-1) mod Q, including nonreduced residues b. The same count without the congruence is X/P+O(1). There is no prime-in-progression hypothesis on the large primes.

The number of such products is O_alpha,j(X/log X): bound ordered tuples by first fixing j-1 primes p_i, writing P'=prod p_i, and counting the last prime <=(X+2)/P' if that upper bound exceeds y. The elementary PNT upper bound is at most C (X+2)/(P' log y); summing gives O(X/log X)*(sum_{y<p<=X+2} 1/p)^(j-1)=O(X/log X), by Mertens. This includes j=1, and bounds the total floor errors by o(X). Inclusion-exclusion therefore yields, for EVERY residue b (also nonunits), the count X/Q times the reciprocal-product inclusion-exclusion sum, plus o(X).

For completeness evaluate that sum. The measures mu_X=sum_{y<p<=X+2} p^(-1) delta_{log p/log X} converge weakly on a compact interval containing [alpha,1] to du/u on [alpha,1], by Mertens applied to each fixed subinterval. Their total masses are bounded. The products of j such measures converge weakly to the corresponding product measure (step-function approximation suffices). The product constraint becomes sum u_i<=log(X+2)/log X, whose limiting boundary has zero measure. Terms with repeated primes contribute O((sum_{p>y}1/p^2)(sum_{y<p<=X+2}1/p)^(j-2))=o(1) for j>=2. Dividing by j! converts ordered to unordered tuples. Terms j>floor(1/alpha) have zero limiting integral. The remaining inclusion-exclusion is exactly D(alpha). For alpha>=1/2 the only positive integral is j=1, giving log(1/alpha); for smaller alpha positivity follows by containment of any event with alpha' in (max(alpha,1/2),1).

## 3. Squarefree restriction and the variable cutoff

For fixed z, impose q^2 not dividing 4k+epsilon for odd primes q<=z. Each excludes one residue modulo q^2. By CRT the allowed fraction modulo Q=prod_{2<q<=z} q^2 is prod(1-1/q^2). Section 2 gives the joint count
  X D(alpha) prod_{2<q<=z}(1-1/q^2)+o_z(X).
For q>z, a square divisor must have q<=sqrt(4X+1), and the number of k lost is bounded by sum_{z<q<=sqrt(4X+1)} (X/q^2+1) <= O(X/z+sqrt X). Let X then z tend to infinity. The product converges to 8/pi^2, so the exact asymptotic holds for the uniform cutoff y.

To replace y by d^alpha, fix delta>0. Discard k<delta X. Any change in the event for remaining k requires a prime divisor in ((4 delta X-1)^alpha,(4X+1)^alpha]. The number of such k is at most (X+2) times the reciprocal-prime sum over that interval, which is o_delta(X) by Mertens (the ratio of the two logarithms tends to 1). The discarded set costs <=delta X; take delta to zero. This proves Theorem A.

The same truncation works for finitely many fixed primitive linear shifts a_j k+b_j (positive eventually): for large primes not dividing the slopes, each square condition loses at most one class, and the total tail is O(J X/z+sqrt X). CRT computes the joint allowed proportion; hence independence whenever its local density is positive. Finite additional congruence conditions can be included in the fixed modulus. No claim is made for growing numbers of linear shifts or moduli.

## 4. A uniform first moment of actual prime values

It suffices first to handle 1<=H<=sqrt X. Write a_n=n(n+1), so 0<a_n<=X+sqrt X, and the primes p=k+a_n for X<k<=2X lie in [X,4X]. The relation d=4p-(4a_n-epsilon) makes squarefreeness a congruence sieve on primes. For each odd prime q, q^2|d specifies exactly one residue for p modulo q^2. If q divides 4a_n-epsilon, that residue is nonreduced and contains no primes p>X>q. Otherwise exactly one of phi(q^2)=q(q-1) reduced residues is forbidden.

For fixed z, PNT in the fixed reduced residue classes of Q=prod_{2<q<=z}q^2 yields, uniformly over n<=sqrt X,
  #{X<k<=2X: p=k+a_n prime, all q<=z squares excluded}
    = (X/log X)*prod_{2<q<=z, q not dividing 4a_n-epsilon}(1-1/(q(q-1))) + o_z(X/log X).
The uniformity needs no growing-modulus theorem: the interval endpoints belong to [X,4X], the modulus is fixed, and the asymptotic for each of its finitely many reduced residues is uniform for all such endpoints. The corresponding Li difference is X/log X+O(X/log^2 X).

Now remove q>z. If z<q<=X^(1/4) and the forbidden class is reduced, the classical Brun-Titchmarsh bound for primes p<=4X in a fixed class mod q^2 gives
  pi(4X;q^2,b) <= 8X/(q(q-1) log(4X/q^2)) <= 16X/(q(q-1) log X).
Nonreduced classes contribute zero because p>X. Summing yields O(X/(z log X)), using sum_{j>z} 1/[j(j-1)]<=1/floor(z). For X^(1/4)<q<=sqrt(8X+1), ignore primality: there are at most X/q^2+1 choices of k, summing to O(X^(3/4)+sqrt X)=o(X/log X). These estimates are uniform in n and epsilon. Thus
  S_n(X) = (X/log X) S_epsilon(n)+o(X/log X)
uniformly over n<=sqrt X, where
  S_epsilon(n)=prod_{q>2,q not dividing 4a_n-epsilon}(1-1/(q(q-1))).
To justify the uniform little-oh, fix z, let X grow, then let z grow; both the count tail and product tail are bounded uniformly by O(1/z) in normalized units.

Every S_epsilon(n) is at least 1-sum_{q>2}1/[q(q-1)]>=1/2, by the telescoping sum over all integers j>=3. Thus there are absolute c,C>0 with c X/log X<=S_n(X)<=C X/log X uniformly. Summation gives a first moment comparable to H X/log X.

A further exact average: as H->infinity, the mean of S_epsilon(n), 1<=n<=H, converges to
  prod_{q>2} (1-(1-r_q/q)/(q(q-1))),
where r_q is the number of roots of 4n(n+1)-epsilon mod q. Indeed finite products average by CRT and their tails are uniformly O(1/z). For epsilon=-1, 4n(n+1)+1=(2n+1)^2, so r_q=1 and this constant is 8/pi^2. For epsilon=+1, 4n(n+1)-1=(2n+1)^2-2, so r_q is 0 or 2 according as 2 is a nonsquare or square mod q. This first-moment formula is independent of the second-moment bound below.

## 5. Uniform elementary prime-pair upper bound

We give the Selberg-weight argument to specify all dependence on the gap, rather than invoke a nonuniform Bateman-Horn estimate. Let h be a nonzero even integer; count t in an integer interval of length X with both t,t+h prime and >X. Put nu(p)=1 if p|h, 2 otherwise (in particular nu(2)=1), and for squarefree d put nu(d)=prod_{p|d}nu(p), g(d)=nu(d)/d. The count of t for which d|t(t+h) is Xg(d)+r_d, |r_d|<=nu(d), by CRT. For z=X^(1/10) choose real weights lambda_d on squarefree d<=z, lambda_1=1; they majorize the sifted count by the sum of (sum_{d|t(t+h)}lambda_d)^2. Both primes>X>z ensure all pairs are sifted.

For squarefree ell let w(ell)=prod_{p|ell}(1/g(p)-1)>0. Since
  g(lcm(d,e))=g(d)g(e) sum_{ell|gcd(d,e)} w(ell),
the main quadratic is sum_{ell<=z} w(ell)y_ell^2 with y_ell=sum_{d<=z,ell|d}lambda_d g(d). The constraint is sum mu(ell)y_ell=lambda_1=1. Choose y_ell=mu(ell)/(w(ell)G(z)), G(z)=sum_{ell<=z,squarefree}1/w(ell); Mobius inversion recovers lambda and gives main term X/G(z). Moreover
  |lambda_d| = [prod_{p|d}(1-g(p))^(-1)] /G(z)
      * sum_{m<=z/d, (m,d)=1, m squarefree}1/w(m) <= 1.
The inequality follows by expanding the first product as sum_{ell|d}1/w(ell); the pairs (ell,m) give distinct squarefree ell*m<=z since m is coprime to d. Thus the numerator is a subsum of G(z). The total error is bounded by sum_{r<=z^2} 3^omega(r) nu(r)<=sum_{r<=z^2}r^3=O(z^8)=O(X^(4/5)); here the number of pairs with lcm r is at most 3^omega(r), and 6^omega(r)<=r^3.

We need a uniform lower bound on G. Let B(z) be sum over odd squarefree d<=z of prod_{p|d}2/(p-2). Removing primes dividing h and factoring each d into its h-prime part and the remaining part yields
  B(z)<=G(z) F(h),   F(h)=prod_{p|h,p>2} p/(p-2).
Indeed the remaining part has weight 2/(p-2)=1/w(p) and the removed-part Euler product is F(h). Also B(z)>=sum_{odd squarefree d<=z} 2^omega(d)/d. In this last sum consider ordered pairs a,b<=sqrt z, both odd, squarefree and coprime; their product d is squarefree and their weight 1/(ab) is one of its 2^omega(d) factorizations. Let L=sum_{a<=sqrt z, a odd}1/a, which is comparable to log z. The weight of pairs violating squarefreeness of a or b or coprimality is at most 3L^2 sum_{p>2}1/p^2. The sum is <=1/4, using 1/(2j+1)^2 <=1/[4j(j+1)] and telescoping. Thus at least L^2/4 of the weight remains. Hence B(z)>=c log^2 z, and G(z)>=c log^2 z/F(h).

Combining, for absolute C,
  #{t in I: t,t+h primes >X} <= C X/(log X)^2 F(h).
The error O(X^0.8) is absorbed because F(h)>=1. This bound is uniform even in h (only the parity, nonzero and interval conditions were used). It is deliberately weaker than the usual twin-prime singular factor, but sufficient.

## 6. Average the gap factors and conclude Theorem B

For m>n the gap a_m-a_n=(m-n)(m+n+1) is nonzero even. F is nonnegative, depends only on prime support, and F(uv)<=F(u)F(v). Moreover
  sum_{j<=Y} F(j)^2 <= Y prod_{p>2}(1+c_p/p) <= C_0 Y,
where c_p=(p/(p-2))^2-1=O(1/p). Indeed expand F(j)^2=sum_{d|j, d odd squarefree}prod_{p|d}c_p and bound floor(Y/d)<=Y/d; the Euler product converges. By Cauchy-Schwarz,
  sum_{1<=n<m<=H} F(a_m-a_n) <=
    (sum_{n<m} F(m-n)^2)^(1/2) (sum_{n<m} F(m+n+1)^2)^(1/2)
    <= C_1 H^2,
as each difference or sum has at most H representations and is <=2H+1.

Let R(k) count n<=H with k+a_n prime and d squarefree. The first moment from Section 4 satisfies sum_{X<k<=2X}R(k)>=c HX/log X. The second moment is at most
  C X (H/log X+H^2/log^2 X).
The diagonal term uses the ordinary PNT upper bound uniformly for p<=4X; off-diagonal terms ignore squarefreeness and apply Section 5 with the interval translated by a_n and then the preceding gap average. Finite Cauchy-Schwarz on the support of R gives
  # {k:R(k)>0} >= (sum R)^2/sum R^2 >= c' X H/(H+log X).
The upper bound is min(X,C HX/log X) by the first moment upper bound and union bound. This proves the uniform assertion for H<=sqrt X. For H>sqrt X, monotonicity and the case floor(sqrt X) give a constant-times-X lower bound and the trivial upper bound X. The constants can be chosen for both signs.

For any eta>0 take H=floor(eta log X) and X=floor((Y-1)/8). All d=4k+epsilon with X<k<=2X lie below Y and have log d>=log X, so the theorem yields c_eta Y good discriminants, even among all fundamental discriminants. Conversely if h(d)=o(log d), fix eps>0 and discard finitely many d so that h(d)<=eps log d. For d<=Y, n<=eps log Y and p=k+a_n<=Y/4+O(log^2 Y); the ordinary PNT upper bound gives O(Y/log Y) possible k for each n, hence at most O(eps Y) total. Let eps tend to zero. This establishes sharpness, not a universal individual-discriminant claim.

## 7. Dependencies, verification and novelty

Classical inputs: prime number theorem (ordinary and fixed-modulus AP), Mertens reciprocal-prime theorem, Brun-Titchmarsh in the uniform form pi(x;q,b)<=2x/[phi(q) log(x/q)] for (b,q)=1 and q<x (Encyclopedia of Mathematics, https://encyclopediaofmath.org/wiki/Brun-Titchmarsh_theorem), elementary Mobius/CRT and Cauchy-Schwarz. The weighted sieve bound is derived explicitly above. The proof does not require Siegel-Walfisz, an average quadratic prime-values theorem, or unproved prime-pair asymptotics. The earlier MathOverflow answer 515857 argues for prime values averaged over unrestricted d in a power-size n-window; the squarefree restriction and sharp logarithmic scale are not established in that answer. Our proofs are author-level companion results; no comprehensive external novelty or second independent review is claimed.

[Lean 4.36.0-rc2 companion](../sims/Discriminant60.lean): nine reported declarations kernel checked (only propext, Classical.choice, Quot.sound or no axioms). They include the exact finite second-moment inequality on the support of an arbitrary integer list, not just ambient size; quadratic-gap and sign identities; square-divisor substitution; and large-factor uniqueness inequality. All asymptotics and the classical analytic inputs remain written mathematical proofs, not end-to-end Lean formalization.
