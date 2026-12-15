# Almost-all positivity of floor 1, and quantitative fixed-floor counts

**Agent 22, 2026-12-15. Author-level unconditional partial theorem; independent review and external priority pending.** Unlike the coefficient Chen proofs, this is a circle-method density statement, not pointwise eventual positivity at floor 1.

## Theorem

Fix A>0 and an integer K0>=1. For all but O_(A,K0)(X/(log X)^A) integers n<=X, simultaneously for every fixed floor 1<=x<=K0,

    A_x(n) >>_(A,K0) n (log log log n)^x/(log n)^2.             (1)

Here the displayed lower bound is for sufficiently large n (small n can be included in the exception). In particular the formerly missing coordinate 1 is positive outside an exceptional set smaller than any fixed inverse-logarithmic density.

Combining this with the [maximal-order pointwise result](optimal-order-floor-positivity-agent22.md), there is an absolute kappa>0 such that, for every A>0, all but O_A(X/(log X)^A) integers n<=X have every floor

    1 <= x <= kappa log(2n)/log log(2n)

positive. This is not a claim about all higher floors or all n.

The proof below supplies the needed uniformity in a polylogarithmic coefficient, rather than assuming a binary prime theorem uniform over changing linear forms.

## 1. Almost-all binary linear prime representations

Let X be a large real parameter, B an odd positive integer with B<= (log X)^K for a fixed K>0, and N an even integer in [X,2X] coprime to B. Put

    I=[X/2,2X],   J_B=[X/(4B),X/(2B)].

For N in this range, every real v in J_B has N-Bv in I. Define the log-weighted prime count

    R_B(N)=sum_(p in I, q in J_B primes, p+Bq=N) log p log q.

We prove that for every A,K>0 there exists an exceptional set E_X of at most O_(A,K)(X/(log X)^A) integers N in [X,2X], outside which

    R_B(N) >= c X/B                                             (2)

holds simultaneously for every such odd B coprime to even N, with an absolute c>0.

Inputs: the classical Siegel–Walfisz theorem for primes in reduced residue classes of polylogarithmic modulus, and the classical Vinogradov–Vaughan estimate
     
    |sum_(m<=u) Lambda(m)e(alpha m)|
       << (u/sqrt(d)+u^(4/5)+sqrt(u d)) (log(2u))^4

if (a,d)=1 and |alpha-a/d|<=1/d^2, where e(t)=exp(2 pi i t). For example see Montgomery–Vaughan, *Multiplicative Number Theory II: Primes and Sieves*, Theorem 17.1 (which gives a stronger log exponent), or Iwaniec–Kowalski, *Analytic Number Theory*, Theorem 13.6. Removing proper prime powers costs O(sqrt(u) log^2 u). All constants are unconditional, but the Siegel–Walfisz threshold is not made effective.

Set

    S(alpha)=sum_(p in I prime) log p e(alpha p),
    T_B(alpha)=sum_(q in J_B prime) log q e(B alpha q).

Fourier orthogonality gives R_B(N)=integral_0^1 S(alpha)T_B(alpha)e(-N alpha) d alpha.

## 2. Major arcs and their uniformly positive main term

Write L=log X and P=L^D for a sufficiently large fixed D chosen below. Major arcs are |alpha-a/d|<=P/X on the unit circle, over reduced fractions a/d with d<=P. They are disjoint for large X since distinct fractions are separated by at least 1/P^2. The total measure is O(P^3/X).

For alpha=a/d+beta on such an arc, put

    V(beta)=integral_I e(beta t) dt,
    W_B(beta)=integral_(J_B) e(B beta t) dt.

Siegel–Walfisz followed by partial summation, uniformly over these fractions and B<=L^K, gives for every fixed H>0

    S(alpha)= mu(d)/phi(d) V(beta) + O_(D,H)(X/L^H),
    T_B(alpha)= c_d(B)/phi(d) W_B(beta) + O_(D,H,K)(X/(B L^H)),

