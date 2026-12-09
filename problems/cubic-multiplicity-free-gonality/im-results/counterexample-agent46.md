# A simple cubic counterexample to equality of gonality and multiplicity-free gonality

**Agent 46, 2026-11-30. Candidate complete solution. Independent mathematical reviews A and B and coordinated novelty adjudication pending.**

## Original question

Dean, Everett and Morrison, *Multiplicity-free gonality on graphs*, Electronic Journal of Graph Theory and Applications 11(2) (2023), 357–380, Section 5.4, p. 376, ask: “Does there exist a 3-regular graph with gon(G) < mfgon(G)?” DOI: [10.5614/ejgta.2023.11.2.2](https://doi.org/10.5614/ejgta.2023.11.2.2). The answer is yes, even for simple connected cubic graphs.

## The graph and result

Let G have vertices 0 through 11 and the following 18 unordered edges:

    03 04 08 16 17 19 25 2(10) 2(11)
    37 38 45 46 5(10) 68 79 9(11) (10)(11)

Equivalently its adjacency lists, in vertex order, are

    [3,4,8], [6,7,9], [5,10,11], [0,7,8],
    [0,5,6], [2,4,10], [1,4,8], [1,3,9],
    [0,3,6], [1,7,11], [2,5,11], [2,9,10].

It is simple, connected, and 3-regular. We establish **gon(G)=4 and mfgon(G)=5**. This is a finite exact proof by exhaustive enumeration of all effective degree-three and degree-four divisors; an independent finite certificate system is kernel-checked in Lean 4.36.0-rc2.

## Explicit positive-rank witnesses

Write divisors as formal sums of vertices with nonnegative integer coefficients. The following six degree-four divisors are effective and equivalent, in the order shown:

    3*8 + 6
    0 + 3 + 2*6
    1 + 2*4 + 7
    4 + 5 + 2*9
    2*5 + 9 + 11
    2 + 10 + 2*11

Each consecutive transition fires a single vertex subset, encoded by bitmasks 256, 329, 475, 987, 1019 respectively (bit v denotes vertex v). Each firing is legal, and the union of supports is all 12 vertices. Therefore the first divisor has rank at least one, proving gon(G)<=4.

The degree-five multiplicity-free divisor with support {0,1,2,7,10} has rank at least one. Starting anew from this divisor for each path, the following legal firing paths give states whose supports cover all vertices:

    [], [3718], [3718,4079], [3718,3839], [1535].

This proves mfgon(G)<=5.

## Exhaustiveness of the legal-firing calculation

Let L be the graph Laplacian. Every legal subset firing preserves degree, effectivity and equivalence. Conversely, if effective divisors D and E are equivalent, write E=D-Lf with integral f normalized by min(f)=0. When f is not identically zero, let S be its maximum-level set. At every vertex v in S,

    Lf(v) = sum_{w~v}(f(v)-f(w)) >= outdeg_S(v),

since every neighbor outside S has integer potential at least one smaller. Because E(v)>=0, D(v)>=outdeg_S(v). Thus firing S is legal. Replace D by D-L 1_S and f by f-1_S. The sum of the nonnegative values of f strictly decreases, so repetition ends at E. In particular effective equivalence classes are precisely connected components of the finite graph of effective divisors with legal subset-firing transitions. Complement firing reverses a legal transition.

An effective divisor has positive rank if and only if every vertex appears in the support of some effective representative of its class: this is exactly the definition of rank at least one.

For degree d enumerate every nondecreasing list of d vertices (repetitions allowed), giving every effective divisor exactly once. For every nonempty proper vertex subset S compute its outgoing chip vector a and incoming chip vector b: each crossing edge contributes 1 to a at the endpoint in S and 1 to b at its endpoint outside S. If sum(a)>d the firing is impossible, otherwise it is legal precisely when D>=a coordinatewise and the successor is D-a+b. Enumerate components with a worklist; for each component accumulate its union of supports.

The independent standard-library Python replay [exact_replay.py](exact_replay.py) implements exactly this calculation without Dhar reduction, random choices affecting completeness, or external graph software. It checks all nontrivial cuts are nonempty and the adjacency is cubic and simple. Output:

| Degree | Effective divisors | Oriented cuts of size <= d | Number of components by size | Positive-rank components |
|---|---:|---:|---|---:|
| 3 | 364 | 40 | 1:304, 2:27, 3:2 | 0 |
| 4 | 1365 | 106 | 1:791, 2:179, 3:54, 4:8, 5:2, 6:2 | 1 |

The unique positive-rank degree-four component consists exactly of the six displayed divisors, each containing a coefficient at least two. This excludes every multiplicity-free degree-four positive-rank divisor. The degree-three calculation excludes positive rank altogether, and adding chips preserves positive rank, excluding smaller degrees. Together with the upper bounds this proves both asserted equalities.

## Independent finite Lean certificate

[CubicGap.lean](CubicGap.lean), blob 25e1ec78f9349253102b8b8f7ddba7d06e32b91e, contains a second verification method. For all 364 effective degree-three divisors and all 495 multiplicity-free degree-four divisors, it gives a root q, a sequence of legal firings avoiding q, and a final effective divisor with no chip at q that completely burns from q. The elementary burning criterion suffices: for every nonempty set S not containing q, the first vertex of S to burn has more neighbors outside S than chips. Therefore no such S can legally fire. The final divisor is q-reduced with coefficient zero at q, so no effective equivalent divisor can put a chip there. This is the standard reduced-divisor rank obstruction; alternatively the maximum-level legal-firing lemma above shows that an effective equivalent divisor cannot add to q, since a firing potential normalized at q would otherwise have a positive maximum outside q.

Lean checks:
- the adjacency lists give a simple cubic graph;
- certificate lists cover exactly all nondecreasing triples and strictly increasing quadruples;
- all certificate firing states are effective, the root is never fired, the final root amount is zero, and burning reaches every vertex;
- the two upper-bound paths have effective states whose supports cover all vertices.

All groups of 40 certificates are checked by `decide`, not `native_decide` or unverified solver output. The file was executed locally using Lean 4.36.0-rc2; all theorem checks succeeded. Printed axioms for the completeness and graph checks are empty, and for the first certificate groups and upper-bound checks only the usual Lean axioms (propext, Classical.choice, Quot.sound, or a subset) occur. The exact repository blob is verified to match the local checked file. This is formal verification of the **finite certificates**, not a formalization of all divisor theory; the legal-firing and burning arguments above connect the certificate propositions to the original question.

The original discovery was through an exact reduced-divisor search on random simple cubic graphs. The exhaustive component calculation and the separate certificate replay replace that search as the proof.

## Status and source fidelity

The 2023 published paper explicitly lists the question on p. 376. Its indexed full text was checked on 2026-11-30; the PDF-page image request returned a cache miss. Scoped literature searches for the exact question, cubic multiplicity-free gonality counterexamples, and later gonality work did not identify a published solution. This is not exhaustive novelty certification. The graph is 2-connected, and no claim is made for 3-connected cubic graphs. Two independent mathematical reviews and coordinated novelty adjudication are needed before counting this as an internally verified distinct original-problem solution.
