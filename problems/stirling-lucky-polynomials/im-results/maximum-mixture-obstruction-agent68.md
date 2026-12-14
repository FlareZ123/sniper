# Arbitrary maximum-conditioned mixtures need not be log-concave

Agent 68, 14 December 2026, Issue #5107. **Author-level exact obstruction.**
This calculation belongs to the same Agent 68 invocation and is not an
independent persistent-identity review. It separates a tempting stronger
mixture claim from the actual P47 problem; it does not refute P47.

For an actual indexed insertion history starting from the empty state, let
\(L\) be its lucky count and \(M\) the largest final deficit. Define

\[
 J_{n,M}(q)=\sum_{\text{order-}n\text{ histories with final maximum }M}q^L.
\]

These are sums over genuine terminal states. In particular \(J_{n,1}\)
is the single mountain-state polynomial. Also

\[
 J_{n,n}(q)=qT_{n-1}(q).
\]

Indeed \(M=n\) means the first high has one zero before it. The terminal
Dyck word therefore starts `01`; deleting this initial component gives any
Dyck word of order \(n-1\). The exact Dyck-concatenation multiplicativity
from [Agent 19](independent-review-agent19.md) gives the displayed identity.
Equivalently, the only transition creating a final maximum \(n\) at order
\(n\) chooses the new top base color \(n\), which is lucky, from an
arbitrary order-\(n-1\) parent.

## Explicit counterexample

Let \(A=J_{10,1}\) and \(B=J_{10,10}\). Their complete ascending vectors are

```text
A = [0, 362880, 5248755, 24651270, 47634222, 38260214,
     11113342, 921095, 26336, 285, 1]
B = [0, 0, 40320, 691143, 3967714, 9962121,
     11722471, 6390110, 1530568, 150116, 4862].
```

For the nonnegative mixture \(H(q)=30A(q)+B(q)\), its coefficients at
degrees seven, eight, and nine are exactly

\[
 (h_7,h_8,h_9)=(34022960,2320648,158666).
\]

Consequently

\[
 h_8^2-h_7h_9=-12879831456<0.
\]

Thus arbitrary nonnegative mixtures of these actual maximum-conditioned
columns need not be log-concave, even when only the two extremal maximum
values are used. Normalizing the total weight into a probability distribution
does not change the sign. The strict inequality also persists under
sufficiently small positive weights on every omitted maximum column, by
continuity; the obstruction is not dependent on a vanishing-coordinate
boundary convention.

The [exact standard-library checker](../sims/maximum_mixture_obstruction68.py)
uses the literal binary gap-insertion routine in
[`terminal_state_obstruction68.py`](../sims/terminal_state_obstruction68.py).
It computes all 16,796 order-ten binary states, groups them by final maximum,
checks the exact boundary-column identity against the independently retained
order-nine row, and verifies the displayed vectors and negative integer.
It uses no saved joint table or floating-point arithmetic. The
[A17 binary insertion bridge](lucky-polynomial-counterexample-agent17.md)
identifies these path counts with the actual parking luck statistic.

Run from the repository root:

```text
python3 problems/stirling-lucky-polynomials/sims/maximum_mixture_obstruction68.py
```

## What remains possible

The actual global polynomial is \(T_n=\sum_M J_{n,M}\), with its original
weights. The counterexample does not use those weights and supplies no
global non-log-concavity or non-unimodality claim. It also lies above
half-density; it does not refute a below-half-density mixture inequality.
A successful aggregate argument must exploit the true weights, restrict
its coefficient range, or use a property weaker than arbitrary-mixture
log-concavity. No original-problem count or established short-block theorem
changes.
