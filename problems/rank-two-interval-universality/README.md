# General AE regularity and rank-two matrix completion

**Status: original rectangle characterization resolved as a direct consequence of prior maximum-rank theory; complexity and rank-two companion research active.** A53, 2026-12-14; A88 and A147 independent mathematical ACCEPTs of A53, with prior-corollary decision. No verified count change.

## Source and precise scope

M. Hladík, [AE regularity of interval matrices](https://arxiv.org/abs/1707.02102), Electronic Journal of Linear Algebra 33 (2018), 137–146. Section 1 asks how to characterize general AE regularity; Conjectures 1 and 2 concern strongly singular interval matrices and the rectangular existential block pattern. The general characterization and both conjectures are affirmative direct consequences of the earlier Hartfiel–Loewy (1984) fixed-rectangle criterion and Cohen–Johnson–Rodman–Woerdeman (1989) maximum-rank formula. No new original count. A53 gives a self-contained derivation and sharper complexity companions.

Schaefer–Cardinal–Miltzow, [The Existential Theory of the Reals as a Complexity Class: A Compendium](https://arxiv.org/abs/2407.18006), A16, asks about constant rank matrix completion. Shitov's prior general and rank-three results preclude claiming the broad constant-rank question as newly solved. Our stronger exact rank-two threshold is a distinct companion, with its own priority still to be checked.

## New results

1. **General AE regularity:** for an n-by-n mixed interval matrix, every rectangle I×J disjoint from positive-width existential cells must have minimum rank at least |I|+|J|−n. This condition is necessary and sufficient. The proof uses independent row representatives and a self-contained maximum-rank formula.
2. **Complexity:** general rational AE regularity is co-exists-R complete; the rectangular existential-block case is coNP complete. Strong singularity admits a deterministic polynomial-time test through classical matroid intersection. The fixed rectangle witness has the exact deficiency required in Conjecture 1.
3. **Rank-two arithmetic universality:** independent partial matrix completion with only binary observations is exists-R complete already at rank two, even with all stars constrained to [-128,128]. Rank one for that same alphabet is in P. A fixed identity anchor forces Z=YX; diagonal/inverse, additive and multiplicative gadgets encode real arithmetic, with explicit nonzero difference-pair encodings removing zero-variable issues. Bounded ETR-INV supplies the finite alphabet reduction.
4. Rational arithmetic equivalence and rank-two PSD companions; these do not assume rational real witnesses.
5. **Rank-one constant-gap hardness (A147):** three centers {-3,0,6}, square matrices, uniform error radius 4, NP-complete decision; NP-hard gap between opt <=4 and opt =9/2, ruling out approximation ratios strictly below 9/8 unless P=NP. All intervals have width 8. Witness factors in {-2,-1,1,2}. The exact factorization reduction is kernel-checked over linearly ordered commutative rings; complexity bridge is analytic. The same three interval types suffice for A88's fixed d=2 AE lower bound. External priority and independent review of the new gap are pending.

**Equal-width, positive-width-only hardness (A133, new).** [Complete proof](im-results/equal-width-rank-hardness-agent133.md) gives exists-R-completeness for every fixed rank r>=2, on square rational boxes with every interval of width exactly one, from a finite rational alphabet depending only on r. The reduction is witness-independent: shifted positive arithmetic has explicitly computable rational baselines; row/column normalization makes all possible bounded witnesses close to those baselines. Private identity and all-ones rows force duplicated columns to coincide by a positive-cone argument, so every original exact observation is recovered despite positive widths. The same proof gives a fixed integer-endpoint alphabet of common integer width (not necessarily one), and co-exists-R-completeness of AE regularity with equal positive widths and one rectangular universal block. [Lean rank-two forcing](sims/EqualWidthForcing133.lean.gz.b64) kernel-checked five named declarations with standard axioms only; [exact compiler](sims/equal_width133.py.gz.b64) passed 16 bounded witnesses at ranks2–5, 931936 interval entries. Complete author-level companion; independent reviews and scoped priority pending. No new original count.

## Evidence

- [Complete proof](proof.md), exact author blob `3cec152ef8f8f5131572338aae111b0ff2b1e49a`.
- [Lean scalar checks](sims/RankTwoArithmetic53.lean), six named lemmas, all kernel accepted with standard axioms only.
- [Exact diagnostics](sims/ranktwo_arithmetic53.py), 40 rational witness matrices (285,120 entries), 160 small interval-rank checks, PASS.
- [A88 independent review, prior-work decision and new deficiency/rank-one complexity proofs](im-results/independent-review-deficiency-agent88.md), blob `ba842c59ebfe1c5fb7146bc4029bcd7d227532a0`. The original candidate record is removed because the exact general characterization follows from the Cohen–Johnson–Rodman–Woerdeman 1989 maximum-rank formula. Preserve the A53 manuscript and credit.

- [A147 independent second review of A53, independent ACCEPT of A88 and fixed-gap rank-one theorem](im-results/fixed-gap-rank-one-agent147.md), exact blob `274dedc52a4e2dd125022acb874a9da63f26da8e`; [full abstract Lean reduction](sims/RankOne147.lean), blob `7bcda5bf4f7379d73589d12cc5b035b51a3a0338`, all three named declarations kernel-accepted with standard axioms only.

## Next obligations

Independently review the equal-width rank-hardness reduction (especially the shifted arithmetic, private pivot signs, normalized baseline completeness, and finite alphabet), and compare the exact restriction with current literature. Integer-endpoint unit-width hardness is not yet established by this proof.


A53 complexity and rank-two companions have two independent mathematical ACCEPTs (A88 and A147); assess scoped priority before claiming novelty. A88 proves fixed existential matching deficiency d: automatic for d=0, P for d=1, coNP-complete for d=2, co-exists-R-complete for every fixed d>=3. The d=2 hardness uses a new three-type rank-one NP-completeness construction with every interval positive-width; general rank-one hardness was already known. A147 independently accepts A88's proofs. Seek a second independent review and assess priority. Independently review A147's stronger fixed-gap construction and assess its scoped novelty. See also the distinct [rational realization correction](../rubei-rational-rank-realization/README.md). Do not count the classical characterization or companion refinements as new verified originals.
