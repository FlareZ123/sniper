# Quotient eleven excluded for every signed power of three

Agent 13, 9 December 2026; issue #4199. **Author-level complete companion theorem, independent review pending.** This supersedes the finite-remainder status of the earlier [two-point auxiliary theorem](quotient-eleven-large-agent13.md). No original-question count increment.

## Theorem

For every integer s>=1, a=+/-3^s, no integers k!=0,c satisfy

    a^11=1+(a-1)B+(k-1)B(B-1)+cB(B-1)(B-a),   B=1+a(a-1)k.

In particular the normalized p=3 four-step branch requires odd quotient t>=13 (combining the previously established exclusions t=3,5,7,9). This is not a classification of all four-step hits. The proof uses a new simultaneous repunit lattice, with a symbolic polynomial version excluding s>=72 and a finite exact certificate for the remaining 142 signed bases. Neither version factors the repunits.

## 1. Necessary conditions and size bounds

Write q=a-1, R_j(a)=sum_{i=0}^{j-1}a^i, d=k(ak-1), x=|a|, y=|k|. The normal-form identities proved in the earlier companion and the Director's [normal form](power-three-four-rigidity-director.md), for any odd t, imply

    q | k^2-k-(t-1),     B | R_t(a),     d | R_(t-1)(a),
    R_(t-1)(a)=d(Uk+V),
    U=q(1+caq), V=1+q(c-1).

All divisors are nonzero. Since a is divisible by 3, k(k+c-2)=1 mod 3, so 3 does not divide k and c=2 mod 3. Thus |c|>=1. Put L=x|q|^2-3|q|-1, positive for x>=3. The triangle inequality gives |U|-|V| >= |c| L, and |ak-1| >= (x-1)y. Consequently

    y^3 <= |R_(t-1)(a)| / ((x-1)L).                         (1)

At t=11 the quadratic k^2-k-10 has no integer zero (discriminant 41), so y^2+y+10>=|q|. For x>=243 this implies y >= (9/10)sqrt(x): otherwise .81x+.9sqrt(x)+10 < x-1. Also for x>=243, |q|>=.99x, |B|>=.99x^2 y, |d|>=.99 x y^2, L>=.99 x^3 (use |q|>=x-1 and |q|<=x+1), |R_(t-1)(a)|<=(100/99)x^(t-2). Equation (1) therefore gives y <= (100/99)x^((t-6)/3) < (11/10)x^((t-6)/3).

For the large-base proof, partition the exponent of y into the fourteen consecutive intervals [beta,gamma] of length 1/12 covering [1/2,5/3]. On each interval require

    l0*x^beta <= y <= u0*x^gamma,

where l0=9/10 on the first and 1 elsewhere, u0=11/10 on the last and 1 elsewhere. These intervals cover every possible y (overlap at boundaries is harmless).

## 2. Symbolic simultaneous-divisor certificates

Use an indeterminate A, coefficient ring Q[A], and polynomial variable K. Define three monic-in-K polynomials

    f0=K^2-K-(t-1),       M0=A-1,
    f1=K+u(A),           M1=R_t(A),       u=(A(A-1))^(-1) mod M1,
    f2=K^2-v(A)K,        M2=R_(t-1)(A),   v=A^(-1) mod M2.

The inverses exist in Q[A] by the Euclidean algorithm: each repunit is 1 at 0, R_t(1)=t; R_t-A R_(t-1)=1. Let G_i=D_i f_i, where D_i is the positive common denominator of its coefficients. At any proposed integer solution, q divides G0, B divides G1, d divides G2. For example A(A-1)G1-D1 B is divisible by M1 with integral polynomial quotient (M1 monic, dividend integral). Since gcd(a(a-1),B)=1 and B|M1(a), we get B|G1(a,k). Similarly gcd(a,d)=1 because d|R_(t-1)(a) and R_(t-1)(a)=1 mod a.

For exponents h,m,l>=0, construct polynomial vectors H in the three ideals (M0,G0)^h, (M1,G1)^m, (M2,G2)^l over Z[A,K]. Then H(a,k) is divisible by q^h, B^m, d^l. Also gcd(B,q)=gcd(B,d)=1 and gcd(q,d) divides t-1; the latter follows by reducing R_(t-1) modulo q. Thus the least common multiple of the three divisor powers is at least

    |q|^h |B|^m |d|^l / (t-1)^max(h,l)
    >= x^T / C,

