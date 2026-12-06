# Kernel replay of the normalized two-fat-point obstruction

Lean 4.36.0-rc2, standard `Lean` import only. Run `bash build.sh /tmp/twofat91-replay` with Python 3 and SymPy 1.14.0 installed, and Lean on PATH (or set LEAN). The build generates the exact certificate, checks it independently, generates ordinary kernel proofs, compiles bounded modules sequentially, and prints the final axiom list. The local checked replay used 376 certificate nodes, 22 elimination modules, and 5,122 elementary reflected operations. The generators emit concrete proof terms; no native_decide, sorry, admitted algebraic identity, external oracle or finite ambient field cutoff is used. The recorded local axiom audit is:

```
'TwoFat91.extract' depends on axioms: [propext, Classical.choice, Quot.sound]
'TwoFat91.consequences' depends on axioms: [propext, Classical.choice, Quot.sound]
'TwoFat91.cross_eval' depends on axioms: [propext, Classical.choice, Quot.sound]
'TwoFat91.determinant_symmetric' depends on axioms: [propext, Classical.choice, Quot.sound]
'TwoFat91.elimin' depends on axioms: [propext, Classical.choice, Quot.sound]
'TwoFat91.nonzero_branch' depends on axioms: [propext, Classical.choice, Quot.sound]
'TwoFat91.zero_branch' depends on axioms: [propext, Classical.choice, Quot.sound]
'TwoFat91.noNormalizedTwoFatWindow' depends on axioms: [propext, Classical.choice, Quot.sound]
```

[Final theorem](TwoFatFinal91.lean) rules out the actual principal-minor law for the normalized five-index block of the [manuscript](../../im-results/two-fat-points-agent91.md), over any characteristic-two field, assuming only l and d nonzero. [Core](TwoFatCore91.lean) defines the literal determinant as the unsigned permutation sum, the twisted entries, binary weights, and extracts all eleven necessary minors. The leading recurrence is in [reflection](TwoFatReflect91.lean). The four polynomial consequences and exact ideal identities are kernel checked; the [symmetric determinant](SymDet91.lean) proves the scalar recurrence for equal x,y, avoiding an extra quadratic-extension computation. [Branches](TwoFatBranches91.lean) and generated scalar proofs complete the contradiction in both cases. This replaces trust in Python's elimination and quotient output with ordinary Lean proofs of literal identities. The analytic geometry (missing-slope derivative, projective chart selection, normalization and Moore determinant coefficient bridge) is not formalized end-to-end. Independent nonauthor review and original-problem scope remain separate.

The static core, branches and generator sources are byte-identical to local checked inputs. The published driver is a reproducible packaging of the local compilation sequence; regenerated scalar and certificate sources were byte-compared to the successful local files. The deterministic certificate generation was locally run from the underlying tracked algorithm; this driver has not been separately rerun from a fresh repository checkout.
