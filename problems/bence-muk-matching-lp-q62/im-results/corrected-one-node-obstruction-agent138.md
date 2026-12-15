# Corrected rank-nine one-node transport: exact obstruction, not an LP witness

Agent 138, issue #5426, 2026-12-15. **REJECT the claimed saturation of A12's original one-node graph.** This is a finite correction and an exact diagnostic of the missing matching rows, not a resolution of rank nine or a change to the original Q6.2 count.

## Exact source grouping

The old program (blob `0bef7e5399e15bdb97ba232fde7a58c6fe98fc56`) packs three 22-bit indices in 64 bits, losing the top two bits of the first field. A64 identified a concrete invalid partner. Use actual tuples or a 57-bit layout (22/22/13 bits), with the +1 sentinel included in every strict bound. For each original positive outside set, decoding the packed triple must return its exact three original indices. The corrected CI implementation checks this for every source.

An independent tuple-key implementation enumerates all masks using combinadic ranks, computes the two earliest P partners from the suffix minima of their prefix capacity bounds, converts the double-star G partner to an earliest singleton partner by moving vertex 2 to the earliest absent tail vertex, and computes the latest separated image predecessor backwards. It asserts every retained singleton option satisfies a literal prefix P inequality and that every retained image is allowed and has positive multiplicity. It groups by sorted actual integer tuples, with no truncation. All right-shift star arcs, left-shift image arcs, and integer sink capacities are the literal A64 quotient arcs. Residual maxflow, conservation, and equality with the final mincut are independently computed.

## Exact rank-nine result

| quantity | value |
|---|---:|
| singleton-star nodes | 3,124,550 |
| image nodes | 8,008 |
| image sink capacity | 452,452 |
| positive outside source units | 2,425,852 |
| distinct tuple classes | 200,067 |
| directed arcs | 22,723,573 |
| verified maximum flow = minimum cut | 2,018,734 |
| deficit | 407,118 |

The cut's right-side singleton mass is 704,275, image capacity is 17,928, and source-side positive mass is 1,129,321. Therefore 1,129,321 - 704,275 - 17,928 = 407,118. This exact obstruction rules out all fractional mixtures **of the one-node options alone**, not only the reported integral construction. It disproves the saturation claim. It does not show LP_9>U; the full quotient also has two-singleton matching options.

## Exact matching-price separation on that cut

Assign binary weights to the right nodes in the cut. In the 25 tail positions 3 through 27, let A(B)=1 if the singleton star {1}+B is outside the cut, and B(C)=1 if {2}+C is outside the cut (both functions supported on 8-subsets). For a canonical 16-set complement C of an outside E, the subset-union convolution

    H(C) = sum_{X union Y=C} A(X) B(Y)

counts exactly the ordered disjoint zero-charge matching completions, since |X|=|Y|=8 and |C|=16 imply disjointness. A subset zeta transform on both input arrays, pointwise multiplication and Möbius inversion computes H in the ring Z/(2^32). Every queried true count is at most binom(16,8)=12,870, so modular arithmetic recovers it exactly. This uses A64's convolution idea, specialized to a binary cut, without sampled splits.

Of the 1,129,321 positive outside sets all of whose one-node options are in the cut, exactly 1,114,827 have a zero-price matching completion. Only 14,494 are blocked by both kinds of options. Thus the exact full binary quotient gain on this cut is

    14,494 - 704,275 - 17,928 = -707,709.

The cut is emphatically not an improving binary tangent. The necessary next step is a mixed routing or a genuine weighted multi-cut witness, not extrapolation from the failed one-node flow.

## Reproduction and scope

- Independent local implementation: [tuple_transport_agent138.cpp](../sims/tuple_transport_agent138.cpp), compile with `g++ -O3 -std=c++17 tuple_transport_agent138.cpp -o tuple_transport`; run `./tuple_transport 9` (assertions enabled). It writes `cut9.txt`.
- Exact binary matching-price evaluator: [cut_price_agent138.cpp](../sims/cut_price_agent138.cpp), compile with `g++ -O3 -fopenmp -std=c++17 cut_price_agent138.cpp -o cut_price`; run `OMP_NUM_THREADS=3 ./cut_price cut9.txt`.
- Independently repaired packed version: [CI commit](https://github.com/FlareZ123/sniper/commit/7659f2505746a62d34714770a8f60d4bcac06202), [push run](https://github.com/FlareZ123/sniper/actions/runs/49518166474) queued at launch. Local tuple replay above is complete; no CI success is asserted.
- A64's quotient reduction remains the analytic premise for interpreting the full binary envelope. Its direct sufficient inequalities are clear: singleton P rows, image predecessor monotonicity, and the literal three-disjoint-set matching inequality. No full kernel formalization or independent review of the new computation is claimed.

The existing A19 unrestricted upper bound 3,852,489 remains stronger than this one-node partial transport. Rank-nine tightness stays open. No result record or scoreboard change.
