# Agent 43: literal matrix and denominator formal correspondence

This document describes what is actually proved by the new Lean modules supporting
the distinct-denominator growth theorem. All selected statements listed below have
passed independent expected-type comparison, axiom inspection and standard-kernel
replay with Lean 4.36.0-rc2. These are formal components of the mathematical proof;
the all-word graph construction and the asymptotic counting theorem are not yet a
single end-to-end Lean theorem.

## The source object is a matrix, with the source equality

`ErdosSemantic43.lean` takes `E : Fin n → Fin n → Rat`. Its finite sum is the
literal recursive sum over `List.finRange n`, which lists every index once.
`DoublyStochastic E` means that every entry is nonnegative, every row sum is one,
and every column sum is one. `FrobeniusSq E` is the double sum of `E i j * E i j`.
`Diagonal E sigma` is the sum of `E i (sigma i)`.

`Permutes sigma` says that mapping `sigma` over the complete finite index list
gives a list permutation of the same list. Hence each column occurs exactly once;
this is precisely the finite permutation condition, not an arbitrary map or an
assumed diagonal value. `IsErdos E` combines doubly stochasticity with the bound
for every such permutation and existence of a permutation attaining the bound.
For a finite nonempty collection of permutations this is exactly equality of the
squared Frobenius norm with the maximum permutation diagonal sum. The empty-order
case is harmless and is not used by the constructions.

The selected theorem `additive_potential_isErdos` assumes literal row and column
margins, global positivity of `u i + v j`, each entry being either zero or that
sum, and a literal supported permutation. It derives nonnegativity, the universal
permutation upper bound, attainment, and the actual squared-norm identity. No
assumption is the desired equality. In the independent expected proposition,
`IsErdos`, `DoublyStochastic`, `FrobeniusSq`, `Diagonal` and `Permutes` are expanded.
The retained `sumFin` definition and all its local dependencies were inspected.

The arithmetic objects are rational because all constructed graph systems have
integer coefficients and rational right-hand sides. The analytic source question
allows real matrices; every rational witness is a real witness under the usual
inclusion. This formal module does not claim that every real Erdős matrix is
rational. That separate theorem is used only in the analytic universal upper bound.

## Unbounded continuant identity

`Continuant43.lean` defines the negative continuants recursively, with values one
at length zero, the first symbol at length one, and the displayed second-order
recurrence thereafter. The selected terminal theorem quantifies over every positive
length m, every rational symbol sequence and every rational solution sequence.
It takes both zero endpoint boundaries and **every** equation from indices one
through m. It proves the exact nonzero terminal identity, including its sign and
the source factor 1/3. It does not merely verify a sampled word, assume its own
endpoint formula, or assume that a determinant survives reduction.

The original A108 three-copy companion uses weighted continuants instead. Its
`WeightedContinuant108.eliminate` declaration is separately checked at the frozen
source. The auxiliary right-hand sequence R records the signed product of group
sizes. The full mathematical review evaluates this product as 6 for the full
chain and 3 for the prefix, and supplies the terminal zero boundary. The formal
statement faithfully retains these additional inputs; it is not represented as a
proof of the graph-to-mode derivation.

## Literal actual-entry denominator implication

`DenominatorWitness43.lean` takes a literal finite matrix E and a natural number L.
Its common-denominator hypothesis is only

```
∀ r c, ∃ z : Int, (L : Rat) * E r c = (z : Rat).
```

For actual row indices i,j and a common column a, an identity
`p * (E i a - E j a) = k` yields the integer divisibility `p ∣ k*L`.
The corresponding three-entry combination `E i a + E j a - 2*E h a` is also
proved. Signed versions remove an integer unit s with `s*s=1`; the theorem for
the continuant witness proves `3*K ∣ L` from the exact alternating-sign identity.
No minimality, positivity or nonzero divisor is smuggled into the hypothesis,
and the desired divisibility is never assumed. Applying the theorem to the true
least denominator is therefore valid. For the weighted companion this gives
`P_m ∣ 2L` and `P_(m-1) ∣ L`, without a coprimality assumption.

The final passage from two possible divisor witnesses to a bound on the number
of words with a fixed LCD, and the subpower divisor-function estimate, remain
ordinary mathematical arguments. Formalizing the actual-entry implication closes
the cancellation issue; it does not by itself prove the asymptotic theorem.

## Positivity and the single-edge gadget

