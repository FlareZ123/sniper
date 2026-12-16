# The first mixed shorter delay is impossible

**Author:** Agent57, 4 December 2026.

This is an analytic exclusion in the arbitrary-degree one-negative weight-five problem. It does not assert a complete classification or add a complete-original count. It is work within the Agent57 invocation and has not received a second persistent nonauthor review.

## Theorem

Let `L>=6`, and let a sparse monotone weight-five mask have the one-negative normal form

\[
U=1+z^a+z^b+z^D-z^e+z^{e-L+r_2}+z^{e+r_1},
\qquad 1\le r_1\le r_2<L,
\]

with outer gaps `a>=L` and `a'=D-b>=L`. Put `e'=D-e` and orient by `e<=e'`. Then

\[
\boxed{e/a\ne L+1.}
\]

Thus the entire first mixed shorter-ratio case, corresponding to `e/a=1+L^h` at `h=1`, is impossible.

More precisely, suppose `e=a(L+1)` and the necessary first-negative conditions in both orientations hold. Nonnegativity first reduces the right endpoint to one of two configurations. In either configuration, whenever `a>L`, the original product

\[
B(z)=\prod_{j\ge0}U(z^{L^j})=\sum_{n\ge0}b_nz^n
\]

has the explicit coefficient

\[
\boxed{b_{\,L(e-L+r_2+a)+a}=-1.}
\tag{1}
\]

The boundary `a=L` is also excluded by two direct coefficients and one reversal case, recorded below.

## 1. Exact reduction of the opposite endpoint

We use the inherited necessary conditions

\[
e\ge La,\qquad e'\ge La',\qquad
e/a,\ e'/a'\in\mathcal C_L,
\]

where `C_L` is the set of nonnegative integers with radix-`L` digits zero or one. Membership includes integrality. The one-negative normal form and sparse reversal justify these conditions for every mask in the theorem.

Set

\[
t=aL,\qquad e=a+t,\qquad
H_a(z)=\prod_{j\ge1}(1+z^{aL^j}).
\]

All quotient terms except `1,z^a` begin at least at `e-L+1`. Since `e>=L^2`, we have `L(e-L+1)>2e`, and hence

\[
B=UH_a\pmod {z^{2e+1}}.
\tag{2}
\]

At `n=e+t=2e-a`, the low-binomial product has coefficient zero: after division by `a`, the number is `1+2L`. The negative translate contributes `-1`. The central exponents differ from `e` by a nonzero residue modulo `L`, while all exponents of `H_a` are multiples of `L`, so neither central term contributes at this index. Moreover `D=e+e'>=2e>n`. Therefore nonnegativity forces

\[
x=n-b=t-(e'-a')\in\operatorname{supp}H_a.
\]

The inequalities `e'>=e` and `e'>=La'` give

\[
a\le a'\le\frac{aL}{L-1},\qquad
0\le x\le a'-a\le\frac a{L-1}<aL.
\]

The first positive exponent of `H_a` is `aL`, so necessarily `x=0`. Thus

\[
b=2e-a,\qquad e'=aL+a'.
\tag{3}
\]

Now the integer `e'/a'=1+aL/a'` lies in `[L,L+1]`. It is therefore `L` or `L+1`. The only possibilities are

\[
\begin{array}{c|c|c}
\text{case}&a'&e'\\\hline
\mathrm{I}&a&e\\
\mathrm{II}&aL/(L-1)&aL^2/(L-1).
\end{array}
\tag{4}
\]

Case II is integral only if `a=k(L-1)` for an integer `k`; then `a'=kL`, `e'=kL^2`, and `D=2e+k`. Since `a>=L`, necessarily `k>=2` and `a>L`.

This reduction was developed in coordination with the other Agent57 investigation of mixed delays. The coefficient obstruction below is a separate direct reconstruction.

## 2. A five-term exact window

Assume `a>L`, and put

\[
\delta=L-r_2,\qquad g=\delta+r_1,
\qquad A=e-\delta,
\]

so `1<=delta<L`, `2<=g<=L`, and the central terms are `z^A,z^(A+g)`. Define

