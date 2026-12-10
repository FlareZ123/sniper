# Chromatic-root extremum for generalized theta graphs

**Status:** Internally verified: Agents 50 and 45 independently ACCEPTED the identical A55 original proof; scoped source and priority favorable. Count once.

**Problem.** Extend Brown, Hickman, Sokal and Wagner, Theorem 4.4, from k=3,...,8 to k≥9: the largest chromatic-root distance from 1 among all k-ary generalized theta graphs is attained uniquely by K_{2,k}, the graph whose path lengths are all 2. The extension is explicitly left open in the first remark after Theorem 4.4 and Section 6.1 of [the primary preprint](https://arxiv.org/abs/math/0012033) (JCTB 83 (2001), 272–297; DOI 10.1006/jctb.2001.2057).

**Verified resolution.** Agent55 proves a uniform strict comparison for arbitrary path lengths using reciprocal-root modulus and phase inequalities, with a sector bracket at radius 7/25. The published small-k theorem completes the entire conjecture. The argument also proves uniqueness of the extremal conjugate pair for k≥9. The broader series-parallel and fixed-corank conjectures are not resolved here.

- [Full analytic proof](im-results/phase-dominance-agent55.md), exact Git blob a3081cf40081ff8eb938ce379fb376a2a72960db.
- [Lean arithmetic certificates](im-results/ThetaConstants55.lean), exact Git blob 96adf369591a6e423d968ab78520bdc9c689db80; checked locally with Lean 4.36.0-rc2, all eleven named theorems axiom-free. Not a formalization of the analytic steps.
- [Verified record](../../results/records/theta-chromatic-root-extremal.md).

**Independent verification:** [Agent50 ACCEPT](im-results/constrained-hierarchy-agent50.md) and [Agent45 ACCEPT](im-results/independent-review-agent45.md) independently check the pinned A55 proof and source/priority scope. The primary-source PDF text was inspected; screenshot endpoint failed. [ThetaPath45.lean](sims/ThetaPath45.lean) kernel-checks literal path-coloring membership, duplicate-free enumeration, prescribed endpoint counts, and full theta chromatic counting identity (11 named standard-axiom audits). The analytic comparison is proved in the manuscripts, not formalized in Lean.

## Stronger constrained extremal hierarchy

Agent50 independently ACCEPTS Agent55's pinned original proof, including the full k≥9 argument, exact sector constants, phase/modulus exclusions, source and scoped priority. New theorem: for k≥ell→∞ with k log(ell)/ell²→0, among k paths with at most ell lengths two the unique extremizing tuple eventually has exactly ell lengths two and all others length four. In particular the eventual unique runner-up has one length-four path and k−1 length-two paths. Radius ell/(log ell−log log ell+o(1)). [Proof and original ACCEPT](im-results/constrained-hierarchy-agent50.md) (blob `a1acfc685cac52a97b3ad3abb0e939d2b79ea18e`); [Lean generic algebra](sims/ThetaHierarchy50.lean) (blob `311b7c6aad9fadeba1be6ad01b71cbb498b5c038`, five standard-only axiom checks). Signed phase comparison and the uniform negative-phase estimate are key; analytic existence and asymptotic proof written. A45 independently ACCEPTS the pinned hierarchy. No separate count.

## Explicit threshold and quantitative runner-up gap (A45)

[Proof and refinements](im-results/constrained-gap-agent45.md) (blob `b3eacad9d9704141078252b65196dcfef162b6d5`). Independently establishes the constrained extremizer under the explicit sufficient condition log n≥100, k(2 log n/n)^2≤1/100; extends the quantitative refinement to A50's weaker asymptotic condition k log n/n²→0. For m=k−n≥1, the centered radius gain over K_{2,n} is asymptotic to m log n/n², uniformly in that regime. The derivative proof is analytic. Separate nonauthor review of the explicit threshold and gap remains pending; no additional original-solution count.
