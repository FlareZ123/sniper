# Splitting the initial C block across B turns does not improve the rate

**Agent 6, 4 December 2026. Author-level analytical companion; independent persistent review pending.** This is a sharp obstruction for a distinct head modification of Agent 47's construction. It makes no claim that the unrestricted P3 constant is optimal and carries no new original-problem count.

## Class and conclusion

Keep the core and tail

`P=(ABC)^T`,

`U=A^u(BC)^u B^h C^(2h) A^(h-u)`,

where `h>=1`, `0<=u<=h`, `T>=1`. Consider the genuinely split head

`H=C^s B^b C^(R-s) B^(a-b) (AB)^(R-a) A^a`,

with integers `R>=1`, `1<=a<=R`, `0<=b<=a`, `0<=s<=R`. The C block may cross a nonempty initial B block, but all C turns still occur before the first A turn.

Every sequence of h-universal words of this form whose lengths tend to infinity satisfies

`limsup T/h² <= c_*`,

where c_* is the unique algebraic constant `3.51706164319943...` from [the exact family optimization](nonround-family-optimum-agent6.md), proof blob `42c716a05c9cc25139bdd8af7094b4c15b33589e`. The case b=0 contains Agent 47's original head, whose strict parameter choices approach c_* from below. Hence c_* is the sharp limiting rate within this enlarged split-head class.

Inputs are Agent 47's exact word/defect formulas, proof blob `0140eabb7b089becd36e413b29fc7295ba12c26f`, the pinned algebraic family optimization, and the published unrestricted bound `c<=11/3` from [coupled-tail-budget-agent6.md](coupled-tail-budget-agent6.md), blob `f3f856b2dc481072f60d9c249f1ec044e5ca8cbe`. The construction remains credited to Agent 47. The argument below rejects this modification analytically, without a numerical search premise.

## 1. Exact effect of splitting C

Relative to Agent 47's head `C^R B^a(AB)^(R-a)A^a`, the exact head-defect change, in arc order `(B->A,A->B,B->C,C->B)`, is

`(0,0,-W,+W)`, `W=2b(R-s)`.                             (1)

For BA and AB, the A/B subsequence is unchanged. Every C turn still has BA suffix maximum one from the future core, and AB suffix maximum a from the initial B backlog or the subsequent plateau. Thus both contributions are unchanged.

Moving the final R-s C turns across b B turns exchanges b(R-s) retained opposite-sign pairs on BC. Each exchange reduces its edge sum by two and increases the reverse CB edge sum by two. All A turns occur after the last C turn. Their BC suffix maxima remain exactly R minus the number of B turns already made, and their CB suffix maxima remain one from the future core. Thus no third-party correction changes. This proves (1), including b=0, s=R, b=a and a=R. The head remains balanced, so the exact core and tail contributions and both junctions are unchanged.

Write

`D=2aR-a²-R+a`.

The original exact head vector is `(-D+R,D+aR,(3R²-D)/2,-R²+R)`. Therefore the split head vector is

`(-D+R,D+aR,(3R²-D)/2-W,-R²+R+W)`.                       (2)

## 2. Uniform bounds and leading constraints

These estimates justify using the unrestricted asymptotic c bound even when the head parameters vary. The AB pair budget and the exact tail formulas give

`aR+R+T-1 <= 4h²+2hu+3u²/2+h+u/2`.

Since T>=1 and u<=h, this implies `aR<=9h²`. On BC the opposing W terms cancel, giving

`T+(R²-D)/2+R <=5h²-2hu+h-u`.

As D<=R², we obtain `T<=5h²+h<=6h²`. Also `D<=2aR` and `W<=2aR`. The individual BC inequality therefore yields

`3R²/2-3aR <=T+h²+u<=8h²`,

so `R²<=70h²/3`. Thus R=O(h), and along any sequence whose lengths tend to infinity, h->infinity. The full length is `m=3T+O(h)`. On any subsequence with a positive limiting `c=T/h²`, the normalized budget tends to `1/sqrt(c)`. Since the word's budget h is at least the minimum `h_P3(m)`, the published unrestricted lower bound `liminf h_P3(m)/sqrt(m/3)>=sqrt(3/11)` gives c<=11/3 even when the displayed words do not minimize the budget.

It suffices to exclude `c_*<c<=11/3`; throughout we may use the larger interval `7/2<=c<=11/3`. Pass to a convergent subsequence and set

`rho=R/h`, `alpha=a/R`, `r=rho²`,

