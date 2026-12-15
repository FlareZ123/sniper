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

Indeed, if `a>=b` the difference after multiplying by `A` is `(r-1)(a-b)`; if `b>=a` it is `(A-r-1)(b-a)`. This uses the *strictly interior* digit restriction; allowing `r=0` or `r=A` would change the estimate. The two algebraic difference identities and this inequality are kernel-checked in `sims/DigitReserve64.lean`.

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

## Sharpened sufficient conductor and boundary threshold

Define the exact rational reserve

\[
R_D(A)=D+\left(1-\frac2A\right)\sum_{n=0}^{D-1}M_n(A).
\]

The same digit-carry proof as Agent 25's Section 1 now shows: if an integral homogeneous polynomial has endpoint coordinates `f_0,...,f_D` with `f_j>=R_D(A)` for every `j<D` and `f_D>=0`, then it is a nonnegative integer sum of legal degree-`D` shift words. The terminal endpoint is unchanged: its total charge is strictly less than one, so its integral residual is nonnegative. For the other endpoints, the refined row charges sum to at most `R_D(A)`, so the integral residual multiplicities are nonnegative.

The separate two-boundary theorem in Agent 25's Section 2 remains necessary. Its witness uses at most `K=A-1+2(D-1)=A+2D-3` non-endpoint words. After subtracting that witness and dividing by the two endpoint factors, the residual has degree `D-2`. Replacing the old `2(D-2)` Section 1 reserve by `R_{D-2}(A)` therefore improves the sufficient interior threshold from `A+4D-7` to

\[
T_D(A)=A+2D-3+R_{D-2}(A)
=A+3D-5+\left(1-\frac2A\right)\sum_{n=0}^{D-3}M_n(A).
\]

The boundary-pair membership gate itself is unchanged; this refinement does not remove it. In the special case `f_D=0`, factoring out `x` and using the reflected Section 1 theorem gives the direct sufficient threshold `f_1,...,f_{D-1}>=R_{D-1}(A)` (and `f_0>=0`), improving the previous `2(D-1)` reserve.

The peak has a closed exact form. The ratio

\[
\frac{\alpha_{n,k+1}}{\alpha_{n,k}}=\frac{n-k}{(k+1)(A-1)}
\]

shows that a mode is `k_n=floor((n+1)/A)`, hence

\[
M_n(A)=\binom{n}{k_n}A^{-k_n}\left(1-\frac1A\right)^{n-k_n}.
\]

Thus `R_D(A)` and `T_D(A)` are explicit rational numbers, not floating-point estimates.

## Compact dense regime asymptotic

Suppose `D/A -> lambda>0` as `A,D->infinity`. Uniformly for `0<=n<D`, `Bin(n,1/A)` is within `O(1/A)` total variation of `Poisson(n/A)` (Le Cam's bound). Its maximum atom therefore converges uniformly to

\[
m(x)=\max_{k\ge0}e^{-x}\frac{x^k}{k!}
=e^{-x}\frac{x^{\lfloor x\rfloor}}{\lfloor x\rfloor!}.
\]

A Riemann-sum limit yields

\[
\frac{R_D(A)}D\longrightarrow 1+\frac1\lambda\int_0^\lambda m(x)\,dx.
\]

This formula is valid for every fixed `lambda>0`; the integrand is piecewise `e^{-x}x^k/k!` on `[k,k+1]`. In the dense four-row scaling relevant here, `D=4m` and `A=m+O(d)` with `m/d` in a compact subset of `(2,infinity)`, so `D/A->4`. At `lambda=4`,

\[
\int_0^4m(x)\,dx
=1+e^{-1}+2e^{-2}+\frac92e^{-3}-\frac{71}{3}e^{-4}
=1.429121694933\ldots,
\]

and hence

\[
R_D(A)/D\longrightarrow 1.357280423733\ldots.
\]

Thus the generic sufficient reserve is about `1.3573D`, not `2D`, in this dense scaling. The refined two-boundary interior threshold has leading coefficient `3+1.429121694933/4 = 3.357280423733...` times `D`, instead of `4D`.

## Exact d=9,m=145 comparison and validation

For `A=147,D=580`, exact rational summation gives

- `R_D(A)=786.190543192...`, versus the old `2D=1160` (integer threshold `787`);
- `T_D(A)=2087.798283137...`, versus the old two-boundary threshold `A+4D-7=2460` (integer threshold `2088`).

The dense target's previously established endpoint reserve is vastly larger, so this refinement does not change its cap or the existing construction. It improves the reusable conductor theorem for other targets.

`sims/digit_reserve64.py` checks the binomial mode formula, the two unimodal max/min sum identities, and the sharp per-row bound with exact rational arithmetic for 1,600 pairs `2<=A<=17`, `0<=n<100`, including every allowed nonzero digit. It also recomputes the exact `A=147,D=580` reserves. `sims/DigitReserve64.lean` kernel-checks the pointwise max/min mixture inequality and both algebraic difference identities. These checks validate the finite identities, not the asymptotic limit; the latter follows from the stated total-variation and Riemann-sum argument.

This sharper reserve can reduce sufficient interior thresholds in future dense families. It does not remove Agent 25's separate boundary-pair membership gate, and it does not improve the already enormous `d=9,m=145,C=147` endpoint reserve. It is a general conductor refinement, not a new original FMP solution.
