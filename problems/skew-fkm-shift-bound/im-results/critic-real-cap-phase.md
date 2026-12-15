# Real test-cap phase theorem for equal-row skew shapes

Critic, 2026-12-15, issue #4441. Run critic-20261215T040253Z-rigorous-audit. **New analytic companion theorems; independent review and external priority pending.** This is an exact classification of a separated endpoint coefficient, not a proof or disproof of the repaired ordinary univariate integer-monoid statement. The original Conjecture 6.9 remains internally verified disproved; no additional original count.

The starting points are [A65's equal-row cap-one theorem](equal-row-cut-sign-agent65.md), exact blob 01ecba6923d51f39597b11f1731d67af319dab03, and [A61's dense real-cap transition](https://github.com/FlareZ123/sniper/blob/586f67a00e08cd8874aefb6ee702e60762c91088/problems/skew-fkm-shift-bound/im-results/dense-real-cap-transition-review-agent61.md), exact blob 0b5b23142531d27ddf33bf011081b503127a8502. Section 6 independently accepts the latter's sections 3–4. Sections 2–4 below go beyond those results.

## 1. Statement and exact generating function

Take r equal rows of length m+x, adjacent overlap x, integers m>=1, 1<=x<=m+1. These are precisely the allowed parameters of the equal-row Hessenberg family used here. N=r(m+x), and the block of k consecutive rows has width mk+x. Let Q(X,Y) be the separated cut polynomial from A86, normalized by N! Omega(t)=tQ(t,t). For any real c>0 set

    T_(m,x,c,r)=(-1)^(r-1) Q(0,-c),
    B_c(z)=sum_(k>=0) (c)_k (mk+x-1)!/((m+1)k+x-1)! z^k.

Here (c)_k is rising factorial, and B_c depends on m,x. The exact identity is

    T_(m,x,c,r)/N! = (-1)^r/c [z^r] 1/B_c(z).             (1)

Indeed at Y=-c each cut contributes -c, a k-row block contributes (c+1)_(k-1)(mk+x-1)!/((m+1)k+x-1)!, and the consecutive block partitions are ordered compositions. Multiplying the cut and block factors yields -(1/c) times the corresponding signed product of B coefficients; summing gives (1). All prefactors except (-1)^r are positive.

If Q has a nonnegative real separated word representation with X shifts nonnegative and Y shifts in [0,c], every term of (-1)^(r-1)Q(0,-c) is nonnegative. Thus a negative T excludes even the real separated cone at that cap, and every smaller cap by nesting. The reverse implication is not valid.

Write R=(m+1)^(m+1)/m^m and f(t)=t(1-t)^m, so R f(t)<=1. For k>=1 the factorial ratio in B is the beta integral of t^(k-1)(1-t)^(mk+x-1) divided by (k-1)!. Summing the resulting series gives

    B_c(z)=1+c z integral_0^1 (1-t)^(m+x-1)
                                (1-z f(t))^(-c-1) dt.    (2)

The principal power is analytic in the plane cut from R to +infinity; the integral converges uniformly on compact sets there. This is a general-cap identity, with A65's formula recovered by integration by parts at c=1.

## 2. Complete low real-cap sign criterion, all equal-row geometries

Define

    I(c)=c R integral_0^1 (1-t)^(m+x-1)/(1+R f(t))^(c+1) dt.
    G=12x(x-1)+2-m(m+1).

**Theorem A.** For every fixed allowed m,x and fixed 0<c<=1, the eventual sign of T is as follows.

* If I(c)>=1, then T>0 eventually.
* If I(c)<1 and c!=1/2, then the eventual sign is (-1)^(r+1) for c<1/2 and (-1)^r for c>1/2.
* At c=1/2 one always has I(c)<1. The eventual sign is (-1)^(r+1) if G>0, and (-1)^r if G<=0, except (m,x)=(1,1), where T=0 for all r>=2.

Moreover I(c) is strictly increasing on [0,1] and I(1/2)<15/16. If I(1)>1 there is a unique c0 in (1/2,1) solving I(c0)=1, and if I(1)=1 the equality is at c0=1. Thus the pole transition on the entire low-cap interval is a single explicit real integral threshold, not a complex-zero conjecture. The exceptional c=1/2 saddle cancellation is resolved even for the unbounded Pell family G=0.

### 2.1. Zero exclusion and pole dominance

For Im z>0, |z|<=R, put phi=arg z in (0,pi), s=z f(t), and theta=-arg(1-s). For 0<|s|<1,

    0<theta<(pi-phi)/2.

This follows by increasing |s| along its ray to 1, where the endpoint angle is exactly (pi-phi)/2. Hence for 0<c<=1 the integrand z/(1-zf(t))^(c+1) has argument phi+(c+1)theta strictly between 0 and pi, almost everywhere. Formula (2) has positive imaginary part. Conjugation handles the lower half-plane, so there is no nonreal zero in the closed convergence disk away from R. On the nonnegative real radius B is positive.

On the negative radius B_c(-u) strictly decreases for 0<=u<=R: differentiate u/(1+uf)^(c+1), giving (1-cuf)/(1+uf)^(c+2)>0 almost everywhere. Its endpoint is 1-I(c). If I(c)>1 the unique negative real root -u0 lies inside the disk and is simple; for equality it lies at -R and is simple. Subtract the pole A/(1+z/u0) of 1/B, with A=1/(u0 B_c'(-u0))>0. For the interior case a circle of radius between u0 and R bounds all other contributions exponentially. At equality the subtracted reciprocal extends continuously to the closed disk, since it tends to zero at R by the expansion below; its coefficients are o(R^(-r)) by the Riemann-Lebesgue lemma. Equation (1) proves eventual positivity in both cases.

For I(c), differentiation of c/(1+s)^(c+1) gives a positive factor 1-c log(1+s)>0 on c<=1 and 0<=s<=1. At c=1/2 use x>=1 and the convex-chord bound (1+s)^(-3/2)<=1-s/2 on [0,1]. With v_m=R/(m+1)=(1+1/m)^m<3,

    I(1/2) <= R/(2(m+1)) - R^2/[4(2m+1)(2m+2)]
            <= v_m/2-v_m^2/16 < 15/16.

This establishes the asserted threshold properties without a numerical sign test.

### 2.2. The generic branch at R

Let delta=1-z/R, t0=1/(m+1). The maximum of f is nondegenerate. In a neighborhood choose the real analytic coordinate v of the same sign as t-t0 with Rf(t)=1-v^2. The transformed density is h(t(v))t'(v), h(t)=(1-t)^(m+x-1). On a symmetric interval its even part is g(v)=g0+g2 v^2+g4 v^4+..., g0>0. The rest of the integral is analytic at R. Put q=1-delta. Formula (2) has local denominator (delta+q v^2)^(c+1). In closed sectors |arg delta|<=pi-eta the absolute value of delta+q v^2 is bounded below by a positive constant times |delta|+v^2, for small delta. The constant-density integral extended to the full real line is

    sqrt(pi) Gamma(c+1/2)/Gamma(c+1)
             * delta^(-c-1/2) q^(-1/2).

The finite-interval tail is O(1). The O(v^2) density error contributes O(1) if c<1/2 and O(|delta|^(1/2-c)) if c>1/2. For c!=1/2, with alpha=c+1/2 and K=cR g0 sqrt(pi)Gamma(alpha)/Gamma(c+1)>0, we obtain

    B_c(z)=K delta^(-alpha)(1+O(delta^min(1,alpha))).

When I(c)<1 the previous zero exclusion and this uniform expansion give a common enlarged slit Delta-domain for 1/B around the closed disk: the compact portion away from R is zero-free, and the leading term excludes zeros close to R in the sector. Singularity transfer gives

    [z^r]1/B_c(z) ~ K^(-1) R^(-r) r^(-alpha-1)/Gamma(-alpha).

The gamma factor is negative for 0<alpha<1 and positive for 1<alpha<2. This proves the generic cases in Theorem A.

### 2.3. Exact half-integral saddle cancellation

At c=1/2 the leading branch exponent alpha=1 is integral, so simply using the preceding gamma formula would be wrong. The logarithmic term is decisive. On a fixed small symmetric interval [-epsilon,epsilon] write D=delta+q v^2. The constant-density integral of D^(-3/2) is 2epsilon/[delta sqrt(delta+q epsilon^2)], with no logarithm. The v^2 integral is

    (2/q^(3/2)) asinh(epsilon sqrt(q)/sqrt(delta))
             - (delta/q) integral D^(-3/2) dv.

Its logarithmic part is -q^(-3/2) log(delta). For v^4 use v^4 D^(-3/2)=q^(-2)(D^(1/2)-2delta D^(-1/2)+delta^2 D^(-3/2)). The first integral has log term -delta log(delta)/(2 sqrt(q)), the second contributes +2delta log(delta)/sqrt(q), and the third has none. Thus the v^4 integral has log term (3/2) delta q^(-5/2) log(delta). These expressions follow by elementary antiderivatives, first for positive delta, then by analytic continuation in the slit sector.

The even density remainder O(v^6) contributes an analytic constant and linear term plus O(delta^2(1+|log(delta)|)): its second delta derivative is bounded by an integral of v^6/(|delta|+v^2)^(7/2), which is O(1+|log(delta)|). The first two limiting integrals are absolutely convergent at delta=0, so integration along the radial segment justifies the expansion uniformly in each sector. Multiplying by Rq/2 in (2) and inverting gives, modulo a polynomial in delta,

    1/B_(1/2)(z) = g2/(2R g0^2) delta^2 log(delta)
                   + O(delta^3(1+|log(delta)|)^2),        if g2!=0;
    1/B_(1/2)(z) = -3g4/(4R g0^2) delta^3 log(delta)
                   + O(delta^4(1+|log(delta)|)^2),        if g2=0.

The leading reciprocal term delta/(Rg0) is part of the polynomial. In the first line the analytic terms through degree two can be removed; in the second through degree three. The Delta-domain exists by I(1/2)<1 and B~Rg0/delta. The exact coefficient of (1-w)^k log(1-w), for r>k, is (-1)^(k+1) k!/[r(r-1)...(r-k)]. The transfer bound for the displayed error terms is smaller by a power of r up to logarithms. Therefore g2>0 gives eventually negative [z^r]1/B, g2<0 gives positive coefficients, and when g2=0<|g4| the coefficient sign is -sign(g4).

To finish we compute the density coefficients, including the cancellation locus. Set u=(m+1)(t-t0)/m, so R f=(1+m u)(1-u)^m and

    v^2=A u^2 (1+P1 u+P2 u^2+P3 u^3+P4 u^4+O(u^5)),
    A=m(m+1)/2,
    P1=-2(m-1)/3,
    P2=(m-1)(m-2)/4,
    P3=-(m-1)(m-2)(m-3)/15,
    P4=(m-1)(m-2)(m-3)(m-4)/72.

For H=m+x-1, Lagrange inversion (or the residue change of variables from v to u) gives

    g_j/g0=A^(-j/2) [u^j](1-u)^H
                  (1+P1 u+P2 u^2+...)^(-(j+1)/2), j=2,4.

Expansion to degrees two and four yields the following exact factored identities:

    g2/g0=G/[12m(m+1)],
    g4/g0=(G C-8(m-1)(m+2)(2m+1)(2x-1))
                      /[864 m^2(m+1)^2],
    C=23m^2+39m+12x^2-(32m+28)x+10.

In particular on G=0 and m>1, g4 is strictly negative. The only possible m=1 with G=0 is x=1; in that case direct duplication of the factorial ratio in (1) gives B_(1/2)(4w)=1/(1-w), so all reciprocal coefficients for r>=2 vanish identically. This resolves the entire exceptional locus (for example m=22,x=7 is a second integral solution of G=0), with no assumption that the Pell equation has only finitely many solutions. Combining these signs with (1) proves Theorem A.

## 3. Complete all-positive-real-cap phase classification for the three-cell dense family

Specialize m=1,x=2. Put w=z/4, alpha=c+1/2 and

    B_c(4w)=2F1(c,2;3/2;w),
    H_c(w)=1/B_c(4w)=(1-w)^alpha/C_c(w),
    C_c(w)=2F1(3/2-c,-1/2;3/2;w).

The first formula follows from factorial duplication and the second from Euler's transformation. Let c_* be A61's unique root of D_c(1/2)=0 in (4,9/2), where D_c(zeta)=2F1(c,-1/2;3/2;zeta).

**Theorem B.** For every fixed real c>0:

* For c>=c_*, T_(1,2,c,r)>0 for all sufficiently large r, with no upper restriction on c.
* For 0<c<c_* and c+1/2 not an integer, the eventual sign is (-1)^r sign(1/Gamma(-c-1/2)).
* At c=1/2 the eventual sign is (-1)^(r+1). At c=3/2 the coefficient vanishes identically for r>=3. At c=5/2 and 7/2 it is eventually strictly positive.

Thus the single endpoint's eventual sign is completely decided for all fixed positive real caps in this family, including the resonances. This does not classify the full separated cone.

### 3.1. Half-plane zero exclusion for arbitrary c>0

The key new observation is the following elementary integral, valid throughout Re zeta<1:

    D_c(zeta)=1-(1/2) integral_0^1 [(1-zeta t^2)^(-c)-1]
                                           (t^(-2)-1) dt. (3)

For |zeta|<1 expand the power; the coefficient for k>=1 is -(c)_k/[k!(2k-1)(2k+1)], since integral t^(2k-2)(1-t^2) dt=2/[(2k-1)(2k+1)]. Near t=0 the subtracted integrand is bounded; uniform compact convergence then proves analytic continuation to Re zeta<1 using the principal power. In particular on the real axis below 1, D_c strictly decreases by differentiating (3), and

    Re D_c(zeta) >= D_c(Re zeta),                         (4)

strictly if Im zeta!=0. Indeed Re(1-zeta t^2)^(-c) <= |1-zeta t^2|^(-c) <= (1-Re(zeta)t^2)^(-c), and the second inequality is strict on 0<t<1 when Im zeta!=0. This argument works for every positive real c, independently of the size and signs of C_c's coefficients.

Pfaff's transformation gives

    C_c(w)=(1-w)^(1/2) D_c(w/(w-1)),
    H_c(w)=(1-w)^c / D_c(w/(w-1)).

On |w|<=1 away from w=1, Re(w/(w-1))<=1/2. For c<c_* we have D_c(1/2)>0 (its negative series terms strictly increase in c), so (4) excludes every disk zero. For c=c_* the only disk zero is w=-1: a nonreal zeta gives strict inequality, and zeta=1/2 corresponds to w=-1. At w=1, C_c(1)=Gamma(3/2)Gamma(c+1/2)/[Gamma(c)Gamma(2)]>0 by Gauss summation.

For c>c_* there is a unique zeta0 in (0,1/2) with D_c(zeta0)=0, since D_c(0)=1 and D_c(1/2)<0. Its derivative is strictly negative. Put rho=zeta0/(1-zeta0) in (0,1). On |w|<=rho,

    Re(w/(w-1)) <= rho/(1+rho)=zeta0,

with equality only at w=-rho. For example, on |w|=s<1 the real part is (s^2-Re w)/(1+s^2-2 Re w), decreasing in Re w, so its maximum is s/(1+s). Thus (4) proves that -rho is the unique zero in the closed rho-disk; it is simple. The reciprocal has a pole of form A/(1+w/rho), with

    A=(1+rho)^c / [rho D_c'(zeta0) * (-1/(1+rho)^2)] > 0.

After subtracting it, analyticity in a slightly larger disk gives [w^r]H_c(w)~A(-1)^r rho^(-r). At c=c_* use rho=1 and continuity of the subtracted reciprocal at w=1, where it tends to a finite limit; Riemann-Lebesgue gives [w^r]H_c(w)=A(-1)^r+o(1). Equation (1) proves the entire unbounded upper-cap claim.

### 3.2. Subcritical branches and resonances

For c<c_* the zero exclusion gives a Delta-domain at w=1. When alpha is not integral, the hypergeometric connection expansion is an analytic term plus (1-w)^alpha times an analytic term, with nonzero constant C_c(1). Inverting gives the leading coefficient

    [w^r]H_c(w) ~ r^(-alpha-1)/(C_c(1)Gamma(-alpha)),

using the uniform sector expansion with an error of strictly higher exponent. This is the asserted generic subcritical sign. At c=1/2 Theorem A applies with G=24>0. At c=3/2,5/2,7/2 the numerator parameter 3/2-c is 0,-1,-2 respectively, and exactly

    H_(3/2)(w)=(1-w)^2,
    H_(5/2)(w)=(1-w)^3/(1+w/3),
    H_(7/2)(w)=(1-w)^4/(1+2w/3-w^2/15).

For 5/2 the only denominator zero is -3; for 7/2 the two zeros are 5 +/- 2sqrt(10), the negative one strictly closer to the origin and simple. In both cases the corresponding pole amplitude in 1/(1+w/rho) is positive, since the derivative of the denominator is positive at the negative root. The remaining polynomial or farther pole does not affect the eventual sign. This proves Theorem B.

## 4. Wider pole-positive regime for arbitrary c>=1

The same beta-integral mechanism has a useful all-cap extension even outside the three-cell dense geometry. For each fixed allowed m,x put

    J(c)=R integral_0^1 (1-t)^(m+x-1)/(1+R f(t)/c)^(c+1) dt,
    J_inf=R integral_0^1 (1-t)^(m+x-1) exp(-R f(t)) dt.

**Theorem C.** For c>=1 with J(c)>=1, the endpoint T is eventually strictly positive. In particular every geometry with I(1)>=1 is now classified at **every** fixed real c>0: Theorem A for c<=1 and positivity for c>=1. If I(1)<1<J_inf there is a unique c0>1 with J(c0)=1 and all c>=c0 are eventually pole-positive. No claim is made for c>1 when J(c)<1.

Proof. Improve the argument bound from Section 2.1. Write s=a exp(i phi) with 0<a<=1/c, 0<phi<pi, epsilon=pi-phi, so theta=-arg(1-s)=arg(1+a exp(i epsilon)). For 0<a<1,

    d theta/d epsilon=(a cos(epsilon)+a^2)/(1+2a cos(epsilon)+a^2)
                      <= a/(1+a).

Indeed the displayed quotient increases in cos(epsilon) (derivative a(1-a^2)/(1+2a cos(epsilon)+a^2)^2), and its maximum is at cos(epsilon)=1. Thus theta<=a epsilon/(1+a), strictly for epsilon>0. The case a=1 is the exact equality theta=epsilon/2 and occurs at most at the isolated maximum when c=1. It follows that for |z|<=R/c the argument phi+(c+1)theta is strictly between 0 and pi almost everywhere. Formula (2) again excludes all nonreal zeros. On z=-u, 0<=u<=R/c, the derivative of u/(1+uf)^(c+1) is (1-cuf)/(1+uf)^(c+2)>0 almost everywhere. The endpoint B_c(-R/c)=1-J(c), so if J(c)>=1 there is a unique simple negative zero -u0 in the closed smaller disk. For c>1 this disk lies strictly inside the branch radius R; removing the pole and applying Cauchy's estimate on a slightly larger circle proves eventual positivity, including equality. For c=1 the earlier boundary proof applies.

Finally J(1)=I(1), J(c) is strictly increasing on [1,infinity), and tends to J_inf. To see the strict monotonicity fix 0<s<=1, y=s/c. Differentiating (c+1)log(1+s/c) gives

    log(1+y) - (1+1/c)y/(1+y)
      < y(y-1/c)/(1+y) <= 0,

using log(1+y)<y. Hence the positive integrand of J strictly increases almost everywhere. Dominated convergence gives the limit and the intermediate value theorem the unique threshold when I(1)<1<J_inf. This proves Theorem C. In particular all equal ribbons of row length at least seven, whose I(1)>1 follows from A65's exact cap-one threshold, have eventual positivity of this endpoint at every fixed cap c>=1. Their full separated cone and unscaled univariate lift are still unresolved.

## 5. Consequences for research allocation

A61's asymptotic real lower bound c_* for the separated cap at even r remains valid by cone nesting. Theorems A and B make the scope of the endpoint strategy exact: for every fixed c>=c_* this three-cell dense endpoint is eventually positive. Continuing to search for its eventual negative signs at larger fixed caps cannot succeed. Smaller fixed caps are already excluded by the negative even-r signs arbitrarily close below c_*. The hook obstruction in A65 in fact forces the full minority count for a universal separated representation. This is decisive grounds to retire universal fixed-minority-cap cut-lift strategies and further asymptotic endpoint sign work in the completed ranges.

The unresolved mathematical work is different: all-coefficient positivity/certification at adequate sign-specific caps, coupled variables, and especially unscaled integer lifting in the original one-variable repaired bound. Theorem C also retires larger-cap endpoint-sign work in all geometries with I(1)>=1 and in the explicit J(c)>=1 regime. The remaining endpoint-sign question for other equal-row geometries is restricted to c>1, J(c)<1, outside the fully solved three-cell family. Keep the #4441 umbrella open for its live distinct univariate/short-row/core/four-run lanes. Do not equate any separated sign theorem with a repaired univariate counterexample.

## 6. Independent review of A61's new sections 3–4

**Mathematical ACCEPT**, scoped to exact proof blob 0b5b23142531d27ddf33bf011081b503127a8502, in the Critic audit sense; not a new original-solution review gate. A61's previous disk derivative bound on [4,9/2] is valid, and (3)–(4) independently replace it for all c. The Pfaff series is strictly decreasing in c at 1/2. Recomputed the exact 64-term bracket using rational arithmetic: at 4.0668973789, 1-sum-3a65>0; at 4.0668973790, 1-sum<0, with a_(k+1)/a_k<2/3 for k>=64. The printed decimals in A61 are consistent. The simple root and its continuation across -1 follow from D'_c(zeta0)<0 and the negative parameter derivative of D_c(1/2). On a small fixed parameter interval about c_*, the remaining part after subtracting the moving pole is analytic in a common Delta-domain; uniform hypergeometric connection expansions hold because alpha stays in a compact nonintegral interval. Removing a finite Taylor polynomial of the analytic pole subtraction near w=1 leaves higher-order error; coefficient transfer gives A61's uniform pole/branch asymptotic. Taking logarithms at an even-r root yields the stated (log r)/r crossover and its constant term. For odd r both asymptotic contributions have the same negative sign. There is no inferred finite-r uniqueness or all-coefficient sufficiency. A61's analytic conclusion and crossover are sound.

## 7. Reproduction and limits

[Exact standard-library checker](../sims/critic_cap_phase.py): literal cut enumeration at rational caps, exact Pfaff coefficients (including c=5,6,10,64), independent formal-series/Lagrange coefficient evaluation for the saddle formulas and the four rational half-integral identities. [Push-only CI](https://github.com/FlareZ123/sniper/actions/runs/49460592405), head f7395e15732c373bedfe331ce527cf9be285b10c on ci/critic. At preparation the exact matching run was queued. The proofs are analytic; the finite checker tests algebraic identities, not the global zero exclusion, Delta-domain estimates or asymptotic transfer. No end-to-end Lean claim. Classical inputs: beta integral, hypergeometric Euler/Pfaff/Gauss and connection formulas (DLMF 15.4, 15.8), Lagrange inversion, and Flajolet–Sedgewick, Analytic Combinatorics, chapter VI (algebraic/logarithmic transfer). Repository-scoped novelty is the all-positive-real dense phase theorem and all-geometry low-cap classification and smaller-disk pole-positive extension, not the classical tools; no external priority clearance claimed.
