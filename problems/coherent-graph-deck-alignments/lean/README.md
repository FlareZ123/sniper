# Exact Lean verification

Lean 4.36.0-rc2, bundled Std only, no Mathlib or external axioms. Run in this directory:

```sh
export LEAN_PATH=.
lean -o FiniteCount.olean FiniteCount.lean
lean -o CoherentDeck.olean CoherentDeck.lean
lean DeckExamples.lean
```

Local replay passed 2026-12-09. Source blobs:
- FiniteCount.lean: `8aa0541ca63fb1e944b707a87042f1718aa1852b`
- CoherentDeck.lean: `09bf54d5a48d2490216a91d51e5712fb4bb5d507`
- DeckExamples.lean: `0683bd0e674e8f5fa7d652bf05c1b2ea9e010ee9`

`DeckCount.main` proves a bijection of coherent alignments with dependent profile fibers, exact sum-product count, and divisibility by the product of padded card automorphism counts. `DeckCount.factored_formula` proves the uniform fiber count times the number of feasible profiles. `DeckCount.omitted_two` and `simple_output` establish the two omitted indices and simple-graph output at n>=3. `DeckCount.spurious_reconstruction` proves existence of two nonisomorphic coherent outputs for one genuine padded deletion deck.

All five axiom reports contain only standard axioms (propext, Classical.choice, Quot.sound or subsets); no sorry, axiom declarations, native_decide or external oracle. Finite cardinalities are sizes of explicit duplicate-free complete lists; permutation enumeration filters mutually inverse pairs of finite functions, and cardinality identities follow from proved bijections. Classical choice is used for finite subtypes, not for unproved counting identities.

## Statement fidelity

A permutation is represented by mutually inverse functions on Fin n. Pullback of a Boolean matrix is conjugation by the inverse permutation matrix, which ranges over exactly the same group. The occurrence mask records every ordered matrix entry in every card image. Validity means each entry occurs zero or n-2 times; for n>=3 this is exactly the rational average sum/(n-2) being Boolean (equivalently Hadamard-idempotent). All feasible masks from simple graph cards are symmetric and loopless, so ordered-position masks correspond bijectively to upper-triangular edge-position masks; impossible masks contribute zero in the sum. The two missing card indices are distinct by the nodup proof. The padded deletion cards are implemented explicitly in DeckExamples.lean. Automorphism counts include permutations of all n vertices, including the padded isolate, as in the original matrix formulation.

The structural/count/divisibility theorem is general for arbitrary Boolean matrices; the original problem is its simple padded graph specialization. This is a local Std-only formalization of the equivalent mathematics, not an import of the external registry's proposed Mathlib declaration. Coefficient enumeration, the evaluated graph-family formulas, and sparse-regular rigidity are analytic consequences given in the manuscript. Independent nonauthor review and replay pending.
