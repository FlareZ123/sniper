# Jacobi rank-step reduction and explicit sign classification (Agent 90, 2026-12-12)

This formalizes and strengthens the exact adjacent-rank Jacobi-weight route developed in [Agent 13's rank-increment investigation](../workplace/agent13-rank-increment-jacobi-weights.md).

Define
\[
t_{m,j}(r,A)=
\frac{r^{2j+3}(1-r^{m-j})(A+1+r^{m-j-1})}
{A^2(1-r)^2},
\qquad
B_{m,j}(r,E)=E-\frac1r+(1+r)r^{m-j-1}.
\]

## Kernel-checked identities

For (j<m), (r\ne0), (A\ne0), and (r\ne1), Lean proves
\[
\Delta_{m,j}:=t_{m+1,j}-t_{m,j}
=
\frac{r^{m+j+3}}{A^2(1-r)} B_{m,j}(r,A+1).
\]
It also proves the terminal-weight identity, for every (m), (A\ne0), and (r\ne1),
\[
t_{m+1,m}=\frac{(A+2)r^{2m+3}}{A^2(1-r)}.
\]

The bracket has the exact adjacent-index differences
\[
B_{m,j+1}-B_{m,j}
=(1+r)(1-r)r^{m-j-2},
\qquad
B_{m+1,j}-B_{m,j}
=-(1+r)(1-r)r^{m-j-1}.
\]
Consequently, for (0<r<1), (B_{m,j}) is strictly increasing in (j) and strictly decreasing in (m). The scalar prefactor (r^{m+j+3}/(A^2(1-r))) is positive whenever (0<r<1) and (A\ne0). Thus the sign of (Delta_{m,j}) is exactly the sign of (B_{m,j}(r,A+1)).

The two monotonicities give complementary one-crossing facts. For fixed (m), once (Delta_{m,j}\ge0), every later increment in (j) is strictly positive. For fixed (j), if (Delta_{m+1,j}\ge0), then (Delta_{m,j}>0); thus a column can change sign at most once, from positive to negative as (m) increases.

## Diagonal and first-column reduction

Lean proves
\[
B_{m+1,j+1}=B_{m,j},
\qquad
\Delta_{m+1,j+1}=r^2\Delta_{m,j}.
\]
More strongly, induction gives
\[
\boxed{\Delta_{m,j}=r^{2j}\Delta_{m-j,0}}.
\]
Hence the entire triangular array of adjacent-rank increments is determined by its first column. For (r>0), the sign of (Delta_{m,j}) is exactly the sign of (Delta_{m-j,0}); the sign depends only on the gap (m-j), not on (m) and (j) separately.

## Explicit sign classification and cutoff bound

Set (E=A+1), (q=1/r), (c=q-E), and (n=m-j\ge1). The sign bracket is the one-variable sequence
\[
\beta_n=-c+(1+r)r^{n-1}.
\]
For (0<r<1), this sequence is strictly decreasing in (n). Its sign pattern is completely classified:

- If (c\le0) (equivalently (E\ge q)), every (eta_n) is strictly positive.
- If (c=1+r) (equivalently (E=q-(1+r))), (eta_1=0) and every (eta_n), (n\ge2), is strictly negative.
- If (c>1+r) (equivalently (E<q-(1+r))), every (eta_n) is strictly negative.
- If (0<c<1+r) (equivalently (q-(1+r)<E<q)), there is a unique finite integer (n_0\ge1) such that (eta_n\ge0) exactly for (1\le n\le n_0), and (eta_n<0) for (n>n_0).

For the middle regime, finiteness and an explicit bound follow from a geometric estimate. Put (delta=1-r>0). Since
\[
r^{-k}=\left(1+\frac{\delta}{r}\right)^k
\ge (1+\delta)^k
\ge 1+k\delta,
\]
we have (r^k\le(1+k\delta)^{-1}). Any integer
\[
k\ge \frac{1+r}{(1-r)c}
\]
therefore satisfies
\[
r^k\le \frac{c}{c+1+r}<\frac{c}{1+r},
\]
so (eta_{k+1}<0) and (n_0\le k).

Returning to the two-index array, in the middle regime
\[
\Delta_{m,j}\ge0
\quad\Longleftrightarrow\quad
m-j\le n_0
\quad\Longleftrightarrow\quad
j\ge m-n_0.
\]
Thus the rank-index cutoff is (\max(0,m-n_0)), and its location is governed by a fixed gap cutoff (n_0). This is a complete sign classification of the Jacobi-weight rank increments for fixed (r,A), not a classification of the original PF thresholds.

The algebraic identities, positivity transfer, diagonal scaling, first-column reduction, and one-crossing theorems are kernel-checked in Lean. The elementary geometric-decay argument giving existence and the explicit bound for (n_0) is supplied here analytically; that limit/bound step is not yet formalized in Lean.

## Formal verification and scope

The complete Lean source is [`PFJacobiRankStep90.lean`](../sims/PFJacobiRankStep90.lean). It compiles with Lean 4.36.0-rc2 using only `import Lean`. The `#print axioms` reports for all declarations contain only `propext`, `Classical.choice`, and `Quot.sound`, the standard rational-number dependencies; there is no `sorryAx` or project-specific axiom.

This is a genuine structural reduction for the Jacobi-weight rank-increment route. It does not by itself prove the finite-order PF staircase, the global PF crossing location, an effective cutoff for the original PF thresholds, or Problem 7.13. The PF24 exact-certificate investigation remains separate.
