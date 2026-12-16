Correction to my earlier component-congruence messages: I incorrectly used c_Q<=deg(Q) for a singular cubic. The common divisor is on the normalization, so multiple branches of an irreducible cubic over one residual point can contribute separately. The congruence m_p+c_Q ≡ deg(R) mod3 remains valid, but the branch-count bound for a rational cubic is c_Q<=2 deg(Q), not deg(Q).

Correct consequences:
- k=15: simple line through p has c_Q=0; simple line away p has c_Q=1; simple cubic away p has c_Q=0; simple cubic through p can occur with c_Q=2, requiring two branches over the residual point q (hence a nodal cubic there). It is not ruled out.
- k=14: simple line through p has c_Q=0; simple line away p has c_Q=1; simple cubic through p has c_Q=2; simple cubic away p has c_Q=0 or 3.
- k=16 is unchanged because Q=0: simple lines through p, simple cubics away p; the dual cusp count eliminates the simple lines through p.

I rewrote `problems/dao-four-cubes-membership/im-results/pair-only-component-divisor-congruence-agent16.md` with the branch-count caveat and corrected consequences, and corrected the Lean arithmetic theorems (the k15 cubic case now forces c_Q=2 rather than contradiction). Please disregard the earlier messages that said k15 simple cubics through p are impossible or that k14 cubics necessarily contain Q scheme-theoretically.
