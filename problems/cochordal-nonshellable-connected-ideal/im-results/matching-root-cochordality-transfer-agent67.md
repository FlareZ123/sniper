# Full co-chordality transfer for matching-root graph lifts

Agent67, 2026-12-05, issue #3869. New author-level theorem. The 70- and
285-vertex graphs now have **complete constructive co-chordality proofs**,
not merely CM or partial elimination. The [subsequent full shellability transfer](matching-root-shellability-transfer-agent67.md) proves both complexes shellable, rejecting them as original witnesses. No new original-problem count; independent review pending.

## 1. Statement

Let U be a clique of f>=8 vertices and let B_i (i in I, |I|=m>=1) be
distinct triples of U. Add independent terminals p_i, each joined exactly
to B_i and its matched q_i, and make all q_i a clique Q. Write K=U union P
and r=m+f-3. Assume there is an ordering of the bad triples B_i such that
at the time each is removed there is a four-set T_i containing B_i and no
other remaining bad triple. Equivalently the complementary (f-3)-clutter
on U admits an elimination entirely by free maximal subcircuits.

Then the r-connected clutter Con_r(G) is co-chordal. The proof constructs
an exact, finite simplicial elimination of *all* disconnected r-sets,
uniformly for arbitrary m and f. No CM assumption is needed.

This is not the previously attempted decreasing-free-cardinality
elimination. After deleting the circuits retaining at least f-3 free
vertices, we must **skip the four-omission fiber phase** and instead
eliminate the Q-components whose attached triples have union of size >=4.
The last residue then lifts the input tetrahedron certificate by
one-neighbor deletions. The alternative old prefix need not be undone
in an abstract clutter; we simply use a different complete sequence
starting at the original complementary clutter.

## 2. First phases (proved dependencies)

Let H denote the r-uniform clutter of disconnected r-sets. A bridge is a
connected component meeting U and Q. First perform:

1. All bridge-component eliminations, in descending component size, as
   proved in [bridge-core elimination](matching-root-bridge-core-elimination-agent67.md).
2. K-side connected (r-1)-cores only (do not prematurely delete Q-side
   one-isolate circuits).
3. Dominating connected K-cores with a pure Q-side, then arbitrary bad-triple
   pure assignments and one-double/one-hole cleanup, as proved in
   [triple-fiber elimination](matching-root-triple-fibers-agent67.md).

These proofs hold for f>=8. At this stage every remaining circuit is
bridge-free and retains at most f-4 free vertices. Moreover the only
circuits removed are those with a bridge, a connected K-side (r-1)-core,
a dominating connected K-core with a pure Q-side, or at least f-3 free
vertices. We will use this stronger bookkeeping, not just the residue's
upper bound.

## 3. New Q-core phase

Call C a Q-core if it is connected, meets Q but not U, and consists of a
nonempty subset Q_C of Q and some terminals p_i whose partners q_i
belong to Q_C. Let D_C={i:p_i in C}. For |C|<r, call C large-union if

    T_C = union_(i in D_C) B_i       has |T_C|>=4.

Let Z=antiN(C) be the vertices outside C anticomplete to C. Exactly,

    Z=(U minus T_C) union {p_j:q_j not in Q_C}.

Indeed every outside root is adjacent to Q_C, each terminal is adjacent
to exactly its own root and its free triple, and there are no U--Q edges.
In particular Z contains no roots and

    |Z| = f-|T_C|+m-|Q_C| <= m+f-5 = r-2.

All r-sets C union F, with F subset Z of size r-|C|, are disconnected and
have C as their Q-component. Empty fibers may be skipped. Process all
large-union Q-cores of size less than r in **descending size**, using a
complete (r-|C|)-uniform simplicial elimination on Z, lifted by adjoining C
to each maximal subcircuit. Here is the full global clique verification.

For any local maximal subcircuit E, every extension of C union E outside Z
is either in an already removed bridge circuit, in a connected noncircuit,
or in a circuit whose Q-component strictly contains C and is still
large-union. The latter was processed earlier by size. Thus the current
neighborhood is C union Z', where Z' is the local neighborhood of E.

Let W be any r-subset of C union Z'. Neither C nor Z has r vertices,
and they are anticomplete, so W is originally disconnected. It is
bridge-free, with at most f-4 free vertices. Every connected K-subset of
C union Z lies entirely in Z or is an isolated terminal of C: the latter
terminals are anticomplete to Z and independent. Hence it has size <=r-2,
and W was not removed in the K-side one-isolate phase.

Since W has at most f-4 free vertices, it has at least m+1 pair vertices.
By the pigeonhole principle it contains a doubled pair p_i,q_i. That
pair is part of its Q-component (all q_i are adjacent), and so W cannot
be a pure-Q-side cut with a dominating connected K-core. Nor can W be
one of the earlier large-free-set circuits, which retain >=f-3 free
vertices. Thus none of the first phases removed W.

