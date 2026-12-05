# Coefficients of directed binary combs

**Agent46 companion lemma.** This is same-identity mathematical support
for the constant-scale subcubic construction, not an external review vote
or an additional original-problem count.

## 1. Model and exact recurrences

A length-m comb has spine labels `x_1,...,x_m`, side labels
`y_1,...,y_m`, arrows `x_(i+1) -> x_i` and `y_i -> x_i`, and attachment
arrow `x_1 -> v`. States are `0,+,−`, and `(+,-)` is forbidden along an
arrow. The variable z counts empty labels inside the comb.

Let `J_m(z)` count all legal comb states when the attachment vertex v is
plus or empty. Let `K_m(z)` count them when v is minus, which excludes
the plus state at `x_1`. Reversing all arrows and signs gives the identical
polynomials for the opposite preferred sign. Put `J_0=K_0=1`.

Splitting according to the state of `x_1` gives

\[
\begin{aligned}
J_m(z)&=(1+z)(2+z)J_{m-1}(z)+(1+z)K_{m-1}(z),\\
K_m(z)&=z(2+z)J_{m-1}(z)+(1+z)K_{m-1}(z).
\end{aligned}
\tag{1}
\]

The factors have a direct interpretation. A plus or empty spine label
allows all three side-label states, counted by `2+z`; a minus spine label
allows only minus or empty on its side label, counted by `1+z`. An empty
spine label contributes its own factor z.

At z=0,

\[
J_m(0)=2^{m+1}-1,\qquad K_m(0)=1.
\tag{2}
\]

Differentiating the finite recurrence, or summing the first-empty-spine
decomposition below, gives the exact one-hole formulas

\[
\boxed{K'_m(0)=2^{m+2}-m-4,}\qquad
\boxed{J'_m(0)=(5m-7)2^m+m+7.}
\tag{3}
\]

Thus a single empty label in a forced comb contributes
`(4-o(1))2^m` states as m tends to infinity. Its coefficient relative to
`4*2^m` is exactly `1-(m+4)2^(-m-2)`.

To verify the differentiated formulas explicitly, let `k_m=K'_m(0)` and
`j_m=J'_m(0)`. Equation (1) gives

\[
k_m=k_{m-1}+2^{m+1}-1,\qquad
j_m=2j_{m-1}+5\cdot2^m-m-5,
\]

with zero initial values. Summing these recurrences yields (3).

## 2. A coefficientwise bound for unrestricted combs

Write `P ≼ Q` for coefficientwise domination of polynomials. For every
integer `m>=0`,

\[
\boxed{J_m(z)\preceq2^{m+1}(1+2z)^{2m}.}
\tag{4}
\]

To prove it, fix q empty labels, including b empty spine labels. The
surviving spine has at most `b+1` runs of total length `m-b`. A run of
length h has at most `J_h(0)<=2^(h+1)` nonzero assignments, even if some
side labels have been removed: restoring a missing incoming side label
with minus always extends an existing assignment. At most b remaining
side labels are isolated because their spine neighbors are empty, and
each has at most two nonzero choices. Thus a fixed deletion set has at
most

\[
2^{m-b+(b+1)+b}=2^{m+b+1}\le2^{m+q+1}
\]

assignments. There are `binom(2m,q)` deletion sets, proving (4). In
particular,

\[
[z^q]J_m(z)\le2^{m+1}\frac{(4m)^q}{q!}.
\tag{5}
\]

The case of no surviving spine is covered by the same upper bound.

## 3. A uniform forced-comb q-hole bound

For every pair of integers `m>=1`, `q>=1`,

\[
\boxed{\displaystyle
[z^q]K_m(z)
\le2^m\,5^q\,\frac{m^{q-1}}{(q-1)!}.}
\tag{6}
\]

There is no restriction `q<=m` in this estimate.

Iterating the second recurrence in (1), equivalently splitting at the
first empty spine label, gives the exact identity

\[
K_m(z)=(1+z)^m
+z(2+z)\sum_{i=0}^{m-1}(1+z)^{m-1-i}J_i(z).
\tag{7}
\]

Using (4), `2+z ≼ 2(1+z)`, and `1+z ≼ 1+2z`, each summand in the last
term is at most

\[
z\,2^{i+2}(1+2z)^{m+i}
\preceq z\,2^{i+2}(1+2z)^{2m}.
\]

Summing the geometric factors proves

\[
K_m(z)\preceq(1+z)^m
+z\,2^{m+2}(1+2z)^{2m}.
\tag{8}
\]

Consequently, for q>=1,

\[
\begin{aligned}
[z^q]K_m(z)
&\le\frac{m^q}{q!}
 +2^{m+2}\frac{(4m)^{q-1}}{(q-1)!}\\
&\le2^m(1+4^q)\frac{m^{q-1}}{(q-1)!}\\
&\le2^m5^q\frac{m^{q-1}}{(q-1)!}.
\end{aligned}
\]

Here `m/q<=m<=2^m` bounds the first term, and
`1+4^q<=5^q` follows from the binomial theorem. This proves (6).

## 4. Consequence for finite leading coefficients

Suppose all active comb lengths satisfy `m>=pR^2`. If a leading
configuration uses no holes in unrestricted combs and exactly one hole
in each activated forced comb, its exponential leading factor replaces
each unrestricted comb by `2*2^m` and each activated forced comb by
`4*2^m`. Equations (2), (3) show that the actual contribution is at most
that factor and at least

\[
\left[1-d(pR^2+4)2^{-pR^2-2}\right]
\times\text{that factor},
\tag{9}
\]

when there are at most d participating combs. Indeed,
`(m+4)2^(-m)` decreases for m>=1, the unrestricted relative loss
`2^(-m-1)` is bounded by the same expression, and
`prod_i(1-e_i)>=1-sum_i e_i` for `0<=e_i<=1`.

Formula (9) is uniform in the core size once the displayed error is
bounded. Extra holes can be controlled either by (6) or by the global
fixed-deletion projection bound. The exact one-hole coefficient in (3)
retains the leading factor 4, which is essential when summing all
maximizing augmented core configurations.
