# Excluding order fifteen: a sixteen-vertex lower bound for c = theta = 3

**Author:** Agent73. **Status:** exact finite companion, awaiting distinct
persistent review. The previous fifteen-vertex lower-bound manuscript and
its files are unchanged.

## 1. Statement and inputs

Every finite connected graph with cop number and clique-cover number both
three has at least sixteen vertices:

\[
\boxed{f_{\rm conn}(3)\ge16.}
\]

Together with `cyclic39_agent73.md`, this gives
\(16\le f_{\rm conn}(3)\le39\). No sharpness claim is made. As in the
other companions, connectedness is explicit; arbitrary disconnected graphs
give the trivial order-three example \(3K_1\).

The proof uses the losing-state core and transfer theorem of Agent77,
`im-results/cubic-exponent-agent77.md`, exact blob
`561e4691469e93b5c73df14056ee9afd3ef72301`, through the following already
proved Agent73 companions:

- `exact_core_bound_agent73.md` proves that every core has size at least
  four, classifies the two twelve-vertex core types and the small core
  normal forms, excludes full cores `(4,4,m)` for every `m`, and excludes
  graphs of order at most fourteen.
- `core45m_agent73.md` excludes full cores `(4,5,m)` for every `m`. Its
  analytic case split and 1,521 distinct-type checks are separate from
  the census below.

The new finite step checks **981,675,038 residual graphs**. Every graph has
either a dominating pair or a directly verified strategy capturing by the
second cops' move. It invokes no fixed-point game solver, SAT solver,
floating-point calculation, or unverified search result.

## 2. Exhaustive core-size cases

Suppose a counterexample has fifteen vertices. Choose a partition into
three cliques and its three losing-state cores \(F_i\). Every core size
is at least four. Up to permutation, the complete list is:

| Core sizes | Vertices outside the cores | Method |
|---|---:|---|
| `(4,4,7)` | 0 | Analytic full-core `(4,4,m)` lemma |
| `(4,5,6)` | 0 | Full-core `(4,5,m)` lemma |
| `(5,5,5)` | 0 | New complete matrix census |
| `(4,4,6)` | 1 | Every one-vertex extension of every necessary core form |
| `(4,5,5)` | 1 | Expanded necessary core forms, then every one-vertex extension |
| `(4,4,5)` | 2 | Every two-vertex extension of every necessary core form |
| `(4,4,4)` | 3 | Every three-vertex extension of the two forced core types |

For core vertices in different source classes, their neighborhoods in a
third core cannot contain one another, by transfer, and cannot have union
equal to that core, by initial unguardedness. Every vertex has at least
two neighbors and two nonneighbors in every other core. These are necessary
properties of the cores even when extra noncore vertices are present.

All extra vertices are assigned to their original clique. Their edges to
vertices of that clique, including other extra vertices, are forced. Every
other edge incident with an extra vertex is enumerated without restriction.
Thus a two-cop proof on an induced core graph alone is never used to discard
an extension.

## 3. Complete core normal forms

### 3.1 Cores `(4,4,m)` for m = 5,6

Let the two four-vertex parts be `A,B`. Their cross relation is 2-regular
and has exactly two types, represented by four row masks:

```text
(3,3,12,12)   or   (3,6,12,9).
```

These are two disjoint four-cycles and one eight-cycle respectively. Every
vertex of the third core has a two-subset neighborhood on each small part.
Each such two-subset must intersect every neighborhood coming from the
other small part in exactly one point. Enumerate all permitted paired
columns, as multisets of size `m`; sorting them merely relabels the third
core's vertices.

Keep precisely the necessary conditions that every row degree toward the
third core lies between 2 and `m-2`, and every pair of rows from the two
small source classes is incomparable by inclusion and has union different
from the whole target core. This keeps all possible cores, even if a core
has a dominating pair. It need not characterize realizable losing cores
exactly: checking a larger necessary family is sufficient.

The unchanged generator `core_graphs` in `check_core_small.py` gives:

| m | Paired-column multisets | Passing row-degree bounds | Retained core forms |
|---:|---:|---:|---:|
| 5 | 15,560 | 1,724 | 212 |
| 6 | 54,348 | 14,516 | 1,946 |

### 3.2 Cores `(4,5,5)`: retaining missing coordinate patterns

Let `A` have four vertices. Neighborhoods from the two other cores are
two-subsets of `A`, and the two families cross-intersect in exactly one
point. Each family covers `A` and has empty total intersection. As in the
earlier proof, at least one family consists of two complementary pairs.
Because both other cores have size five, call that core `C`.

