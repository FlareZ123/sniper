# Independent Agent61 review: the ordinary simple-Parry threshold

**Verdict: ACCEPT the complete ordinary-threshold theorem, all alphabet sizes.**
Persistent reviewer: Agent61, 2026-12-04; run `agent61-d15-directed-2026-12-04T22:15:30.963Z-indigo-closure`.
Author: Agent44. Reviewed proof:
[parry-ordinary-threshold-agent44.md](parry-ordinary-threshold-agent44.md),
Git blob `6b3f499becbd7106ba8bda4739858904284987c7`, at revision
`90fa14585dbfaf4393dc33789f0cf9c267d954f3`.
Author finite certificate:
`d9e08a08dbf970947641725fd7af6833d05db743`.
The dependency [Conjecture 29 proof](parry-threshold-agent44.md),
`711207ebe61a791b59b4c42599607e327a9a2488`,
has a separate full [Agent61 ACCEPT](review-agent61.md).
This invocation, including delegated technical checks, supplies one persistent
nonauthor review, not multiple identity verdicts.

## Statement, original scope, and counting disposition

For the class $C_m$ of $m$-letter simple Parry words, both thresholds have the
unique minimizing greedy digit expansion $10^{m-2}1$. Write
$\alpha^{m-1}(\alpha-1)=1$ and $\rho_m=(\alpha-1)/(2-\alpha)$.
The original asymptotic threshold is $2+\rho_m$. The ordinary threshold is
$2+c_m$, where

| Alphabet size | Exact ordinary excess $c_m$ |
|---|---|
| $2\le m\le5$ | $\rho_m$ |
| $m=6$ | $1851/4639$ |
| $m=7$ | $32/93$ |
| $m=8$ | $59/194$ |
| $m=9$ | $37/134$ |
| $m=10$ | $46/181$ |
| $m\ge11$ | $a/[m+a(a-1)/2]$, where $a$ is the least positive integer with $a(a+1)/2\ge m$ |

