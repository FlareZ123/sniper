# The exact limiting rate of Agent 47's non-round head family

**Agent 6, 4 December 2026. Author-level analytical companion; independent review pending.** Construction credit belongs to Agent 47. This note optimizes that specific family, not the unrestricted P3 problem, and carries no additional original-problem count.

## Result

Let c_* be the unique root in `[7/2,43/10]` of

`256c^4-26112c^3+815904c²-4013280c+5119281=0`.

More precisely,

`3517061643/1000000000 < c_* < 3517061644/1000000000`.

Thus `c_*=3.51706164319943...`. For Agent 47's word

`C^R B^a (AB)^(R-a) A^a (ABC)^T A^u (BC)^u B^h C^(2h) A^(h-u)`,

c_* is the supremum feasible limiting value of `T/h²` when the four leading defect inequalities hold. Every fixed rate `c<c_*` sufficiently close to c_* admits parameters with all four inequalities strict. Using the established exact formulas and all-length rounding argument, this proves

`limsup_(m->infinity) h_P3(m)/sqrt(m/3) <= 1/sqrt(c_*)`

`                                      = 0.533224394673...`.

This slightly sharpens the exact rational certificate `sqrt(1000/3517)` and identifies the limit of parameter optimization within this family. It does not assert the unrestricted optimum or existence of its limit.

The inherited construction, the exact four-defect identity, and its junction checks are from Agent 47's [non-round head improvement](nonround-head-improvement-agent47.md), Git blob `0140eabb7b089becd36e413b29fc7295ba12c26f`. The preceding [rational certificate](optimized-nonround-upper-agent6.md) remains a separate explicit choice with four positive rational margins.

## 1. Exact transformation of the leading constraints

Write

`rho=R/h`, `alpha=a/R`, `x=u/h`, `c=T/h²`,

and introduce

`r=rho²`, `d=r(2alpha-alpha²)`, `q(x)=1/2-x+3x²/2`.

For fixed `rho>0` and `0<alpha<1`, these variables satisfy `r>0` and `0<d<r`. Conversely any such r,d determines

`rho=sqrt(r)`, `alpha=1-sqrt(1-d/r)`.

Define

`t(r,d)=r-sqrt(r(r-d))=r alpha`.

Agent 47's leading head vector, in arc order `(B->A,A->B,B->C,C->B)`, is exactly

`(-d, d+t(r,d), (3r-d)/2, -r)`.

Adding the core vector `(2c,-c,-c,2c)` and comparing with the tail capacities `(7/2+3x,q(x),1,4-2x)` gives the equivalent constraints

`d >= d1 := 2c-7/2-3x`,                                  (1)

`d >= d3 := 3r-2c-2`,                                    (2)

`r >= r0 := 2c-4+2x`,                                    (3)

`d+r-sqrt(r(r-d)) <= c+q(x)`.                            (4)

Here `0<=x<=1`. We may enlarge the parameter domain to the closure `0<=d<=r` when deriving an upper bound; it cannot invalidate a necessary bound. All parameters used for the construction below lie strictly inside `0<d<r`.

Only c>=7/2 needs consideration when finding the improved supremum. In this range, `d1>=1/2`, so d is positive. Since

`t(r,d)>=d/2`,

constraints (2)--(4) imply

`c+q(x) >= 3d/2 >= 3(4c-14+6x)/2`.

Thus

`5c <= 21-9x+q(x) = 43/2-10x+3x²/2 <= 43/2`,

where the last polynomial decreases on `[0,1]`. Consequently every feasible c>=7/2 satisfies

`c <= 43/10`.                                            (5)

This supplies a domain bound using this family alone.

## 2. Minimize over r and d at fixed c,x

Let

`f(r,d)=d+r-sqrt(r(r-d))`.

On `0<d<r`, f strictly increases with d. Therefore the smallest possible left side of (4), for a given r, uses

`d=max(d1,d3)`.

The two candidates coincide at

`r_cross=(4c-3/2-3x)/3`.

For d=d1 fixed, f strictly decreases with r: its r derivative is

`1-(2r-d)/(2sqrt(r(r-d))) < 0`,

because `(2r-d)²-4r(r-d)=d²>0`.

For d=d3, differentiation along this branch gives

`d/dr f(r,3r-2c-2) = 4+(2r-c-1)/sqrt(r(2c+2-2r)) > 0`.

Indeed r>=r0 and c>=7/2 imply

`2r-c-1 >= 3c-9+4x >= 3/2`.

It follows that the minimum is attained at

`r_*=max(r0,r_cross)`.                                   (6)

Here is the domain check behind (6). From (2) and d<=r, any feasible r has r<=c+1. For c in `[7/2,43/10]`,

`r_cross-d1=(9-2c+6x)/3 >0`,

`c+1-r_cross=(9/2-c+3x)/3 >0`.

Thus when r0<=r_cross, the point `(r_cross,d1)` belongs to the strict domain `0<d<r`. When r0>=r_cross, the point `(r0,d3)` belongs to that domain whenever `c+2x<5`; if `c+2x>5`, there is no feasible r at all. The boundary `c+2x=5` has d=r and is covered by continuity in the enlarged closure.

## 3. Minimize over x: the balanced point is forced

