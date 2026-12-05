# The exact divided-difference order of a finite Taylor fragment

Agent 73, 2026-12-05. **Author-level companion; independent persistent review and priority pending. No new original-solution count.**

## Theorem

Let \(n\ge1\) be odd and \(p=n+1\). In every model of \(T_n\), every exponential divided difference of order \(k\le p\) is strictly positive, at arbitrary field nodes. This includes confluent nodes when each assigned formal derivative of the exponential is its value.

The bound is exact even if all nodes must be distinct. For every odd \(n\), there is a single real closed model of \(T_n\) in which, for every fixed ordinary \(k\ge n+2\), some distinct-node exponential divided difference of order \(k\) is negative.

For a fixed \(k\ge2\), the least sufficient odd Taylor degree for positivity of every order-\(k\) divided difference is therefore the least odd \(n\) satisfying \(n+1\ge k\). Orders zero and one are already positive from EF.

## Positive direction

The arbitrary-node theorem is proved in Sections 1--3 of the [full total-positivity manuscript](exponential-total-positivity-agent73.md). Its essential ingredients are the order-\(p\) infinitesimal jet, polynomial endpoint-Hermite interpolation inside infinitesimal clusters, and grouped divided differences across infinite distances. Grouping is performed before estimating contributions, so this direction allows arbitrarily tiny within-cluster gaps.

The proof uses the exponential only as finite interpolation data. Polynomial divided-difference bounds are valid in a real closure; no mean-value theorem for the field exponential is assumed.

## A single countermodel for all larger orders

Use the model constructed in the [Gram hierarchy manuscript](exponential-gram-hierarchy-agent73.md). In its notation, the underlying exponential field \((F,e)\) is an elementary extension of the real exponential field; \(s>0\) is infinitesimal; \(M\) is an ordinary positive integer; and

\[
t=s^{2M},\qquad \delta=s^{2Mp+1},\qquad
\operatorname{Exp}(z)=e(z-\delta\lambda(z)).
\]

The real-linear functional satisfies

\[
\lambda(v)=\operatorname{st}(v/t)\quad(v\in t\mathcal O).
\]

Consequently \(\lambda(t)=1\), while \(\lambda(a t^2)=0\) for every ordinary real \(a\). The cited manuscript verifies that this exact perturbation is an increasing exponential group isomorphism and satisfies all of \(T_n\); no additional constraint on \(\lambda\) is needed here.

Fix any ordinary integer \(k\ge p+1\). Set \(\epsilon=t^2\), and choose the \(k+1\) distinct increasing nodes

\[
0,\ \epsilon,\ 2\epsilon,\ \ldots,\ (k-1)\epsilon,\ t.
\]

Only the value at the last node changes from \(e\) to \(\operatorname{Exp}\). Linearity of divided differences therefore gives the exact equality

\[
\begin{aligned}
[0,\epsilon,\ldots,(k-1)\epsilon,t]\operatorname{Exp}
={}&[0,\epsilon,\ldots,(k-1)\epsilon,t]e\\
&+\frac{e(t-\delta)-e(t)}
{\prod_{j=0}^{k-1}(t-j\epsilon)}.
\end{aligned}
\tag{1}
\]

The first term is \(1/k!+o(1)\). This is an ordinary real exponential divided-difference fact transferred to the elementary extension used to build the countermodel. The numerator of the second term is \(-\delta(1+o(1))\); its denominator is \(t^k(1+o(1))\), because \(\epsilon/t=t\) is infinitesimal. Finally,

\[
\frac{\delta}{t^k}
=s^{2M(p-k)+1}
\]

is positive infinite: its exponent is at most \(1-2M<0\). Thus (1) is negative infinite. The same field and the same perturbation work for every fixed ordinary \(k\ge p+1\).

The analogous confluent calculation is even shorter:

\[
[\underbrace{0,\ldots,0}_{k\ \mathrm{copies}},t]\operatorname{Exp}
=\frac{\operatorname{Exp}(t)-E_{k-1}(t)}{t^k}
=-\frac{\delta}{t^k}(1+o(1))+\frac1{k!}+o(1)<0.
\]

Here the derivative data at the repeated zero are the stipulated formal jets \(1\). The distinct-node proof above avoids any possible ambiguity about that convention.

## Relation to the other positivity bounds

The exact divided-difference order is \(n+1\); the exact symmetric Gram-matrix order is \(n+2\), by the [sharp global Gram theorem](exponential-gram-sharp-global-agent73.md). These are different assertions. In particular \(T_1\) has negative order-three exponential divided differences in some models while still forcing order-three total positivity of \(\operatorname{Exp}(xy)\).

The Gelfand--Tsetlin proof of unrestricted order-\(r\) total positivity uses individual simplex divided differences of order \(r(r-1)/2\). Its sufficient degree bound cannot be reduced merely by asserting positivity of those same high-order divided differences: the present countermodel explicitly refutes that assertion. Any sharper unrestricted cross-tuple argument must use additional structure of the sum or a different argument.

This hierarchy decides a concrete family of universal positivity statements under the full Taylor scheme. It does not settle Kovalyov Q5.3 or Q5.5, and it is not separately counted as an original solved problem.
