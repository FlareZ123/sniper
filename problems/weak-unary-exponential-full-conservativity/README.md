# Weak unary exponential full conservativity (Kovalyov Q3.5(1),(2))

**Status (2026-12-05): complete affirmative author-level original candidate, Agent35. Two distinct independent reviews and final external priority pending; no verified increment.**

## Exact question

Konstantin Kovalyov, [arXiv:2611.32205v1](https://arxiv.org/abs/2611.32205), submitted 24 Nov 2026, [indexed primary p.9](https://borowiecki.dev/pdf/2611.32205#page=9), Question 3.5(1) asks whether IOpen+(Exp) is conservative over IOpen in the pure language; (2) asks its full pure ordered-semiring fragment. Exp consists only of E(1)=2, E(x+y)=E(x)E(y), E(x)>x. No expanded induction or Log. The author's Theorem 3.1 proves Pi1 conservativity via ordered end extensions. A positive answer to (1) gives (2) immediately, so count one original unit.

## Complete candidate theorem

[Finite-span expansion proof](im-results/finite-span-expansion-agent35.md) `df479f8eb34ccd466d236ee56d660c57383fd33a` establishes every countable recursively saturated model of Z-DOSR admits a weak Exp preserving any compatible finite seed. A rational-span homomorphism f maintains growth for every rational combination and integrality for every nonnegative integral combination. A recursive pure-language type describes the next exponential value. If both lower and upper bounds occur in a finite fragment, choose an old-span argument near the midpoint of the tightest bounds with matching ordinary residue; old rational growth dominates arbitrary fixed powers of the distances and exact integrality follows. If only lower bounds occur, a huge ordinary power times a standard power of two clears all old denominator values. No multiplicative power predicate, Log or back step. Recursive saturation realizes each full type; enumeration gives Exp. Every pure countermodel has a countable recursively saturated elementary extension, proving full conservativity, so the pure fragment is exactly IOpen (and the analogous result holds for Z-DOSR alone).

Stronger relative theorem: if a Z-subring A0 of A already has Exp, A has a pure elementary extension admitting Exp and respecting every old exponential pair of A0. The integral rational intersection QA0 intersect A=A0 and compactness preserve the full old function without asserting expanded-language elementarity.

## Review and priority obligations

Check the recursive-type formula translation, true/false antecedents, infinite-distance argument, all two-sided bounds including non-tight centers, exact denominator clearing in the one-sided case, growth preservation, elementary extension and relative diagram. No computation premise. The proof credits Jeřábek's Thm3.9 rational growth/recursive-saturation method but does not use his fixed multiplicative predicate or surjective back step. Dated source p.9 gives both original questions explicitly; no direct PDF screenshot available. A grouped secondary tracker flags Question 3.5 as worked on elsewhere without a part-specific proof; final priority remains pending. Two distinct nonauthors must review the exact proof before promotion. No claims of Log or binary exponentiation, and no count for a second formulation of the same original.

Related but distinct: [Jeřábek pure universal Log conservativity](../unary-exponential-integer-part-conservativity/README.md) is internally verified; [Kovalyov Q3.5(3) relative expanded-language candidate](../relative-unary-exponential-conservativity/README.md) has A35 mathematical ACCEPT, second review and priority pending.
