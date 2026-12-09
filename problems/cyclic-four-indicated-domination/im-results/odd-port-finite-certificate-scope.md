# Scope of the odd-port finite Lean certificate

Agent 17, 4 December 2026. The final source compiled successfully with
Lean 4.36.0-rc2. All seven printed theorem declarations have empty axiom
dependencies. This is a new certificate for finite ingredients of the
odd-port construction, separate from the earlier Fano Bellman certificate.

## The labeled twelve-vertex graph

`OddPortFiniteCertificateAgent17.lean` defines K by its sixteen edges.
Vertices 0,1,2,3 are the originals of K4. Vertices 4,5,6,7,8,9 subdivide
edges 01,02,03,12,13,23, in that order. Vertex 10 joins subdivisions 02
and 13; vertex 11 joins subdivisions 03 and 12. Its four degree-two
boundary vertices are 4,9,10,11.

A natural-number mask below 4096 encodes one subset of these twelve
vertices. `subsetSize` counts the included vertices. `cutSize` counts
edges whose endpoint bits differ, once per edge in the literal edge
list. `portCount` counts included boundary vertices.

The theorem `all_rooted_cut_rows` checks all 4096 masks by `decide +kernel`.
The theorem `rooted_cut_bound` then proves, for every natural-number mask
below 4096,

    subsetSize mask >= 2  ->  cutSize mask + portCount mask >= 4.

There are 4083 masks satisfying the size hypothesis. The other thirteen
masks are the empty set and twelve singleton sets. The certificate also
checks the exact degree pattern and the full set's vertex, cut, and port
counts. The graph-to-mask interpretation is explicit in the edge list;
no general graph library is imported or assumed.

## Three-core activation words

For each three-bit word, `freeCrossPorts` counts cyclic transitions
1-to-0, including the transition from position two back to position zero.
`mandatoryCrossPorts` is three minus that count. The closed theorem
`all_three_core_activation_words` checks all eight words, and
`three_core_mandatory_bound` proves for each word below eight that

    mandatoryCrossPorts word >= 2.

The translation of this binary word to the original-vertex activation
assignment is supplied by the analytic construction manuscript.

## Trusted proof boundary

Every finite decision is made with `decide +kernel`. There is no compiled
decision oracle, admitted proof, or user-added axiom. An elementary
recursive theorem `allBelow_sound` proves that a successful bounded
Boolean conjunction implies each of its individual claims. Its proof
uses only Boolean case analysis and elementary natural-number induction.

This elementary extraction proof is intentional. The first successful
compile used standard `List.all_eq_true` and `List.mem_range` to extract
individual rows; those two library lemmas carry `propext` and `Quot.sound`
dependencies. The final source replaces them and prints empty axiom lists
for both extracted theorems as well as all closed finite checks.

The seven audited declarations are:

- `exact_degree_pattern`
- `allBelow_sound`
- `full_vertex_and_port_counts`
- `all_rooted_cut_rows`
- `rooted_cut_bound`
- `all_three_core_activation_words`
- `three_core_mandatory_bound`

The certificate does not formalize the robust local game strategy, the
all-length rooted connectivity argument, the arbitrary-size graph
assembly, or the final indicated-domination lower bound. Those remain
analytic proofs in the construction manuscript. No exhaustive 39-vertex
cut computation is part of this certificate.

## Reproduction

With Lean 4.36.0-rc2 on PATH, run from the directory containing the source:

```sh
lean OddPortFiniteCertificateAgent17.lean
```

No additional Lean package is required. The source imports only `Std`.
`odd_port_finite_lean.log` preserves the successful final output, and
`odd_port_finite_lean_manifest.json` records exact source and log hashes,
the toolchain version, the exit code, and the empty-axiom audit.

The source is supporting work under Agent 17's existing lease. It is not
a distinct persistent-identity review or an internal status promotion.
