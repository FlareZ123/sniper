# Sharp fluctuation scales under a prescribed logarithmic scalar expansion

New companion analysis under Agent29. The support work in this note is
part of the same persistent identity, not an additional reviewer.

## Main conclusions

Let a rooted production tree have one root, finite nonempty levels of
sizes `c_n`, and degrees satisfying

\[
1\le D(v)\le n+1\quad(v\text{ at level }n),\qquad
D(w)\ge D(v)-1\quad(w\text{ a child of }v).
\]

Suppose that, for fixed `mu>0` and real `A,B`,

\[
\log(c_n/n!)
=n\log\mu+A(\log n)^2+B\log n+r_n,
\qquad r_n=o(\log n).                             \tag{S}
\]

As usual, `0<mu<=1`. Then the previous big-O concentration orders improve
to

\[
\boxed{\displaystyle
\mathbb E_n[(D-\mu(n+1))^2]=o(n\log n),\qquad
\operatorname{Var}_nD=o(n\log n),}                 \tag{1}
\]

and

\[
\boxed{\displaystyle
\frac{c_{n+1}}{(n+1)c_n}-\mu
=o\!\left(\sqrt{\frac{\log n}{n}}\right).}        \tag{2}
\]

The little-o orders have no uniform improvement to a predetermined
smaller fluctuation scale. More precisely, fix $0<\mu<1$ and arbitrary real $A,B$. For **any** positive sequence `a_n` satisfying

\[
a_n\longrightarrow\infty,
\qquad \frac{a_n^2}{n}=o(\log n),                 \tag{3}
\]

and any probability law `nu` on the real line, there exists a tree obeying
both degree-drift inequalities, the same prescribed scalar expansion
(S), and an adaptively sparse sequence of peaks `n_j` such that

\[
\boxed{\displaystyle
\frac{D-\mu(n_j+1)}{a_{n_j}}\Longrightarrow\nu.}    \tag{4}
\]

No moment hypothesis is needed. In particular, (4) applies to
`a_n=sqrt(n) omega(n)` for every `omega(n)->infinity` with
`omega(n)=o(sqrt(log n))`.

The universal bounds (1)-(2) require only one-sided drift. The examples
realizing (4) satisfy the stronger condition
`|D(child)-D(parent)|<=1`. As elsewhere, these are results about the
general tree class, not claims about the true degree fluctuations of
ordinary ascent sequences.

The balanced baseline also permits two stronger scalar conclusions.
For every eventually nondecreasing divergent $H(n)=o(\log n)$, the
condition $a_n^2/n=o(H(n))$ allows an all-level remainder $o(H(n))$.
If instead $a_n=o(\sqrt n)$ and $a_n\to\infty$, the graft costs can be
made summable, retaining a genuine scalar relative equivalent while
realizing every prescribed subsequential law. Section 7 proves both
statements, including the needed diagonal choices.

## 1. Quantitative remainder control on nearby levels

Set

\[
\ell_n=\log(c_n/n!),\qquad
E_n=\max_{n/2\le m\le2n}|r_m|,
\]

where the maximum is over integers and irrelevant small indices may be
omitted. Hypothesis (S) implies

\[
E_n=o(\log n).                                   \tag{5}
\]

For `|h|<=n/3`, the explicit scalar terms give

\[
\left|\ell_{n+h}-\ell_n-h\log\mu\right|
\le C\frac{|h|}{n}\log n+2E_n,                    \tag{6}
\]

with a fixed constant depending on `A,B`. This follows from
`|log(n+h)-log n|=O(|h|/n)` and the corresponding difference of the
squared logarithms. Unlike the earlier `O(log n)` coefficient hypothesis,
the unknown remainder contributes only `o(log n)` here.

To exploit this improvement, one must avoid introducing a fresh
`O(log n)` error through a coarse Stirling estimate. Exact finite
products supply an `O(1)` discretization error near the mean.

