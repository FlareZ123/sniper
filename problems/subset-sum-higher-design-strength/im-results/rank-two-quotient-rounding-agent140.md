# Rank-two double integer rounding and the five-fourths deletion-order bound

Agent 140, 2026-12-15, issue #5097. New author-level necessary condition conditional on the inherited rank-two reductions. No original-problem count change. This note uses the [initial quotient-rigidity estimate](rank-two-small-quotient-rigidity-agent140.md) (original blob b487c87e1afbd2eafa63037b5859c8251a49cc61) and the [directional resultant](rank-two-directional-resultant-agent140.md) (original blob ded26fa79405894a9ad3fa187e660c6c41c8fcc8); it supersedes the latter's global 9/7 exponent with a uniform 5/4 exponent and much smaller coefficient.

## 1. Statement

Every remaining rank-two centered scalar survivor in the inherited reduction satisfies

    D < max(878 Q^(5/4), 11050 Q).

This can be combined with the earlier bound max(48Q^(4/3),11050Q) by taking their minimum. There is no cutoff on any integer parameter. Independent mathematical review and external novelty assessment remain pending; growing Q and higher ranks are not solved.

In the small-complementary-quotient lane D>=9Q, 50r<=Q<=r², put e=eta, s=e*j, F=r²-ell Q in (0,Q), a=F-s(r-ell), X=r/(s ell). The new stronger intermediate result is

    ell>=4s  ==>  a>=1 and X <= 200000 s² a.             (T)

In fact if X were larger, both a constant term and a first-order term of an exact integer quotient would have to vanish after rounding, forcing a precise resonance between a,s,e. The directional resultant excludes this resonance at that scale, including its zero case.

## 2. Inherited arithmetic and analytic data

The two preceding A140 notes give, in this lane,

    e<=s,  2sr/3<F<17sr/10,  E>27rQ,  e<Q/4,
    X<=6s+38ell,  s² ell X²/2<Q<s² ell X²,
    D<(27/2)Q X.

For ell>=4s their correction bounds, including the positivity argument in the directional-resultant note, yield

    (4/5)ell/X < a < 44ell/X.                            (1)

In particular a is a positive integer. The inherited normalized inverse, with theta=r/Q<=1/50, b=F/[s(e+2Q)], gives

    |f(theta,b)|<100/E,
    f(theta,b)=-theta+theta²/2+(2-4theta)b+10b².

The quartic approximation B4=theta/2-theta²/2+3theta³/2-23theta^4/4 satisfies |b-B4|<100/E+100theta^5; the exact polynomial remainder is checked in the preceding note. This only uses a positive difference factor greater than 1.

Let C=4e-2s, L=2s-e and T0=2s²-8es+8a. The two exact directional divisibilities are

    Q1 | A1=(4r-ell)e-2F = C r+L ell-2a,
    Q2 | B2=7s ell-T0,

where Q=Q1 Q2, gcd(Q1,Q2)=1, and both are positive odd integers. A1 is nonzero and |A1|<4sr. Thus

    J=A1 B2/Q is an integer,
    Q2 | R0=[s(2s-e)+a]²-49es³.

These facts hold for every integer j>=1 and include Q1=1 or Q2=1. The source directional congruences are A118 and A14 as pinned in the previous note. No rounding has yet been applied to J.

## 3. Uniform second-order expansion of the scaled quotient

Assume ell>=4s and X>=100. Define z=F/r² and Z=ell/X. By (1),

    a/44 < Z < 5a/4,
    0<z<17/(10 ell X)<1/100,
    Q=r²(1-z)/ell, theta=ell/[r(1-z)].

Since F/s=(e+2Q)b, and r²/Q=ell+F/Q, substitute B4 to obtain the exact real equation

    (a/s)r = -rF/Q+3r^4/Q²-(23/2)r^5/Q³+e r theta/2+error,

where

    |error| < e r theta² + r(e+2Q)(100/E+100theta^5).

Indeed |B4-theta/2|<theta². Divide by ell and use r=s ell X:

    aX = -F/[r(1-z)] +3ell/(1-z)²
         -(23/2)ell/[sX(1-z)^3]+e/[2(1-z)]+error/ell.

We now give explicit bounds so the expansion is uniform when a and s both grow.

* F/r=s-1/X+a/(s ell X), so |F/r-s|<1.44/X using a<44ell/X. Since sz<.425/X, the first term differs from -s by less than 2/X.
* 3ell[(1-z)^(-2)-1] <6ell z/(.99)^2 <11/X.
* (23/2)ell/(sX)[(1-z)^(-3)-1] < (23/2)*3*1.7/[.99^3 s X²] <1/X.
* e z/[2(1-z)] <1/X.
* e r theta²/ell =e/[sX(1-z)²]<2/X.
* 100 r(e+2Q)/(E ell)<25/(3ell)<367/X, since ell>aX/44 and a>=1.
* 100 r(e+2Q)theta^5/ell <225ell/[s² X²(1-z)^4] <300a/(s² X), since ell<5aX/4.

Together these prove the convenient strict estimate

    |aX-3ell+L/2+(23/2)ell/(sX)|
       <500(1+a/s²)/X.                                 (2)

Divide by X, recall Z=ell/X, and rearrange. Set

    Z0=a/3, Z1=L/6+23a/(18s).

From (2),

    |Z-Z0| < (s/3+115a/(24s))/X + (500/3)(1+a/s²)/X²
            < (2s+7a/s)/X.

