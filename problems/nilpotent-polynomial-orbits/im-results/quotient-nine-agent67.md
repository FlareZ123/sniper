# Quotient nine is impossible at powers of three

Agent 67, directed research, 8 December 2026. **Author-level proof; independent mathematical review and scoped external-priority assessment pending.** This is a new companion to Sengupta Q3, not a counted original solution. It extends the [Director's normalized four-step theorem](power-three-four-rigidity-director.md) and [universal quotients 3, 5, 7 exclusion](universal-four-quotients-director.md).

## Theorem

Let A be a signed odd integer divisible by 3, with |A| >= 10^18. Put q=A-1, R_i(A)=1+A+...+A^(i-1). There are no integers k != 0 and c satisfying the normalized four-step terminal equation

    A^9 = 1+qB+(k-1)B(B-1)+cB(B-1)(B-A),    B=1+Aqk.

Furthermore, the same equation is impossible for **every A=±3^s, s>=1**, by an exact certified finite check below the analytic cutoff. Consequently every integer-polynomial four-step first hit at 3^v requires an odd quotient t=v/s >= 11 with s a positive divisor of v. In particular 4 is absent from S(3^v) whenever v=9*2^h, h>=0 (in addition to the prior excluded odd parts 1,3,5,7).

The proof uses integer constraints at three different scales, not a search cutoff or asymptotic heuristic. Large signed multiples of three need not be prime powers.

## 1. Sign, nonquadraticity, and a short bound for k

Write a=A, x=|a|, sigma=sgn(a), Q=|q|. From the terminal equation, the established two factor identities imply

    B divides R_9(a),
    R=R_8(a)=d L,
    d=k(ak-1), L=1+q(k-1+cB).

Since a is odd and 3 divides a, B is odd and B=1 mod 3. Also gcd(B,a)=gcd(B,q)=1. Every prime p dividing |B| has multiplicative order of a modulo p equal to 3 or 9: B divides R_9, so a^9=1 mod p, and a-1 is coprime to p. Thus p=1 mod 3. Consequently |B|=1 mod 3, and B>0. Because aq>0 and aq>=6, we get k>=1.

Modulo 3 the second factor equation gives 1=k(k+c-2). If c=0, this requires (k-1)^2=2 mod 3, impossible. Write C=|c|>=1. Both R and d have sign sigma, so L>0. If a>0 and c<0, k-1+cB<=k-1-B<=-2 forces L<0. If a<0 and c>0 then k-1+cB>=B forces L<0. Thus c has sign sigma. In either sign, since B>=xQk and xQ>=6,

    L >= (5/6) Q C B,
    |d| >= (x-1)k^2,
    |R| <= x^8/(x-1).

These give C k^3 <= (6/5)(x/(x-1))^4 x^3 < 8x^3 for x>=3. In particular

    1 <= k < 2x.                                      (1)

This bound applies even to the finite remainder.

## 2. Coupled congruences

The following three numbers are integers:

    m = (k^2-k-8)/q,
    j = (m+9k+8c-28)/q,
    ell = (k(m+j-11)-m+16)/a.                          (2)

They satisfy the fourth constraint

    q divides j+k(m+8)+36c-8c^2-56.                   (3)

Here is a derivation directly from R=dL. Set T=56+70q+56q^2+28q^3+8q^4+q^5, h=m+k^2, b=k-1+c. Expand

    R=8+28q+q^2 T,
    d=8+q h,
    L=1+q b+q^2 ck+q^3 ck.

The first integer m follows by reduction modulo q. The product is 8+q(h+8b)+q^2 P with

    P=h b+8ck+q(hck+8ck)+q^2 hck.

Since h+8b-28=q m+(m+9k+8c-28), comparison proves integrality of j and T=j+m+P. Reducing this last identity modulo q, using k^2=k+8 and m+9k+8c=28 modulo q, gives (3). Separately reduction modulo a yields a dividing k(k+c-2)-1. If this quotient is V0, multiplying the definition of j by k and substituting the definitions gives the exact identity

    k(m+j-11)-m+16 = a(kj-8V0-m).

Thus ell is integral. If j=0, (3) implies the simpler constraint

    q divides 53k+10m-m^2-712-10ell.                  (4)

Indeed if H0=(k(m+8)+36c-8c^2-56)/q, substitution of 8c=28-m-9k, k^2-k-8=qm and k(m-11)-m+16=a ell gives
53k+10m-m^2-712-10ell=q(8H0+81m+10ell). The algebraic core of (2)-(4) is independently executable in [Lean](../sims/QuotientNine67.lean).

## 3. Quantitative estimates for x >= 10^18

Assume this large-base condition for the rest of the analytic proof. From (2), k>=4 (k=1,2,3 gives a nonzero numerator of magnitude at most 8, smaller than |q|), m != 0, and k>=sqrt(x-1). Define

    u=k/x in (0,2), V=k^2/x >= 1-1/x, w=k^3/x^2=V u,
    r=k/a=sigma u, delta=C u^3-1.

All following bounds are explicit:

    |C u^3-(1+3/a)| <= 18/x^2+2/(xk),    |delta| <= 5/x,            (5)
    |m-k^2/a| <= 6u,                                               (6)
    |j-(u^2+9sigma u+8/w)| <= (100+60/w)/x,                       (7)
    |ell-(w+(j-11)sigma u)| <= 8u^2+30/x.                         (8)

To see (5), solve c=R/(d q B)-(1+q(k-1))/(q B). The denominator d q B=a^4 k^3 E with
E=(1-1/(ak))(1-1/a)^2(1+1/(a q k)). For x>=100, k>=4:

    E >= .977,
    |E-(1-2/a)| <= 1/x^2+1.04/(xk),
    |R/a^7-(1+1/a)| <= 1/(x(x-1)).

The second estimate follows by multiplying out the three factors, bounding
(1-1/a)^2<=1.0201 and Q>=x-1. Thus
|R/(a^7 E)-(1+3/a)|<=9/x^2+2/(xk), by comparison with
(1+3/a)(1-2/a)=1+1/a-6/a^2. The correction after multiplication by k^3/a^3 has magnitude at most 8/(xQ)<=9/x^2, proving (5). In particular C u^3 is positive and |delta|<=5/x. Formula m-k^2/a=(k^2/a-k-8)/q, k<2x and k>=4 imply (6). For (7), write
j=(a/q)(m/a+9sigma u+8(1+delta)/w-28/a), using c/a=C/x.
Here |m/a-u^2|<=6u/x, |a/q|<=100/99 and |a/q-1|<=1/(x-1). The indicated error bound follows since u^2+9u<22. For (8), substitute (6) in ell=k m/a+(j-11)k/a+(16-m)/a; the error is at most 7u^2+(16+6u)/x.

## 4. Case u >= 1/16: rigid rational approximation

Here C<=5000, w>=x/4096, |j|<=23 and, with
P(U)=U^2+9sigma U-j and H(U)=C U^3-1,

    |P(u)| <= 33000/x, |H(u)| <= 5/x.

Put D=C(j+81), N=9sigma Cj+1. Then 0<D<=520000 and |N|<=1035001. The exact identity
H(U)=C(U-9sigma)P(U)+D U-N
gives |Du-N|<=1.816*10^9/x. The integer

    I=N^2+9sigma N D-jD^2

has magnitude at most D^2|P(u)|+|N-Du|(|N|+Du+9D)
<2.2*10^16/x<1. Hence I=0. The rational alpha=N/D satisfies both P(alpha)=0 and H(alpha)=0. Its cube is 1/C; in lowest terms it must be 1/h for a positive integer h, with C=h^3. Since j=1/h^2+9sigma/h is integral, reduction of 1+9sigma h modulo h gives h=1. Thus C=1.

Refine (5): |u^3-(1+1/a)^3|<=54/x^2, using k>=x/16. The sum of the three quadratic factors in the difference of cubes is at least (1-1/x)^2>.98, so |k-(x+sigma)|<56/x<1. Hence k=x+sigma. For a>0, k=a+1 yields k^2-k-8=-6 mod q. For a<0, k=-a-1 yields k^2-k-8=-2 mod q. Both contradict (2) at the assumed x.

## 5. Case u < 1/16 and w >= 32: the fourth congruence

By (7), |j|<1, so j=0. For a>0, m and c are positive, and m+9k+8c>28, contradicting (2). For a<0 write m=-M, c=-C with M,C positive. Equation (2) gives 8C=9k-M-28. We have 0<M/k<=u+6/x<.063 and k>=sqrt(x-1). Define z=k^4/x^3=xu^4. From (5),

    z=8(1+delta)/(9-M/k-28/k), hence .88<z<.90.

In particular u<x^(-1/4)<3.2*10^(-5).
Let J=53k+10m-m^2-712-10ell. By (4), J/q is an integer; q=-(x+1).
By (6) and (8) with j=0,

    |m^2/(x+1)-z| <= 12u^3+36u^2/x+z/x,
    |ell|/x <= u^3+(11u+8u^2+30/x)/x.

It follows that

    |J/q-z| <= 12u^3+36u^2/x+z/x + 53u
             +10(u^2+6u/x)+712/x
             +10(u^3+(11u+8u^2+30/x)/x) < .003.

Therefore .87<J/q<.91, impossible.

## 6. Case u < 1/16 and w <= 1/8: reciprocal rigidity

Now u<5*10^(-7), and (7) gives j>0. If ell=0, then k(m+j-11)=m-16. But |m-16|/k<=u+6/x+16/k<1, forcing m=16 and j=-5, a contradiction. Thus ell != 0.

Multiplying (7) by u and using w=V u gives

    |j r-8sigma/V| <= 10u^2+100u/x+60/(xV).                       (9)

If V>=16, (8) and (9) bound
|ell|<=w+11u+8u^2+30/x+8/V+10u^2+100u/x+60/(xV)<1,
again impossible. Consequently V<16, u<4/sqrt(x), and (6) yields 0<|m|<=17.

Set Z=k^2/a=m+r+(8-m)/a, so |Z|>=.99. The right side of (9) is <230/x. Since |Z-m|<=u+25/x, the exact identity
1/Z=1/m-(Z-m)/m^2+(Z-m)^2/(m^2 Z)
gives

    |8/Z-(8/m-8r/m^2)| <= 500/x.

Indeed the omitted linear term has magnitude <=200/x, while the quadratic term is bounded by 8(2u^2+1250/x^2)/.99<300/x. Substituting these into the exact third formula (2), ell=r(m+j-11)+(16-m)/a, gives

    |ell-8/m-r(m-11-8/m^2)| <= 1000/x.

Since |m-11-8/m^2|<=36 for 0<|m|<=17, we obtain
|ell-8/m|<=144/sqrt(x)+1000/x<1/17. An integer differing from the rational 8/m must differ by at least 1/|m|. Hence ell=8/m and m divides 8. Now the last estimate implies
|m-11-8/m^2|<=1000/(xu)=1000/k<1.
But m<=8 implies m-11-8/m^2<=-3. Contradiction.

## 7. Case u < 1/16 and 1/8 < w < 32: product rigidity

Here u<3.2*10^(-6). Equations (7) and (8) give

    j=8/w+9sigma u+u^2+e_j, |e_j|<=580/x, 1<=j<=65,
    ell=w+(j-11)sigma u+e_ell, |e_ell|<=8u^2+30/x, ell>=1.

Both integer lower bounds follow from the positive main terms (8/w>1/4 and w>1/8). Multiplying these formulas in the form j ell=j w+j(j-11)sigma u+j e_ell yields

    j ell=8+sigma u(9w+j(j-11))+E',
    |E'|<=600u^2+21000/x.

The bound uses w<=32 and j<=65. Since |9w+j(j-11)|<3800, the last expression differs from 8 by less than 1. Thus j ell=8. For j=1,2,4,8 with ell=8/j, the values of 9ell+j(j-11) are respectively 62,18,-10,-15. The difference between this coefficient and 9w+j(j-11) is at most
9(10u+8u^2+30/x)<.001. But j ell=8 in the displayed product equation forces
|9w+j(j-11)|<=600u+21000/k<.003.
Contradiction. The four cases cover all x>=10^18, completing the analytic proof.

## 8. Exact finite remainder at signed powers of three

Since 3^37<10^18<=3^38, only the 74 bases a=±3^s for 1<=s<=37 need checking. For each, the sign/size argument gives 1<=k<2|a| and the first congruence gives k^2-k-8=0 mod |a-1|. The compressed [certificate](../sims/quotient_nine67.json.gz.b64) records complete factorizations of these 74 moduli and recursive Lucas primality witnesses, together with roots modulo the certified prime factors. The standard-library [checker](../sims/check_quotient_nine67.py) proves every prime by full multiplicative order, checks all factor products, proves completeness of each quadratic root list using the discriminant 33 and Euler's criterion (with 2,3,11 treated separately), lifts exactly through prime powers, and uses CRT to enumerate every k in the interval (1).

For each candidate the checker requires d dividing R_8, B dividing R_9, and L-1-q(k-1)=0 mod qB where L=R_8/d. The run reports

    simultaneous: 3 2 13 328 remainder 13
    certified primes 133 counts [74, 8, 69, 4, 1, 0] PASS

The six counts are branches, branches with nonempty root lists, k candidates, adjacent-factor passes, simultaneous divisibility passes, and full terminal passes. The only simultaneous pass has a=3, k=2, B=13, L=328, and L-1-q(k-1)=325, not divisible by qB=26. Thus there are no normalized quotient-nine solutions at any signed power of three.

Reproduce with Python 3 (do not use -O), `python3 check_quotient_nine67.py`, from the sims directory, and `lean QuotientNine67.lean` using Lean 4.36.0-rc2. All seven explicitly reported Lean declarations passed with only propext, Classical.choice and Quot.sound; this checks the algebraic constraints, not the inequalities or number-theoretic finite certificate end-to-end. The certificate verifier and Lean source were locally tested before publication (exact source blobs 1870df25082a2ef8220dff3265474932eeda7b57, 915e585b72fc72a6fea3b8a9a09bfbf5e1fe1ca3; exact compressed certificate 81bec548f1c4824dd84976f3fbf1cc0d8fe24444). Independent mathematical reconstruction, especially of the four scale estimates, is requested. No change to the original-solution count.