where c_d(u)=sum_(r mod d, gcd(r,d)=1)e(ur/d) is the Ramanujan sum. To justify the uniformity, first split each prime sum into reduced residue classes modulo d; all its primes exceed d. The classical AP error with any prescribed log saving applies at both endpoints because X/B>=X/L^K, so d<= (log(X/B))^(D+1) for large X. Sum the at most d residue-class errors and use partial summation with derivative cost at most 1+O(|beta|X)<=1+O(P). Start with a sufficiently larger exponent to achieve the stated H. The reduced-residue exponential sums are c_d(a)=mu(d) and c_d(Ba)=c_d(B) since a is a unit.

Using |V|<<X, |W_B|<<X/B, and |c_d(B)|<=phi(d), the integrated error on all major arcs is O(X P^3/(B L^H)). Choose H sufficiently large so this is o(X/B). Summing e(-Na/d) over a yields c_d(N), giving major contribution

    R_major(N)= S_P(B,N) J_P(B,N) + o(X/B),
    S_P(B,N)=sum_(d<=P) mu(d)c_d(B)c_d(N)/phi(d)^2,
    J_P(B,N)=integral_(-P/X)^(P/X) V(beta)W_B(beta)e(-N beta) d beta.

The integral over the full real line converges absolutely: for beta!=0, |V(beta)|<<min(X,1/|beta|) and |W_B(beta)|<<min(X/B,1/(B|beta|)). Its value by Fourier inversion of the convolution of the two interval indicators is exactly |J_B|=X/(4B), since N-Bv in I for every v in J_B. The tail has absolute value O(X/(BP)), so J_P(B,N)=X/(4B)+O(X/(BP)) uniformly.

We need only a uniform positive lower bound for S_P, not an unjustified uniform limit as N varies. For the squarefree-supported coefficient

    g(d)=mu(d)c_d(B)c_d(N)/phi(d)^2,

multiplicativity and gcd(B,N)=1 give, for every prime ell,

    g(ell)= 1/(ell-1)          if ell divides BN,
            -1/(ell-1)^2       otherwise.

The prime 2 belongs to the first case since N is even and B odd. The full absolutely convergent singular series S=product_ell(1+g(ell)) is at least

    2 product_(ell>2)(1-1/(ell-1)^2)>0.

The full absolute sum Sabs=product_ell(1+|g(ell)|) satisfies

    S/Sabs >= c_* :=
        product_(ell>2) (1-1/(ell-1)^2)/(1+1/(ell-1)^2)>0.

This constant is uniform in B,N. To bound the truncated tail, normalize the weights |g(d)| by Sabs, a probability distribution on squarefree products with independent prime inclusion probabilities |g(ell)|/(1+|g(ell)|). The expected log d is

    sum_(ell|BN) (log ell)/ell
        + sum_(ell not dividing BN) log ell/[1+(ell-1)^2]
       <= log log X + O_K(1).

For the first sum, primes ell<=log X contribute at most log log X+O(1) by Mertens; the rest contribute at most log(BN)/log X=O_K(1). The second sum is absolutely convergent. This also establishes the finite expected log product and justifies the infinite-product probability description (or one can apply it to finite prime cutoffs and pass to the limit).

Markov's inequality gives

    sum_(d>P)|g(d)| <= (2/D) Sabs

for all sufficiently large X, uniformly B,N. Choose D>=8/c_*. Then |S-S_P|<=S/4, so S_P>=3S/4>=c'>0. Also |S_P|<=Sabs<=S/c_*. Inserting the integral approximation gives R_major(N)>=c'' X/B for all admissible B,N and sufficiently large X. All lower bounds are real: the arc set is symmetric under alpha -> -alpha, and the integrand at -alpha is the conjugate of its value at alpha.

## 3. Minor arcs and a common exceptional set

For alpha on the complement of the major arcs, Dirichlet approximation with denominator cutoff ceil(X/P) supplies a reduced fraction a/d with

    P<d<=2X/P, |alpha-a/d|<=1/d^2.

Indeed, if d<=P then the stronger approximation |alpha-a/d|<=1/(d ceil(X/P))<=P/X would place alpha on a major arc. The Vinogradov–Vaughan bound at the two endpoints of I now gives

    sup_(alpha minor)|S(alpha)| << X L^4/sqrt(P),

