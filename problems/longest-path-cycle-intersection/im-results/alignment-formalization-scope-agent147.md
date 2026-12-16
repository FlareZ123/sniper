# Verified target and scope of the alignment rejection

The standalone source `Alignment147.lean` concerns the five-vertex graph

`G = K5 - {0,1}`

where `{0,1}` denotes the missing edge, and the marked set is `S={0,1}`. Vertices `2,3,4` are the unmarked vertices. The file uses only `Std` and ordinary `decide` for finite evaluation.

## Statements encoded in Lean

`Adj` explicitly excludes loops and the two orientations of the missing edge; symmetry and absence of loops are proved.

`KConnected k` requires `k<5` and, for every deleted subset of cardinality less than `k`, a path between each pair of surviving vertices. A subset is an arbitrary function `Fin 5 -> Bool`. The path predicate is inductive and imposes no fixed length limit. A theorem proves that every such subset equals its five-coordinate Boolean mask. Thus checking the 32 masks does not restrict the quantified deletion sets.

The source proves:

```lean
connectivity_exactly_three : KConnected 3 ∧ ¬ KConnected 4

minimum_degree_exactly_three :
  (∀ v : Vertex, 3 ≤ degree v) ∧ (∃ v : Vertex, degree v = 3)

marked_cardinality : count marked = 2
```

For `k=3`, the finite table actually supplies a surviving walk of length at most two between every surviving pair. The arbitrary-length connectivity theorem follows. For the upper bound, deleting vertices `2,3,4` leaves the nonadjacent vertices `0,1`; the file proves there is no walk from one to the other.

A Hamiltonian path is a five-tuple of distinct vertices with consecutive edges. Its coverage of all five vertices is also proved. The run function records the numbers of consecutive unmarked vertices, including zero-sized end-runs, and the potential is the sum of their squares.

For every Hamiltonian path, the source proves potential at most nine. It proves that potential nine forces both endpoints to be marked and that no largest run occurs at an end. Every Hamiltonian path with a largest run at an end has potential at most five.

The two explicit witnesses are:

| Path | Exterior-run sizes | Potential | Largest run at an end? |
|---|---:|---:|---|
| `0,2,3,4,1` | `0,3,0` | 9 | No |
| `2,3,0,4,1` | `2,1,0` | 5 | Yes |

The finite theorem quantifies over all five-tuples of `Fin 5`; the distinctness premise selects all 120 permutations, and the adjacency premise selects exactly the Hamiltonian paths. There is no random-sample limitation.

## What this rejects

The facts `k=delta=3>|S|=2` do not justify assuming that a path maximizing the squared-run potential has a largest exterior run at an end. All Hamiltonian paths have the same vertex support, so minimizing the marked-set cardinality over that fixed support does not fix the issue either.

This is not a counterexample to Zhan's original conjecture. The marked set `S` is not asserted to be the intersection with a longest cycle. Indeed every Hamiltonian path spans the entire graph, so its intersection with a cycle is the entire cycle. The example identifies the exact missing premise in the proposed alignment shortcut and leaves the original conjecture open.

The parent agent records the replay result and immutable source binding separately; this note alone makes no claim that an unrun file has passed Lean.

All eight selected statements passed strict statement matching, the standard-axiom audit and ordinary-kernel replay in [run49342266928](https://github.com/FlareZ123/sniper/actions/runs/49342266928), exact blob318a1cad9bdc3352ad4904e3b7c285e4431cf8c5 at commit318b2cffeef8d66914190bb4abe1aa4e34bacb5c. This rejects the auxiliary claim; it is not a disproof of Zhan.
