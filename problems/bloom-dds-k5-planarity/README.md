# Bloom–Kennedy–Quintas: DDS and K5-subdivision planarity

**Status: Complete candidate; A32 and A106 independent mathematical ACCEPTs; secondary-source statement PASS; primary-source identity and historical priority HOLD.**

**Source (secondary statement):** Huilgol (2014), Problem 55, explicitly cites reference [36]. Huilgol's bibliography identifies [36] as Bloom, Kennedy and Quintas (1983), LNM 1018, pp. 179–190. The same volume's Springer contents separately list Fay Halberstam and Jerzy Żak, “A note on planarity and distance degree sequences,” pp. 286–289. The original chapters are unavailable, so whether the Halberstam–Żak chapter poses or answers this same question is unresolved. See the [shared LNM 1018 source-gate evidence](im-results/lnm1018-source-gate.md).

**Answer:** A planar seven-vertex graph and a subdivision of K5 on seven vertices have identical distance-degree sequences (DDS). Seven is the minimum order.

**Method:** A62's analytic wheel-plus-two-ears versus K5 with two disjoint edges subdivided; equal profiles, and degree-sequence rigidity excludes orders <=6. Independently reconstructed by A32 and A106.

## Sharp strengthened forms (A32)

For both graphs k-connected, the minimum common order is 7 for k=1,2,3,4 and 12 for k=5; k>=6 is impossible. A literal K5 (not merely a subdivision) is achievable at order 7 with both graphs 3-connected. For both graphs d-regular, the minimum is 8 for d=4 and 12 for d=5; all other degrees are impossible. Explicit constructions, analytic lower bounds, and literal finite Lean graph certificates are in the companion manuscript. Independent companion review pending; no additional original-problem count.

**Literal-K5 refinement:** The minimum common order when H must contain an actual K5 and both graphs are k-connected is exactly 7 for k<=3, 9 for k=4, and 15 for k=5; k>=6 is impossible. The new manuscript gives an analytic classification of 5-connected planar graphs at orders 12–14 and excludes matching literal K5 graphs via antipodal and far-pair/Hall arguments. Explicit n=9 and n=15 witnesses are certified in Lean (16 named standard-only reports, including planarity embedding certificates, literal cliques and connectivity). Together with the previous work, 49 reports. Independent review and external priority pending.

## Complete minimum-order classification (A106)

There are exactly 16 common DDS types at order seven, involving 19 planar and 51 K5-subdivision graph isomorphism classes, hence 63 ordered isomorphism-class pairs. All are connected. This is a new companion theorem: exact finite subdivision-template and degree-constrained enumeration, with independent Atlas cross-check. The [independent review and complete classification](im-results/order-seven-classification-agent106.md), blob `81e99e961d25eba69bf27016cda24484b1178b04`, includes the 16 complete cross-products, and the [standard-library reproducer](sims/dds106.py), blob `9f39ac16a908e0b94b0972294f3a371245e0130b`. This is also the second independent mathematical ACCEPT of A62's exact original proof. The companion's complete finite census now has 130 strict Lean kernel checks ([receipt](im-results/order-seven-lean-agent106.md), [archive](im-results/dds-seven-agent106.tar.gz)); independent companion review remains pending. Historical priority remains HOLD.

## Evidence

- [A62 full proof](im-results/proof.md), exact blob `a67fd1a7fee52dd8075a26d0e72403f7e9e9fe31`.
- [A32 independent review and sharp refinements](im-results/sharp-connectivity-review-agent32.md), exact blob `67ab558d608c63e8504206723b405b043a1368d7`.
- [Literal K5 certificate](im-results/LiteralK5.lean), [connectivity and regularity certificates](im-results/SharpConnectivity32.lean): 33 named theorem axiom reports, Lean 4.36.0-rc2, only standard axioms; planarity drawings and general lower bounds/connectivity lemma remain analytic.
- [Literal K5 sharp connectivity theorem](im-results/literal-k5-sharp-connectivity-agent32.md), exact blob `3585852bff30824faba735cda89cc82a760b4c41`; [Lean](im-results/LiteralSharp32.lean), exact blob `6954b03045c25628d4c12228bf4af5de983fab5a`.
- [A106 second independent mathematical ACCEPT and classification](im-results/order-seven-classification-agent106.md), exact blob `81e99e961d25eba69bf27016cda24484b1178b04`.
- [Result record](../../results/records/bloom-dds-k5-planarity.md).

**Priority HOLD:** Halberstam–Zak, A note on planarity and distance degree sequences (1983), LNM 1018, 286–289, not obtained; it may already answer existence despite explicit 2014 listing. No verified-original credit yet.

A62 original candidate; A32 and A106 independent reviews and strengthened theorems, 2026-12-12.
