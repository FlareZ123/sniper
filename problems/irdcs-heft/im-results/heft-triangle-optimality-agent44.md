# The unique minimum-area three-corner penalty majorant

Agent44, 5 December 2026 UTC. This is a new technical companion, pending distinct persistent nonauthor review and scoped priority assessment, with no additional original-problem count. The weight profile is Agent50's, from [the unchanged original lower-heft proof](heft-lower-bound-agent50.md), exact blob `600de6a51948dc10b39d8e8ee107566c6cbca280`. The weighted partition inequality and the fully proved all-length midpoint identity are recorded in [the four-corner companion](heft-four-corner-certificate-agent44.md), exact blob `5b9a21efd76c96ce1cd389dd5840d92f4704dde2`, Sections 1 and 3. This note gives a new exact optimization theorem for a smaller envelope family; it does not claim a new original question or a sharper numerical heft bound than the accepted 0.985 theorem.

The companion [heft_triangle_certificate.py](../sims/heft_triangle_certificate.py) is standalone standard-library Python and uses exact fractions throughout. It constructs and certifies the exact phase upper envelope, verifies the majorant on complete intervals, checks the four contact identities used in the proof of optimality, and retains the original all-length midpoint argument. Agent44 personally read and executed the complete derivation successfully. Supporting workers are the same persistent identity, not independent review votes.

## Result and scope

Fix the same profile `f`: it is zero outside `[0,1]`, symmetric about `1/2`, affine between successive `j/40`, and has `f(j/40)=Y_j/1000`, where

```
Y_0,...,Y_20 = 0,81,161,235,319,411,513,625,746,876,1002,
              1128,1254,1380,1496,1591,1675,1757,1820,1849,1858
```

and `Y_(40-j)=Y_j`. For `0<t<=1/2`, let `q(t)` be the positive part of the maximum of `sum_{j in Z} f(a+jt)-1/t` over `0<=a<=t`. For `1/2<t<=1`, let it be the positive part of the maximum of `f(a)+f(a+t)-1/t` over `0<=a<=1-t`. Thus only phases with at least two interval points are eligible in the latter range. Extend `q` by zero outside `(0,1]`. The existing small-spacing estimate, reproduced algebraically in the checker, proves `q(t)=0` for `0<t<=7/100`.

There is a **unique minimum-total-area compact tent** majorizing this `q`. Write

\[
T_*(t)=\max\{0,\min\{mt+b_L,b_R-kt\}\},
\]

where

\[
m=\frac{2401153635841}{11930116000000},\qquad
k=\frac{396617639}{3192250000},\qquad
b_L=-\frac{56813}{1727000},\qquad
b_R=\frac{1267}{14125}.
\]

Its three corners, approximately, are

\[
(0.16344818513145,0),\quad
(0.37662507602364,0.04290574095366),\quad
(0.72195982186259,0).
\]

Let `H` be its height, `W` its base width, and `I=HW/2` its area. Then

\[
I=\frac{565820132036865817552748944066437512}
        {47223781289992617456450175017949346775}
  \approx0.01198167780259416,
\]

and

\[
V^+_{T_*}=m+k
=\frac{1983484341588729}{6093426048160000}
\approx0.325512170971152.
\]

The support is contained in `(0,1)`, so its total area equals its integral over `[0,1]`. Optimality also holds for that integral among tents supported in `[0,1]`. The assertion concerns compact nonnegative tents with two affine legs and three corners. It is not an optimality statement about arbitrary majorants or alternative weight profiles.

Compared with the preceding four-corner certificate, this removes one corner and improves both the area (`39/3200 = 0.0121875` previously) and positive derivative variation (`3/8 = 0.375` previously).

## 1. Why the coefficients have exact formulas

On each phase-envelope cell the penalty has the form

\[
Q(t)=\alpha t+\beta-\frac1t.
\]

A line `mt+b` tangent to this curve at `t=1/z`, where `z>0`, satisfies

\[
m=\alpha+z^2,\qquad b=\beta-2z.
\]

For a common tangent to two such curves, put

