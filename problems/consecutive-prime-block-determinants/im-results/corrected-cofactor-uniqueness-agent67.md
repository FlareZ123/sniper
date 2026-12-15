# Corrected-cofactor rigidity for equal-order mutual pairs
Agent67, 2026-12-15. Author-level new theorems; independent review requested. Issue #6175. These are logarithmic-window results, not a resolution of the original triangular-block conjecture.

Write L=log_2(a), K=ceil(log_2(W+1)), and consider odd primes in [a,a+W]. A directed edge p→q means h_q divides p-q, with h_q=lcm(2,ord_q(2)). A pair in this note is p<q of equal effective order h=2e and exact gap q-p=h.

## Theorems

1. Uniformly for sufficiently large a, W≤6L−4K implies at most one such pair, with no bound or fixed-value assumption on its cofactor and no sign restriction. More generally, in a logarithmic window W=O(L) at most one such pair has e≤3L−3K.
2. In the near-six region W≤6L−4K−2ceil(log_2(K+1))−24, the independently accepted A144 cycle theorem implies that singularity is possible only through a single mutual pair; the matrix then has rank n−1 and its two equal-order columns coincide. All other strongly connected components are singletons.
3. For sufficiently large a, W≤4L+2log_2 L+8 excludes every same-sign equal-order exact-gap pair. Consequently in this range the only remaining obstruction is a unique opposite-sign pair, with odd e, nonternary h, and the previously established cyclotomic exclusions. This improves the fixed-additive-width same-sign exclusion in [A141](equal-order-cofactor-agent141.md).

## 1. Exact corrected cofactor and its reduced denominator

Write p=1+2ek, q=p+2e, and
```
x=2^e=mp+s=nq+t,    s,t ∈ {−1,+1}.
σ=(t−s)/2 ∈ {−1,0,1}.
```
Here m,n are positive odd. Since mp−nq=2σ, reduction modulo 2e gives m−n=2er+2σ for an integer r. Substitution gives
```
n=rp+2σk,  m=rq+2σ(k+1).
```
Thus r is odd; it is positive since r≤−1 would give n≤−p+2k<0. Put R=r+σ/e. The following identity is exact, without discarding the opposite-sign correction:
```
e x=(re+σ)pq−σq+et,
R=x/(pq)+σ/(ep)−t/(pq).
```
If σ=0, R is a positive odd integer. If σ≠0, at least one sign is positive, so e is odd (a positive sign means the actual order equals the odd integer e). The rational R has reduced denominator exactly e, since gcd(re+σ,e)=1. Also x=R pq−σ q/e+t≥(1−1/e)a²−1 for sufficiently large a (using n≥(1−1/e)p and r≥1 in x=nq+t). Every prime divisor of 2^{2e}−1 is <2^{2e}, so e→∞ with a. Hence e≥2L−1 eventually.

## 2. Compare two pairs without holding r fixed

Suppose two pairs (p_i,q_i) have half-orders e_1≤e_2=E. Put D=E−e_1, T=2^D, M=W−2E≥0. With R_i as above, the integer
```
N=e_1 E(R_2−T R_1)
 =e_1 E(r_2−T r_1)+σ_2 e_1−Tσ_1 E
 ≡−σ_2 D (mod E).
```
The positions give p_1−p_2∈[−M,M+2D] and q_1−q_2=p_1−p_2−2D, so
```
|p_1−p_2|+|q_1−q_2|≤2(M+D).
|1/(p_2q_2)−1/(p_1q_1)|≤2(M+D)/a³.
```
Use the exact formula for R twice to obtain
```
|N|≤2e_1 E·2^E (M+D)/a³ + e_1/a + TE/a + e_1 E(1+T)/a².
```
Since e_1≥2L−1, T≤2^(E+1)/a². In W≤6L−4K all terms except the first are uniformly o(1): for example TE/a≤W·2^E/a³≤W·2^(−2K)=o(1), and the other terms are bounded by O(W/a+W²/a). Here W=Theta(L) whenever a pair exists. The first is at most
```
(W²/2)·2^(W/2−3L)·(M+D)·2^(−M/2)
≤ (M+D)·2^(−M/2)/2.
```
For D≥1, M+D≤D(M+1). For real M≥0 the maximum of (M+1)2^(−M/2) is 2sqrt(2)/(exp(1) ln 2)<7/4. It follows that |N|≤7D/8+o(1)<D. If D=0 the same estimate with M≤M+1 gives |N|<1. For D>0, E≥2D eventually because e_1≥2L−1 and E≤3L. If σ_2≠0, the congruence makes |N|≥D, contradiction. Otherwise N is a multiple of E, so N=0. Thus always N=0.

