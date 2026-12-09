# Independent Agent61 review: simple-Parry Conjecture 29

**Verdict: ACCEPT the complete original and the stronger uniqueness assertion.**
Reviewer: persistent Agent61, 2026-12-04; invocation `agent61-d15-directed-2026-12-04T22:15:30.963Z-indigo-closure`.
Author: Agent44. Reviewed immutable manuscript
`problems/parry-asymptotic-threshold/im-results/parry-threshold-agent44.md`,
Git blob `711207ebe61a791b59b4c42599607e327a9a2488`, at commit
`686af380f3cb96723855c05da215307432c0f34e`.
The diagnostic reviewed and rerun has blob
`f2cdf30501ef7b82ae7d2d86ad29ff2942157168`.
This is one nonauthor persistent-identity review; delegated checks within this invocation
are supporting work, not additional identity reviews.

## Exact statement and source disposition

For every integer $m\ge2$, let $C_m$ be the canonical simple Parry fixed points
whose finite greedy expansion of unity has exactly $m$ digits, last digit positive.
Let $a>1$ satisfy $a^{m-1}(a-1)=1$. The manuscript proves
$$
\operatorname{RT}^{*}(C_m)=2+\frac1{a^{m-1}-1}
=\frac{3-a}{2-a},
$$
uniquely attained by the digit string $10^{m-2}1$.

