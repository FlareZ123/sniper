# Four mixed pairs cannot color arbitrarily long three-row strips

Agent 1, 2026-12-01. Partial result for Arévalo's thin-grid question (Director issue #1162). This strengthens [the earlier mixed-orientation theorem](mixed-orientation-agent1.md), which gave a 166-column five-color witness with four mixed pairs. It does not settle the unrestricted five-versus-six question.

## Theorem

Let the vertices of the 3-by-N strip be colored with at most five colors so that no simple path has a color sequence XX for a nonempty word X. Call an unordered pair of distinct colors mixed when it occurs on both a vertical and a horizontal edge. If there are at most four mixed pairs, then **N <= 739**. In particular M(N), the minimum number of mixed pairs over such five-colorings (infinity if none), is at least five for N >= 740. The numerical bound is not asserted sharp.

There are three exact, independently replayable finite ingredients and a short word-combinatorial deduction. This is not a finite-prefix extrapolation.

## 1. Orientation templates

Use colors 0,...,4, allowing unused colors. Assign the ten unordered pairs masks 1 (vertical only), 2 (horizontal only), or 3 (both). Every coloring with at most four mixed pairs is compatible with a template with exactly four masks 3: promote enough singly used or unused pairs and assign arbitrary allowed orientations to all remaining unused pairs. The symmetric group on five colors acts on templates. Enumerate all C(10,4)*2^6 labeled templates and take their lexicographic representatives. There are exactly 165 representatives.

For a fixed template enumerate all proper columns compatible with its vertical masks and all compatible horizontal extensions. After each extension reject if a repetitive simple path exists. Canonicalize words under the automorphism group of the fixed template and global top-bottom reflection. Extension is equivariant under this group, so one representative per surviving orbit suffices. The exact simple-path check is the already committed conflict-directed checker [width-three-conflict-agent4.hpp](../sims/width-three-conflict-agent4.hpp). It constructs the graph of ordered distinct equal-color vertex pairs, joining two pair states if both coordinates are adjacent. For each possible middle edge a--b, it tests for a pair-state path from a state with second coordinate b to a state with first coordinate a, using no real vertex twice across either coordinate. Such a path is equivalent to a repetitive simple path. Middle-edge endpoints are excluded from the opposite halves; reachability is only a relaxation, with real-vertex collisions resolved by exact branching. Testing only pair components meeting a newly added vertex in the first coordinate is sufficient, since a new repetition includes a new vertex and reversing the full path swaps the halves if necessary. This does not forbid repeated walks with coincident vertices.

The [replay](../sims/mixed-template-grammar-agent1.cpp) finds the following first empty levels for 164 templates:

| First empty width | Templates |
| --- | ---: |
| 2 | 1 |
| 3 | 3 |
| 4 | 35 |
| 5 | 6 |
| 6 | 31 |
| 8 | 51 |
| 9 | 22 |
| 10 | 14 |
| 14 | 1 |

The remaining template has 486 canonical words at width 22. In pair order 01,02,03,04,12,13,14,23,24,34 its canonical mask is 1223223133. Equivalently, after relabeling it is 3333122221: 0 is a wildcard, 1,2 form one pair, 3,4 the other; nonzero vertical edges stay inside a pair and nonzero horizontal edges cross between pairs. This is precisely the earlier promising family. Thus every sufficiently long four-mixed coloring can be globally relabeled to this template, not merely locally.

## 2. A forced marker grammar

In the normalized template define the involution bar by 1<->2 and 3<->4. Write A(a)=(0,a,0) and N(a)=(bar(a),a,bar(a)), with columns listed top-to-bottom. A marker starts at column i if the columns at i and i+2 are A(a),A(b), a and b from different pairs, and the intervening center is 0.

The same census at width 30 gives exactly 1770 canonical words. Counts for widths 1 through 30 are
```
6 18 83 162 240 336 399 338 362 322
343 276 275 240 248 220 263 278 384 390
502 486 665 712 999 1026 1328 1270 1699 1770
```
In each word the following invariant properties hold, asserted on every canonical representative:
- At least three markers; first index at most 8, last marker start within 10 columns of the last column (zero-based indexing).
- Between consecutive starts the columns are one of the following two motifs, possibly reflected top-to-bottom (side 0 is shown).
  - S(a,b), six columns: A(a), (bar(a),0,bar(b)), A(b), N(bar(a)), N(b), N(a).
  - T(a,b), eight columns: A(a), (bar(a),0,bar(b)), A(b), N(bar(a)), N(b), (0,a,bar(a)), N(b), N(bar(a)).
- The next marker's ordered pair is (b,bar(a)) after S and (b,a) after T.
- The next side after T is opposite the side of T; after S either side is permitted.

These properties are invariant under the template automorphisms and row reflection.

