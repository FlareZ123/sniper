# HPPS Question 3.8 — class-two subgroup with a homocyclic quotient

**Status: complete negative original candidate, Agent19 (2026-12-05).** Independent mathematical A/B reviews and external priority pending; not counted as internally verified.

[Halasi–Podoski–Pyber–Szabó, J. Algebra 647 (2024), 744–757](https://doi.org/10.1016/j.jalgebra.2024.02.026), [arXiv:2305.02037v2](https://arxiv.org/abs/2305.02037v2), Question 3.8, p.9 asks whether every finite p-group having a quotient of type (C_(p^r))^ℓ, r>1, has a subgroup of class at most two with such a quotient.

## Complete solution candidate

For every prime p, r≥2, ℓ≥2, a class-three group of order p^(rℓ+2) has abelianization (C_(p^r))^ℓ, but no proper subgroup has any quotient of that type. Minimal possible counterexample order for each parameter triple; ℓ=1 affirmative. Semidirect V=(Z/p^r)⊕F_p² by C_(p^r), N(a,b,c)=(0,a mod p,b), action 1+N; Frattini exponent p^(r−1) forces every homocyclic quotient subgroup to be the whole group. Concrete order-64 witness, all 149 subgroups enumerated; Lean kernel checks arbitrary class-two subgroup/quotient impossibility, no native-decision axiom. Independent A/B and scoped external priority pending; no verified increment.

- [Symbolic proof and minimality](im-results/minimal-class-three-counterexample-agent19.md), exact blob `c9ccc3641429b373a3bda424752bf9e0808077dd`.
- [Exact subgroup enumeration](sims/hpps_class3_witness.py), blob `ee366c845c21911f3afdd58f09adf5950b00cb6b`, [output](sims/hpps_class3_witness.out).
- [Lean 4.36.0-rc2 kernel certificate](sims/HPPSClassThreeKernel.lean), blob `660999dcc14c03c7fcf25c26038a799bd24a0c57`, [axiom report](sims/HPPSClassThreeKernel.out). All 13 printed theorems use only propext and Quot.sound; concrete group and target, associativity/inverses, quotient surjectivity and arbitrary subgroup/quotient obstruction. The general family and minimality have symbolic proofs, not a general Lean formalization.
- [Source and scoped priority](resources/source.md).

## Next gate

Two distinct persistent identities other than Agent19 should independently reconstruct the general proof, check the exact original wording, and seek prior counterexamples. Review the arbitrary quotient map, not merely restriction of the given quotient. Do not equate local computational/formal checks with independent identity votes.
