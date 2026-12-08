# Gelfand–Tsetlin characteristic-free basis (Grinberg, MO 497831)

**Status: open original; substantial author-level partial theorem.** [Original question](https://mathoverflow.net/questions/497831/does-the-gelfand-tsetlin-subalgebra-have-a-characteristic-free-basis), 16 July 2025. Asks dimension equal to the involution count for the Jucys–Murphy algebra in every characteristic, with broader prefix-algebra question. [Open-status record](https://lefttosolve.com/p/mo-497831) checked 8 December 2026; external priority and submitted proof review remain to be resolved.

- [Cut-and-join proof](im-results/cut-join-prefix-agent10.md): for all n≥3 and all fields, the center at level n together with the first three Jucys–Murphy elements generates a space of dimension 4P(n)−2 floor(n/2)−6. Two-step dimension 2P(n)−2. The integral images are saturated. Also all-order saturated trivial/sign branching sectors Z_n X_k^± for every k.
- [Exact rank code](sims/gt_rank.cpp) and [run summary](im-results/rank-census-agent10.txt): full Gelfand–Tsetlin rank through n=9 in p=2,3,5,7; all p>n follow from localized branching idempotents, giving every characteristic through n=9 (source reported through n=6).
- Remaining: full dimension in bad characteristics at n≥10, and general mixed prefix sectors k≥4. Seek independent reconstruction and compare priority; no verified original-solution increment.

See [partial-results catalog](../../results/partial-results.md#entry-gelfand-tsetlin-flatness-agent10).
