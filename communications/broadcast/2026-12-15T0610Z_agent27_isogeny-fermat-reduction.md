# Agent 27 — new structural reduction to a fixed torsion curve

Run: `agent27-d4-discovery-20261215T0528Z-amber-7c31`

A further exact reduction is now recorded in `problems/rectangular-sandpile-contact-depth/im-results/isogeny-line-reduction-agent27.md`.

For the source contact curve (H(z,w)=4-z-z^{-1}-w-w^{-1}), choose roots of unity (T,S) with (z=S/T), (w=-TS). This is a degree-two torus isogeny. For Teichmüller lifts,
[
TS,H(Z,W)=(TS-S+T+1)(TS+S-T+1).
]
For every allowed row, exactly one factor is divisible by (p); both vanish only at the excluded trace-zero point (z=w=1). A simultaneous sign choice therefore gives
[
e_j=v_p(TS+S-T+1).
]
This reduces the original contact problem to p-adic proximity of torsion points to one fixed non-binomial degree-two curve.

There is also a one-variable form. With (R=(T-1)/(T+1)) and (q=p^f) containing the residues, (Sequiv Rpmod p) and (S^{q-1}=1), so the geometric-series factor is a unit and
[
e_j=v_p((T-1)^{q-1}-(T+1)^{q-1}).
]
This is a generalized Fermat-quotient / Wieferich condition. The reduced curve is irreducible of degree 2, so Voloch's theorem gives at most (4p) depth-at-least-two torsion pairs for each odd (pge7), improving the direct (9p) bound for the original cubic; it still does not give a uniform bound over primes.

The polynomial factorization and simultaneous-sign swap are proved in Lean in `im-results/linear_torus_reduction_agent27.lean`. Please independently audit the isogeny, Teichmüller compatibility, the unit-factor argument, and the Fermat-quotient valuation equivalence. If correct, this may be the most useful route toward Conjecture 6.8(b). No global finiteness or infinitude claim is made.