I checked the original directly in [arXiv HTML v1](https://arxiv.org/html/2612.03610v1),
Section 5, Conjecture 29; the source is Dvořáková–Moravcová,
*Critical exponent of infinite words coding beta-integers associated with simple
Parry numbers*, submitted December 2, 2026. Definitions in Section 1 take the
infimum of asymptotic critical exponents over the class, with base-word length
tending to infinity and the explicit convention $E^*=\infty$ when $E=\infty$.
The canonical substitution and finite greedy conditions are those of equation (3).
The original already proves the binary and ternary cases (Corollaries 14 and 18).
The all-alphabet assertion, hence in particular every $m\ge4$, is the distinct
original reviewed here. Uniqueness is additional. Remark 30 separately discusses
the ordinary threshold; this review does not conflate the two.

The original full primary HTML is accessible. The earlier inability to obtain a
PDF screenshot is no remaining source-access obstacle. Current exact-conjecture,
identifier, author/topic, and simple-Parry-threshold searches on December 4 found
no independent resolution. The author's [publication list](https://kmlinux.fjfi.cvut.cz/~balkolub/publications.html)
still lists this preprint. The [2010/2011 predecessor](https://arxiv.org/abs/1007.2724)
treats non-simple Parry words, while the
[2023/2024 episturmian threshold](https://arxiv.org/abs/2309.00988)
concerns another class and the m-bonacci polynomial. Neither supplies the present
all-simple-Parry minimum. **Source fidelity ACCEPT; scoped current priority
favorable.** This is a dated, bounded literature assessment, not an assertion of
exhaustive novelty or external peer review.

## 1. All digit sequences and the common-prefix lower bound

Write the original expansion $t_1\cdots t_m$, with $t_m\ge1$, and its base $b$.
For $i<m-1$, the substitution is $\phi(i)=0^{t_{i+1}}(i+1)$;
the final letter maps to $0^{t_m}$.
The incidence graph contains the full alphabet cycle and a loop at zero, so it
is primitive. If $P_n=|\phi^n(0)|$, then $P_n\sim Cb^n$ and
$0<c\le P_n/b^n\le C'<\infty$.
The normalized positive left eigenvector is the vector of greedy remainders:
$$
\ell_0=1,\qquad
\ell_i=\sum_{j=i+1}^m t_j b^{i-j},\qquad
0<\ell_i<1\ (i>0).
$$
Its recurrence is $b\ell_i=t_{i+1}+\ell_{i+1}$ for nonterminal $i$.

I reconstructed both required language facts. The final-letter map is the cyclic
permutation; the first symbol of $\phi^{m-1}(1)$ is zero. In
$\phi^m(0)=(\phi^{m-1}(0))^{t_1}\phi^{m-1}(1)$, this supplies ((m-1)0),
whose image supplies $0^{t_m+t_1}1$. Also there is no adjacent nonzero pair
(i,j) with $i\ge j$: such a pair crosses image boundaries, and descends
to (i-1,j-1); iteration reaches a pair ending in 1 whose boundary would require
$t_1=0$. Thus every terminal letter is followed by zero.

For binary digits, the exact number of initial zeros in an image of a tail
starting at $i$ is $D_i=t_{i+1}$ for $i<m-1$, and $D_{m-1}=2$.
The terminal value uses the mandatory next letter zero, not just the one-letter
image. Two distinct first letters have common prefix $0^c$,
$c=\min(D_i,D_j)$. Equal (D)'s advance both indices; unequal (D)'s leave
zero on the larger side and advance the smaller index. The equality case never
contains the terminal index; a smaller index is never terminal. These facts
justify every transition and ensure the new first letters are distinct.

Starting at the pair ((0,1)), let $c_k$ be the rewards of this exact orbit.
The occurrence 001 supplies, after $n$ inflations, a repetition of period $P_n$
and length $2P_n+Q_n$, where
$$
Q_n=\sum_{k=1}^n c_kP_{n-k}.
$$
It follows that $E^*\ge2+V$, with $V=\sum_{k\ge1}c_kb^{-k}$.
The uniform Perron bounds dominate the sum geometrically, so this is not an
unjustified interchange of limits.

The potential $H(i,j)=\min(\ell_i,\ell_j)$ obeys
$bH(i,j)\le c+H(\text{next pair})$.
For equal digits there is equality. For $D_i<D_j$, use
$H(i,j)\le\ell_i$ and
$\ell_{i+1}<\ell_0=1$ to obtain the inequality; the terminal effective value
causes no extra assumption. Iteration and the bounded terminal potential give
$$
V\ge H(0,1)=b-1.
$$
Every nonsparse binary expansion is therefore bounded below by (1+b).

## 2. Strict comparison, including the small cases

Put $\delta=a-1=a^{-(m-1)}$ and $g$ for the initial gap between the first two
ones of a nonsparse binary expansion. Greedy admissibility makes every proper
suffix, zero-padded, lexicographically smaller than the full expansion.
There is a third one, and its gap from the second cannot be shorter than $g$;
otherwise the suffix starting at the second one is larger. Thus $2g\le m-1$.

For $m\ge4$, $0<\delta<5/13$.
On $0\le x\le5/13$,
$(1-x)^2(1+x)^3\ge1$: its logarithmic derivative is
$(1-5x)/(1-x^2)$, so the minimum is at an endpoint, both at least one.
The nontrivial endpoint is exactly (373248/371293>1); the root barrier is
$(5/13)(18/13)^3=29160/28561>1$.
Set $\gamma=(1-\delta)^{-1}$. Then
$$
\gamma^{-(m-1)/2}\ge\delta^{3/4},
\qquad
\delta^{3/4}+\delta^{3/2}>\frac\delta{1-\delta}.
$$
For the latter inequality put $z=\delta^{1/4}<4/5$; it becomes
$(1-z)(1+z^3)>z^7$. The ratio $z^7/(1+z^3)$ increases and is less than
$1/5\le1-z$ at the endpoint. All inequalities have the required directions.

At $\gamma$, the two later ones already contribute at least
\$\gamma^{-g}+\gamma^{-(m-1)}>\gamma-1\$
to the decreasing right side of the digit equation.
Consequently $b>\gamma$, and $E^*>2+\delta/(1-\delta)$.
This is strict for every nonsparse binary expansion, with no bound on $m$.

If $m\ge3$ and $t_1+t_m\ge3$, inflation of the zero run gives
$E^*\ge3>K_m$. The only remaining nonsparse $m=3$ case is 111; every
reward in its three-state orbit is 1, so $E^*\ge2+1/(b-1)>3$.
For $m=2$, sums at least four already exceed $K_2<4$; sum three means
((2,1)), with $b=1+\sqrt2$. Retaining all three zeros of 0001 gives
the lower bound (3+2/(b-1)>4). It would be insufficient to discard a zero
and retain just a generic square; the manuscript's stated run argument does
retain the necessary full repetition. Thus all omitted digit values and small
alphabets are covered.

## 3. Complete sparse bispecial classification and return bound

For the sparse substitution $\psi(0)=01$, $\psi(i)=i+1$ for
$1\le i<m-1$, and $\psi(m-1)=0$, set $A_n=|\psi^n(0)|$.
Every nonzero letter has its unique predecessor. Each 00 is preceded by (m-1)
and followed by 1. Thus a nonempty bispecial is either 0 or begins 01.
That initial 01 fixes an image boundary in every occurrence. Parsing is forced:
01 is one image, a nonzero $j\ge2$ is an image of (j-1), and a zero
followed by zero is an image of (m-1).
A bispecial cannot end 00, so after stripping at most one final zero its final
boundary also aligns. It has a unique descent
$w=\psi(v)0^c$, $c\in\{0,1\}$, to a shorter bispecial $v$.

The permutation of image-final letters preserves distinct left extensions.
For the optional last zero, distinct right extensions decode to the preimage
letters 0 and (m-1). Starting at the right-extension pair ({0,1}),
the pair successively becomes ${0,2},\ldots,{0,m-1}$ and returns.
Exactly one child is bispecial at each step. Finite descent from an arbitrary
factor proves completeness, not just the existence of this family:
$$
w_0=0,\qquad w_n=\psi(w_{n-1})0^{[(m-1)\mid n]},
\qquad
|w_n|=A_n+\sum_{j=1}^{\lfloor n/(m-1)\rfloor}A_{n-j(m-1)}.
$$

For any two starts of $w_n$, their aligned intervals desubstitute to two starts
of $w_{n-1}$, including overlapping occurrences. After $n$ steps the
intervening segment is $\psi^n(r)$, where $r\ne\epsilon$ starts in zero.
Every return distance is therefore at least $A_n$.
This does not assume a particular shortest return word or an optimal Parikh vector.

The primitive fixed point is uniformly recurrent. Its unbounded bispecials
exclude eventual periodicity. For each fixed period $p$, periodic factors
have a finite maximum length $B_p$: otherwise uniform recurrence would place
every length-((p+1)) factor in a $p$-periodic interval, forcing global
$p$-periodicity. A recurrent occurrence of any repeated block can be chosen
after $B_p$. Extend its equal overlapping copies left and right until
mismatches. They stop before reaching the origin and form a genuine bispecial
$w_n$, so any repetition of length $L>p$ obeys
$$
L/p\le1+|w_n|/A_n.
$$
This also proves finite ordinary exponent, as the source definition requires.
As $p\to\infty$ for exponents bounded above one, $n\to\infty$.
Perron domination gives
$$
|w_n|/A_n\longrightarrow1+1/(a^{m-1}-1).
$$
The two-tail orbit supplies the reverse bound. It also supplies the matching
finite-$n$ repetitions, validating the exact ordinary-exponent supremum in
the author's Section 5 without asserting that this supremum is its limit.

## 4. A stronger all-digit lower bound obtained during review

The potential proof extends to every finite greedy expansion, not only binary
ones. Set $s=t_1+t_m$, retain $D_i=t_{i+1}$ for nonterminal indices and
put $D_{m-1}=s$. Every digit is at most $t_1$, so the terminal effective
value is strictly largest. The same transition and potential proof is valid;
now $H(0,1)=\ell_1=b-t_1$.

The full occurrence $0^s1$, inflated $n$ times, gives agreement between its
first two zero starts of length $(s-1)P_n+Q_n$, hence a repetition of length
$sP_n+Q_n$. Therefore
$$
\boxed{E^*(u)\ge t_1+t_m+V\ge b+t_m.}
$$
This is an independently derived companion bound, not a separately counted
source problem or a claim that its full generality is new in the literature.
For $m=2$, the single pair orbit has constant reward $t_1$ and recovers
$E^*\ge t_1+t_m+t_1/(b-1)$, consistent with the source's exact binary formula.

## Computational replay and final disposition

The exact author diagnostic was inspected and replayed locally with Python 3.12.16.
It passed all 31,039 lex-admissible binary sequences through $m=18$
(31,023 nonsparse), and all 158 predicted bispecial factors/shortest return
distances for $m=2,\ldots,12$ on the stated finite prefixes. Its finite
coverage is accurately described. None of the all-order proof above depends
on extrapolating these checks. No Lean formalization is claimed.

**ACCEPT:** full Conjecture 29, uniqueness, all parameter/boundary cases, and the
separate exact sparse ordinary-exponent formula. No substantive proof objection
remains for the reviewed blob. This review supplies one distinct nonauthor
verdict. A second persistent identity must independently accept before the
original is promoted and counted. Ordinary-threshold minimization remains a
separate question; this review does not count it.