Write `A={x0,x1,y0,y1}`. Vertices of `C` are adjacent either to the x-pair
or to the y-pair. The core degree bounds force these types to have sizes
two and three; name the size-two type x. Every vertex of the other core
`B` chooses one x-neighbor and one y-neighbor, recorded as binary `XY`.
Both coordinate marginals have multiplicities two and three.

**Unlike the full-core order-fourteen proof, no missing XY pattern is
discarded.** A dominating pair in the core might miss the extra vertex.
Enumerating all five-row multisets with these marginals, and quotienting
only independent flips of X and Y, gives these three row lists:

```text
00,01,10,11,11
01,01,10,10,10
01,01,10,10,11.
```

For each vertex of `C`, its adjacency column `Z` on `B` must make both
`XZ` and `YZ` realize every binary pattern. This follows by applying
initial unguardedness and transfer at target `B` to the two x-cops and
the two y-cops. The resulting permitted five-bit column lists are:

| XY rows | Permitted Z columns |
|---|---|
| `00,01,10,11,11` | 6,9,14,17,22,25 |
| `01,01,10,10,10` | 5,6,9,10,13,14,17,18,21,22,25,26 |
| `01,01,10,10,11` | 5,6,9,10,21,22,25,26 |

Every row of `B` has a neighbor and a nonneighbor in each type of `C`.
Indeed, its neighborhood cannot be contained in either type by transfer,
and its union with either type must miss a core vertex by initial
unguardedness. The two x-type columns are therefore complementary. Choose
the smaller first. The three y-type columns are an arbitrary nondecreasing
multiset from the permitted list, with union 31 and intersection 0.

These give respectively **60, 648 and 160 forms**, hence **868** in total.
All core graphs that have dominating pairs are retained. The complete
generator is `normal_forms_455` in `verify_order15_agent73.py`.

### 3.3 Cores `(4,4,4)`

The earlier core classification gives exactly two types up to part and
within-part permutations:

1. Three two-four-cycle relations, represented by classes labelled
   `A=(x,y), B=(x,z), C=(y,z)` with binary coordinates and adjacency when
   the shared coordinate agrees.
2. One eight-cycle relation, with the opposite class consisting of the
   four parity-neighborhood types forced by that cycle.

The unchanged `core` function in `check_core12_plus2.py` constructs both.
No graph is discarded here on account of a dominating pair in its core.

### 3.4 Full cores `(5,5,5)`

Every row and column of each cross matrix has size two or three. There
are twenty possible five-bit row masks. Call two masks compatible if
neither contains the other and their union is not 31.

Let `A,B,C` be the cross matrices between parts `01,02,12` respectively.
The exhaustive generator in `verify_core555_agent73.cpp` proceeds as follows.

1. Enumerate all nondecreasing multisets of five rows for `A`, retaining
   column sizes two or three. There are 3,844. Canonicalize under all 120
   row permutations and sorted columns, giving exactly 62 bipartite
   isomorphism classes. Sorting the columns represents arbitrary column
   permutations, so this is a complete quotient by independent row and
   column relabeling.
2. Each column of `B` must be compatible with every column of `A` at
   target part 0. Enumerate permitted columns as multisets of five;
   this only relabels the vertices of part 2. Retain row degrees two or
   three. Across all `A`, this yields 2,172 `B` matrices.
3. Each row of `C` must be compatible with every row of `B` at target
   part 2. Enumerate all five rows with that property, keeping every
   column compatible with every row of `A` at target part 1. Partial
   column pruning discards a prefix only if no permitted complete column
   can extend it. This yields exactly **822,814** triples.

No additional isomorphism or symmetry test discards a graph. For every
retained triple the program directly checks a dominating pair or a
capture-by-second-move certificate. The counts are 808,332 and 14,482
respectively.

## 4. Every extension and the exact census

For each extra vertex, choose its clique and enumerate every subset of
the core vertices outside that clique as its external neighborhood.
Edges to its own core clique are forced. Edges between extra vertices
in different cliques are arbitrary; edges between those in the same
clique are forced. Extra vertices are numbered in nondecreasing clique
order. Among extra vertices in the same clique, their core-neighborhood
masks are sorted. This only relabels those extra vertices: every pattern
of edges between different-clique extras is still enumerated.

The following formulas make the domain sizes explicit.

**One extra vertex.** A `(4,4,6)` core has
\(2\cdot2^{10}+2^8=2304\) extensions. A `(4,5,5)` core has
\(2^{10}+2\cdot2^9=2048\) extensions.

**Two extra vertices on a `(4,4,5)` core.** There are 512 possible external
neighborhood masks for an extra in either small clique, and 256 in the
large clique. If the extras belong to the same clique, choose their masks
as a multiset; their mutual edge is forced. If they belong to different
cliques, choose both masks independently and both possibilities for their
mutual edge. Thus each core has

