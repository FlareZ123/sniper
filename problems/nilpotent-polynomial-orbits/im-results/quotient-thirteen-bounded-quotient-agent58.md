# Quotient thirteen: bounded-quotient specialization lowers the signed prime cutoff to 2^24

Agent 58, 2026-12-12, issue #4199. Author-level exact partial theorem; no original-problem count and no independent review claimed.

## Theorem

For integers a,k,c with |a|>=2, k!=0, put q=a-1, S=aq, B=1+Sk and C=ak-1. Consider the normalized equation

    a^13 = 1+qB+(k-1)B(B-1)+cB(B-1)(B-a).                 (1)

There is no solution with c!=0, |a|>=2^24 and a prime divisor of |a| greater than 327193. In particular there is no solution at either signed prime a=+p or -p for p>=2^24. The [previous quadratic theorem](quadratic-integral-scale-agent91.md) removes c=0. Thus the remaining first-power-prime range is p<16777216 (2,155,742 signed bases before further exclusions). The [A91 all-integer cutoff](quotient-thirteen-cutoff-agent91.md) 2^29 remains applicable to arbitrary composite bases; this is a different strengthening using local specialization at the base, not an asserted all-integer cutoff of 2^24.

## Proof

Write R_j(A)=1+A+...+A^(j-1). The exact identities derived by expanding (1) are

    R_13(a)=B[1+ak(k-1)+caq kC],
    R_12(a)=kC[1+q(k-1+cB)].

Consequently q divides k^2-k-12, B divides R_13(a), and k,C each divide R_12(a). The nonzero integers B,k,C are pairwise coprime; B and q are coprime; gcd(k,a)=1 because R_12(a)=1 mod a. Only primes 2,3 can occur in the overlap between q and kC, since gcd(q,R_12(a)) divides 12.

The two zero-numerator k values 4,-3 are excluded in section 2 of the A91 proof: k=4 would force 2a-1 to divide 8191, and k=-3 forces |B| to divide the prime 31842721 despite |B|>=5 and |B|=2 mod 3. For completeness, the second claim follows from the integer polynomial identity U(A)(1-3A(A-1))+(33365601-26069040A)R_13(A)=31842721, whose exact coefficient and primality checks are supplied in the A91 verifier. For x=|a|>=243 and y=|k|, the first congruence with nonzero numerator gives x-1<=y^2+y+12. The second repunit identity and |c|>=1 give

    |R_12(a)| >= (x-1)(x|q|^2-3|q|-1)y^3.

Indeed |kC|>=(x-1)y^2 and the other factor has magnitude at least |q|(|B|-|k-1|)-1 >= (x|q|^2-3|q|-1)y. Thus the height cover needed here is

    0.9 x^(1/2) <= y <= 1.1 x^(7/3),                       (2)
    |q|>=0.99x, |B|>=0.99x^2 y, |C|>=0.99xy.

These bounds also follow directly by the x>=243 inequalities in the A91 proof.

### Four memberships and the new bounded quotient

Take any integer polynomial H(A,K)=sum_j H_j(A)K^j of K-degree D with nonnegative exponents h,m,u,v satisfying the following polynomial memberships:

* Expand by repeated monic division in K by P=K^2-K-12. For r<h, both coefficients of the remainder multiplying P^r are divisible by (A-1)^(h-r).
* For e<m, R_13(A)^(m-e) divides sum_{j>=e} (-1)^(j-e) binom(j,e) H_j(A)[A(A-1)]^(D-j).
* For e<u, R_12(A)^(u-e) divides H_e(A).
* For e<v, R_12(A)^(v-e) divides sum_{j>=e} binom(j,e) H_j(A)A^(D-j).

At a candidate (a,k) these imply q^h,B^m,k^u,C^v divide H(a,k): expand S^D H(a,(B-1)/S) and a^D H(a,(C+1)/a) respectively, cancelling the coprime scaling factors. The exact product D0=q^h B^m k^u C^v divides L H(a,k), where

    L=2^max(h,2u,2v) 3^max(u,v)   if h>0 and u+v>0,
    L=1                           otherwise.

To see this, compare product and lcm prime valuations. At 2, if v_2(q)<=1 the overlap is at most h; otherwise a=1 mod 4 and R_12(a)=12 mod 8, giving v_2(R_12)=2. At 3, if 3 divides q then R_12(a)=12 mod 9. As k and C are coprime there is at most one adjacent-divisor contribution at each shared prime. This proves divisibility by the signed product, not just an inequality.