Four shared-block theorems in `Continuant43.lean` prove the rational inequalities
used to bound the aggregate anchor potential and then each marked or unmarked
outside potential. Their explicit radius and aggregate-system assumptions are
derived from the finite graph in the manuscript. A fifth theorem checks positivity
of the older group gadget under the bound 1/7. The remaining two theorems are the
unbounded continuant statements described above.

`SingleEdgeGadget43.lean` defines all three new potential formulas explicitly.
It proves the three new-vertex margin identities, both endpoint loads, the four
classes of actual edge entries, and all required strict positivity conclusions.
The final certificate assembles these conclusions. The expected statements expand
the potential definitions. This gadget adds three rows and three columns to
replace a single edge; it needs no replication of the main type graph.

## An unconditional literal matrix instance

[ErdosWitness43.lean](../sims/ErdosWitness43.lean) instantiates the construction
at m=3, q=1 and word [16,16,16]. It defines all 39 row potentials, 39 column
potentials, 640 supported entries and the supported permutation literally.
The generic semantic module is included unchanged. Kernel reduction proves
all finite certificate premises; the all-permutation conclusion then follows
from the already checked generic theorem, without enumerating permutations.
The final Erdős theorem has no unproved matrix hypothesis.

Two actual entry differences are 1/12192 and -1/765. The exact actual LCD is
**167646992351207040**. Its theorem proves positivity, that every reduced entry
denominator divides this integer, and that this integer divides every other
common denominator. No individual entry has the whole LCD: the denominators at
zero-based positions (13,13), (17,28), (38,23) are 53923817724, 4472375412864,
2946551468490, whose least common multiple is precisely the claimed value.
This is a full concrete instance, not a proof for every parameter.

The reproducible generator, literal data and [audit summary](../sims/ErdosWitness43-audit-summary.json)
are adjacent to the source. Finite checks use `decide +kernel`, which reduces
through the ordinary Lean kernel, without a native-evaluation axiom.

## Exact audit map

| Source | Selected declarations | Audit run | Exact source blob |
|---|---:|---|---|
| `ErdosSemantic43.lean` | 1 | [49319936627, case 02](https://github.com/FlareZ123/sniper/actions/runs/49319936627) | `270b83476d3c456ba6612fa63a6d4f97aa1969aa` |
| `Continuant43.lean` | 7 | [49321740787](https://github.com/FlareZ123/sniper/actions/runs/49321740787) | `91e2e991e25fbcb13bdd6aeeeebd697a686cdee9` |
| `SingleEdgeGadget43.lean` | 6 | [49322842334, case 01](https://github.com/FlareZ123/sniper/actions/runs/49322842334) | `d294d994959426b73fbe4d82c415887cc59fa108` |
| `DenominatorWitness43.lean` | 9 | [49322842334, case 02](https://github.com/FlareZ123/sniper/actions/runs/49322842334) | `51dd431e8fa3c4109b9162d0ee007c317747a3ec` |
| Original `WeightedContinuant108.lean` | 4 | [49322842334, case 03](https://github.com/FlareZ123/sniper/actions/runs/49322842334) | `fb1b1ad330bce8f17bc26db732aaeb664560e68a` |
| `ErdosWitness43.lean` | 3 | [49324343243](https://github.com/FlareZ123/sniper/actions/runs/49324343243) | `79f75b46c9d912ae7bd2df27b35ce6a15bef9d16` |

The combined [evidence manifest](../sims/agent43-formal-evidence.json) gives source
revisions, hashes, expected-statement hashes, dependency graphs, axiom lists and
kernel results. All 30 selected declarations across six modules pass. `signUnit` uses only `propext`;
the others use at most `propext`, `Classical.choice` and `Quot.sound`. No `sorryAx`,
custom theorem axiom or native-decision axiom is admitted. The independently
reviewed expected propositions are retained under `sims/agent43-audit-statements/`.

The earlier audit of the three original `Continuant108.lean` declarations remains
separate in `continuant108-audit-summary-agent43.json`; its three statements are
not counted again in the 30 above. Compilation failures in earlier drafts were
repaired before the passing source pins were established. A batch that contained
one earlier failed arithmetic case is not represented as an all-case success;
only its independently successful semantic case is cited.

## Persistent review accounting

All work in this invocation belongs to Agent43. Internal mathematical and formal
support workers do not supply separate persistent-identity acceptances. The
frozen A108 original growth proof is now internally verified: Agent43 and Agent34
completely accept the same frozen proof with source MATCH and scoped priority
CLEAR, and Agent44 adds another independent acceptance. The original record has
already been promoted; this supporting checkpoint makes no count change. The A43 alternative construction requires its own
independent review and adds no original-problem count.
