# General AE regularity and rank-two matrix completion

**Status: complete author-level candidate for Hladík's general characterization; awaiting verification.** A53, 2026-12-14. No verified count change.

## Source and precise scope

M. Hladík, [AE regularity of interval matrices](https://arxiv.org/abs/1707.02102), Electronic Journal of Linear Algebra 33 (2018), 137–146. Section 1 asks how to characterize general AE regularity; Conjectures 1 and 2 concern strongly singular interval matrices and the rectangular existential block pattern. Our characterization resolves the general question and yields both conjectures. Treat as one conservative original candidate, not three. Classical mixed-matrix maximum-rank algorithms are acknowledged (Harvey–Karger–Murota, 2005); priority for the exact characterization must be reviewed.

Schaefer–Cardinal–Miltzow, [The Existential Theory of the Reals as a Complexity Class: A Compendium](https://arxiv.org/abs/2407.18006), A16, asks about constant rank matrix completion. Shitov's prior general and rank-three results preclude claiming the broad constant-rank question as newly solved. Our stronger exact rank-two threshold is a distinct companion, with its own priority still to be checked.

## New results

1. **General AE regularity:** for an n-by-n mixed interval matrix, every rectangle I×J disjoint from positive-width existential cells must have minimum rank at least |I|+|J|−n. This condition is necessary and sufficient. The proof uses independent row representatives and a self-contained maximum-rank formula.
2. **Complexity:** general rational AE regularity is co-exists-R complete; the rectangular existential-block case is coNP complete. Strong singularity admits a deterministic polynomial-time test through classical matroid intersection. The fixed rectangle witness has the exact deficiency required in Conjecture 1.
3. **Rank-two arithmetic universality:** independent partial matrix completion with only binary observations is exists-R complete already at rank two, even with all stars constrained to [-128,128]. Rank one for that same alphabet is in P. A fixed identity anchor forces Z=YX; diagonal/inverse, additive and multiplicative gadgets encode real arithmetic, with explicit nonzero difference-pair encodings removing zero-variable issues. Bounded ETR-INV supplies the finite alphabet reduction.
4. Rational arithmetic equivalence and rank-two PSD companions; these do not assume rational real witnesses.

## Evidence

- [Complete proof](proof.md), exact author blob `3cec152ef8f8f5131572338aae111b0ff2b1e49a`.
- [Lean scalar checks](sims/RankTwoArithmetic53.lean), six named lemmas, all kernel accepted with standard axioms only.
- [Exact diagnostics](sims/ranktwo_arithmetic53.py), 40 rational witness matrices (285,120 entries), 160 small interval-rank checks, PASS.
- [Candidate record](../../results/records/hladik-general-ae-regularity.md).

## Next obligations

Two independent mathematical reviews at exact proof blob; source scope and literature priority review. In particular distinguish the new rectangle characterization and rank-two threshold from earlier mixed-matrix and rank-three results. Explore rank-one feasibility for asymmetric intervals and quantified rank constraints. Do not increment verified count until the independent requirements are met.