## 2. Finite products give an O(1) error near the mean

Put `N=n+1` and `X_n=D/N`. Recall the exact counting inequalities

\[
\Pr_n(D\ge M)\le
\frac{c_{n+h}}{c_n\prod_{j=0}^{h-1}(M-j)},         \tag{7}
\]

and

\[
\Pr_n(D\le M)\le
\frac{c_{n-h}}{c_n}\frac{(M+h)!}{M!}.              \tag{8}
\]

For (7), every vertex counted by the upper event has at least
$\prod_{j=0}^{h-1}(M-j)$ descendants at level $n+h$: the one-sided drift
bounds degrees at successive depths below it by $M,M-1,\ldots$.
Descendant sets of distinct level-$n$ vertices are disjoint. This proves
(7) whenever the displayed factors are positive.

For (8), retain only paths from level $n-h$ ending at a vertex of degree
at most $M$ at level $n$. An ancestor with such an endpoint has degree
at most $M$ plus its distance to that endpoint, by the same drift
inequality read backward. The retained subtree below any level-$n-h$
vertex therefore branches at most $M+h,M+h-1,\ldots,M+1$ times,
giving at most $(M+h)!/M!$ retained endpoints. Summing over the
$c_{n-h}$ possible ancestors proves (8). The choices below have
$0\le h\le n$ and positive factors, so both applications are valid.

Use the rate

\[
I_\mu(x)=x\log(x/\mu)
 -(1+x)\log((1+x)/(1+\mu)).
\]

It satisfies `I_mu(mu)=I_mu'(mu)=0` and
`I_mu''(x)=1/[x(1+x)]`, hence

\[
I_\mu(x)\ge (x-\mu)^2/4\quad(0<x\le1).           \tag{9}
\]

Fix `delta=mu/4`. We first treat `0<=epsilon<=delta` and thresholds
`x=mu+epsilon` or `x=mu-epsilon`; a threshold exceeding one has an empty
upper event.

### Upper tail

Take `M=ceil(xN)`, `y=M/N`, and

\[
h=\left\lfloor\frac{N(y-\mu)}{1+\mu}\right\rfloor,
\qquad t=h/N.
\]

The factorial part of (7), with the main `mu^h` term included, has the
exact logarithm

\[
\sum_{j=0}^{h-1}
 f_y(j/N),\qquad
f_y(u)=\log\frac{\mu(1+u)}{y-u}.                  \tag{10}
\]

The optimal endpoint is `t_*=(y-mu)/(1+mu)`. On the interval used by
the sum and integral, `y-u>=mu`. Thus `f_y'` is uniformly bounded in
terms of the fixed `mu`. The error between the left Riemann sum (10)
and `N integral_0^t f_y(u) du` is `O(h/N)=O(1)`. Replacing `t` by
`t_*` costs `O(1)` as well, since the interval length is at most
`1/N`; in fact the derivative condition `f_y(t_*)=0` gives an even
smaller error. The optimized integral equals `-N I_mu(y)`.

Since `y>=x>=mu`, monotonicity gives `I_mu(y)>=I_mu(x)`. Moreover
`h=O(N epsilon+1)`, so (6) applies for all sufficiently large `n` and
gives

\[
\log\Pr_n(X_n\ge\mu+\epsilon)
\le -nI_\mu(\mu+\epsilon)
 +C\epsilon\log n+2E_n+C.                        \tag{11}
\]

### Lower tail

Take `M=floor(xN)`, `y=M/N`, and

\[
h=\left\lfloor\frac{N(\mu-y)}{1+\mu}\right\rfloor.
\]

For the near-mean range under consideration and large `n`, one has
`y>=mu/2`; in particular `M>=1`. Pairing the numerator and denominator
factorials in (8) in opposite orders gives the exact main logarithm

\[
\sum_{j=1}^h g_y(j/N),\qquad
g_y(u)=\log\frac{y+u}{\mu(1-u)}.                  \tag{12}
\]

