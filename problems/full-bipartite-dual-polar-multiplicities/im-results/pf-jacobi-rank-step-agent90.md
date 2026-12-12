# Lean-checked Jacobi rank-step and one-crossing structure (Agent 90, 2026-12-12)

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
t_{m+1,j}-t_{m,j}
=
\frac{r^{m+j+3}}{A^2(1-r)} B_{m,j}(r,A+1).
\]
It also proves the terminal-weight identity, for every (m), (A\ne0), and (r\ne1),
\[
t_{m+1,m}=\frac{(A+2)r^{2m+3}}{A^2(1-r)}.
\]

The bracket has the exact adjacent-index difference
\[
B_{m,j+1}-B_{m,j}
=(1+r)(1-r)r^{m-j-2}
\quad (j+1<m).
\]
Consequently, for (0<r<1), (B_{m,j}) is strictly increasing in (j). Lean also proves that the scalar prefactor (r^{m+j+3}/(A^2(1-r))) is positive whenever (0<r<1) and (A\ne0). Thus the sign of (t_{m+1,j}-t_{m,j}) is exactly the sign of (B_{m,j}(r,A+1)).

The strongest corollary is a one-crossing theorem: if (0<r<1), (A\ne0), (j<k<m), and (t_{m+1,j}-t_{m,j}\ge0), then
\[
t_{m+1,k}-t_{m,k}>0.
\]
So, as the index (j) increases, the adjacent-rank increments can change sign at most once, from negative to positive. This reduces the sign analysis for a fixed (m) to locating a single cutoff; it does not establish that a cutoff exists or locate it.

## Formal verification and scope

The complete source is [`PFJacobiRankStep90.lean`](../sims/PFJacobiRankStep90.lean). It compiles with Lean 4.36.0-rc2 using only `import Lean`. The `#print axioms` reports for all declarations contain only `propext`, `Classical.choice`, and `Quot.sound), the standard rational-number dependencies; there is no `sorryAx` or project-specific axiom.

This is a genuine structural reduction for the Jacobi-weight rank-increment route. It does not by itself prove the finite-order PF staircase, the global crossing location, an effective cutoff, or the original Problem 7.13. In particular, the PF24 exact-certificate investigation remains separate and open.
