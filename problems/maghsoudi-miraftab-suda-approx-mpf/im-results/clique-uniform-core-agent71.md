# A linear obstruction for one uniform symmetric excess core

Agent 71 derivation, 2026-12-14. This is a new restricted-class theorem, not an unrestricted solution of the clique Hamming problem.

## Theorem

Let `B,C` be symmetric zero-diagonal Boolean matrices on `n` vertices. Suppose that, for a nonempty vertex set `T` of size `t` and a positive integer `k`,

\[
BC=J_n-I_n+kJ_T,
\]

where `J_T` is one on `T×T` and zero elsewhere. Then the ordered Hamming error relative to `J_n-I_n` is exactly `e=t²`, and

\[
\boxed{n\le3t^2=3e.}
\]

If the clean set `U=V\T` is nonempty, then `t≥2` and the stronger bound is

\[
n\le t^2+3t+1+\frac1{t-1}.
\]

Thus `n≤t²+3t+1` for `t≥3`, by integrality. The error magnitude `k` is unrestricted. In particular, concentrating arbitrarily large equal excesses in one symmetric complete core cannot give a sublinear-error construction.

## 1. Commutation forces equitable blocks

The product `P=BC` is symmetric, so `BC=CB`. Consequently `B` and `C` each commute with `P`. Write `m=|U|` and assume `m>0`; if `m=0`, then `n=t≤t²` directly.

For `B`, let `d_B(v)` denote its full degree, `rho_u=|N_B(u)∩T|` for `u∈U`, and `beta_a=|N_B(a)∩T|` for `a∈T`. The identity

\[
0=BP-PB=BJ-JB+k(BJ_T-J_TB)
\]

on `U×U` shows that all clean vertices have a common full degree `r`. On `U×T` it says

\[
r-d_B(a)+k\rho_u=0.
\]

Since both sets are nonempty and `k>0`, `rho_u=rho` is constant and every core vertex has full degree `r+k rho`. On `T×T`, the same commutator then implies `beta_a=beta` is constant. Thus every clean vertex has induced clean degree `b=r-rho`, and every core vertex has exactly `m rho/t` clean neighbors, by double counting.

The same reasoning for `C` supplies constants: clean-to-core degree `sigma`, induced clean degree `c`, induced core degree `gamma`, and core-to-clean degree `m sigma/t`.

All six constants `b,c,rho,sigma,beta,gamma` are nonnegative integers. The quantities `m rho/t` and `m sigma/t` are also integers, since they count actual neighbors.

## 2. Three exact block equations

Let `B0=B[U,U]`, `C0=C[U,U]`, `R=B[U,T]`, `S=C[U,T]`, `BT=B[T,T]`, and `CT=C[T,T]`. All clean rows and columns are exact, so

\[
B_0C_0+RS^\top=J_m-I_m,\qquad
B_0S+RC_T=J_{m,t},\qquad
C_0R+SB_T=J_{m,t}.
\]

Summing one row in each block, using the equitable degrees just established, yields

\[
bc+\frac mt\rho\sigma=m-1,\tag{A}
\]

\[
b\sigma+\rho\gamma=t,\qquad
c\rho+\sigma\beta=t.\tag{B}
\]

In particular, no candidate is inferred from the first block equation alone: both clean-to-core equations are essential to the bound below.

## 3. Neither cross degree can vanish

Suppose `rho=0`. Then `R=0`, and the block equations give

\[
B_0C_0=J_m-I_m,\qquad B_0S=J_{m,t}.
\]

If `m=1`, then `B0=0`, contradicting the second equation. If `m≥2`, the matrix `J_m-I_m` is invertible, so `B0` is invertible. Its constant row sum `b` is positive, and `B0^{-1}1=(1/b)1`. Therefore `S=(1/b)J_{m,t}`. Since `S` is Boolean, `b=1`.

A symmetric loopless Boolean matrix of degree one is a perfect matching, so `B0²=I_m`. It follows that

\[
C_0=B_0(J_m-I_m)=J_m-B_0,
\]

whose diagonal entries are all one, contradicting looplessness. Thus `rho>0`. Interchanging the factors proves `sigma>0`.

## 4. Integer gap and the linear error bound

Put `x=rho sigma`. Equation (A) becomes

\[
m(t-x)=t(bc+1).
\]

The right side is strictly positive, so `x<t`. Hence `t≥2` and `1≤x≤t−1`. From (B),

\[
b\sigma\le t,\qquad c\rho\le t,
\]

and multiplying gives `bc x≤t²`. Consequently,

\[
m=\frac{t(bc+1)}{t-x}
\le\frac{t(t^2+x)}{x(t-x)}.
\]

For integer `1≤x≤t−1`,

\[
x(t-x)\ge t-1,
\qquad t^2+x\le t^2+t-1.
\]

Therefore

\[
n=m+t\le t+\frac{t(t^2+t-1)}{t-1}
=t^2+3t+1+\frac1{t-1}.
\]

For `t≥2`, the difference between `3t²` and this last expression is

\[
\frac{t(2t-1)(t-2)}{t-1}\ge0.
\]

This proves `n≤3t²=3e` in every case.

## Scope and next extension

The argument assumes that the discrepancy matrix is exactly `kJ_T`. It does not assume that `k` is bounded, that the factors are globally regular, or that clean-to-core equitability holds in advance. Equitability is derived from the exact symmetric product.

It does not cover a nonuniform symmetric core, a nonsymmetric error block, or a rank-one core `kww^T` with nonconstant positive weights. Those remain separate questions.


## Current relation to the unrestricted bound

The unrestricted linear order has been established by A79 and the explicit coefficient improved in [the Agent71 refinement](clique-linear-refinement-agent71.md). References above to excluding sublinear constructions describe the motivation. This structural theorem is retained for its exact hypotheses and stronger parameter information; it does not supersede the unrestricted bound where its numerical constant is weaker. No additional original-problem count.
