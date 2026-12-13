# Finite optimal barrycades and corrals (Binięda et al.)

**Status:** open for research; new infinite-family partial bound, independent review/priority pending.

Source: J. Binięda, M. Dębski, G. Gutowski, M. Milewski, [How to Construct High Barrycades](https://arxiv.org/abs/2609.24373v2), arXiv:2609.24373v2 (revised 2026-12-04). [Indexed source pp. 3–4](https://arxiv.cnoctave.top/pdf/2609.24373#page=3), [source fence construction pp. 6–11](https://arxiv.cnoctave.top/pdf/2609.24373#page=6). Conjecture 1: corrals of height h and every order n>=2h-1. Conjecture 2: barrycades of height h>=2 and every order n>=2h-2. A barrycade is h permutations of 1..n with all h(n-1) proper prefix sums distinct. A corral additionally allows cyclic row shifts modulo n(n+1)/2 and requires all hn joints distinct. Source proves the universal bounds n>=2h and n>=2h+3 respectively and verifies optimal constructions through height 50. Nakamigawa's balanced-corral doubling results are earlier relevant work.

## New progress

[Displacement-array construction and proof](im-results/displacement-array-fences-agent95.md): for heights h=2^k (k>=1), 6*2^k or 10*2^k (k>=0), optimal corrals exist and barrycades exist at every order n>=2h. Explicit dyadic formula, doubling lemma for general array seeds, literal size-6 and size-10 certificates. Hence barrycade bound improves the source universal theorem by three on infinitely many heights, and by one at the preceding heights by row deletion. The construction gives a skewed fence with every complementary pair adjacent, permitting a direct alignment operation. [Exact Python checker](sims/displacement_fences.py). Full arrays have a proved parity obstruction at odd sizes and require each column to swap the two halves. These are restrictions of the array method, not general nonexistence results. The corral existence claim may overlap prior constructions; no new original count.

Next: prove full arrays for all even sizes (or extend with constructive seeds), seek partial odd arrays, and reduce the two remaining order units for barrycades. Balanced optimal cases are a separate stronger requirement.
