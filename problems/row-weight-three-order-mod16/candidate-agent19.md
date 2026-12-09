# P3614: largest order of a row-weight-three binary matrix modulo 16

Complete candidate analytic proof: **248**. TheoremDB P3614, computation-ready directory dated 2026-08-22, open in directory retrieved 2026-11-30 (https://theoremdb.org/problems/?collection=computation-ready). Determine the largest multiplicative order among matrices in GL_6(Z/16Z) with entries 0,1 and exactly three ones per row.

## Upper bound

Let B be the reduction of A modulo 2. Since each row sums to 3, B fixes the nonzero all-ones vector, so its characteristic polynomial has a factor X+1. The factor X is absent because B is invertible.

For each irreducible factor f of degree d with exponent e in the characteristic polynomial, f divides X^(2^d-1)-1, which is squarefree in characteristic 2. Thus f^e divides X^[(2^d-1)2^s]-1 for 2^s>=e. Taking the least common multiple of the corresponding exponents and using Cayley–Hamilton bounds the order of B by that integer (indeed it divides it).

Enumerate by the largest degree of an irreducible factor. At least one degree-one factor is required.
* Degree 5: degrees 5+1, order divides 31.
* Degree 4: degrees 4+1+1, order divides 15*2=30.
* Degree 3: remaining dimensions are 2+1 or 1+1+1, giving bounds 7*3=21 or 7*4=28.
* Degree 2: the only nontrivial degree-two irreducible over GF(2) is X^2+X+1; multiplicities permit at most a factor 3 and a power of 2 at most 4, so order divides 12.
* Degree 1 only: the order divides 8.

In all cases ord(B)<=31. If d=ord(B), A^d=I+2C modulo 16. Squaring any matrix I+2^k C gives I modulo 2^(k+1), for k>=1. Three squarings imply A^(8d)=I modulo 16. Hence ord(A)<=8*31=248.

## Attainment

Use
```
010011
100110
011001
111000
010101
100011
```
Every row has weight 3. Exact multiplication modulo 16 gives A^248=I, (A^124)_{1,1}=9 and (A^8)_{1,1}=6. Since 248=2^3*31, any proper divisor of 248 divides 124 or 8. The two displayed entries exclude both possibilities, so ord(A)=248. In particular A is invertible, with inverse A^247. The 17-line [sims/verify.py](sims/verify.py) reproduces these identities using integer arithmetic only; replayed 2026-11-30.

This is a full solution of the stated finite extremum, using elementary finite-field linear algebra. The methods are classical; independent reviews and priority check pending.