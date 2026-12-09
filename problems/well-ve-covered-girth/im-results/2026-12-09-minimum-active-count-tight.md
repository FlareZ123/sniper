# The minimum one-inactive active count is one

**Status:** new structural lemma; proof is a paper proof built on the switch theorem in `A71` and the common-hole disjoint-neighborhood lemma in `A9`. It is not a solution of Q5.6 and does not by itself settle holes without tight pairs.

## Theorem

Assume the standing Q5.6 hypotheses and the established `A71` switch package:

- (G) is finite, simple, has girth at least (7), and (delta(G)ge 3);
- (D) is a maximum-coverage independent isolating set of minimum cardinality (m);
- a private neighbor of a center is **active** when it is adjacent to a hole (a vertex outside (N[D])), and otherwise **inactive**;
- no center in any maximum-coverage configuration has all its private neighbors active;
- the `A71` general switch applies: for a center with one inactive private neighbor and (k>0) active private neighbors, switching to that inactive neighbor and the (k) corresponding holes produces (k) blockers, each with exactly one inactive private neighbor and exactly (k) active private neighbors, one at each of the (k) new holes; each chosen hole is contacted by the blockers.

Among all pairs ((D,v)), with (D) maximum-coverage and (vin D) having at least one active private neighbor, first minimize the number of inactive private neighbors of (v), and then minimize the positive number (k) of active private neighbors subject to that minimum. Then **(k=1)**.

In particular, the higher-active-count branch (kge2) cannot be the extremal branch in the `A71` switch argument.

## Proof

The `A71` all-active exclusion and general switch imply that the minimum inactive-private-neighbor count among active centers is exactly one. Fix an extremal pair ((D,v)) as above, and suppose for contradiction that its minimum active count is (kge2).

Write the unique inactive private neighbor of (v) as (q), and its (k) active private neighbors as (p_1,ldots,p_k). Let (z_j) be the hole adjacent to (p_j). The (z_j) are distinct: if (z_i=z_j) for (i
e j), then (v-p_i-z_j-p_j-v) is a 4-cycle.

Apply the `A71` switch to (v). It gives (k) deleted centers (h_1,ldots,h_k), each with one inactive private neighbor (s_i) adjacent to (q), and exactly (k) active private neighbors, one adjacent to each (z_j). In the switched maximum-coverage configuration
[
D_1=(D\setminus\{v\})\cup\{q,z_1,\ldots,z_k\},
]
the holes are (h_1,ldots,h_k). The private neighbors of (q) are exactly (v,s_1,ldots,s_k): (v) is inactive and each (s_i) is active at (h_i). For each (j), the center (z_j) has exactly one inactive private neighbor (p_j) and exactly (k) active private neighbors, one at each (h_i).

Now switch (z_j) in (D_1), using its inactive private neighbor (p_j) and its (k) active holes (h_1,ldots,h_k). Let (H_j) be a size-(k) blocker set for this switch. The blockers have one inactive private neighbor adjacent to (p_j) and exactly (k) active private neighbors, one at each (h_i).

We may and do choose (H_j) to contain (q). Indeed, (q) is itself a blocker: its private neighbors in (D_1) are (v,s_1,ldots,s_k), with (v\sim p_j) and (s_i\sim h_i), so all are covered by the inserted set ({p_j,h_1,ldots,h_k}). The blockers from any minimal switch have pairwise disjoint open neighborhoods because each has a private neighbor at every common hole (h_i); the same common-hole lemma applies to (q). Thus if a chosen size-(k) blocker set omitted (q), replace any one of its members by (q). The exchange remains valid and has the same size.

For (j\ne \ell), (H_j\cap H_\ell=\{q\}). If (r\ne q) belonged to both, its unique inactive private neighbor (s_r) in (D_1) would be adjacent to both (p_j) and (p_\ell). Since (p_j\sim v\sim p_\ell), this gives the 4-cycle (p_j-v-p_\ell-s_r-p_j). Also (z_\ell\notin H_j) for (j\ne\ell): its inactive private neighbor (p_\ell) is adjacent to neither (p_j) (otherwise there is a triangle through (v)) nor any hole (h_i), so it is not covered by the insertion set for the (z_j)-switch.

Set
[
R=\{q,z_1,\ldots,z_k\}\cup\bigcup_{j=1}^k(H_j\setminus\{q\}),
\qquad
X=\{h_1,\ldots,h_k,p_1,\ldots,p_k\}.
]
The distinctness just proved gives
[
|R|=1+k+k(k-1)=k^2+1,\qquad |X|=2k.
]

Every center in (R) has a private neighbor adjacent to the same hole (h_1): this is true for (q), every (z_j), and every member of (H_j\setminus\{q\}) by the switch conclusion. The `A9` common-hole lemma therefore gives pairwise disjoint open neighborhoods for the centers in (R).

The set (X) is independent. The (h_i) are distinct holes of (D_1); the (p_j) are distinct private neighbors of (v) in (D), hence pairwise nonadjacent; and each (p_j) is inactive relative to (D_1), so it is nonadjacent to every (h_i). No vertex of (X) is adjacent to a retained center in (D_1\setminus R): holes have no (D_1)-neighbor, and (p_j) is private to (z_j\in R).

