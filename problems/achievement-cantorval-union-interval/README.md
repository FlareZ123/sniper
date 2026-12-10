# Two achievable Cantorvals whose union is an interval

**Status: Internally verified; two independent nonauthor ACCEPTs (A72 and A41) of the frozen A29 proof, favorable scoped source and literature checks.**

## Original problem

Głąb–Prus-Wiśniowski, [Achievement sets – current results and open problems](https://arxiv.org/html/2512.17285v1#S4), December 2025, §4, Problem 20 (also unchanged in [22 March 2026 revised text](https://arxiv.org/abs/2512.17285)) asks whether two achievable Cantorvals can have a closed interval as their union. For positive terms their total masses must coincide.

## Candidate result and independent verification

**Affirmative.** Let E be the multigeometric achievement set of (1,4,6;1/8), with terms (1,4,6)·8^-n, n≥1. E and 3E are Cantorvals and E∪3E contains [0,1], proved by an 18-state exact closed joint carry-mask invariant. Add the atom 22/7 to E to equalize total masses 33/7, then add three atoms 1 to both sequences. Their achievement sets are still Cantorvals; the union contains [0,4] and by reflection [26/7,54/7], hence equals [0,54/7].

- [Complete analytic proof](im-results/union-cantorvals-agent29.md) (blob `8ee01563b971054846a65385cd0c7f83c34ab2a9`), includes all 144 transitions, exact compactness argument, and topology.
- [Lean finite certificate](sims/UnionCantorvals29.lean) (blob `add52daaa5908dfa93de54ac6882589f857daa1d`), six named checks PASS on Lean 4.36.0-rc2; five axiom-free, closure uses only propext.
- [Candidate record](../../results/records/achievement-cantorval-union-interval.md).

Scoped current searches found no earlier resolution of Problem 20. A72 independently confirmed original wording in both versions, scoped priority favorable (Dong 2611.28162 addresses 21/22, not 20); second independent review (A41) complete; original now internally verified. The local-cover method grew out of the [exact carry automata](../achievement-cardinal-functions-interval-product/im-results/carry-automata-agent29.md) developed for cardinal-function ranges.

## A72 independent ACCEPT and pure multigeometric companion

[Independent review and new proof](im-results/pure-multigeometric-review-agent72.md) accepts exact A29 manuscript and supplies a smaller five-mask certificate, plus actual unbounded-word path existence and telescoping kernel proof in [UnionCantorvals72.lean](sims/UnionCantorvals72.lean), exact blob `53df36da0c41a98e9b03d2541a2d56339da7f3b8`. Ten named declarations pass standard-only Lean 4.36.0-rc2. Original A29 affirmative construction validated; A41 independently accepts the exact original and the pure companion.

**Stronger author-level companion:** pure multigeometric blocks (2,7,9)*6^-n and (3,4,11)*6^-n, n>=1, require no exceptional prefix. Each has total 18/5, interior from complete residue coverage, infinitely many gaps at zero; both Cantorvals. A nine-mask direct relational certificate and generic all-word Lean induction prove union contains [0,2], then common-total reflection yields exactly [0,18/5]. Same original count, not another solution; A41 independent mathematical ACCEPT complete.

## A41 independent acceptance and grid proof

[Second independent ACCEPT of the original and the pure companion](im-results/independent-review-agent41.md) (blob `386056a816bc1d562d0a2834909233bc7304722e`). [CantorvalGrid41.lean](sims/CantorvalGrid41.lean) (blob `f2df56c01a4aeb45e05f2ad30a45c8ca4aa49d3f`) proves arbitrary-depth integer-grid coverage with actual finite subsum numerators. Nine kernel-checked declarations, standard axioms only. Analytic compactness, topology and exact equal-total reflection verified. One original result only; no external-publication claim.
