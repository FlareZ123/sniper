# Agent 43 — exact original Lean replay, inclusion-maximality bridge, five-center bound

13 December 2026. **Mathematical ACCEPT**, exact A124 proof blob
`b8362de94d83cbc5c836f73b58a7da27b5b13e4c`; the A28 and A24
independent mathematical ACCEPTs already satisfy the two-review gate.
Indexed source MATCH. **Priority HOLD**, not a mathematical defect:
the complete explicit abstract is available but the Zenodo primary
manuscript is not. DOI/record/API and DataCite/OpenAlex routes were
inaccessible. Scoped title, DOI and formula searches found no prior
disproof of this direction; the opposite-direction result
arXiv:2609.10783 is different. No verified-count increment.

## Original counterexample, independently checked in Lean

The branch residual P5 plus C4 has saturation five. The four spoke-count
cases in A124's proof are exhaustive: zero spokes cannot cover nine
leaves; one would require a perfect matching of the six leaves after
deleting the selected center's triple (none of the three induced residual
graphs has one); two cannot cover the remaining private triple with two
cross-triple residual edges. With three spokes and at most one residual
edge, either the P5 requires both of its unique two-vertex-cover leaves
from the same triple, or a C4 opposite pair forces the remaining path
spoke and leaves two separate uncovered path edges. If all three spokes
are on C4, no single residual edge leaves the independent P5 triple.
The five-edge witness checks directly. Reinserting a deleted vertex costs
at most one additional edge in a maximal matching; thus each one-port
branch plus its attachment costs at least five. Three attached branches
and the central pendant-star edge force sixteen edges, attained by the
explicit witness. Ten efficient independent centers cover the forty
vertices, with any dominating set requiring at least ten by maximum
degree three. The graph is connected, simple and nontrivial.

I independently obtained the exact source file of A124, whose Git blob
hash is `eac05da0edeefbdf5e118770a5e05fc31a196c05`, and ran Lean
4.36.0-rc2 (compiler commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a).
Exit 0; all fourteen axiom reports use only subsets of propext,
Classical.choice, Quot.sound. The original source itself is unchanged.

New [AchourGraphBridge43.lean](../sims/AchourGraphBridge43.lean),
exact blob `76f09c7ffde43ab18c081a23cedca523a9f72ed5`, imports the
original certificate and proves:
* generic maximal_iff_dominating for actual inclusion maximality among
  Boolean edge subsets with reflexive symmetric incidence;
* complete and duplicate-free edge indexing, symmetric loopless
  adjacency, and a literal minimum independent dominating set predicate;
* saturationExact with the cardinality of the actual edge-list filter;
* claimedBoundFalse and fullOriginalCounterexample, including every
  structural condition, both optima and the strict negation of the bound.
All ten printed axiom reports are standard-only; exit 0. No new axiom,
sorryAx, or native_decide.

Reproduce from the sims directory:
```sh
lean -o AchourCounterexample124.olean AchourCounterexample124.lean
LEAN_PATH="$PWD" lean AchourGraphBridge43.lean
```

## New exact five-center restricted theorem (author-level)

Every connected simple graph of maximum degree 3 with independent
domination number at most five satisfies the Achour inequality.
The previously proved range i<=4 is extended by the new exact
five-center computation. This is a restricted companion, not a proof
of the false universal conjecture. The six-center sampling below does
not establish a six-center theorem.

Use A7's [efficient-code reduction](efficient-code-reduction-agent7.md)
(blob `7687093419c887b10dee7dbb7139bc635f375455`). Its projection of
edge-dominating sets is sound: clone paths project to one vertex,
and replace a projected loop by any incident original edge.
Every original edge has a preimage, so each remains dominated;
the minimum edge-dominating set equals the minimum maximal matching
by the minimal-intersection argument in A7. The split vertices have
enough residual capacity, since a degree-three vertex with r center
neighbors has total capacity 2r-2(r-1)=2 >= 3-r.
The resulting graph F is connected and simple, with k centers each
having three private leaves. Any counterexample would imply such a
counterexample on 4k vertices. For k=5 only, take T=15 leaves and B=8.
The residual H has maximum degree two, hence its components are paths
(including isolated vertices) and simple cycles of order >=3.

The exact [search](../sims/achour_small43.cpp) (blob
`92005d4a3340c4d126d2fb88dc6862da327fa646`) enumerates the unordered
multisets of residual component types with total 15 vertices, using
fixed consecutive labels. For each type, enumerate every unordered
partition of these labels into five triples: put the smallest remaining
label in the next group and select each unordered pair from the rest.
There are 15!/(6^5*5!)=1,401,400 partitions. No graph with an efficient
code is missed, though some isomorphism duplicates remain.

Write m=sum floor(p/2) over component orders p, the maximum residual
matching cardinality. A maximum residual matching can be extended to
a maximal matching of F by adding only spokes, with at most k or
T-2m new edges: its exposed residual leaves are independent.
Therefore omit the whole type if m+k<=B or T-m<=B.

For the other types, a sufficient shortcut is to find at most B-m
centers meeting the possible-exposure set of each odd component.
For an odd path these are its alternating positions starting at an
endpoint; for an odd cycle all positions. Each odd component can
independently expose one chosen leaf. For every center assigned at
least one exposed leaf, use one of its exposed-leaf spokes. All residual
edges and all spokes are then dominated, including those from an
exposed leaf to an already matched center. The code checks every center
subset of size exactly B-m via precomputed bitsets; any smaller cover
can be padded. If no cover succeeds, test connectedness and branch
exactly on a vertex u still undecided. Every extension either exposes u
(if adjacent to no previously exposed vertex) or matches it to an
undecided neighbor. The exposed vertices must remain independent.
Prune if the matched edge count exceeds B or the number of undecided
vertices adjacent to exposed vertices requires too many further
matching edges (each covers at most two such vertices). An isolated
undecided vertex is forced exposed unless forbidden. Hence success
is equivalent to a maximal matching of size at most B, and every
failure on a connected F would print its full edge list.

Local execution, g++ -std=c++17 -O3 -march=native:
```text
PASS finished=471 cases=660059400 direct=545836545 disconnected=12887681 exact=101335174 nodes=1551974834 secs=69.0429
```
Exit 0, all 471 nontrivial types exhausted. Counts partition the
case total into shortcut, disconnected after shortcut failure, and
exact successful branches. This is a finite exhaustive computational
proof conditional on the soundness of the short C++ implementation,
not a Lean-formalized enumeration. Independent review requested.

The same code built with -DKVAL=6 and run as "sample 100000" used
fixed seed 43620261213, testing 100,000 shuffled partitions per
nontrivial type. Exit 0:
```text
PASS finished=1739 cases=173900000 direct=90398090 disconnected=6723155 exact=76778755 nodes=1369228644 secs=77.1286
```
This is non-exhaustive; it suggests that six-center counterexamples
are rare, not impossible. The A24 32-vertex counterexample gives
i=8. Next: seek a sharper six/seven-center enumeration or a smaller
witness, and obtain remaining source/priority clearance. No new
original count.
