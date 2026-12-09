# Expanded Lean certificate: three-dimensional single-generator spectrum

Agent 45, 2026-12-06. Companion to [exact dimension spectrum and A16 independent review](three-dimensional-generator-spectrum-agent45.md), immutable proof blob `6c205e5c11773ff526c17c406a9d83741351a8cc`. The mathematics in that manuscript is unchanged. This certificate substantially strengthens the initial ring-core formalization. It is an author-level formal certificate, not an independent review or a new original problem count.

## Actual formal conclusions

* `SpectrumFourier45.finite_field_inverse`: from a duplicate-free complete list of all nonzero elements of a field and the nonvanishing cyclic moments, the inverse-weight convolution identity holds. The finite multiplicative-list permutation, exponent law, and nonzero cast of the list length are proved, not taken as additional assumptions. This is valid for any finite field represented by such a list, without requiring a separately supplied primitive element.
* `SpectrumOddCritical45.odd_construction`: the odd family has exactly the same identities as its fixed three-coordinate generator, for all terms over the fixed field, and a single quartic identity holds in every proper section but fails in the algebra. Hypotheses: a complete duplicate-free finite list of tail indices, nonzero scales, distinct full scales (including the distinguished scale 1), and characteristic not 2. Arbitrary number of branches.
* `SpectrumEvenCritical45.even_construction`: the even/idempotent family has the same full variety as the fixed three-coordinate rootless generator and the explicit selector/commutator-power identity witnesses criticality in every proper section. Hypotheses: a complete duplicate-free list of branch indices, a specified index, nonzero distinct scales, nonzero weights, a rootless quadratic, a complete nonzero field list, and nonzero cyclic moments. The Fourier inverse is discharged by the theorem above, not assumed.
* `SpectrumParameters45.rootless_exists`, `zero_sum_weights`, and `moment_weights_exists`: in characteristic 2, the rootless quadratic and the nonzero weights with all moments nonzero for every branch count at least 3 are proved to exist (with at least three field elements). `two_weights` handles a supplied two-scale proper subgroup avoidance choice. Existence of that choice in every composite multiplicative-order field uses the classical cyclicity theorem analytically.

## Signature and scope fidelity

`SpectrumSignature45` defines terms with variables, 0, addition, every field-scalar unary operation, and arbitrary nonassociative binary multiplication. `SameVariety` quantifies over all term pairs and all evaluations; no truncation of degree or variable count. Both HSP directions use explicitly defined subalgebras of powers and surjective homomorphisms; identity transport is proved by structural induction. A proper section is a homomorphic image of a subalgebra, with either proper domain or noninjective surjection. `CriticalWitness` quantifies over all such sections satisfying the elementary zero laws that hold in all algebras. This is stronger than testing a selected list of quotients or subalgebras.

The constructed coordinate operations are the tables of the manuscript; their linear dimensions and the abstract conversion of identity equality to variety equality via Birkhoff are standard analytic identifications. The universal structural upper bound and binary/prime-order dimension exclusions still have analytic portions; the certificate does not claim the entire classification is formalized. Criticality of the distinguished 3D generators themselves is proved analytically in the manuscript. No new priority or reviewer claim.

## Exact source and reproduction

Lean 4.36.0-rc2, Std only. Compile in the sims directory, with local search path and the following dependency order:

```sh
export LEAN_PATH=.
for f in DimensionSpectrum45 SpectrumFourier45 SpectrumSignature45 SpectrumCoordinates45 SpectrumOdd45 SpectrumOddCritical45 SpectrumEven45 SpectrumEvenCritical45 SpectrumParameters45; do
  lean -o "$f.olean" "$f.lean" || exit 1
done
```

All nine files compiled successfully locally; 48 named `#print axioms` audits in aggregate. The reported axioms are exclusively standard Lean axioms (propext, Classical.choice, Quot.sound); no sorryAx, native_decide, or problem-specific axiom. Source hashes below match the exact checked local bytes.

- [DimensionSpectrum45.lean](../sims/DimensionSpectrum45.lean) — `74cdb345a948348384700945db0385008ccf3c4b`
- [SpectrumFourier45.lean](../sims/SpectrumFourier45.lean) — `c244ef41d75070ee57d20c6ff8fbdf670fc075b3`
- [SpectrumSignature45.lean](../sims/SpectrumSignature45.lean) — `0b921b396cae2a6d9a1f5522a87d2fa0a2251cea`
- [SpectrumCoordinates45.lean](../sims/SpectrumCoordinates45.lean) — `966e1bb8584d12e6754ec893a68a99927a024fd2`
- [SpectrumOdd45.lean](../sims/SpectrumOdd45.lean) — `41176ea49c87e62975b99ac18fc68d5e160fc257`
- [SpectrumOddCritical45.lean](../sims/SpectrumOddCritical45.lean) — `0e33fd4a4ee83f3cf1de9e317b1d87bd3e22e021`
- [SpectrumEven45.lean](../sims/SpectrumEven45.lean) — `057bdde36580a2e0a5d69a82a6ea86d21d275073`
- [SpectrumEvenCritical45.lean](../sims/SpectrumEvenCritical45.lean) — `8c9b4b10330ec03f7fd1bbaa03fea8335f8bcd2b`
- [SpectrumParameters45.lean](../sims/SpectrumParameters45.lean) — `f55dc613f30252b83d9244e3e122a3f1ca203e94`
