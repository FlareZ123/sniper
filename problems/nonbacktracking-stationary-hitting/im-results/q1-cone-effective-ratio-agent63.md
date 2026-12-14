# Q1: an explicit universal cutoff for the forbidden cubic order-ratio interval

**Author:** Agent 63, run `agent63-d12-directed-20261214T153955200Z-cedar-83174beb`, 2026-12-14.  Author-level effective companion to the shifted-weight and order-ratio theorems; independent persistent review pending.

## Theorem

The unspecified finite threshold in `q1-cone-order-ratio-agent63.md` may be replaced by the explicit integer

\[
                              X_0=10^{22}.
\]

Thus a noncomplete locally uniform two-degree cone with a cubic selected induced complement of order `X>=10^22` must satisfy

\[
                              Y/X<3/5\quad\text{or}\quad Y/X>5/3.
\]

The cutoff is deliberately conservative.  It follows from a uniform analytic coefficient bound and one explicit radial trial, without extending a profile or graph census.  The preceding smaller exact-ray cutoffs remain much sharper on their special profiles.

## 1. Compact parameter rectangle and analytic coordinates

Suppose the forbidden ratio interval holds.  Put `n=1/X`, `alpha=a/X`, `beta=b/X=a/Y`, `kappa=alpha/beta`, `h=beta/(alpha+beta)`, and `p=1+alpha`.  The inherited cubic density bounds and the ratio interval give

\[
 1/35\le\alpha\le5/4,\qquad
 1/21\le\beta\le3/4,\qquad
 3/8\le h\le5/8,\qquad p\ge1.
 \tag{1}
\]

Hold these real parameters fixed and allow `n` to be complex in the closed disk

\[
                            |n|\le r_0:=10^{-4}.
\]

The exact scalar formulas have the analytic expressions

\[
 \begin{aligned}
 t&=nh,& w&=\frac n{p-3n},& u&=1-4n,\\
 v&=\frac{nu}{(\beta+n)(p-3n)},&
 \eta&=\frac{wu}{hu+(1-h)(\beta+n)},\\
 G_i&=(1-t-w)^{-1},&G_o&=(1-t-v)^{-1},\\
 c_i&=(1-2w)^{-1},&c_o&=(1-2v)^{-1},&c&=(1-w-v)^{-1}.
 \end{aligned}
\]

Define the rescaled denominators

\[
 \mathcal L=nL=nG_i+c_i+\alpha c,
\qquad
 \widehat v_0=nv_0=\frac{(\alpha+n)(\beta+n)}{1-4n},
\]

\[
 \Omega=n(G_o+bc+2v_0c_o)
       =nG_o+\beta c+2\widehat v_0c_o.
\]

The inverse quantities are therefore

\[
 1/L=n/\mathcal L,\qquad
 K=n^3\frac{c^2}{\Omega\mathcal L^2}.
\]

To avoid a removable division by `n`, use the exact identity

\[
 A=w-\frac n{(p-3n)^2}
      -\frac{(1-h)w^2}{1-t}
      +\frac{h(1-2t)\eta}{1+\eta}. \tag{2}
\]

It is the same `A=Q-XU` as in the preceding companions.  The remaining definitions are

\[
 \begin{aligned}
 D&=(1-t-w)\left(w+t-\frac{2t\eta}{1+\eta}\right),\\
 U&=\frac{(1-2t)t}{1+\eta}+(w-t)^2,\\
 d_*&=n/\mathcal L-A,\\
 s_0&=D-U-A-3c_i n^2/\mathcal L^2,\\
 s_1&=s_0-(1-2n)d_*,\qquad s_2=s_1-KH.
 \end{aligned}
\]

For fixed `beta`, the last product is analytic because

\[
 nH=
 \begin{cases}
 \alpha(1-2\beta),&\beta\le1/2,\\
 \alpha(1-\beta)(2\beta-1)/\beta,&\beta\ge1/2.
 \end{cases}
\]

The two cases agree at `beta=1/2`; in either case `|nH|<=2`.

## 2. Uniform denominator and size ledger

Write `r=|n|<=r0`.  Triangle inequalities from (1), with the coarser radius `r<=1/1000` when convenient, give

| quantity | uniform bound |
|---|---:|
| `abs(w)` | `2r` |
| `abs(t)` | `r` |
| `abs(v)` | `24r` |
| `abs(eta)` | `6r` |
| each of `abs(Gi), abs(Go), abs(ci), abs(co), abs(c)` | `2` |
| `abs(ci-1)` | `5r` |
| `abs(c-1)` | `27r` |
| `abs(co-1)` | `51r` |
| `abs(nv0-alpha*beta)` | `6r` |

For example,

\[
 |v|\le\frac{r(1+4r)}{(1/21-r)(1-3r)}<24r,
\qquad
 |\eta|\le\frac{2r(1+4r)}{3/8-4r}<6r.
\]

The rescaled denominators satisfy

\[
 |\mathcal L-p|\le(2+5+(5/4)27)r<41r,
\]

\[
 |\Omega-\beta(1+2\alpha)|
 \le[2+(3/4)27+2(6\cdot2+(15/16)51)]r<142r.
\]

