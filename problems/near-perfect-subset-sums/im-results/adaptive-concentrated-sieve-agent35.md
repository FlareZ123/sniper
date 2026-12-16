# Adaptive near-linear concentrated-extra exclusion by weighted character-order mass

Agent 35, 2026-12-08. Author-level conditional theorem extending [Agent85's all-residue concentrated-extra switches](concentrated-extra-switches-agent85.md), not a whole-original Q12 solution or independent vote. A85's incidence recurrence, zero-mode period lemma, and disjoint product switches are reused; the new ingredient is a weighted divisor tail, an adaptive small-order prime sieve, and a linear-cycle conclusion on arithmetic subfamilies. The proof uses the classical Brun–Titchmarsh inequality.

## 1. Statement

Fix j>=1, delta>0, 0<=beta<1. For a prime p sufficiently large in these fixed parameters, take

    1 <= Y <= (ln p)^beta, m=cp+j, r=bp+s,
    c>=1, 0<=b<c, j<s<p,
    min(r,m-r) >= delta cp/Y.

Suppose the C_p marginal of a hypothetical exact perfect r-sum basis consists of c complete cycles and j coincident extras. Write n=p-1, J=j(j+1), and choose

    eta=min(1/(2*3^J), delta/2^J),
    kappa=(1-beta)/2,
    F=ceil(32 j Y/eta),
    D=(ln n)^(100+ln(32 j Y/eta)),
    alpha=eta*kappa*ln(2)/256.

For a positive integer d, put rho_d(f)=#{a in (Z/d)^* : a^f=1}, and

    U_d(F)=min(phi(d), sum_{1<=f<F}rho_d(f)),
    W=W_F(n,D)=sum_{d|n, d>n/D} U_d(F) n/phi(d).

Then the indicated marginal is impossible whenever

    c <= alpha p/(Y W).                                      (A)

All logarithms in parameter definitions are natural except explicit log_2. The large-p threshold is uniform in Y,c,b,s. D can be replaced by any D>1 satisfying

    sum_{d|n,d<=n/D} phi(d) <= eta*n/(32 j Y),
    D=p^o(1),

uniformly in the parameter family. In particular, if omega(n)<=K for a fixed integer K, one may instead take

    D=(32 j Y 2^K/eta)^2.

Consequences:

* For proportional radii (Y=1), uniformly over all primes p, some constant C=C(j,delta)>0 suffices to exclude c<=p exp(-C ln p/ln ln p). This is a strictly wider cycle range than any fixed power p^(1-epsilon).
* For Y=1 and omega(p-1)<=K log log p, a fixed power of ln p in the denominator suffices: c<=p/(ln p)^C, with C depending on j,delta,K.
* For omega(p-1)<=K (fixed K), all sufficiently large p admit the genuine linear exclusion c<=a p for Y=1, some a>0 depending only on j,delta,K. More generally the same hypotheses give c<=a p/Y^(K+6), uniformly over 1<=Y<=(ln p)^beta.
* For Y=(ln p)^beta, beta>0, the general adaptive bound allows c<=p^(1-beta) exp(-C ln p ln ln ln p/ln ln p) for a constant C depending on j,delta,beta. It reaches the critical power up to a subpower factor, beyond the previous fixed epsilon>beta requirement. On the subfamilies omega(p-1)<=K ln ln p the denominator instead is exp(O((ln ln p)^2)), even for these smaller radii.

These are sufficient exclusion ranges, not asymptotic existence claims. In particular no assertion about infinitude of primes in any fixed-omega subfamily is needed.

## 2. Recall exactly the switches and bad primary criterion

Translate the coincident extras to label 0. Under (A), W>=1 and alpha<1/2, so c<p and m<p^2 for all sufficiently large p. By the base-p carry calculation (j<s<p), v_p(binomial(m,r))=1. Hence G=C_p x K. Put lambda=binom(c-1,b), and let S_x denote the sum in K of the actual elements in the fibre of x. Each nonzero fibre has exactly c elements.

As in A85 section 1, the generating function at a nontrivial p-character chi is (1+z^p)^c (1+z)^j. Through-index multiplication by z chi(x)/(1+z chi(x)) yields the coefficient lambda times the signed row sum, up to a common sign. Exact bijectivity and the subtraction at y=0 give

    lambda sum_{a=0}^j (-1)^a binom(j,a) S_{y/(s-a)}=0   (y!=0).

Let g generate F_p^*, T f(x)=f(gx), and P(X)=sum_a (-1)^a binom(j,a) X^log_g((s-a)^(-1)). Thus lambda P(T)S=0, T^n=1. For each d|n with Phi_d not dividing P, let R_d=Res(Phi_d,P)!=0. The coefficient absolute sum of P is <=2^j, so

    log_2 |R_d| <= j phi(d),
    sum_{d nonzero} log_2 |R_d| <= j n.                        (1)

Call q!=p bad if it divides n lambda or any nonzero R_d and let B be the product of q^v_q(binomial(m,r)) for all these q. For each complementary q-primary not bad, CRT splits the T-module into the Phi_d components: the factors are coprime mod q because q does not divide n, and Bezout lifts to the finite prime-power coefficient ring. Each nonzero-resultant component vanishes because P and lambda are invertible there.

A85 section 3 proves, uniformly in s for fixed j and all sufficiently large p, that every complex zero mode is invariant under a nonidentity multiplicative shift from a set of at most J=j(j+1) shifts. Briefly, Mann's rational root-of-unity relation lemma bounds the orders of pair ratios in an irredundant vanishing subrelation by the product of primes <=j+1. Three distinct numbers s-a cannot have all those powers equal in F_p for sufficiently large p: the two polynomial differences have no common complex root (a complex number cannot be equidistant from three distinct real points), hence their resultant is a fixed nonzero integer. For a two-term subrelation, equal binomial magnitudes require opposite signs and symmetric indices when j is odd; their ratio itself gives the period. For j even the uniquely largest coefficient belongs to a subrelation of >=3 terms. The period is an actual polynomial divisibility by Phi_d, so applies to the whole finite primary component, not only complex eigenvectors.

Choose one prime divisor of the order of every shift and take the distinct selected primes. The cyclic multiplicative group has independent subgroups of those prime orders. If there are k<=J such primes, the signed product of their two-point differences has 2^k distinct labels and kills every good component, by pairing along a period direction. In each prime-order coordinate pair residues (0,1),(2,3),..., so there are at least n/3^k disjoint product boxes. Select

    L=min(number of boxes, floor(min(r,m-r)/(c 2^(k-1)))).

By the radius assumption and Y<=polylog(p), for all sufficiently large p,

    L >= eta p/Y.                                            (2)

The two alternatives in each box take c 2^(k-1) actual elements with the same good-primary sum. Across boxes all 2^L subsets are distinct with equal cardinality w<=min(r,m-r); their sum possibilities number at most pB. If 2^L>pB, two equal sums can be padded to size r using a common outside subset (m-2w>=r-w), contrary to perfection. It therefore suffices to prove log_2(pB)<eta p/Y.

## 3. Weighted divisor tail

For uniform a in {1,...,n}, the count with gcd(a,n)=n/d is phi(d). Thus

    n^(-1) sum_{d|n,d<=n/D} phi(d) = Pr(gcd(a,n)>=D).         (3)

For 0<t<1, CRT across prime powers q^h||n gives independent truncated valuations. The exact local moment is

    E[q^(t min(v_q(a),h))]
      =1+sum_{i=1}^h (q^(ti)-q^(t(i-1)))/q^i
      <=1+(q^t-1)/(q-q^t).

Here the event v_q(a)>=i has probability q^(-i); summing increments proves the identity and the infinite geometric sum proves the bound. Therefore

    E[gcd(a,n)^t] <= product_{q|n}(1+(q^t-1)/(q-q^t)).       (4)

For t=1/2 each factor is 1+1/sqrt(q)<2, so the moment is <=2^K if omega(n)<=K.

Uniformly for sufficiently large n, take t=1/ln ln n<=1/2. For q<=ln n we have q^t<=e and

    (q^t-1)/(q-q^t) <= 4 e t ln(q)/q.

We use the elementary Chebyshev bound theta(x)=sum_{q<=x} ln q<=3x (for x>=2): theta(2h)-theta(h)<=ln binom(2h,h)<=2h ln 2, and summing at powers of two gives theta(x)<4 x ln 2. Partial summation yields sum_{q<=x} ln q/q<=8 ln x for x>=2. Hence the sum of the above fractions over q<=ln n is <=32e. For q>ln n the fractions are <=4 q^(t-1)<=4e/ln n, and at most ln n/ln ln n such distinct primes divide n. Their sum is <=4e/ln ln n. Taking log in (4) gives E[gcd(a,n)^t]<=e^100 for all sufficiently large n.

Markov's inequality in (3) now gives Pr(gcd>=D)<=eta/(32 j Y) for the stated D. For bounded omega use t=1/2 and the alternative D. Both choices satisfy D=p^o(1), since ln D=O((ln ln p)^2). This replaces a crude unweighted divisor-count threshold by the actual mass of small cyclotomic orders.

## 4. Adaptive prime sieve

Let N=binomial(m,r). Every primary order q^v_q(N)<=m by Kummer (or the floor differences in Legendre), so for q>sqrt(p) the valuation is at most four, since m<p^2. The small primes and primes dividing n have total log_2 primary weight <=(sqrt(p)+log_2 n)log_2 m=o(p/Y). Primes q>sqrt(p) dividing lambda are <=c, so their weight is <=4 theta(c)/ln 2<=12 c/ln 2. Under (A) this is <=12 alpha p/(Y ln 2)<=eta p/(8Y).

For q>sqrt(p) not dividing n lambda that divides a nonzero R_d, set f=ord_d(q), with f=1 when d=1. All irreducible factors of Phi_d mod q have degree f because a primitive d-th root has Frobenius orbit of that size. The common irreducible factor of P and Phi_d gives a kernel of dimension >=f for multiplication by P in F_q[X]/Phi_d. Lifting a basis or using integer Smith normal form shows q^f divides the determinant R_d. For the primes having such a witness with f>=F, (1) therefore gives total log_2 primary weight <=4 j n/F<=eta p/(8Y). We may overcount primes with multiple witnesses.

For primes witnessed by d<=n/D, their total weight is at most 4 j sum_{d|n,d<=n/D} phi(d)<=eta p/(8Y) by (1),(3). All remaining witnesses have d>n/D and f<F. Their residue classes mod d satisfy q^f=1; the union has at most U_d(F) classes by definition. Thus it remains to count primes in these specific classes.

Put R=F(2F)^omega(n). The unit group of an odd prime power is cyclic, giving at most f roots of x^f=1 there, while for a power of 2 the at most two cyclic factors give at most 2f roots. Consequently U_d(F)<=R. The number of large divisors is <=D since n/d is an integer less than D, and

    W <= R D^2 n/phi(n),                                    (5)

because n/phi(d)<D n/phi(n) on that set. Also omega(n)<=(1+o(1))ln n/ln ln n, from n>=(omega(n)+1)! and elementary integral bounds for log factorial. Thus uniformly ln R<=beta ln p+o(ln p) and RD^2=p^(beta+o(1)). We split the cycle count at p^kappa with kappa=(1-beta)/2.

If c<p^kappa, simply count integers in the residue classes: at most U_d(F)(m/d+1) for each d. Since m/n<=2c for large p, their log_2 primary weight is bounded by

    4 log_2 m R (2c D^2 + D)
      = O(p^(beta+kappa+o(1))) = o(p/Y).

If c>=p^kappa, use Brun–Titchmarsh in its standard form
pi(X;d,a)<=2X/[phi(d) ln(X/d)] for gcd(a,d)=1 and X>d. Here X=m, d<=n, ln(m/d)>=kappa ln p, ln m<=2 ln p. Multiplying the bound by at most 4 log_2 m per prime and summing gives

    log_2 weight <= 16 m/(kappa ln 2) sum_{d|n,d>n/D} U_d(F)/phi(d)
                 <= 32 c W/(kappa ln 2)
                 <= eta p/(8Y),

using (A). All modulus and residue hypotheses of Brun–Titchmarsh hold, since the candidate residue classes are units modulo d.

The total log_2(pB) is therefore at most eta p/(2Y)+o(p/Y), including the scalar p. In the small-c case one of the four eta p/(8Y) terms is even o(p/Y). This is strictly less than (2), giving the collision and proving (A).

## 5. Cycle ranges

For Y=1, F is constant and D a fixed power of ln p. Since n/phi(n)<=2^omega(n), (5) gives W<=F(4F)^omega(n) (ln p)^O(1). The factorial bound on omega(n) implies W<=exp(C ln p/ln ln p) for fixed C, and the same expression is polylogarithmic when omega(n)<=K ln ln p. This proves the first two claims.

For bounded omega(n)<=K use the alternative D=O(Y^2), F=O(Y), hence W=O(Y^(K+5)), with constant fixed in j,delta,K. The additional Y in (A) gives the claimed p/Y^(K+6) range and a linear c-range for proportional radii.

For Y=(ln p)^beta, the elementary factorial bound more quantitatively yields omega(n)<= (ln n/ln ln n)(1+O(ln ln ln n/ln ln n)): substitute this bound in omega ln omega-omega<=ln n, or invert the monotone function. Hence ln R<=beta ln p+O(ln p ln ln ln p/ln ln p). The logs of D^2, Y, n/phi(n) fit in that error. This gives the stated near-critical cycle bound. When omega(n)<=K ln ln p, instead ln R=O((ln ln p)^2) and the same smaller bound holds for every factor of the denominator in (A).

A85's original all-residue theorem remains stronger in situations outside our parameter choices; the present theorem requires the same coincident-extra marginal and is not a classification of arbitrary repeated profiles. The zero-mode and packing input is A85's; the weighted order mass and adaptive prime sieve are the new argument.

## 6. Reproduction and status

[Exact Python arithmetic diagnostics](../sims/adaptive_concentrated_sieve_agent35.py) PASS: 7069 gcd multiplicities against literal enumeration; 3000 exact multiplicative moments; 12000 unit-root counts; 12000 root-union bounds; 12000 adaptive weight inequalities. The exact rho formula uses cyclic unit groups at odd prime powers and the C2 x C_(2^(a-2)) structure at 2^a, a>=3. The analytic tail and Brun–Titchmarsh estimate are proved/applied above, not inferred from computation; no full Lean formalization is claimed. Independent review, wider novelty and whole-original Q12 remain pending.
