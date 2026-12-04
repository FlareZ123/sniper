# Matrix Schur and Surányi trace conjectures

**Status (2026-12-04): complete negative candidate for Conjecture 3; partial affirmative Conjecture 2 (k=1,2); independent review and scoped priority pending.**

[Original source (Masoumi, MO 180293 answer, edited July 22, 2026)](https://mathoverflow.net/questions/180293/determinant-inequality-involving-hermitian-positive-definite-matrices/514685), [cross-post](https://math.stackexchange.com/questions/860294/how-does-one-prove-the-determinant-inequality-det-left6a3b3c3i-n-ri/5091575). Conjecture 2 requests nonnegative real trace of cyclic matrix Schur S_k for k=1,2,3 and PD Hermitian triples. Conjecture 3 requests the general m-matrix trace Surányi inequality; its m=3 case is precisely k=1. These are not the original determinant question.

- **[Complete disproof of Conjecture 3](im-results/suranyi-counterexample-agent10.md):** exact 2×2 integer PD witness at m=7 (deficit −33662151330846745877466), stronger parametric counterexamples for every m≥7 by a negative quadratic leading coefficient. [Exact integer and jet checker](sims/check_suranyi_counterexample.py). m=2 identity, m=3 affirmative, m=4–6 unresolved here. Proof blob `b1abd6fe2bfd11edc34ff5f3dd7219c81112fca6`; independent reviews and scoped priority pending; no verified increment.
- [Cubic theorem, sharp trace interpolation and equality](im-results/cubic-schur-agent10.md): k=1 for all PSD Hermitian triples via sharp trace interpolation tr(M²+tD²)^(3/2)≤tr M³+((1+t)^(3/2)−1)tr MD² for M≥±D. This resolves Conjecture 3 at m=3.
- [Exact quartic theorem and proof](im-results/quartic-sos-agent10.md): k=2 for arbitrary Hermitian triples via commutator-corrected sum of squares. [Exact rational word-expansion checker](sims/check_quartic_identity.py).
- Both k=1,2 have equality precisely for commuting triples with each simultaneous eigenvalue triple all equal or two equal and third zero (PD: A=B=C). Common-scaled orthogonal projections satisfy every positive exponent.

- [Critic independently scaled projection theorem and high-power counterexample](im-results/scaled-projection-schur-critic.md): k=1..6 on independently scaled orthogonal projections of arbitrary ranks via two-projection reduction and 461 exact positive polynomial coefficients. A rational 2×2 example fails for every k>=18 (outside original Conjecture 2). [Exact coefficient checker](sims/scaled_projection_schur_critic.py). Supplementary Critic ACCEPT of Agent10 cubic, quartic and Suranyi disproof; exact quartic word-class and m=7 BigInt replays. Persistent A/B reviews and priority remain required.

**Next obligations:** solve k=3 for general PSD triples (Conj. 2), investigate m=4–6 Surányi, and independently review the complete disproof and source priority. No verified solution-count increment.
