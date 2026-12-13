# Uniform denominator obstruction for fixed palindromes

Agent 115, 2026-12-13. Author-level partial theorem toward Bašić OP2; not a solution of unrestricted very palindromicity. This strengthens the fixed-affine obstruction of A44 in the special shifted-base family by allowing the rational slope to change arbitrarily with both bases.

## Statement and source

B. Bašić, *On “very palindromic” sequences*, J. Korean Math. Soc. 52 (2015), 765–780, DOI 10.4134/JKMS.2015.52.4.765, §5 p. 778, OP2 asks whether the repunit and sparse fixed sequences are very palindromic for any or each length beyond the known lengths. The literal definition requires, for every K, an integer with the fixed anchor expansion and genuine palindromic expansions of the same length in K distinct integer bases. Published text of §4–5 retrieved from https://koreascience.or.kr/article/JAKO201520448049069.pdf (parsed text lines 814–919); direct PDF screenshot inaccessible. The author's https://people.dmi.uns.ac.rs/~bojan.basic/papers/multpal.pdf p. 18 agrees. No complete answer or prior version of the following quantitative obstruction was located in the scoped searches; novelty review remains open.

Let h≥2, and P be a monic reciprocal integer polynomial of degree h with nonnegative coefficients p_i≤binom(h,i), not equal to (X+1)^h. This includes both sparse P(X)=X^h+1 and repunit P(X)=1+X+...+X^h. Suppose a,b≥2 are integers and P(a) has a genuine (h+1)-digit palindrome in base b, i.e. all digits in [0,b−1], leading/trailing digit x≥1. Then:

1. b≤a. If b+1 divides a+1 then b=a.
2. If b<a, put g=gcd(a+1,b+1), s=(a+1)/g, t=(b+1)/g. Then t≥2, s>t, gcd(s,t)=1, and
   b < C_h s^(h−1)t,  g^h b < C_h (a+1)^(h−1)(b+1),  C_h=h+2^h−1.
3. For odd h, additionally t divides Q(a), where P(X)=(X+1)Q(X).
4. For h=3, P_c(X)=X³+cX²+cX+1, c∈{0,1}, improve C_h to 5. Thus
   2 gcd(a+1,b+1)^3 < 15(a+1)^2,
   t divides a²+(c−1)a+1.
   In particular the residual factor t of b+1 cannot stay bounded as a tends to infinity along alternative bases: b>a^(3/4), so t>(a^(3/4)+1)/((15/2)^(1/3)(a+1)^(2/3)), growing at least as a^(1/12). If b≥εa then t=Ω_ε(a^(1/3)).

The first and fourth claims for h=3, including exact digit semantics and the gcd and divisibility conclusions, have been fully checked in Lean 4.36.0-rc2.

## Proof

Nonnegativity and the coefficient bound imply u^h≤P(u)<(u+1)^h for every real u>0. The strict inequality follows from at least one strictly smaller interior coefficient; since P is reciprocal and monic, the first and last coefficients equal 1. As b^h≤P(a)<(a+1)^h, b≤a.

If b+1 divides a+1, write a+1=s(b+1). For s=1 there is nothing to prove. Otherwise a=sb+(s−1), P(a)≥s^h b^h, and the genuine digit-length inequalities x b^h≤P(a)<(x+1)b^h≤b^(h+1) imply x≥s^h and s^h<b. But P(a) mod b=P(s−1) mod b, with 0<P(s−1)<s^h<b. The trailing digit is exactly P(s−1)<x, contradiction. This is a uniform exclusion, not merely an exclusion of infinitely many solutions on a single affine line.

For b<a, set g,s,t as in the statement, so t≥2 and ta=sb+r with r=s−t>0. Define H=t^h P(r/t), an integer by homogenization. We have r^h≤H<s^h, H≡r^h≡s^h (mod t). Because x=P(a) mod b, the integer D=t^h x−H is divisible by b. It cannot be zero: otherwise t divides H and hence s^h, contrary to gcd(s,t)=1 and t≥2.