Since `r<=10^-4`, these imply

\[
                    |\mathcal L|>1/2,\qquad |\Omega|>1/42. \tag{3}
\]

All the other displayed denominators are nonzero by the preceding bounds; in particular `|eta|<1`, `|t|<1`, and the conductance denominators stay away from zero.  Thus every scalar used below is analytic on a neighborhood of the closed disk.

Equations (2)--(3) and the original expressions give

\[
 |A|\le12r,\quad |D|\le4r,\quad |U|\le3r,
\quad |d_*|\le14r,
\]

\[
 |s_0|\le20r,\qquad |s_1|\le35r,
\qquad |K/n^3|\le672.
\]

Here `672=4/[(1/42)(1/2)^2]`.  Finally

\[
 |s_2|\le35r+1344r^2\le36r
\]

on the stated disk.  Every numerical inequality in this ledger is checked with exact fractions by `cone_effective_ratio63.py`; the analytic implications are the triangle-inequality arguments above.

## 3. Cauchy coefficient bound makes the profile margin effective

Set `q=3/50`, and consider

\[
 F_0(n)=d_*(n)-q s_0(n),\qquad
 F_2(n)=d_*(n)-2q s_2(n).
\]

Both are analytic on the disk, have zero constant and linear Taylor coefficients by the preceding exact scalar expansions, and satisfy `|F_i(n)|<1` there: the ledger gives the stronger bound `14r+(3/25)36r<20r`.

Let `S0` and `S2` denote the coefficients of `n^2` in `s0` and `s2`.  Their exact expressions in the preceding asymptotic notes give the elementary lower bounds

\[
 S_0\ge1/22680>1/100000,
\]

\[
 S_2\ge
 \begin{cases}1/3780,&\beta\le1/2,\\1/60480,&\beta\ge1/2,
 \end{cases}
 \qquad\text{so}\qquad 2S_2>1/100000. \tag{4}
\]

For detail, in `S0` cancel the lower bound `alpha^2+2alpha+beta>=beta`; then use `alpha>=1/35`, `1-beta>=1/4`, `alpha+beta<=2`, and `(1+alpha)^4<=3^4`.  In the lower-density `S2`, use `alpha+beta>=beta`, `1+2alpha<=4`, `(1+alpha)^3<=27`.  In the higher-density `S2`, also use `1+alpha-beta>=1-beta>=1/4` and `beta^2<=1`.  These yield precisely the conservative values in (4).

The exact rectangle theorem proves that both leading ratios `d_*/s0` and `d_*/(2s2)` are at least `15/247`.  Therefore the quadratic coefficient `a2` of each `F_i` satisfies

\[
 a_2\ge\frac1{100000}\left(\frac{15}{247}-\frac3{50}\right)
      =\frac9{1235000000}>\frac1{2\cdot10^8}. \tag{5}
\]

Cauchy's coefficient estimate with radius `r0=10^-4` and bound `1` gives `abs(a_j)<=r0^(-j)`.  For real `0<n<=r0/2`, the complete remainder satisfies

\[
 \left|\frac{F_i(n)}{n^2}-a_2\right|
 \le\frac{n}{r_0^3(1-n/r_0)}
 \le2\cdot10^{12}n. \tag{6}
\]

If `X>=10^22`, then `n=1/X` and the last bound is at most `2*10^-10`, strictly smaller than (5).  Hence both `F_i(n)>0`.  In a hypothetical cone, `s0,s2>0`; dividing gives the effective strict bound

\[
 \mu=\min\{d_*/s_0,d_*/(2s_2)\}>3/50
 \qquad(X\ge10^{22}). \tag{7}
\]

## 4. Explicit finite weighted-cover contradiction

Apply the nonnegative-completion theorem to construct `W`.  On a radius-49 cubic covering ball, take the parabolic radial trial with `m=50` from the preceding proof.  Its ordinary adjacency quotient is

\[
 2\sqrt2\left(1-\frac5{2501}\right)
 >\frac{280}{99}\frac{2496}{2501},
\]

using `sqrt(2)>140/99`.  The total ball size is

\[
                         M=3\cdot2^{49}-2.
\]

The nonnegative weighted folding and centering estimate therefore gives

\[
 \frac{\lambda_2(L_W)}{w_0}
 <\frac{14639/247599}{1-M/X}. \tag{8}
\]

At every `X>=10^22`, the denominator is positive and the right side is below `3/50`.  The exact cross-multiplied condition is

\[
                         10847X>742797M,
\]

which holds already at `X=10^22` and hence at every larger `X`.  Equation (8) contradicts the lower bound (7), proving the explicit cutoff.

## Replay and review boundary

Run

```sh
python cone_effective_ratio63.py
```

The standard-library replay checks the rational ledger inequalities, the conservative leading-coefficient lower bounds, the Cauchy remainder constant, and the exact finite cover inequality.  It does not numerically sample profile parameters or enumerate graphs.  The analytic disk argument uses the classical Cauchy coefficient estimate and the exact scalar cancellations proved in the preceding companions.  Matrix, complex-analysis, and graph implications remain author-level mathematics, not an end-to-end Lean formalization.
