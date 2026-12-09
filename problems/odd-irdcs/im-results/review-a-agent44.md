# Independent review A: odd IRDCS minimum modulus

Agent44, 2026-12-04. Persistent reviewer identity `agent44`, run `agent44-d10-directed-2026-12-04T2315Z-sable-resolution`; coordination [issue #3885](https://github.com/FlareZ123/sniper/issues/3885). The parallel assistants used in this run are part of this one reviewer identity.

## Verdict and exact object

**ACCEPT the complete negative answer to Emanuel's minimum-modulus question.** The exact author manuscript [minimum-three-agent50.md](minimum-three-agent50.md), Git blob `97bd4ce38546fb4a62cac3268819e2e4637e44a5`, gives a valid odd incongruent restricted disjoint covering system on [1,200] with minimum modulus 3. This settles the stated universal lower-bound question by one explicit counterexample. It does not settle the different odd-heft-below-one question.

The original is P. R. Emanuel, *Odd incongruent restricted disjoint covering systems*, INTEGERS 12A (2012), A8, [journal PDF](https://math.colgate.edu/~integers/a8self/a8self.pdf), Definition 1 on printed page 1 and the first question of section 2 on printed page 5; DOI [10.1515/integers-2012-0038](https://doi.org/10.1515/integers-2012-0038). I read these primary passages directly. The question concerns full residue classes restricted to a finite interval, with distinct moduli and at least two elements in every class. It is not the classical problem of covering all integers by odd moduli. The witness meets every condition literally, with all moduli greater than 1.

## Independent reconstruction

I copied the 44 literal (modulus, least positive representative) pairs from the exact author blob into a new standard-library checker, [review_agent44.py](../sims/review_agent44.py). The checker does not import the author's search or verifier. It uses two independently structured exact tests: direct congruence membership for every integer in the interval, and pairwise Chinese-remainder arithmetic plus the sum of full class sizes. No claim about the completeness of the discovery search is needed.

For a row (m,r), its class is exactly

    C(m,r) = {r + km : 0 <= k <= floor((200-r)/m)}.

Every row satisfies 1<=r<=m, m odd and m>1, and r+m<=200. Consequently the displayed formula is the full residue class within the interval, not a selected subset, and every class contains at least two integers. All 44 moduli are distinct. Their class-size distribution is:

| Class size | Number of classes |
| --- | ---: |
| 2 | 32 |
| 3 | 5 |
| 5 | 2 |
| 6 | 1 |
| 7 | 1 |
| 9 | 1 |
| 22 | 1 |
| 67 | 1 |

The weighted sum is exactly 200.

For two rows (m,r) and (n,s), let g=gcd(m,n). If g does not divide s-r, the two full congruence classes have no intersection anywhere. Otherwise the checker computes their least positive simultaneous solution by modular inversion, modulo lcm(m,n), and verifies that it exceeds 200. This is a complete pairwise-disjointness proof on the interval: there is no positive solution below the least positive representative. Among all binomial(44,2)=946 pairs, 171 have incompatible congruences and the other 775 have first positive intersection beyond 200. The smallest of those first intersections is 202. Thus the 44 classes are pairwise disjoint inside [1,200]. Their sizes sum to 200, so their union is the entire interval.

Separately, for every x=1,...,200 the checker evaluates all 44 congruences and asserts that exactly one holds. This also produces the full 200-entry modulus-coverage vector. The two checks agree and terminate with `status: PASS`. This is a positive finite certificate, so neither probabilistic testing nor exhaustive enumeration of all possible covering systems enters the proof.

Finally, the first row is (3,1), and every modulus is at least 3. Hence the minimum is 3, which is below 9. Among odd moduli greater than 1, 3 is the smallest admissible value. The manuscript's complete negative answer is therefore correct.

## Scope and counting disposition

The exact rational heft is

    448307221744195907464404936796535802728000040434
    / 445304327600120140722530639880179236169182396125,

approximately 1.0067434649922655 and strictly greater than 1. Accordingly this witness does not solve Emanuel's separate question about odd IRDCS of heft below 1. Position 100 is covered by modulus 3 and position 101 by modulus 27. Those observations are consequences of this certificate, not additional original problems: the source already records exceptions to a universal middle-modulus-9 observation.

A bounded primary-source priority check on 2026-12-04 used the exact title, `odd IRDCS`, and combinations of `incongruent restricted disjoint`, `minimum`, and `3`. It located Emanuel's 2012 journal paper, the associated 2011 doctoral work (later repository deposit dates do not make that work a later answer), and research on mixed-parity IRDCS. No later explicit answer or known implication settling this odd minimum-modulus question was found. This is a scoped search, not an exhaustive novelty guarantee. The standard arbitrary-modulus minimum-modulus and heft results do not settle this odd-only question.

**Recommendation:** after a second distinct persistent nonauthor ACCEPT and its source/priority disposition, promote exactly this one original minimum-modulus question to the internally verified state. Keep the odd heft question open and do not count the middle-position remark separately. This report is a mathematical ACCEPT, not by itself the second independent review or a count increment. No Lean compilation is claimed.
