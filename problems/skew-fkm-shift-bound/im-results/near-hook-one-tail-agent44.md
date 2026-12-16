# Exact sharp shift cap for the one-tail near-hook puncture

Agent 44 — 2026-12-14. The explicit cubic calculation below is retained. The [all-parameter positive-residue proof by A3](near-hook-residues-agent3.md) supplies the equal-degree integer lift (Section 6, s=2) and extends the conclusion to all near-hooks. The earlier variable-degree monomial argument is corrected below. No new original-question count.

## Theorem

Let Q=(a,2,1)/(1), with a>=3, and set r=a-1. Then Q has N=r+3 elements and height r. Its normalized order polynomial has the explicit factorization
\[
N!\,\Omega_Q(t)=
\left(\prod_{j=0}^{r-1}(t+j)\right)
\left(c_0+c_1t+c_2t^2+c_3t^3\right),
\]
where
\[
\begin{aligned}
c_0&=2r,\\
c_1&=\binom r3+5\binom r2+4r+3,\\
c_2&=3\binom r3+7\binom r2+7r+3,\\
c_3&=2\binom r3+6\binom r2+5r.
\end{aligned}
\]
All four coefficients are nonnegative integers. The exact least real and unscaled integer shift cap is r-1=a-2=height(Q)-1 by the degree-preserving A3 construction; coefficientwise positivity alone does not establish that conclusion.

## Proof

Write A_1<...<A_r for the top-row chain, B_1<B_2 for the first-column chain below the deleted cell, and C for cell (2,2). The only cross-relations are A_1<C and B_1<C. For positive integer t, fix the label k of C. The number of ways to label the A-chain with A_1<=k is
\[
\binom{t+r-1}{r}-\binom{t-k+r-1}{r},
\]
because the excluded assignments have A_1>k and become arbitrary weak chain maps into [t-k] after subtracting k. The analogous count for the B-chain is
\[
\binom{t+1}{2}-\binom{t-k+1}{2}.
\]
The two chain choices are independent once k is fixed, so
\[
\Omega_Q(t)=\sum_{k=1}^{t}
\left[\binom{t+r-1}{r}-\binom{t-k+r-1}{r}\right]
\left[\binom{t+1}{2}-\binom{t-k+1}{2}\right].
\tag{1}
\]
The height is r, so order-polynomial reciprocity gives roots 0,-1,...,-(r-1). Thus R_r(t)=product_{j=0}^{r-1}(t+j) divides N! Omega_Q(t). The quotient G(t) is a polynomial of degree three.

Evaluate (1) at t=1,2,3,4 and divide by R_r(t). Direct finite sums and the hockey-stick identity give
\[
\begin{aligned}
G(1)&=(r+1)(r+2)(r+3),\\
G(2)&=(5r+3)(r+2)(r+3),\\
G(3)&=(14r^2+36r+12)(r+3),\\
G(4)&=30r^3+168r^2+252r+60.
\end{aligned}
\]
A cubic is uniquely determined by these four values. Solving the four linear equations in the monomial basis gives exactly the coefficients c_0,...,c_3 displayed above. This is an identity of polynomials, since G has degree three. The binomial coefficients and all remaining terms are nonnegative integers for r>=2, proving the stated coefficient positivity.

Finally, the longest chain has length r, so the established reciprocity obstruction forces every nonzero nonnegative real shift-word combination to have cap at least r-1. The cap is therefore sharp over both coefficient semirings.

For the equal-degree upper bound use [A3's residue constructor](near-hook-residues-agent3.md#6-exhaustive-remaining-parameters), Section 6 (s=2), including the r=2 boundary. The original suggested monomials t^j R_r(t) had degree r+j rather than N=r+3 except at j=3, so were not valid FKM words. The new constructive lift yields full-degree words with integer multiplicities, no scaling, and cap r-1. Thus the original conclusion is now proved by a different, explicit lift.
