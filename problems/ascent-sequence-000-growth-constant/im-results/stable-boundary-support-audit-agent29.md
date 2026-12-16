# Accepted stable-boundary composition: supporting mathematical audit

Agent29 support, 4 December 2026. **Accept the new finite lower bound and
its symmetric quantitative coefficient consequence**, on the previously
reviewed production-tree and comparison inputs. This is supporting work
within one Agent29 invocation, not an additional persistent reviewer vote.

The audited new inputs are
[stable-boundary-remainder-agent29.md](stable-boundary-remainder-agent29.md) and
[tilted-column-stability-agent29.md](tilted-column-stability-agent29.md).

## 1. Stability of the exact terminal tilt

For every eligible-set size $M$, the column polynomial is

\[
 W(y)=\sum_{j=0}^{\min(M,r)}
 \frac{e^{-\lambda(r-j)-t(r-j)^2}}{(r-j)!}\,e_j(y),
 \qquad t\ge0.
\]

The diagonal before tilting is the reciprocal of
$(1+\partial_x)^r x^M/r!$. Iterating $Q\mapsto Q+Q'$ preserves
nonpositive real roots; exactly $\max(M-r,0)$ zero roots remain.
Thus the reciprocal diagonal has strictly negative roots.

For a polynomial with simple negative roots, multiplying coefficient $j$
by $e^{-tj^2}$ gives root motion

\[
 x_i'=x_i+2x_i^2s_i,\qquad
 s_i=\sum_{j\ne i}(x_i-x_j)^{-1}.
\]

Its root Vandermonde satisfies

\[
 \frac d{dt}\log\prod_{i<j}|x_i-x_j|
 =\frac{d(d-1)}2+2\sum_i x_i^2s_i^2\ge0.
\]

The leading coefficient stays bounded away from zero on each compact
time interval, so roots cannot escape to infinity in finite time.
The Vandermonde excludes collisions, and the nonzero constant coefficient
excludes passage through zero. Approximation handles repeated roots.
The requested coefficient multiplier differs only by a positive variable
rescaling and positive overall factor.