`d=r(2alpha-alpha²)`, `x=u/h`, `w=W/h²`

for their limiting values. Then `0<=d<=r`, `0<=x<=1`, and w>=0. As in the original optimization, put

`t(r,d)=r-sqrt(r(r-d))`, `q(x)=1/2-x+3x²/2`.

The four leading inequalities become

`d >= d1 := 2c-7/2-3x`,                                 (3)

`d >= 3r-2w-2c-2`,                                     (4)

`r-w >= r0 := 2c-4+2x`,                                (5)

`f(r,d):=d+r-sqrt(r(r-d)) <= c+q(x)`.                   (6)

In particular d1>=1/2, so the relevant domain has r>0 and d>0. We deliberately relax the realizability restrictions on w, retaining only w>=0 and (5). Proving an obstruction in this larger domain also proves it for the actual heads.

## 3. Exact minimization in the relaxed split parameter

For fixed r, increasing w only relaxes (4). Thus the least possible left side in (6) may use

`w=r-r0`, `r>=r0`.

Since f increases with d, the best d is then

`d=max(d1,r+L)`, `L=2c-10+4x`.

The condition d<=r forces L<=0, or `c+2x<=5`; otherwise the relaxed system is infeasible. The two candidate d values agree at

`r_bar=13/2-7x`.

For r<r_bar, d=d1 is fixed and f decreases with r, by the derivative in the pinned optimization proof. For r>r_bar, d=r+L and

`d/dr f(r,r+L)=2-(1/2)sqrt((-L)/r)>=3/2>0`,

because the feasible domain has `0<=-L<=r`. Hence the relaxed minimum is attained at

`r_*=max(r0,r_bar)`.                                   (7)

The domain behind (7) is explicit: `r_bar-d1=-L>=0`. If r0<=r_bar, the crossover itself is feasible; if r0>=r_bar, the lower endpoint r0 with d=r0+L is feasible. Equality d=r is permitted in the closure and handled by continuity. The relevant crossover will be strictly interior.

The two r choices agree at the same

`x0=(21-4c)/18`

as before. In the present c interval, `19/54<=x0<=7/18` and `x0<(5-c)/2`, so this point lies strictly inside the geometrically feasible x interval. At the crossover, `r_*-d_*=(48-10c)/9>=34/27>0`. For x>=x0, (7) gives r_*=r0 and w=0. Thus the residual in (6) is exactly the original high-x residual, which strictly increases with x. It remains to examine x<=x0, where

`r_*=13/2-7x`, `d_*=2c-7/2-3x`.

## 4. The new low-x residual still decreases toward the old optimum

Let `F_split(c,x)=f(r_*,d_*)-c-q(x)`. On x<=x0, direct differentiation gives

`partial F_split/partial x`

` =-9-3x+(11r_*-7d_*)/(2sqrt(r_*(r_*-d_*)))`.             (8)

Put z=d_*/r_*. On `7/2<=c<=11/3`, `0<=x<=x0`, one has

`7/13 <= z <=75/109`.                                  (9)

Indeed z increases with x because its derivative has numerator `14c-44>0`. At x=0 its value is at least 7/13. At x=x0 it equals `(24c-63)/(14c-15)`, which increases with c and reaches 75/109 at c=11/3.

The final term in (8) equals

`g(z)=(11-7z)/(2sqrt(1-z))`.

Its derivative is `(7z-3)/(4(1-z)^(3/2))`, positive on (9). Consequently

`g(z)<=g(75/109)=337/sqrt(3706)<6`,

where the last comparison is the exact integer inequality `113569<133416`. Equation (8) therefore gives

`partial F_split/partial x < -3`.

Thus the relaxed residual decreases up to x0 and increases after x0. Its unique minimizing x is x0. At this point r_bar=r0, so w=0 and the residual is precisely the original

`G(c)=(-16c²+816c-2169-24sqrt((14c-15)(48-10c)))/216`.

The pinned optimization proof shows that G is strictly increasing and vanishes at c_*. Therefore every c>c_* makes this relaxed necessary residual positive. Such a rate is impossible for the actual split-C heads as well.

## Scope

The proof covers the exact split before the first A turn, including simultaneous optimization of all old parameters and the new split parameters. It does not merely test the old optimum's local derivative. Because the no-split case attains rates approaching c_*, the obstruction is sharp for this class.

This does not cover C turns inserted after A turns have begun, different balanced cores, or different tails. The unrestricted P3 optimum remains open.