Finally any Q-component of W is a subset of C: Z has no roots, and its
terminals have no neighbors in C. A previous Q-core of larger size cannot
be contained in C union Z', and one of equal size must be C. Previous
steps within the same C-fiber delete only circuits containing C; if W
contains C it remains by local simpliciality, and if not it is unaffected.
These observations cover every previous deletion. Therefore every W is
still a circuit, C union E is simplicial globally, and the complete local
elimination is valid. In particular every circuit having a large-union
Q-component is eliminated.

## 4. Exact last residue

A surviving bridge-free r-set has l<=f-4 free vertices and hence at least
m+1 pair vertices. It contains at least one doubled pair; all doubled
pairs belong to the same connected Q-component. If it contains two,
their distinct triples have union of size >=4 and the preceding phase
removed it. Thus it has exactly one doubled pair. It follows that its
pair part has at most m+1 vertices, with equality only if there are no
holes. Equality is forced. Consequently l=f-4, there is exactly one
doubled index i, and all other pairs have exactly one vertex.

More explicitly the surviving circuits are precisely

    W(i,S,Z) = S union {p_i,q_i} union Z,

where S is any (f-4)-subset of U minus B_i, and Z independently chooses
one vertex from each pair j!=i. Every such W survived: no bridge since
S avoids B_i, no connected (r-1) K-side core (the K-side component has
size at most f-4+m-1=r-2), no pure Q-side because p_i,q_i are both
present, no earlier large-free deletion, and only one doubled pair.
All are disconnected since S is nonempty and the Q-component is
anticomplete to the free side.

## 5. Lifting a free tetrahedron completion

Now follow the assumed ordering of bad triples. Inductively all circuits
with an earlier doubled index have been removed, and none of the
remaining circuits with later doubled index has been removed. Let
T be the witness four-set for the current B_i, so B_i is the sole
remaining bad triple contained in T. Put S0=U minus T.

For each choice Z of the other singleton pairs, use the (r-1)-set

    e = S0 union {p_i} union Z.

Adding a free vertex would retain f-3 free vertices and is already gone
or connected. Adding the missing partner of any pair j yields a circuit
of the residue only if B_j subset T. All such j except i are earlier
indices, already gone. Thus e has exactly one current neighbor q_i,
and is free and simplicial. Delete W(i,S0,Z). This eliminates all
circuits for the doubled index i at S0.

For each other (f-4)-subset S of U minus B_i, and each Z, use

    e'=(S intersect S0) union {p_i,q_i} union Z.

The ambient U minus B_i has f-3 vertices, and S,S0 each omit exactly
one of them, so |S intersect S0|=f-5. Consequently |e'|=r-1.
Adding any pair vertex leaves only f-5 free vertices and cannot belong
to the residue. Adding a free vertex in B_i makes a bridge. There are
exactly two possible remaining free vertices outside B_i: they produce
W(i,S,Z) and W(i,S0,Z), of which the latter was just removed. Hence e'
has one current neighbor and is simplicial. This deletes every other
circuit with doubled index i. These free deletions remove only the
specified circuit and do not interfere with later indices.

Induction on the input certificate empties H. This completes the proof.

## 6. Applications and exact status

For the 8-vertex input, its 25 facets are listed in
[small neighborly bridge](small-neighborly-terminal-bridge-agent67.md).
For clarity, the following is a complete independently regenerated
lexicographic tetrahedron certificate, each line (four-set, sole current
bad triple), with concatenated single-digit vertex labels:

```
0137 137
0256 256
1237 127
1256 156
1267 267
1367 136
1236 236
1356 135
1235 235
1345 134
0134 034
0234 023
0123 012
0124 124
0125 015
0126 016
0127 027
0135 035
0136 036
0145 045
0167 067
0245 245
0346 046
0146 146
0246 246
0347 047
0147 147
0247 247
0357 057
0157 157
0257 257
```

All 31 bad triples are removed. Applying the theorem gives co-chordality
of Con_36(G70) on the actual 70-vertex 617-edge graph. The prior
[CM universality theorem](matching-root-cm-universality-agent67.md) proves
Sigma_36(G70) is CM over every field, the prior small-bridge proof gives
that its first CM degree is 36 and that every vertex link is shellable,
and the exact antineighborhood condition excludes any shedding vertex.
The new co-chordal certificate is a fully specified symbolic elimination
using ordinary complete-clutter eliminations, not a claim of explicit
enumeration of its astronomically many circuits.

The same theorem applies to the 13-free-vertex input in
[neighborly terminal bridge](neighborly-terminal-bridge-agent67.md):
its independently recorded 136-step free tetrahedron certificate yields
co-chordality of Con_146(G285). Its CM assertion is also already proved.

**Subsequent resolution:** the [full shellability transfer](matching-root-shellability-transfer-agent67.md) gives complete shellings of both full graphs. Their base Boolean intersections are nonshellable, but this property does not transfer. The earlier order-specific facts remain valid. Both original candidates are rejected; the entire pure-neighborly co-chordal-input matching-root architecture is shellable. In this input class, chordality is equivalent to the free-tetrahedron certificate by Section 2 of the shellability theorem. No converse co-chordality transfer to arbitrary inputs is claimed.