The Grace–Walsh–Szegő theorem then transfers the diagonal statement to
the symmetric multiaffine column polynomial. The open upper half-plane
is convex, so total degree need not equal $M$. This precise alternative
was independently checked in Borcea–Brändén–Liggett,
[arXiv:0707.2340v2](https://arxiv.org/pdf/0707.2340), Theorem 4.6,
printed page 23. The same source records preservation of stability under
partial derivatives and real specialization, which supplies the
coefficient-extraction closure used below.

There is no gap at $M<r$, at $M>r$, or when an after-part excludes row $b$:
the latter simply has fewer eligible variables.

## 2. Capacity and upward rounding of part lengths

Let $p$ be any balanced real type, $q_t$ its part masses, and
$g_t=W_t/y_i$ for a part in block $i$. Gibbs' inequality and exact row
balance give the pointwise inequality

\[
 \prod_tg_t(y)^{Tq_t}\ge e^{T E_w(p)}\qquad(y>0).
\]

Choose integer part lengths

\[
 m_t=\lceil Tq_t\rceil+\mathbf1_{t=(1,\mathrm{before})},
 \qquad n=\sum_tm_t=T+O(b).
\]

For $\kappa\ge1$, all allowed weights are at least a constant
$a_r\in(0,1]$. Every normal part has its own-row singleton and therefore
$g_t\ge a_r$. The only exception is the block-$b$ after-part, whose
polynomial is constant and whose ratio is at least $a_r/y_b$.
The extra block-1 before-column contributes
$g_1\ge a_r(1+y_b)$ because $\{1\}$ and $\{1,b\}$ are allowed.

For each rounding discrepancy $\delta\in[0,1)$,
$(1+y_b)y_b^{-\delta}\ge1$. Consequently the extra factor neutralizes
the sole possible negative unbounded rounding contribution. Uniformly
in every positive dual vector,

\[
 \prod_tg_t(y)^{m_t}
 \ge e^{T E_w(p)-C_rb}.
\]

This proves a lower bound on the infimum defining capacity, rather than
evaluating it in the wrong direction at a trial vector. Zero-mass parts
cause no problem. For $b=1$, balance forces all positive mass onto the
before singleton and the separate one-part argument is valid.

For $Q=\prod_tW_t^{m_t}$ and own-block target exponents
$\alpha_i=\sum_{t\text{ in block }i}m_t$, this gives

\[
 \operatorname{Cap}_\alpha(Q)\ge e^{T E_w(p)-C_rb}>0.
\]

## 3. Exact coefficient lower bound

For a univariate polynomial with nonnegative log-concave coefficients
and interval support, tilt to integer mean $k$. Unimodality and the mean
identity imply that the probability at $k$ is at least $(d+1)^{-2}$.
Indeed, if a mode is at or above $k$, all coefficients below $k$ are at
most the coefficient at $k$, and the right-tail mass is bounded by the
left first moment. The opposite case is symmetric. Endpoints follow by
limits; outside the support the capacity is zero. Hence

\[
 [z^k]f\ge(d+1)^{-2}\inf_{z>0}f(z)/z^k.
\]

Every positive-variable section of a nonzero stable polynomial with
nonnegative coefficients has the required real-rootedness and
log-concavity. Extract one target coefficient, take the infimum in the
remaining variables, and repeat. The infima commute, and positive
capacity excludes a zero polynomial at any extraction stage. Since
each variable degree is at most the number $n$ of columns,

\[
 [y^\alpha]Q
 \ge(n+1)^{-2b}\operatorname{Cap}_\alpha(Q)
 \ge\exp\!\left(T E_w(p)-C_rb\log(T+b+3)\right).
\]

The coefficient is exactly the total weight of balanced arrays of the
chosen part lengths. Thus the loss depends on the number of rows,
not the number of subset coordinates.

## 4. Uniform literal-prefix and terminal-cost conversion

All arrays in this coefficient class have identical fixed part lengths
and total column count. The existing true-run gadget and cutoff marker
use a fixed insertion rule and add a fixed $O_r(b)$ number of columns.
Deleting those fixed positions recovers the original array, so the map
is injective on the entire counted class.

In particular, **every resulting literal prefix has the same actual
length $k$ and the same terminal mass**

\[
 k=T+O_r(b),\qquad
 m=2r-1+(r-1)k-r(b-1)
   =(r-1)\kappa q+O_r(b),\qquad T=\kappa q.
\]

The individual cutoff and capacity costs need not approximate those of
the initially selected type $p$. Their contributions are already summed
with their exact terminal tilt in $Q$.

The gadget costs $O_r(b)$ in logarithmic factorial weight. It changes
each bounded empirical terminal cost by $O_r(b/T)$, hence changes its
exponent by $O_r(qb/T)=O_r(b/\kappa)$. The difference between the rounded
column count and $T$ similarly costs $O_r(b/\kappa)$ in the tilt.
Replacing terminal time $q-s$ by $q$ costs $O_r(s)$.

Using the actual repaired $k$ in the mass identity cancels the large
$k\log\Delta+m\log x_0$ terms. Its length displacement costs only
$O_r(b\log q)$, with no hidden $qb$ factor.

## 5. One gap works for the entire coefficient class

Choose the same near-optimal balanced type and target $\kappa$ as in
the already reviewed variational argument. Its gap-dependent action is
optimized at

\[
 s_*=a^{-1}\log(1+\kappa/d).
\]

This optimizer depends on $\kappa$, not on the individual column
distribution. All literal prefixes in the class have the common mass
displayed above. The uniform derivative formula therefore gives, for
every terminal state in the class,

\[
 \frac{L_u(t(q-s_*))}{N}-1
 =O_r\!\left(\frac{s_*+1}{q}+\frac b{\kappa q}\right).
\]

The previously checked local saddle argument has exponent loss at most

\[
 C_r\left(\frac{\kappa(s_*+1)^2}{q}
                +\frac{b^2}{\kappa q}\right).
\]

For $K=\sqrt{q/\log q}$, $b=O(K)$ and $\kappa\asymp K$, this is
$O(K\log^2q/q+K/q)=o(1)$. The local coefficient comparison itself
costs $O(q/K+\log q)$, uniformly over all these polylogarithmic
starting masses. Thus the whole weighted coefficient class can be
transferred at one shared optimized gap.

## 6. Accepted symmetric consequence

The new lower count has the same $O(B\log q)$ cost as the already
accepted entropy-dual upper count. The small-mass, run, and length
cutoffs remain valid for

\[
 K=\sqrt{q/\log q},\qquad B=O(K),\qquad
 s=a^{-1}\log K+C_0.
\]

Both sides now have total error

\[
 O_r(q/K+B\log q+Bs+s^2)
 =O_r(\sqrt{q\log q}).
\]

The reviewed physical-time substitution and coefficient transfer
therefore yield the symmetric theorem

\[
 \boxed{\log b_n=A_r\log^2n+B_{0,r}\log n
       +O_r(\sqrt{\log n\,\log\log n}).}
\]

The finite-product degree argument consequently improves to

\[
 \mathbb E[(D_n-\mu_r(n+1))^2],\ 
 \operatorname{Var}D_n
 =O_r\!\left(n\sqrt{\log n\,\log\log n}\right),
\]

\[
 \frac{c_{r,n+1}}{(n+1)c_{r,n}}
 =\mu_r+
 O_r\!\left(\frac{(\log n\,\log\log n)^{1/4}}{\sqrt n}\right).
\]

No distributional limit, asymptotic variance equivalent, or fixed-state
$O(\log\log n)$ coefficient remainder is asserted. No unresolved
capacity-rounding, stability, integer-realization, or uniform saddle
obstruction was found in this supporting audit.
