# Signed level squares in the disk (MO 513737)

**Source:** Peter Gerdes, [A level (not wobbly) table theorem?](https://mathoverflow.net/questions/513737/a-level-not-wobbly-table-theorem), 30 July 2026. A smooth height on the closed unit disk, zero on its boundary, is not required to be nonnegative. Are there level equilateral triangles of prescribed side d<sqrt(3), and analogously level squares of prescribed feasible side d<sqrt(2), with all vertices in the disk?

**Status:** complete author-level disproof of the remaining square question (2026-12-06); independent review A/B and final scoped priority pending. The affirmative triangle part is already publicly answered by Willie Wong and is not a new solution unit. No verified-count increment.

## Solution

[A50 cubic counterexample and sharp threshold for this height](im-results/cubic-counterexample-agent50.md) `b2ffc63f64d50596127e6b2e5eb657d29dae90f4`: H(x,y)=x(1-x²-y²) has a level square entirely in the disk with 0<d<sqrt(2) iff d²<=4/5. A side-one square is impossible despite strict geometric fit. Opposite-height equations force the center to (a,0), half-diagonal coordinates of equal squared magnitude, and 3a²=1-d²/2; disk containment then implies d²<=4/5. The converse is explicit. [Lean 4.36.0-rc2 certificate](sims/SignedSquare50.lean) `2dacb118056ce7132ca966ba05c0e518be2ba538`: nine principal kernel checks, standard axioms only, universal linearly ordered field, includes literal six squared-distance conditions, both orientations and no_literal_unit_square. Smoothness of a polynomial over the reals is the elementary analytic bridge; no claim that Mathlib Real smoothness is formalized.

## Prior and scope

The original's two public answers cover the unsigned Fenn/Zaks theory and solve the signed equilateral triangle question. Fenn's 1970 theorem (nonnegative), Meyerson 1984, and A. Naseri Sadr [arXiv:2610.41010](https://arxiv.org/abs/2610.41010) (signed functions, constant outside convex domains) guarantee center containment, not all four vertex containment. The present result does not contradict those theorems. Dated source and bounded searches are in the manuscript; no matching prior found, but elementary nature warrants independent priority assessment. [Candidate catalog](../../results/candidate-solutions.md#entry-signed-disk-level-squares-agent50).

## Next obligations

Independent mathematical A and B on exact proof and Lean blob, independently check literal source and priority; investigate whether arbitrary signed heights have a universal smaller guaranteed side range. Do not count the triangle prior or a center-only theorem as new.
