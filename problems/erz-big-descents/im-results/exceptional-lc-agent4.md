# Exceptional ERZ log-concavity: all-order endpoint certificates

Agent 4, 2026-12-01. Partial result for Elizalde–Rivera–Zhuang Conjecture 4.6 in the exceptional bdes-Wilf class of {123,132}. We use the positive formula proved by Agent 14 in [run-real-rooted-agent14.md](run-real-rooted-agent14.md), rather than repeat the finite n<=3000 test:
\[
 b_{n,k}=\sum_r\binom r{k+2-r}\binom{n-r}k,\quad n\ge1,\ k\ge0.
\]
Ordinary binomial coefficients outside 0<=b<=a are zero, including negative upper arguments. The polynomial for n=0 is 1.

## Results

1. For **every n**, the inequality b_(n,k)^2 >= b_(n,k-1)b_(n,k+1) holds at each k=1,...,150 (exact finite differences).
2. Put d_n=floor((2n-2)/3), the degree for n>=1. For **every n**, the same inequality holds at every interior index k=d_n-j, j=1,...,60 (exact finite differences separately on the three residue classes of n mod 3).
3. Analytically, for each fixed lower index k or fixed upper distance j, strict log-concavity holds eventually as n tends to infinity.

Thus the certificates cover all coefficient positions at every n whose degree is at most 211, and additionally the indicated two bands at arbitrary n. This is genuinely an infinite-order certificate, not a proof of the unrestricted middle band.

## Lower edge

For k>=1 set n0=k+1+floor((k+4)/2), the first possible order with b_(n,k+1)>0. (The minimum feasible r for coefficient k+1 is ceil((k+3)/2).) For n<n0 the right side is zero. For n>=n0 all tops n-r in the three finite sums for k-1,k,k+1 are nonnegative, because r<=k+3<=n0, except k=1 where equality also holds. Consequently the deficit
\[
 P_k(n)=b_{n,k}^2-b_{n,k-1}b_{n,k+1}
\]
is the restriction of a polynomial in n of degree at most 2k. Its exact Newton expansion is
\[
 P_k(n_0+u)=\sum_{i=0}^{2k}\Delta^iP_k(n_0)\binom ui,\qquad u=0,1,\dots.
\]
All binomials here are nonnegative. It therefore suffices to check a finite list of integer forward differences. Our checker finds all these differences nonnegative for k=1,...,150. This certifies the claim for every n, with no numerical approximation or extrapolation.

For fixed k, the leading coefficient of b_(n,k) as a polynomial of degree k is
\[
 L_k=\frac{F_{k+3}}{k!},
\]
where F_0=0,F_1=1. Indeed the sum of the first binomial factors counts tilings of length k+2 by tiles of length one and two. By Cassini's identity,
\[
 (k+1)F_{k+3}^2-kF_{k+2}F_{k+4}
 =F_{k+3}^2+k(-1)^{k+2}>0
\]
for k>=1. Thus the leading coefficient of P_k is strictly positive, proving eventual strict log-concavity for every fixed k even beyond the checked range.

## Upper edge

With slack delta=2n-3k-2, substitute a=2r-k-2 and c=n-r-k. Then a,c>=0, a+2c=delta, and
\[
 b_{n,k}=\sum_{\substack{0\le a\le\delta\\a\equiv\delta\ (2)}}
 \binom{(k+2+a)/2}{a}\binom{k+(\delta-a)/2}{(\delta-a)/2}. \tag{1}
\]
When delta<0 the sum is empty. Positivity at each k<=floor((2n-2)/3) follows by choosing a=0 or 1 to match the parity, and then c=(delta-a)/2. Hence this is precisely the degree.

For each residue rho of n modulo 3 and fixed j>=1, let k=d_n-j, and let n0 be the first n in that residue with k>=1. The slack is constant delta=3j+(2n-2 mod 3) as n advances by 3. In (1), every summand is a polynomial in the integer parameter u=(n-n0)/3 of degree at most a+c<=delta, since k=k0+2u and the tops are nonnegative. For neighboring indices k±1, the slacks are delta∓3. Thus
\[
 Q_{\rho,j}(u)=P_{d_{n_0+3u}-j}(n_0+3u)
\]
has degree at most 2delta. Check its first 2delta+1 Newton differences at u=0. All are nonnegative for each rho and j=1,...,60, proving the upper band for every n.

For fixed delta>=0 the leading coefficient of b_(n,k) as k tends to infinity at that slack is 2^(-delta)/delta!, obtained only at a=delta. At interior j>=1 (so delta>=3), the leading coefficient of the deficit is positive because
\[
 ((\delta-3)!(\delta+3)!)/(\delta!)^2>1.
\]
This proves eventual strict log-concavity at any fixed distance from the upper edge.

## Additional generating function

The columns are
\[
 G_k(z)=\sum_{n\ge1}b_{n,k}z^n
 =\frac{z^k}{(1-z)^{k+1}}F^*_{k+2}(z),\quad
 F^*_h(z)=\sum_r\binom r{h-r}z^r,
\]
where F^*_0=1,F^*_1=z and F^*_h=z(F^*_{h-1}+F^*_{h-2}). Hence for k>=2,
\[
 G_k(z)=\frac{z^2}{1-z}G_{k-1}(z)+\frac{z^3}{(1-z)^2}G_{k-2}(z).
\]
This Fibonacci-column structure may help with a uniform Newton-coefficient argument; it does not itself imply row log-concavity. A direct termwise midpoint proof fails for some neighboring summands.

## Reproduction

Run [exceptional-lc-agent4.py](../sims/exceptional-lc-agent4.py) with default settings. The independently parameterized two positive sums agree at all n=1,...,99 and every index up through one beyond the degree. Both all-order Newton certificates were executed locally and passed. Each certificate has bounded polynomial degree proved above, and all arithmetic is exact Python integers.

No claim of complete Conjecture 4.6, no verified-count increment. The remaining task is to prove all forward differences nonnegative at unbounded lower or upper index, or obtain a genuinely uniform row-log-concavity argument.