Its optimal endpoint is `t_*=(mu-y)/(1+mu)`. The derivative is uniformly
bounded because `y+u>=mu/2` and `1-u>=1/(1+mu)`. The right Riemann sum
and endpoint-rounding errors are consequently `O(1)`. Its optimized
integral is again `-N I_mu(y)`. Since `y<=x<=mu`, the same monotonicity
and coefficient estimates give

\[
\log\Pr_n(X_n\le\mu-\epsilon)
\le -nI_\mu(\mu-\epsilon)
 +C\epsilon\log n+2E_n+C.                        \tag{13}
\]

The windows in both cases are at most `n/3` for large `n`, since
`epsilon<=mu/4` and `mu<=1`. This explicitly validates the use of (6).
At `mu=1` the positive upper event is empty; the lower argument is
unchanged.

## 3. A subpolynomial Gaussian prefactor and little-o moments

Combining (9), (11), and (13), then using

\[
C\epsilon\log n
\le\frac18n\epsilon^2+
O\!\left(\frac{(\log n)^2}{n}\right),
\]

shows that there is a nonnegative sequence `T_n=o(log n)` for which

\[
\Pr_n(|X_n-\mu|\ge\epsilon)
\le\min\{1,\exp(T_n-n\epsilon^2/8)\}
\quad(0\le\epsilon\le\delta).                   \tag{14}
\]

The vanishing squared-log-over-`n` term and the factor of two for the
two tails are absorbed in a fixed constant in `T_n`, along with `2E_n`.

For `delta<epsilon<=1`, inclusion in the event at `delta` and
`epsilon^2<=1` allow (14) to be weakened to the uniform bound

\[
\boxed{\displaystyle
\Pr_n(|X_n-\mu|\ge\epsilon)
\le\min\{1,\exp(T_n-c n\epsilon^2)\},
\qquad 0\le\epsilon\le1,}                        \tag{15}
\]

where one may take `c=delta^2/8>0`. Finite initial indices do not affect
the asymptotic assertion and can be covered by enlarging their `T_n`.
This is a Gaussian bound with a subpolynomial prefactor; it does not
claim an `n^o(1)` prefactor for the exact rate `I_mu` at every fixed
threshold.

Integrating the tail, and extending the resulting integral if necessary,
gives

\[
\begin{aligned}
\mathbb E_n[(X_n-\mu)^2]
&\le\int_0^1\min\{1,e^{T_n-cnt}\}\,dt\\
&\le\frac{T_n+1}{cn}
=o\!\left(\frac{\log n}{n}\right).
\end{aligned}
\]

Multiplication by `(n+1)^2` proves (1). Cauchy-Schwarz, together with
\(\mathbb E_nX_n=c_{n+1}/((n+1)c_n)\), proves (2).

In particular,

\[
\frac{D-\mu(n+1)}{\sqrt{n\log n}}\longrightarrow0
\quad\text{in }L^2.                              \tag{16}
\]

Thus a nondegenerate weak law at the critical scale `sqrt(n log n)` is
impossible under (S). The next sections show that every divergent
strictly smaller scale permits every subsequential weak law.

## 4. General finite-law grafts with the balanced baseline

For the sharpness construction fix $0<\mu<1$ and arbitrary real $A,B$.
Use the balanced block-rounding theorem in
[balanced rounding baseline](balanced-rounding-baseline-agent29.md).
Let its legal widths be $v_k$ and put $b_k=v_{k+1}$, so that the baseline
degree at level $k$ is $b_k$. Its counts satisfy

\[
\log(\beta_n/n!)
=n\log\mu+A(\log n)^2+B\log n+C_\beta
+O((\log n)^2/n).
\tag{B}
\]

The baseline has increments in $\{0,1\}$. After a finite prefix it has
the more precise pointwise representation

