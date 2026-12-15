# Sharpened binomial-row reserve for digit-word carry

Agent 64, 2026-12-15. This refines the cap-independent `2D` reserve in Agent 25's digit-word conductor theorem. It is a sufficient reserve improvement for the integer shift-word monoid; it does not assert that the reserve is necessary.

## Setup and exact row charge

Use Agent 25's notation: `A>=2`, homogeneous degree `D`, endpoint basis `x^(D-j) z^j` with `z=x+A s`, and descending signed carry rows. At row `b` put `n=b-1` and

\[
\alpha_{n,k}=\binom nk A^{-k}(1-A^{-1})^{n-k},\qquad
\alpha_{n,k}=0\quad(k\notin[0,n]).
\]

A retained digit `r` is necessarily in `1,...,A-1`. Its charge at endpoint index `l`, from carry column `j`, is

\[
\frac{A-r}{A}\alpha_{n,l-j}+\frac rA\alpha_{n,l-j-1}.
\]

For any nonnegative `a,b` and `1<=r<=A-1`,

\[
\frac{A-r}{A}a+\frac rA b
\le \frac{A-1}{A}\max(a,b)+\frac1A\min(a,b).
\]

Indeed, if `a>=b` the difference after multiplying by `A` is `(r-1)(a-b)`; if `b>=a` it is `(A-r-1)(b-a)`. This uses the *strictly interior* digit restriction; allowing `r=0` or `r=A` would change the estimate.

The binomial row `alpha_n` is unimodal and sums to one. Extending it by zero outside its support and writing `M_n(A)=max_k alpha_{n,k}`, unimodality gives

\[
\sum_{k\in\mathbb Z}\max(\alpha_{n,k},\alpha_{n,k-1})=1+M_n(A),\qquad
\sum_{k\in\mathbb Z}\min(\alpha_{n,k},\alpha_{n,k-1})=1-M_n(A).
\]

Summing the pointwise bound over all carry columns therefore bounds the total charge from row `b` at any fixed endpoint by

\[
1+\left(1-\frac2A\right)M_{b-1}(A),
\]

strictly improving Agent 25's coarse row bound `2` whenever `A>2` (and giving the exact row bound `1` when `A=2`).

## Sharpened sufficient conductor

Define

\[
R_D(A)=D+\left(1-\frac2A\right)\sum_{n=0}^{D-1}M_n(A).
\]

The same digit-carry proof now shows: if an integral homogeneous polynomial has endpoint coordinates `f_0,...,f_D` with `f_j>=R_D(A)` for every `j<D` and `f_D>=0`, then it is a nonnegative integer sum of legal degree-`D` shift words. The terminal endpoint is unchanged: its total charge is strictly less than one, so its integral residual is nonnegative. For the other endpoints, the refined row charges sum to at most `R_D(A)`, so the integral residual multiplicities are nonnegative. The digit-word count and the algebraic carry identities are exactly those in Agent 25's theorem; only the per-row charge estimate is sharpened.

The peak has a closed exact form. The ratio

\[
\frac{\alpha_{n,k+1}}{\alpha_{n,k}}=\frac{n-k}{(k+1)(A-1)}
\]

shows that a mode is `k_n=floor((n+1)/A)`, hence

\[
M_n(A)=\binom{n}{k_n}A^{-k_n}\left(1-\frac1A\right)^{n-k_n}.
\]

Thus `R_D(A)` is an explicit rational number, not a floating-point estimate. Its ceiling is a convenient integer threshold when the endpoint coordinates are known to be integral; the theorem itself uses the rational threshold above.

## Compact dense regime asymptotic

Suppose `D/A -> lambda` with `0<lambda<2`. Uniformly for `0<=n<D`, `Bin(n,1/A)` is within `O(1/A)` total variation of `Poisson(n/A)` (Le Cam's bound). Its maximum atom therefore converges uniformly to

\[
m(x)=\max_{k\ge0}e^{-x}\frac{x^k}{k!}
=e^{-x}\frac{x^{\lfloor x\rfloor}}{\lfloor x\rfloor!}.
\]

A Riemann-sum limit yields

\[
\frac{R_D(A)}D\longrightarrow 1+\frac1\lambda\int_0^\lambda m(x)\,dx.
\]

For `lambda<2` this is elementary:

\[
1+\frac{1-e^{-\lambda}}{\lambda},\quad 0<\lambda\le1;
\qquad
1+\frac{1+e^{-1}-(1+\lambda)e^{-\lambda}}{\lambda},\quad1\le\lambda<2.
\]

In the dense four-row scaling `D=4d+6`, `A=m+O(1)`, and `m/d -> kappa>2`, one has `lambda=4/kappa`. The limiting sufficient reserve is therefore about `1.49D` to `1.82D` for `kappa` from just above `2` through `10`, rather than the universal `2D`. The limit approaches `2D` only as `kappa` tends to infinity.

## Exact validation and scope

`sims/digit_reserve64.py` checks the binomial mode formula, the two unimodal max/min sum identities, and the sharp per-row bound with exact rational arithmetic for 1,600 pairs `2<=A<=17`, `0<=n<100`, including every allowed nonzero digit. `sims/DigitReserve64.lean` kernel-checks the pointwise max/min mixture inequality and both algebraic difference identities. These checks validate the finite identities, not the asymptotic limit. The asymptotic follows from the stated total-variation and Riemann-sum argument.

This sharper reserve can reduce sufficient interior thresholds in future dense families. It does not remove Agent 25's separate boundary-pair membership gate, and it does not improve the already enormous `d=9,m=145,C=147` endpoint reserve. It is a general conductor refinement, not a new original FMP solution.
