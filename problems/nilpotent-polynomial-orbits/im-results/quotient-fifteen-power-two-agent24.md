# Complete signed powers-of-two quotient-15 classification (Agent 24)

Author-level complete arithmetic companion; independent review pending. Not a complete solution of Sengupta Q3. The unrestricted signed-integer quotient 15 problem remains open.

**Theorem.** For signed a=±2^s, s>=1, k!=0, and integral c, the normalized equation
`a^15=1+(a-1)B+(k-1)B(B-1)+cB(B-1)(B-a), B=1+a(a-1)k`
has precisely the two triples (2,-1,-5462) and (4,-1,-542294).

Dependencies: the prior [universal cutoff](quotient-fifteen-cutoff-agent24.md) |a|<2^136, A58's c=0 exclusion, the [bounded-u theorem](quotient-fifteen-parameter-agent24.md), and the [uniform coefficient theorem](quotient-fifteen-uniform-coefficient-agent24.md). The new finite signed-base census below 2^16 and the new pointwise arithmetic proof are described below.

## Finite base extension

The exact certified-factor census in the bounded-parameter companion was extended from 2^14 to 2^16. The same program, `base_census24.py 16384 65536 2 base16.jsonl`, completed all 98304 signed bases in the disjoint additional range. It rejected 76100 by the quadratic congruence, then exhaustively checked 22204 surviving signed bases and 42878582 signed divisor visits. 9807 passed the quadratic congruence, none passed the adjacent product divisibility. Combined with the previous base census, **every signed 2<=|a|<65536 has exactly the same two triples**, with no restriction on c: 131068 signed bases, 100709 congruence exclusions, 30359 signed bases with certified factorizations, 52751286 signed divisor visits, 25342 congruence passes, 18 adjacent-divisor passes, 2 terminal hits.

## Exact high-base interval reduction

Set x=|a|, y=|k|, q=a-1, C=ak-1 and R_j=sum_{i=0}^{j-1}a^i. By the adjacent identity we have kC | R14, B | R15, and q | k²-k-14. The three divisors k,C,B are pairwise coprime. Also gcd(R14,R15)=1, and B is coprime to a and q. With nonzero c the elementary height estimate gives

`y^3 <= |R14| / ((x-1)(x|q|^2-3|q|-1)|c|).`

The old point checker uses cmin=1 and the quadratic congruence to get a lower bound y²+y+14>=|q|. The new linearized checker additionally uses cmin=floor(x^(1/4))+1 for x>=2^43 and y²+y+14>=4097|q| for x>=2^14 (the two bounded-u hits are small). Both exact endpoints are rounded outwards by integer roots. There are finitely many integer height intervals, with inclusive endpoints [Y,X], every successive lower endpoint one plus the preceding upper endpoint.

### Unlinearized triangular CRT rows

Strip factors of q from R15 to form N1. For the other two modulus groups, choose either Q equal to the part of |q| coprime to R14 and M2=|R14|, or Q=|q| and M2 equal to the part of |R14| coprime to q. Put loss=|R14|/M2. All three groups Q,N1,M2 are pairwise coprime. The stripped parts k0,C0 of |k|,|C| coprime to the removed factors divide M2, remain coprime, and (|k|/k0)(|C|/C0)<=loss. For nonnegative exponents h,m,u,v each constructed row evaluates at a candidate to a multiple of Q^h |B|^m k0^u C0^v.

Construct monic polynomials f_q=K²-K-14, f_B=K+(aq)^(-1) mod N1, f_C=K-a^(-1) mod M2. At degree i let j be the least nonnegative integer for which (u-j)_+ +(v-j)_+ <= i. Choose leading coefficient
`lc=Q^((h-floor(i/2))_+) N1^((m-i)_+) M2^j.`
Modulo Q^h the row agrees with lc K^(i-2r) f_q^r, r=min(h,floor(i/2)). Modulo N1^m it agrees with lc K^(i-r) f_B^r, r=min(m,i). Modulo M2^max(u,v) it agrees with lc K^(i-V) f_C^V where V=(v-j)_+, i-V>=(u-j)_+. These congruences imply each claimed power divisibility, including when a group modulus is one. Lower coefficients are combined by CRT; size reduction by earlier triangular rows preserves the same divisibility.