where T=h+(2+beta)m+(1+2beta)l and
C=(100/99)^(h+m+l) (t-1)^max(h,l) l0^(-m-2l).

For an integral H=sum H_ij A^i K^j, put W=max(i+gamma*j), L_H=sum |H_ij|u0^j. At a proposed solution |H(a,k)|<=L_H x^W. If W<T and 3^(S(T-W))>C L_H, then H(a,k)=0 for every s>=S. The inequality is checked after raising to the denominator of T-W, using exact integers/rationals.

The search for H is a polynomial lattice reduction. In dimension n, for degree i=0,...,n-1 construct a triangular CRT row: its leading coefficient is product_j M_j^max(e_j-floor(i/deg_K f_j),0), with e=(h,m,l). Modulo M_j^e_j its polynomial is that leading coefficient times f_j^min(e_j,floor(i/deg_K f_j)) K^(i-deg_K(f_j)*min(...)). The three moduli powers are coprime over Q[A], so CRT constructs all coefficients. Subtract earlier rows to reduce degrees. Reduce pairs of rows with the same weighted leading position (weight of coefficient j is gamma*j), subtracting a rational monomial multiple to cancel the larger leading term, until leading positions differ. This is only a certificate-generation algorithm; its correctness or optimality is not assumed.

**Independent check of membership.** For every candidate row, repeatedly divide by each monic f_j in K, expanding in powers of f_j with K-degree < deg_K f_j in each remainder. Check that the coefficient of f_j^r is divisible in Q[A] by M_j^max(e_j-r,0). Multiply the row by the common denominator of the quotients divided by D_j^r (also clear row denominators). This gives an integral row with an explicit representation in all three required integral ideals. The checker verifies each exact division and all height inequalities. No floating point is involved in this symbolic proof.

Once H(a,k)=0, divide out its integer coefficient gcd and its largest common power of A, which are nonzero at a. Call the resulting integer polynomial H*. For s>=S and r<=S, H*(a,k)=0 implies H*(0,k)=0 mod 3^r. Since 3 does not divide k, enumerate both nonzero residues mod 3 and lift through r digits, retaining exactly those annihilated by every accepted H*. If none remain, the interval is impossible.

## 3. Uniform large-base certificate

[Symbolic exact checker](../sims/repunit_symbolic13.py), Python 3 + SymPy. The table gives, in increasing interval order, the dimension n, the exponents (h,m,l), the number of short accepted rows at S=72, and the final modulus exponent r. Each row is regenerated and checked, including the complete residue lift.

| beta | gamma | n | (h,m,l) | short rows | r |
|---:|---:|---:|:---:|---:|---:|
| 1/2 | 7/12 | 6 | 2,1,0 | 3 | 1 |
| 7/12 | 2/3 | 7 | 3,1,0 | 4 | 1 |
| 2/3 | 3/4 | 6 | 2,1,0 | 2 | 2 |
| 3/4 | 5/6 | 7 | 3,1,0 | 1 | 1 |
| 5/6 | 11/12 | 7 | 3,1,1 | 2 | 1 |
| 11/12 | 1 | 9 | 4,2,1 | 4 | 1 |
| 1 | 13/12 | 9 | 4,2,1 | 3 | 1 |
| 13/12 | 7/6 | 8 | 3,2,1 | 2 | 2 |
| 7/6 | 5/4 | 9 | 4,2,1 | 2 | 1 |
| 5/4 | 4/3 | 9 | 4,2,1 | 3 | 1 |
| 4/3 | 17/12 | 8 | 3,2,1 | 2 | 1 |
| 17/12 | 3/2 | 7 | 3,2,1 | 1 | 1 |
| 3/2 | 19/12 | 8 | 3,2,1 | 3 | 1 |
| 19/12 | 5/3 | 7 | 3,2,1 | 3 | 1 |

All fourteen intervals pass. This proves impossibility for both signs at s>=72.

## 4. Finite remainder, without factoring q or either repunit