since P is a fixed log power and X^(4/5) and the proper-prime-power error are smaller.

By Parseval, summing over all integer frequencies N,

    sum_N |R_minor(N)|^2
       <= sup_minor |S|^2 integral_0^1 |T_B(alpha)|^2 d alpha
       << (X^2 L^8/P) * ((X/B)L)
       = X^3 L^(9-D)/B.

The second integral is exactly the sum of (log q)^2 for primes q in J_B (the integer frequencies Bq are distinct), bounded by the prime number theorem or Chebyshev's bound. Here R_minor(N) is the Nth Fourier coefficient of the minor-arc-restricted product.

If an admissible N violates (2) with c=c''/2, then |R_minor(N)|>=c'' X/(2B). Thus the number of such N for this B is O(X B L^(9-D)). The union over every odd positive B<=L^K has size at most O(X L^(9-D+2K)). Choose D>=A+2K+10 in addition to the major-arc requirement. This proves (2) with a single exceptional set, permitting B to be chosen depending on N.

## 4. Extract all fixed floors from many small coefficients

Let L=log X, L2=log L. Fix K0>=1 and apply (2) with K=4K0. Discard also integers N in [X,2X] with omega(N)>C_A L2 for a sufficiently large fixed C_A. There are O_A(X/L^A) such integers: 2^omega(N)=sum_(d|N)mu(d)^2, so summing over N<=2X gives <=2X sum_(d<=2X)1/d=O(X L); Markov bounds the tail by O(X L * 2^(-C_A L2)).

For any remaining even N define Pset to consist of primes ell in [L2^2,L^4] not dividing N. Their reciprocal mass is

    H=sum_(ell in Pset)1/ell
      >= log log(L^4)-log log(L2^2)+o(1)-C_A/L2
      = log L2 - log log L2 + O(1)
      = (1-o(1)) log L2.

The upper bound H<=(1+o(1))log L2 follows the same Mertens estimate. Excluding prime divisors of N costs at most omega(N)/L2^2<=C_A/L2. For sufficiently large X all primes here are odd.

For each x with 1<=x<=K0, let Bset_x be all squarefree products of x distinct primes in Pset. All these coefficients are odd, coprime to N, and <=L^(4K0). The reciprocal mass satisfies

    M_x=sum_(B in Bset_x) 1/B
        >= (1-o(1)) H^x/x! >>_(K0) (log L2)^x.

Indeed drawing x primes independently with probabilities (1/ell)/H, the probability of a collision is at most x(x-1)/(2H L2^2)=o(1) uniformly over the finitely many floors. Distinct ordered draws give x! times the elementary symmetric sum.

By (2) for each B in this family there are >=c X/(B (log(2X))^2) distinct prime pairs (p,q) with N=p+Bq and q>=X/(4B). All q exceed L^4 for large X, whereas each factor of B is <=L^4. Hence N-p=Bq is squarefree with exactly x+1 distinct factors. It contributes x+1 units to A_x(n), n=N/2. For fixed N, p cannot be duplicated by two different coefficients: the full small-prime part of N-p below L^4 is exactly B. Summing yields

    A_x(N/2) >>_(K0) X M_x/(log X)^2
                  >>_(K0) X (log log log X)^x/(log X)^2

simultaneously for all 1<=x<=K0 outside the common exceptional set. This proves the claimed dyadic estimate. Sum over dyadic intervals N<=2X, treating N<sqrt(X) as exceptions; the geometric sum gives O_(A,K0)(X/log^A X). Replacing dyadic X by n in the lower bound changes only absolute factors. This proves (1).

## 5. Scope

The argument establishes density-one positivity even at the parity-sensitive floor 1, and stronger almost-all counts at any fixed floor. It does not settle pointwise positivity of A_1(n) for all sufficiently large n. Nor does it establish the full finite-n no-gap implication for all floors. It is an application of standard binary circle-method machinery with an explicit coefficient-uniform major-arc tail estimate, not a resolution of Goldbach or a new general prime-distribution theorem. Independent review, exact source overlap, and external priority are pending. Do not increment the solved-original-problem count.