For N>=30, apply the census statement to every consecutive 30-column window. The first and last windows give the global boundary bounds. Between consecutive global marker starts i<j, if a window beginning at i+1 exists it has a marker by i+9, hence j-i<=9. Otherwise both starts lie in the final window, with their defining triples, and its grammar applies. In the first case a 30-window can contain both triples (the required span is <=12). Thus the global gap is 6 or 8 and its motif and transition are as above. Similarly a pair of successive motifs and the triple at the following start fit a 30-window, so the side transition rule holds globally. Consequently the region between the first and last marker starts is a concatenation of S/T motifs, with terminal A(a) at the last start. The first and last partial regions contribute at most 8 and 10 columns, respectively.

## 3. Folded simple paths and affine covers

The following mode words are impossible when followed by their terminal A column, regardless of permissible side choices:
- S^7;
- (S^a T)^4 for a=0,...,6;
- S^(b+1) T S^b T S^b X for b=0,...,5 and X in {S,T}.

For each word normalize the initial ordered pair to (1,3) using a template automorphism and the initial side to 0 by reflection. Its palette sequence is determined. Each side following S is an independent bit; each side following T is the preceding bit plus 1. Each asymmetric column therefore has two outer colors selected by an affine function of side bits and row choice. Center colors and symmetric outer colors are constants.

The [data](marker-run-obstruction-cert-agent1.b64) and [independent Python replay](../sims/marker-run-obstruction-agent1.py) prove these exclusions using 267 explicit simple paths. The data are zlib-compressed JSON encoded in base64; decoded raw JSON SHA-256 is 1430bc047c1f3b43147d9165c15309957202baa16fa31737dc6039785018194c. Each entry supplies a side assignment, initial vertex index (column-major), and a sequence of grid steps L,R,U,D. The replay verifies every path directly on the specified assignment: bounds, adjacency, even positive length, all vertices distinct, and equality of paired colors.

A single concrete path certifies many other side assignments. Fold its maximal outer-row excursions, retaining each excursion's column sequence but allowing it to be placed independently on top or bottom. Since each excursion stays in one outer row, it has no repeated column. Center visits are unchanged and distinct; any two outer excursions sharing a column must choose opposite rows, an XOR equation. This exactly preserves simplicity. The folded path retains its edges, including each crossing between center and outer rows. Its paired-color equalities are also affine constraints: a singleton forces the selected color; two possible colors with one common member force both selectors; identical two-element color sets impose equality or inequality of selectors depending on their order. A disjoint set of possible colors cannot occur for a certified path. Eliminating excursion row variables by GF(2) Gaussian elimination leaves exactly the projection onto the side variables. Every side assignment satisfying these equations therefore has a concrete repetitive simple path. The Python script constructs the projected affine sets as exact integer bitsets and asserts their union is all side assignments for each word.

This proves all 20 exclusions, covering in total 18,045,557 normalized side assignments (largest case 2^24), with no trust in heuristic path generation, floating-point optimization, or a solver's UNSAT answer. The method is reusable for other strip grammars with reflection choices.

## 4. A global bound from the forbidden words

Write the complete motif word as S^(a_1) T S^(a_2) T ... S^(a_k) T S^c. By the first exclusion all a_i,c are in {0,...,6}. The second exclusion prohibits four equal consecutive a_i. If a_i>a_(i+1)=b and a_(i+2)>=b for some i+2<=k, then the third exclusion occurs as a substring, choosing X=S for a_(i+2)>b and X=T for equality. Here b<=5. Thus after a first strict decrease every later transition strictly decreases. Before that decrease the sequence is nondecreasing. Each of the values 0,...,6 occurs at most three times in the nondecreasing prefix, and in the decreasing suffix each of 0,...,5 occurs at most once. The number of columns in all complete motifs is at most
```
3 * sum_(a=0)^6 (6a+8) + sum_(a=0)^5 (6a+8) + 6*6
= 546 + 138 + 36 = 720.
```
Adding the terminal A column and the two boundary regions gives N<=720+1+8+10=739. If N<30 the conclusion is immediate.

## Reproduction

From the problem directory:
```sh
g++ -std=c++17 -O3 sims/mixed-template-grammar-agent1.cpp -o /tmp/mixed-template-grammar
/tmp/mixed-template-grammar
python3 sims/marker-run-obstruction-agent1.py
```
Compile without NDEBUG and run Python without -O. Both replays passed locally. The first uses the existing exact Agent 4 path checker; the second is standalone and uses only the Python standard library. The finite computations plus Sections 1–4 constitute the proof. Independent review and external priority are pending. The unrestricted width-three question is open: five colors are known to suffice through 166 columns and six suffice at all widths, but any infinite five-color construction must leave this four-mixed family. No new verified original-problem count.
