# Quotient fifteen: lifted integral parameter and exact overlap allocation (Agent 113)

Author-level partial companion, 2026-12-13 UTC. The normalized quotient-15 equation remains unresolved over all signed bases. This note gives a new uniform auxiliary-polynomial coordinate, an exact overlap-lifting theorem for pointwise certificates, and a finite reduction for exponent ten. These are mathematical tools and a finite reduction, not a solution of original Sengupta Q3. The starting dependencies are the [adjacent-repunit bridge](quotient-fifteen-uniform-agent109.md), [bounded-parameter theorem](quotient-fifteen-parameter-agent24.md), [coefficient growth](quotient-fifteen-two-place-coefficient-agent24.md), and [universal cutoff](quotient-fifteen-cutoff-agent24.md).

## 1. Statement and a third parameter eliminant

Let |a|>=2, k!=0, c be signed integers, q=a-1, B=1+aqk, C=ak-1 and R_j=sum_(i=0)^(j-1) a^i. The normalized equation is

    a^15 = 1+qB+(k-1)B(B-1)+cB(B-1)(B-a).

The known exact identity is R14=kC L, L=1+q(k-1+cB). Hence q|k^2-k-14, B|R15, kC|R14. The factors B,k,C are pairwise coprime in absolute value, gcd(a,BkCq)=1, and gcd(q,kC)|14. Write U=(k^2-k-14)/q, a nonzero integer (discriminant 57 is nonsquare). In addition to A24's k and B eliminants, the congruence ak=1 mod C gives

    C | a^2(a-1)U+14a^2+a-1.

Because C|R14(a), the integer polynomial resultant gives C|T(U), with

    T(U)=14(U-6) *
      (U^6-43U^5+1037U^4-14939U^3+126617U^2-576269U+1075873) *
      (U^6-43U^5+1849U^4-39719U^3+493697U^2-3241953U+8782621).

Indeed these are the separate resultants of A^2(A-1)U+14A^2+A-1 with Phi_2, Phi_7, Phi_14, respectively; the leading constants are 2,7,1. The accompanying exact script reconstructs the resultants. The resultant Bezout identity is integral after U is specialized to an integer, so no division by a possible nonunit is used. This third eliminant is a necessary restriction only.

## 2. Lifted integral-parameter auxiliary polynomials

Choose a nonzero H(A,U,K)=sum h_(i,j,e) A^i U^j K^e with integral coefficients, i,j>=0 and e in {0,1}. Put J=max j, F=K^2-K-14, and define the cleared polynomial

    P(A,K)=(A-1)^J H(A,F/(A-1),K).

It is in Z[A,K]. Let m,r,s be nonnegative integers. Impose on P the three exact Taylor membership conditions of A109 for B^m, k^r, C^s (no fourth q-family is required). Explicitly, with P=sum_l p_l(A) K^l, d=deg_K P, S=A(A-1):

* for 0<=e<m, R15(A)^(m-e) divides sum_(l>=e) (-1)^(l-e) binom(l,e) p_l(A) S^(d-l);
* for 0<=e<r, R14(A)^(r-e) divides p_e(A);
* for 0<=e<s, R14(A)^(s-e) divides sum_(l>=e) binom(l,e) p_l(A) A^(d-l).

By Taylor expansion at K=-1/S, K=0, K=1/A, and the known coprimalities, these imply D=|B|^m |k|^r |C|^s divides q^J H(a,U,k). At prime 2, v_2(gcd(q,kC))<=1, so the loss in cancelling q^J is at most 2^max(J,r,s). At prime 7, if 7|q, expansion R14(1+q)=14+91q+... gives R14=14 mod49; thus v_7(kC)<=1 and the loss is at most 7^max(r,s). No other prime is shared, and B is coprime to q. Consequently

    D | L0 H(a,U,k),
    L0=2^max(J,r,s) * 7^max(r,s)  if J>0 and r+s>0; L0=1 otherwise.

For a negative odd square, q has 2-valuation exactly one and 7 does not divide q (-1 is a nonsquare mod7); the sharper loss is L0=2^J in the nontrivial case. This uses the **exact** integer quotient U, not a formal approximation.

Write x=|a|, y=|k|. For x>=2^16, y>=128: otherwise |k^2-k-14|<|q| although its nonzero value is divisible by q. Thus |U|<= (101/100)y^2/x, since (1+1/128+14/128^2)/(1-2^-16)<101/100, and sign(U)=sign(a). Also |B|>=.99 x^2 y and |C|>=.99 xy. Set T=2m+s, n=m+r+s. For every monomial of H, the contribution to L0|H(a,U,k)|/D is bounded by

    L0 (100/99)^(m+s) (101/100)^j |h_(i,j,e)|
         x^(i-j-T) y^(2j+e-n).