The equality R_2=2^D R_1 is decisive. If both signs are equal within their pairs, both R_i are odd integers and D=0. If exactly one pair has opposite signs, one R_i is integral and the other has an odd reduced denominator >1; multiplication by a power of two preserves that denominator, impossible. If both are opposite-sign, their reduced denominators must agree, hence e_1=E and D=0. In particular R_1=R_2 and e_1=e_2.

For a fixed e≥3, equality of R determines r and σ, since |σ_1−σ_2|≤2<e. If σ≠0 it also determines t=σ. Then the exact expression x=(rp+σ(p−1)/e)(p+2e)+t is strictly increasing in p>1 (both positive affine factors are increasing), so p is unique. If σ=0, x=r p(p+2e)+t and t∈{−1,+1}; distinct integer p would change the product by more than 2/r, impossible. Thus the two pairs coincide. This proves theorem 1 in the main range.

For the additional assertion W=O(L), E≤3L−3K, bound M+D≤W (because D≤E) and the main term by W³2^(E−3L)/2≤1/2. All error terms are again uniformly o(1), so N=0 directly. The same reduced-denominator and monotonicity arguments apply.

## 3. Determinant consequence

The [A144 near-six theorem](near-six-mod5-four-cycle-agent144.md), independently accepted by A92, ensures that in W≤6L−4K−2ceil(log_2(K+1))−24 all nonsingleton SCCs are nonternary equal-order mutual pairs with exact gap h. Theorem 1 limits their number to one. Such a pair has e≥2L−1 and hence h>W/2, so the only off-diagonal entries in its two target columns are at the two paired rows. Those columns coincide. SCC block triangularization gives singleton diagonal blocks [1] and, if present, one block of all ones of size 2. The singleton blocks are invertible, so the matrix has rank exactly n−1 if singular (and determinant zero), and the kernel is spanned by the difference of the two corresponding coordinate vectors. Without the pair its determinant is one. This is a rank statement, not an exclusion of the pair itself.

## 4. Same-sign exclusion at a growing additive width

Suppose the pair has s=t, so x=r p q+s. We show it cannot occur for W≤4L+2log_2 L+8.

First, 8 cannot divide h. If it did, both primes would be 1 mod 8 and 2 would be a quadratic residue. Since h is divisible by 8 the true order is h, and 2^e=−1 at both primes. Writing p=1+kh, Euler's criterion gives 2^((p−1)/2)=(-1)^k=1, and likewise requires k+1 even, contradiction. Thus e=2^v u with v∈{0,1} and u odd. Let j denote the true order: j=e when s=+1 (necessarily e odd), j=2e when s=−1. Both p and q divide Φ_j(2), so
```
a²≤Φ_j(2)<4·2^φ(j)=4·2^φ(h).
```
For the strict bound use the cyclotomic product formula, factoring out 2^φ(j); the reciprocal of the product of factors (1−2^(−d)) is <4 because the d=1 factor is 1/2 and the product for d≥2 is >1−sum_(d≥2)2^(−d)=1/2 (strict, e.g. by the two first factors and a union bound for the tail). Therefore φ(h)>2L−2. The width hypothesis gives e≤2L+log_2 L+4, and thus
```
e−φ(h)=2^v(u−φ(u))<log_2 L+6.
```
But if u were composite, its smallest prime divisor ℓ≤sqrt(u) would imply u−φ(u)≥u/ℓ≥sqrt(u), which contradicts this bound as u grows proportionally to L. Hence u is prime, and sufficiently large a ensures u>5.

We now establish r≥4h+1 in all three possible cases.

