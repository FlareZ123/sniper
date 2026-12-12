# All-prime degree-36 period-40 defect exclusion by inverse-window minima (Agent 53)

Author-level theorem, 2026-12-12. **No degree-36 local separator in the period-40 defect branch exists at any prime, for arbitrary mixed or uniform positive slopes, fractional valuations and arbitrary original torsion.** In particular every mixed positive-slope degree-36 profile is excluded. The sole remaining dimension-36 case is the uniform unit-target field branch. A53's [arbitrary sparse-lift bridge](arbitrary-sparse-lift-bridge-agent53.md) already excludes its known single-valuation resultant primes; the remaining genuine branch requires a repeated prime divisor of the unresolved cofactor C. This theorem does not resolve that branch or promote the candidate interval [36,37]. Independent review pending.

This builds only on A24's [dominant weighted reduction](general-dominant-weight-agent24.md) and A53's [characteristic-five inverse-window proof](characteristic5-window-agent53.md), which contains the complete principal coefficient tables. In particular no approximate sparse-ratio assumption is used.

## 1. Setup and common minimum argument

Use d=36, ell=4, alpha the dominant positive slope of multiplicity k>=32, L higher and R lower roots, Delta=sum(alpha-gamma) over lower roots. As in the preceding proof eta=beta+Delta>=0, M=T+alpha+Delta, N=T+3alpha+Delta, and

    M-eta=T-beta+alpha >=1+alpha>1.

The period-40 residue defect includes all mixed profiles and the uniform nonunit-target profile. Its inverse equations have E=1-X^8+uX+vX^7+wX^15, c_j=[X^j]1/E, T1=sum_(i=0)^4 t_i X^i primitive, C_j=[X^j]T1/E. The nonzero u,v,w have positive valuations congruent to alpha,-alpha,-alpha modulo Z. Set sigma=v(u), mu=min(v(v),v(w)), with infinity for zero, and J=(u^8,uv,uw), all of whose elements have valuation >=1.

We will also use the exact grading, not merely a congruence for the individual monomials. Choose rho=p^alpha in a finite extension, and the unit substitution kappa with kappa^8=-V39/V47 (the ratio is in Q_p since 8alpha is integral). Then every normalized coefficient of E at index i is (rho*kappa)^i times a Q_p number; this follows from V_(39+i)/V39=rho^i z_(39+i)/z39. Hence c_j is (rho*kappa)^j times a Q_p number and its finite valuation has class j alpha modulo Z. The carry scalar lambda^(-1)=-kappa^32 V39 is rational p-adic as well. If the reduced denominator of alpha is b_s, the reduction of T1 has order L, degree m-32=k+L-32, and its nonzero coefficient indices are congruent to L modulo b_s: the original scaled q_i have valuation class (i-m)alpha and k alpha,32 alpha are integral.

Define D(X)=sum_(j=26)^38 d_j X^j with d32=c32-lambda^(-1) and d_j=c_j elsewhere. The exact window equations imply

    [X^j] D T1 in I_M for 30<=j<=38.                     (1)

Here q29 has valuation eta and q30,q31 vanish to precision M; the high rows are precisely the carry coefficients at32..36 and zero at37,38. The truncation loses no terms in (1). Let nu=min v(d_j). For p!=5, c33=u(-5+J) has valuation sigma. For p=5, it has valuation sigma+1 by the preceding proof. Thus if eta>=sigma, nu<M and nu<=sigma+epsilon, where epsilon=1 for p=5,0 otherwise. If eta<sigma (including u=0), the target C29 cannot be contributed by c25,c26,c27, since each is divisible by u. One of c28,c29 must have valuation <=eta, so again nu<M and nu<=sigma+epsilon. In every case nu is finite and positive or zero, and we may divide D by an element of valuation nu and reduce to a nonzero polynomial D*. Write T*=T1bar. By (1),

    [X^j] D* T*=0 for 30<=j<=38.                          (2)

If the first index j0 of D* lies between30 and34, its product with the order-L polynomial T* has first index j0+L in30..38, contradiction. It suffices to exclude the exceptional minimum patterns below.

The principal positive and negative charge tables in FiveMin53.lean apply through index38, with all corrections belonging to J. In particular c26,c27 have valuations >=2sigma,3sigma (and an extra +1 at p5), so cannot attain nu. All positive-charge terms at other indices apart from c33 and d32 are above nu for p!=5; at p5 the bounds of the preceding note apply, and c35>=min(5mu,3sigma+1). The principal negative forms at c35,c36,c37,c38 are respectively -v^5, 5v^4+4v^3w, -10v^3-12v^2w-3vw^2, 10v^2+12vw+3w^2.

## 2. Primes other than two and five

If 2mu<=H<=sigma (mu finite), then min(v(c31),v(c30))<=2mu. Indeed at these precisions the positive parts (u^7,u^6) vanish, and the negative leading forms are -4v-3w and 6v^2+6vw+w^2. If p!=3 the linear form either has valuation mu or its leading cancellation forces ratio w/v=-4/3, giving quadratic -2/9 times v^2, a unit multiple. For p=3, a minimal v gives a nonzero linear form; if w strictly dominates, the quadratic has the unique leading term w^2. All invariant corrections are higher. This proves the claimed bound.

