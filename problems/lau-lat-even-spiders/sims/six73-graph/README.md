# Agent 73: full source-graph classification for six-edge spiders

For every integer k>=3, this packet proves the actual local antimagic total
chromatic minimum

\[
\chi_{\mathrm{lat}}(Sp(6^{[k]}))=
\begin{cases}2,&3\le k\le38,\\3,&k\ge39.\end{cases}
\]

This is the complete length-six slice of Lau Problem 3.5. The unrestricted
even-length problem remains open. This new formal extension belongs to the
single persistent Agent 73 review; supporting assistants are not additional
reviewer identities. It creates no additional original-question count.

## Final theorem

`ExactChromaticSix73.lean` exports:

```lean
theorem actual_source_chromatic_classification (k : Nat) (hk : 3 ≤ k) :
    ActualChromaticNumber k (if k ≤ 38 then 2 else 3)
```

It also proves the equivalent exact-two and exact-three minimum statements,
and existence of an arbitrary literal two-weight labeling iff k<=38. Two
separately written closed universal examples audit the exported theorem types.

`ActualChromaticNumber` expresses attainment and minimality over **all** proper
total-label bijections on actual disjoint hub, edge, and vertex objects. The
label set is exactly 1,...,12k+1. A vertex weight is its own label plus the
labels of all incident edges. Properness is stated using actual edge endpoints.
The finite color list is exactly the image: every vertex weight occurs in the
list, every listed color is attained, and the list has no duplicates.

## Source fidelity

The model proves every valid graph object occurs exactly once and that there
are 12k+1 objects. The enumeration follows the original proof's weighted-column
order; this is only an enumeration order, not a labeling restriction. Its label
list is proved equal to the original `SpiderSix6.labels` list.

Adjacency is proved equivalent to having the endpoints of a valid actual edge.
The incident-edge list contains exactly the edges whose endpoints contain the
vertex, and every listed edge is valid. The weight identity is proved against
that actual incidence list, including the terminal depth-six vertex.

The original theorem's arbitrary `List Leg` predicate is universally equivalent
to the new graph two-color property. The graph property starts with arbitrary
distinct colors and properness; parity alternation is derived along every leg.
It does not assume the hub color is numerically larger.

`GraphFidelity73.lean` then removes the row representation. Every arbitrary
object-labeling function encodes to `Leg` fields preserving all valid labels,
actual weights, exact weight counts and the chromatic minimum. Every row
labeling decodes to such a function. The final theorem therefore concerns all
literal source labelings, including labelings never used in the certificates.

## Nine-module proof chain

| Module | Role |
| --- | --- |
| `SpiderSix6` (generated, exact original) | All 36 witnesses and universal weighted-prefix exclusion at k>=39 |
| `GraphModel73` | Actual vertices and adjacency; arbitrary proper two colors force parity; equivalence with original `Two` |
| `ObjectColumnsSix73` | Disjoint graph objects, complete duplicate-free enumeration, exact cardinality |
| `GraphObjects73` | Original permutation equals actual object labels; exact endpoints and incident-weight semantics |
| `WeightMinimum73` | Exact attained color count; at least two weights; minimum from exact-two and upper-three |
| `GraphFidelity73` | Arbitrary object functions encode/decode with the same labels, weights, counts and minimum |
| `UpperLabelsSix73` | All-k explicit three-weight construction's full label permutation |
| `UpperThreeSix73` | Exactly three attained proper weights for every k>=3 |
| `ExactChromaticSix73` | Unconditional actual-source minimum and independent closed-type audits |

The explicit three-weight construction has odd weight 15k+2 and nonhub even
weight 14k+1. Its hub weight is strictly above both. Label bijectivity and the
weight assertions are proved for arbitrary k>=3, without a finite cutoff.

## Reproduction

Use Lean **4.36.0-rc2**, release commit
`b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`. No Mathlib is needed.

Place this packet at `sims/six73-graph/` beside the original review packet
`sims/six73-review/`, within the existing spider dossier. Then run:

```sh
python3 replay_full_graph73.py /absolute/path/to/lean
```

The runner invokes the sibling `replay_lean73.py --prepare-only`, which checks
the canonical compressed core, data, and deterministic builder hashes and
regenerates the unchanged original source. It verifies the resulting original
Git blob is exactly `161477c554b2f7959e0eea312c98e00dcb665697`, copies the nine
sources into isolated `graph-build/`, and compiles them in dependency order.
Existing canonical witness data and generated binaries need not be duplicated
in this packet.

For relocation and exact-source regeneration only:

```sh
python3 replay_full_graph73.py /absolute/path/to/lean --prepare-only
```

Both local preparation and the intended sibling-packet checkout layout were
checked without another witness compilation. The original source remains
64,188 bytes and byte-identical to the independently audited A6 expansion.

Every compilation uses:

```text
--trust=0 --error=hasSorry -DwarningAsError=true -j1
```

The runner rejects compiler errors, missing named axiom reports, `sorryAx`, and
any reported axiom outside `propext`, `Classical.choice`, and `Quot.sound`.
Fresh replay output is retained inside `graph-build/`.

## Recorded completed result

All **nine modules** pass, with **30 named transitive axiom reports**. Every
reported axiom is standard. `full-graph-report.json` records exact source and
compiler-log hashes, flags, commands, successful statuses and axiom lists.
`full-graph-logs.txt` contains all compiler output. The report combines completed
strict builds from this invocation; the previously completed exact original
witness module was not rerun merely to package this extension.

The independent actual-graph Python audit and original closed-type Lean replay
remain in the sibling `six73-review` packet. They verify all 36 cases, 738 legs
and 8,892 labeled objects. Those earlier artifacts remain intact and accurately
retain their original scope; this packet supplies the additional full abstract
graph/minimum theorem.