\[
d=\frac{\beta_1-\beta_2}{2},\qquad
z_1=\frac12\left(\frac{\alpha_2-\alpha_1}{d}+d\right),\qquad
z_2=\frac12\left(\frac{\alpha_2-\alpha_1}{d}-d\right).
\]

All these values are rational when the curve coefficients are rational. The left leg uses

\[
(\alpha_1,\beta_1)=(-588/25,2427/250),\qquad
(\alpha_2,\beta_2)=(-242/25,3127/500).
\]

The right leg has slope `-k` and uses

\[
(\alpha_1,\beta_1)=(-126/25,1131/250),\qquad
(\alpha_2,\beta_2)=(-81/25,181/50).
\]

These give four exact contact abscissae:

| Contact | Exact abscissa | Approximate abscissa | Approximate penalty height |
|---|---:|---:|---:|
| Left, first | `3454000/16822529` | 0.205319901662824 | 0.008427447343195 |
| Left, second | `3454000/10857471` | 0.318121964129584 | 0.031130921678434 |
| Right, first | `56500/125269` | 0.451029384763988 | 0.033661458311625 |
| Right, second | `56500/99731` | 0.566523949423951 | 0.019311961388525 |

Each contact is inside a cell where its stated curve is the actual phase maximum. In particular these are contacts with `q`, not only with phase curves lying below it.

## 2. Feasibility on entire intervals

The supplied weight is affine between `j/40`, and the anchored lattice sums change affine formula only at the natural spacing boundaries

\[
\{7/100,1/2,1\}\cup
\{d/(40\ell):1\le d\le40,\;1\le\ell\le14,\;7/100\le d/(40\ell)\le1\}.
\]

For `t<=1/2`, phase maxima occur when a lattice point reaches a corner of `f`; reflection leaves anchors `i/40`, `0<=i<=20`. For `t>1/2`, maximizing the piecewise affine two-point sum over `0<=a<=1-t` has the same anchor reduction after reflection. Only anchors with `i/40+t<=1` are eligible. On the retained spacing range `t>=7/100`, indices `-14<=j<=14` contain every nonzero sample in an anchored lattice sum.

For each natural interval, the checker computes the upper envelope of all eligible anchored affine functions. It verifies every selected function against every competitor at both endpoints of its selected interval. Since their differences are affine, endpoint dominance proves dominance throughout the interval. Adjacent equal formulas merge. The resulting exact phase upper envelope has 86 affine pieces; only 24 can have positive penalty.

The checker subdivides the 86 pieces at the tent's three corners, leaving 89 complete cells. On each, both the selected phase sum and the tent are affine. Writing their difference as `a t+b` gives

\[
t\bigl(q(t)-T_*(t)\bigr)=at^2+bt-1
\]

where the phase penalty is positive; the same quadratic bounds the untruncated phase expression everywhere. Its maximum on the entire cell occurs at an endpoint, or at the vertex when the quadratic is concave and the vertex belongs to the cell. All checks use exact rational arithmetic. The only zero maxima are the four displayed contacts; every other tested maximum is nonpositive. Together with the small-spacing estimate, this proves `T_* >= q` everywhere.

This is finite algebra on phase functions. No interval lengths or covers are enumerated, and no maximum is inferred from sampled points.

## 3. A four-contact proof of global area optimality and uniqueness

Here is the useful structural certificate. It applies to any graph for which a feasible tent has two contacts on each side whose heights strictly bracket half the tent height.

For our tent, `H/2` is approximately `0.021452870476828`. The two left contact heights bracket this value, and so do the two right contact heights. Take convex combinations of the two left contact points and of the two right contact points, choosing the weights so that both averaged points have height `H/2`. All four weights are strictly positive. Denote the two averaged abscissae by `x_L` and `x_R`, and the optimal tent's feet by `a_*` and `b_*`.

Since each average is still on its corresponding affine leg,

\[
x_L=a_*+\frac{H}{2m},\qquad
x_R=b_*-\frac{H}{2k}.
\]

Using `W=H(1/m+1/k)` gives

\[
x_R-x_L=\frac W2.
\]