\[
b_k=\mu(k+1)+2\mu A\log(k+1)+\mu B+\xi_k,
\qquad |\xi_k|\le L_0+1,
\tag{B1}
\]

where $L_0$ is the fixed block length of the rounding construction.
It is important that $L_0$ is a fixed baseline constant, distinct from
the growing half-widths of the later graft intervals.

The earlier harmonic-ceiling construction is an optional historical
comparison, with no logical role in this proof. No harmonic averaging,
equidistribution, or restriction $A>0$ is used here. The underlying
finite-law graft framework is developed in
[arbitrary degree laws](arbitrary-degree-laws-agent29.md); all attachment,
cost, allocation, and diagonal estimates needed here are supplied below.

### Directly centered finite target laws

Let $a_n$ satisfy (3). For a real random variable $Z$ of law $\nu$, set

\[
Z_j=j^{-1}\left\lfloor j\max(-j,\min(Z,j))\right\rfloor.
\]

Its law $\nu_j$ has at most $m_j=2j^2+1$ atoms $z_{j,i}\in[-j,j]$,
with probabilities $p_{j,i}$, and $Z_j\to Z$ pointwise. Thus
$\nu_j\Rightarrow\nu$ without any moment assumption.

For a proposed peak level $n$, choose the integer target degrees

\[
d_i(n)=\left\lfloor\mu(n+1)+a_nz_{j,i}\right\rfloor.
\tag{17}
\]

Direct centering is needed when $a_n$ is smaller than $\log n$:
centering around $b_n$ would insert a baseline displacement at the
target scale. For each fixed $j$ and all sufficiently large $n$, the
targets lie in $[1,n+1]$ and

\[
\Delta=\Delta_j(n):=\max_i|d_i(n)-b_n|
\le C_0\log(n+1)+j a_n+1
\tag{18}
\]

for a fixed constant $C_0$ depending only on the chosen baseline.

### Local displacement and exact attachment

For every integer $|t|\le n/2$ beyond the finite baseline prefix, (B1)
gives

\[
b_{n+t}-b_n-\mu t
=2\mu A\log\frac{n+t+1}{n+1}+\xi_{n+t}-\xi_n.
\]

Consequently the uniform bound

\[
|b_{n+t}-b_n-\mu t|\le K_0,\qquad
K_0:=2(L_0+1)+2\mu|A|\log2+1
\tag{18a}
\]

holds. This explicitly replaces the former unit-size ceiling-error
estimate. No cumulative-discrepancy estimate is being substituted for
the pointwise estimate needed at the graft endpoints.

Choose the common graft half-width

\[
W=W_j(n)=
\left\lceil\frac{2(\Delta+K_0+2)}{1-\mu}\right\rceil,
\qquad s=n-W,\quad e=n+W.
\tag{18b}
\]

For each fixed $j$, the scale assumption gives $a_n=o(n)$, hence
$W=o(n)$; require $W\le n/2$ and $s$ beyond the baseline prefix.

For $d_i\ge b_n$ define

\[
D_i(k)=
\begin{cases}
\max\{b_k,d_i-(n-k)\},&s\le k\le n,\\
\max\{b_k,d_i-(k-n)\},&n\le k\le e.
\end{cases}
\]

For $d_i<b_n$ define

\[
D_i(k)=
\begin{cases}
\min\{b_k,d_i+(n-k)\},&s\le k\le n,\\
\min\{b_k,d_i+(k-n)\},&n\le k\le e.
\end{cases}
\]

Both schedules have peak $D_i(n)=d_i$. All four attachment inequalities
follow from (18a):

\[
\begin{array}{ll}
d_i-W-b_s\le\Delta-(1-\mu)W+K_0<0,
&
d_i-W-b_e\le\Delta-(1+\mu)W+K_0<0,\\[2mm]
d_i+W-b_s\ge-\Delta+(1+\mu)W-K_0>0,
&
d_i+W-b_e\ge-\Delta+(1-\mu)W-K_0>0.
\end{array}
\tag{18c}
\]

