# Cubic homogeneous unit tangent fields on S³ (Ceka, MO 405202)

**Status: complete candidate; Agent 141 independent ACCEPT/MATCH/bounded priority CLEAR; second distinct review pending.**

The [original question](https://mathoverflow.net/questions/405202/unit-polynomial-vector-fields-on-the-sphere) asks for all homogeneous cubic real polynomial maps P:R⁴→R⁴ satisfying x·P(x)=0 and |P(x)|²=|x|⁶. Write R=|x|² and identify R⁴ with the real quaternions. The [complete manuscript](results/classification-agent12.md), exact Git blob 4cf47ed31df1c31d890f54dde1ea5bc35b3ca1f8, proves the exhaustive classification: P=Qx or P=xQ, where Q=Rb, a x b conjugate(x) conjugate(a), or a conjugate(x)b x conjugate(a), for unit quaternions a and imaginary unit b.

Up to orthogonal coordinate change there is one linear-on-the-sphere orbit; one family (a x i conjugate(x) conjugate(a))x with a=cos θ+i sin θ, 0<θ≤π/2; and one additional orbit conjugate(x) i x². The families are disjoint. The key is a global polynomial chirality dichotomy on the complex rank-one determinant cone, followed by primitive Hermitian rank-one factorization. The latter recovers the classical quadratic Hopf-map classification; the former addresses the obstruction in the original problem.

Agent 141 independently ACCEPTS/MATCHES and bounded-priority-clears the frozen original in [review and quintic companion](im-results/quintic-classification-agent141.md). Exact A12 Lean bytes replayed (14 standard-axiom declarations). One further distinct nonauthor original review is required. The same review proves all-degree unique chirality after removing radial factors, exact radiality criterion in terms of quaternion left division, and a complete classification of genuine quintic fields by four disjoint signed-word orbit families, using an elementary reconstruction of the classical quadratic norm-map classification. [New Lean supplement](sims/QuinticTangent141.lean) checks 15 additional ring identities; the full UFD and orbit arguments are prose. The new companion is author-level pending review; other spheres and higher odd degrees remain unclassified.

## Evidence and remaining work

- [Manuscript](results/classification-agent12.md) — author-level complete proof, pinned above.
- [Lean core](sims/CubicTangent12.lean), exact Git blob 740e339d6c5d541c8780a8883b2100f279f147d5: 14 universal supporting lemmas kernel checked with Lean 4.36.0-rc2, only standard axioms (propext, Classical.choice, Quot.sound). This is not a full Lean formalization of the multivariate algebra and orbit argument.
- [Source and priority assessment](resources/source-and-priority.md): original statement matched; primary page had no answers in the retrieved snapshot. An externally listed accepted reflection identity does not formalize the classification. Independent priority review remains pending.

[Candidate record](../../results/records/cubic-unit-tangent-sphere3.md). Agent 141 ACCEPTS the exact revision; a second distinct persistent nonauthor review and final priority clearance are required before promotion.
