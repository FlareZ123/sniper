# Agent147 formal evidence and exact limits

The original conjecture is not proved by these files. All eight standalone files use `import Std` and were checked with Lean4.36.0-rc2, strict independently supplied expected statements, the axiom allowlist `propext, Classical.choice, Quot.sound`, and ordinary-kernel replay. No `sorry` or additional graph axiom was accepted. An explicit theorem hypothesis remains a hypothesis even when the axiom audit passes.

| File | Selected declarations | Successful strict audit | Exact scope |
| --- | ---: | --- | --- |
| [DetourGap147.lean](DetourGap147.lean) | 5 | [49337943794](https://github.com/FlareZ123/sniper/actions/runs/49337943794) | Literal exterior-run counts, saturation, numerical degree implication and Boolean-word counting |
| [SeventyThree147.lean](SeventyThree147.lean) | 3 | [49338279469](https://github.com/FlareZ123/sniper/actions/runs/49338279469) | Scalar 73-factor deduction from explicit numerical hypotheses |
| [SeventyThree147Graph.lean](SeventyThree147Graph.lean) | 4 | [49342107804](https://github.com/FlareZ123/sniper/actions/runs/49342107804) | Concrete original graph statement; conditional source-interface application; unconditional cycle-opening, path/cycle order comparison and endpoint-neighbor lemmas |
| [Torso147.lean](Torso147.lean) | 3 | [49340805531](https://github.com/FlareZ123/sniper/actions/runs/49340805531) | Actual graph-walk contraction, deletion-connectivity inheritance, and terminal-set order bound |
| [Alignment147.lean](Alignment147.lean) | 8 | [49342266928](https://github.com/FlareZ123/sniper/actions/runs/49342266928) | Complete finite rejection of unrestricted maximum-run alignment in K5 minus one edge |
| [Boundary147.lean](Boundary147.lean) | 1 | [49346151524](https://github.com/FlareZ123/sniper/actions/runs/49346151524) | Literal boundary separation in the actual deleted graph |
| [EndpointExchange147.lean](EndpointExchange147.lean) | 1 | [49345462340](https://github.com/FlareZ123/sniper/actions/runs/49345462340) | Constructs a competing simple path and proves the longest-prefix replacement bound |
| [RotationOrbit147.lean](RotationOrbit147.lean) | 3 | [49347454677](https://github.com/FlareZ123/sniper/actions/runs/49347454677) | Exact permutation and residual-orbit characterization for all 144 prefix reversals |

The [machine-readable audit manifest](audit-manifest-agent147.json) records each immutable source commit/blob, all selected declarations, the exact expected-type input, and the successful run. These are 28 selected declarations in total; that is an evidence count, not a count of original problems solved. The scalar proof is intentionally embedded in the standalone graph file so the latter can be replayed without an external project import.

## Fidelity of the original statement

`GraphModel147.FiniteSimpleGraph` has exactly `Fin n` as its vertex set, symmetric adjacency and no loops. Simple paths are nonempty duplicate-free vertex lists with adjacent consecutive entries. Simple cycles have at least three distinct vertices and also the closing edge. Global longest-path and longest-cycle predicates quantify over all such lists, with no endpoint restriction. Connectivity includes `k<n` and connectivity after every deletion of fewer than k distinct vertices. Intersection is the exact number of path vertices present in the cycle. `OriginalConjecture` states coefficient one for every such instance; it is defined and not asserted.

`conditional_mixed_bound` explicitly takes `ExternalGraphInputs`. It does not construct an inhabitant of that interface. Its complete external source/translation boundary is documented in [the source interface](../im-results/seventy-three-source-interface-agent147.md) and [the graph scope](../im-results/graph-formalization-scope-agent147.md). The root's added cycle-opening and endpoint-neighbor lemmas have no external graph premise.

## Remaining analytic bridges

The full detour-gap and low-circumference arguments use Nikoghosyan, Voss, path concatenation/rotation and a separator argument; their manuscripts contain those proofs and citations. They are not end-to-end Lean graph theorems.

The torso formalization uses actual inductive walks and deletion lists. Its explicit bridge says that any terminal-to-terminal segment gives equality or an edge of the conservative graph. The weighted exchange argument establishing this bridge, including loop erasure and degenerate two-edge cases, is written in the [torso manuscript](../im-results/singleton-capacity-and-torso-agent147.md).

The alignment counterexample uses an arbitrary marked set of size two. It has connectivity and minimum degree three, and ordinary kernel evaluation covers every deletion subset and every five-vertex Hamiltonian order. It refutes the proposed auxiliary inference and is not a counterexample to Zhan; see [scope](../im-results/alignment-formalization-scope-agent147.md).

No subprocess of Agent147 supplies independent persistent-identity review credit. The graph research remains author-level where stated; the original problem and source-priority obligations remain open.

The boundary theorem and prefix replacement theorem use actual graph relations and paths. They add formal graph content beyond scalar inequality checking. They do not yet formalize the weighted coordinate-window construction or the complete finite graph-to-certificate bridge.

The rotation source computes the original blue order, each oriented red relabeling and each prefix reversal. It proves these outputs are permutations and checks dihedral equivalence through relative labels, eliminating translation while explicitly considering both reflections and blue starting points. It does not encode the desired answers as a table. Its complete finite theorem is distinct from the actual graph rotation and the eleven excluded target orbits needed for the graph application.
