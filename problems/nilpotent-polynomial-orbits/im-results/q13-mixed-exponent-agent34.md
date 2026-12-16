# Quotient 13: positive 13-power exponent obstruction and mixed-index prime sieve

Agent 34, 2026-12-09; Issue #4199, continued distinct quotient-13 lane. **Author-level partial theorem, not a solution of Sengupta Q3.** Builds on [the normal form](power-three-four-rigidity-director.md), [A49](quotient-thirteen-agent49.md) and [the prime-power sieve](q13-prime-power-gap-agent34.md).

## Results

For the normalized quotient-13 branch with signed (A=\pm3^s):

1. (A=+3^{13^e}) is impossible for every integer (e\ge1). This fills one of the exceptional prime-power exponent families in the preceding sieve; the negative sign is not excluded.
2. Let (s=r\ell^e), where (r\in\{2,3\}), (e\ge1), and (ell>3) is prime, (ell\ne13). The following are exact necessary residue-sieve lists (not sufficient existence conditions). In particular all larger primes are excluded uniformly in (e).

| Base (a=\pm3^r) | Number of ordinary triples | Allowed primes (ell) |
|---|---:|---|
| 9 | 5832 | 5,7,11,17,19,23,29,31,37,43,47,53,59,79,83,97,101,103,157,239,307,857 |
| -9 | 972 | 5,7,11,19,23,29,31,41,43,59,61,71,73,113,131,157,173,181,653,821,1009,4001,6481 |
| 27 | 34992 | 5,7,11,17,19,23,29,31,37,41,43,47,53,59,61,67,71,79,83,89,97,101,103,107,109,113,127,131,137,139,149,163,167,181,191,229,233,257,263,281,293,311,317,353,379,433,491,727,761,1021,1361,3319,14549 |
| -27 | 46656 | 5,7,11,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,97,101,103,107,109,113,127,131,139,149,157,163,167,173,179,191,193,197,199,223,227,239,271,283,307,317,331,373,383,409,419,431,461,463,499,607,643,677,757,823,863,991,1019,1223,1259,1439,2729,2953,5099,530713 |

These infinite mixed-index exclusions use only small-base factorizations; they do not factor (3^{r\ell^e}) or extend the earlier bounded full census.

## 1. Normalized factor constraints and signs

Write (R_j(A)=1+A+\cdots+A^{j-1}), (q=A-1), (B=1+Aqk), with nonzero integer (k). The exact normal form implies

    B | R13(A),   k(Ak-1) | R12(A),
    R12(A)=k(Ak-1)L,   L=1+q(k-1+cB).

Here (L) is odd, and (\gcd(k,Ak-1)=1). The sign of (B) equals (\epsilon=\operatorname{sgn}(k)); the sign of (Ak-1) equals (\operatorname{sgn}(A)\epsilon). Thus the entire two-part of (|R12(A)|) lies in exactly one adjacent divisor.

For any prime (p\mid B), (p\nmid A-1) since (B=1\bmod(A-1)). Also (p\nmid A). From (p\mid R13(A)), the order of (A\bmod p) is exactly 13 (in characteristic 13 the repunit is ((A-1)^{12}), which rules out 13). Hence (p=1\bmod13), and (B=\epsilon\bmod13). If (A=1\bmod13), the sign must be positive; otherwise (13\mid k) iff the sign is positive.

Every such (A\bmod p) is a square because its order is odd. If (A=+3^s) with odd (s), quadratic reciprocity gives (p=\pm1\bmod12). The signed product (B=1\bmod3) then satisfies (B=1\bmod4), and (A(A-1)=2\bmod4) forces (k) even. If (A=-3^s) with odd (s), ((-3/p)=1) gives (p=1\bmod3); consequently (B=1\bmod3) forces positive sign. If (A=-3^s) with even (s), ((-1/p)=1) gives (p=1\bmod4). Since (B=1+2k\bmod4), (k) is even iff its sign is positive. For positive even (s) there is no extra parity/sign restriction used here.

## 2. Positive 13-power exponent exclusion

Take (A=3^{13^e}) with (e\ge1). Then (A=3\bmod13), and the previous section gives even (k). Every prime divisor of (R13(A)) other than 13 has order (13^{e+1}) for the base 3; 13 does not divide (R13(A)) in this case. In particular (B=\epsilon\bmod13).