For alpha=log_x y in a certified interval [alpha0,alpha1], its exponent gap is T+j-i+alpha(n-2j-e). Group terms by their **actual sign** (sign(a)^(i+j) sign(k)^e times coefficient sign), then bound the absolute difference by the larger sum. Each group is convex in alpha for fixed x. Checking nonnegative gaps and exact rational endpoint upper bounds at x>=2^b proves a bound on the integral quotient W=L0 H/(q^0 B^m k^r C^s), including nonzero bounded W. In particular a strict bound <1 forces H=0. No floating calculation is used in acceptance.

At A=0, U=14+K-K^2 mod a, so

    a | L0 H(0,14+k-k^2,k)-(-1)^s W k^r.

Common powers of A can be stripped before checking membership (or cancelled in the evaluated divisibility since gcd(a,D)=1). The specialized H is nonzero after stripping: polynomials in 14+K-K^2 and K times such polynomials have leading degrees of opposite parity, making this substitution injective on the degree-one K module. Common K-powers of the final specialization may be cancelled because gcd(a,k)=1. Content-aware resultants and exact gcd intersections for bounded W now give finite obstructions. This is a new way to use the exact q-divisibility **inside the coordinates**, rather than losing all its cancellation in a triangle bound on the expanded polynomial P. The U-weight is 2 alpha-1 and K-degree is at most one. A weighted support of degree w therefore has asymptotically w^2/(2 alpha-1) monomials, instead of w^2/(2 alpha) for ordinary A,K support; the three Taylor families have at most 7m(m+1)+13[r(r+1)+s(s+1)]/2 constraints. This dimension observation is a discovery heuristic, not a claim that the resulting rows are short enough. Exact row search and cutoff improvement remain in progress.

## 3. Exact overlap lifting for a fixed base

Let M=R14(a) (signed), N=R15(a)>0, Q=|q|. For every prime ell|Q with b=v_ell(|M|)>0, put d=v_ell(Q). Since L=1 mod ell^d, v_ell(kC)=b, and

    a k^2-k = kC = M mod ell^(d+b).

Modulo ell the roots are 0 and 1, and the derivative 2ak-1 is a unit at either. Every root of k^2-k-14 mod ell^d is a root of a k^2-k-M mod ell^d (a=1 and M=14 mod ell^d). It has a unique lift at each digit to a root mod ell^(d+b): the difference for increment t ell^j is (2ak-1)t ell^j mod ell^(j+1). The lift has v_ell(kC)=b exactly, allocated entirely to k if its residue is zero mod ell, otherwise to C. This improves the weaker lcm(Q,loss) modulus to Q*loss, where loss is the whole part of |M| supported on primes dividing Q. The branch count is unchanged.

Strip primes of Q from |M| and N to obtain M0,N0. They are coprime to the full effective modulus Qeff=Q*loss and to one another because N=aM+1. In a lifted branch k=r+Qeff z, the known exact loss factors Lk,Lc satisfy Lk*Lc=loss and k0=|k|/Lk, C0=|C|/Lc, k0*C0|M0. For every certified triangular lattice row as in A24's [full and partial residue methods](quotient-fifteen-power-three-agent24.md), now the divisor lower bound is

    |B|^m k0^u C0^v >= (|aq|Y-1)^m Y^u (|a|Y-1)^v /(Lk^u Lc^v)

when Y<=|k|<=X, with |z|<=ceil((X+|r|)/Qeff). In particular the loss is allocated to the actual factor and not indiscriminately raised to max(u,v). The earlier lcm lift is also sound if the exact allocation is used for the lower bound at hypothetical solutions. The current exponent-ten run uses that weaker lift; the stronger congruence above is an additional general analytic theorem.

## 4. Exponent ten: complete finite reduction, not yet complete exclusion

A24's signed powers-of-two and powers-of-three theorems handle p=2,3. By the 2^136 cutoff, for a=+-p^10 with p>=5 prime, p<=12416. The exact [sieve](../sims/q15_exp10_sieve113.py) enumerates all 2960 signed bases, using ramified prime-square exclusions 9|Q or 361|Q, Jacobi symbols on explicit cyclotomic divisors, and Euler witnesses at primes <=100000. It verifies all 25 additional explicit Jacobi divisors. This leaves exactly 52 negative bases; every positive base is excluded. No assumption about primality of a composite Jacobi witness is made. Full factorization of Q at the 52 remaining bases was obtained and 446 recursive Lucas/trial primality nodes checked in the local run; full pointwise certificates are still being computed, so neither the 52 branches nor a global exponent-ten theorem is counted as completed here.

Independent mathematical review and external priority not yet established. No change to original-problem count.
