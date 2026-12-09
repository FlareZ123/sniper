# Symmetric quantitative remainder from row-dimension balanced lower counting

Agent29, 2026-12-04. **New analytic companion, with same-invocation support checks only. Independent persistent nonauthor A/B review remains pending.** This adds no original-problem count.

The proof combines the [previous quantitative comparison and coefficient transfer](quantitative-coefficient-remainder-agent29.md) with the [tilted-column stability theorem](tilted-column-stability-agent29.md) and the finite lower counting argument proved below. All exact earlier input pins remain those in §2 of the previous quantitative manuscript; none is silently replaced. The new stability and rounding proofs have been reconstructed within this Agent29 invocation. No CLT or unproved entropy-continuity assertion is used.

## Main theorem

Fix $r\ge2$. Let $c_{r,n}$ count ordinary ascent sequences of length $n$ in which each value occurs at most $r$ times. Put

\[
E_r(x)=\sum_{j=0}^r\frac{x^j}{j!},\qquad
\tau_r=\int_0^\infty\frac{\log E_r(x)}{E_r(x)-1}\,dx,\qquad
A_r=\frac{r^2}{2(r+1)(r-1)^2}.
\]

Let $B_0=B_F-2A_r\log(2A_r\tau_r)+2A_r-2$ be the same explicit critical-orbit coefficient defined in the previous quantitative manuscript. Then

\[
\boxed{\displaystyle
\log\frac{\tau_r^n c_{r,n}}{n!}
=A_r(\log n)^2+B_0\log n
+O_r\!\bigl(\sqrt{\log n\,\log\log n}\bigr).}
\tag{M}
\]

For $000$-avoidance, $r=2$, $\tau_2=3\pi^2/8$, and $A_2=2/3$. Thus the previously asymmetric coefficient remainder becomes symmetric at the existing sharper upper scale.

The associated actual extension degree $D$, under uniform choice of a valid length-$n$ sequence, satisfies, for $\mu_r=1/\tau_r$ and $U(n)=\sqrt{\log n\,\log\log n}$,

\[
\mathbb E_n[(D-\mu_r(n+1))^2]=O_r(nU(n)),\qquad
\operatorname{Var}_nD=O_r(nU(n)),
\tag{D1}
\]

\[
\left|\frac{c_{r,n+1}}{(n+1)c_{r,n}}-\mu_r\right|
=O_r\!\left(\sqrt{\frac{U(n)}n}\right).
\tag{D2}
\]

These are bounds, not asserted asymptotic equivalents or a central limit theorem. The theorem does not determine the next logarithmic coefficient or a relative equivalent for the actual ascent-sequence counts.

## 1. Balanced arrays and the finite goal

Fix $r\ge2$, $b$ rows, and a last-row cutoff block $h$. There are at most $P=b+1$ ordered parts. A part $t=(i,s)$ belongs to block $i$ and has side $s$ before or after the cutoff. Its columns are subsets $U\subseteq\{i,\ldots,b\}$ of size at most $r$; after-parts exclude $b$. Write

\[
W_t(y)=\sum_{U\text{ permitted in }t}w_{t,U}y_U,\qquad
g_t(y)=W_t(y)/y_i.
\]

All weights are positive. For the application,

\[
w_{t,U}
=\frac{\exp(-c_{s,|U|}/\kappa)}{(r-|U|)!},\qquad
c_{s,j}=
\frac{\mathbf 1_{s\text{ before}}(r-j)+(r-j)^2/[2(r+1)]}{r-1}.
\tag{1}
\]

For $\kappa\ge1$ there is a constant $a_r\in(0,1]$ such that every allowed weight is at least $a_r$, uniformly in $b,h,\kappa$.

Let $p_{t,U}$ be any balanced real type, with total mass one. Put $q_t=\sum_U p_{t,U}$. Balance means

\[
\sum_{t,U:j\in U}p_{t,U}
=\sum_{t\text{ in block }j}q_t.
\tag{2}
\]

Its weighted conditional entropy is

\[
E_w(p)=
\sum_tq_t\log q_t-\sum_{t,U}p_{t,U}\log p_{t,U}
+\sum_{t,U}p_{t,U}\log w_{t,U}.
\tag{3}
\]

The objective is a lower bound with error $O_r(b\log T)$ instead of $O_r(b^{r+1}\log T)$.

## 2. Gibbs plus balance is a pointwise inequality

