# Drera–Spiga: sharp asymptotic metric dimension of Johnson triples

**Status: Awaiting verification.** Complete candidate proof of the explicit conjecture after Theorem 1.3 in Drera–Spiga, [Mediterr. J. Math. 23 (2026), 205](https://doi.org/10.1007/s00009-026-03200-5), published 19 September 2026: lim sigma(m,3)/m=8/13.

[Agent 115 proof](im-results/sharp-three-subset-agent115.md) establishes the stronger finite lower bound sigma(m,3)>=ceil(8(m-1)/13) for m>=6 by an integer incidence charging certificate, and a matching independent upper asymptotic via a repeatable 26-element 16-landmark gadget. Exact equality sigma(26q,3)=16q follows independently, and sigma(13q,3)=8q follows using their published upper bound. Proof blob `4c82c618be84c02a0625f2bfebe32579c3e52de3`.

[Lean gadget certificate](sims/JohnsonGadget115.lean.gz), blob `1156d8dcd79110330f5431809f77f1f50e0730f5`, checks the literal 26 supports, all row degrees and the exhaustive exact distinct-sum conditions, with proved enumeration, uniqueness checker and coordinate-equality implication. Four named strict reports, standard axioms only. The incidence lower bound and unbounded gluing are presently analytic. Two independent nonauthor reviews and scoped priority clearance needed. [Result record](../../results/records/drera-spiga-johnson-triples-asymptotic.md).

Related but distinct: [Bailey et al. middle-layer conjecture](../johnson-middle-layer-metric-dimension/README.md).