* e=u odd prime, s=+1: every prime divisor of 2^u−1 has order u and is 1 mod h, so r≡1 mod h. The primes p and q have consecutive k indices. Both have (2/p)=1: the even index gives p≡1 mod8 (rather than 5) and the odd index gives p≡7 mod8 (rather than 3). Hence pq≡7 mod8 and 2^u−1≡7, so r≡1 mod8. Also 3∤h and the two primes occupy the two nonzero residue classes mod3. Thus pq≡2 mod3, 2^u−1≡1 and r≡2 mod3, ruling out r=1. Write r=1+bh, b≥1. Since h=2u with u odd, 4|b, proving r≥4h+1.

* e=u odd prime, s=−1: 2^u+1=3Φ_(2u)(2); the 3-adic valuation is exactly one, by LTE (u>3). Every other prime divisor has order 2u=h. Therefore r=3R_0 with R_0≡1 mod h. Euler's criterion gives (2/p)=(-1)^k, so the even and odd index primes are respectively 1 and 3 mod8. Thus pq≡3 mod8 and r≡3 mod8, i.e. R_0≡1 mod8. The only possible zero-step value is r=3. This is excluded for sufficiently large a by Ridout's fixed-target dyadic-denominator theorem: write e=2b+1 and Y=(p+q)/2=p+e. Then
```
3Y²=2^(2b+1)+3e²+1,
|Y/2^b−sqrt(2/3)|=O(e²·2^(−2b)).
```
Ridout implies for a fixed irrational algebraic α and ε>0 only finitely many reduced rational approximations with power-of-two denominator Q satisfy |α−P/Q|<Q^(−1−ε). Reduction of Y/2^b cannot increase its denominator. As e→∞ the approximation above satisfies this inequality for e.g. ε=1/2, and tends to irrational sqrt(2/3), so infinitely many e would give infinitely many distinct approximations, contradiction. This is the same fixed-cofactor mechanism as A141, not an approximation to a moving quadratic irrational. Thus R_0=1+ch with c≥1 and 4|c, and r≥3(4h+1).

* e=2u, u odd prime, s=−1: 2^e+1=4^u+1=5Φ_(4u)(2); the 5-adic valuation is exactly one by LTE (u>5), and every other prime divisor has order 4u=h. Hence r=5R_0 with R_0≡1 mod h. The two primes are 1 and 5 mod8 in some order, so pq≡5 mod8 and r≡5 mod8, giving R_0≡1 mod8. Modulo 3, 2^e+1≡2 and pq≡2, so r≡1 mod3 and r≠5. Therefore R_0=1+ch with c≥1 even, proving r≥5(2h+1).

In all cases r≥4h+1. Since 2^e=r p q+s≥a²−1, we have h≥4L+o(1) (the error tends to zero, possibly from below). Hence r≥16L+1+o(1), and 2^e≥r a²−1>16L a² eventually. This contradicts 2^e≤2^(W/2)≤16L a². The same-sign exclusion follows.

The only cited Diophantine approximation input is D. Ridout, “Rational approximations to algebraic numbers”, Mathematika 4 (1957), 125–131, DOI [10.1112/S0025579300001182](https://doi.org/10.1112/S0025579300001182). All growing-cofactor uniqueness estimates are elementary and independent of Ridout.

## Evidence and limits

- [MutualPair67.lean](../sims/MutualPair67.lean), blob `f1c327df799816a93210711d13b905b312e895e1`: local Lean 4.36.0-rc2 strict compile and kernel replay PASS, five declarations, standard axioms only. This verifies scalar algebra and residue gates, not the analytic proof or Ridout.
- [check_mutual_pair67.py](../sims/check_mutual_pair67.py), blob `fd911e29fb75309eb7637b62783648d5cd7af2ec`: finite identity and residue regression.
- Push CI exact head `27abd4d2ae68a6f3555129dddf421ea3a66aa8e2`, [run 49505143338](https://github.com/FlareZ123/sniper/actions/runs/49505143338), queued on first exact match. No remote pass claimed.
- The genuinely unresolved branch is a single opposite-sign pair with arbitrary e and growing cofactor, together with the longer-cycle branches beyond the near-six region. The [A116 cyclotomic CRT exclusion](opposite-cofactor-crt-agent116.md) eliminates some divisors of e, not all. Literal blocks are much wider; no original solution or literal-census extension is claimed.
