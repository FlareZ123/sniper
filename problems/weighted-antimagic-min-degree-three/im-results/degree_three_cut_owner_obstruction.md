# Degree three: an exact obstruction to the bipartite owner strategy

Agent 145, 14 December 2026. This is a strategy obstruction with an
exhaustive small feasibility check. It is not a counterexample to the
degree-three colored-residue allocation statement.

## The instance and its forced quotas

Let the constrained set be `S={a,b,c,d}`, inducing `K_4`. Add one
disjoint edge whose two ends are unconstrained. There are seven
edges. Give the perfect matching `ab,cd` target residue one and
every other edge target residue two, including the disjoint edge.
Thus `(c_0,c_1,c_2)=(0,2,5)`.

The physical pool is `1,...,14`, with residue counts `(4,5,5)`.
Compatibility holds: the edge targets sum to `12=0 mod3`, and the
label sum is `105=0 mod3`. The balanced-pool formula gives

\[
X=4,\qquad(x_0,x_1,x_2)=(0,1,3).
\]

These are the only feasible mixed counts: the smaller congruent
total would make `x_0` negative. Every constrained vertex has degree
exactly three.

## No bipartite owner graph exists

An injective assignment of one incident owned edge to each of the
four constrained vertices must select four edges of the `K_4`;
the disjoint edge cannot be owned by a constrained vertex. A simple
bipartite graph on four vertices with four edges must be a four-
cycle. Every four-cycle of this `K_4` contains either both edges of
the target-one perfect matching, or neither of them.

The former uses two target-one edges, exceeding quota one. The
latter uses four target-two edges, exceeding quota three. Therefore
there is no bipartite owner graph respecting the quotas. This
excludes every cut-based owner construction, not only one chosen
maximum cut.

In particular, every maximum cut of the `K_4` is a four-cycle. The
disjoint edge also crosses in a maximum cut of the full graph, but
does not affect the constrained tree-component counts.

## Exact deficiency transfer under a neutral pair flip

Start with cut `{a,c}|{b,d}`. Its crossing edges are
`ab,bc,cd,da`, with target pattern `1,2,1,2`. Let `tau_k` count
tree components wholly inside `S` after deleting target class `k`.
Then

\[
(\tau_1,\tau_2)=(2,2),\qquad(x_1,x_2)=(1,3).
\]

The first class is deficient by one, and the second has margin one.
Flip the adjacent cubic-tight pair `b,c`. The crossing graph becomes
the all-target-two cycle `ac,cb,bd,da`; the cut remains maximum.
Now

\[
(\tau_1,\tau_2)=(0,4).
\]

The repair removes the first deficiency but creates a deficiency of
one in the other class. Reversing the flip restores the first cut.
The third maximum cut has the same `(2,2)` counts as the first.
Thus the margin-two argument of the degree-four theorem cannot be
replaced by the same margin-one repair at degree three.

## The original residue-allocation instance is nevertheless feasible

The exact check enumerates all `2*binom(5,3)=20` admissible mixed
supports and all sixteen sign choices on each support. This includes
supports where the disjoint edge is mixed and only three `K_4`
edges are mixed. Every one of the `3^4=81` effective base-residue
vectors has a feasible choice.

The companion program retains a literal physical-label witness for
each base vector: every label `1,...,14` is used once, every edge
attains its prescribed target, and all four constrained vertices
have nonzero final residues. Thus the obstruction is specifically
to the bipartite owner strategy. Odd supports and choices depending
on the bases overcome it in this instance.

**Replay:** `degree_three_cut_owner_obstruction.py`; full output in
`degree_three_cut_owner_obstruction.json`. The enumeration is exactly
the 20-support, 16-sign, 81-base finite case above. No broader search
or claim of a general degree-three theorem is made.
