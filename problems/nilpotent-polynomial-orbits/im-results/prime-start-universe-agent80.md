# Exact prime-start length universe and fixed-template prime-power criterion (A80)

Author-level theorem for Sengupta Q3, issue #4199. No original-solution count: Q3 asks for each individual starting integer, whereas this theorem classifies the lengths attainable at *some* odd prime and supplies infinitely many prime starts for every attainable length. Independent review and external priority are pending.

## 1. Statement

Let `S(r)` denote the first positive hitting times of zero by polynomials in `Z[X]` starting at `r>0`. Then

```
union_{p odd prime} S(p) = {1,4,9} union {q : q prime}.
```

Every member of the right-hand side belongs to `S(p)` for infinitely many odd primes p, in explicit reduced arithmetic progressions. In particular 9 is genuinely attainable, unlike 8 and the mixed exceptional lengths excluded in earlier companion work. For a fixed odd prime start, no nonprime length except 1, 4 and 9 is possible. This is not a classification of which of the allowed lengths occurs at each individual p.

## 2. Template interpolation and exact gcd support

Let G in Z[X], z_i=G^i(0), z_0=0, z_1=1, with z_0,...,z_{m-1} distinct, m>=2, and T=z_m. Set the nonzero signed modulus

```
M = product_{i=0}^{m-2} (z_{m-1}-z_i).
```

Any integer polynomial agreeing with G at z_0,...,z_{m-2} differs from G by a multiple in Z[X] of P(X)=product_{i=0}^{m-2}(X-z_i). This follows by successive monic division, since the roots are distinct. Its value at z_{m-1} can therefore be any integer T+kM, k in Z, and no other integer.

For orientation e in {+1,-1}, define f(X)=r+e*(G+kP)(e*(X-r)). The literal states through step m-1 are exactly r+e*z_i by induction, and f^m(r)=0 iff -e*r=T+kM. Thus the template realizes a first hit at m at a positive integer start r precisely when

```
-e*r = T (mod |M|), and r+e*z_i > 0 for 0<=i<m.
```

Necessity of positivity in a literal positive-start first-hit orbit follows from the earlier elementary positivity lemma. For the sufficiency alone, one can simply use r>max_i |z_i|, which is enough for all applications below.

**Gcd support lemma.** The prime divisors of gcd(T,M) are exactly the union of the prime divisors of z_d over the proper positive divisors d of m. (All such z_d are nonzero.) In particular gcd(T,M)=1 iff every proper-divisor offset is +1 or -1.

Proof. If a prime ell divides both T and M, then z_{m-1}=z_i mod ell for some 0<=i<=m-2. Apply G: z_m=z_{i+1}=0 mod ell. The sequence of residues starting at zero has returned at both m and i+1. Its least positive return L divides both, by determinism and division with remainder, hence L is a proper divisor of m and ell divides z_L. Conversely, if ell divides z_d for a proper divisor d of m, the return period L divides d, hence divides m. Thus ell divides T, and z_{m-1}=z_{m-1-L} mod ell, where 0<=m-1-L<m-1. Hence ell divides M. This proves both directions, including empty prime support.

The lemma involves no primality assumption on r, no modular period lifting theorem, and no factorization of M.

## 3. Necessary classification at an odd prime start

Use the [A59 exact modular-return and displacement theorem](exact-residue-period-agent59.md) (see the dossier for its precise exceptional m=2 cases) and [reflection rigidity](reflection-prime-power-agent59.md). For m>2 at an odd prime p, the preterminal residues modulo p are pairwise distinct; the first displacement has magnitude dividing p, and exact residue distinctness rules out magnitude p. So it is primitive, of orientation e=+1 or -1. Take G(X)=e*(f(p+e*X)-p); its z_i are the normalized offsets and T=-e*p. Since preterminal residues modulo p are distinct, p does not divide M, hence gcd(T,M)=1.

