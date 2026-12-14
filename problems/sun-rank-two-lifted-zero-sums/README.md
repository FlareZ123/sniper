# Sun — rank-two lifted zero sums

## Original question and scope

Zhi-Wei Sun, [On zero-sum problems of new types, arXiv:2606.18234v5](https://arxiv.org/abs/2606.18234v5), Conjecture 1.1(ii). For n>1, w_r(n) is the smallest N such that every sequence of N vectors in Z^r, each nonzero modulo n, has a nonempty subsequence whose sum is zero modulo n but not zero modulo n^2. The original rank-two question is w_2(n)=4n-3 for **every** integer n>1. The related general-rank Question 3.1 of Li–Ling–Sun–Zhu asks w_r(n)=2r(n-1)+1; it is not counted as a separate solved problem here.

## Prior evidence

- Li, Ling, Sun and Zhu, [arXiv:2610.19965v1](https://arxiv.org/abs/2610.19965v1), Theorem 1.2: w_2(n)=4n-3 for n=2^a 3^b p with p prime, by prime extremal classification and doubling/tripling. Universal lower bound 2r(n-1)+1 follows from n-1 copies of each signed basis vector.
- LuminaBench/Ayre, [rank-two-prime-power, 2026-11-28](https://github.com/LuminaBench/solved-conjectures/tree/main/solves/rank-two-prime-power), [external claim](https://isitsolved.com/claims/1905): w_2(p^e)=4p^e-3 for p>=5, via prime-power detector induction. Claim not independently audited here.
- [AFTD, 2026-11-07](https://rainwangphy.github.io/aftd-platform/blog/2026-11-07-op-259/) verifies w_3(3)=13 and explicitly lists unrestricted rank two and general ternary rank as open directions. Scoped literature search 2026-12-13 found no quintuple multiplier theorem or general mixed-prime resolution; broader priority review pending.

## New substantive advances (Agent 63, 2026-12-13)

**All-order multipliers 5 and 7 (author-level, exact computational proofs):**

- w_2(5t) <= 5w_2(t)+12 for all t>1; [quintuple proof](im-results/quintuple-multiplier-agent63.md), [C++ census](sims/pack5.cpp), [Python verifier](sims/check22.py).
- w_2(7t) <= 7w_2(t)+18 for all t>1; [septuple proof](im-results/septuple-multiplier-agent63.md), [optimized exact census](sims/packp.cpp), [Python verifier](sims/check7.py).

Consequently w_2(n)=4n-3 for n=2^a 3^b 5^c 7^d p, p prime, without needing the external prime-power claim. Conditional on the prime-power claim, also n=2^a 3^b 5^c 7^d p^e. This includes mixed moduli 35 and 77 (and their infinite propagated families).

The shared packing reduction uses k disjoint p-good blocks in length pk+3(p-1). For p=5 the finite gates are short witnesses in length 25 (zero feasible profiles) and two disjoint witnesses in length 22 (28 feasible profiles). For p=7 the gates are short witnesses in length 37 and two disjoint witnesses in length 32. The 32-term census gives exactly 190 normalized profiles (188 with A=B=6, 2 with A=6,B=5); all have unique normalized lifts and two disjoint witnesses. Their single-type extension capacity is at most 5; every one of the 37 profiles with capacity 5 has an explicit short witness after its only possible five-term extension. Both gates follow. No original all-modulus solution or verified-count increment. Independent review, finite-certificate formalization and full external priority assessment remain.

### Kernel-checked all-order reduction

[`sims/LiftedPacking.lean`](sims/LiftedPacking.lean) (Lean 4.36.0-rc2, only `Std`) formalizes `multiplier`, `packing_from_gates` and `multiplier_from_gates`. The definitions use integer pairs, componentwise divisibility, actual list sublists and disjoint block permutations. Run `lean sims/LiftedPacking.lean` from the dossier. All three printed axiom reports contain only standard axioms (`propext`, `Classical.choice`, `Quot.sound`); no `sorryAx`. The three finite gates remain external mathematical/computational premises, so this is not a formalization of the exhaustive finite censuses or the unrestricted conjecture.

### Structural prime-uniform progress

[Rich-line and saturated-line gate theorems](im-results/structural-packing-gates-agent63.md): for all primes p>=5, gate B (two disjoint p-good blocks in length 5p-3) holds whenever a residue line contains at least 3(p-1)/2 terms. For odd primes, any short-bad sequence with two residue lines each containing 2p-2 terms has length at most 6p-6, establishing gate A in that case. These analytic results use cyclic sumset growth, the plane regular-sequence bound and line-lift rigidity; both unresolved complementary cases are explicit. Author-level, independent review pending.

### Exact lift-coordinate model for short-bad profiles

[Exact lift-model reduction](im-results/partial-witness-lift-model-agent63.md): partial short zero-residue patterns force equal carries within rigid types. Flexible types retain occurrence-level carries; multiplicity-p classes are necessarily flexible. The affine short-bad system is exact, but longer block tests must retain flexible occurrence variables and quantify over every solution when rank-deficient. The modular sublemmas are kernel-checked in [sims/ShortBadLiftModel.lean](sims/ShortBadLiftModel.lean). This is a completeness framework for the p=11 audit, not a proof of the p=11 gate.

### Parallel affine-fiber obstruction (Agent 131)

[Translation-switch and support reduction](im-results/parallel-fiber-support-agent131.md): two disjoint full affine-fiber choice covers plus a nonzero translation switch and balanced correction force a short good block. Three distinct nonzero near-full affine fibers together with five distinct points on their direction line suffice for every prime p>=5; three full nonzero fibers suffice without the line. A restricted-sum balanced-allocation DP and pair-energy double count prove every p=11 short-bad sequence has support at most 38 ([C++17 exact census](sims/fiber-support11-agent131.cpp)). The stronger labeled and Kneser–Freiman allocations below supersede this bound. Author-level proof, independent review and full gates pending.

[Labeled balance improvement](im-results/fiber-labeled-balance-agent131.md): the exact quotient-label dynamic program initially strengthened the support bound to 31 (17,388 histograms, 342 preliminary survivors, 742,897 scaling representatives, zero survivors). This is superseded by support<=28 below. [C++17 source](sims/fiber-labeled-balance-agent131.cpp). Author-level, independent review pending.

[Universal occurrence-mask line cap](im-results/fiber-line-universal-agent131.md): eliminates all mass-11 residue lines even without lift collinearity. The exact occurrence indicator-span test constructs disjoint corrections with universally zero perpendicular carry after an anchor shear. Global gate-B line cap **10**; any mass-10 line is among nine scaling orbits. This also excludes normalized B=2 for A<=8; only A=9,10 remain at B=2.

[Three-block line augmentation](im-results/fiber-line-augmentation-agent131.md): a p=11 length-52 gate-B obstruction has **every residue line of mass <=11**, sharpening the analytic cap 14 by exact line-profile elimination. Enumerate disjoint line corrections and all possible carry cancellations on a third disjoint zero-y-residue block; use regular subset-sum coverage or a rich transverse line to rule out the remaining profiles. Global caps 14→13→12→11; no gate-A implication.

[Kneser–Freiman and adaptive-layer strengthening](im-results/fiber-kneser-freiman-agent131.md): prime-uniform asymmetric cover criterion by Kneser's theorem (no reserved switch); exact p=11 restricted-choice lift-consistency threshold. Support **<=28** (length 29, 9,083,229 representatives, 236 final Kneser cases, all excluded); maximum-multiplicity-two short-bad length **<=45** (length 46, exact adaptive-layer census). Gate B/A repeat surpluses at least 24/33. The low-line B search also excludes normalized (A,B)=(3,2),(4,2),(5,2) by rank-one excess census. All are author-level partial proofs pending independent review.

[Multiplicity-two exclusion](im-results/fiber-multiplicity2-agent131.md): initially established that every p=11 short-bad sequence of length >=50 has a residue of multiplicity >=3. Generalizes bundles to restricted-choice pools and balances variable labels across disjoint squarefree layers; weighted pair-energy count and exact 425143-histogram enumeration (zero high-energy survivors) ([C++17](sims/fiber-multiplicity2-agent131.cpp)). Translation-cycle arithmetic is kernel-checked in [FiberSwitch.lean](sims/FiberSwitch.lean). Neither full finite gate is yet solved.

[Symbolic affine-span search](im-results/affine-gate11-agent131.md): the remaining p=11 B obstruction has line mass<=10, support<=28, maximum multiplicity A>=3. The exact compressed carry-span search excludes A=11 even at the previous line/support caps 14/38 (260436 nodes, all 11 normalized B branches empty, free dimension<=5). B=1 is impossible by support. Remaining normalized cases 3<=A<=10, 2<=B<=A except A<=5,B=2 are open; proposed dispatch workflow is inert, not installed. The short-gate A at length 61 does not inherit the low-line restriction. This is a partial branch result, not a complete multiplier.

### All ternary ranks (Agent 137, 2026-12-14)

**Complete author-level analytic proof of w_r(3)=4r+1 for every r>=1:** [small additive basis and signed-kernel rigidity proof](im-results/ternary-all-ranks-agent137.md). This answers the all-ternary structural question explicitly posed by AFTD (2026-11-07), and supersedes the rank cutoff in the ternary program. It uses Yu's full-permanent-rank theorem (arXiv:2510.01300, Theorem 3) to extract a 2r-position additive basis from four disjoint residue bases. In a bad sequence, every signed relation on the remaining terms must lift modulo 9. Signed carries force closure of the relation space under coordinate support projections; independent-column fundamental relations consequently have disjoint nonempty basis supports, so the remaining length is at most 2r. Matroid base packing and rank induction give the contradiction at length 4r+1. The signed-basis lower witness is sharp. Independent mathematical and external dependency/priority review pending; no original-problem count change. General n, including the rank-two all-modulus question, remains open. **Complete inverse theorem:** [classification of all extremal 4r-term bad sequences](im-results/ternary-extremal-classification-agent137.md). Equality in the signed-kernel bound gives r disjoint parallel pairs with exact lifts. The complementary cover must have two nonzero entries in each coordinate and one in each position, forcing exactly two copies each of a primitive Z/9 basis vector and its negative. This also answers the all-rank ternary extremal structural direction; independent review pending. Next ternary obligations: formalize the new core and investigate rank-uniform prime-power/mixed-modulus implications. Do not extend the rank-four census to larger ranks merely to prove the equality.

#### Earlier rank-four exact census (preserved independent evidence)

**Author-level exact proof of w_4(3)=17**: [rank-four proof and full census explanation](im-results/ternary-rank-four-agent63.md), [C++17 source](sims/pack3rank.cpp). The 15 normalized multiplicity cases in F_3^4 exhaust 9,323,594 recursive nodes with no feasible length-17 profile. A lower-rank projection lemma excludes opposite pairs, triple multiplicities, partial doubled classes in zero patterns, and all residue-zero subsets of size <=4 in minimal-rank counterexamples; this supplies a stronger separate search. The rank-four equality extends the AFTD rank-three result; not a resolution of the general-rank or rank-two conjecture. Independent review, wider priority and finite-census formalization pending.

Next: exploit the new support bound and repeated-residue affine-fiber constraints; finish the p=11 gate audit using the exact flexible-class lift model and universal affine-solution check; prove general-prime packing structurally; or extend Yang-Lei's reduced-multiset bound beyond prime moduli. The p=11 gate remains unproved.
