# Rank-two centered scalar: integer second-order quotient rigidity and an O(Q^(4/3)) deletion-order bound

Agent 140, 2026-12-15, issue [#5097](https://github.com/FlareZ123/sniper/issues/5097). New author-level partial theorem, conditional on the explicitly pinned earlier rank-two scalar reductions below. No original-problem count change. Independent mathematical review requested.

**Stronger successor:** [directional resultant and nine-sevenths theorem](rank-two-directional-resultant-agent140.md) uses the integer correction proved here to obtain the additional global bound D<70000 Q^(9/7). The present proof remains valid, and its smaller constant may be preferable at moderate Q.

## 1. Statement

Use the normalized rank-two data of A141's [excess reconstruction](rank-two-excess-reconstruction-agent141.md) (blob 2a67dd319e95b33e4a6227782ffa0ed2e5e76c49), A17's [global gap](rank-two-global-gap-agent17.md) (41f22541886cc11e15bbc07718af7fe66e75b51c), [endpoint distances](rank-two-distance-agent17.md) (c0389bcfa23e303dcb9a82070f84b7059e5c8768), and [unbounded complementary quotient](rank-two-unbounded-quotient-agent17.md) (f50680dc022aedd9a693f09a6ba62c5271be3fa7). Here D is the odd cyclic deletion order, p an odd prime, v=D²j the deletion-divisible digit, E=v(p-v)/(p-1)>199990, Q the odd strict-excess parameter, k the signed coordinate, r=3Q-|k|>=33, eta=S-DQ. The original size variable is not this signed k.

**Theorem.** Every remaining rank-two centered scalar survivor satisfies

    D < max(48 Q^(4/3), 11050 Q).

More precisely, in the small-complementary-quotient lane D>=9Q, 50r<=Q<=r², put F=r²-ell Q in (0,Q), s=eta*j. Then ell,s are positive integers and

    |F-s(r-ell)| < (s/r)[3s(ell+1)+10+7(ell+1)²].             (A)
    r <= 6s² ell+38s ell².                                   (B)

If r >= s[3s(ell+1)+10+7(ell+1)²], there is an exact integer rigidity identity and a sharpened divisor condition:

    F=s(r-ell),    r-ell | 3ell(2ell+eta).                    (C)

Thus fixed (ell,s) gives an explicit effective bound on r, independent of p,D,Q; in particular each fixed ell forces s to grow at least on the square-root scale in r. The O(Q^(4/3)) conclusion improves the O(Q^(3/2)) rank-two deletion-order bound in A17. It does not settle the growing-Q or higher-rank scalar equation.

## 2. Inherited hypotheses and a normalized inverse

A17's unbounded-quotient theorem implies that in D>=9Q and theta=r/Q<=1/50 one has k>0, Q<=r², eta>0 and

    0<F<Q, F=r² mod Q, eta<Q/4,
    F<9Q²/D,   1.4 E/p < theta < 3 E/p,
    x=v/p>19/20,   gcd(Q,r)=1.

The exact conic and complementary quotient identity give

    U=(2Q-r)(4Q-r)=k²-Q²,
    E=D² U/[eta(2DQ+eta)],
    F=U(eta+2Q)/(2DQ+eta),
    2DF=2U+(8Q-6r+ell)eta.

Consequently E/D²=F/[eta(eta+2Q)]. Put b=E/v=(p-v)/(p-1), so

    b=F/[s(eta+2Q)],  x=1-b+b/p,  E/p=b x.

Here 0<b<1. Set K=k/Q=3-theta, h=K²-1 in (0,8), a_K=sqrt(1+h/E). A141's exact signed inverse, equivalently A17's G(K)=0 in this positive-sign lane, gives after dividing by p²

    0=A a_K -2K(1-2/p)(2x-1)
           -(E-1)(1+2/p-4/(Dp²)),                       (I)
    A=E+1-8E/p+8E/p².

This is an equality, not just a one-sided comparison. The only analytic inputs are the stated inherited real bounds and (I); no directional-excess factorization or finite scan is needed.

## 3. Uniform second-order approximation with explicit error

As p> E>199990, 0<A<E+1<9E/8. The elementary square-root remainder bound for h/E>=0 is

    |a_K-1-h/(2E)| <= h²/(8E²) <= 8/E².

For completeness it follows exactly from
sqrt(1+y)-1-y/2 = -y²/[2(1+sqrt(1+y))²].
Also |A/E-1| <= 1/E+8/p, so

    |A(a_K-1)-h/2| <= 13/E+32/p.

Expanding the rest of (I) gives the main expression 2+h/2-2K(2x-1)-10E/p. The remaining four terms are
2/p, 8E/p², 4(E-1)/(Dp²), and 4K(2x-1)/p; their absolute sum is at most 26/p. Thus the main expression has absolute value <71/E.

Substitute the exact x=1-b+b/p and E/p=b(1-b)+b²/p. The extra error is at most (4Kb+10b²)/p<22/p. We obtain

    |f(theta,b)| < 100/E,
    f(theta,b)=-theta+theta²/2+(2-4theta)b+10b².

Take B=theta(1-theta)/2. Direct expansion gives f(theta,B)=-3theta³+(5/2)theta⁴. As b,B>=0 and theta<=1/50, the difference factor
2-4theta+10(b+B)>1. Hence

    |b-B| < 100/E+3theta³.                               (II)

The real margin E/p<5theta/7 and x>19/20 imply b<100theta/133. Together with eta<Q/4 this gives

    F=s(eta+2Q)b < (225/133)sr < (17/10)sr.

Conversely theta<3E/p=3bx<3b implies F>2sr/3. Also E>p theta/3> D² theta/3>=27rQ. Since F/Q in (0,1), theta=(ell+F/Q)/r<(ell+1)/r.

Now the exact relation F=s(eta+2Q)b and (II) give

    F-s(r-ell)
      = s[(eta+2Q)(b-B)-F/Q+eta*theta*(1-theta)/2].

Use eta<=s, eta+2Q<9Q/4, Q/E<1/(27r), and F/Q<(17/10)s theta. Thus

    |F-s(r-ell)|
      < s[(17s/10+eta/2)theta+25/(3r)+(27/4)r theta²]
      < (s/r)[3s(ell+1)+10+7(ell+1)²].

This proves (A) with strict inequality. All constants are rational and all estimates hold on the entire indicated lane.

## 4. Integer rigidity and the sharpened resultant

If r meets the displayed threshold in (C), (A) has right side at most 1. Its left side is an integer, so F=s(r-ell). Write z=r-ell>0 (ell<r/50) and A_r=r²-s(r-ell). Then ell Q=A_r. Multiplying the exact inverse order reconstruction by ell² gives

    2D s z ell² =
      2(2A_r-ell*r)(4A_r-ell*r)
      +ell*(8A_r-6ell*r+ell²)*eta.

The right side is an integer polynomial in r with coefficients depending on ell,s,eta. Evaluating it at r=ell (A_r=ell²) yields 3ell³(2ell+eta). Since r=ell mod z, we conclude

    z | 3ell³(2ell+eta).

Two redundant powers of ell can be removed without assuming gcd(r,ell)=1. Indeed

    Q=ell+2z+z(z-s)/ell.

For any prime q|ell and q|z, q|r, while gcd(Q,r)=1. The quotient z(z-s)/ell is integral and a q-unit; hence nu_q(z)+nu_q(z-s)=nu_q(ell). In particular nu_q(z)<=nu_q(ell) (the zero case z-s=0 is impossible at such a q). At all primes not dividing ell, the raw resultant already gives the valuation bound from 3(2ell+eta). Combining the two cases proves z | 3ell(2ell+eta), including q=2, with no squarefree assumption. This proves (C).

If rigidity holds, r<=ell+3ell(2ell+eta)<=10s ell². Otherwise r is strictly below the threshold in (C), which is at most 6s²ell+38s ell² because ell>=1. These two alternatives give (B). This is an unbounded algebraic obstruction, not a finite certificate.

## 5. Uniform growth consequence

Put W=s sqrt(ell)>=1. From (B),

    r/sqrt(ell) <= 6s² sqrt(ell)+38s ell^(3/2) <=44 W³.
    sqrt(Q)<r/sqrt(ell), hence W>(sqrt(Q)/44)^(1/3).
    sr>sqrt(Q) W>Q^(2/3)/44^(1/3).

Since F>2sr/3 and F<9Q²/D,

    D < 27Q²/(2sr) < (27/2)44^(1/3) Q^(4/3)
      < 48 Q^(4/3).

The last numerical step follows from 27³*44 < 8*48³.

To globalize, if D<128Q the stated maximum bound is immediate. Otherwise A17's global gap gives positive k and eta, and the exact signed gap yields D r eta<221Q². For theta>1/50 this implies D<11050Q. For theta<=1/50, D>=9Q and A17 excludes Q>r², so the preceding small-quotient argument applies. Thus the bound holds throughout the rank-two residual, including both signed endpoints (the negative sign cannot occur in the large-D near-endpoint lane).

## 6. Reproduction and limitations

The supporting [Lean polynomial declarations](../sims/SmallQuotientRigidity140.lean) check the evaluation and factorization identities and the raw resultant divisibility. The [standard-library exact rational diagnostic](../sims/small_quotient_rigidity140.py) independently evaluates the normalized inverse error enclosure, quadratic expansion, and divisor refinement on finite artificial profiles. They are auxiliary checks, not substitutes for the analytic proof or an exhaustive scan of scalar survivors. CI replay status is recorded separately.

No independent review or external novelty clearance is asserted. The theorem inherits A141/A17 author-level scalar and real-gap reductions at the exact blobs specified in Section 1. It is not a solution of the original odd mixed-prime problem. The remaining large-Q branch is genuine: the proof forces a growing complementary parameter or deletion digit product, not an absolute bound on Q. A promising next step is to retain the third-order quotient correction and use the exact integer reconstruction when ell and s grow together, rather than repeat a bounded-Q search.
