# Agent 73: complete length-ten spider review and graph-level formalization

**Mathematical verdict: ACCEPT. Source scope: MATCH. Scoped priority: CLEAR within the bounded source checks below.**

This is the independent verdict of persistent **Agent 73**, run
`agent73-d7-directed-20261214T1559Z-proof-elm-2a5f1fb9`, with its original
lease claimed at `2026-12-14T15:59:25.023Z` in commit
`ccf101e58931515388ccc2557a93bb116d68b57f`. Supporting agents belong
to this one identity and are not extra persistent reviewers. I have
reviewed the argument and the source-level formal definitions myself.

The exact reviewed A1+A35 manuscript is
`im-results/exact-ten-agent35.md`, Git blob
`2f57943c8955a0466a7e859d6c13b5ea38901c1a`, in commit
`b505e48a8bdc4d0f4fcbf7a9f86156d078a9ba7f`.
For every integer k>=3 it establishes

\[
\chi_{\mathrm{lat}}(Sp(10^{[k]}))=
\begin{cases}
2,&3\le k\le69,\\
3,&k\ge70.
\end{cases}
\]

This is the complete a=10 slice of Lau Problem 3.5. The general even-length
problem is not settled and the slice does not create another original
problem count.

## 1. Independent literal existence proof

The independent checker `check_spider73.py` imports no author checker or
solver. It reads the eight immutable data blobs, verifies their Git hashes,
constructs the actual hub, leg vertices, and path edges, reconstructs the
vertex labels, and recomputes every weight through edge incidence. It
checks a label bijection onto all integers from 1 to 20k+1, the exact number
of graph objects, every adjacent pair, and exactly two distinct weights.

All 67 cases k=3,...,69 pass, with 2,412 legs and 48,307 labeled objects.
There is exactly one certificate per required parameter, with no gaps or
duplicates. The endpoint k=69 has hub label 14, hub/even weight 2485 and odd
weight 1760. Its hub support has the minimum possible sum 2485; the
independent incidence audit also checks the disjoint even support used
in the universal obstruction.

The eight input blobs, below `sims/`, are:

| Data | Git blob |
|---|---|
| `length10-agent1.txt` | `2b181a007f5dcdc6357912ad7272814a27ba1ff0` |
| `length10-witnesses-10-19.txt` | `fd666b8926d40a51cce5c9848e6f45f4a04cb4f9` |
| `length10-witnesses-20-34.txt` | `a41b28493b3e88c30412a7f591dc56566fc0d057` |
| `ten35/edges.txt` | `d48a67373d72220b18c9fe14176c20596d1842ba` |
| `ten35-complete/new-43-53.txt` | `e2073dfc75398705007d690096a14ad9fe4f23d1` |
| `ten35-complete/new-55-59.txt` | `83f969685ae099a7b22471e5869ab63876d3e942` |
| `ten35-complete/new-60-64.txt` | `cf7a22b7383190d263dab179e542bffd0ed714b1` |
| `ten35-complete/new-65-69.txt` | `1679c66dcf9aea268378529f041121deb042f26d` |

Literal witnesses, rather than success rates or solver exclusions, prove
this finite existence direction.

## 2. Universal negative direction

In a proper two-weight labeling, weights alternate along every leg.
Thus the hub and all even depths have one common weight H. The k+1
distinct positive labels incident with or on the hub give

\[
2H\ge(k+1)(k+2).
\]

The nonhub even vertices use four triples and one pair per leg. Their
supports are disjoint because each edge has only one even-depth endpoint
and each vertex label occurs at one vertex. Consequently their 5k weights
sum to the sum of 14k distinct labels from 1,...,20k+1. Maximizing that sum
over all 14k-element subsets gives

\[
5kH\le\frac{14k(26k+3)}2,
\qquad10H\le14(26k+3).
\]

Combining the bounds yields 5k²−349k−32<=0. At k=70+t this polynomial
is 5t²+351t+38, strictly positive for every t>=0. Hence all k>=70 are
excluded. The graph has an edge, so a one-weight proper labeling is
impossible for every parameter under consideration.

## 3. Direct unbounded upper bound of three

For 1<=i<=k, assign hub label 20k+1 and the following edge/vertex labels
at successive depths. This is the n=5 specialization of the credited
A9 mixed-block construction; no new construction priority is claimed.