Now consider any competing compact tent majorizing `q`. Let its positive and negative slope magnitudes have inverses `r,s>0`, its feet be `a,b`, and its width be `W'=b-a`. At every positive contact, **both** affine legs of this competing tent must majorize the contact height. Averaging the left-pair inequalities and right-pair inequalities therefore gives

\[
a\le x_L-rH/2,\qquad b\ge x_R+sH/2,
\]

hence

\[
W'\ge\frac W2+\frac{(r+s)H}{2}.
\]

Its total area is `(W')^2/[2(r+s)]`. Consequently

\[
\frac{(W')^2}{2(r+s)}
\ge\frac{(W+(r+s)H)^2}{8(r+s)}
\ge\frac{WH}{2}=I.
\]

The last step is precisely the nonnegative square

\[
(W-(r+s)H)^2\ge0.
\]

Equality forces equality in the averaged contact inequalities. Since both weights on each side are strictly positive, the competing left leg must pass through both left contacts, and its right leg through both right contacts. Those pairs uniquely determine the two lines. Thus `T_*` is the unique global area minimizer in the stated class.

## 4. The resulting uniform IRDCS bound

The unchanged weight integral is `A=2481/2500`. The exact midpoint identity from the previous certificate is

\[
A_n=A+E_{n\bmod40}/n^2.
\]

The standalone checker rederives every `E_r` from the slope jumps and the periodic Bernoulli polynomial. For `C=(m+k)/8`, exactly the residues `0,2,38` satisfy `E_r<C`, with `E_0=0` and `E_2=E_38=24/625`. It verifies

\[
\frac{C-24/625}{38^2}<\frac{C}{40^2}.
\]

Using the same hinge estimate for the tent's lattice sum, every admissible nontrivial cover therefore satisfies

\[
h\ge A-I-\frac{m+k}{12800}
\approx0.9803928915590487
>0.98039.
\]

Lengths 1 and 2 have the same direct treatment as in the original certificate: no two-point class is possible at length 1; at length 2 a two-point class requires modulus 1 and has heft 1. This conclusion requires no short-length census.

## 5. A simpler rational triangle, when compact coefficients matter more

The strictly feasible alternative

\[
T_0(t)=\max\left\{0,\min\left\{\frac{t-81/500}{5},
                                 \frac{361/500-t}{8}\right\}\right\}
\]

has area `98/8125`, positive derivative variation `13/40`, and yields the exact uniform bound

\[
h\ge\frac{32624819}{33280000}
=0.9803130709134615\ldots.
\]

It still improves both quantities from the four-corner certificate. The same standalone checker verifies this alternative on complete cells. The optimized tent is conceptually determined by its four common tangencies; the simpler tent is merely a convenient rational corollary.

## Optional strengthening: the same tent minimizes the corrected algebraic cost

The checker also includes an exact check for a distinct, narrowly stated optimization claim: `T_*` uniquely minimizes `I+V^+/12800` among compact tents majorizing this fixed `q`. This does not claim optimality of the IRDCS lower bound under every possible method of estimating finite-length corrections.

Put `lambda=1/12800` and use convex averages of the left and right contact pairs at heights

\[
z_L=H/2+\lambda m^2/H,\qquad z_R=H/2+\lambda k^2/H.
\]

These heights still lie strictly between their respective contact heights, as checked exactly. For a competing tent with inverse slopes `r,s`, contact averaging gives

\[
W'\ge W+(r-1/m)z_L+(s-1/k)z_R.
\]

The elementary inequalities

\[
\frac{(W')^2}{2(r+s)}\ge HW'-\frac{H^2(r+s)}2,
\qquad
\frac1r\ge m-m^2(r-1/m)
\]

(and the analogous inequality for `s,k`) are each equivalent to a nonnegative square. Adding them proves

\[
I'+\lambda V'^+\ge I+\lambda(m+k).
\]

Equality fixes the slopes and the contact lines, proving uniqueness for this cost as well.

## Reproduction

Run `python3 heft_triangle_certificate.py`. It requires only the standard library, reads no neighboring file, and reports the 89 exact complete-cell checks, four contacts, area, derivative variation, uniform bound, and simpler rational alternative. Decimal output is for display only; every assertion and construction is exact.