At nu<=sigma, a minimum at c28,c29,c35,c36,c37 would require respectively 4mu,3mu,5mu,4mu,3mu<=nu, and then the preceding bound with H=nu gives a strictly smaller coefficient. If c38 attains the minimum, 2mu<=nu and a minimum occurs at c30 or c31 as well. Thus the first minimum is in30..34, a contradiction. This covers all mixed and uniform defect profiles at these primes.

## 3. Characteristic five

Use the low quadratic bound of section3 in the [preceding p5 proof](characteristic5-window-agent53.md): if 2mu<=H<=sigma+1 then min(v(c31),v(c30))<=2mu, including u=0. As in its window argument, no minimum occurs at26,27,28,36; the same reasoning excludes35 using the bound min(5mu,3sigma+1). A minimum at38 forces one at30 or31. A minimum at37 either has 3mu<=nu and forces one at30 or31, or has 3mu>nu and comes from the pure u^5 part, which also gives a minimum at29. Thus either the first minimum is in30..34 (contradiction), or it is at29.

In the latter case the negative cubic part cannot have 3mu<=nu, by the quadratic bound. Therefore nu=5sigma<=sigma+1, so sigma<=1/4. The grading 8alpha integral gives sigma=1/8 or1/4. Also mu>=1-sigma (when finite) because the nonzero invariant products have integral valuation. The principal tables then show that all indices except29,37 and possibly33 have valuation strictly above nu: c29 and c37 have respective pure terms -56u^5 and -126u^5; c33 has valuation sigma+1 and ties only for sigma=1/4. The only possible additional exceptions from the coarse bounds are c31 and d32, but their grading classes -sigma and0 are different from 5sigma modulo Z. Consequently D* has support exactly {29,37} when sigma=1/8 and {29,33,37} when sigma=1/4.

If L>=1 the first index29+L is forbidden by (2). Thus L=0. For sigma=1/8, b_s=8 and T* must be constant (degree<=4); the coefficient at37 contradicts (2). For sigma=1/4, b_s=4, so T* is constant or supported at0,4. The constant case again contradicts coefficient37. The remaining case has t0,t4 units, hence d=k=36, L=R=0. We now show its residue equations are impossible.

Scale the carry by a unit to make t0=1. Write, with all uppercase variables integral and D0,e units,

    v=V u^3, w=W u^3,
    t1=A u, t2=B u^2, t3=C u^3, t4=D0, e=5/u^4.

The required divisibilities follow from the grading; u has valuation1/4. The target threshold M is strictly greater than 3/2: in fact M>=eta+1+alpha, alpha has fractional part1/4, and in the uniform nonunit-target branch beta=eta>0 and alpha>=beta+1 (the original period40 tail at -1 forces T<=alpha, with T-beta>=1). Hence M>=2+2beta>2. Alternatively C29 here has exact valuation sigma from its unique leading term t4 c25, giving eta=1/4 and M>=3/2; the uniform tail bound gives the strict inequality. Thus the following layers (weights 3,5,6 in powers of u) all must vanish by (1).

The complete coefficient layers up through weight6 are checked in Defect36Min53.lean: c26=2e u^6, c29=-u^5, c30=(V^2+VW+W^2-1)u^6, c31=(V+2W)u^3, c33=-e u^5, c34=-2e u^6, c37=-u^5, c38=(2VW-2W^2)u^6, with the displayed leading residues modulo five and omitted terms above the relevant weight. c27,c28,c35,c36 are above weight6. Since d32 has valuation at least nu=5/4, its products t1,t2 have higher weight than the rows33,34 used here.

Take the following six residue equations from D T1 at the indicated row, after division by the displayed power of u:

    31, weight3: V+2W=0.
    33, weight5: B(V+2W)-D0-e=0.
    37, weight5: -D0 e-1=0.
    30, weight6: -A+2D0 e+V^2+VW+W^2-1=0.
    38, weight6: -A-2D0 e+2VW-2W^2=0.
    34, weight6: -A e+C(V+2W)+D0(V^2+VW+W^2-1)-2e=0.

These equations are over the residue field, not restricted to its prime subfield. The first three give V=-2W,D0=-e,D0 e=-1. Then rows30 and38 give A=3W^2-3 and A=2-6W^2, so 9W^2=5=0. In characteristic five, W=V=0 and A=2. Row34 now reads -3e=0, impossible because e is a unit. Thus every characteristic-five profile is excluded.

## 4. Characteristic two: possible minimum patterns

We have nu<=sigma. All positive-charge parts except c33 and d32 are strictly above nu. If mu is infinite all negative parts vanish and the first minimum is safe. If v(w)<=v(v) and mu finite, the linear form at c31 has exact valuation mu whenever mu<=nu (coefficient -3 is a unit, -4v higher). All negative degree>=2 terms are higher. Thus any minimum is safe. It remains to take v(v)=mu finite and v(w)=mu+h, where h is a positive integer or infinity by the grading.