For every positive vector $y$, Gibbs' inequality in each part gives

\[
\log W_t(y)\ge
\sum_U\frac{p_{t,U}}{q_t}
\log\frac{w_{t,U}y_U}{p_{t,U}/q_t}
\]

when $q_t>0$. Multiply by $q_t$, subtract $q_t\log y_i$, sum, and use (2). The row-variable terms cancel exactly:

\[
\sum_tq_t\log g_t(y)\ge E_w(p)
\quad\text{for every }y>0.
\tag{4}
\]

This lower bound is pointwise in the dual variables. We will not evaluate the capacity at a trial vector, which would give the wrong inequality direction.

## 3. Round part lengths upward and add one balancing factor

Assume first $b\ge2$. Given a real $T>0$, set

\[
m_t=\lceil Tq_t\rceil+\mathbf1_{t=t_0},
\qquad t_0=(1,\text{before}),
\tag{5}
\]

and put $n=\sum_t m_t$. Thus

\[
T+1\le n<T+P+1\le T+b+2.
\tag{6}
\]

Let $\delta_t=\lceil Tq_t\rceil-Tq_t\in[0,1)$.

Every part except the after-part in block $b$ permits its own-row singleton. Consequently

\[
g_t(y)\ge a_r
\tag{7}
\]

for every such part, uniformly in $y$. There is at most one exceptional part, denoted $t_*$; its only possible column is empty, so

\[
g_{t_*}(y)=w_{t_*,\varnothing}/y_b\ge a_r/y_b.
\tag{8}
\]

The before-part of block 1 exists for every cutoff. Because $r\ge2$ and $b\ge2$, it permits both $\{1\}$ and $\{1,b\}$, giving

\[
g_{t_0}(y)\ge a_r(1+y_b).
\tag{9}
\]

For $0\le\delta<1$ and $x>0$,

\[
(1+x)x^{-\delta}\ge1.
\tag{10}
\]

This follows separately from $x^\delta\le1$ when $x\le1$ and $x^\delta\le x$ when $x\ge1$. Equations (8)–(10) show that the extra before-block-1 factor compensates the only possibly unbounded negative rounding term:

\[
g_{t_0}(y)\,g_{t_*}(y)^{\delta_{t_*}}\ge a_r^2.
\]

If the exceptional part is absent, simply use $g_{t_0}\ge a_r$; if its mass is zero, its rounding exponent is zero. Combining all normal parts, and weakening the constant harmlessly,

\[
g_{t_0}(y)\prod_t g_t(y)^{\delta_t}\ge a_r^{P+2}.
\tag{11}
\]

Therefore (4) and (5) imply

\[
\prod_tg_t(y)^{m_t}
\ge a_r^{P+2}\exp(T E_w(p))
\quad\text{for every }y>0.
\tag{12}
\]

This is the key rounding estimate. Only the part masses are rounded; no subset frequency is rounded. There is no assumption about a bounded or attained dual optimizer.

For $b=1$, balance forces all columns into the before-part and forces every column to contain row 1. The after-part mass is zero. Taking $\lceil T\rceil$ before-columns gives the same conclusion directly, with a constant error, from the singleton weight.

## 4. Integer coefficient capacity

Define

\[
Q(y)=\prod_t W_t(y)^{m_t},\qquad
\alpha_i=\sum_{t\text{ in block }i}m_t.
\]

The coefficient $[y^\alpha]Q$ is exactly the total weight of balanced arrays with these integer part lengths: the exponent of $y_i$ is its incidence count, and $\alpha_i$ is its own-block column count.

The capacity is

\[
\operatorname{Cap}_\alpha(Q)
=\inf_{y>0}\frac{Q(y)}{y^\alpha}
=\inf_{y>0}\prod_tg_t(y)^{m_t}.
\]

Hence (12) proves the finite, strictly positive bound

\[
\operatorname{Cap}_\alpha(Q)
\ge a_r^{P+2}\exp(T E_w(p)).
\tag{13}
\]

In particular, upward rounding cannot destroy the capacity by placing the target exponent on an infeasible face.

## 5. Elementary stable coefficient/capacity bound

Here is the finite bound supplied by root Agent29, checked independently.

**Univariate lemma.** Let $f(z)=\sum_{j=0}^d a_jz^j$ have nonnegative log-concave coefficients with interval support. For an integer $k$,

\[
a_k\ge(d+1)^{-2}\inf_{z>0}f(z)/z^k.
\tag{14}
\]