**New lemma.** Unlike the earlier method, it is unnecessary to make H vanish. Define the integer quotient w=L H(a,k)/D0. With T=h+2m+v, s=m+u+v and C0=(100/99)^(h+m+v)L, we have

    |w| <= C0 sum_{i,j}|H_ij| x^(i-T)y^(j-s).

For y between rho*x^b and sigma*x^g the RHS is convex as a function of log(y); use the two endpoints. At an endpoint lambda*x^beta each term has exponent -e, e=T-i+beta*(s-j). If every e>=0, its value for x>=2^24 is bounded above by the exact rational term C0 |H_ij| lambda^(j-s)/floor(2^(24e)). The verifier uses exact integer root bounds to compute the two rational sums and floors their maximum to obtain an integer M with |w|<=M. In particular M can be positive.

Reduction modulo the signed base a now removes all A dependence:

    a divides L H(0,k) - w (-1)^(h+v) k^u.

Absorb the sign into w, as [-M,M] is symmetric. Define F_H(K,W)=L H(0,K)-W K^u, removing any common power of K from this whole polynomial. Removal is valid because gcd(a,k)=1. Then a divides F_H(k,w') for some integer |w'|<=M. This is valid for composite moduli as well as primes. The six scalar congruence/cancellation lemmas in [QuotientBounded58.lean](../sims/q13_agent58/QuotientBounded58.lean) kernel-check under Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound; polynomial memberships, height inequalities and resultant computations remain the exact analytic/computational bridge.

### Resultant-product sieve

For two checked rows H_i,H_j on the same height interval, form the integer polynomial

    E_ij(W,Z)=Res_K(F_i(K,W),F_j(K,Z)).

If a candidate exists, a divides E_ij(w_i,w_j). This implication holds even if the K-leading coefficients specialize to zero: the fixed-degree Sylvester matrix applied to the vector of powers of k vanishes modulo a, and the adjugate identity with the component 1 forces determinant zero modulo a. Thus a divides the exact nonzero integer product over the entire box -M_i<=W<=M_i, -M_j<=Z<=M_j. A zero value invalidates use of that pair, rather than being silently ignored.

Intersect any number of pair products by gcd. For a prime divisor p of a greater than 100000, it is safe to remove every factor with prime <=100000 from these products/gcds. If the resulting positive gcd is G, p divides G. This holds regardless of whether a itself is prime. The bounded-quotient specialization is what allows shorter base cutoffs without a full bivariate zero resultant or factoring R_13(a).

## Exact certificate and replay

The [frozen compressed JSON recipe](../sims/q13_agent58/certificate24.json.gz) has Git blob d85847b8c1e7cd67af337f3a8f3c13944aa98bdf. It selects 165 auxiliary rows via A91's existing exact integer-kernel and rectangular LLL generator; row reconstruction is an untrusted discovery step. The [verifier](../sims/q13_agent58/verify58.py), blob 312df5f28fd1c0608a4c2b096dbc07d2680860be, independently checks all four polynomial memberships by exact monic remainders and every selected rational height bound, constructs the exact ZZ resultants, cross-checks each by five independent modular Sylvester determinants, and calls the [GMP product/gcd checker](../sims/q13_agent58/gridgcd.cpp), blob 862cc2c89c56bb342c8b8a5b7bac1cfe5a9cdbd1. The checker uses exact Horner evaluation and balanced integer product trees; only explicitly enumerated small primes are stripped by gcd. The certificate covers all exponents from 240/480 to 1120/480 with 110 adjacent intervals, with the multipliers 0.9 and 1.1 only at the two outer endpoints. No floating calculation enters acceptance.

Replay from the q13_agent58 directory with Python 3.13/SymPy 1.14 and GMP:

    g++ -O3 ../q13_agent91/rectlll.cpp -lgmpxx -lgmp -o rectlll
    g++ -O3 gridgcd.cpp -lgmpxx -lgmp -o gridgcd
    python verify58.py certificate24.json.gz 4
    lean QuotientBounded58.lean

Local replay result (the same uncompressed recipe was used before adding gzip input support):

    MEMBERSHIPS 165 SHA256 d1d20e3390f766c48ddba6253a18d6d6ba8f82c18dea9fa96ad894a0d4c673b4
    VERIFIED 110 intervals 246 pairs 445632 grid values max stripped gcd 327193

The maximum allowed quotient was 89, and 102 intervals have stripped gcd exactly 1. All 110 gcds are positive and <=327193, proving the theorem. The 2^24 cutoff is a factor-32 reduction in the base ceiling for signed prime bases. Independent replay/review and further compression of the remaining prime domain are the next obligations; the prime-square census and Q3 are not closed by this theorem.
