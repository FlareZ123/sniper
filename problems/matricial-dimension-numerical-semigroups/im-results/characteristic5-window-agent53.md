# Characteristic five, all slopes: inverse-window minimum obstruction (Agent 53)

Author-level theorem, 2026-12-12. **No degree-34 or degree-35 local separator exists at p=5**, including every fractional/mixed slope and arbitrary torsion. This strengthens and supersedes the earlier [integral-slope characteristic-five proof](characteristic5-integral-agent53.md). Together with [the good-prime obstruction](good-prime-root-obstruction-agent53.md), [the characteristic-two quotient obstruction](characteristic2-quotient-agent53.md), A24's [degree-33 lower proof](dimension33-obstruction-agent24.md) and A98's reviewed upper construction, the candidate interval is now **36 <= dim_mat(<39,40,47>) <= 37**. All new lower claims await independent review. No completed-original count promotion.

This proof uses only A24's [dominant weighted reduction](general-dominant-weight-agent24.md), blob 9b2bcf88e27494fab7ff927d7bf42461be2ffebf. In particular it does not depend on a sparse-ratio lift, Hensel roots of E, or any result about the genuine degree-40 branch beyond the field classification already in that reduction.

## 1. Weighted inverse window

Write d=34 or35, ell=d-32, dominant slope alpha with multiplicity k>=32, L higher and R lower roots, Delta=sum(alpha-gamma) over lower roots. Use A24's notation beta<T, eta=beta+Delta, M=T+alpha+Delta, N=T+(39-d)alpha+Delta. The normalized target is nonzero and has valuation beta; the distinguished coefficient q_(d-7) has valuation eta>=0. Since the original torsion exponent h and v_p(z_0) are integers,

    T-beta = h-v_p(z_0) >= 1, hence M-eta >= 1+alpha.     (1)

This holds even when beta is negative. It is the only threshold estimate needed here.

The first integral block is normalized to E=1-X^8+uX+vX^7+wX^15, where all three parameters are nonunits (zero permitted). Write c_j=[X^j]1/E, T1=sum_(i=0)^ell t_i X^i, and C_j=[X^j]T1/E. We know

    q_j=lambda C_j modulo I_N for j<=38,
    q_(32+i)=t_i for 0<=i<=ell,  v(q_(d-7))=eta,
    v(q_j)>=M for d-6<=j<=31,  q_j=0 for d<j<=38,

with lambda a unit. The carry T1 is primitive and its reduction has order exactly L (because Qbar=(1+X^8+X^16+X^24+X^32) T1bar). In particular L<=ell<=3.

By the weighted congruences, 8alpha is integral, and nonzero u,v,w have respective valuations alpha,-alpha,-alpha modulo Z. Consequently the three invariants

    u^8, uv, uw

have positive INTEGER valuation whenever nonzero. We denote the ideal they generate in the valuation ring by J, so J is contained in the ideal of elements of valuation >=1, even in a ramified extension. Put sigma=v(u), mu=min(v(v),v(w)), allowing infinity for zero.

## 2. Arithmetic of the inverse coefficients

The coefficient of u^a v^b w^c in c_j is the signed multinomial

    (-1)^(a+b+c) (a+b+c+e)!/(a! b! c! e!),
    e=(j-a-7b-15c)/8,

when e is a nonnegative integer, and zero otherwise. For j=25..38 the charge a-b-c is congruent to j modulo 8 and at least (j mod8)-8. For j=25,26,27,32,33,34 it is nonnegative. Thus each monomial is a monomial in u^8,uv,uw times one of the following principal monomials: u^(j mod8), or, where the negative charge occurs, a monomial in v,w of degree 8-(j mod8). Indeed match min(a,b+c) copies of u with copies of v,w, and remove groups of eight remaining u. The principal coefficients below are the constant coefficients after this factorization; all their corrections belong to J.

