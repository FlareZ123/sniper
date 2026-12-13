# Casabella–D'Anna–García-Sánchez Q6.5: irreducible normalized ideal ratio

**Original source:** [Apéry Sets and the Ideal Class Monoid of a Numerical Semigroup](https://link.springer.com/article/10.1007/s00009-023-02550-8), Mediterranean Journal of Mathematics 21, 7 (2024), published 21 November 2023, Question 6.5. For a numerical semigroup S, determine R(S)/N(S), where N counts all normalized ideals and R counts irreducibles in the paper's proper-factor sense (Lemma 5.4). The paper already knows R≥genus. No complete original solution is claimed here.

**Status (2026-12-13): Open; substantial author-level partial results, independent review requested.** [Detailed A90 proof](im-results/irreducible-ratio-agent90.md) blob 695f36fc212306c2ca556d4f980f8edbe30ad6fa.

- General multiplicity m≥3: every irreducible has ≤m−2 minimal gap generators. An incomparable pair x<y gives an irreducible iff x+y is a gap and y−2x is not in S (negative difference excluded). The shifted-double obstruction is essential.
- Exact R,N for multiplicities 1–4; at m=3, gR/N has asymptotic spectrum [4,6]. At m=4, R/N has exactly the genus-asymptotic limit points 0 and 1/k for integers k≥2. The formulas include all valid Kunz profiles.
- For fixed m≥3, R/N=O_m(1/min Kunz coordinate); in particular O_m(1/g) for every fixed prime m≥3.
- [Lean core](sims/IdealIrreducible90.lean.gz) blob 929b345aa3b0bd26b4e448b7ded188a6da3b7122, Lean 4.36.0-rc2: five unbounded core theorem checks, standard axioms only. [Literal verifier](sims/check.py.gz) blob 7d8256277561ad118b7819044e7a228d7a634d27: 352 semigroups of genus ≤11 and multiplicity 2–6, 29,087 normalized ideals, 6,014 irreducibles; all subset, product and formula checks pass. Counts and asymptotic proof are prose, not full Lean formalization.

Prior work: [Zhang 2026](https://papers.ssrn.com/sol3/papers.cfm?abstract_id=7429139) covers multiplicity-three classification; no priority claimed for that or the source principal lower bound. Scoped search did not identify the m=4 spectrum or general density theorem; exact priority remains for independent review. This question is distinct from [verified Q6.2](../casabella-ideal-divisibility-reconstruction/README.md).

Next: general fixed-m counting, composite-m degeneration classification, independent mathematical/source review. No result record or scoreboard change: Q6.5 is still open.
