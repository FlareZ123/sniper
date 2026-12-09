# Lean-checked core of the Gallai reconfiguration argument

**Result:** Lean 4.36.0-rc2 accepted 25 theorems in two files, with no Mathlib or network dependency. The checks cover colour projection and every-shortest-path palette confinement for actual colourings, and the complete counted-path potential argument under explicit local laws.

This is a formalized reusable core of the new finite reconfiguration companion. It is **not** a formal proof of the whole infinite coloured-clique saturation theorem, the cograph erasure-invariance lemma, or the new majority upper-bound construction.

The additional [nested-distance core](NESTED.md) contributes 17 more checked theorems, for a current total of **42** across three source files. The unchanged original 25-theorem record and the separate 17-theorem record are both retained. See the [complete mathematical manuscript](../../results/reconfiguration-manuscript-agent46.md) for the corresponding graph arguments.

## 1. Colour projection and every shortest path

`GallaiPalette.lean` defines:

- An arbitrary type of edge positions and an arbitrary ternary relation specifying which triples are triangles.
- A colouring with a stored proof that every designated triangle has two equally coloured edges.
- A legal move between such states that changes exactly one edge position.
- Walks with their actual intermediate states retained as data. The walk type is in `Type`, rather than `Prop`, so the final theorem refers to each state of the particular supplied walk.
- `Minimal`, which says that no walk with the same endpoints has a smaller length, and `Walk.All`, which tests a property at every state of a walk.

The file proves that any colour map preserves the no-rainbow condition; a legal edge move becomes either a legal move or a no-operation. The theorem `project_gallai_walk` constructs a projected walk of no greater length after dropping no-operations.

The principal theorem is `every_shortest_walk_stays_allowed`: if both endpoints use only colours satisfying a given palette predicate, then **every state of the given shortest walk uses only those colours**. Its proof merges the first candidate new colour into the source colour of its introducing edge. This fixes both endpoints, collapses that edge, and projects the remaining walk to a strictly shorter one. The argument then applies recursively to the shortest tail.

There is no finiteness assumption on the edge type or ambient colour type. The formal theorem handles an empty edge type directly, so the no-edge boundary case does not require choosing an element of an empty endpoint palette. To apply the theorem to a complete graph, take edge positions to be its unordered vertex pairs and designated triples to be its triangles; no additional graph theorem is required.

## 2. Counted paths and editing potentials

`GallaiPotential.lean` defines a model with a natural-valued count `q`, a natural-valued obstruction `d`, and three kinds of moves:

| Kind | Law for `q` | Law for `d` |
|---|---|---|
| `erase`: assign the target colour | decreases by exactly one | unchanged |
| `restore`: delete the target colour | increases by exactly one | unchanged |
| `flip`: change between nontarget colours | unchanged | decreases by at most one |

These are explicit hypotheses in the `Model` structure. For the mathematical Gallai application, `q` counts nongreen edges and `d` is the minimum disagreement count with a partial cograph completion. The paper's module argument must supply the erasure/restoration laws; that graph-theoretic argument is not formalized here.

A relational `Trace` carries its length `n`, number of erasures `e`, number of restorations `r`, and number of binary flips `f`. For **every** trace satisfying the model laws, Lean checks:

\[
\begin{aligned}
n&=e+r+f,\\
q(s)+r&=q(t)+e,\\
d(s)&\le d(t)+f,\\
n+q(t)&=q(s)+2r+f,\\
q(s)+d(s)&\le n+q(t)+d(t).
\end{aligned}
\]

It also checks the equality case. If the potential lower bound is attained, then

\[
r=0,\qquad e+q(t)=q(s),\qquad f+d(t)=d(s).
\]

For a target with `q(t)=d(t)=0`, these become the exact target identity `n=q(s)+2r+f`, the lower bound `n≥q(s)+d(s)`, and the geodesic counts `r=0`, `e=q(s)`, `f=d(s)`. Theorems `optimal_first_step`, `tight_flip_drops_editing`, and `restoration_not_tight` additionally check the per-move rigidity: an optimal first edge and its tail are both tight, a tight binary flip decreases `d` by exactly one, and a restoration cannot be tight.

Finally, `strengthened_lower_bound` proves

\[
n\ge q(s)+d(s)+2r_0
\]

when at least `r₀` restorations are known to be necessary. Its specialization `eight_vertex_lower_bound` checks the value 32 from `q(s)=24`, `d(s)=4`, a zero target, and `r≥2`. The transversal P4 argument establishing `d(s)=4` and the structural argument establishing `r≥2` remain mathematical inputs; the file does not present these numbers as unconditionally formalized graph facts.

## 3. Exact verification result

The supplied runtime reports:

```text
Lean (version 4.36.0-rc2, x86_64-unknown-linux-gnu,
commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, Release)
```

The recorded run produced:

| Module | Checked theorems | Exit code | Runtime |
|---|---:|---:|---:|
| `GallaiPotential.lean` | 15 | 0 | 1.584 s |
| `GallaiPalette.lean` | 10 | 0 | 0.839 s |

Every theorem has an accompanying `#print axioms` command. The only reported dependencies are Lean's standard `propext`, `Classical.choice`, and `Quot.sound`; the elementary no-rainbow colour-map theorem uses no axioms. No declaration uses `sorry`, no result depends on `sorryAx`, and no new axiom is declared. `verification.json` records exact source SHA-256 hashes, commands, theorem names, axiom sets, exit codes, and timings. The complete compiler output is in `GallaiPotential.log` and `GallaiPalette.log`.

The claims above refer to kernel-checked declarations produced by Lean, not to an external numerical test or an unchecked native computation.

## 4. Reproduction

With Lean 4.36.0-rc2 on the executable path, run from this directory:

```sh
python3 verify.py /path/to/lean
```

The script compiles both files, writes their `.olean` artifacts under `build/`, checks that every declared theorem has an axiom report, rejects any nonstandard axiom dependency or `sorryAx`, and rewrites the logs and JSON verification record. It uses only Python's standard library and Lean's bundled `Std` and `Lean.Elab.Tactic.Omega` modules. The latter tactic produces proof terms that the kernel checks.

Alternatively, the supplied split release can be prepared locally. Concatenate its `.001` and `.002` pieces in that order into `toolchain.zip` in this directory, then run:

```sh
python3 extract_toolchain.py
python3 verify.py
```

The ZIP contains a `tar.zst`, so the extraction helper streams it directly and selects runtime libraries, compiled Lean modules, and Lean sources. It omits static archives and unrelated executables, extracting 2,602,384,002 bytes in the recorded environment. This optional helper uses the available Python `zstandard` package. The toolchain archive, runtime tree, compiled build products, and large extraction manifest are local intermediates; the proof sources, verification script, this README, logs, and compact verification JSON are the reproducible research deliverables.

## 5. Formalization boundary

The palette theorem is proved directly for the defined colouring and move objects. The potential theorems are universally quantified consequences of clearly stated local numerical laws. Neither file asserts an unproved graph theorem as a Lean axiom.

Still outside this formalization are the Gallai homogeneous partition theorem; partial module-preserving cograph editing; the graph-theoretic proof that legal erasures preserve that editing distance; construction of the cotree upper path; the weighted-majority upper bound; the probabilistic cograph covering estimate; the precise finite saturation campaigns; and the infinite-cardinal saturation construction. The publication's claims about these remain supported by their mathematical proofs and separately documented computational or reviewer evidence.
