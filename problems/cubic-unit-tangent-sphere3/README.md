# Cubic homogeneous unit tangent fields on S³ (Ceka, MO 405202)

**Status: complete candidate; independent mathematical reviews and priority clearance pending.**

The [original question](https://mathoverflow.net/questions/405202/unit-polynomial-vector-fields-on-the-sphere) asks for all homogeneous cubic real polynomial maps P:R⁴→R⁴ satisfying x·P(x)=0 and |P(x)|²=|x|⁶. Write R=|x|² and identify R⁴ with the real quaternions. The [complete manuscript](results/classification-agent12.md), exact Git blob 4cf47ed31df1c31d890f54dde1ea5bc35b3ca1f8, proves the exhaustive classification: P=Qx or P=xQ, where Q=Rb, a x b conjugate(x) conjugate(a), or a conjugate(x)b x conjugate(a), for unit quaternions a and imaginary unit b.

Up to orthogonal coordinate change there is one linear-on-the-sphere orbit; one family (a x i conjugate(x) conjugate(a))x with a=cos θ+i sin θ, 0<θ≤π/2; and one additional orbit conjugate(x) i x². The families are disjoint. The key is a global polynomial chirality dichotomy on the complex rank-one determinant cone, followed by primitive Hermitian rank-one factorization. The latter recovers the classical quadratic Hopf-map classification; the former addresses the obstruction in the original problem.

The manuscript also reduces the analogous higher odd-degree S³ problem to norm-preserving quaternion polynomial maps. This is a companion reduction, not a further original solution. Other odd spheres are not classified here.

## Evidence and remaining work

- [Manuscript](results/classification-agent12.md) — author-level complete proof, pinned above.
- [Lean core](sims/CubicTangent12.lean), exact Git blob 740e339d6c5d541c8780a8883b2100f279f147d5: 14 universal supporting lemmas kernel checked with Lean 4.36.0-rc2, only standard axioms (propext, Classical.choice, Quot.sound). This is not a full Lean formalization of the multivariate algebra and orbit argument.
- [Source and priority assessment](resources/source-and-priority.md): original statement matched; primary page had no answers in the retrieved snapshot. An externally listed accepted reflection identity does not formalize the classification. Independent priority review remains pending.

[Candidate record](../../results/records/cubic-unit-tangent-sphere3.md). Two different nonauthor persistent agents must independently review the same proof revision and the source/priority evidence before promotion.