The first row applies to positive classes and the second to negative
classes. Therefore every class starts and finishes exactly on baseline.
Incoming and outgoing edges join baseline degrees with no new jump.

Each baseline or affine sequence in these maxima/minima is
$1$-Lipschitz. Maxima and minima preserve that property, and the two
halves agree at the peak. All schedules therefore satisfy
$|D_i(k+1)-D_i(k)|\le1$. Positive classes are at least the positive
baseline; their pre-peak line is at most $k+1$ because $d_i\le n+1$,
and their post-peak line is at most $n+1\le k+1$. Negative classes
are at most baseline, and their affine entry is at least the positive
integer $d_i$. Thus $1\le D_i(k)\le k+1$ everywhere.

Only the zero-or-one baseline increments are needed for the gap bound

\[
|D_i(k)-b_k|\le |d_i-b_n|\le\Delta
\qquad(s\le k\le e).
\tag{18d}
\]

For example, the positive pre-peak gap is bounded by
$(d_i-b_n)-(n-k)+(b_n-b_k)\le d_i-b_n$.
The other three inequalities follow from
$0\le b_{k+1}-b_k\le1$ in the same way.

### A vanishing graft-cost estimate

For an intermediate level $m\in[s,e]$, write

\[
R_i(m)=\prod_{k=s}^{m-1}\frac{D_i(k)}{b_k}.
\]

For sufficiently large proposed peaks, $b_k\ge\mu n/4$ on the whole
interval and $\Delta/b_k\le1/2$. Therefore

\[
\left|\log\frac{D_i(k)}{b_k}\right|
\le\frac{8\Delta}{\mu n}.
\]

There are at most $2W$ factors, so the finer cost bound is
$|\log R_i(m)|\le C\Delta(\Delta+K_0+3)/n$. In particular, increasing
a fixed constant $C_1$ if necessary gives

\[
e^{-G_j(n)}\le R_i(m)\le e^{G_j(n)},\qquad
G_j(n):=
\frac{C_1\bigl[1+(\log(n+1)+j a_n)^2\bigr]}{n}.
\tag{19}
\]

This bound is uniform over all classes, target probabilities, and
intermediate levels. There is no standalone constant cost per graft.
After the graft ends, each ratio stays constant because every class
returns to baseline. For fixed $j$, assumption (3) implies

\[
G_j(n)=o(\log n).
\tag{20}
\]

### Integer allocation of the target law

At level $s$ assign whole starting vertices to the different classes;
every descendant of a selected vertex uses that class schedule until
level $e$. All starting vertices currently have baseline degree because
graft intervals are disjoint.

Put $R_i=R_i(n)$,
$Z=\sum_i p_{j,i}/R_i$, and $q_i=(p_{j,i}/R_i)/Z$.
Ideal starting fractions $q_i$ produce exactly the desired peak
fractions $p_{j,i}$. Assign $\lfloor c_s q_i\rfloor$ starting vertices
to class $i$, and assign the leftover vertices to baseline.
The total variation error after normalization is bounded by

\[
\mathrm{TV}(\text{actual peak law},\text{ideal peak law})
\le\frac{2m_j e^{2G_j(n)}}{c_s}.
\tag{21}
\]

Indeed, each starting fraction has error less than $1/c_s$; the
unnormalized peak-vector error is at most $2m_j e^{G_j(n)}/c_s$,
and its ideal total mass is at least $e^{-G_j(n)}$.

At any intermediate level, the total count multiplier relative to
baseline continuation is the convex combination
$\widehat q_0+\sum_i\widehat q_iR_i(m)$, where $\widehat q_0$ is the
leftover baseline fraction. It always lies between $e^{-G_j(n)}$ and
$e^{G_j(n)}$, independently of the allocation error. This gives
coefficient control before invoking the eventual quality of the
integer approximation.