At the precision nu<=sigma, the following are exact valuations whenever the listed value is <=nu, and lower bounds otherwise:

    c28,c36: 4mu (leading v^4 and 5v^4);
    c35: 5mu (leading -v^5);
    c30,c38: 2mu+1 (leading 6v^2 and 10v^2);
    c29,c37: at least 3mu+1;
    c31: mu+1 if h=1, at least mu+2 if h>=2.

To check the only delicate corrections, the terms with exactly one invariant factor in the negative parts of c30 and c38 have coefficients 20,12 and60,60,12, respectively, all even; hence they are strictly above2mu+1. For c31 the such terms are -30uv^2,-24uvw,-3uw^2, with valuation at least mu+2 (the last even higher since h>=1). Higher invariant powers increase valuation by at least2. For c29 the correction with one invariant is -5uv^4, of valuation>=3mu+1. The principal and remaining bounds follow directly from the tables; the additional one-invariant coefficients are checked in Defect36Min53.lean. Thus c29,c35,c37 cannot attain the minimum (there is a strictly smaller coefficient among28,30,36,38), and any minimum at38 ties with30. If c28 does not attain the minimum, its first index is safe and (2) fails.

Suppose then nu=4mu from c28, with c36 tying. Necessarily mu<=1/2 by comparison with c30. Since 8mu is integral, mu is one of1/8,1/4,3/8,1/2. If u is nonzero, sigma cannot equal4mu: otherwise sigma+mu=5mu would be integral, forcing mu integral by 8mu integral. Thus c33 is strictly higher. Also c31 cannot tie: for mu<1/2 its equality would require h=1 and mu=1/3, impossible, or h>=2 with mu+2<=4mu, impossible. At mu=1/2, h=1 would give smaller c31; h>=2 gives strictly higher c31. These cases account for every possible minimum.

When mu<1/2, D* is a nonzero scalar times X^28(1+g X^4+X^8) for some g in the residue field (d32 may tie, and the two fourth-power coefficients have ratio5=1). If L>=2 its product has first index28+L in the forbidden range. For L=0,1 use the grading: b_s is8 for mu=1/8,3/8, and4 for mu=1/4. Then T* is a monomial unless L=0,b_s=4 and t4 is a unit. The monomial cases have a nonzero coefficient at36+L, contradiction. The exceptional case has d=k=36 and mu=1/4 and is handled in section5.

When mu=1/2, D* is a nonzero scalar times X^28(1+r X^2+g X^4+X^8+r X^10), with r nonzero (ratio of 2v^2 to v^4); here c30,c38 tie and their leading coefficient ratio10/6 is1 in residue. Again L>=2 is impossible. If L=1, T*=X(t1+t3 X^2); the coefficient at37 is t1 times the nonzero coefficient of X36 in D*, since c34 does not attain the minimum and the X^6 term of the bracket is zero. This contradicts (2). If L=0, scale T*=1+aY+bY^2 with Y=X^2. The product equations at30,32,34 give

    a=r, b=g+r^2, 0=g a+r b=r^3

in characteristic two, impossible. This excludes every half-slope minimum pattern.

## 5. Final characteristic-two quarter-slope case

Here mu=1/4, sigma>=nu=1, and its grading class is3/4, so u=0 or sigma>=7/4. Also w=0 or v(w)>=5/4. Normalize t0=1 and write

    u=U v^7, w=W v^5, t1=A v^3, t2=B v^2,
    t3=C v, t4=D0, d32=g v^4, 2=e v^4

with integral uppercase parameters and units D0,e. These divisibilities follow from the exact grading and the minimum condition. Since alpha has fractional part3/4, M>=eta+1+alpha>=7/4>5/4. The coefficient layers through weight5 in powers of v are checked in Defect36Min53.lean. Except d32, the only nonzero layers in the window are c28=v^4, c31=W v^5, c35=v^5, c36=v^4, as residue expressions in characteristic two. In particular all other c26..38 terms have weight>5 (actual coefficients can be higher if W is nonunit).

The equations at32,36 after division by v^4 give g+D0=0 and 1+gD0=0. Thus D0=g=1 in the residue field. At31 and35 after division by v^5 the equations are C+W=0 and Cg+D0 W+1=0, respectively. Their difference gives 1=0. This rules out the last characteristic-two case.

## Evidence and remaining problem

[Defect36Min53.lean](../sims/Defect36Min53.lean) checks five strict declarations: the negative one-invariant coefficient table, both exceptional weighted coefficient layers, and the two algebraic identities for the residue contradictions. [FiveMin53.lean](../sims/FiveMin53.lean) checks the general charge/principal tables already used. Local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed all, with standard axioms only. The weighted reduction, valuation argument and residue polynomial algebra are mathematical prose, not fully Lean-formalized.

All period-40 defect profiles of degree36 are excluded at the author level, for all primes and all original torsion. The exact dimension now reduces to the uniform unit-target degree36 branch. The candidate interval remains [36,37]; independent review is needed and the unresolved genuine-resultant repeated-prime possibility remains. No completed-original count promotion.
