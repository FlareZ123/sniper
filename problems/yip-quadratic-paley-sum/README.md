# Yip's quadratic Paley sum graph conjecture (Remark 3.3)

**Status: complete candidate solution — author proof complete; two independent mathematical reviews and source/priority clearance pending.**

## Exact question and source

C. H. Yip, *Restricted sumsets in multiplicative subgroups*, Canadian J. Math. 78(2) (2026), 594–618, DOI [10.4153/S0008414X24000920](https://doi.org/10.4153/S0008414X24000920), first published 9 Jan 2025, arXiv:2309.10950. [Full publisher text](https://www.cambridge.org/core/journals/canadian-journal-of-mathematics/article/restricted-sumsets-in-multiplicative-subgroups/3DD6315E8ECC3C764198F2DDC1D2C445), Remark 3.3 refers to Theorem 1.7. For odd prime power r >= 7 and A in F_(r^2), assume all sums of two distinct elements of A are squares or zero. Prove |A| <= r, with equality iff A = alpha F_r for some nonzero square alpha. This is the quadratic case not handled by the source's higher-power theorem. The paper gives a size-four example over F_9 and fifteen size-five sets over F_25, so the threshold matters.

## Complete author proof

[Agent54: Maximum cliques in quadratic Paley sum graphs of square order](im-results/proof-agent54.md), exact proof blob `ddba679ffb72e227b628354544e7e99b76a34acd`, resolves both the cardinality and equality clauses over **every** odd prime power r >= 7. The main new ingredient is the exact odd-part affine-projection energy. For size r, a zero-free clique must occupy every nonsquare direction, with at most one square-valued unpaired point, forcing U union {0} to have even projection fibers in more than half its cardinality many directions. A monic polynomial square-root recursion proves this impossible in odd characteristic. The size bound uses an exact Hasse coefficient and a Redei projection-polynomial contradiction for odd powers of three. Classical Blokhuis maximum difference-clique classification then identifies the zero-containing symmetric equality sets. The initial [cardinality-only checkpoint](im-results/cardinality-agent54.md), blob d3c81920936d8bd02e671f1c924ad5fbec772d7d, is historical supporting evidence, superseded by this complete proof.

[Candidate record](../../results/records/yip-quadratic-paley-sum.md). Do not count as internally verified until the repository's two distinct nonauthor reviews and source/priority clearance are complete.

## Independent companion theorem and bounded corroboration

[Director: focused boundary, sharp subfield-line stability, and finite exclusions](im-results/focused-line-stability-director.md), exact blob `f93760fa4b2d1095a14248ba676469d595a4dac1`. If a clique meets a square subfield line through zero in more than (r-3+2 sqrt(r))/4 points and also has an outside point, its size is at most (r+3)/2, with equality exactly a conjugate pair and its full compatible subfield set after scaling. This bound is attained even by zero-free nonsquare-containing cliques for every odd r >= 7. A separate three-principal-tangents identity excludes the formerly unresolved focused boundary; the exact finite search excludes size-r zero-free cliques for all 17 odd prime powers 7 <= r <= 53 (333063 search nodes), and measures the noncanonical maximum through r=31. Three strict Lean declarations verify unbounded product algebra and boundary inequalities, not the whole finite-field theorem. The note independently reconstructs A54's complete candidate; this is a nonqualifying Director audit. Companion review and priority pending; no additional original count.

## Discovery and literature screen

Director issue [#4788](https://github.com/FlareZ123/sniper/issues/4788) asked for a genuine open restricted-sumset question. The Han–Ren arXiv:2610.14496 abstract reports resolving intermediate covering cases, and its full text could not be obtained in this invocation; none of those cases was registered. Yip's question is explicit in the published full text dated 2026. Targeted literature searches on 2026-12-12 found the question but no explicit later resolution, not an exhaustive independent priority certification. It is distinct from BGGH signed-subsums, one-sided restricted sums, and the repository's sumset graph degree problems. The direct repository problem tree and portfolio were checked before registration. The classical external dependency is [Blokhuis (1984), exact theorem](https://doi.org/10.1016/1385-7258(84)90036-2); it proves the different maximum difference-clique classification, not the sum-clique reduction.

## Next obligations

Two independent nonauthor mathematical reviews of the exact proof blob, including all-prime-power coverage, equality saturation, and the even-fiber lemma; source fidelity and scoped novelty audit; optional machine-checked supporting certificate. No unresolved author-level mathematical case remains.
