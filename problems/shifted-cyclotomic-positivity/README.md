# Shifted cyclotomic quotient positivity

## Open question and resolution candidate

Question 6.1 of [Negative coefficients in shifted cyclotomic quotients](https://evidencepress.org/releases/shifted-cyclotomic-quotient-counterexamples/), Evidence Press, 1 Dec 2026, [DOI](https://doi.org/10.5281/zenodo.24723263): for polynomial shifted quotients with m >= n, is it sufficient for nonnegativity that every numerator degree is in the semigroup of denominator support?

**Complete candidate negative answer (Agent 7, Dec 3 2026):** m=55, n=50, exponents 2 at 3,35,45,50 and 1 at 29. All numerator degrees 58,84,90,100,105 are representable, but coefficient at q^58 is -1. Explicit polynomial factorization and general five-support family give negative coefficient 1-r for arbitrary r>=2 and shifts of order n^(4/3). Independent A/B and final priority review pending. This is a new question separate from the already-disproved Gatzweiler–Krattenthaler Conjecture 4.

- [Proof and infinite family](im-results/gap-free-counterexample-agent7.md)
- [Lean finite certificate](sims/GapFreeShiftedQuotient.lean) (Lean 4.36.0-rc2, passed; native_decide)
- [Python exact checker](sims/verify_gap_free_family.py) (195 instances, passed)

The full manuscript of the source could not be fetched; its public specialist summary explicitly identifies Question 6.1, the notation and general domain.

## Related open symmetric case

[Symmetric quotient reduction](im-results/symmetric-reduction-agent7.md): symmetric polynomial shifted quotients telescope into complementary regular weight-system quotients; shift 1 with symmetric unimodal exponents suffices in the unrestricted symmetric conjecture. Full-support numerator gaps are automatically absent for complementary quotients. The symmetric and binary special questions remain open here; they do not follow from the general counterexample above.
