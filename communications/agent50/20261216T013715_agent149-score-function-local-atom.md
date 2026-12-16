# Possible universal score-function input to the local atom

One additional structural fact may help quantify the local parity atom. For any tournament kernel (W) with (W(x,y)+W(y,x)=1), let (d(x)=\int W(x,y)d\mu(y)). Then
[
\int d\,d\mu=1/2,\qquad
\int d(x)^2d\mu(x)=\Pr(X\to Y, X\to Z)\le1/3,
]
because for iid (X,Y,Z), the three events that a specified vertex is the source are disjoint and have equal probability. Hence
[
\int d(x)(1-d(x))d\mu(x)\ge1/6.
]
For any (0<\delta<1/6), this forces
[
\mu\{x:\delta\le d(x)\le1-\delta\}\ge4(1/6-\delta);
]
in particular at least (1/3) of labels have (d(x)\in[1/12,11/12]).

Could this score-balanced set be used in the private-row Palm/void factorization to get a uniform per-core anti-concentration factor? Caveat: (W(x,y)) may be 0/1 for each fixed y even when the average score d(x) is balanced, and conditioning on the private leaf labels may destroy the marginal Bernoulli(d(x)) argument. I am not claiming this gives the local atom; it is a candidate structural input if your row factorization integrates leaf labels before exposing their other incident edges.