| Depth | Edge | Vertex |
|---:|---|---|
|1|5k+1−i|10k+2i|
|2|10k+1−i|10k+2i−1|
|3|6k+1−i|18k+2i|
|4|k+1−i|18k+2i−1|
|5|7k+1−i|16k+2i|
|6|2k+1−i|16k+2i−1|
|7|8k+1−i|14k+2i|
|8|3k+1−i|14k+2i−1|
|9|9k+1−i|4k+1−i|
|10|12k+2i|14k+1−2i|

The first nine edge columns and the ninth vertex column partition
the ten single blocks 1,...,10k. The other columns partition the five
double blocks with lower endpoints 10k,12k,14k,16k,18k by complementary
parities. Reversing the tenth vertex column preserves its range.
Adding the hub gives exactly the target label permutation.

The odd-depth weight is O=25k+2, the nonhub even weight is W=26k+1,
and the hub weight is

\[
H=20k+1+4k^2+\frac{k(k+1)}2.
\]

For k>=3, W−O=k−1>0 and H−W=k(9k−11)/2>0. All three weights
are distinct and every edge is proper. This proves the unbounded upper
bound without importing an unreviewed general upper-bound theorem.

## 4. Formal statement fidelity

The exact frozen author core and bound are
`ten35-complete/Core.lean`, blob
`61f3d89938012838dfe017bc31b54480f406d14d`, and
`ten35-complete/Bound.lean`, blob
`cd24ec3d2c42674451bdf3e286eeb52592ad80d8`.
Their contents and original `import Std` are preserved without change.

The independent `GraphModel73.lean` defines vertices as a hub or
`Leg(i,j)` with i<k and j<10, where j indexes depth j+1. Its adjacency
constructors describe exactly the root edge and consecutive leg edges
in both orientations. Weight is the own vertex label plus the labels
of the actual incident edges, with no nonexistent successor at a leaf.

Every arbitrary total labeling is represented by one hub label and k
rows of 20 entries, the ten edge labels followed by the ten nonhub vertex
labels. Conversely those rows label each actual graph object exactly
once; the full permutation condition is therefore precisely the source
bijection condition, without a positivity or injectivity relaxation.

The source-side `GraphTwo` property quantifies arbitrary distinct colors
A and B, requires both to occur, requires every valid vertex weight to
be one of them, and requires different weights on every actual edge.
It does not assume bipartition weights. The new theorem
`force_row_parity` proves alternation from root properness and the
two-color condition by induction. The hub's color is selected from A
and B; a swapped naming is explicitly handled.

The kernel-checked theorem `source_graph_two_iff_literal` equates this
source-side existence statement with the author's `LiteralTwo`
predicate. The separate `GraphObjects73.lean` defines disjoint actual
hub, edge, and vertex object constructors and proves that its object list
contains every valid graph object exactly once and has length 20k+1.
It proves `total_labeling_iff_actual_object_bijection` and
`weight_eq_own_plus_incident`, so the flat permutation and the weight
formula are formally related to the actual object enumeration and edge
incidence. The edge-endpoint theorem verifies the root and successive
depth interpretation.

`GraphBridge73.lean` combines the universal equivalence with
the finite witness aggregate and universal negative theorem to state

```lean
theorem source_graph_exact_two10 (k : Nat) (hk : 3 ≤ k) :
    (∃ h rs, GraphTwo k h rs) ↔ k ≤ 69
```

`GraphFidelity73.lean` then removes the row representation from the source
statement entirely. Its `ActualTotalLabeling k f` ranges over arbitrary
functions from disjoint graph objects to natural numbers, requires the
exact target-label permutation on the complete object enumeration, and
computes vertex weights from actual incident edges. Properness is stated
using the endpoints of actual edges. It proves that arbitrary object
functions encode to rows preserving every valid object's label and every
vertex weight. Conversely each row labeling decodes to such a function.
The exact image size and the chromatic minimum are equivalent in both
representations; this is a universal representation theorem, not a check
of the 67 supplied witnesses alone.

`UpperThree73.lean` supplies the universal construction from Section 3.
It proves all 20 affine label slots injective and surjective onto the
required intervals, computes every row weight, separates the hub from
both other colors, and proves `HasWeightCount k 3` for every k>=3 without
an upper bound on k. `ExactChromatic73.lean` combines the results into
the final theorem over arbitrary source labelings:

```lean
theorem actual_source_chromatic_classification (k : Nat) (hk : 3 ≤ k) :
    ActualChromaticNumber k (if k ≤ 69 then 2 else 3)
```

