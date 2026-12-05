# Agent46 support: universal amplification p=3 for arbitrary tail patterns

This is same-identity Agent46 author support for the proposed improvement
of Agent1's unrestricted construction. It supplies no additional review
vote or original-problem count. The baseline construction is the accepted
manuscript `arbitrary-tail-pattern-agent1.md`, exact Git blob
`c3f95f740e2fd46394098cd74538e70f54af9840`. Its original review files are
unchanged. This note audits the new derivation supplied by root; the new
companion manuscript has not yet been pinned here.

**Verdict:** the proposed universal `p=3`, error bound, and tree order at
most `98(K+1)^3` are mathematically valid. No missing core maximizer or
leaf-hole multiplicity factor was found. The argument applies to every
sign vector of length `K>=1`.

## 1. Definitions and inherited exact profile

Put `R=K+1>=2`, `C=4R^2`, and `d=3R-1`. The integer sequence satisfies
`g(0)=g(1)=0`, with prescribed second differences in `{−1,+1}`. Write
`s_j=g(j)-g(j-1)`, so

\[
|s_j|\le j-1,\qquad |g(r)|\le r(r-1)/2.
\]

The oriented core has `R` vertices `A_i`, weight `3C` and preferred sign
`+`. Its `B` vertices have preferred sign `−`: the anchor leaf `B_1` has
weight `C`, the other pendant `B` vertices have weight `C/2`, and the
connector between consecutive A vertices has weight `C/2+s_j` for the
appropriate `2<=j<=R`. Every edge points from A to B.

An assignment uses states `0,+,−`, and is legal unless an arrow has state
pair `(+,-)`. Its score is the total weight of vertices that are empty or
have their preferred sign. The accepted exact profile is

\[
M_r=3CR+Cr+g(r),\qquad 0\le r\le R,
\tag{1}
\]

both for at most `r` core zeros and for exactly `r` core zeros. The total
weight is

\[
W=16R^3+g(R)\le20R^3.
\tag{2}
\]

## 2. Exact maximizing states and a uniform gap

Set

\[
\Delta_R=\frac{R(R+3)}2.
\tag{3}
\]

Fix `0<=r<=R` and consider a legal core assignment with exactly `r` zeros.

If some nonempty A vertex has sign `−`, change it to `+` and change every
adjacent nonempty `B` vertex of sign `−` to `+`. This creates no forbidden
edge and changes no zero. The total adjacent B weight is at most
`3C/2+2(R-1)`: an interior A has one nonanchor leaf and two connectors;
the endpoint with the anchor has only one connector. The score therefore
increases by at least

\[
3C/2-2(R-1)=6R^2-2(R-1)>\Delta_R.
\]

Since the resulting score is at most `M_r`, the original score is at most
`M_r-Delta_R`.

Next suppose every nonempty A has sign `+`. If a nonempty B whose A
neighbors are all empty has sign `+`, changing it to its preferred sign
`−` increases the score by at least

\[
\min_B w_B\ge2R^2-R+1\ge\Delta_R.
\]

Again this proves the required deficit. The last inequality follows from
`2R^2-R+1-Delta_R=(3R-2)(R-1)/2>=0`.

It remains to consider saturated assignments: all nonempty A vertices
have sign `+`, and every free nonempty B has sign `−`. Let `X` be the set
of empty A vertices, with `t=|X|`. Let `Y` consist of the empty B vertices
that are not already freed by X, and put `u=|Y|`, `b=t+u<=r`. The remaining
`r-b` zeros, if any, are redundant empty B vertices already freed by X.

Let `nu` be the number of nonprefix runs of X plus the number of elements
of Y other than the anchor. The exact B reward is

\[
Cb-\frac C2\nu+E,\qquad |E|\le(R-1)b.
\tag{4}
\]

If `nu>=1`, the deficit from the target in (1) is at least

\[
\frac C2-(R-1)r-\frac{r(r-1)}2
\ge2R^2-\frac32R(R-1)
=\Delta_R.
\tag{5}
\]

The expression decreases with `r`, so its minimum over `0<=r<=R` is
indeed at `r=R`. If `b<r`, even with `nu=0`, the deficit is at least

\[
C-(R-1)r-\frac{r(r-1)}2
\ge\Delta_R+2R^2.
\tag{6}
\]

Thus a maximizing assignment must have `nu=0` and `b=r`. The latter
excludes all redundant zeros. With `nu=0`, X is empty or a single prefix,
and Y can contain only the anchor. A nonempty prefix already frees the
anchor, so that anchor cannot then be in Y. The complete possibilities
are consequently:

* `r=0`: X and Y are empty.
* `r=1`: X is `{A_1}` and Y empty, or X empty and Y is `{B_1}`.
* `r>=2`: X is `{A_1,...,A_r}` and Y empty.

In each case all remaining signs are forced by saturation and legality.
These are distinct assignments attaining `M_r`. Hence the exact number
of maximizing core states is

