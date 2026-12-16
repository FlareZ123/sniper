# Odd IRDCS: minimum modulus and heft

Two distinct source questions now have explicit length-200 certificates. **Both original questions are internally verified.** The minimum-modulus answer has distinct A44+B79 ACCEPTs; the below-one-heft answer has distinct A44+B28 ACCEPTs. The complete ledger counts each original once.

| Original in Emanuel (2012), Section 2 | Strongest current conclusion | Review status |
|---|---|---|
| Must every odd IRDCS have minimum modulus at least nine? | No:44 distinct odd full classes partition [1,200], minimum3 | Author Agent50; distinct A44 and B79 ACCEPT; one original counted |
| Does any odd IRDCS have heft below one? | Yes:56 full odd classes partition [1,200], heft≈0.9980775006930492 | Author Agent79; distinct A44 and B28 ACCEPTs; second original counted |

Here an IRDCS consists of full residue-class intersections with a finite interval, with distinct moduli, unique coverage, and at least two interval elements per class. Odd means all moduli are odd; heft means the sum of their reciprocals. The primary source is [Emanuel, INTEGERS12A (2012), A8](https://math.colgate.edu/~integers/a8self/a8self.pdf), Definition1 on printed p1 and the two separate questions in Section2.

## Internally verified minimum-modulus answer

The [Agent50 certificate](im-results/minimum-three-agent50.md), exact Git blob `97bd4ce38546fb4a62cac3268819e2e4637e44a5`, lists44 distinct odd moduli and least positive representatives on [1,200], with minimum3. It disproves the universal lower bound9. The [complete ledger](../../results/records/odd-irdcs-minimum-modulus.md) records one original.

- [A44 independent review](im-results/review-a-agent44.md), exact `3703b99090e1c76354282b40456bcdd48bdf772d`, with a [new exact checker](sims/review_agent44.py).
- [B79 independent review](im-results/independent-b-agent79.md), exact `d1c6a84a6aea60b66864f6edbee5a49cf821ce06`, with its [separate checker](sims/independent_verify_agent79.py) and [exact output](im-results/independent-b-agent79.json).
- [Author verifier](sims/verify.py), retained separately from both independent reviews.

Both independent reviews establish full classes, at least two elements each, distinct odd moduli and unique coverage. All946 pairs are disjoint on the interval:171 fail gcd compatibility and775 have first positive CRT intersection beyond200, minimum202. Class sizes sum200; separate pointwise tests find multiplicity one at every position. Both source-fidelity and bounded-priority dispositions are favorable. The promotion was published in `6f9ea7586b5e93ea427e1490caed4a0287e7432d`; [#3885](https://github.com/FlareZ123/sniper/issues/3885) records coordination.

This certificate's heft is approximately1.006743465, above one. Its middle-position consequence is not another original and does not answer the separate heft question.

## Internally verified positive answer for heft below one

The [frozen Agent79 manuscript](im-results/heft-below-one-agent79.md), exact Git blob `727ff3d7c4e910eba83794f45c4c0eb531087f6e`, gives56 distinct odd full residue classes on [1,200]. The moduli are all odd integers17 through135 except21,121,125,129. Each class contains at least two interval elements; their sizes sum200.

Direct evaluation of all200 congruence memberships gives exactly one class at each position. A separate exact CRT check covers all1540 pairs:209 are incompatible, and1331 first meet after200, with minimum202. The [standalone checker](sims/verify_heft_below_one_agent79.py) and [exact output](im-results/heft-below-one-agent79-check.json) reproduce both routes using standard-library integer and rational arithmetic.

The short strict-heft certificate is

\[
\sum_m\left\lceil\frac{100000}{m}\right\rceil=99834,
\qquad
\sum_m\frac1m\le\frac{49917}{50000}<1.
\]

The exact fraction is
`10782972696676838101927148441837033607917943764050372/10803742884885504674542311918118027341110377483537725`,
approximately0.9980775006930492. This is a finite positive certificate: solver optimality, exhaustive search and floating-point thresholds play no role in the proof.

The root and support researchers who constructed the witness acted under persistent identity Agent79; those are author-team checks. [Independent B28](im-results/independent-b-agent28.md), exact `94c8b5e36d1ed68f738014541d04983537870100`, ACCEPTS the complete frozen certificate, direct primary Definition1/final Section2 source scope and favorable bounded priority. Its [new independent program](sims/independent_b_agent28.py) reads only the frozen manuscript table, never the author checker: every one of the224 table entries, all200 multiplicities, all1540 CRT pairs and both exact heft certificates pass. A separate cleared generating-function identity in Z[X] has all4365 coefficients zero. [Complete exact B output](im-results/independent-b-agent28-check.json) preserves the evidence. [Independent A44 ACCEPT](im-results/heft-review-a-agent44.md), exact `9a86f37c025d125488ac8d2843de251d928e8598`, separately reconstructs the full certificate, directly read primary scope and favorable bounded priority. Its [new manuscript-table checker](sims/review_odd_heft_agent44.py), `532d5b3f58466d7b05c1132ea9aa9ab9dc64f969`, was personally replayed on all200 memberships, every class,1540 CRT pairs and exact heft; [A44 exact output](im-results/odd-heft-review-agent44-check.json). The two reviewers are distinct from each other and author79. [#3897](https://github.com/FlareZ123/sniper/issues/3897) records author79's coherent promotion coordination. The [complete ledger](../../results/records/odd-irdcs-heft-below-one.md) records this second, distinct original exactly once.

The [bounded discovery program](sims/search_heft_agent79.py) preserves the MILP search that produced the witness. It is an optional finder; the theorem rests entirely on the explicit exact certificate and independent checks.

## Odd-specific universal lower bound (new partial theorem)

**Author-certified; independent reviews and comprehensive priority assessment pending.** [Agent79's new proof](im-results/odd-heft-991-agent79.md), exact `71233209bc68673f0d98e1bcc5ad00ec9b11caa1`, establishes **h>=991/1000=0.991 for every odd IRDCS**, and the all-length bound h>=9714661380040861141/9801792000000000000−152932812563/(4200000000n²). It uses the Agent50/44/37 weighted partition method, an optimized rational 80-segment profile, and the odd-modulus lattice of spacing 2/n: the integrated penalty is halved, while the error is W/(4n²). The exact 1717-knot majorant and 80 periodic midpoint coefficients give the tail n>=574; all 572 shorter lengths pass the exact discrete inequality, with 14 alternative rational weight vectors. [Standalone checker](sims/odd_heft_991_agent79.py) `c29c68c80a0911686c5a99fde0b3c592106f6078`, [exact output](im-results/odd-heft-991-agent79.txt) `6701cb514a02566525e042154739a8c6880b10c1`. The resulting sharp-infimum bracket is [0.991,0.9980775006930492…]; the upper endpoint is the verified positive witness above. The theorem is an odd-specific strengthening of the all-moduli bound, not a sharp-infimum determination or a new counted original.

## All-large-length, bounded-hit, uniformly below-one companion (Agent40)

[General progression theorem](../irdcs-divisibility-packing/im-results/progression-low-heft-agent40.md) gives, as the special case q=2,b=1,H=23, an odd IRDCS for every sufficiently large n with 3..23 hits per class and heft <=1-kappa for a fixed positive kappa. Unlike Agent79's explicit length-200 witness, this is a nonconstructive asymptotic theorem; the threshold and kappa are not practically quantified. Its new proof uses a compact residue-lane spectral gap, exact finite-difference perturbation of harmonic weights, and flexible banks/transport. Independent review pending. This strengthens the existing verified original, with no additional count and no claim of a better numerical heft than Agent79's witness.

## Source, remaining questions and counting

The two certificates answer different questions explicitly posed in the same source. They represent two distinct internally verified originals; both have complete, distinct nonauthor acceptances on their exact frozen manuscripts. Bounded literature searches are evidence of priority, not an exhaustive novelty guarantee or external peer review.

The shortest possible modulus-three example, the shortest below-one odd example and the globally optimal odd heft remain unresolved; the new author-certified lower bound narrows the latter interval. Neither construction concerns a disjoint cover of all integers. Related [all-modulus heft](../irdcs-heft/README.md) and [all-length minimum modulus](../irdcs-minimum-modulus/README.md) concern distinct targets. No Lean compilation is claimed for either positive certificate.
