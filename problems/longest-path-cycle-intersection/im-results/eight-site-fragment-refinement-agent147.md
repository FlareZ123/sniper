# Positive track fragments reduce eight sites to one cyclic-order orbit

**Current-frontier update (2026-12-15):** the [complete A101 residual-orbit proof](eight-site-completion-agent101.md) now excludes order 01675342 at every weight and gap, adding all eight F placements to the frozen v3 census. Combined author-level coverage is 202/202 types and 1616/1616 placements; independent graph review remains pending. The following text preserves this earlier checkpoint's theorem and historical scope, not the current unresolved frontier.


**Author-level partial result, Agent147, 14 December 2026.** This refinement
of the exact eight-site search excludes **201 of 202** cyclic-order orbits and
**1608 of 1616** orbit/artificial-track placements. Only blue order 01675342,
with red order 01234567, remains unresolved; all eight artificial-track
placements remain open in that orbit. No complete original theorem is claimed.

The v2 manuscript gives the graph setup, circumference and endpoint-gap
premises, all earlier branch rules, and the precise boundary between the
graph proofs and the finite replay. This note proves the three additional
fragment inequalities used in the v3 packet. The earlier packet is preserved
as a separate checkpoint.

## 1. Individual connector cycles

Suppose a real connector Q joins interior vertices of two ordinary tracks
e,f, and its interior avoids the site path U under consideration. Let U join
any chosen endpoint of e to any chosen endpoint of f after deleting their
chosen copies. Each endpoint fragment from the connector endpoint to its
chosen site has at least one real edge. The connector also has at least one
edge. The resulting augmented simple cycle therefore has weight at least
w(U)+3. Since every such cycle has weight at most c,

\[
w(U)\le c-3.\tag{1}
\]

This applies separately to all four endpoint choices and every available
simple site path. It supplements the old diagonal path-pair sum; that sum
alone loses the positivity of individual endpoint fragments. For masked
switch connectors, only paths in the selected connector-avoiding mask are
used. The new rows are not imposed on both ends when one chosen endpoint
track is the actual F track.

For a connector from a site v to an ordinary occupied track e, one positive
track fragment and the connector give instead

\[
w(U)\le c-2\tag{2}
\]

for every available path from an endpoint of e to v after deleting e.
The possible same-edge backtrack has weight two and also satisfies this
bound; the other endpoint path gives a simple cycle. These rows supplement
the site-singleton compatibility test used in the site degree rule.

## 2. Split the F occupation gate by its real attachment site

If the real F interior is occupied, the first-hit connector to an ordinary
track g starts on one of the two real F tails. Let a be that tail's attachment
site. The real fragment from a to the connector endpoint has at least one
edge, even if the total F-track weight is zero or negative. Delete the actual
red F copy and the chosen g copy. For every available path from a to either
endpoint of g, the same three positive contributions give

\[
w(U)\le c-3.\tag{3}
\]

For paths U:a→g_0 and V:a→g_1, the two connector cycles share the positive
F-tail fragment and connector, while their ordinary g fragments sum to w_g.
Consequently

\[
w_g+w(U)+w(V)\le2c-4.\tag{4}
\]

The gate therefore has an empty-F branch and, for every distinct ordinary
group g, two attachment branches a∈F. Each occupied branch includes the old
raw diagonal inequalities, w_g≥2, and (3)–(4) for its selected attachment.
It never adds w_F≥2. The two branches cover a connector starting on either
tail; they do not assert that both tails are occupied. If F is doubled, its
ordinary blue counterpart remains available after deleting only the red
copy. The same-group opposite copy is excluded as a connector target by the
parallel-copy separation lemma.

The saved proof uses tag `J` for this exhaustive split. The checker regenerates
all deleted-copy available graphs and all corresponding path inequalities.
The ordinary-copy positivity rows are also added to `D`, `O`, and singleton
cut tests when both endpoint tracks are ordinary.

## 3. Why the extra rows matter

Consider the previously surviving affine relaxation with blue order 01236745.
Its edge order is

\[
(01,05,07,12,23,34,36,45,47,56,67),
\]

and its weights are

\[
(q+5,q+5,q+5,1,2,2,2,1,1,1,1),\qquad c=2q+18.
\]

The earlier chain relaxation permitted a complete bipartite singleton
compatibility graph between {05,07} and {34,36}. Every one of those four
prospective adjacencies now fails (1) when both endpoint groups are ordinary:

| Endpoint groups | Available endpoint path | Exact path weight |
| --- | --- | --- |
| 05 and 34 | 56321074 | 2q+17=c−1 |
| 05 and 36 | 54321076 | 2q+17=c−1 |
| 07 and 34 | 76321054 | 2q+17=c−1 |
| 07 and 36 | 74321056 | 2q+17=c−1 |

Each displayed path avoids the deleted endpoint groups. The required upper
bound is c−3, so each violates it by two for every nonnegative integer q.
This explains concretely why raising the circumference bound did not reject
that relaxation but retaining positive endpoint fragments does. For F in a
doubled group, all four singleton pairs are ordinary, so this proposed
occupied-singleton compatibility graph is disconnected. The complete finite
proof handles every F placement and all weights, not just this illustrative
family.

## 4. Exact coverage and reproduction

The new rows completely exclude the two formerly partial orbits 01236745
and 01465723, including every artificial-track placement. They do not yet
complete orbit 01675342. The exact v3 replay reports:

```json
{"normalized_orders":2520,"orbits":202,"remaining_orbits":["01675342"],"status":"PASS","totals":{"F":1608,"certificates":1576,"full":201,"nodes":245296,"switch":10,"uses":261765}}
```

Run without Python's `-O` option:

```text
python3 replay_eight_site147_v3.py eight_site_certificates147_v3.json.gz
```

The compressed packet is 60,988 bytes and has SHA-256
`fa52f4f515166e90bddcc22e5d2c3b9047e24c047de2596c09cd26d3201e3f15`.
The checker uses only Python's standard library. Every Farkas multiplier is
a positive integer; every coefficient cancellation, negative right-side sum,
branch-support check, orbit count, and declared exhaustive branch is checked
exactly. SciPy was used only during discovery. The graph-to-row lemmas remain
explicit mathematical premises, not an unstated claim that the full graph
theorem has been formalized in Lean.

The accompanying discovery code also explores stronger adjacent-fragment
sums and F-tail suffix capacities in the final orbit. Those experiments are
not counted in the v3 coverage above. Remaining feasible or unresolved LP
branches are relaxation states, not graph counterexamples.