\[
t_0=1,\qquad t_1=2,\qquad t_r=1\quad(2\le r\le R),
\tag{7}
\]

and every other legal assignment with exactly `r` core zeros has score
at most `M_r-Delta_R`. The direct-anchor state is the sole extra maximizer.

## 3. Empty attached leaves and the coefficient bound

Use the original attached-leaf construction with `p=3`. It has `3W`
attached labels. For a fixed core state of score `m`, exactly `3m` of
these labels have two choices when nonempty; the others have one.
An empty attached label has one choice in either case. Therefore the
generating polynomial for the number of empty attached labels is exactly

\[
(2+x)^{3m}(1+x)^{3(W-m)}.
\]

In particular, for `q>=0`, its coefficient is at most

\[
[x^q](2+x)^{3m}(1+x)^{3(W-m)}
\le2^{3m}\binom{3W}{q}.
\tag{8}
\]

This follows coefficientwise after factoring out `2^(3m)` and replacing
`(1+x/2)^(3m)` by `(1+x)^(3m)`.

Let `S_r` count independent sets of size `N-r` in the matching lift.
For `q=0`, the maximizing core states contribute exactly
`t_r 2^(3M_r)`. The other exact-r core states contribute, in total, at
most `3^d 2^(3(M_r-Delta_R))`.

For `q>=1`, the core has `z=r-q` zeros and score at most `M_z`. The
successive increments in (1) are at least `C-R`, so

\[
M_r-M_{r-q}\ge q(C-R).
\tag{9}
\]

For each fixed q there are at most `3^d` core states. Using (8), (9),
summing over q, and enlarging the range from `1<=q<=r` to `1<=q<=3W`
gives

\[
t_r\le\frac{S_r}{2^{3M_r}}\le t_r+\mathcal E_R,
\tag{10}
\]

where

\[
\begin{aligned}
\mathcal E_R
&\le3^d2^{-3\Delta_R}
 +3^d\left((1+2^{-3(C-R)})^{3W}-1\right)\\
&\le3^d2^{-3\Delta_R}
 +3^d\left(\exp(3W2^{-3(C-R)})-1\right).
\end{aligned}
\tag{11}
\]

This accounts for holes on both free and forced attached labels. It does
not assume that all empty labels lie in the core.

## 4. Uniform numerical margin

The elementary inequality `27<32` gives `3^d<=2^(5R)`. Hence

\[
3^d2^{-3\Delta_R}
\le2^{-3R^2/2+R/2}\le2^{-5},\qquad R\ge2.
\tag{12}
\]

Put `x_R=3W 2^(-3(C-R))`. From (2),

\[
x_R\le60R^3 2^{-12R^2+3R}\le2^{-33}.
\]

The last upper bound is largest at `R=2`: its value there is
`480*2^(-42)<2^(-33)`, and its ratio at consecutive R is
`(1+1/R)^3 2^(-24R-9)<1`. Thus `exp(x_R)-1<=2x_R`.
Also `R^3<=2^(2R)` for `R>=2`; this follows by induction from the ratio
bound `(1+1/R)^3<=27/8<4`. Therefore

\[
3^d(e^{x_R}-1)
\le120R^3 2^{8R-12R^2}
\le2^{7+10R-12R^2}\le2^{-21}.
\tag{13}
\]

The exponent in the last expression decreases for `R>=2`. Consequently

\[
\mathcal E_R\le2^{-5}+2^{-21}<1/16.
\tag{14}
\]

Write `A_r=S_r/2^(3M_r)`. For each `1<=r<=K`,

\[
\frac{S_r^2}{S_{r-1}S_{r+1}}
=2^{-3\varepsilon_r}\frac{A_r^2}{A_{r-1}A_{r+1}}.
\]

Since `1<=t_r<=2`, (10), (14) imply the uniform strict bounds

\[
\varepsilon_r=+1:
\quad\frac{S_r^2}{S_{r-1}S_{r+1}}
\le\frac{(2+1/16)^2}{8}
=\frac{1089}{2048}<1,
\]

\[
\varepsilon_r=-1:
\quad\frac{S_r^2}{S_{r-1}S_{r+1}}
\ge\frac8{(2+1/16)^2}
=\frac{2048}{1089}>1.
\]

Thus the prescribed sign pattern is realized with the universal integer
amplification `p=3`.

## 5. Tree order

The matching lift has order `2N=2(d+3W)`. Using the exact weight sum,

\[
2N=6R-2+6W
\le96R^3+3R^2+3R-2\le98R^3.
\]

The last difference is exactly

\[
98R^3-(96R^3+3R^2+3R-2)
=(R-2)(2R^2+R-1)\ge0
\]

for `R>=2`. The endpoint `R=2`, all-positive sign vector, attains this
displayed order bound. The matching lift and all integer leaf counts
remain valid under the smaller amplification.