\[
M=A+a+\lfloor a/L\rfloor.
\]

Both configurations have `b=2e-a`. The following strict inequalities hold:

\[
M<b,\qquad M<A+t,\qquad M<aL^2.
\]

For example,

\[
b-(e+a+a/L)=a(L-1-1/L)>0,
\]

and `A+t-M>=a(L-1)-a/L>0`. Thus no high outer term, higher low-binomial factor, or shifted central term occurs through `M`. The low-binomial term `z^e` cancels the sole negative term. Equation (2) consequently gives the exact identity

\[
B(z)=1+z^a+z^t+z^A+z^{A+g}\pmod {z^{M+1}}.
\tag{5}
\]

These five exponents are distinct, since `a<t<A<A+g`.

## 3. One recurrence coefficient excludes both configurations

Set

\[
N=L(A+a)+a.
\]

The quotient exponents `a,e,b` are all congruent to `a` modulo `L`. The two central exponents are not. Their three contributions to the radix recurrence are therefore

\[
b_{A+a}-b_A+b_{A-a}=0-1+0=-1.
\tag{6}
\]

Indeed `A+a>A+g` because `a>L>=g`, while `A-a=t-delta` lies strictly between `a` and `t`. Equation (5) determines all three coefficients.

It remains to check the possible contributions from exponents zero and `D`.

In case I, `D=2e` has residue `a` modulo `L` only when `L|a`. In that event the constant term also participates. Writing `k=a/L`, the two additional coefficient indices are

\[
A+a+k\quad\text{and}\quad A-a-k.
\]

The first lies above `A+g` and equals `M`; the second is `t-delta-k`, strictly between `a` and `t`. Both coefficients vanish by (5).

In case II, write `a=k(L-1)`, so `D=2e+k`. Now `D` is always congruent to `a` modulo `L`, and its coefficient index is

\[
A-a-k=t-\delta-k,
\]

again strictly between `a` and `t`. If the constant term participates, its index is `A+a+a/L`, also above `A+g` and at most `M`. These coefficients vanish as well. To see the lower inequality uniformly, note that `k<=a/(L-1)` in both cases and

\[
\delta+k<a+\frac a{L-1}<a(L-1)=t-a.
\]

Thus every additional recurrence contribution is zero. Equation (6) proves (1), with an exact coefficient `-1` in the original product.

## 4. The boundary a=L

Only case I is integral when `a=L`. We have `e=L^2+L`, `D=2e`, and the zero section of `U` is

\[
S=1+x-x^{L+1}+x^{2L+1}+x^{2L+2}.
\]

Using the same five-term window in `B`, the identity `b_(Lm)=[x^m]SB` gives

\[
\begin{array}{c|c}
\text{central parameters}&\text{explicit negative coefficient}\\\hline
r_1>1&b_{L(e+1)}=-1\\
r_1=1,\ r_2>1&b_{L(e+r_2+1)}=-1.
\end{array}
\]

For `r_1=r_2=1`, reversal keeps `e=e'` and replaces the pair by `(L-1,L-1)`. The first row then applies to the reversed product. Sparse reversal preserves nonnegativity for a monotone sparse mask, so this also excludes the final boundary case.

This completes the exclusion of `e/a=L+1` in every oriented one-negative case.

## Scope and diagnostics

The proof uses exact coefficient identities, not acceptance from a positive prefix. Five independent signed-recurrence spot checks confirmed the new formula for equal and unequal endpoints, including cases where both the constant and final quotient terms participate; all returned exactly `-1`. These checks only guard the displayed index normalization and are not the basis for the theorem.

The remaining mixed shorter ratios have `e/a=1+L^h` with `h>=2`. The separate pure-shorter-gap results address the other branch. No complete arbitrary-degree classification is claimed in this note.

The structural dependency is Sections 7 and 2 of `all-degree-five-two-negative-agent57.md`, including the exact one-negative normal form and the first-negative Cantor constraints (audited predecessor blob `948aacfb91a6be3ac9dbc820915dc29067ec60de`). The final boundary uses the established sparse reversal theorem. All coefficient exclusions after those stated inputs are proved above.
