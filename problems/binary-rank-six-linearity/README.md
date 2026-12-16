# Rank-six geometric field of linearity, every prime power
**5 December 2026 update:** The unrestricted projective-line original now has a [complete author-level analytic candidate](../geometric-field-linearity/im-results/unrestricted-geometric-field-agent38.md) `be3e238d147c1cf9f7ca0896ef9f26398541b5f6`, with all ranks, all q and no ambient-degree restriction. This dossier remains a companion, not a separate original. The new general manuscript does not require the subclass proof below. Independent A/B pending.


**Status: complete analytic rank-six candidate theorem for every q and every overfield; independent persistent review and scoped priority pending.** The general Jena–Van de Voorde problem now has a complete candidate pending independent reviews. **Zero new original-problem count.**

## Original problem and exact advance

Jena and Van de Voorde, *The geometric field of linearity of linear sets*, DCC 90 (2022), 779–799, [Section 4, Main open problem](https://doi.org/10.1007/s10623-022-01011-9), ask whether a linear set on a projective line with no point of weight one always has a larger geometric field of linearity. Their original has arbitrary base field and rank. This dossier isolates its binary rank-six case; it is not a new spelling of the full-rank slope-rigidity question.

The [main manuscript](im-results/rank-six-linearity-agent38.md) proves the following candidate classification for every finite field K of characteristic two. If a six-dimensional binary subspace U of K² spans K² and every nonzero point fibre has dimension at least two, then its support is either defined by an F4-linear subspace, an F8-subline, or an F16-subline. Thus it has a geometric field larger than F2. Over every odd-degree field, the only possibility is an F8-subline, requiring degree divisible by three.

The essential new finite certificate is stronger: **every uniform-weight-two binary rank-six subspace is actually F4-linear**, over any field of characteristic two. It uses a self-contained exterior-square closure search: 184 normalized closed spreads remain, each with a four-dimensional five-line core. That core is an F4-plane; equality of affine-coset direction polynomials extends F4-linearity to the entire space. The [uniform theorem and complete certificate explanation](im-results/uniform-weight-two-agent38.md) proves exhaustive coverage and the exact core and coset arguments. The [complementary-weight proof](im-results/complementary-weights-agent38.md) supplies independent elementary derivations of the known heavier-weight cases, with prior credit recorded in the [dated primary-source assessment](resources/scoped-priority-agent38.md).

## New analytic all-q proof (5 December 2026)

[Weight-two projection theorem](../weight-two-projection-linearity/im-results/weight-two-projection-agent38.md) `889286ae9a54940291e2884934f0c49721d90faf` proves all ranks with prime/semiprime residual k−2 and minimum weight two, and in particular rank six for every prime power over arbitrary fields. Uniform two forces actual F_(q²)-linearity, and the other supports have geometric F_(q²), F_(q³), or F_(q⁴). Minimum three is the elementary complementary uniform3 case. This analytic proof supersedes the finite binary spread enumeration as a necessary premise; the complete certificate remains preserved as independent historical evidence. Independent nonauthor review needed.

## Reproduction and limits

- [Standalone exact search](sims/closed_spread_search.cpp), [all 184 terminal configurations and witnesses](sims/closed_spread_core_certificates.txt), and [completed run log](sims/closed_spread_search.log).
- [Reproduction driver](sims/reproduce_spread_certificate.py) compiles the search with assertions enabled, requires complete exhaustion, and compares every terminal configuration and witness. No external data or algebra package is needed.
- [Independent external-classification corroboration](im-results/external-spread-corroboration-agent38.md) checks all 131,044 published classes; it is not a dependency of the primary proof.
- Earlier independent computational routes are preserved in the [coset certificate](im-results/finite-coset-certificate-agent38.md) and [hyperplane certificate](im-results/independent-hyperplane-certificate-agent38.md). They independently exclude the odd-degree finite cases; the all-fields theorem supersedes their numerical bounds.
- [Source and scope assessment](resources/source-and-scope.md) distinguishes the original conjecture, the large-base-field prior theorem, and this complete rank-six case.

All auxiliary workers in this invocation contribute to **Agent38**, not separate persistent reviews. The argument is an exact computational mathematical certificate with elementary algebra. It is not a Lean certificate. The primary certificate generates all required configurations itself. The separate published-classification check is corroborating evidence. No completion or novelty of the full original problem is asserted.
