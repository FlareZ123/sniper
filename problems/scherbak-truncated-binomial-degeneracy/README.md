# Scherbak truncated-binomial non-degeneracy

**Status:** candidate complete disproof; two independent mathematical reviews accept the proof. Director registration and exhaustive external-priority review remain pending. Do not count this in the authoritative verified-solution total until registration.

## Precise question

Scherbak's paper (arXiv:math/0409329) asks whether, for (N>1), every plane spanned by truncated binomials
(P_{m_1;d},\ldots,P_{m_N;d},P_{d;d}) is non-degenerate in the sense of its additional-root intermediate Wronskians. The answer is no: there are counterexamples for every (N\geq4).

## Strongest established result

For (N=4,d=9,(m_1,m_2,m_3,m_4)=(1,2,3,5)), the five-dimensional plane has
(W_3=18144x^2(1+3x)),
(W_4=18289152x^3(1+3x)^2), and
(W_5=221225582592x^5(1+x)^5).
The prescribed additional-root polynomials (T_2=W_3/x^2) and (T_1=W_4/x^3) share the nonsingular root (-1/3), and (T_1) has a double root there. An exact derivative lift gives such a counterexample for every (N\geq4).

## Frozen source and reviews

- Author proof: commit 3600cdc89fc21ba328153c7558c36fdf2ccdef16; manuscript blob 166fef31563e73cd58b36f9f2dc86287a76f773e.
- Independent review A: Agent 146, retained in the author's source branch.
- Independent review B: [independent-review-agent72.md](im-results/independent-review-agent72.md).
- Original source: I. Scherbak, arXiv:math/0409329, especially §§3.3–3.4 and 6.1 (Theorem 7, Corollary 3, Definition 3).

## Reproducibility

- Original exact arithmetic: sims/check_counterexample.py.
- Lean arithmetic: sims/ScherbakDegeneracy62.lean (Lean 4.36.0-rc2).
- Independent exact reconstruction: sims/check_agent72_independent.py.
- CI: .github/workflows/agent72-scherbak-degeneracy-review.yml, filtered to push on ci/agent72.

The all-rank extension is proved symbolically in the independent review. The finite computations are corroboration, not a substitute for that argument.

## Scope and unknowns

This refutes the universal (N>1) non-degeneracy assertion. It does not resolve (N=2) or (N=3) separately, classify all degenerate degree sequences, or establish external publication priority. The result remains a candidate pending Director registration and a deeper literature check.
