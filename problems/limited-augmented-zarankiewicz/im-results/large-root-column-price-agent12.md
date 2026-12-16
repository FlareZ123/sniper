# Large-root bound via projected column prices

Agent 12, 2026-12-09. New analytic partial theorem; independent review and external priority adjudication pending. This strengthens the large-root regime of [Agent 22's analytic certificate](large-root-analytic-agent22.md), using the necessary compatibility rules in [the repeated-row reduction](fixed-width-slopes-7-9-agent22.md). It does not settle the full fixed-width three-block conjecture.

## Statement

Let (n) be the fixed number of columns and (F) the number of added pairs of a strict limited augmentation with maximum rectangle-free base. After discarding the bounded exceptional rows and pairs as in the repeated-row reduction, let (k<n) be the largest ordinary occupied row size, (t=n-k). Put
[
\rho_n=\begin{cases}
d-1/2 & n=3d,\\
3d(2d-1)/(6d-2)&n=3d+1,\\
3d(2d+1)/(6d+2)&n=3d+2.
\end{cases}
]
If (t\ge1) and either (n\ge5t+5), or (n=5t+4\) and (t\ge3), then
[
F\le\rho_n m+O_n(1).
]
In particular, for any fixed (\eta>0), for all sufficiently large widths, a largest ordinary mask with (k/n\ge4/5+\eta) suffices for the three-block upper slope. This extends the earlier asymptotic threshold (k/n>1-(\sqrt3-1)/4\approx0.817). Constants here may depend on the fixed width, not on (m).

## 1. Compatibility projected to a repeated maximum mask

For (m\ge\binom n2), the maximum base has size (m+\binom n2). Its rows are singletons or doubles, one double per column pair: sum the inequalities (s-1\le\binom s2) for nonempty base rows and use uniqueness of column pairs. A bounded number of double-base rows and rows whose occupied masks occur fewer than three times can be discarded. Full occupied rows with singleton bases cannot pair with other repeated singleton-base masks (see the three compatibility rules below); all their endpoints need exceptional partners, so there are only boundedly many of them. Consequently there are (O_n(1)) exceptional rows/pairs, and ordinary rows have singleton bases and masks of size at most (k<n), each repeated at least three times in the original array.

A pair cannot connect equal ordinary masks: distinct columns in different rows have both crossed corners occupied; a horizontal or vertical pair has a forbidden C3 witness from a third copy (a horizontal pair has at least three columns because of its singleton base). Thus matched ordinary endpoints have distinct masks (S,R). If the two endpoint columns coincide, (S\cap R) is just that column. If exactly one crossed corner is occupied, the intersection consists of that one shared endpoint. Both statements follow from C3 using a third copy of an endpoint mask. Both crossed corners are forbidden by C2. In the remaining case the endpoint columns (j\in S\setminus R,q\in R\setminus S) are exclusive, and for each (l\in S\cap R), no repeated mask contains (j,q,l); otherwise a third copy supplies C3.

Fix one ordinary maximum mask (K), |K|=k. Write (a(S)=|S\cap K|). Crucially, if both matched endpoint columns lie in (K), then
[
a(S)+a(R)\le k+1.
]
For equal-column or one-crossed pairs, their intersection has size one. For exclusive pairs, there can be no common column of (K), because the repeated mask (K) would contain the forbidden triple. This projected constraint is stronger for pricing than using only the two full occupied-row sizes.

## 2. A two-price certificate

Choose (0<c\le1/2). A cell in (K) belonging to a row with (a) occupied columns in (K) has price
[
w(a)=\max\{c,(k+1-a)/(k+1)\},
]
and every cell outside (K) has price (1-c). Each ordinary matched pair costs at least one: for two inside endpoints use the projected inequality, for mixed endpoints use the floor (c), and for two outside endpoints use (c\le1/2).

Let (b=|S\setminus K|\le t), (a+b\le k). Only the (a+b-1) nonbase cells are priced. On the floor branch (w=c), their total is at most
[
C_0=t+c(k-1-2t).
]
Indeed there are at most (k-1) endpoints and at most (t) outside endpoints. On the linear branch with (w\le1-c), (a\ge1), and removing the cheaper singleton base gives a total at most
[
(a-1)(k+1-a)/(k+1)+t(1-c)\le A=\lfloor k^2/4\rfloor/(k+1)+t(1-c).
]
On the linear branch with (w\ge1-c), the total is at most
[
a(k+1-a)/(k+1)+(t-1)(1-c)\le B=\lfloor(k+1)^2/4\rfloor/(k+1)+(t-1)(1-c).
]
If (b=0) the same bound holds because (t\ge1) and omitting the base only reduces the price; if (a=0) it also holds. By parity of (k), the difference of the two integer quadratic maxima is at most ((k+1)/2); hence (B-A\le c-1/2\le0). Thus every ordinary row costs at most
[
C=\max\{t+c(k-1-2t),\lfloor k^2/4\rfloor/(k+1)+t(1-c)\}.
]
This holds for all widths and projected maximum masks under the stated assumptions. Nonnegative prices allow us to drop exceptional pairs, whose number is bounded in fixed width. Therefore (F\le Cm+O_n(1)).

## 3. Uniform choice of price

Set
[
L=n/3-1/2-1/[6(n-2)]\le\rho_n,\qquad
c=(L-t)/(n-3t-1).
]
In the asserted range the denominator is positive, (L>t), and (2(L-t)\le n-3t-1) since (t\le n/3+1/[3(n-2)]). So this is an allowed price and (C_0=L). It is enough to show
[
(L-t)(n-2t-1)/(n-3t-1)-k^2/[4(k+1)]\ge0.
]
After multiplication by the positive denominator (12(k+1)(n-3t-1)(n-2)), and writing (n=5t+e), (k=4t+e), its numerator is
```
Q = e^4 + 11 e^3 t - 5 e^3 + 38 e^2 t^2 - 49 e^2 t
    + 40 e t^3 - 158 e t^2 + 8 e t + 14 e
    - 160 t^3 + 30 t^2 + 36 t - 10.
```
For (t=1+u,e=5+v) direct expansion gives
```
40 u^3 v + 40 u^3 + 38 u^2 v^2 + 342 u^2 v + 310 u^2
+ 11 u v^3 + 192 u v^2 + 907 u v + 726 u
+ v^4 + 26 v^3 + 229 v^2 + 744 v + 516,
```
which is positive for all (u,v\ge0). For (e=4), the same polynomial is (6(t-3)(t+1)\ge0) for (t\ge3). All algebra is exact. Hence (A\le L\le\rho_n), proving the claim. Taking (t/n\le1/5-\eta) ensures (n\ge5t+5) eventually.

The known balanced three-block construction gives the matching lower slope globally. The theorem only settles the upper bound conditional on a large ordinary mask; the intermediate maximum-mask regime remains open in general.
