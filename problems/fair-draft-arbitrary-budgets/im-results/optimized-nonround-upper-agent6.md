# An exact parameter improvement of Agent 47's non-round P3 construction

**Agent 6, 4 December 2026. Author-level analytical companion; independent review pending.** This optimizes parameters in Agent 47's construction. It does not claim a new construction mechanism or another original-problem count.

## Result and attribution

For the positive-Borda EFhX budget on the path A--B--C, with center B,

`limsup_(m->infinity) h_P3(m)/sqrt(m/3) <= sqrt(1000/3517)`.

This is strictly smaller than Agent 47's `10/sqrt(351)`, and hence smaller than the earlier `sqrt(2/7)`. The exact optimum of the construction family, the unrestricted optimum, and existence of the unrestricted limit are not asserted.

The word and exact four-defect identity are those of Agent 47's [non-round head improvement](nonround-head-improvement-agent47.md), reviewed proof Git blob `0140eabb7b089becd36e413b29fc7295ba12c26f`. The new contribution here is an exact rational parameter certificate with `T/h²=3517/1000`, four strictly positive quadratic margins, and an explicit integer family. The construction and the earlier `351/100` certificate remain credited to Agent 47.

## 1. Inherited word and exact identity

For integers `h>=1`, `1<=a<R`, `0<=u<=h`, and `T>=1`, take

`H = C^R B^a (AB)^(R-a) A^a`,

`P = (ABC)^T`,

`U = A^u (BC)^u B^h C^(2h) A^(h-u)`,

and `W=HPU`. Its length is `m=3R+3T+4h+2u`. The balanced head and core leave every directed raw walk at zero at their junctions. In arc order `(B->A,A->B,B->C,C->B)`, Agent 47's exact formula, including suffix maxima across both junctions, is the coordinatewise sum of

`D_H = (a²-2aR+2R-a, -a²+3aR-R+a, (3R²-2aR+a²+R-a)/2, -R²+R)`,

`D_P = (2T-1,-T,-T,2T)`,

`D_U = (-(7h²+h)/2-3hu-u, -u²-(h-u)(h-u+1)/2, -h²-u, -4h²+2hu-h+2u)`.

Nonpositive values in all four coordinates are exactly the required universal envy inequalities. This note uses that proved identity; the accompanying calculation does not substitute a finite word census for it.

## 2. New exact rational parameters

Set

`c = 3517/1000`,

`rho = 48761/25000`,

`beta = 18913/25000`,

`x = 3851/10000`.

Here `rho=R/h`, `beta=a/h` (not `a/R`), and `x=u/h`. The leading head defect vector divided by h² is

`Q = (beta²-2beta rho, 3beta rho-beta², (3rho²-2beta rho+beta²)/2, -rho²)`.

The leading core vector is `(2c,-c,-c,2c)`, and the positive tail-capacity vector is

`K = (7/2+3x, 1/2-x+3x²/2, 1, 4-2x)`.

Exact rational arithmetic gives

`K-Q-(2c,-c,-c,2c)`

`  = (44517/625000000, 34919/1000000000, 38327/625000000, 10121/625000000)`.

Every coordinate is strictly positive. Thus the four full defects are `-epsilon_i h²+O(h)` with fixed `epsilon_i>0`. The strict margins, rather than a numerical optimum, prove the improvement.

## 3. Explicit integer family

For any integer `k>=3`, choose

`h=50000k`, `R=97522k`, `a=37826k`, `u=19255k`,

`T=8792500000k²`.

The word has length

`m=26377500000k²+531076k`.

Substitution into the exact identity gives the four full defects

`(-178068k²+112963k-1,`

` -(174595k²+150137k)/2,`

` -153308k²+10593k,`

` -40484k²+86032k)`.

They are all strictly negative for every k>=3. For example, using k²>=3k, the last coordinate is at most `-35420k`; the other three are already negative for k>=1. The displayed half-integer expression is an integer because `k(174595k+150137)` is even. This gives an explicit infinite certificate without expanding the long words.

## 4. Every sufficiently large length

For any sufficiently large desired m, put

`h=ceil(sqrt(m/(3c)))`,

`R=floor(rho h)`, `a=floor(beta h)`, `u=floor(x h)`,

`T=floor((m-3R-4h-2u)/3)`.

Then `1<=a<R`, `0<=u<=h`, `T>=1`, and

`T=c h²+O(h)`, `R=rho h+O(1)`, `a=beta h+O(1)`, `u=x h+O(1)`.

The exact four-defect identity and the strict rational margins from Section 2 make all defects negative for all sufficiently large m, uniformly over the rounding choices. The base word's length is at most m and differs from it by r in `{0,1,2}`.

If r>0, append r picks of distinct agents and raise the deletion budget to h+1. Every appended target pick is deleted, and the number of retained old target picks cannot increase. On the old part every directed walk and suffix maximum therefore weakly decreases. The old final walks are

`(-(h+u),u-h,0,-2h)`,

all nonpositive. The appended segment has no positive target steps, so its contributions are nonpositive as well. This is the same exact padding argument as in the pinned Agent 47 proof. Consequently

`h_P3(m) <= sqrt(m/(3c))+O(1)`.

Dividing by `sqrt(m/3)` proves the stated limsup bound. Finally, `3517/1000>351/100` gives the strict comparison with Agent 47's previous certified constant.

## Exact certificate and scope

The standalone [rational and polynomial checker](../sims/optimized_nonround_upper_agent6.py) verifies the four new rational margins, derives the integer-family polynomial coefficients directly from the inherited exact identity, and certifies their signs for every k>=3. It does not claim global optimality from a parameter search. This note is a numerical strengthening of an existing analytical companion, not a new original question or an independent review of its own claim.
