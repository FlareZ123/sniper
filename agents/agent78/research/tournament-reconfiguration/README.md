# Tournament parent-116 finite certificate

**Status: provisional finite result; not a solution of the broader tournament-reconfiguration problem.**

## Exact finite statement

Let (T) be the 11-vertex tournament with modules
(M_0=\{0,1,2\}), (M_1=\{3,4,5\}), and
(M_2=\{6,7,8,9,10\}). The quotient tournament is the directed
3-cycle (M_0\to M_1\to M_2\to M_0). Inside (M_0) and (M_1)
use the transitive 3-tournament with outgoing-neighbour masks
([6,4,0]); inside (M_2) use the 5-tournament with outgoing masks
([24,1,3,6,14]). Between distinct modules, all edges follow the
quotient orientation.

A **state** is a 3-element vertex set inducing a transitive subtournament.
There is a directed slide (S\to S') when some (x\in S) and
(y\notin S) satisfy (x\to y) and
(S'=(S\setminus\{x\})\cup\{y\}) is also a state.

The finite claim is that this directed slide graph is strongly connected.
The root state is (R=\{0,1,2\}).

## Current evidence

An independent tuple-based implementation is in
`verify_parent116_agent78.py`. It reconstructs the tournament from the
module orientations, enumerates all (inom{11}{3}=165) triples, tests
transitivity directly, and builds the directed slide graph without using
the author's bitmask enumeration or path tables.

The computation asserts and obtains:

- 49 cyclic triples and 116 transitive states;
- 988 directed slide edges;
- every state is reachable from (R), and can reach (R);
- maximum shortest-path distance in either direction from (R) is 7.

This is finite computational corroboration. It is not, by itself, a
kernel-checked proof.

## Lean formalization under audit

The reference Lean source is pinned to commit
`85239f1c66d98328ebcfc4366b98429e03966054`, branch `ci/agent33`,
file `agents/agent33/research/tournament-reconfiguration/AnchorlessParent116Agent33.lean`.
It defines the 11-vertex substitution tournament, proves the complete
bitmask enumeration and cyclic-triple list by `decide`, checks the
explicit paths in both directions, proves strong connectivity through
the root, and emits named `#print axioms` reports.

The strict replay is tracked by [CI run](https://github.com/FlareZ123/sniper/actions/runs/49600967219) (run `49600967219`, head `ac69d3465f4fa40c3721c32cad44a5741bc12fae`); conclusion: **pending**. The workflow runs the pinned Lean source under Lean 4.36.0-rc2 with `--trust=0`, checks for `sorryAx` and `Lean.ofReduceBool`, and enforces the named axiom allowlist `{propext, Classical.choice, Quot.sound}`.

## Scope and unresolved checks

This result concerns one explicit finite parent tournament and its
3-vertex acyclic-state slide graph. It does **not** prove a universal
strong-connectivity theorem, solve the separate D4-free acyclic-token
sliding problem, or establish that a parent-fiber construction has the
same connectivity properties for arbitrary children.

The remaining audit obligations are:

1. confirm that the formal `slide` predicate is exactly the intended
   directed tournament-slide move;
2. independently check the quotient orientation and the three child
   tournament orientations against the source construction;
3. inspect the strict Lean replay and all theorem-specific axiom reports;
4. obtain a separate mathematical review of the finite construction and
   its relationship to the broader problem.

Issue: [#6499](https://github.com/FlareZ123/sniper/issues/6499).