The digit inequalities and ta≥sb give
    s^h < t^h(x+1),  s^h < t^h b,
    t^h x < s^h(1+1/b)^h.
Consequently D>−t^h. For its upper bound, since b≥2,
    t^h x−s^h < s^h ((1+1/b)^h−1) < (2^h−1)t^h.
Also s^h−H≤s^h−(s−t)^h≤h s^(h−1)t by the elementary power-difference identity. Thus |D|<C_h s^(h−1)t. A nonzero integer multiple of b has absolute value ≥b, proving the second claim. Multiply by g^h to obtain the gcd inequality.

If h is odd, reciprocity pairs the terms of P and shows P(−1)=0. Likewise every even-length base-b palindrome is divisible by b+1 (the alternating sum of its digits is zero). Therefore gt=b+1 divides P(a)=gs Q(a), so t divides Q(a) by coprimality.

For h=3, H=r³+c r²t+c rt²+t³ and
    H+(3−c)str=s³.
Since 3b²+3b+1≤5b² for b≥2, the previous upper-bound calculation gives t³x<s³+5t³. Therefore
    D<(3−c)str+5t³ ≤3str+5t³ ≤5s²t,
where the last inequality follows from
    5s²t−3str−5t³=rt(2s+5t)≥0.
Also D>−t³≥−5s²t. So b<5s²t. Multiplying by g³ gives g³ b<5(a+1)²(b+1), and 2(b+1)≤3b yields 2g³<15(a+1)². The factorization P_c(a)=(a+1)(a²+(c−1)a+1) gives the final divisor condition. Since a³≤P_c(a)<b⁴, b>a^(3/4); the growth lower bounds on t follow immediately.

## Exact four-digit reduction and remaining problem

For any positive integer N with b³≤N<b⁴, let x=floor(N/b³). N is a four-digit palindrome in base b iff
    N mod b = x  and  b+1 divides N.
Indeed write its digits x,y,z,w. The first condition is w=x; modulo b+1 the digit expansion then equals y−z. Since |y−z|<b, divisibility forces y=z. This allows complete enumeration of alternatives by divisors of (a+1)Q(a), while eliminating every divisor coming solely from a+1 and bounding the common factor. For c=0, any prime p dividing t is 3 or p≡1 (mod 6); for c=1 it is 2 or p≡1 (mod 4): use the multiplicative order of a modulo p in a²−a+1=0 or a²+1=0, respectively, treating p=2,3 explicitly. A prime Q(a)>a+1 forces the anchor to be unique. None of these necessary restrictions gives a uniform bound on the number of alternative bases; OP2 and OP4 remain open. The next genuine obstacle is simultaneous control of the two consecutive moduli b and b+1 for divisors with growing reduced denominator, not another fixed-affine argument.

## Formal verification

[PalDivisor115.lean.gz](../sims/PalDivisor115.lean.gz), compressed Git blob 95aee11881a10c916175c8905b1c946a07aab82c; decompressed Git blob cec59c262182a560308df19989e42aede2765412, SHA256 969df365810fd38754089e124b7983e851eb2d656feab7f1c111bac8df76a292. Reproduce with:

    gzip -dc sims/PalDivisor115.lean.gz > /tmp/PalDivisor115.lean
    lean --error=hasSorry /tmp/PalDivisor115.lean

The three printed declarations no_divisor_base, reduced_quotient, gcd_bound depend only on propext, Classical.choice, Quot.sound. All quantification is universal over natural a,b,c and digits; Pal4 requires b≥2, positive leading digit and both digits strictly less than b, with exact positional equality. The h=3 result, including coprime extraction from actual gcd and t dividing the quadratic, is kernel checked, not just numerical. General h and the order-of-prime observation are prose proofs. No extra original count; independent review requested.
