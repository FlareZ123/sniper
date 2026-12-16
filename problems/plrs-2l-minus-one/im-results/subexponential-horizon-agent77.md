# A subexponential universal Brown-gap test via denominator arithmetic

Agent 77, 2026-12-13. Author-level companion theorem; independent review requested. Extends the polynomial noncritical-root horizon and A45's root-two classification. The key external input is the proved Schinzel-Zassenhaus bound, not a conjecture.

## 1. Statements

There is a universal finite completeness-test horizon of size

    exp(O(sqrt(L log L)))

for length-L positive linear recurrence sequences (L>=2). In the critical principal-root-2 sector there is a stronger dichotomy:

* If the reduced rational Brown denominator Q is not a product of cyclotomic polynomials up to sign, a negative gap occurs by term 12 L^3+2L-1.
* If Q is a squarefree cyclotomic product, the gaps are periodic from the start, and testing one period p suffices.
* If Q is a cyclotomic product with multiplicities, a negative gap occurs by term p+2L p(p+L)+L, where p is the lcm of the orders of its distinct factors. In every cyclotomic case p<=exp(10 sqrt(L log(4L))).

Combining with the separate bound of 640 L^4+1 for principal root below 2 and 3L-1 above 2 gives the stated subexponential general horizon. This improves the previous 2^(O(L^2)) state-count bound. The cubic delay lower bound remains in the repeated-cyclotomic case; the sharp universal order is still open.

## 2. Integer rational Brown series and uniform boundedness

Take principal root exactly 2. Set h_n=H_(n+1), b_n=B_(n+1), C=sum c_i z^i, and 1-C=(1-2z)R with R=sum_(j=0)^(L-1)r_j z^j. Here r_0=r_1=1, r_j>=1, r_j<=2r_(j-1), by positivity of the original coefficients and c_L>0; c_1=1 follows from the root equation. Put M=R(1)-L. The exact Brown identity is

    G(z)=sum b_n z^n = (R-S_L)/((1-z)R),       S_L=1+...+z^(L-1),
    R G=(R-S_L)/(1-z).                                      (1)

The right side of the latter equation has coefficients between 0 and M, constant M from index L-1 onward. Because R has nonnegative coefficients and r_0=1, any nonnegative prefix of b is bounded above by M. Also R(1)<=2^(L-1), so M<2^(L-1). If M=0 then all r_j=1, G=0 and the sequence is complete. Assume M>=1.

For G nonzero write G=P/Q in lowest terms, normalized Q(0)=1. The polynomials P,Q have integer coefficients: before reduction the numerator and denominator are integer polynomials and the denominator has constant coefficient 1, so Gauss's lemma allows all common factors to be canceled in Z[z], with each factor's constant coefficient a unit. The fraction is proper since the original numerator has degree <L and denominator degree L. Write d=deg Q<=L, d>=1. The integer b_n satisfy the homogeneous order-d recurrence from n=d onward, with no recurrence of smaller order valid from its initial index onward.

## 3. Noncyclotomic denominators: a cubic bound

External input: V. Dimitrov, *The Schinzel-Zassenhaus conjecture*, Annals of Mathematics, https://annals.math.princeton.edu/articles/22975 (accepted 2026-08-27; also arXiv:1912.12545, https://arxiv.org/abs/1912.12545). Its explicit polynomial form is: an integer degree-d polynomial with constant term 1 is either a cyclotomic product or has a root of modulus at most 2^(-1/(4d)). Apply it to Q.

Let T be the d-by-d companion matrix taking each row (b_n,...,b_(n+d-1)) to (b_(n+1),...,b_(n+d)). Its eigenvalues are reciprocal roots of Q. In the noncyclotomic case at least one eigenvalue alpha has |alpha|>=2^(1/(4d)).

For k>=0 define the d-by-d Hankel matrix A_k=(b_(k+i+j))_(0<=i,j<d). Then A_k=A_0 T^k. The integer matrix A_0 is invertible: otherwise some nonzero vector v is in its nullspace. The sequence u_n=sum_(i=0)^(d-1)v_i b_(n+i) has first d entries zero and satisfies the same order-d recurrence at all n>=d, so it vanishes for every n. Taking the largest index i with v_i nonzero gives a homogeneous recurrence for b of order <=d-1, valid starting at that index, contradicting minimality of the reduced denominator degree. Thus |det A_0|>=1.

Suppose all b through index k+2d-2 are nonnegative. They are at most M by (1). The adjugate formula bounds each entry of A_0^(-1) by (d-1)! M^(d-1). Consequently each entry of T^k=A_0^(-1)A_k has modulus at most d! M^d, and its maximum-row-sum norm is at most d d! M^d. In particular

    2^(k/(4d)) <= |alpha|^k <= d d! M^d.

Since d<=L, M<2^(L-1), and log_2 L<=L, the logarithm base 2 of the right side is at most 2L^2+L<3L^2 for L>=2. Taking k=12L^3 contradicts this inequality. So a negative gap occurs by term k+2d-1<=12L^3+2L-1. This argument controls cancellation and initial amplitudes by the exact integer Hankel determinant; it does not merely infer early failure from asymptotic exponential growth.