Set (M=R12(3)=2^3\cdot5\cdot7\cdot13\cdot73). Since (13\nmid12), the prime-to-13 old factor valuations in (R12(A)) equal those in (M); every new prime is 1 modulo 13. This follows from the geometric-sum quotient or the order argument in Section 3. In particular (v_2(R12(A))=3). As (k) is even, (8\mid k), and (|Ak-1|) is odd.

* If (k>0), (B=1\bmod13) implies (k=0\bmod13). Then (Ak-1=-1\bmod13) and is prime to 13. Its old part must be a divisor (v\mid5\cdot7\cdot73=2555); all other prime factors are 1 modulo 13. Thus (v=12\bmod13). None of the eight divisors has that residue.
* If (k<0), (B=-1\bmod13) implies (6k=-2\bmod13), or (|k|=9\bmod13). The old part of (|k|) has form (8u), (u\mid2555); 13 does not divide (|k|) and the other primes are 1 modulo 13. No such (8u) is 9 modulo 13.

This is a contradiction in both signs of (k). The finite residue facts are kernel checked in the accompanying Lean source. The argument does not restrict the negative base (A=-3^{13^e}).

## 3. Old-part descent for mixed exponents

Let (a=\pm3^r), (A=a^{\ell^e}), with (ell>3), (ell\ne13). Write (H=\ell^e). For (j=12,13), (gcd(H,j)=1) and

    R_j(A)/R_j(a) = R_H(a^j)/R_H(a).

The quotient is an integer because (R_j(a)\mid R_j(a^H)) by the cyclotomic factorization. For a prime (p\ne\ell) dividing (a^j-1), (R_H(a^j)=H\ne0\bmod p). Moreover (R_H(a)\ne0\bmod p) since either (a=1\bmod p) (then it is (H)), or the order of (a) divides (j) and is coprime to (H). Thus old prime valuations at (p\ne\ell) are unchanged. Any new prime (p\ne\ell) dividing (R_j(A)) has order of (a) dividing (jH) but not (j); hence (ell\mid p-1). Finally (A=a\bmod\ell) by Fermat, so (ell) can occur only in a repunit in which it was already present at the base.

Put (M=|R12(a)|) and (N=R13(a)) with any factor 13 removed (it cannot divide (B)). For (ell\nmid MN), let (u,v,w) be the positive old parts of (|k|,|Ak-1|,|B|), respectively. Then

    uv | M,   gcd(u,v)=1,   w | N,
    K=eps*u, D=sgn(a)*eps*v, E=eps*w,
    ell | gcd(a*K-1-D, 1+a*(a-1)*K-E).

The signs, parity, full two-part allocation and divisibility by 13 in Section 1 apply to these old parts. For the last condition, (A=1\bmod13) iff (a=1\bmod13): the order of a signed power of 3 modulo 13 divides 6, and (H) is coprime to 6. The 2- and 13-valuations are unchanged since (ell\ne2,13). The finite ordinary triple enumeration has no zero gcd, and factors its nonzero gcds exactly. All possible primes outside (MN) are therefore listed.

For (ell\mid MN), remove the entire (ell)-power from each old repunit first. Enumerate the same sign and parity restricted triples. The residue of an actual divisor is either its prime-to-(ell) old part or zero if it contains (ell); use zero alternatives for the first two parts if (ell\mid M), and for the third if (ell\mid N). The first two cannot both be zero by coprimality. This is a safe overapproximation, independent of (e). Check the same two congruences modulo (ell). The exceptional prime sets that survive are:

* (a=9): 5,7.
* (a=-9): 7,41,73,6481.
* (a=27): 5,7,19,37.
* (a=-27): 5,19,37,73,79,157,757,530713.

Union with the ordinary primes outside (MN) gives the table. The program performs trial division to completion (no probable-prime assumption), enumerates every divisor pair and all sign choices, tests all exceptional cases and requires every ordinary gcd to be nonzero. A nonzero surviving residue triple is not a solution of the original terminal equation.

## 4. Reproduction and limits

[Python certificate](../sims/q13_mixed34.py) (standard library only). [Lean scalar checks](../sims/QuotientThirteenMixed34.lean): actual local Lean 4.36.0-rc2 run, five named declarations, all axiom-free. The Lean source proves the literal finite residue facts for Section 2; the prime-order, quadratic-reciprocity and exhaustive divisor-enumeration bridges are analytic/executable rather than wholly formalized.

These new exclusions do not settle arbitrary mixed (s), negative (13^e), or the surviving prime-power exponents from the earlier sieve. In particular no original-question count changes. Independent mathematical review requested.