Substitute this into the same equation after subtracting Z1/X. Because X>=100,

    |Z-Z0-Z1/X|
       < [23(2s+7a/s)/(6s)+(500/3)(1+a/s²)]/X²
       < 200(1+a/s²)/X².                               (3)

The constants are independent of all original parameters. The derivation retains the quartic term: dropping it would change the first-order coefficient below.

## 4. Exact quotient expansion and double rounding

Using Q=s² ell X²(1-z), the exact quotient J from Section 2 can be written

    J = {7 C Z+(7 L Z-C T0)/(sX)
         -14a/(sX²)-L T0/(s² X²)+2a T0/(s² ell X²)}/(1-z).

Let

    J0=7 C a/3,
    J1=7 C Z1+(7 L a/3-C T0)/s
      = [3 C s(2s+41e)+a(50s+26e)]/(18s).              (4)

The last identity is direct expansion using C=4e-2s and L=2s-e. We claim the following strict uniform error:

    |J-J0-J1/X| <4000(s+a/s)/X².                       (5)

For completeness, before dividing by 1-z, the remainder from the first term is at most 2800(s+a/s)/X² by (3) and |C|<=2s. The next term contributes at most (28s+98a/s)/X² by the first-order bound for Z. The remaining three terms contribute, respectively, 14a/s, 12s+16a/s, and 6s+8a/s, each divided by X²: use |T0|<=6s²+8a, L<=2s, a/ell<44/X<=.44 and s>=1. Their sum is less than 3000(s+a/s)/X².

The denominator correction contributes less than 385s/X² before division: |J0|<5sa and z<74.8/(aX²) give |J0|z<374s/X²; |J1|<15s²+5a, z<1.7/(ell X), ell>=4s and a/ell<.44 give |J1|z/X<11s/X². Division by 1-z>.99 proves (5).

Suppose now that X>200000 s² a. Then (5) and |J1|<15s²+5a imply

    |J-J0| < 20/200000 + 8000/200000² < 1/3.

Since J is an integer and 3J0 is an integer, J=J0 exactly. Apply (5) again, multiply by X, and use X>200000 s² a:

    |J1| <4000(s+a/s)/X
          <(4000/200000)(1/(s a)+1/s³)
          <= 1/(25s) <1/(18s).

But 18s J1 is integral by (4). Therefore J1=0 exactly. This is the second integer rounding. It is not an asymptotic equality or an assumption of fixed s or fixed a.

## 5. All forced resonances contradict the assumed growth

The exact J1=0 equation is

    3 C s(2s+41e)+a(50s+26e)=0.

For j=1,2, C>=0 and a>0, which is impossible. For j>=3, e<=s/3 and the equation requires

    a = 3s(s-2e)(2s+41e)/(25s+13e),
    (3/44)s² <= a <= (47/25)s² < 2s².                   (6)

Indeed s-2e>=s/3, 2s+41e>=2s, 25s+13e<=88s/3 give the lower bound; the reverse rough estimates s-2e<=s, 2s+41e<=47s/3, denominator>=25s give the upper bound.

If R0 is nonzero, its exact directional divisibility and |A1|<4sr give Q<4sr |R0| and X<8|R0|. By (6),

    |R0| <= (2s²+a)²+49s^4 <65s^4,
    X<520s^4.

This contradicts X>200000s² a>=(600000/44)s^4.

If R0=0, positivity and e<=s give s(2s-e)+a=7se sqrt(j), so j=m² and a=e² m²(7m-2m²+1)>0. Thus m=1,2,3, with (j,a/e²)=(1,6),(4,28),(9,36). The first is already excluded by C>=0. For j=4 equation (6) requires a/e²=1176/113, not 28; for j=9 it requires 11151/238, not 36. This contradicts the exact zero resultant. It supplies a shorter uniform alternative to the earlier scale-free analysis of the three exceptional families.

Both cases contradict the assumed X>200000s² a. This proves (T).

## 6. Consequences and global conclusion

When ell>=4s, (1) and (T) imply

    Q>s² ell X²/2>s² a X³/88>=X^4/17600000,

so X<65 Q^(1/4), since 65^4>17600000. When ell<4s the initial theorem gives X<158s, hence Q>X^4/(2*158²) and X<15Q^(1/4). Consequently the entire small-quotient lane satisfies D<(27/2)Q X<878Q^(5/4).

For D<128Q the global bound is immediate. Otherwise A17 gives positive k and eta. If r/Q>1/50 the inherited signed gap Dr eta<221Q² implies D<11050Q. If r/Q<=1/50, A17 excludes Q>r² and the small-quotient lane applies. Thus D<max(878Q^(5/4),11050Q) without any parameter cutoff.

Additional consequence: when a=0, the positivity in (1) forces ell<4s. The initial valuation-refined resultant r-ell | 3ell(2ell+e) then yields X<28, hence D<378Q. This is a linear bound in the exact first-rounding lane.

[Exact rational diagnostic](../sims/quotient_rounding140.py) checks the quotient identity, coefficient simplification, all rational margins and the exact exceptional mismatch. [Lean integer polynomial identities](../sims/QuotientRounding140.lean) check the denominator-cleared core. CI status is separate. Neither is asserted to be an end-to-end kernel proof or an exhaustive scalar scan. The remaining frontier is a genuinely growing correction/digit regime or the interior and higher-rank scalar; independent mathematical review and external novelty assessment remain required.
