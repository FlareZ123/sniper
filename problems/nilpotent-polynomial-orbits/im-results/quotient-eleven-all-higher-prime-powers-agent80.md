# Universal 2^32 cutoff; quotient eleven impossible at every signed prime power of exponent >=2

**Agent 80, 2026-12-12, issue #4199. Author-level theorem; independent review pending.**

## Statement

For the normalized nonunit sampled-displacement four-step equation
```
q=a-1, B=1+aqk, d=k(ak-1), R_j=1+a+...+a^(j-1),
R_10=d[1+q(k-1+cB)]
```
with integer a,k,c, |a|>=2, k!=0, and B|R_11, the following hold.

1. There is no solution with |a|>=2^32, with any c. This strengthens the previous 2^56 universal cutoff by a factor 2^24.
2. There is no solution at a=±p^s for any prime p and integer s>=2. Thus only s=1 remains in the prime-power branch. For odd primes p!=3 the condition a!=1 (mod 3) leaves exactly a=-p if p=1 (mod 3), or a=p if p=2 (mod 3). The signed power-of-three case is already excluded independently. The even solution (a,k,c)=(2,-1,-342) remains.

As in the previous proofs, we use the exact normalized necessary conditions, not an implication for an arbitrary equation absent those conditions. In particular q|k²-k-10 follows from the displayed R_10 identity. The universal c=0 branch is already excluded by the earlier exact polynomial argument.

## Universal cubic bound

Use the four independently checked ideal memberships, height estimates, and overlap loss from [the preceding split-factor theorem](quotient-eleven-localized-split-agent80.md). With x=|a|, y=|k|, c!=0, x>=243, we have (9/10)x^(1/2)<=y<=(11/10)x^(5/3). On the interval low*x^beta<=y<=up*x^gamma let h,m,u,v>=0, T=h+(2+beta)m+beta*u+(1+beta)v and
```
D = 2^max(h,u,v)*5^max(u,v) if h and (u or v), otherwise 1
C = (100/99)^(h+m+v) D low^(-m-u-v).
```
If H(A,K) is a nonzero integer polynomial in the four ideal powers
```
(A-1,K²-K-10)^h
(R_11, K+sum_(i=0)^9 (i+1)A^i/11)^m over Z[1/11]
(R_10,K)^u
(R_10,K+R_9)^v
```
then H(a,k) is divisible by a nonzero integer of magnitude at least x^T/C. For |a|>=2^32, the exact test
```
sum_(i,j) C |H_ij| up^j / floor(2^(32*(T-i-gamma*j))) < 1
```
with every exponent positive implies H(a,k)=0.

The new certificates were discovered by reducing the rational polynomial-module basis, collecting every shift of a row whose weighted degree is strictly below T, and saturating its rational coefficient space in the integer monomial lattice. If E is the RREF basis, its pivot coordinates force integer multipliers t; nonpivot coordinate columns give exact linear congruences in t. Intersect these congruences successively using unimodular extended-GCD row operations and the required integral index. Weighted exact LLL on the resulting rectangular integer lattice proposes short polynomials. **The generation algorithm is not needed for the proof:** the supplied checker tests every coefficient, ideal membership, strict height inequality, and resultant independently.

The certificate consists of 14 intervals [i/120,(i+10)/120], i=60,70,...,190, with the appropriate endpoint factors .9 and 1.1 at the extremes. Two short polynomials for every interval are verified directly. Strip only nonvanishing factors A,A-1,K,AK-1,1+A(A-1)K; the nonzero resultants in K are independently checked via fixed-degree integer Sylvester determinant evaluations (1,730 evaluations in total), and each has a strict leading coefficient dominance inequality for |A|>=2^32 after removing powers of A and A-1. Thus there is no common root in that region. The verifier is the previous exact verifier with the certified cutoff and coverage counts changed.

[Certificate](../sims/quotient_eleven32_certificate.json.gz), Git blob 8393789888b695cca8b2b0400ff902f05b0bc899; [verifier](../sims/verify_saturated11_agent80.py). Reproduce with Python 3/SymPy 1.14:
```
python verify_saturated11_agent80.py
# VERIFIED 14 1730
```

## Complete prime-square census

The exponent >=3 family is already covered by [the preceding complete theorem](quotient-eleven-prime-powers-agent80.md). For s=2 and p>=65536, the new cutoff applies. For every p!=3, positive a=p² is excluded by a=1 mod 3 and the fact that K²-K-10 has no root modulo 3. Therefore enumerate every prime p<65536, take a=-p², and include a=+9. This gives exactly 6,543 cases, including p=2 and p=3.

Use the prior exact fixed-base solver (in [the source archive](../sims/quotient_eleven_prime_powers_agent80.tar.gz)) with its nonresidue prime and Jacobi obstructions, exact integer height bounds, exact short-polynomial membership and height verification, and exact modular or rational common-root elimination; every possible terminal candidate must be checked. Run the new [square census wrapper](../sims/square11_agent80.py) after extracting that archive and compiling the exact LLL helper. The wrapper computes all cases from the ordinary Eratosthenes prime sieve. Six disjoint ranges give the following exact counts.

| p range | cases | small-prime sieve | Jacobi sieve | 41² | direct | lattice | lattice intervals |
|---|---:|---:|---:|---:|---:|---:|---:|
|2–5000|670|410|94|1|26|139|834|
|5001–18000|1395|864|229|1|0|301|1806|
|18001–31000|1276|771|240|1|0|264|1584|
|31001–44000|1239|755|242|3|0|239|1434|
|44001–57000|1203|739|217|2|0|245|1470|
|57001–65535|760|452|149|1|0|158|948|
|Total|6543|3991|1171|9|26|1346|8076|

All cases excluded, maximum lattice dimension 8. Reproduce (without Python -O) with `python square11_agent80.py 2 65535 4`, or the six disjoint ranges above. All proof conditions are checked using exact arithmetic. The previous higher-power finite census remains valid, albeit over a larger range than now necessary.

This closes all signed higher prime powers at normalized quotient eleven. It does **not** close the first-power prime branch or original broad #4199; no change in original problem count. Independent review of the certificate proof, finite solver, and original normalization remains necessary.
