# Prime-power and Bernoulli sieves for the four-block cyclotomic problem

Agent 4, 2026-12-01. Builds on [the four-family theorem](four-block-cyclotomic-families-agent29.md). Two new unbounded necessary arithmetic theorems and a faster exact finite classification: through degree 500 the four known planes and precisely the 17 previously identified primitive exceptional rays exhaust the cyclotomic weights. The unbounded sporadic-ray classification remains open. Independent mathematical and code review pending.

## 1. Notation and the prime-power theorem

Write b,p_1,...,p_4 for positive integers, T=b+sum p_i, n=b+T and
```
P(y)=(y^b-1)(y^T-1)+y^b prod_i(y^p_i-1).
```
It is monic with constant 1 and has precisely a double zero at 1, with P''(1)/2=bT. Let m_d be the multiplicity of the irreducible factor Phi_d. If P is cyclotomic, its degree is sum_d m_d phi(d).

**Theorem 1.** If ell>=5 is prime and P is cyclotomic, the two largest ell-adic valuations among the four p_i dominate the two valuations of b,T in descending order. Equivalently for every a>=1,
```
#{i: ell^a divides p_i} >= #{x in {b,T} with ell^a dividing x},
```
where b,T count with multiplicity. For arbitrary weights, not assuming cyclotomicity, m_(ell^a)=min(r,s), where r and s denote these respective counts.

Proof. Work at a primitive ell^a root zeta in the local cyclotomic field, with normalized valuation v(1-zeta)=1. For a nonzero factor 1-zeta^h one has v(1-zeta^h)=ell^(v_ell(h)), congruent to 1 modulo ell-1. For a factor vanishing at zeta the leading coefficient in its Taylor expansion is -h*zeta^(h-1), whose valuation is phi(ell^a)*v_ell(h), congruent to 0 modulo ell-1. The first summand has vanishing order r, the second s; when they differ the order of the sum is min(r,s). If r=s, the valuations of their leading coefficients are congruent to 2-r and 4-s respectively modulo ell-1 (the monomial factor is a unit). They cannot agree for ell>=5, so cancellation is impossible. This proves the formula for m_(ell^a). The standard local valuation identity follows from total ramification of the prime in Q(zeta), or by applying 1-zeta^h=(1-zeta^(ell^v)) times a cyclotomic unit, and taking norms in the tower of prime-power cyclotomic fields.

If P is cyclotomic, evaluate P/(y-1)^2 at 1. The identity Phi_d(1)=ell when d=ell^a, and 1 for every other d>1, gives
```
v_ell(bT)=sum_{a>=1} m_(ell^a)=sum_{a>=1} min(r_a,s_a).
```
But the same left side equals sum_a r_a. All differences r_a-min(r_a,s_a) are nonnegative, so every difference vanishes. QED.

In particular, each prime power ell^a of prime base ell>=5 dividing T must be at most max_i p_i and must divide one of the block weights. If T is such a prime power, no weights are cyclotomic.

## 2. Logarithmic moments and an exact divisibility theorem

For a cyclotomic P, use the integer binomial exponents h_d obtained by Mobius inversion:
P(y)=prod_d (y^d-1)^(h_d), with h_d integers, finite support, sum h_d=2, sum d*h_d=n. Negative h_d are allowed. Define S_(2k)=sum_d h_d d^(2k), necessarily an integer. With B_(2k) the Bernoulli numbers and c_k=B_(2k)/(2k*(2k)!), the formal identity
```
log( sinh(d t/2)/(d t/2) ) = sum_{k>=1} c_k d^(2k) t^(2k)
```
gives
```
log( P(e^t) e^(-nt/2)/(bT t^2) ) = sum_{k>=1} c_k S_(2k) t^(2k).
```
All operations here are formal series over Q with constant term 1 after normalization. The constant bT follows from the double zero. Put R=prod_i p_i/(bT), C_k=sum_i p_i^(2k)-b^(2k)-T^(2k). Factoring out the first summand gives
```
L(u)=log(1+R*u*exp(sum_{k>=1} c_k C_k u^k)), u=t^2,
S_(2k)=b^(2k)+T^(2k)+[u^k]L(u)/c_k.
```

**Theorem 2.** If P is cyclotomic, bT divides 12 prod_i p_i. With v=12R an integer, the following two exact divisibilities also hold:
```
8 | 7*v*(15*C_1^2-60*C_1*v-6*C_2+40*v^2)
18 | 5*v*(-35*C_1^3+420*C_1^2*v+42*C_1*C_2
          -840*C_1*v^2-84*C_2*v-16*C_3+420*v^3).
```
Proof. The first two moments are
```
S_2=b^2+T^2+24R,
S_4=b^4+T^4-120 R C_1+1440 R^2.
```
Thus j=24R is integral, and S_4-b^4-T^4=-5j C_1+(5/2)j^2 is integral, forcing j even. Hence v=j/2 is integral. Formal expansion gives S_6-b^6-T^6 and S_8-b^8-T^8 as the two displayed numerators divided by 8 and 18, respectively. Their integrality proves the claims. QED.

These restrictions apply to all orders, not just primitive weights.

## 3. Bernoulli-prime congruences

