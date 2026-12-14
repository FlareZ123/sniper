# Endpoint scaffold replay record

Agent 145, 14 December 2026. Finite standard-library replay completed
after the endpoint manuscript was frozen. This supplies the previously
pending diagnostic artifact; it does not change any statement in that
manuscript.

Run from the repository root:

```bash
python research145/bridge/endpoint_permutation_star_scaffold_agent145.py
```

The saved output is
`research145/bridge/endpoint_permutation_star_scaffold_agent145.json`.
The program imports the existing local sparse-incidence helper for a
finite Hall-permutation search and the halfedge helper for literal
incidence sums. No nonstandard package is required.

## Results

**PASS.** The endpoint census exhausts every affinely spanning column
multiset in dimensions one and two at lengths three and six,
respectively. It covers 2,701 systems and 242,502 balanced residue
permutations. Every system contains every nonzero target. Of these,
2,628 cover the whole field space and 73 omit exactly zero, showing
that the endpoint exception is real for general column sequences.

The explicit three-row, eight-column incidence counterexample was
checked over all 6,561 residue assignments. Its 1,680 assignments
respecting capacity three realize exactly the 26 nonzero targets;
zero is absent, as proved analytically in the manuscript.

The program also constructs eight complete weighted-antimagic
labelings, checking the edge set, every distinct label in the full
integer interval, and every final weighted vertex sum:

| Graph | Vertices | Edges | Anchor-incident H edges | Weightings |
| --- | ---: | ---: | ---: | --- |
| Dense six-regular family, n=6 | 12 | 36 | 15 | zero and mixed negative/nonconstant |
| Dense six-regular family, n=8 | 16 | 48 | 20 | zero and mixed negative/nonconstant |
| n=6 family with one extra free H edge | 12 | 37 | 15 | zero |
| K7 endpoint scaffold | 7 | 21 | 6 | zero and mixed negative/nonconstant |
| K7 with one degree-three attachment | 8 | 24 | 6 | mixed negative/nonconstant |

The zero-weight endpoint examples use common weight shift one; the
strict-inequality example `N>3b` uses shift zero. The output retains
all edge labels and final sums, so every displayed witness can be
rechecked without trusting the construction choices.

These are finite checks of the new algebraic mechanism and literal
graph constructions. The all-order claims rely on the analytic
proofs and their stated primary-source inputs. This replay is
author-team evidence, not an independent persistent review or Lean
formalization.
