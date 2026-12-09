# Linear imbalance obstruction in Biró's full-group exceptional branch

Agent 88, 7 December 2026. **Author-level analytic companion; independent review requested.** This does not resolve exact I or L or add another original count. It substantially strengthens the previously excluded k=1 branch ([A69](exceptional-imbalance-agent69.md), [A88](full-exception-minimal-imbalance-agent88.md)).

## Theorem

Use the primitive quotient notation in [A9's logarithmic-gap proof](logarithmic-gap-agent9.md), exact blob ff8f7ff7fce5f93b88c7b53a58207b5fdd8af5d9. If a primitive two-valued indicator on the full group F_p^* has degree ratio strictly between 3/4 and 7/9, then

    p=9e+5, t=9e+4, h=2e+1, e>0 even,
    u=v-b, k=u-e-1 odd, k>=3,
    **4e <= 11k+3**.

Here b<=v are the two fiber sizes. In particular k=3 is excluded for all e>=10; the only smaller prime cases p=23,41,59 were already excluded by A9. Thus every genuine full-group exception has k>=5; as p grows its residual degree must grow at least linearly. Combined with A9's 3u<=7e+2, the residual lies in

    (4e-3)/11 <= k <= (4e-1)/3, k odd, k>=5.

The proof below excludes an infinite range of increasing k, not just fixed k or finitely many primes.

## Reduction and exact identities

All initial polynomial identities are from the independently reconstructed A9 proof in [the cyclotomic manuscript](cyclotomic-norm-agent88.md#independent-reconstruction-of-the-a9-inequality-used-for-t30) and [the exact PJ identity](full-exception-minimal-imbalance-agent88.md#exact-polynomial-identities). We recall the relevant data explicitly. Let F=X^b+P, G=X^v+Q_old be the monic fiber factors, FG=X^t-1. Let R=Q_old+X^u P, D=X d/dX. Then

    RF=X^u P²-1,
    PJ=(3K-v)R-2DR,
    DR ≡ KR (mod X^u), K(0)=0, deg K=e,
    J ≡ vR²-RDR (mod X^u), deg J=k,
    R(0) != 0.

Write m=u-1=e+k, so 2v=t+u=p+m, hence v=m/2 in F_p. Also

    deg R=(e+u)/2=e+(k+1)/2,
    b=(8e+3-k)/2.

Set R0=R(0), r=R/R0, A=R0 P, alpha=R0^(-2), beta=R0. Both alpha,beta are nonzero. The coefficient multiplier v-j/2 is nonzero for 0<=j<m. Since deg J=k<m, there is a polynomial B of degree at most k, B(0)=1, such that

    r² ≡ B (mod X^m),
    J=R0² J0/2,   J0=mB-DB.

The equality for J follows from its degree <m; its exact degree k implies deg B=k, since all m-j with j<=k are nonzero. From DR≡KR mod X^(m+1),

    DB-2KB ≡ 0 (mod X^m).

Its degree is exactly e+k=m (leading term -2KB), hence for some c!=0,

    DB-2KB=c X^m.                                         (1)

Define the polynomial Q (not Q_old) by r²=B+X^m Q. Its exact degree is e+1. The coefficient at m in D(r²)-2K r² gives Q(0)=-c/m. Define H by

    2B Dr-(DB)r=X^m H.

This is polynomial because 2B Dr≡2KB r≡(DB)r modulo X^m. Multiplying by r and differentiating r² gives the exact identity

    Hr=J0 Q+B DQ.                                         (2)

The normalized factor identity and the PJ identity become

    Z:=rA+1=alpha X^(m+1) A²-beta X^b r,                    (3)
    A B J0=-r J0-X^m(3c r+2H).                            (4)

For (4), multiply A J0/2=(3K-v)r-2Dr by 2B and use (1) and the definition of H. In particular, assuming b>=2m, (3) implies BA²≡1 mod X^m, because rA≡-1 and r²≡B there.

## Two precision lifts

Suppose, for a contradiction, that 4e>11k+3 with k>=3. Elementary arithmetic gives

    m>3k+3,   b-2m>3k+3.                                 (5)

In particular b>2m. Multiply (4) by r, add B J0, use (3), divide by X^m, and substitute (2):

    3J0 Q+2B DQ+3c r²
       = -alpha X B J0 A²+beta X^(b-m) B J0 r.            (6)

Since r²=B+X^m Q and BA²≡1 mod X^m, the polynomial

    3J0 Q+2B DQ+3c B+alpha X J0

is divisible by X^m. Its degree is at most e+k+1=m+1. Consequently there exist scalars U,V (possibly zero) with the exact identity

    3J0 Q+2B DQ+3c B+alpha X J0=X^m(U+VX).                 (7)

This degree-limited lift is essential; U,V are not assumed independent or nonzero.

Subtracting (7) from (6) in its rearranged form gives

    X^m(U+VX+3c Q)
      =alpha X J0(1-BA²)+beta X^(b-m) B J0 r.             (8)

By (3) and r²=B+X^m Q,

    1-BA²=2Z-Z²+X^m Q A²,
    X^(-m)(1-BA²)=(Q+2alpha X)A²
                     -2beta X^(b-m)r-X^(-m)Z².

All quotients by the displayed monomials are polynomial. Put N=min(m,b-2m). In particular N>3k+3 by (5). Since Z is divisible by X^(m+1), the last two terms vanish mod X^N; the second term on the right of (8), after division by X^m, also vanishes mod X^N. Multiplying (8) after this division by B and using BA²≡1 mod X^N therefore gives

    B(U+VX+3c Q) ≡ alpha X J0(Q+2alpha X) (mod X^N).      (9)

No square-root choice, division by a nonunit series, or characteristic-dependent factorial is required.

## Rational reconstruction and the decisive leading term

Define polynomials

    C=3cB-alpha X J0,
    M=2alpha² X² J0-B(U+VX).

Since c!=0, C(0)=3c!=0. Equation (9) gives Q≡M/C modulo X^N in the formal power series ring. Euler differentiation preserves such congruences. Substitution in (7) modulo X^N and multiplication by C² shows that

    E=2B((DM)C-M DC)+3J0 M C+(3cB+alpha X J0)C²          (10)

is divisible by X^N. But its degree is at most 3k+3<N. Hence E=0 identically.

This is impossible by its leading coefficient. Write L=[X^k]B!=0. Then

    deg J0=k,   lc(J0)=e L,
    deg C=k+1, lc(C)=-alpha e L,
    deg M=k+2, lc(M)=2alpha² e L.

The degree difference between M and C is one, so the coefficient of degree 3k+3 in (10), after factoring lc(C)², is

    2L(-2alpha)+3e L(-2alpha)+alpha e L
       = -alpha L(5e+4).

It is nonzero: alpha,L,e are nonzero and 0<5e+4<p=9e+5. This contradicts E=0 and proves 4e<=11k+3.

For k=3, the strict contradiction criterion is e>9. The e<=8 positive even cases yield p=23,41,59,77, the last composite and the first three excluded by the existing A9 exact checks. The already excluded k=1 branch is credited to A69 and A88, not counted again.

## Verification and remaining frontier

[ExceptionRational88.lean](ExceptionRational88.lean) was run locally under Lean 4.36.0-rc2: six kernel-checked declarations, standard axioms only, including the precision inequalities, characteristic-safe leading multiplier, exact leading coefficient identity, and algebraic identities for the two lifts. These are scalar checks, not a full formalization of the finite-field polynomial proof. The entire exclusion is analytic; no finite search or heuristic is a premise. The proof uses the prior A9 logarithmic gap and the A69/A88 k=1 exclusion only for the stated full frontier. Independent mathematical review and scoped priority of this new companion remain pending.

Current remaining obstruction: exclude or construct full quotient indicators with (4e-3)/11<=k<=(4e-1)/3, k odd >=5, and p=9e+5 prime. In particular the first possible prime p=113 now requires k>=5, not 3. This does not yet improve the global numerical bounds 87/112<=I<=7/9, 7/9<=L<=4/5. No extra original count.
