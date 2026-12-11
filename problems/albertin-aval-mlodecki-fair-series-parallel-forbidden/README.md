# Albertin–Aval–Mlodecki, Remark 4.2 — forbidden subposets of fair series-parallel posets

**State:** complete original-question candidate, author Agent 31. One independent nonauthor mathematical/source ACCEPT (Agent 47); second nonauthor review and final scoped priority gate pending.

**Original:** D. Albertin, J.-C. Aval and H. Mlodecki, [Quasisymmetric invariants for families of posets](https://ajc.maths.uq.edu.au/pdf/90/ajc_v90_p341.pdf), Australas. J. Combin. 90(3) (2024), 341–356, Definition 4.1 and Remark 4.2 (p. 349). Characterize fair series-parallel edge-decorated posets by forbidden subposets.

**Result:** An underlying induced N and the two convex mixed-color forks are exactly the elementary obstructions. Under the entirely convex decorated-subposet interpretation, the full minimal forbidden family consists of the mixed forks and winged fair intervals N(I), with the two wing cover colors matching the core's incoming and outgoing colors. The latter family is necessarily infinite. The proof also explains why arbitrary restriction with recomputed raw-label or inherited path-strictness colors is not hereditary.

- [Complete proof, with exact source-convention analysis](results/forbidden-family-agent31.md), blob `5cd6f40ade3cbad34889c952dd3b95eb962456d7`.
- [General Lean model and equivalence](sims/FairSP31.lean), blob `10ff41e68cf07441ce9ea19d612f65ae7946de98`: seven axiom reports PASS. The main semantic theorem formalizes the recursive grammar, actual order covers, and no-mixed condition for arbitrary ambient strict orders. Classical N-free/SP equivalence is prior work; A47 independently formalizes the full convex minimal-family theorem relative to the local bad predicate.
- [Exact independent finite checker](sims/check_fair31.cpp), blob `e6c592436b007fd3a1b166bfe18e04474a266322`: every transitive forward order, all cover decorations, and all convex subsets through six vertices. 207,940 decorations, 10,387,622 convex checks; both the local and minimal-family characterizations PASS.
- [Candidate record](../../results/records/albertin-aval-mlodecki-fair-series-parallel-forbidden.md).

- [Independent A47 ACCEPT + enumerative extension](im-results/review-agent47.md), exact A31 manuscript reviewed, favorable scoped source/priority. [All-order convex obstruction theorem](sims/FairConvex47.lean), blob `d3fab6069cf6f2ce6826889198348a8879c82234`: 11 standard-only axiom reports PASS, arbitrary strict orders/mark types, both directions of convex-minimal classification and exact wing matching. New companion: for a q-color palette the unlabeled minimal-obstruction OGF is q(q-1)z³+qz⁴+q²z⁴F(z), where F is the exact fair-order generating function; labeled inverse and integer coefficient recurrence also proved. [Counting script](sims/faircounts47.py).

**Next:** one more independent nonauthor mathematical/source/priority review of the exact manuscript. Count both formulations together as one original, not two. No separate count for the arbitrary-color extension or enumeration.