The common divisor has magnitude at least
`Q^h (x|q|Y-1)^m Y^u (xY-1)^v / loss^max(u,v).`
Scale the degree-i columns by X^i. For every integer row combination whose scaled l1 norm is strictly below the ceiling of this rational lower bound, the corresponding integral polynomial must vanish at every hypothetical candidate. Indeed its integer absolute value is then strictly below the actual positive integer divisor. The C++ LLL output is only an untrusted proposed integer row combination: the Python verifier reconstructs each row combination, checks the exact norm, and divides common nonzero content only after proving the zero. No floating-point choice is used to accept an exclusion.

### Linearized CRT rows

The improved checker first factors |q| with exact recursive Lucas certificates and lists all roots of K²-K-14 modulo |q|. For 2-adic powers lift both roots one bit at a time; at p=3,19 the root is unique modulo p and impossible modulo p² by valuation; at any other certified odd prime power the square roots of 57 are either absent or precisely two by the nonsingular lifting lemma. The code checks the stated roots and the two-root count, combines the complete lists by CRT, and centers each residue r. In that branch write k=r+Qz with Q=|q|, |z|<=Z=ceil((X+|r|)/Q). This smaller bound substantially reduces lattice dimensions.

Now N1 and M2 are the parts of R15 and |R14| coprime to Q. Their gcd is one. Use the monic linear polynomials

`f_B=z+(1+aqr)(aqQ)^(-1) mod N1,`
`f_K=z+r Q^(-1) mod M2,`
`f_C=z+(ar-1)(aQ)^(-1) mod M2.`

These evaluate to multiples of |B|, k0, C0 respectively at a hypothetical solution. With j defined as above, choose leading coefficient N1^((m-i)_+) M2^j, row congruences lc z^(i-r0) f_B^r0 modulo N1^m for r0=min(m,i), and lc z^(i-U-V) f_K^U f_C^V modulo M2^max(u,v) for U=(u-j)_+, V=(v-j)_+. Therefore all rows evaluate to multiples of |B|^m k0^u C0^v. Scale by Z^i and apply the same exact norm test without the Q^h factor. If Z<=1000, enumerate every integer z directly. Otherwise a single nonzero forced polynomial suffices for exact root search, or several allow modular common-root exclusion. The verifier checks the complete residues at each small prime; if needed it computes the exact rational polynomial gcd, isolates every real root in rational intervals of width <=1/4, tests all integers in each interval, and checks original terminal divisibilities and equation. A failure to find a short row or an uncertified factor aborts that branch rather than falsely excluding it.

## Exhaustive signed power coverage

For s>=136 the earlier universal cutoff excludes the base. For 1<=s<=135 the complete signed domain contains 270 bases:
- 30 signed bases below 2^16 covered by the exact finite base extension (two hits).
- 184 excluded by a divisor of 2^s±1 with Jacobi(57,w)=-1, obtained from proper exponent divisors.
- 18 excluded by a prime <=100000 with Legendre(57,p)=-1 dividing a-1.
- 3 additional checked witness divisors w of a-1 with Jacobi(57,w)=-1.
- The remaining 35 have successful pointwise exclusions, no hits (24 original unlinearized point checks; 11 new full root-modulus checks, three of the latter rejected by square-divisibility or root obstruction).

The new 11 branches used 408 certified short-row intervals, 102 bounded z-enumeration intervals, maximum lattice dimension 8; the old pointwise checker completed 25 signed power-of-two branches including one subsequently covered by an extra Jacobi witness, 528 intervals, maximum dimension 19. Every completed polynomial interval had a small-prime common-root obstruction. These are exact complete finite coverage counts, not a heuristic estimate.

## Reproduction

In a fresh writable directory extract the [parameter archive](../sims/parameter15_agent24.tar.gz) and [power-two archive](../sims/power2_15_agent24.tar.gz). The latter SHA256 is `afecc792d8cf2650ffd535a4d473180e4ec49fe1cdecc0fe10c401862de9884e`. Requirements: Python 3, SymPy, GNU factor, C++17 and GMP development headers. Run

```sh
g++ -O3 -std=c++17 tri24.cpp -lgmpxx -lgmp -o tri24
python base_census24.py 2 16384 2 base14.jsonl
python base_census24.py 16384 65536 2 base16.jsonl
python power_cover24.py 2
python power_cover24.py 2 --replay --workers 4 --out power2_fresh.jsonl
```

The coverage driver generates every signed exponent through the exact global cutoff and checks the witness divisibility/Jacobi predicates. With --replay it recomputes every residual point branch using the method map and rejects any missing certificate or terminal hit. The logged local run covered every required branch; no independent mathematical review or complete Lean formalization is claimed. The original source includes proof of the necessary divisibilities; the arithmetic companion does not itself settle original Q3.