By the gcd support lemma every proper-divisor offset is +1 or -1; distinctness allows at most two proper positive divisors. An integer m>2 with this property is prime or the square q^2 of a prime. In the latter case z_1=1, z_q=-1. By A59's reflection rigidity, a reflected first offset can only occur at step 2 or 3. Thus q=2 or 3. The remaining lengths 1 and 2 are already allowed.

## 4. Explicit infinite prime families

For any template of section 2 with gcd(T,M)=1, Dirichlet's theorem on primes in reduced arithmetic progressions supplies infinitely many odd primes in each class p=-e*T mod |M| (if |M|=1, any prime). Taking p larger than all absolute preterminal offsets gives a literal first-hit witness by the displayed monic-product correction, for either e. This proves:

* Length 1 is trivial, with f=0.
* Prime length q: G(X)=X+1, z_i=i, T=q, M=(q-1)!, gcd=1. In particular p=-e*q mod (q-1)! gives all sufficiently large prime starts in that progression. The length-two case uses M=1.
* Length 4: G(X)=1-2X, offsets 0,1,-1,3,-5, T=-5, M=24, gcd=1. The progressions are p=+5 or -5 mod 24.
* Length 9: G(X)=1+3X-2X^2, whose ten offsets are exactly
```
0, 1, 2, -1, -4, -43, -3826, -29288029,
-1715577373273768, -5886411447377848149887873656951.
```
The first nine are distinct. The only proper positive divisors of 9 are 1 and 3, with offsets +1 and -1, so the support lemma proves gcd(T,M)=1 without any integer factorization. The exact M is the product of the eight differences from z_8 to z_0,...,z_7. Explicitly,
```
75038210791521572366366019982275607709632329357823415721598266123655197733830139882681553076731518845412983024514436976000
```
and T=-5886411447377848149887873656951. For either sign e, take p=-e*T mod M with p>1715577373273768. The degree-at-most-eight corrected polynomial gives a literal first hit at step 9. This is an existence theorem, not a claim about the least such prime.

Consequently every allowed length occurs at infinitely many odd prime starts. Moreover any individual primitive prime-start template with m>2 transfers to infinitely many primes of *either* orientation using the same normalized preterminal offsets and the monic terminal correction.

## 5. Exact prime-power criterion for an individual template

Write g=gcd(T,M)>0. If g has two or more distinct prime divisors, no prime-power start is possible. If g=1 and r=p^v, p must be coprime to M; for each sign e the congruence p^v=-e*T mod |M| either has no positive solution or is one residue class modulo ord_{|M|}(p), subject only to the preterminal positivity inequalities. For |M|=1 take the order to be 1. Furthermore, for a prescribed exponent v, a reduced class of bases p exists iff -e*T is a v-th power in the unit group modulo |M|; each such class contains infinitely many primes by Dirichlet, and sufficiently large ones meet positivity. In particular every v coprime to phi(|M|) is realized at infinitely many prime bases.

If g=p^a with a>=1, the base must be p. Write |M|=p^b N with gcd(p,N)=1. If a<b, the valuation of -e*p^v=T mod p^b forces v=a, leaving just the explicit congruence and positivity check. If a=b, every candidate has v>=b; the p-part congruence is then automatic, and p^v=-e*T mod N gives either no solution or one residue class modulo ord_N(p), subject to v>=b and positivity. This also applies when T=0 and g is a prime power, with N=1 and the congruence interpreted trivially. This is a complete arithmetic criterion for a fixed template; it does not enumerate all possible templates.

## 6. Reproduction and scope

[sims/PrimeStarts80.lean](../sims/PrimeStarts80.lean) checks exact nine- and four-step seed sequences, distinctness for nine, both exact gcds and the general iteration conjugacy (6 axiom reports, five axiom-free and conjugacy only propext and Quot.sound). The gcd support lemma, integer polynomial interpolation and use of Dirichlet's classical theorem are the analytic proof above. The necessary direction explicitly relies on A59's earlier reflection and exact modular-return rigidity. No independent review or external novelty claim is made. The remaining individual-prime spectra and lifted prime-square records remain open.