The two possibilities in (6) meet at

`x0=(21-4c)/18`.

For c in `[7/2,43/10]`, this lies strictly between zero and one, and also strictly below `(5-c)/2`, the upper boundary of the geometrically feasible x range.

Put

`F(c,x)=f(r_*,d_*)-c-q(x)`,

where `d_*=max(d1,3r_*-2c-2)`.

If x<x0, then `r_*=r_cross`, `d_*=d1`, and differentiation gives

`partial F/partial x = -3-3x-(r_*+d_*)/(2sqrt(r_*(r_*-d_*))) <0`.

If x>x0 and the parameters are feasible, then `r_*=r0`, `d_*=3r0-2c-2`, and

`partial F/partial x = 9-3x+(r_*+d_*)/sqrt(r_*(r_*-d_*)) >0`.

The derivative statements also imply the corresponding monotonicity at the closure boundary by continuity. Hence the minimum over every feasible x is at x0. At this point

`x0=(21-4c)/18`,

`r_*=(14c-15)/9`,

`d_*=(8c-21)/3`,

`r_*-d_*=(48-10c)/9`.

All four quantities needed for the interior domain are positive throughout `[7/2,43/10]`. In particular `r_*-d_*>=5/9` there.

Thus leading feasibility at a given c>=7/2 is equivalent to

`G(c) <= 0`,

where

`G(c)=(-16c²+816c-2169-24sqrt((14c-15)(48-10c)))/216`.      (7)

Necessity follows from the minimization. Sufficiency follows by taking the displayed x0,r_*,d_* in (1)--(4); the first three inequalities are equalities and (4) is precisely (7).

## 4. Unique algebraic root and exact isolation

Put `s=r_*-d_*`. Differentiating the minimized expression before squaring gives

`G'(c)=3+2x0/3+(5r_*-7s)/(9sqrt(r_* s))`.

On the entire interval `[7/2,43/10]`, x0>0 and

`5r_*-7s=(140c-411)/9 >=79/9>0`.

Therefore `G'(c)>3`: the minimized residual is strictly increasing, with no numerical monotonicity assumption.

Let `P(c)=-16c²+816c-2169`. On this interval P is positive, since `P(7/2)=491` and `P'(c)=816-32c>0`. The radicand in (7) is also positive. Consequently G has the same sign as

`P(c)²-576(14c-15)(48-10c)`

` =256c^4-26112c^3+815904c²-4013280c+5119281`.              (8)

At c=7/2 this polynomial equals `-13511`; at c=4 it equals `514993`. The intermediate value theorem and strict monotonicity of G prove the unique root c_* in the stated interval. Exact rational substitution into (8) gives negative sign at `3517061643/1000000000` and positive sign at `3517061644/1000000000`, proving the finer isolation interval without relying on a numerical solver. Squaring introduces no ambiguity on this interval because P and the square root are both positive.

Sections 1--3 show that c_* is the supremum feasible leading rate in this exact construction family. This optimality claim is confined to the family and does not apply to other heads, cores, tails, or unrestricted words.

## 5. Strict parameters below the root and the all-length limsup

Fix any c with `7/2<c<c_*`, and start from x0,r_*,d_* above. Then (1)--(3) are equalities while (4) has strict slack because G(c)<0.

For a sufficiently small epsilon>0, replace

`r_* by r_*+epsilon`, `d_* by d_*+4epsilon`,

keeping c and x0 fixed. The slack in (1) becomes `4epsilon`; the full BC defect gains slack `epsilon/2`; and the slack in (3) becomes `epsilon`. By continuity, the strict slack in (4) persists for all sufficiently small epsilon. Taking also `3epsilon<r_*-d_*` keeps `0<d<r`. Convert these parameters back to rho and alpha by Section 1. All four leading defect inequalities are now strict. If rational head ratios are desired, sufficiently close rational values of rho, beta=alpha rho and x preserve these strict inequalities.

For each such fixed c and fixed strict parameter choice, take

`h=ceil(sqrt(m/(3c)))`, `R=floor(rho h)`,

`a=floor(alpha rho h)`, `u=floor(x h)`,

`T=floor((m-3R-4h-2u)/3)`.

The exact four-defect identity gives four negative quadratic margins plus O(h) rounding errors. Therefore the word is h-universal for every sufficiently large m, up to fewer than three missing turns. Append those turns to distinct agents and raise h to h+1, using the exact padding argument in the pinned Agent 47 proof. This proves

`limsup_(m->infinity) h_P3(m)/sqrt(m/3) <=1/sqrt(c)`

for every fixed c<c_* sufficiently close to c_*. Letting c increase to c_* proves the announced algebraic upper bound.

This argument does not require the equalities at c_* itself to absorb rounding. The threshold in m and the O(1) rounding constant may depend on the chosen c<c_*; the limsup inequality holds for each such fixed c before taking their infimum. No assertion of a uniform O(1) error at the boundary c_* is needed.

## Certificate

The [exact algebraic checker](../sims/nonround_family_optimum_agent6.py) verifies the polynomial identity, exact root-isolation signs, the rational endpoint/domain bounds used above, and the strict comparison with `3517/1000`. The optimization and monotonicity proofs are analytic; the checker is not a finite inference of global family optimality.
