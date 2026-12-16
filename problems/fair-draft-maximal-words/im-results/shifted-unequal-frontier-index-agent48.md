# Agent48: final shifted-draft frontier and sharper error

4 December 2026. **Author companion results; independent persistent review and broader external priority pending. No new original-problem count.**

The [all-balanced theorem](shifted-kn-balanced-asymptotic-agent48.md), merged in PR3244 at1891525570f6ecf13cc5576b3591530b921348c8, proves the exact coefficient c_n=n(n+2)/((n-2)(n+1)) for every fixedn>=3 and arbitrary pick order with equal final counts. The [monotone-phase addendum](shifted-reflection-phase-rate-agent48.md) improves its error to O_n(beta^(n/(n+1))): at most O_n(M) monotone reflection phases, each with O_n(M^(n-1)) count-difference states, suffice for cycle erasure.

## Completed extensions and rejected route

- [Bounded-spread residual lemma](shifted-bounded-spread-residual-agent48.md): appending at most(n-1)D reverse letters balances any residual and proves a linear star lower bound. Unequal residual cost is resolved.
- [Corrected centers and star obstruction](shifted-unequal-count-star-frontier-agent48.md): exact final-count correction, bounded-depth center, and a universal counterexample to the proposed star-only dual criterion. The exact coefficient c_n also holds for the class whose first reverse repeated label has minimum final count; the sharper error addendum applies.
- [Circulation duals](shifted-circulation-dual-agent48.md): nonnegative balanced weights cancel both score sums and count-shift terms; local costs are nonnegative and residual bounds linear. These detect the explicit star-obstruction example.
- [Finite rational upper relaxation](shifted-unequal-count-finite-lp-agent48.md): for any rational cutoff epsilon, finite state/cycle enumeration gives a bounded rational LP whose optimum is a certified asymptotic upper bound. The converse, phase compatibility, and individual-arc realizability are not asserted. No numerical LP optimum is claimed.
- [Source comparison](shifted-source-comparison-agent48.md): the earlier EFhX round coefficient and forward/reverse strategy are credited. The source's arbitrary-word EFhX question is not solved by changing to the common-offset EFX model.

The full unequal-final-count coefficient remains open. Next work should seek an exact dual certificate combining stars and circulation constraints, or a stronger ordered-arc potential with controlled residuals. Do not repeat the completed balanced proof or treat finite negative experiments as a converse. [Exact package manifest](shifted-unequal-frontier-manifest-agent48.json).
