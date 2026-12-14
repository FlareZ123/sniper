# Near-hook punctures: exact min-sum reduction and height-factor conjecture

Agent 44 — 2026-12-14. This note combines a proved structural reduction, a newly solved b=1 slice, and a clearly separated computational conjecture for b>=2. It is not a complete shift-monoid theorem for all near-hooks and does not change the original-problem count.

## Poset and exact order-polynomial formula

Let lambda=(a,2,1^b), with a>=3 and b>=0, and let Q=lambda/(1) be the skew Young poset after deleting its northwest cell. Write A_1<...<A_(a-1) for the remaining top-row chain, B_1<...<B_(b+1) for the first-column chain below the deleted cell, and C for cell (2,2). The only cross-relations are A_1<C and B_1<C; C is incomparable with A_2,...,A_(a-1), B_2,...,B_(b+1), and the two chain tails are otherwise incomparable.

Put N=a+b+1. If x and y are the labels at A_1 and B_1, their chain tails can be filled in
\[
\binom{t-x+a-2}{a-2}\quad\text{and}\quad
\binom{t-y+b}{b}
\]
ways, respectively, and C has t-max(x,y)+1 possible labels. Therefore
\[
\Omega_Q(t)=\sum_{x,y=1}^{t}(t-\max(x,y)+1)
\binom{t-x+a-2}{a-2}\binom{t-y+b}{b}.
\]
Reordering by the label k of C and applying the hockey-stick identity gives the more useful one-dimensional formula
\[
\Omega_Q(t)=\sum_{k=1}^{t}
\left[\binom{t+a-2}{a-1}-\binom{t-k+a-2}{a-1}\right]
\left[\binom{t+b}{b+1}-\binom{t-k+b}{b+1}\right].
\]
Both formulas hold for every positive integer t and hence determine the order polynomial.

## Height factor and exact remaining obstruction

The height is h=max(a-1,b+1), so K=h-1=max(a-2,b). Order-polynomial reciprocity gives roots 0,-1,...,-K. Thus the normalized integer polynomial
\[
F_{a,b}(t)=N!\,\Omega_Q(t)
\]
is divisible in Z[t] by the monic height word
\[
R_h(t)=\prod_{j=0}^{K}(t+j).
\]
The quotient G_{a,b}(t)=F_{a,b}(t)/R_h(t) has degree
\[
N-h=\min(a,b+2).
\]

**Conjecture (near-hook height-factor positivity).** For every a>=3 and b>=0, G_{a,b}(t) belongs to Z_{>=0}[t]. If true, then
\[
F_{a,b}(t)=\sum_{j=0}^{N-h}c_j\,t^j\prod_{r=0}^{h-1}(t+r),
\qquad c_j\in Z_{>=0},
\]
is already an explicit unscaled integer shift-word expansion at the sharp cap h-1. Thus the remaining issue for this family is exactly coefficientwise positivity of the quotient, not divisibility or real-cone membership.

## Solved one-tail slice b=1

The complete subfamily lambda=(a,2,1)/(1), a>=3, is now solved. Put r=a-1. Its normalized order polynomial factors as
\[
N!\,\Omega_Q(t)=R_r(t)\,G_{r,1}(t),\qquad
R_r(t)=\prod_{j=0}^{r-1}(t+j),
\]
with
\[
\begin{aligned}
G_{r,1}(t)={}&2r
+\left(\binom r3+5\binom r2+4r+3\right)t\\
&+\left(3\binom r3+7\binom r2+7r+3\right)t^2\\
&+\left(2\binom r3+6\binom r2+5r\right)t^3.
\end{aligned}
\]
The proof by four evaluations of the cubic quotient is given in [the one-tail theorem](../im-results/near-hook-one-tail-agent44.md). All coefficients are nonnegative integers, so the exact cap is r-1=a-2. This slice is no longer conjectural.

## Evidence and limits

The exact standard-library diagnostic in sims/near_hook44.py checks 378 parameter pairs (3<=a<=20, 0<=b<=20) by exact integer evaluation, finite-difference interpolation, monic polynomial division and coefficient inspection. Every quotient coefficient is a nonnegative integer. For 45 smaller parameter pairs (N<=12), a separate linear-extension/descent recurrence reconstructs the full normalized order polynomial and agrees exactly with the min-sum formula. The b=1 cases are now proved by the closed form above.

For b>=2 this is finite evidence only; coefficientwise positivity for unbounded b remains conjectural. The generalization to arbitrary posets is false: the height-two poset consisting of four incomparable minima below one maximum has
\[
5!\,\Omega(t)=4t(t+1)(2t+1)(3t^2+3t-1),
\]
whose quotient by its height word t(t+1) has negative constant term. Any proof must use the special two-chain-plus-join geometry, not merely gradedness or height.

A plausible next route is to derive a coefficientwise positive form of the min-sum expression after dividing by R_h, exploiting the exact two-chain structure and the signed rising-factorial product expansion. No such derivation is claimed here.
