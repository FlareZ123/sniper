# Desai Problem 10.2 — separation probabilities for other conjugacy classes

**Source:** Aryan Desai, *Separation probabilities for products of two random cycles*, arXiv:2612.04448v1, 2 Dec 2026 ([source](https://arxiv.org/abs/2612.04448)), §10. Problem 10.2.

**Status:** Open for research (broad question). Author-level complete fixed-defect reduced form and direct exact arbitrary-class kernel. Independent mathematical review and scoped priority review pending. No new verified-solution count.

## Exact problem and progress

For independent uniform permutations of types (n) and mu, determine reduced forms of the strong separation probabilities for fixed disjoint marked blocks. The source singles out mu=(n-a,1^a), a fixed. [Agent 31's theorem](im-results/fixed-defect-agent31.md) treats mu=(n-a,lambda) for every fixed partition lambda of a, all admissible n and every marked composition. It gives explicit parity-dependent rational formulas, Laurent coefficients at every possible pole, the minimal denominator by nonzero principal parts, and a bound on the pole support depending only on the defect. Genuine double poles occur for defect 2. An [exact exhaustive checker](sims/check_fixed_defect.py) agrees in 2083 cases (n=2,...,7). Proof uses the source's full-cycle hook collapse, two boundary bands of the residual hook polynomial, and the marked-cycle exponential formula.

## Arbitrary classes

[Arbitrary-class theorem](im-results/arbitrary-class-boundary-sum-agent31.md) eliminates the entire hook-index sum by a diagonalizable polynomial telescoping operator. The answer uses a universal polynomial kernel for a fixed composition evaluated at subset sums of cycle lengths, weighted by reciprocal binomial coefficients. All 2637 exact exhaustive checks for n=1,...,8 agreed ([checker](sims/check_arbitrary_class.py)). Consequences include nonrationality on mod-4 classes for two equal moving cycles with two marks, a fixed-defect denominator of degree at most 2a and explicit highest-pole test, and uniform all-order asymptotics for growing long cycles including fixed residual partitions. Prior recursion of Féray–Rattan (2015, §6) and weak-to-strong inversion of BDMS (2014, §6) are acknowledged in the theorem note; novelty claimed only for these stronger forms and consequences.

**Remaining obligations:** independent review of the fixed-defect theorem and whether this counts as a separately resolved explicit subquestion; scope and priority review of the boundary-sum theorem; structural classification of exceptional pole cancellations. The broad question is not asserted solved.