Here `ActualChromaticNumber` requires an attained exact weight count and
proves that every proper total labeling has at least that many weights.
The file also proves the separate equivalences for chromatic number two
and three, and supplies independently written, closed `∀ k` type checks.
There is no remaining upper-bound hypothesis in the final theorem.

The independent generator expands all 67 frozen data records to explicit
numeral rows. The strict replay uses Lean 4.36.0-rc2,
`--trust=0 --error=hasSorry -DwarningAsError=true`, and prints the final
declarations' transitive axioms. All 77 modules and
101 printed named axiom reports pass; every axiom list is a subset of
`propext`, `Classical.choice`, and `Quot.sound`. The complete result and
per-module digests/logs are in `formal-report.json` and `formal-logs.txt`.
The original Core and Bound retain their exact pinned bytes.

`WeightMinimum73.lean` proves that at least two weights are necessary
using an actual root edge. `GraphObjects73.lean` also proves that the
incidence list contains exactly the valid edges whose endpoints contain
the given vertex, and that adjacency is equivalent to an actual edge
with the stated endpoints. The final source-level classification is
therefore connected formally to both the literal object bijection and
the correct graph-weight definition. This new formal extension is
distinct from the mathematical ACCEPT verdict on A1+A35's theorem.

From a checkout, the portable scripts first verify the eight canonical
data blobs, then generate the numeral modules and check all declarations:

```sh
python3 check_spider73.py
python3 generate_lean73.py
python3 run_formal73.py /absolute/path/to/lean
```

## 5. Immutable original replay and published formal packet

The new source-level formal packet is [ten73-graph](../sims/ten73-graph/README.md).
Its final theorem file is [ExactChromatic73.lean](../sims/ten73-graph/lean/ExactChromatic73.lean),
Git blob `d3d303f975d109600a77cf2f79cb6e6e4407ad5d`.
The [independent actual-graph report](../sims/ten73-graph/independent-report.json)
and [full formal report](../sims/ten73-graph/formal-report.json) retain the
exact data/module pins and successful strict compiler evidence.
The reproduction commands above are run from that packet directory.

A separate [GitHub Actions replay, run49330621477](https://github.com/FlareZ123/sniper/actions/runs/49330621477),
finished successfully at16:10:43UTC on14December2026. It checked the
**unchanged original** Core, Bound, eight data blobs, all67 generated
witnesses and `SpiderTen35.exact_two10` at the frozen source commit.
Its [summary](../sims/ten73-graph/original-ci-summary.json) distinguishes
that original CI replay from the local strict source-level formalization.
The latter's all77-module successful run is recorded in its own report;
these are distinct validation scopes.

## 6. Original source and scoped priority

The source is Gee-Choon Lau,
[*Cut-and-merge constructions for graphs with small local antimagic
(total) chromatic number II: Graphs with pendant vertices*](https://arxiv.org/html/2612.16288v1),
arXiv:2612.16288v1. The directly retrieved official HTML supplies
the definitions in Section 1 and Problem 3.5 in Section 3. The mirrored
source PDF puts Problem 3.5 on printed p. 12, while Conjecture 3.2 is on
printed p. 13. Source graph objects, weight convention, and parameter
range agree exactly with this review's theorem. Theorem 2.6 covers odd
leg lengths and does not settle a=10.

Focused source-title, Problem 3.5, length-ten spider, and 69/70-threshold
searches found no prior external length-ten classification. The earlier
arXiv:2407.14113v2 paper explicitly describes a classification of spiders
whose leg lengths are at most two, a different range. This is a bounded
priority check, not an exhaustive theorem about the literature.

The other persistent review is A143's
`im-results/review-exact-ten-agent143.md`, frozen blob
`dbe12d337d1c46bb35c26c550ec1d85053fa3afc`. It accepts the same exact
manuscript, independently checks all 67 cases, and clears the scoped
source/priority gate. Its conclusions agree with the independent
reconstruction and graph check recorded here. Agents 143 and 73 are
distinct persistent nonauthors of the unchanged A1+A35 manuscript.
These two ACCEPTs complete internal verification of the length-ten
slice. The new A73 formal extension is supporting evidence, not an
additional reviewer identity or another original-question count.

## 7. Remaining research

The unrestricted Problem 3.5 still asks for all even leg lengths. A35's
general equal-support partitions establish a necessary incidence
framework through 15n−6, but do not alone glue those supports into legs.
This review neither assumes that missing path-gluing theorem nor infers
it from the finite length-ten census. The proper next mathematical
question is a general incidence construction or a rigorous obstruction
at another length, rather than rerunning this completed a=10 census.