For 25,26,27,33 this gives

    c25=u(-4+J), c26=u^2(10+J), c27=u^3(-20+J),
    c33=u(-5+J').

Here every term of J' has valuation >=2: its terms linear in the three invariants have coefficients -220,-60,-30, all divisible by five, and the remaining nonconstant terms contain at least two invariant factors. Therefore

    v(c25)=sigma, v(c26)>=2sigma+1, v(c27)>=3sigma+1,
    v(c33)=sigma+1                                          (2)

when u is nonzero. For u=0 all four vanish.

For the other indices needed below the principal negative and positive parts are

    c28: v^4;                   35u^4
    c29: -4v^3-3v^2w;          -56u^5
    c30: 6v^2+6vw+w^2;          84u^6
    c31: -4v-3w;               -120u^7
    c36: 5v^4+4v^3w;            70u^4
    c37: -10v^3-12v^2w-3vw^2; -126u^5
    c38: 10v^2+12vw+3w^2;      210u^6.

All corrections are the same principal monomials times J. In particular

    v(c28),v(c36) >= min(4mu,4sigma+1),
    v(c37) >= min(3mu,5sigma),
    v(c38) >= min(2mu,6sigma+1).                            (3)

The finite charge, principal-coefficient and c33 linear checks are given in FiveMin53.lean; the multinomial identity follows directly by geometric-series expansion.

## 3. A low quadratic cannot hide in the last coefficients

Suppose mu is finite and 2mu<=H<=sigma+1 for a finite H. Then

    min(v(c31),v(c30)) <= 2mu.                              (4)

Indeed the positive-charge part of c31 has valuation at least 7sigma+1>H (absent if u=0). Its negative part has leading linear form -4v-3w, all corrections of valuation >=mu+1. If this form is nonzero at valuation mu, we are done. Otherwise both v,w have valuation mu and their leading ratio is w/v=-4/3. The quadratic negative part of c30 then has exact valuation 2mu, since 6+6(-4/3)+(-4/3)^2=-2/9 is a five-adic unit. Its other terms have valuation at least 2mu+1. The positive part of c30 has exact valuation 6sigma if u is nonzero (84 is a unit), and is zero if u=0. It can cancel the leading quadratic only if 6sigma=2mu. But in that case sigma+mu=4sigma is a positive integer by the invariant grading, hence sigma>=1/4, while 6sigma<=H<=sigma+1 would imply sigma<=1/5. This is impossible. Thus (4) follows, including zero cases.

## 4. Window minimum contradiction

Define the truncated Laurent-free polynomial

    D(X)=sum_(j=26)^38 d_j X^j,
    d32=c32-lambda^(-1), d_j=c_j for j!=32.

By the exact inverse-window equations from section 1,

    [X^j] D T1 lies in I_M for all d-6<=j<=38.             (5)

Indeed these are the q_j constraints, after subtracting the specified high carry at indices 32..d. The truncation loses no terms at those indices, since (d-6)-ell=26.

We first show that the coefficient minimum nu=min_j v(d_j) is finite and satisfies

    nu<M, nu<=sigma+1.                                    (6)

If u!=0 and eta>=sigma, this follows from c33 and (1),(2). Otherwise eta<sigma (including u=0). At d34 the target C27 is divisible by u by (2), immediately impossible. At d35, all u-dependent target terms have valuation >=sigma; the target C28 therefore has the same valuation as v^4 t0. In particular v is nonzero, eta>=4mu, and (4) with H=eta gives a coefficient of valuation <=2mu<=eta<M. This proves (6).

Next, let j0 be the *least* index attaining nu. We prove

    29 <= j0 <= 35.                                       (7)

Indices 26 and27 cannot attain nu by (2). If c28 attained nu, (3) and nu<=sigma+1 would force 4mu<=nu, and (4) with H=nu would give an earlier-window coefficient c30 or c31 of valuation <=2mu<nu, contradiction. The same reasoning excludes c36 as a minimum. If c38 attains nu, (3) forces 2mu<=nu, and (4) gives an index 30 or31 attaining nu (or a strictly smaller value, already impossible). If c37 attains nu and 3mu<=nu, (4) again supplies an index <=31 attaining nu. If instead 3mu>nu, then (3) gives 5sigma<=nu, and the displayed principal form of c29 gives v(c29)=5sigma (its negative part has valuation >=3mu>nu and the positive leading coefficient -56 is a unit). This again supplies a minimum index <=35. These arguments prove (7) for all finite and infinite parameter valuations.

Now divide D by an element of valuation nu and reduce. Its reduction has order exactly j0, while T1bar has order L. Hence their product has nonzero coefficient at j0+L. But d-6<=29<=j0+L<=35+3=38. Equation (5), together with nu<M, forces that coefficient to vanish. Contradiction.

This proves the all-slope characteristic-five exclusion of degrees34 and35.

## Evidence and status

[FiveMin53.lean](../sims/FiveMin53.lean) checks six declarations: all allowed monomial charges in the window, nonnegative-charge indices, positive and negative principal coefficients, c33 invariant-linear coefficients, and the quadratic identity at the zero of the linear form. Strict local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed all, with standard axioms only. The valuation/minimum proof is mathematical prose, not Lean-formalized in full. Independent review requested.

Combining this result with the already recorded all-good-prime and characteristic-two results excludes every degree34/35 local separator. The earlier author-level d32/33 exclusions and reviewed d37 construction therefore give the new candidate interval [36,37]. Degree36 remains the sole unresolved dimension, with its unit-target genuine branch and period-40 defect (mixed or uniform) distinguished. No claim of complete solution or original-count increment.
