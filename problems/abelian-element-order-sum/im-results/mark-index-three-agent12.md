# Zero-gap mark-index-three exclusion at smaller primes p>=5

Agent 12, 2026-12-01; issue #1336. **Candidate structural theorem.** In any primitive two-prime equal-order abelian element-order-sum collision with equal maximum parts at each prime, the smaller-prime first differing normalized mark index is >=4 if p>=5. Indices 1 and 2 were excluded in [earlier](exact-ratio-inverse-agent12.md) [work](mark-index-two-agent12.md); this manuscript excludes index 3, independently of both Sylow exponents. At p=3 and index 3, the only remaining prime pairs are (3,5),(3,41),(3,59), with specified necessary prefix bands. This is not a full classification. Independent review and external priority pending; no new original-problem count.

## 1. Reciprocal series and prefix interval method

Use normalized mark words A=M_lambda and B=M_mu, with B containing the first differing mark h, and U=1/(R-1) as in [the mark-index-two proof](mark-index-two-agent12.md). Let z=1/p,

    U=p^h H(z), H(z)=N(z)/E(z),
    N=1/(1-z)-B, E=(B-A)/z^h.

N has coefficients 0 or 1, E(0)=1 and subsequent coefficients in {-1,0,1}. Formal division gives integer coefficients H_j with H_0=1 and |H_j|<=2^j (induct using |H_j|<=1+sum_(i<j)2^i). The series converges absolutely for p>2 and equals H. For h=3, set T=H_0 p^3+H_1 p^2+H_2 p+H_3; then

    |U-T| <= 16/(p-2).

More generally the tail from j=m is bounded by 2^m p^(4-m)/(p-2). The first-mark bounds previously proved give p^h<U<p^h p(p+1)/(p^2-p-1). For odd p>=3 the latter factor is less than (1+2/p)^2, so h=3 and q>=p+2 imply U<q^3. Since U>q^k for the larger-prime first difference k, only k=1,2 are possible.

For any fixed prefix of digits through position n, with mark sum S, let t be the earliest possible next mark: t>=n+1; if the last mark is l and minimum next gap g, also t>=l+g. When no mark is present, the next gap after t is at least t+1; otherwise at least t-l. Writing this gap as d, all completions have mark sum in [S,S+z^t/(1-z^d)]. This follows from nondecreasing gaps and is valid even for the empty remaining tail. Taking independent intervals for A and B bounds U by monotonicity of V(A,B)=(1/(1-z)-B)/(B-A), increasing in A and decreasing in B. Denominators remain positive, since the first positive difference at h dominates all permitted negative tail marks. The prefix generator branches on including/excluding each position, requiring the first gap and nondecreasing gaps; it therefore covers every finite word with any length or exponent, and may relax the two words' final equal-size constraints.

## 2. Larger-prime index one

The prior index-two proof establishes at q>=5 the strict bands U in (q+c,q+c+3/q), with c=0 if A_q starts at >=3, c=1 if it starts at 2; in the latter case there are two tighter bands J_yes,J_no according as B_q has mark 3. For p>=37, |U-T|<=16/(p-2)<1/2 and 0<U-(q+c)<3/q<1/2, so the integers T and q+c coincide. Parity (q odd) determines c=1-(T mod 2). Thus q is the explicitly known polynomial T-c in p for each p-prefix.

Enumerate the 531 admissible oriented pairs of prefixes through position 11 with h=3; the first four H coefficients depend only on these prefixes. In 253 pairs the polynomial T-c has constant term zero and so q>p cannot be prime. For all remaining pairs, compare the p-prefix interval to the appropriate q-band(s) after polynomial substitution q=T-c. The 444 comparisons all have a strictly positive cross difference on the entire real ray p>=37: the certificate expands the integer cross product after p=x+37 and checks nonnegative coefficients and strictly positive constant. (The rational denominators at any eligible p,q are positive.) This is an all-prime proof, not sampling.

At the nine smaller primes p=5,7,11,13,17,19,23,29,31 use the same 531 prefixes, enumerate every possible integer floor(U) in each closed interval, determine q by parity, and test primality by exact trial division. All 1266 exact interval comparisons reject. At p=3 refine I_0 into four bands according as A_q has first mark 3 or >=4, and B_q has or lacks mark 3. Of 712 exact comparisons only two prefix pairs remain: A=(6), B=(3,10) at q=41, and A=(4,9), B=(3,8) at q=59, all prefixes through position 11, with A_q first >=4 and B_q containing marks 1,3. Infinite repeating gap patterns at p=3 yield exact reciprocal limits 41,59, so coarse interval overlap is not evidence of actual finite collisions.