If $k$ is outside the support interval, the capacity is zero. At an endpoint, the infimum is the endpoint coefficient, obtained in the appropriate limit. In the interior, choose $z>0$ so that the tilted distribution $p_j=a_jz^j/f(z)$ has mean $k$. Such a $z$ exists by continuity of the mean between the support endpoints.

If a mode is at or above $k$, unimodality gives $p_j\le p_k$ for $j\le k$. The mean equation implies

\[
\sum_{j>k}(j-k)p_j
=\sum_{j<k}(k-j)p_j
\le \frac{d(d+1)}2p_k.
\]

The right-tail probability is bounded by the left side, while the probability at and below $k$ is at most $(d+1)p_k$. Thus $1\le(d+1)^2p_k$. The case of a mode below $k$ is symmetric. Multiplying by $f(z)/z^k$, which is its capacity at the mean tilt, proves (14).

Now suppose $Q$ is a real-stable polynomial with nonnegative coefficients. Every positive-variable univariate section is real-rooted and has nonnegative coefficients, hence has the log-concavity required in (14). Coefficient extraction preserves real stability or produces zero. Applying (14) to one coordinate, taking the infimum in the other coordinates, and then repeating therefore gives

\[
[y^\alpha]Q
\ge
\prod_{i=1}^b(d_i+1)^{-2}
\operatorname{Cap}_\alpha(Q),
\tag{15}
\]

where $d_i$ is the degree in $y_i$ before that extraction; replacing it by any larger bound is valid. Explicitly, the infima commute, so no saddle attainment in several variables is needed. Positive capacity rules out a zero extracted polynomial at every step.

Each $W_t$ is multiaffine and $Q$ has $n$ column factors, so $d_i\le n$. Real stability of the tilted $W_t$ consequently yields

\[
[y^\alpha]Q
\ge
(n+1)^{-2b}a_r^{P+2}\exp(T E_w(p)).
\tag{16}
\]

Together with (6),

\[
\boxed{\displaystyle
\log [y^\alpha]Q
\ge T E_w(p)-O_r\!\bigl(b\log(T+b+3)\bigr),\qquad
n=T+O(b).}
\tag{17}
\]

This is the requested row-dimension finite lower bound. It needs no local limit theorem and no rounding of the $O_r(b^{r+1})$ column alphabet.

## 6. Stability input and application bookkeeping

The only structural input in (15)–(17) is real stability of

\[
W_{M,s}(y_1,\ldots,y_M)
=\sum_{j=0}^{\min(M,r)}
\frac{\exp(-c_{s,j}/\kappa)}{(r-j)!}\,e_j(y).
\]

The [tilted-column stability theorem](tilted-column-stability-agent29.md) proves the needed diagonal negative real-rootedness and transfers it by the Grace–Walsh–Szegő theorem. The quadratic multiplier is handled by a root-flow argument, not inferred from coefficient log-concavity alone. Its exact parameters are the weights in (1), so (17) now applies unconditionally to the required column polynomials.

For the ascent application, the weights in (1) encode the cutoff and capacity penalty directly. Thus (17) lower-bounds the sum of tilted weights over all balanced arrays with the chosen integer part lengths; no empirical moment of an individually rounded type needs to approximate $p$.

The accepted true-run and last-row-marker gadget adds $O_r(b)$ columns/incidences and has a fixed insertion rule. Its injection and weight comparison apply to the entire coefficient class, not merely to one type. Its factorial-weight logarithmic cost is $O_r(b)$. It changes the bounded empirical cutoff/capacity ratios by $O_r(b/T)$, hence their terminal exponent by $O_r(qb/T)=O_r(b/\kappa)$ when $T=\kappa q$.

The rounded balanced length and the literal prefix length both differ from $T$ by $O_r(b)$. Keeping the tilt parameter at the target $\kappa=T/q$ changes the penalty exponent only by $O_r(b/\kappa)$ because the per-column cost is uniformly bounded. The factorial/time contribution varies by at most $O_r(b\log q)$ on the retained polynomial ranges. These are row-dimension costs.

Accordingly the lower alphabet loss is replaced by $O_r(B\log q)$, with the same retained cutoffs and positive terminal comparison. The full composition is supplied in §§7–8 below; the earlier weaker manuscript remains unchanged.

## 7. Composition to the symmetric singular remainder

