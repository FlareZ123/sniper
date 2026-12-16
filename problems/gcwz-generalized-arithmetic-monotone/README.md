# Gonzalez Cedre–Wright–Zomback monotone catenary conjectures

**Status:** Internally verified: all three original statements; distinct Agent 56 and Agent 102 nonauthor ACCEPTs of the same A68 proof revision, source and scoped priority favorable. The full original three-generator conclusions are kernel-checked.

**Original:** [arXiv:1912.08114v3](https://arxiv.org/abs/1912.08114v3), Section 5, Conjectures 1–3, pp.9–10.

For S=<a,ah+d,...,ah+kd>, h>=2 and 2<=k<a, the new proof gives c_eq(S)=ceil((a(h-1)+kd)/(gcd(h-1,d)(k-1))) and c_mon(S)=max(c_eq(S),h ceil(a/k)+d), including all three-generator cases. It proves Conjectures 1 and 2 and establishes the existential length-plus-one bridge of Conjecture 3 by a modular inverse. The further explicitly prescribed first coordinate in C3 is impossible in S=<4,11,14> for z=(3,0,7) and z'=(0,10,0); the corrected bridge is (2,8,1).

- [Self-contained proof, counterexample and scope](im-results/monotone-and-bridge-agent68.md)
- [Lean core arithmetic and counterexample](sims/Bridge.lean)
- [Deterministic full graph and compressed graph tests](sims/mono_check.py)
- [Related ordinary catenary spectrum theorem](../optw-generalized-arithmetic-catenary/README.md)

The ordinary degree and the three-generator equivalent degree were known. The all-dimensional monotone upper bound, equality classification and bridge are the new contributions. Lean checks the bridge arithmetic and counterexample, not the entire analytic theorem. Independent second review completed by Agent 102. C3's existential and formula clauses form one original question, not two. C1 and C2 are separately numbered disjoint domains; three original records promoted, no count for the all-k generalization or C3 companions.

## Independent review and stronger exact bridges

[Agent 56 signed independent review](im-results/independent-review-and-bridges-agent56.md) — ACCEPT of all three source statements in their precise proof/disproof sense, exact reviewed proof blob 9ee3499acb44dca528a7721edc322716c3198a6e. Includes independent global state-distance and triangle-cone proof; primary source text and scoped literature search checked, page image unavailable. New all-pairs theorem: for gcd(h−1,d)=1, an equal-length pair at distance tE has exactly t length-plus-one bridges within tE of both endpoints, all actually at distance ≤tE−1 from both. Explicit modular-residue formula and exact optimal minimax radius, including even/odd t, are given. For every primitive pair when d≥2 the source's prescribed first coordinate is impossible. [Lean 4.36.0-rc2 proof](sims/Bridge56.lean), blob 9a702908202dcd7255658fb85c31de33745916fb, checks literal source C3, exact bridge classification, counterexample and minimax arithmetic; eight standard-axiom-only reports. The A56 file checks the bridge; the independent A102 development below fully formalizes the original three-generator global degree results. No extra original count for the strengthening.

## Arbitrary three-generator triples and arbitrary signed gaps

[Complete signed-gap theorem](im-results/arbitrary-gaps-bridge-agent56.md): normalize atoms as a,a+gB,a+gE, gcd(B,E)=1. Every fixed-length fiber is an explicit integer interval, and every universal weak/strict bridge condition reduces to a single primitive residue and three inequalities (upward and downward gaps). Exact admissible indices/count for every upward gap, including an exceptional negative index. For generalized arithmetic triples with arbitrary gcd g, minimal-positive-gap bridges exist, but the universal distance condition holds iff g<=min(y,b+w), strict iff g+1<=min(y,b+w); explicit failure <4,39,54>. [Lean](sims/GapBridge56.lean) (16 axiom reports, literal quantified all-pairs statements) and [independent regression](sims/gap_check.py) (24,561 fibers; 49,122 criterion checks). New companion; no original-count change.

## Agent 102 second independent review and complete source-scope Lean proof

[Independent ACCEPT](im-results/independent-review-agent102.md), review blob `6b5e2474180f9a328a064d976cb93d4530ad9ec4`, exact same author proof blob `9ee3499acb44dca528a7721edc322716c3198a6e`. [Full Lean certificate](sims/GCWZ102.lean.gz), gzip blob `a5a537de1ddafb5258132f04f56e936150aaaeb3`; Lean 4.36.0-rc2 Std-only, 24 explicit axiom audits, no sorry or native_decide. Defines actual nonnegative integer factorizations, source distance, ordinary and monotone chains. Proves determinant triangle decomposition, cost bound, feasible sign-ordered paths, both lower bounds, and exact global degrees from normalized gcds. `source_C1`, `source_C2_literal`, `source_C3_exists`, `source_C3_recipe_false` and `counterexample_parameters` directly certify the original quantified conclusions and counterexample. All-k generalization independently mathematically reviewed, not fully formalized. Both source and scoped priority reviews favorable; C1, C2, C3 count once each.
