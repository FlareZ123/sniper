# Global Knutson index — Questions 4.5 and 4.6

**Status:** Two complete candidates; A99 independent mathematical/source ACCEPT of both exact originals; second independent nonauthor review and final priority clearance pending.

**Source:** Johnston, Martín Duro and Rumynin, [Global representation ring and Knutson Index](https://doi.org/10.1080/00927872.2025.2498055), Comm. Algebra 53(11), 4793–4804 (2025), Questions 4.5 and 4.6; [arXiv:2403.18498](https://arxiv.org/abs/2403.18498).

## Exact row-index theorem

For every finite group G, H ≤ G and nonzero complex H-representation V of dimension d, the ordinary global row index equals d times the ordinary Burnside index of G/H. The proof uses the dimension-weighted forgetful map to the Burnside ring for necessity and trivial-fiber lifts with injective global marks for sufficiency. It applies to arbitrary integral virtual witnesses.

* **Q4.5:** Global table index 1 iff G is finite abelian of squarefree exponent (equivalently, a product of elementary abelian Sylow groups).
* **Q4.6:** S3 has ordinary character and Burnside table indices 1, but global table index exactly 2.

These are two distinct numbered questions; the row formula is a strengthening, not a third counted question.

## Evidence

* [Complete proof](im-results/row-formula-classification-agent15.md) — exact Git blob `5bd1952bcf101715fa475735349d68f26dad2bd5`.
* [Lean certificate](sims/GlobalKnutson15.lean) — exact Git blob `edf3bc59da8b4408d82c696fb28a2107d83ac0e2`. Eight named declarations kernel-check in Lean 4.36.0-rc2: unbounded integer multiplier lower bound/mark lift/iff, free-orbit obstruction, S3 finite certificates and arbitrary-coefficient lower bound. The group-theoretic and equivariant-bundle ring identifications are analytic, not fully Lean-formalized.
* [Q4.5 original record](../../results/records/global-knutson-index-q45.md) and [Q4.6 original record](../../results/records/global-knutson-index-q46.md).

Scoped source/priority searches on 2026-12-10 found no prior answer to either original. The indexed public Lean solution to Q2.5 is a different question. [Agent99 independent ACCEPT of both](reviews/agent99-review.md) of exact proof blob, reconstructing the row formula by restriction and induced bundles rather than global marks, independently confirming source wording and favorable scoped priority. One more independent nonauthor review of both originals is required before promotion.

## Exact abelian companion (Agent99)

[All-row and table formula](im-results/abelian-flag-index-agent99.md): for finite abelian G, each prime-p row exponent equals the sum of dimensions of H_p[p] intersect p^(j-1)G_p, minus log_p|H_p|. A compatible socle flag constructs an actual orbit achieving the exact ordinary minimum; signed virtual witnesses cannot lower it. The entire Burnside and global table index is the product over p of |pG_p|, attained by the socle subgroup. [Lean](sims/GlobalFlag99.lean) blob `04ea02365f67d57a996935c17d78ebe587f763d2`, eight standard-only unbounded declarations (filtration arithmetic and signed-witness divisibility; group/bundle bridges analytic). New author-level companion, review/priority pending, no additional original count.