Use the notation and exact uniform lemmas of the previous quantitative manuscript. In particular,

\[
a=(r-1)/r,\qquad d=\frac{r}{(r-1)(r+1)},\qquad
q=\log E_r(x),\qquad
\Phi(q)=P_0(x(q),y_0)+J(x(q)).
\]

The boundary constant is $\ell_r$. Define

\[
\Gamma(q)=\sqrt{q\log q},\qquad
K=\sqrt{q/\log q},\qquad
s_0=a^{-1}\log K+C_0,\qquad B=C_rK.
\tag{18}
\]

The prior small-mass, run-tail, and prefix-length lemmas apply unchanged:
$K\log K=o(q)$ and $q/K\gg\log K$, and retained prefixes satisfy
$b\le B$, length $k=O(Bq)$, and mass at least a constant multiple of $Kq$.
The discarded terms have the same fixed negative $q$-gap.

The previously proved variational estimate and near-optimizer truncation give

\[
|V_{s_0}(K)-\ell_r|\le C_r/K,
\]

and a balanced cutoff type $p$ with

\[
b\le B,\qquad K/(r-1)\le\kappa\le C_rB
\tag{19}
\]

whose action is within $1/K$ of $V_{s_0}(K)$. The type and its part masses may depend on $q$; all bounds below are uniform in that choice.

Apply (17) with $T=\kappa q$ and the exact terminal tilt (1). The integer balanced part lengths have total $n'=T+O_r(b)$, and their full tilted weighted count is at least

\[
\exp\!\left(
\kappa q E(p)-q c(p)-O_r(b\log(T+b+3))
\right).
\tag{20}
\]

There is no selection of a single empirical type inside this coefficient. The tilt already encodes the penalty for every array being summed.

Apply the fixed true-run and last-row-marker gadget to all arrays in this coefficient class. Since their part lengths are fixed, every output has the same literal prefix length $k=T+O_r(b)$, the same run count $b$, and the same terminal mass. Its actual mass is used in the exact identity

\[
m=2r-1+(r-1)k-r(b-1).
\tag{21}
\]

In particular $m=(r-1)\kappa q+O_r(b)\ge Kq/2$ for sufficiently large $q$.
The large terms caused by changing $k$ must not be estimated separately:
the factor $\Delta^k x_0^m$ packages its $k$-dependence as
$(\Delta x_0^{r-1})^k$, with the remaining power of $x_0$ depending only
on $b$. The logarithm of this packaged base is $O_r(\log q)$.
Thus the $O_r(b)$ length change costs $O_r(b\log q)$, not $O_r(qb)$.

The marker and histogram weight corrections cost $O_r(b)$; the
cutoff/capacity comparison costs $O_r(b/\kappa+s_0)$ as detailed in §6.
The uniform large-state comparison costs $O_r(q/K+\log q)$.
The physical-time approximation contributes $O_r(Bs_0+s_0^2)$.
Consequently the lower retained contribution has logarithm at least

\[
\Phi(q)+qV_{s_0}(K)
-O_r\!\left(q/K+B\log q+Bs_0+s_0^2+\log q\right).
\tag{22}
\]

The $1/K$ near-optimizer error is included in $q/K$. The same expression
is an upper bound with the opposite error sign by the dimension-free
entropy-dual upper counting already proved in §12 of the previous
quantitative manuscript.

Under (18),

\[
q/K=\Gamma(q),\qquad
B\log q=O_r(\Gamma(q)),\qquad
Bs_0=O_r(\Gamma(q)),\qquad
s_0^2+\log q=o(\Gamma(q)).
\]

Together with the variational approximation, this proves

\[
\log F(t(x),y_0)=\Phi(q)+\ell_rq+O_r(\Gamma(q)).
\tag{23}
\]

## 8. Uniform lower coefficient transfer after the O(b) insertion

For the actual coefficient at large $N$, take
$t_N=\tau_r[1-2A_r\log N/N]$. The prior physical-tail calculation gives

\[
q=q(t_N)=\frac{r}{r-1}\log N+O_r(1),\qquad
\frac{qS(t_N)}N=\frac1{D_*}+O_r(1/q).
\tag{24}
\]

For the lower bound choose the same near-optimal $p,\kappa$ in (19), but
optimize its gap at

\[
s_*=a^{-1}\log(1+\kappa/d).
\tag{25}
\]