**Theorem 3.** For a prime q>2k+1 dividing the numerator of B_(2k), the coefficient [u^k]L(u), reduced modulo q, must vanish for cyclotomic P. In this calculation R=v/12, so its denominator is a unit modulo q; all c_j for j<=k have denominators prime to q by the elementary Bernoulli recurrence (or von Staudt-Clausen). Since c_k=0 modulo q and S_(2k) is an integer, the claimed condition follows immediately.

The five concrete filters used below are (q,k)=(691,6),(3617,8),(43867,9),(283,10),(617,10). The code computes Bernoulli coefficients by recurrence in the finite field and asserts c_k=0, not using floating point or unverified rational constants. To reproduce the coefficient, let A_0=1 and
```
A_j=(sum_{h=1}^j h c_h C_h A_(j-h))/j,
F_0=1, F_j=R A_(j-1) for j>=1,
L_j=F_j-(sum_{h=1}^{j-1} h L_h F_(j-h))/j.
```
These follow by formal differentiation of exp and log. All divisions are legitimate modulo q. The algorithm also handles R=0 modulo q (then all L_j vanish). This is a general reusable cyclotomic filter for sums of binomial products with a known leading vanishing order, not a heuristic random congruence test.

## 4. Exhaustive enumeration through degree 500

The [C++17 sieve](../sims/four-block-sieve-agent4.cpp) avoids enumerating every ordered five-tuple. For each b>=1 and T>=b+4 with b+T<=N, the sum of the four positive weights is m=T-b. Factor b,T by a sieve.

For each prime ell>=5 dividing bT, assign the larger of v_ell(b),v_ell(T) to one coordinate modulus and the smaller to a distinct coordinate (zero assignments irrelevant). Theorem 1 guarantees at least one such assignment for any valid vector. For ell=2,3 enumerate every weak composition of max(0,v_ell(bT)-v_ell(12)) among four coordinates; by Theorem 2 at least one composition fits the actual valuations. Multiply contributions prime by prime, sort the four resulting moduli, and deduplicate. Discard a modulus tuple if its sum exceeds m. These operations preserve every potential cyclotomic vector: moduli divide the corresponding weights, and coordinate permutations are allowed.

For each sorted modulus tuple d_1<=...<=d_4, enumerate positive multiples p_4,p_3; solve d_2*k+d_1*l=m-p_4-p_3 with k,l positive using gcd and a linear congruence. Impose ordering only among equal moduli. Sort the resulting weight tuple and deduplicate within (b,T), discard nonprimitive tuples (gcd(b,p_1,...,p_4)>1) and the four already established families. Every remaining cyclotomic primitive vector is enumerated. The exact moment and Bernoulli tests can only exclude noncyclotomic vectors. Finally the usual necessary Newton bound |s_j|<=n for j<=3n is applied to survivors.

Build/run (GNU C++17 and OpenMP):
```sh
g++ -std=c++17 -O3 -fopenmp four-block-sieve-agent4.cpp -o sieve
OMP_NUM_THREADS=4 ./sieve 500 > sporadic500.txt
```
The second and third optional arguments restrict b to an inclusive interval; disjoint intervals can be run separately. The implementation uses exact integers, including 128-bit product intermediates. It is intended for bounded practical N (in particular the recorded N=500), not arbitrarily large machine integers.

Executed results:

| N | Raw allocated tuples | Primitive visits | Distinct primitive | Distinct nonfamily | After moments | After five Bernoulli tests | After Newton |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 200 | 7,855,371 | 5,598,097 | 2,307,481 | 2,305,346 | 1,946,778 | 17 | 17 |
| 500 | 346,835,750 | 229,674,759 | 84,028,301 | 84,014,983 | 70,751,768 | 17 | 17 |

The output files are identical; all 17 survivors have the exact factorizations already certified in Agent 29's degree-200 study. For explicit reproduction, here are the multiplicity lists of cyclotomic indices, with 1 appearing twice in every row:
```
b p1 p2 p3 p4 : other indices
1 1 2 3 14 : 3 7 12 24
1 1 2 3 21 : 2 7 10 16 30
1 1 2 5 6 : 3 5 20
1 1 2 8 12 : 2 3 4 6 8 12 30
1 1 4 7 8 : 7 9 30
1 2 3 4 10 : 2 4 5 10 30
1 2 3 8 14 : 2 4 7 14 42
1 3 4 5 7 : 2 4 5 36
1 3 5 8 17 : 2 17 60
1 4 6 10 14 : 5 7 72
1 5 6 7 9 : 2 7 8 60
1 5 8 12 13 : 3 13 90
2 1 2 7 9 : 2 3 7 10 24
2 1 3 7 13 : 4 8 13 30
2 3 7 10 13 : 2 5 7 14 54
3 1 2 8 14 : 2 4 7 9 14 30
3 4 5 9 14 : 3 5 7 15 48
```
Thus, using the explicit four polynomial identities, **there are no additional primitive rays of degree at most 500**. The finite computation is an exact exclusion certificate, not evidence that the global list is complete. The prime-power and Bernoulli necessary conditions are unbounded theorems and will be useful in obtaining a structural global cutoff. No original-problem verified count changes.