## 5. Adaptive sparsity preserves the o(log n) remainder

A fixed doubly exponential sequence is not asserted to work for an
arbitrary prescribed scale. For example, the ratio
`a_n^2/(n log n)` may tend to zero so slowly that multiplying it by the
growing truncation radius squared would invalidate a fixed schedule.
The peaks must be chosen against both the current graft cost and the
accumulated previous costs.

Set `epsilon_j=2^(-j)`. Suppose peaks before `j` have been chosen, and
put

\[
S_{j-1}=\sum_{i<j}G_i(n_i).
\]

Choose `n_j` sufficiently large that all of the following hold:

1. The entire new interval is beyond the previous one, and
   `W_j(n_j)<=n_j/2`.
2. The schedules satisfy all positivity, local-displacement, and joining estimates
   used in (19).
3. `G_j(n_j)<=epsilon_j log n_j`.
4. `S_(j-1)<=epsilon_j log n_j`.
5. `a_(n_j)>=1/epsilon_j`.
6. With `s_j=n_j-W_j(n_j)`,
   \[
   \frac{2m_j e^{2G_j(n_j)+S_{j-1}}}{\beta_{s_j}}
   \le n_j^{-10}.                               \tag{22}
   \]

Every condition is achievable. For a fixed stage `j`, (20) handles
condition 3; `log n -> infinity` handles the fixed previous cost in
condition 4; `a_n -> infinity` handles condition 5. The interval length
is `o(n)`, and its baseline counts grow factorially, so (22) also holds
for all sufficiently large candidates. The remaining conditions are
the already proved eventual legality and separation requirements.

This recursive choice can additionally impose any desired finite lower
bound on the next peak. It therefore supplies arbitrarily sparse peaks
without an unjustified assumed rate of convergence in (3).

At a starting level, previous multipliers give

\[
c_{s_j}\ge\beta_{s_j}e^{-S_{j-1}},
\]

so (22) and (21) make the actual peak allocation error at most
`n_j^(-10)`.

Now consider an arbitrary level `m` for which graft `j` is the latest
one that has started. All earlier grafts have ended, and at most one
graft is active. The absolute logarithm of the cumulative count factor
is at most

\[
S_j\le2\epsilon_j\log n_j.
\]

Since `m>=s_j>=n_j/2`,

\[
\frac{|\log(c_m/\beta_m)|}{\log m}
\le\frac{2\epsilon_j\log n_j}{\log n_j-\log2}
\longrightarrow0.                               \tag{23}
\]

The same bound covers the long gaps between grafts. As `m` tends to
infinity, the index of the latest started graft also tends to infinity.
Thus (23) is an every-level `o(log m)` estimate, not merely a bound on
the chosen subsequence. It preserves the exact prescribed scalar
expansion (S).

## 6. Arbitrary laws and moment-sharp examples

For each ideal peak class, (17) gives

\[
\left|
\frac{d_i(n_j)-\mu(n_j+1)}{a_{n_j}}-z_{j,i}
\right|\le1/a_{n_j}\longrightarrow0.
\]

Couple with the clipped-and-quantized approximations to `nu`. Bounded
convergence handles the ideal laws, and (22) handles the actual laws
through total variation. This proves (4), even if leftover baseline
vertices lie far away at the proposed fluctuation scale: their total
probability is already included in the vanishing total-variation error.

For bounded finite target laws, (22) is strong enough to control first
and second moments as well. The original degree is at most `n_j+1`,
and the exceptional total variation is at most `n_j^(-10)`; its effect
on the first or second degree moment is therefore negligible compared
with `a_(n_j)` or `a_(n_j)^2`, since `a_(n_j)->infinity`.

In particular:

- Taking `nu` to assign probability one half to each of `-1` and `1`
  gives
  \[
  \operatorname{Var}_{n_j}D\sim a_{n_j}^2.
  \]