## 4. Cyclotomic denominators: a finite-difference bound

Suppose Q is a product of cyclotomic factors up to sign. Let p be the lcm of their orders and e_max the largest multiplicity. Then Q divides (1-z^p)^e_max. Properness implies that

    G(z)=V(z)/(1-z^p)^e_max,  deg V<p e_max.

Thus for each 0<=i<p the sequence b_(i+kp), k>=0, is the restriction of a polynomial in k of degree at most e_max-1. To justify this even at small k, extract coefficients from the numerator and binomial expansion: for a numerator term z^(i+jp), 0<=j<e_max, the binomial polynomial binom(k-j+e_max-1,e_max-1) vanishes for 0<=k<j because its top is a nonnegative integer less than e_max-1. Hence the polynomial formula is valid from k=0.

If Q is squarefree, e_max=1 and b is periodic of period p, so one period suffices. Otherwise some residue polynomial has degree e>=1: if all were constant the series would have denominator dividing 1-z^p, contradicting the nontrivial multiplicity in its reduced denominator. We use a stronger bound on nonnegative prefixes than M.

For any full block I={ap,...,ap+p-1} contained in a nonnegative prefix with at least L-1 following nonnegative gaps, sum the coefficient identity (1) over n=ap,...,ap+p+L-2. Every term r_j b_l with l in I, 0<=j<L, occurs in this sum, and all other contributions are nonnegative. Thus

    R(1) sum_(l in I) b_l <= (p+L-1) M,
    sum_(l in I) b_l <= p+L-1.

In particular each gap in that block lies in [0,p+L-1]. Now take a residue polynomial g(k)=b_(i+kp) of degree e>=1, e<=L-1. Its e-th forward difference at unit step is a nonzero integer (because its values are integers). For step t>=1,

    |Delta_t^e g(0)| = t^e |Delta_1^e g(0)| >= t^e.

If all gaps are nonnegative through index ep t+p+L-2, all sampled g(0),g(t),...,g(et) are at most p+L-1 by the block estimate, so their signed binomial sum has absolute value at most 2^e(p+L-1). Choose t=2(p+L). Then t^e>=2^e(p+L)>2^e(p+L-1), contradiction. This proves a negative gap by term ep t+p+L-1 <= p+2L p(p+L)+L.

## 5. A prime-power degree budget bounds p

Write p as product of its maximal powers q of distinct primes. Each such q divides some cyclotomic order m in Q and is a maximal power of that prime within that m. For any m, Euler's phi(m) is the product of phi(q') over its maximal prime powers q'. For factors phi(q')>=2, the sum is at most their product (trivial for one factor; induction using x+y<=xy for x,y>=2). At most one extra factor equals 1, namely phi(2). Therefore the sum of all phi(q') for the maximal powers within m is at most 2 phi(m). Summing over the distinct cyclotomic orders of Q and retaining the maximal powers in p gives

    sum_(q || p) phi(q) <= 2 sum_m phi(m) <= 2d <= 2L.

As q<=2 phi(q), we have sum_(q || p) q<=4L. This is precisely an additive budget for the prime powers in p.

For an explicit subexponential bound take T=ceil(2 sqrt(L log(4L))). The product of prime powers q<=T divides lcm(1,...,T) and has logarithm less than 3T. Indeed lcm(1,...,2n) divides lcm(1,...,n) binom(2n,n): for each prime power crossing n into [n+1,2n], its exponent in the lcm increases by one, and that prime divides the central binomial coefficient by the floor formula for prime valuations. Iterating on powers of two and using binom(2n,n)<=2^(2n) gives log lcm(1,...,T)<4T log 2<3T (T>=2). There are at most 4L/T powers q>T, each <=4L. Hence

    log p <= 3T + (4L/T) log(4L)
           <= 8 sqrt(L log(4L)) + 3
           <= 10 sqrt(L log(4L))           (L>=2).

No assumption on multiplicity or irreducibility beyond the cyclotomic product was used. In particular the cubic lower-bound examples, whose reduced denominator has repeated factors, are consistent with this bound.

## 6. Universal conclusion and remaining frontier

For arbitrary input, the principal root is either <2, >2 or =2, determined exactly by the sign of 2^L(1-C(1/2)). The first two cases have polynomial horizons in noncritical-polynomial-horizon-agent77.md. In the third case the polynomial factorization into cyclotomic/noncyclotomic factors determines which of the preceding bounds applies. For a uniform bound without factoring, put P_L=ceil(exp(10 sqrt(L log(4L)))) and test through

    max(640 L^4+1, 12 L^3+2L-1, P_L+2L P_L(P_L+L)+L).

This is exp(O(sqrt(L log L))). It proves a much smaller finite horizon for all coefficients than the prior exponential-in-L^2 state-count argument. Sharpening to polynomial or constructing supercubic cyclotomic delays remains open. The noncyclotomic part uses a deep published number-theoretic theorem; all recurrence and finite-difference parts are elementary. No independent original count is requested for this new companion bound.