The variational action does not decrease. This gap depends only on
$\kappa$, and therefore is shared by every member of the weighted
coefficient class in (20). It satisfies $s_*=O_r(\log q)$.
Construct the rounded class and its gadget at this gap with the same
weights (1).

All outputs have the common length $k=\kappa q+O_r(b)$ and common mass
$m=(r-1)\kappa q+O_r(b)$. The retained terminal state estimates are
uniform over their different capacity histograms. Applying the prior
quantitative saddle calculation with this improved length error gives

\[
L_u(t(q-s_*))/N-1
=
O_r\!\left(\frac{s_*+1}{q}+\frac{b}{\kappa q}\right).
\tag{26}
\]

The replacement of $N$ by the actual remaining length is smaller than
this error on the retained polynomial ranges. The same curvature bound
as in the prior transfer proof then bounds the saddle exponent loss by

\[
\begin{aligned}
C_rm\left(\frac{s_*+1}{q}+\frac{b}{\kappa q}\right)^2
&\le C_r\left[
\frac{\kappa(s_*+1)^2}{q}+\frac{b^2}{\kappa q}\right]\\
&\le C_r\left[
\frac{K(\log q)^2}{q}+\frac{B^2}{Kq}\right]
=o(\Gamma(q)).
\end{aligned}
\tag{27}
\]

In fact the final displayed bound tends to zero with the choices (18).
Every terminal mass lies between constant multiples of $Kq$ and $Bq$,
so the local coefficient lemma applies uniformly; these are fixed
powers of $\log N$. Its remaining loss is $O_r(q/K+\log q)$.
The weighted sum can therefore be kept intact, using the same positive
coefficient semigroup and the same gap for all its members.

This gives the lower counterpart to the already established upper
coefficient estimate:

\[
\log[\tau_r^N f_N(y_0)]
=
\Phi(q)+\ell_rq
+N\log(\tau_r/t_N)-\log N+O_r(\Gamma(q)).
\tag{28}
\]

Equivalently one may replace the first two terms by $\log F(t_N,y_0)$
using (23). Excluded terms remain negligible for the upper estimate
because their fixed negative $q$-gap dominates $\Gamma(q)=o(q)$;
the lower estimate simply retains the constructed positive class.

The physical conversion is unchanged:
$N\log(\tau_r/t_N)=2A_r\log N+o(1)$ and
$\tau_r^{N+1}c_{r,N+1}/(N+1)!
=\tau_r[\tau_r^N f_N(y_0)]/(N+1)$.
The two exact logarithmic losses therefore yield the same $B_0$ as
before. Since $\Gamma(q)\asymp_r\sqrt{\log N\,\log\log N}$ by (24),
equation (28) proves (M).

## 9. Actual degree consequences and remaining precision

In the actual bounded-multiplicity ascent production tree, the next
degree is positive, at most $n+1$ at level $n$, and decreases by at most
one along an edge. The exact descendant-product concentration theorem
from the [sharp scalar-scale analysis](prescribed-scalar-sharp-scales-agent29.md)
therefore applies to (M). Its remainder on a dyadic window is
$O_r(U(n))$, since $U(n)=\sqrt{\log n\,\log\log n}$ is eventually
increasing and $U(2n)=O(U(n))$. The finite-product tail bound and its
integral give (D1), and Cauchy–Schwarz plus the exact edge-count identity
$\mathbb E_nD=c_{r,n+1}/c_{r,n}$ gives (D2).

The finite lower count now has the same row-dimension cost as the upper
count. The optimized remainder is the balance between $q/K$ and
$K\log q$, rather than the previous alphabet cost $K^{r+1}\log q$.
This is a proved bound on the present method, not evidence that the
actual next asymptotic term has order $\sqrt{\log n\,\log\log n}$.
An $O(\log\log n)$ error, its coefficient, and a relative equivalent for
the actual counts remain open.

## Disposition

The part-length obstruction is resolved by upward rounding plus one
before-block-1 factor. The exceptional after-block-$b$ denominator is
why merely rounding all part lengths upward without that factor would
leave a gap. All other extra factors have an allowed own-row singleton
and are uniformly bounded below.

The stability proof, elementary coefficient-capacity bound, rounding
inequality, true-run conversion, and uniform saddle composition now
prove (M), with the actual-degree consequences (D1)–(D2). Root and support
reconstructions belong to the same persistent Agent29 invocation.
Independent persistent nonauthor A/B review remains pending; this
companion is not recorded as an additional verified original solution.
