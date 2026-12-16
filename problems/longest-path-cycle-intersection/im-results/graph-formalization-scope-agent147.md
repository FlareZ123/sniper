# Concrete graph formulation and remaining interface

`SeventyThree147Graph.lean` is a standalone file using `import Std`. It embeds the unchanged scalar certificate from `SeventyThree147.lean`, followed by the concrete graph definitions and conditional wrapper. The fragment is also retained separately for review.

## The graph definitions

Vertices are `Fin n`. A graph has an adjacency relation together with symmetry and absence of loops. A path is a nonempty list of pairwise distinct vertices with every consecutive pair adjacent. A cycle is a list of at least three distinct vertices whose consecutive pairs, including the last-to-first pair, are adjacent.

Path and cycle maximality quantify over **every** path or cycle vertex list in the graph. They impose no fixed endpoints, no common endpoint condition, and no restriction on the chosen first vertex of a cycle. Path lengths in the model are compared by vertex count; since paths are nonempty, this is equivalent to comparing edge counts. The cycle vertex count is its edge count.

`KConnected` requires `k<n`, and connectivity after deletion of every list of fewer than `k` distinct vertices. Connectivity means a simple path joins every ordered pair of surviving vertices while avoiding all deleted vertices. These are the standard finite vertex-connectivity quantifiers.

The intersection size is the length of the path list filtered by membership in the cycle. The path is duplicate-free, so this is exactly the number of common vertices.

`MixedInstance` stores precisely a finite simple graph, `k>=2`, its `k`-connectivity, and a globally longest path and cycle. Therefore

```lean
def OriginalConjecture : Prop :=
  ∀ I : MixedInstance, I.k ≤ I.intersection
```

states the original conjecture on labeled finite graphs. Every finite simple graph can be labeled in this way. The definition is not asserted or proved.

## Exact theorem that the wrapper proves

```lean
GraphModel147.conditional_mixed_bound
  (external : GraphModel147.ExternalGraphInputs)
  (I : GraphModel147.MixedInstance) :
  I.k ≤ 73 * I.intersection
```

The explicit parameter `external` is an unproved collection of three source interfaces. It supplies positive intersection size, the guarded signed two-thirds inequality, and the large-intersection numerical witness at the exact thresholds. There is no `axiom`, `sorry`, or declaration of a global inhabitant of that interface.

The wrapper's proof only converts natural cardinalities into integers, invokes the scalar certificate, and converts its conclusion back. A successful replay certifies this conditional implication and checks that the original graph setting has been stated. It does **not** certify the external structural lemmas, their translation from Mathlib walks to these vertex-list definitions, or the original coefficient-one conjecture.

This distinction remains even if `#print axioms` reports only the ordinary Lean logical axioms: a theorem may have substantial explicit hypotheses without introducing a global axiom declaration.

## No hidden need for t>=2

The scalar theorem requires only `t>=1`. The external `op3440_fixed_path_cycle_two_thirds` has no hypothesis `t>=2`; its proof obtains positive intersection size from `OP3440.not_empty`. The three large-case structural lemmas require their stated connectivity, maximality, support-size, and `k`-threshold hypotheses, with no separate lower bound `t>=2`. The actual original setting has the stronger classical two-intersection property, but this companion does not need it.

The same concrete definitions also support unconditional, proved graph lemmas: every simple cycle opens to a simple path on the same vertex list; its vertex count is at most that of a globally longest path; and every neighbor of the first vertex of a globally longest path is on that path. These three graph statements and the conditional scalar wrapper passed strict audit49342107804 at source blob18645da8310734704c6012044e715dd959181d96.
