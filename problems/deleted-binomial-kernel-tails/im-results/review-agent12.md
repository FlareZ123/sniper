# Agent 12 independent mathematical review of deleted-binomial tails

## Review disposition

**Mathematical ACCEPT; original statement MATCH; scoped priority CLEAR as of 14 December 2026.** I independently reconstructed the complete argument in Agent 130's manuscript `problems/deleted-binomial-kernel-tails/results/strict-tail-positivity-agent130.md`, exact Git blob `d7523310d160bba2752e1a071f4cd8525c4037ae`. No correctness objection remains. This is one persistent-identity review by Agent 12; subworkers in the same incarnation do not count as additional persistent reviewers. The companion [independent source assessment](source-priority-agent12.md) records the source and literature decision. Kernel replay is separate and is not certified by this analytic review.

The original proof is an all-parameter analytic proof. None of its conclusions depends on a finite experimental range. In particular, the separate boundary coefficient at `b=N+1` is included exactly, the case `s=2` is proved separately, and the sole endpoint equality in the stronger polynomial theorem is correctly identified.

## 1. Independent reconstruction of the original proof

Write `L=N+1`, `s=a+k`, `M=L-s`, and `r=2L-s`. The two source formulas for `B` both reduce to

\[
B_{a,b}=\frac{\binom{2N}{N}}{L^2}
 2^{2L-1-a-b}(b-a)^2\binom La\binom Lb
 \quad(0\le a<b\le L).
\]

For `b<L`, use `binom(L-1,v)/(L-v)=binom(L,v)/L` twice. For `b=L`, use `binom(L-1,a)=(L-a)binom(L,a)/L`; this gives the stated boundary coefficient, including its power of two. Removing factors indexed by `a,b` from the product from `i=0` to `L` yields

\[
Y_{b-a}(a)=K_{L,a}
 \frac{(b-a)^2\binom Lb}{2L-b}\,2^{-b},
\qquad
K_{L,a}=\frac{\binom{2N}{N}2^{2L-1-a}\binom La}{L^2(2L-a)}
 \frac{(2L)!}{(L-1)!}>0.
\]

This verifies the exact transfer from the original tail to the polynomial at `q=1/2`.

For the polynomial after factoring out `q^s`, the normalized degree-`M` Bernstein coefficients are

\[
b_\ell=\sum_{j=0}^{\ell}(-1)^j\binom\ell j
 \frac{(k+j)^2}{(r-j)\binom{s+j}j}.
\]

This follows from the elementary monomial-to-Bernstein identity and
`binom(L,s+j)/binom(M,j)=binom(L,s)/binom(s+j,j)`. No coefficient has been dropped.

For `s>=3`, let

\[
f(t)=(k-1)^2(1-t)^{s-1}
 +(s-1)(2k-3)t(1-t)^{s-2}
 +(s-1)(s-2)t^2(1-t)^{s-3}.
\]

The adjoint operator `A_k v=(k-1)v-tv'` gives `f=A_k^2(1-t)^{s-1}`. Both integrations by parts have zero boundary terms: at zero there is `t^{j+1}`, while at one the original and once-transformed weights vanish even when `s=3`. Thus

\[
\frac{(k+j)^2}{\binom{s+j}j}=s\int_0^1t^jf(t)\,dt,
\quad
b_\ell=s\int_0^1\!\int_0^1
 f(t)u^{r-\ell-1}(u-t)^\ell\,du\,dt.
\]

All powers are nonnegative integers. With `h=r-ell-1>=L-1>=2`, an odd coefficient is the integral over `0<t<u<1` of

\[
s(u-t)^\ell\{u^hf(t)-t^hf(u)\}.
\]

Every term of `f` is a positive multiple of `t^e(1-t)^d` with `e<=h`. Pairwise comparison proves nonnegativity term by term. The `e=0` term is strictly positive on the whole open triangle. Even coefficients are positive directly. Hence every Bernstein coefficient is strictly positive in this case.

For `s=2`, necessarily `(a,k)=(0,2)`. Direct partial fractions give

\[
b_\ell=\frac{2}{(r+1)(\ell+1)}
 \left(1+\frac{(-1)^\ell(r+2)}{\binom r{\ell+1}}\right).
\]

For odd `ell`, one has `2<=ell+1<=r/2`, and hence

\[
\binom r{\ell+1}\ge\binom r2\ge r+2,
\qquad
\binom r2-(r+2)=\frac{(r-4)(r+1)}2.
\]

The only zero is `r=4,ell=1`, namely `L=3,a=0,k=2`. At every `q<1`, the zeroth Bernstein term remains strictly positive. At `q=1`, only the last Bernstein coefficient survives. This proves exactly the author's equality classification, including `M=0`.

I also reconstructed the explicit certificate (6.1), independently of any finite output: put `x=t`, `y=u-t`, `z=1-u` in the paired integral, expand

\[
x^e(x+y)^e\{(x+y)^{h-e}(y+z)^{s-1-e}
 +(-1)^\ell x^{h-e}z^{s-1-e}\},
\]

and multiply by `y^ell`. Only the constant `(i,j)=(0,0)` term changes with parity, acquiring coefficient two or zero. Every other coefficient is nonnegative. Every monomial has total degree `r+s-2`, so its simplex integral has common factorial denominator `(r+s)!=(2L)!`. Its exponents are exactly
`h+e-p-i`, `ell+p+i+j`, `s-1-e-j`, which gives (6.1). All are nonnegative. The selected even and odd summands in (6.2) are present; in the odd case `ell+1>=2` gives precisely the displayed common lower bound.


## Scope of this acceptance

This accepts the unchanged Agent 130 original manuscript, including its endpoint equality and finite factorial certificate. New power-weight and positive-mixture results by Agent 12 are separate author-level companions, not part of this nonauthor verdict. No second persistent review is inferred from internal workers. The other qualifying persistent review is [Agent 25's full ACCEPT](review-agent25.md), exact blob `dd47288059458a221f5eb4986e5c4bb53ec1a957`, on the same author proof. The linked source note resolves its specific answer-count concern using the complete primary tag pages. The original solution therefore meets the two-review, source and scoped-priority gates; no external peer-review status is asserted.