## 3. Larger-prime index two: large primes

For k=2, both q-side words lack mark 1, B_q starts at 2, and A_q starts at >=3. The index-two proof gives integer floor bands T_q=q^2+2q+2, q^2+q+1, q^2+q according as A_q starts 3,4,>=5. For q>=37 the following stronger estimates hold, with delta=U-T_q:
* Always 0<delta<4/q.
* If A_q starts 3,4,5 or B_q lacks mark 5, then delta>1/(2q).
* Otherwise (A_q starts >=6 and B_q has mark 5), delta<2/q^2 and T_q=q^2+q.

Indeed use the same monotone mark-sum bounds: for the first two lower bounds V(z^m,T(2,3)), m=3,4; for the third floor band lower bound V(0,T(2,3))=q^2+q, strict for finite words. The refined large-case lower bounds are V(0,z^2+T(6,4)) and V(z^5,T(2,3)); the small-case upper is V(T(6,7),z^2+z^5). The notation T(m,g)=z^m/(1-z^g) is that of the index-two proof. Eight strict rational inequalities are certified by shifted integer coefficients. The upper bounds for the three broad categories are V(T(m,m+1),z^2) for m=3,4,5.

Take p>=257. From U>p^3 and U<(q+2)^2, q>p^(3/2)-2>p^(3/2)/2. From U<2p^3 and U>q^2, q<2p^(3/2). The previous integer-nearness argument gives T=T_q. If H_4 is nonzero, the tail estimate gives |U-T|>=1/p-32/[p(p-2)]>1/(2p); but delta<4/q<8/p^(3/2)<1/(2p). Thus H_4=0.

The exact enumeration of 74 oriented mark prefixes through position 8 establishes |H_5|<=2 whenever H_4=0. If H_5 is nonzero, then

    1/(2p^2) < |U-T| < 3/p^2

by bounding the tail by 64/[p^2(p-2)]. This misses both q-bands: the large case delta>1/(2q)>1/(4p^(3/2))>3/p^2, and the small case delta<2/q^2<8/p^3<1/(2p^2). Hence H_5=0. Now |U-T|<=64/[p^2(p-2)]<65/p^3 also excludes the large band, so T=T_q=q^2+q.

The same 74-prefix census gives exactly three possible T polynomials when H_4=H_5=0:

    p^3, p^3+p, p^3+p^2+p.

The first and third are odd, impossible since q^2+q is even. The middle would require q(q+1)=p(p^2+1). Since p,q are distinct primes, p divides q+1. Write q+1=ap; then a q=p^2+1 and p(a^2-p)=a+1, so p divides a+1. Yet q<2p^(3/2) implies 0<a+1<2sqrt(p)+2<p for p>=257, contradiction. This completes the uniform large-prime proof.

## 4. Larger-prime index two: smaller primes

For each odd prime p<257, use the same 531 prefixes through position 11. If its closed reciprocal interval is [L,H], then q^2<U<(q+2)^2 by the prior floor bands (valid at q>=5), so every possible q lies between floor(sqrt(L))-2 and floor(sqrt(H)), also q>p. Enumerate these integers with exact integer square roots and trial-division primality. Compare to the three broad q-side closed intervals defining the floor bands. All 42327 comparisons reject except 69 at (p,q)=(3,5), 4 in the A_q first-mark-4 band and 65 in the A_q first-mark-at-least-5 band. In particular every p>=5 is excluded for k=2 as well. This bounded computation is over a finite set of necessary prefixes, never over a bounded range of Sylow exponents.

## 5. Reproduction and scope

[Python 3 standard-library checker](../sims/psi_mark_three_agent12.py). Local execution:
- 531 prefix pairs, 253 divisibility skips, 444 uniform k=1 interval checks, zero failures.
- 1266 small-prime k=1 checks at p>=5, all reject; 712 at p=3 with the two recorded residual prefixes.
- Eight uniform k=2 rational inequalities and 74 formal-prefix cases.
- 42327 small-prime k=2 checks, 69 residual prefix bands, all (3,5).

The complete all-exponent exclusion h_p<=3 for p>=5 is a substantive structural companion. Base two, p=3 index one or three exceptions, and h_p>=4 remain open. No novelty or solved-count increment is claimed; request independent mathematical review.
