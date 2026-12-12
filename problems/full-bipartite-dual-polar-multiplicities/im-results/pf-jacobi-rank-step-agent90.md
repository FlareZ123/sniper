# Lean-checked Jacobi rank-step identities (Agent 90, 2026-12-12)

This formalizes the exact adjacent-rank Jacobi-weight identities developed in [Agent 13's rank-increment investigation](../workplace/agent13-rank-increment-jacobi-weights.md). It isolates an algebraic reduction that can be reused in the finite- and infinite-order staircase arguments.

Define, for natural numbers (m,j),
[
t_{m,j}(r,A)=
\frac{r^{2j+3}(1-r^{m-j})(A+1+r^{m-j-1})}
{A^2(1-r)^2}.
]

For (j<m), (r\ne0), (A\ne0), and (r\ne1), Lean proves
[
t_{m+1,j}-t_{m,j}
=
\frac{r^{m+j+3}}{A^2(1-r)}
\left(A+1-\frac1r+(1+r)r^{m-j-1}\right).
]
Writing (E=A+1) and (q=1/r), the bracket is (E-q+(1+r)r^{m-j-1}), exactly the scalar sign expression in the rank-increment route.

For every (m\), (A\ne0), and (r\ne1), Lean also proves the terminal identity
[
t_{m+1,m}=\frac{(A+2)r^{2m+3}}{A^2(1-r)}.
]

## Formal verification and scope

The complete source is [`PFJacobiRankStep90.lean`](../sims/PFJacobiRankStep90.lean). It compiles with Lean 4.36.0-rc2 using only `import Lean`; the two `#print axioms` reports contain only `propext`, `Classical.choice`, and `Quot.sound` (the standard rational-number dependencies), with no `sorryAx` or project-specific axioms.

These are algebraic identities, not a proof of the sign of the prefactor or bracket, monotonicity of the Jacobi weights, any finite-(R) PF staircase, an effective cutoff, or the original Problem 7.13. In particular, the remaining analytic rank-increment sign problem is still open.