Finally, (X) covers every private neighbor of every center in (R):
- for (q), (v) is adjacent to each (p_j), and (s_i) is adjacent to (h_i);
- for (z_j), (p_j\in X), and its (k) active private neighbors are adjacent to the (h_i);
- for (r\in H_j\setminus\{q\}), its inactive private neighbor is adjacent to (p_j), and its (k) active private neighbors are adjacent to the (h_i).

The standard exchange lemma (the `A9` bridge) now shows that
[
D_2=(D_1\setminus R)\cup X
]
is an independent isolating set. But
[
|D_2|=m-(k^2+1)+2k
     =m-(k-1)^2<m
]
for (k\ge2), contradicting the minimality of (m). Hence (k=1). (square)

## Exact new-hole criterion and external-coverage sufficient condition

The exact criterion for a proposed deletion/insertion exchange is now formalized in Lean. For (D'=(D\\setminus R)\\cup X), define its newly uncovered set
\[
U(D,R,X)=\{w:\; w\\notin N[X],\; w\\notin D\\setminus R,\; N_D(w)\\subseteq R\}.
\]
Equivalently, (w\in U(D,R,X)) precisely when (w) is not covered by (D'). Therefore (D') is isolating **if and only if** (U(D,R,X)) is independent. The equivalence is Lean-checked by `NewHole`, `newHole_iff_uncovered`, and `exchange_isolating_iff_new_holes_independent` in `GirthSevenHigherActive.lean`.

A convenient stronger sufficient condition is also Lean-checked: every neighbor (w) of every removed center (r\in R) is either covered by (X) or has a neighbor in the retained centers (D\\setminus R). This is `exchange_isolating_external`; the original private-leaf/disjoint-neighborhood exchange is proved as a corollary. It is useful when one wants to preserve coverage of all exposed boundary vertices, but it is not necessary: a newly uncovered boundary vertex may remain a hole safely if all its neighbors are covered.

The new-hole partition is also Lean-checked. Every newly uncovered vertex is either an original hole, a removed center, or an exposed boundary vertex (a vertex outside (D\cup R) that had at least one (D)-neighbor, all of whose (D)-neighbors were removed, and which is not covered by (X)). Original holes are independent, removed centers are independent, and the two classes are anticomplete. Thus any failure of the new-hole independence test must involve at least one exposed boundary vertex: an exposed-exposed edge, an exposed vertex adjacent to an old hole that remains uncovered, or an exposed vertex adjacent to a removed center that remains uncovered. The Lean declarations are `newHole_partition`, `old_holes_independent`, `removed_centers_independent`, and `removed_centers_antiholes`. First, a useful case is already settled: if two anticomplete tight cycles have disjoint boundary sets, then their four centers have pairwise-disjoint open neighborhoods. Within each cycle this follows from the common-hole girth-seven lemma; across cycles, a common neighbor would be a shared boundary vertex. The local insertion sets (one hole and one inactive leaf per cycle) are independent and cover all private leaves, so the original exchange bridge gives a simultaneous size-preserving isolating rotation. Thus the unresolved anticomplete case is precisely the one with a shared boundary vertex, not merely anticompleteness itself. This gives the correct gate for simultaneous rotations of anticomplete tight 7-cycles. If (R) is the union of their two-center sets and (X) the union of their local rotation sets (one hole and one inactive leaf per cycle), a shared boundary vertex (w) adjacent to centers from two different cycles may enter (U(D,R,X)). Anticompleteness of the cycles alone does not show that (U(D,R,X)) is independent. The genuine obstruction is an edge between two newly uncovered vertices—for example, a shared boundary vertex (w\in U(D,R,X)) adjacent to an external hole (x\in U(D,R,X)). If (x) is covered by (X) or a retained center, that edge is harmless.

The same Lean file proves the local obstruction: if a removed center (r\in R) and a neighbor (w) both lose all coverage, then (rw) certifies that the exchange is not isolating. The min-degree condition ensures a shared boundary vertex has an external neighbor, but does not determine whether that neighbor lies in (U(D,R,X)). The concrete next subproblem is therefore to prove independence of the full newly uncovered set for anticomplete-cycle rotations, or augment (X) at a net cost that still beats (|R|).

## What this does and does not settle

This closes the **extremal minimum-active-count** branch of `A71`: its selected center is necessarily tight (one inactive and one active private neighbor), so the tight-pair mechanism is not merely an optional (k=1) special case of the higher-active switch.

It does **not** prove that every active center in every maximum-coverage configuration is tight. Nor does it rule out holes with active neighbors only from centers having more than one active private neighbor, and it does not eliminate anticomplete tight cycles. Those remain the main Q5.6 obligations. In particular, do not infer that every hole has a tight pair from this theorem.

The proof uses the girth-seven exchange lemmas and the `A71` switch package; the minimum-degree hypothesis is not used in this particular collapse. The structural construction above is not yet formalized end-to-end in Lean.