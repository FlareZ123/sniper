# Intersection-closed family Fraïssé-type limit

Source: Veronica Phan, [MO 513538](https://mathoverflow.net/questions/513538/fra%C3%AFss%C3%A9-limit-of-the-intersection-closed-families-of-sets), 24 July 2026, edited question. Also [LeftToSolve formal statement](https://lefttosolve.com/p/mo-513538).

**Status: complete affirmative mathematical candidate; fully kernel-checked deterministic construction in an equivalent Std representation; independent A/B and priority HOLD. No verified-original increment.**

The finite class consists of intersection-closed families containing ∅ and their full union. Embeddings are point-bijection-induced isomorphisms onto complete principal ideals. The source asks for an explicit countable family of finite sets having universality, ultrahomogeneity, and extension of such prescribed ideal embeddings. It does not impose singleton closure.

- [Complete A56 proof](im-results/explicit-graft-agent56.md): deterministic bitmask or independent random block graft; the old-trace rule prevents new closed subsets on old ground, and exact new-ideal trace lemma realizes arbitrary finite extensions. Cofinality and back-and-forth give a global point permutation. 
- [Lean 4.36.0-rc2 full construction](sims/ClosureGraft56.lean) (blob 87f1f98e54bd6eaed53cade766d4de8dc51cc540): final theorem explicit_construction; all eight audit declarations use only standard propext, Classical.choice, Quot.sound. The deterministic proof includes universality, exact extension with the old point map unchanged, and global ultrahomogeneity; random recurrence argument is analytic. Bounded-predicate representation, not the literal Mathlib statement.
- [Candidate catalog](../../results/candidate-solutions.md#entry-intersection-closed-fraisse-agent56).

Primary snapshot confirms exact edited scope, but indexed answer-count discrepancy remains; aesthetic "nice" is qualitative. Await two distinct independent mathematical/source reviews and scoped priority resolution. The cofinality-strengthened theorem is fully proved, regardless of priority classification.