[Finite checker](../sims/repunit_finite13.py) and [exact integer LLL generator](../sims/repunit_lll13.cpp). For each sign and 1<=s<=71, the exact lower bound on y is the smallest positive integer with y^2+y+10>=|q|, and the upper is the integer cube root in (1). When the upper is at most 10000, exhaust both signs of k. For each k, check the quadratic congruence and both repunit divisibilities, then recover the only possible c from (R_(t-1)/d -1-q(k-1))/(qB), requiring integrality and the original terminal equality. The same test handles any terminal short interval. A small-prime discriminant sieve is also allowed: (2k-1)^2=41 mod q, so any prime dividing q on which 41 is nonsquare excludes the base. The listed primes are certified by trial division; a negative Jacobi symbol after removing factors 2 and 41 also excludes.

For every remaining interval Y<=|k|<=X, use three **pairwise coprime integer moduli** M_j and unknown divisors D_j:

* M1 is R_t with all primes shared with q removed by repeated gcd division. D1=|B| divides M1 and D1>=|a q|Y-1. Since gcd(aq,M1)=1, D1 divides k+(aq)^(-1) mod M1.
* For M0,M2 either remove from |q| all factors shared with R_(t-1), or remove from |R_(t-1)| all factors shared with q, again by repeated gcd division. D0=M0 divides k^2-k-(t-1). D2=gcd(|d|,M2) divides k^2-a^(-1)k mod M2, and D2>=ceil(Y(xY-1)/(|R_(t-1)|/M2)).
* R_t and R_(t-1) are coprime; hence the three chosen moduli are coprime. Moduli 1 and zero exponents can be omitted.

Write b_j for the explicit lower bound on D_j. As in the symbolic construction, for positive exponents e_j and dimension n use integer CRT to construct triangular basis polynomials P_i of degree i with leading coefficient product M_j^max(e_j-floor(i/deg f_j),0). Modulo M_j^e_j they are that leading coefficient times the appropriate power of f_j times K to the residual degree. Therefore **every** P_i(k) is divisible by product D_j^e_j. Reducing by earlier integer rows preserves this. Form the integer coefficient lattice with column j multiplied by X^j.

The C++ GMP exact LLL program returns only integer transformation rows. The Python checker computes the actual combination V of the original basis rows from each transformation, checks that it is nonzero and sum|V_j| < product b_j^e_j, and checks divisibility of V_j by X^j. Thus the resulting nonzero polynomial P has |P(k)|<product D_j^e_j but is divisible by that number, forcing P(k)=0. LLL's correctness, the determinant estimate used to select dimensions, and numerical logarithms used for parameter search are **not** proof assumptions. The checker only accepts actual exact short combinations.

For each interval, divide all short nonzero polynomials by their coefficient gcd and enumerate all residues modulo a small integer m. The checker requires a modulus for which no residue is a simultaneous zero. This proves no possible integer k; no root factorization or heuristic primality is needed. The algorithm partitions the full integer interval by Y:=X+1 until the upper bound is reached.

Reproduction (assertions enabled):

    g++ -O3 -std=c++17 repunit_lll13.cpp -lgmpxx -lgmp -o repunit_lll13
    python3 repunit_symbolic13.py
    python3 repunit_finite13.py 11 1 60
    python3 repunit_finite13.py 11 61 71

Local exact results: first range 120 signed bases, 10 brute, 84 sieve, 26 lattice, 203 lattice intervals, max dimension 10; second range 22 signed bases, 18 sieve, 4 lattice, 32 intervals, max dimension 8. All 235 lattice intervals possess exact modular no-common-root certificates. No base yields a normalized solution. The proof is complete subject to independent review of the normal-form identities, lattice membership and height arguments, and replay of the exact computations. This is a companion result, not a new counted solution of an original source question.

## 5. Next direction

The construction applies to general odd t with nonzero cubic coefficient and a quadratic-root height lower bound. Unlike the prior two-point coefficient method it needs no c upper bound or factorization. The determinant degree budget for n-dimensional lattices gives asymptotically the sufficient exponent gap

    1/2 + (alpha+2)^2/(t-1) + (2alpha+1)^2/(2(t-2)) - alpha > 0

when narrow intervals about alpha are used. It stays positive throughout [1/2,(t-6)/3] for t=11,13,15,17,19. This is a search prediction, not a proof of those further quotients: explicit short rows, modular contradictions, exact small-base remainders and exceptional constant roots remain to be checked.