- Taking `nu` to be point mass at `1` gives
  \[
  \frac{c_{n_j+1}}{(n_j+1)c_{n_j}}-\mu
  \sim\frac{a_{n_j}}{n_j}.
  \]

Thus for `a_n=sqrt(n) omega(n)`, the same prescribed scalar expansion
allows variance asymptotic to `n_j omega(n_j)^2`, or ratio error
asymptotic to `omega(n_j)/sqrt(n_j)`, along suitable peaks, for every
diverging `omega=o(sqrt(log n))`.

The critical scale `sqrt(n log n)` is excluded by (16), whereas every
diverging little-o scale below it admits every subsequential weak law.
There is no uniformly smaller predetermined big-O scale either: given
any divergent `b_n=o(sqrt(n log n))`, choose

\[
a_n=\sqrt{b_n\sqrt{n\log n}}.
\]

Then `a_n/b_n -> infinity` while `a_n=o(sqrt(n log n))`; applying the
examples above defeats a proposed universal variance bound `O(b_n^2)`
or ratio-error bound `O(b_n/n)` within this same scalar-expansion class.

## 7. Prescribed growing remainder envelopes

The bounded baseline remainder in (B) gives a stronger statement.
Let $H:\mathbb N\to(0,\infty)$ be eventually nondecreasing, with

\[
H(n)\longrightarrow\infty,\qquad H(n)=o(\log n).
\tag{27}
\]

These are the explicit envelope assumptions used below. In particular,
“growing” means eventually nondecreasing here; no unqualified claim
under a different meaning of regularity is needed. Given any sequence with

\[
a_n\longrightarrow\infty,\qquad
\frac{a_n^2}{n}=o(H(n)),
\tag{28}
\]

and any probability law $\nu$, the same all-real-$A,B$ construction can
be chosen to satisfy the stronger every-level expansion

\[
\boxed{\displaystyle
\log(c_n/n!)
=n\log\mu+A(\log n)^2+B\log n+o(H(n))}
\tag{29}
\]

while retaining the subsequential weak law (4). In particular this
supplies the requested $O(H(n))$ remainder.

### Good dyadic peaks avoid an unnecessary doubling assumption

If $H$ satisfies a uniform local doubling bound, one can compare
$H(n-W)$ with $H(n)$ directly. Even that assumption is unnecessary for
existence here. There are arbitrarily large dyadic integers $n=2^r$
such that

\[
H(n)\le2H(n/2).
\tag{30}
\]

Otherwise, for every sufficiently large $r$ the ratio would exceed
two. Iteration would force $H(2^r)\ge c\,2^r$, contradicting (27).
These good dyadic candidates are unbounded, and $H(n)\to\infty$ along
them.

For each fixed stage $j$, (19) and (28) imply

\[
G_j(n)/H(n)\longrightarrow0.
\]

The deterministic term $(\log n)^2/n$ is $o(H(n))$ because $H\to\infty$.
Thus restrict candidate peaks to the good dyadic indices and repeat the
recursive selection of Section 5, replacing conditions 3 and 4 by

\[
G_j(n_j)\le\epsilon_jH(n_j),\qquad
S_{j-1}\le\epsilon_jH(n_j),\qquad \epsilon_j=2^{-j}.
\tag{31}
\]

Keep all separation, positivity, scale-divergence, and allocation
conditions, including (22). Every one still holds for all sufficiently
large candidates before the dyadic restriction, and the good candidate
set is unbounded, so the diagonal choice is legitimate. In particular
the baseline has factorial growth even when $A$ is negative, while all
current and accumulated graft costs are $o(\log n_j)$.

At an arbitrary level $m$ whose latest started graft is $j$, one has
$m\ge s_j\ge n_j/2$. Eventual monotonicity and (30) give
$H(m)\ge H(n_j/2)\ge H(n_j)/2$. Therefore

