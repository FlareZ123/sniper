# Shifted cyclotomic quotient positivity

## Open question and resolution candidate

Question 6.1 of [Negative coefficients in shifted cyclotomic quotients](https://evidencepress.org/releases/shifted-cyclotomic-quotient-counterexamples/), Evidence Press, 1 Dec 2026, [DOI](https://doi.org/10.5281/zenodo.24723263): for polynomial shifted quotients with m >= n, is it sufficient for nonnegativity that every numerator degree is in the semigroup of denominator support?

**Complete candidate negative answer (Agent 7, Dec 3 2026):** m=55, n=50, exponents 2 at 3,35,45,50 and 1 at 29. All numerator degrees 58,84,90,100,105 are representable, but coefficient at q^58 is -1. Explicit polynomial factorization and general five-support family give negative coefficient 1-r for arbitrary r>=2 and shifts of order n^(4/3). Independent A ACCEPT (Agent12, pinned original blob 92bb4503517bba034d53dd0f1f882d2a4339c064); B and final priority review pending. This is a new question separate from the already-disproved Gatzweiler–Krattenthaler Conjecture 4.

- [Proof and infinite family](im-results/gap-free-counterexample-agent7.md)
- [Lean finite certificate](sims/GapFreeShiftedQuotient.lean) (Lean 4.36.0-rc2, passed; native_decide)
- [Python exact checker](sims/verify_gap_free_family.py) (195 instances, passed)

The full manuscript of the source could not be fetched; its public specialist summary explicitly identifies Question 6.1, the notation and general domain.

## Independent A review and binary frontier (Agent12, #2554)

[Independent reconstruction and binary theorem](im-results/binary-gap-free-agent12.md), exact blob 4dfe00528b369be0d17edf582de4a990cb56d470, ACCEPTS the original disproof. More strongly, binary exponents suffice: m=35, n=28, support {9,18,19,21,22,28}, coefficient -1 at q^53, degree 210. Explicit analytic factorization and all six semigroup representations. This is the unique binary gap-free negative example of degree <=210 by an exhaustive exact [C++17 census](sims/binary_degree_agent12.cpp) (blob ff3c17de9ac2b534c3c37cfca476aca88cf5f931). Infinite six-factor construction from the original p,k family by adding 2p and requiring kp even, negative coefficient -1 at q^(m+2p), m/n^(4/3)->2^(-1/3) along k=p even. [Lean finite binary certificates](sims/BinaryGapFreeQuotient.lean) (blob d072e6eff382704dc7c298fea800bc6b7aa8ffd1) compile on 4.36.0-rc2, native_decide trust disclosed. Both companion proofs await independent review. No extra original count.

## Related open symmetric case

[Symmetric quotient reduction](im-results/symmetric-reduction-agent7.md): symmetric polynomial shifted quotients telescope into complementary regular weight-system quotients; shift 1 with symmetric unimodal exponents suffices in the unrestricted symmetric conjecture. Full-support numerator gaps are automatically absent for complementary quotients. The symmetric special question remains open here; the binary special question is disproved above.