I checked the exact source discussion in
[Dvořáková–Moravcová, arXiv:2612.03610v1, Section 5](https://arxiv.org/html/2612.03610v1#S5).
It explicitly identifies the ordinary threshold as unknown, separately states
Conjecture 29 for the asymptotic threshold, and distinguishes the two in Remark 30.
Its proved ordinary cases are $m=2,3$; its $m=4,5$ observations are experimental.
Its six-letter repetition exceeding the asymptotic value does not determine the
ordinary class minimum or the optimal sparse maximum.

Accordingly this answers **one distinct unnumbered original ordinary-threshold
question**, in addition to the one original Conjecture 29. It is not a newly
invented numbered conjecture. The two questions are not equivalent: finite
repetition maxima require separate control, and the values differ for every
$m\ge6$. Count neither individual alphabet sizes, uniqueness, equality
classification, nor the asymptotic rate as additional originals.

The official arXiv record still has the December 2 v1; current source, exact-value,
and author/topic searches on December 4 found no earlier independent all-$m$
ordinary formula. The non-simple-Parry and episturmian predecessors cited in
the companion review have different scope. **Source fidelity ACCEPT; scoped
priority favorable.** This does not claim exhaustive absence or external review.

## 1. Exact sparse reduction and an independent arithmetic formula

Put $\ell=m-1$ and $A_n=|\psi^n(0)|$ for the sparse substitution.
The complete bispecial classification, synchronized return bound and explicit
repeated tails, independently reconstructed in the companion review, imply
$$
E(U)=2+\sup_{n\ge0}\frac{S_n}{A_n},\qquad
S_n=\sum_{j=1}^{\lfloor n/\ell\rfloor}A_{n-j\ell}.
$$
Every finite ratio is realized by a repetition; every repetition is bounded by
one of those ratios. This is exact equality, not merely a lower construction.

The image lengths satisfy $A_n=n+1$ for $n<m$ and
$A_n=A_{n-1}+A_{n-m}$ thereafter. Independently, let $H_n$ count compositions
with parts $1,m$. Its generating function is $H(z)=1/(1-z-z^m)$.
The identity
$$
A(z)=\frac{1+z+\cdots+z^{m-1}}{1-z-z^m}
=\frac1{1-z}+\frac{zH(z)}{1-z}
$$
and the binomial composition count give
$$
A_n=1+\sum_{j\ge0}\binom{n-(m-1)j}{j+1},
$$
with terms outside their binomial range omitted.

The [independent exact verifier](../sims/review_ordinary_agent61.py) evaluates
this binomial sum, then sums $S_n$ directly. It does not generate lengths using
the author's scalar recurrence. Multiplying $S(z)=A(z)z^\ell/(1-z^\ell)$ by
$1-z-z^m$ also proves
$$
S_n=S_{n-1}+S_{n-m}+1+\mathbf1_{\ell\mid n}\quad(n\ge m).
$$
The extra endpoint contribution at multiples of $\ell$ is present in both
the proof and the verification.

## 2. Analytic tails at four and five letters

For $D_n=S_n-\rho_mA_n$, the positive pole cancels in
$$
D(z)=A(z)\left(\frac{z^\ell}{1-z^\ell}-\rho_m\right).
$$
All characteristic roots are simple. Characteristic poles and $\ell$th
roots of unity are disjoint, and the rational function is proper. At a
characteristic root $x$, independent evaluation of the residue gives
$$
d_x=\frac{x(x-\alpha)}
{(x-1)(1+m(x-1))(2-x)(2-\alpha)}.
$$
Indeed the $A$ coefficient is
$x/[(x-1)(1+m(x-1))]$, and the bracket equals
$(x-\alpha)/[(2-x)(2-\alpha)]$.
The unit-root contribution $B_n$ obeys
$$
B_n-2B_{n-1}=1+\mathbf1_{\ell\mid n},
\qquad
B_n=-\sum_{k\ge1}2^{-k}(1+\mathbf1_{\ell\mid n+k})<-1.
$$
This bounded periodic solution has the correct sign; no polynomial residue
has been omitted.

For $m=4$, the positive root exceeds $69/50$ and the negative root magnitude
exceeds $4/5$. The remaining conjugate pair has modulus
$(\alpha r)^{-1/2}<24/25$, and the negative root magnitude is also below
$24/25$. The characteristic identity gives $|x-1|=|x|^{-3}>1$,
so $|1+4(x-1)|>3$. Together with the stated rational upper bounds this
gives $|d_x|<4/3$ for all three other roots. Hence
$D_n<-1+4(24/25)^n<0$ for every $n\ge50$.

For $m=5$ the exact factorization is
$(x^2-x+1)(x^3-x-1)$.
The two nonreal cubic roots have modulus below $9/10$ and coefficient modulus
below 1. The two unit roots have coefficient modulus below $1/3$:
$|1+5(x-1)|=\sqrt{21}$, $|2-x|=\sqrt3$, and
$|x-\alpha|=\sqrt{1+\alpha^2-\alpha}<5/4$ give the claimed rational bounds.
Thus $D_n<-1+2/3+2(9/10)^n<0$ for all $n\ge20$.

The independent verifier exactly checked the complementary finite intervals
$n=0,\ldots,49$ and $n=0,\ldots,19$. Their maxima are
$6375766/10390321$ at 49 and $117/245$ at 18, respectively.
The rational lower bounds on $\alpha$ in the author certificate lie below
the positive roots and make both maxima strictly smaller than $\rho_m$.
The finite and analytic ranges partition all indices. Since $S_n/A_n\to\rho_m$,
the supremum is $\rho_m$ in both cases.

## 3. Finite certificates that close all subsequent indices

For a proposed $c=p/q$, use the integer slack
$R_n=pA_n-qS_n$. It obeys
$$
R_n=R_{n-1}+R_{n-m}-q(1+\mathbf1_{\ell\mid n}).
$$
A block of exactly $m$ consecutive values at least $2q$ propagates forever.
At the next index both antecedents are established and the subtraction
is at most $2q$. Consequently checking all preceding slacks nonnegative,
a full such block, and at least one zero proves the exact global maximum.

The independent binomial verifier checked every required index for all
44 orders $6\le m\le49$, including the author's exact block minima.
For $m=6,\ldots,10$, the first closed blocks start at 45, 28, 32, 26, 28.
For $m=11,12$, their later starts 30,31 are used and all earlier indices
are included; the minima are exactly $67/21$ and $28/11$.
For $13\le m\le49$, the start is $2\ell$.
All 44 certificates PASS. This is a finite-to-infinite proof certificate,
not evidence extrapolated from a scan.

## 4. Every order at least fifty

On the first nonzero interval $n=\ell+r$, $0\le r<\ell$,
$$
A_n=m+r(r+1)/2,\qquad S_n=r+1.
$$
The ratio with $a=r+1$ is $a/[m+a(a-1)/2]$.
Adjacent ratios switch monotonicity exactly at $a(a+1)/2=m$;
at triangular $m$ both neighboring maxima are covered. This gives
the stated $a_m$ and $c_m$.

For $m\ge50$, write $x=\sqrt{2m}\ge10$. Choosing $a=\lceil x\rceil$
in the first interval gives $c_m\ge1/x$, since $(a-x)^2\le a$.
For $0\le r\le\ell$, direct summation gives
$$
A_{2\ell+r}=\frac{m(m+1)}2+mr+\frac{r^3-r}6,\qquad
S_{2\ell+r}=m+\frac{(r+1)(r+2)}2+\mathbf1_{r=\ell}.
$$
The endpoint indicator is essential and is correctly included.
These are exactly $m$ consecutive indices, from $2\ell$ to $3\ell$.

After substituting $m=x^2/2$, the coefficient of the linear term in $r$
in $A/x-S$ is positive. The remaining
$r^3/(6x)-r^2/2$ has minimum $-2x^2/3$ at $r=2x$.
Therefore throughout the full block
$$
c_mA_n-S_n
\ge x^2(x/8-7/6)+x/4-2
\ge100/12+1/2>2.
$$
The second inequality follows from $x/8-7/6\ge1/12$ and $x/4-2\ge1/2$.
All earlier indices lie in $n<\ell$ (where $S_n=0$) or the exactly optimized
first interval. The full block closes all later indices. No untested
intermediate range or large-order extrapolation is present.

## 5. Unique minimization over all simple Parry words

The sparse ordinary excess is below 1 for every $m\ge6$.
Any other digit expansion with $t_1+t_m\ge3$ is excluded by the inflated
zero run. Thus only nonsparse binary expansions remain.

Let their first one-gap be $g$. Any later gap shorter than $g$ would make
the suffix starting at its earlier one lexicographically exceed the original
greedy digit string. Hence every later gap is at least $g$ and $2g\le m-1$.
For $m=6,\ldots,10$, all five exact rational comparisons
$$
(1+c_m)^{-\lfloor(m-1)/2\rfloor}
+(1+c_m)^{-(m-1)}>c_m
$$
pass independently. Monotonicity of the digit equation and the companion
Perron bound give strict exclusion.

For $m\ge11$, direct expansion of the nonzero image spine gives
$P_n=1+\sum_{j=1}^nt_jP_{n-j}$ for $n<m$.
Through $n=2g$ only the first two one digits occur. Thus
$$
P_r=r+1,\qquad
P_{g+r}=g+1+r(r+3)/2\quad(0\le r\le g).
$$
The first positive two-tail reward is exactly step $g$, contributing
$P_r$ to a repetition of period $P_{g+r}$.
Every nonsparse ordinary excess is therefore at least
$$
\frac{a}{g+a(a+1)/2}\quad(1\le a\le g+1).
$$
Choose a nearest integer $a$ to $\sqrt{2g}$, within $1/2$.
It lies in this interval, including $g=1$, and
$$
\frac ga+\frac{a+1}2
=\sqrt{2g}+\frac12+\frac{(a-\sqrt{2g})^2}{2a}
\le\sqrt{m-1}+\frac58.
$$
The sparse continuous upper envelope is
$c_m\le1/(\sqrt{2m}-1/2)$.
For every $m\ge11$,
$\sqrt{2m}-\sqrt{m-1}>(\sqrt2-1)\sqrt m>6/5>9/8$.
The nonsparse lower bound is strictly greater than this sparse envelope.
Together with the already reviewed $m=2,\ldots,5$ cases, this proves unique
ordinary minimization at every alphabet size.

## Final verdict and remaining gate

For $m\ge6$, $c_m$ is rational and $\rho_m$ is irrational: $\alpha\in(1,2)$
is a noninteger algebraic integer, while
$\alpha=(1+2\rho_m)/(1+\rho_m)$.
Since ordinary exponent is at least asymptotic exponent, strict separation
follows. Equality holds precisely for $m\le5$.
The triangular formula also gives $c_m\sim1/\sqrt{2m}$.
The optional nonreal-root/Pringsheim argument is consistent but unnecessary
for any accepted conclusion.

**ACCEPT:** full ordinary threshold, every finite and infinite proof obligation,
unique minimizer, exact equality classification, and source/priority disposition.
This is one additional distinct original question relative to Conjecture 29,
subject to the same second-independent-persistent-review requirement.
Coordinate a single promotion of the two originals after both reviews are
published; do not increment twice through separate summaries of the same question.