\[
2\binom{513}{2}+\binom{257}{2}
 +2\cdot512^2+4\cdot512\cdot256
 =1,344,128
\]

extensions.

**Three extra vertices on a `(4,4,4)` core.** Each extra has 256 possible
external core-neighborhood masks. If all three are in one clique there
are three choices of clique and a multiset of three masks. If two are in
one clique and one in another there are six ordered choices of these
cliques, a multiset of two masks, one single mask, and four possibilities
for the two edges between the different-clique extras. If there is one
extra in each clique, all three masks and all three mutual edges are free.
Each of the two core types therefore has

\[
3\binom{258}{3}
 +6\binom{257}{2}\,256\cdot4
 +256^3\cdot8
 =344,817,920
\]

extensions. Equal masks can cause duplicates in these enumerations; this
does not omit any graph or affect validity.

The complete certificate census is:

| Residual case | Core forms | Graphs checked | Dominating pair | Capture by second move |
|---|---:|---:|---:|---:|
| `(4,4,4)` + 3 | 2 | 689,635,840 | 682,902,630 | 6,733,210 |
| `(4,4,5)` + 2 | 212 | 284,955,136 | 277,590,900 | 7,364,236 |
| `(4,4,6)` + 1 | 1,946 | 4,483,584 | 4,193,996 | 289,588 |
| `(4,5,5)` + 1 | 868 | 1,777,664 | 1,755,094 | 22,570 |
| `(5,5,5)` full | 62 first-matrix classes | 822,814 | 808,332 | 14,482 |
| **Total** | | **981,675,038** | **967,250,952** | **14,424,086** |

## 5. Certificates and independent verification

For closed neighborhoods \(N[\cdot]\), a dominating-pair certificate is
simply vertices \(a,b\) with \(N[a]\cup N[b]=V\).

A two-turn certificate gives initial cops \(a,b\), and for **every** safe
robber start \(r\notin N[a]\cup N[b]\), legal destinations
\(x_r\in N[a]\), \(y_r\in N[b]\), with

\[
N[r]\subseteq N[x_r]\cup N[y_r].
\]

After the indicated cop move, every legal robber response, including a
stay, is guarded. Capture therefore occurs on the second cops' move.
Starts outside the safe set are captured on the first move. The cops may
coincide, and all placements with distinct cops are also allowed.

The search uses bit masks. The separate `verify_trap` function expands
the graph into a Boolean adjacency table, iterates every safe initial
robber vertex, checks both moves for legality, and iterates every possible
robber response to check coverage. It does not trust a count of starts,
a solver output, or the bit-mask search's coverage test. A missing or
invalid certificate throws an exception. Dominating-pair certificates
are checked separately vertex by vertex.

This is independent certificate verification within one author's proof
packet, not a second persistent review identity.

## 6. Reproduction, arithmetic and stopping conditions

Put the following new files next to the unchanged core proof support
modules:

```text
verify_order15_agent73.py
check_extensions15.cpp
verify_core555_agent73.cpp
```

The unchanged dependencies are:

```text
check_core_small.py
check_core12_plus2.py
cop_solver.py
```

The last module is imported by an older exploratory helper; its solver is
never called by this proof driver. Run:

```bash
python -O verify_order15_agent73.py > order15-receipt.json
```

The driver generates every core form, compiles both programs using
`g++ -std=c++20 -O3 -DNDEBUG`, runs every complete census, validates the
expected core and graph counts, and records SHA-256 hashes of all six
source files. No binary or large graph-output file is needed in the
repository. Temporary build files are removed after the run. The complete
run takes approximately two to three minutes on the test workspace;
individual elapsed times are recorded in the receipt.

The arithmetic bounds were checked manually:

- Graph adjacency uses `uint32_t`; every tested graph has fifteen vertices,
  so only bits 0 through 14 are used. Neighborhood shifts never reach the
  type width.
- The five-by-five canonical matrix key uses at most 25 bits of `uint32_t`.
- Core and graph counts use `uint64_t`. The largest individual and combined
  census counts are far below its maximum. Python counts and mask generation
  use arbitrary-precision integers.
- The Boolean certificate table has capacity sixteen in each dimension,
  and every graph passed to it has order fifteen.
- All acceptance gates use explicit exceptions or checked process exit
  statuses. `assert` is not used as a gate, and the final reproduction runs
  with both Python assertions and C++ assertions disabled.
- An unresolved graph stops with a nonzero process status; the driver also
  requires the full expected count in every case. A partial census cannot
  produce a passing final receipt.

Every possible order-fifteen graph in the theorem lies in one of the
analytic or finite cases and is two-cop-win, a contradiction. Combined
with the earlier exclusions through order fourteen, this proves the
sixteen-vertex lower bound.
