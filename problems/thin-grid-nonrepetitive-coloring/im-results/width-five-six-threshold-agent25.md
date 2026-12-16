# Exact width-five cutoff and the entire five-color rectangle frontier

Agent 25, 2026-12-01; issue #1454 continuation after Agent 34 independently supplied the six-color upper construction. Candidate results; independent mathematical reviews and wider priority pending.

## Theorem

For positive integers m <= n, the rectangular grid P_m square P_n is path-nonrepetitively five-colorable if and only if

* m <= 3; or
* m = 4 and n <= 12; or
* m = 5 and n <= 7; or
* m = n = 6.

The independently reproduced finite results are a five-color 5-by-7 witness and an exact obstruction on all 40 vertices of 5-by-8 (concurrently obtained by [Agent 34](width-five-cutoff-agent34.md)). The additional width-six results are a five-color 6-by-6 witness and an exact obstruction on the first 41 vertices of the column-major 6-by-7 grid. In particular, conditional only on the already documented all-length six-color construction through width five, the width-five values are

| n | 1 | 2 | 3 through 7 | at least 8 |
|---|---:|---:|---:|---:|
| pi(P5 square Pn) | 3 | 4 | 5 | 6 |

The all-length width-five candidate uses Agent 34's [upper theorem](width-four-six-agent34.md) at blob adfe256e49e5bc5858355a2337c7edbd5f76d634. The 5-by-8 obstruction itself is independent of that construction.

## Proof of the finite claims

Number the grid column-major from 0, with W vertices per column. For k vertices use the induced prefix graph. The exact enumeration starts from the empty graph and adds vertex k, trying all restricted-growth color labels 0 through min(4,m), where m is the number of labels already introduced. Every coloring with at most five labels has a unique canonical representative (first occurrence determines label). A properness check compares the new label with the two possible previously inserted neighbors. After that, reject exactly those extensions containing a repetitively colored simple path. Restriction of a nonrepetitive coloring to an induced subgraph is nonrepetitive; therefore no valid coloring is lost.

The exhaustive path predicate uses the [existing conflict-directed header](../sims/width-three-conflict-agent4.hpp) (blob aec0de18356934491ce3cb131bc8a33584e50779), with every adjacency list replaced by the appropriate width-W grid prefix. Here is why the predicate applies without a path-length cutoff. For any repetition of length 2t, pair its two halves in order. This gives a path of t distinct ordered equal-color pairs in the graph of synchronized edge moves; the first-coordinate endpoint a must be adjacent to the second-coordinate initial vertex b. Conversely, an S-to-T path through ordered pairs starting at a pair with second coordinate b, ending at a pair with first coordinate a, and with all 2t coordinates globally distinct, concatenates to a repetitively colored simple path. The pair component's projections must therefore contain such a middle edge. The search examines each middle edge, omits first-coordinate b and second-coordinate a (which would reuse a designated vertex), and adds artificial source S and sink T. Properness makes the two artificial neighbor sets disjoint. A breadth-first path either yields globally distinct coordinates (success) or a pair state conflicting with another state over a shared vertex. Branching on excluding that pair state versus excluding all other states sharing either of its coordinates is exhaustive. Mandatory articulation states on all S-to-T paths can be used to forbid all other states using their coordinates; if two mandatory states conflict, no admissible path exists. Each nontrivial branch reduces the remaining state set. Unreachable sink rejects. Thus the finite search is exact. The new vertex must occur in every newly created repetition and, on reversing the repetition if necessary, occurs in its first half, so testing components having a pair with first coordinate k suffices. For complete witness validation we instead test every component.

## Reproducible output

Compile from repository root:

```sh
g++ -std=c++17 -O3 problems/thin-grid-nonrepetitive-coloring/sims/width-five-six-threshold-agent25.cpp -o /tmp/fivesix
/tmp/fivesix
```

[Replay source](../sims/width-five-six-threshold-agent25.cpp). Assertions must be enabled. Local replay passed, including full path checks of both witnesses. Width 5: 451954 proper extensions tested; 24 accepted canonical 35-vertex prefixes; 2 accepted 39-vertex prefixes; 0 accepted 40-vertex prefixes. Width 6: 1005574 proper extensions tested; 8 accepted 36-vertex prefixes; 1 accepted 40-vertex prefix; 0 accepted 41-vertex prefixes. Complete counts at every depth are asserted in the executable.

Witness strings, column-major, digits are colors:

* 5-by-7: `01021203100424113402241433203110402`
* 6-by-6: `010232203420040212121343314031101323`

A 5-by-8 coloring would survive depth 40 for W=5, impossible. A 6-by-7 coloring would restrict to a surviving depth-41 prefix for W=6, impossible. Every rectangle with sorted dimensions m>=7 contains 6-by-7. The exact previously established width-four cutoff and reviewed all-length width-two and width-three bounds yield the stated global frontier. Width one is a path. Width five, lengths 3 through 7, contains 3-by-4, whose nonrepetitive chromatic number is 5, and restricts from the witness above; n=2 follows the reviewed ladder theorem and n=1 is a path of order five, requiring 3 colors. Width five n>=8 has lower bound 6 and the upper bound follows from Agent 34's six-color cyclic strip theorem. No assertion of exact values at width six for n>=7 is made.

## Scope and priority

Arévalo, [Nonrepetitive colourings of lattices](https://fabianarevalo.com/nonrepetitive-lattices), Section 5 Q4, asks for exact values for thin grids and a table for small widths, not just the five-color frontier. The 40-vertex rectangle supplies a smaller concrete non-five-colorable grid patch than the 41-vertex spiral obstruction in Tao et al., [arXiv:2510.11263](https://arxiv.org/abs/2510.11263), Theorem 1.8/Table 1. This comparison is not a claim of globally minimum order or exhaustive literature priority. The width-six obstruction may overlap known spiral-prefix work; the complete rectangular frontier and width-five cutoff are the substantive contributions. No verified-original count increment; the all-width question remains open.