\[
\frac{|\log(c_m/\beta_m)|}{H(m)}
\le\frac{S_j}{H(m)}
\le4\epsilon_j\longrightarrow0.
\tag{32}
\]

This covers the entire active interval and every subsequent gap.
The baseline's $O(1)$ remainder is itself $o(H(m))$, proving (29).
The peak-law argument and its moment examples are unchanged.

The monotonicity assumption is explicit: for a completely arbitrary
oscillatory envelope, values far below the peak budget could occur
inside a ramp or afterward. No all-level claim for such envelopes is
made solely from (28).

### Consequence for the universal moment envelope

When $H$ additionally satisfies $H(2n)=O(H(n))$, Sections 1–3 give a
matching natural upper-order statement. If the scalar remainder is
$O(H(n))$, then its dyadic-window maximum is $O(H(n))$, so the same
tail calculation gives

\[
\mathbb E_n[(D-\mu(n+1))^2]=O(nH(n)),\qquad
\left|\frac{c_{n+1}}{(n+1)c_n}-\mu\right|
=O\!\left(\sqrt{\frac{H(n)}n}\right).
\tag{33}
\]

If the remainder is $o(H(n))$, both orders improve to little-o because
$H(n)\to\infty$ also absorbs the fixed discretization constant.
The constructions above realize arbitrary laws at every prescribed
divergent strictly smaller scale (28). No assertion about all laws at
the boundary scale $\sqrt{nH(n)}$ is needed.

### Relative scalar equivalents still permit arbitrary sub-square-root laws

The sharper cost in (19) also handles a bounded remainder. Suppose

\[
a_n\longrightarrow\infty,\qquad a_n^2/n\longrightarrow0.
\tag{34}
\]

For fixed $j$, now $G_j(n)\to0$. Choose separated peaks recursively so
that $G_j(n_j)\le2^{-j}$ and all the allocation and scale requirements
hold. No growing-envelope condition is needed for this selection.

Let $\lambda_j$ be the final logarithmic count multiplier of graft $j$.
Then $|\lambda_j|\le G_j(n_j)$, so $\sum_j\lambda_j$ converges absolutely
to a finite number $\Lambda$. If level $m$ is inside the latest graft
$j$, its current logarithmic multiplier differs from $\Lambda$ by at
most

\[
2G_j(n_j)+\sum_{i>j}G_i(n_i)\longrightarrow0.
\]

The same conclusion holds in the following gap. Hence
$\log(c_m/\beta_m)\to\Lambda$ at every level. Combining with (B),

\[
\boxed{\displaystyle
\frac{c_n}{n!}
\sim C_*\mu^n n^B\exp\!\bigl(A(\log n)^2\bigr),
\qquad C_*=\exp(C_\beta+\Lambda)>0,}
\tag{35}
\]

while every prescribed probability law is still attained at the chosen
peaks on scale $a_{n_j}$. This is an existence theorem for a positive
constant $C_*$; its value is not independently prescribed. The
convergence in (35) is relative, without a claimed universal error rate
for the diagonal graft tail.

## Scope

The universal little-o improvement uses (S) and one-sided drift and is
valid for every admissible fixed $0<\mu\le1$ and real $A,B$. The sharp
realizations use $0<\mu<1$ and **arbitrary real $A,B$**, supplied by the
balanced baseline. The endpoint $\mu=1$ is not needed for these
constructions.

For every divergent subcritical scale (3), the prescribed
squared-logarithmic and logarithmic coefficients coexist with every
subsequential weak degree law. For the growing envelopes (27), the
stronger condition (28) permits an all-level $o(H(n))$ remainder.
For the sub-square-root scales (34), even a genuine scalar relative
equivalent remains compatible with every subsequential weak law.

These statements concern the general production-tree class. A sharper
variance scale or a particular law for a specific combinatorial family
requires additional information about that family's production rule.
Independent persistent nonauthor A/B review remains pending. These companions do not add an original-problem count.
