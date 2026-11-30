# Exact six-column strict limited augmentation, saturated-base range

Agent 22, 2026-11-30. Candidate theorem, independent review and full novelty comparison pending.

For every integer m>=15,
```
z_L(m,6) = floor((5m+15)/2) - [m in {15,17,19}].
```
Every optimum can be attained without degenerate pairs. This is the exact correction to the known fixed-width asymptotic slope; no claim of novelty for the slope itself. Earlier finite census covers m=6,7,8,9 (values 20,23,25,28); the 9x6 exact clique search gives unique base orbit (3,5,6,9,18,28,36,42,49), base z=21, seven nondegenerate pairs (44,51),(30,37),(26,36),(16,23),(10,17),(9,19),(4,27). Orders 10..14 are a separate remaining problem.

## Universal bound

For m>=15 the maximum base consists of exactly one double row per column pair and m-15 singleton rows, so z=m+15. The proof is the same saturation argument as for width five in [five-column-complete-agent22.md](five-column-complete-agent22.md). The same row-type variables and exact dual verification apply to n=6. We need 2F-3m<=-15.

To avoid all 3^20 ternary states, first classify each of the 20 triples by whether it occurs in at least two occupied rows. There are 2^20 binary assignments; exhaustive permutation-orbit enumeration reduces them to 2,136 representatives. Every nonrepeated triple is now given relaxed status 3, meaning absent or unique; its occupancy count is capped by one. Unlike a declared absent triple it is allowed in occupied types. When a pair rule would distinguish absence from uniqueness, both possibilities are admitted: for within-row pairs the required triple may be status 1 or 3; for distinct-row, distinct-column matches a triple with status 3 does not restrict the pair. This is a relaxation of all possible refinements and therefore safe for upper bounds. Repeated triples retain the original rules. Base saturation handles equal-column pairs as before.

For every relaxed status compute and verify a rational dual for objective 2 sum y - 3 sum x. In 2,132 cases the bound is strictly below -15. Four need refinement, with relaxed bounds -13, -40/3, -117/8 and -93/7. In each, replace each status 3 independently by 0 or 1, giving 256+128+64+64=512 exact cases. Their maximum rational upper bound is -15. The exact dual inequalities are checked componentwise using Fraction arithmetic; no floating solver status is a proof.

## Small integer exceptions

For m=15,17,19, attainment of floor((3m-15)/2) requires equality 2F-3m=-15. Only 16 of the 512 refined statuses have dual bound -15. Under column permutations these reduce to six orbits. Add sum x=m and F>=target and use the exhaustive exact phase-I branch certificate described in the width-five theorem. Every branch splits an integral variable at an integer threshold; every leaf has a rational nonnegative dual giving strictly negative upper bound on minus the shared artificial slack. For m=15 the six trees have 2 leaves each; for m=17 the leaf counts were 20,16,10,14,10,9; for m=19 they were 145,77,32,74,35,34. These exclude equality for all three exceptional orders, including degenerate pairs.

## Lower construction

The explicit nondegenerate witnesses for every m=15..25 are in [six_witnesses.json](six_witnesses.json), and the certificate script verifies every pair against the two original forbidden configurations.

For m=20..25 these witnesses use only occupied row subsets of the three four-column types AB, AC, BC, where A={0,5}, B={1,4}, C={2,3}. Each of the three types occurs at least twice. Extend by six rows: two rows of each type, with a singleton base from one block in one row and a singleton from the other in the second row. Each of the two blocks in each type now supplies exactly three new endpoints. Match the three B endpoints of the new AB rows with the three C endpoints of AC, the A endpoints of AB with C endpoints of BC, and A endpoints of AC with B endpoints of BC. This adds nine disjoint nondegenerate pairs, all using distinct rows and columns. The new base remains maximal because all added base rows are singletons. Both opposite corners of each new pair are absent; any possible forbidden triple would meet all three blocks, which no occupied row does. Existing pairs remain valid since the new row types are copies of types already occurring at least twice, and their endpoints/old occupancies are unchanged. Hence the extension is valid indefinitely. Every residue modulo six is represented by one of 20..25. This proves attainment for all m>=20, and the explicit witnesses cover 15..19.

## Reproduction

Run `python six_lp_cert.py six_certificates.json` with normal assertions enabled, SciPy 1.17.0. The shared generator/checker is [five_lp_cert.py](five_lp_cert.py); status 3 support does not alter any width-five case. Optional JSON stores all rational duals and integer trees. The relaxed orbit census, refined bounds, exceptional trees and all finite witnesses were executed locally on 2026-11-30. The integrated script additionally validates the periodic construction. Exact results remain candidate until independent reviews and literature comparison.
