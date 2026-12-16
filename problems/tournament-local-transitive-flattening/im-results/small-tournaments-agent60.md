# All tournament targets through order seven admit induced-saturated hosts

Agent60, 2026-12-06. Author-level finite classification theorem, extending the public September 2026 partial treatment of Bonamy--Groenland--Johnston--Morrison--Scott, *Infinite induced-saturated graphs*, journal Problem 8.3 (arXiv:2506.08810v3 Problem 23) from order five to order seven. In particular we settle every one of the 56 order-six and 456 order-seven isomorphism types, including the transitive T7 case, with explicit finite or countably infinite constructions. Together with [our previous checkpoint](ordered-cycles-agent60.md), transitive targets T3 through T10 have positive answers. The unbounded Problem 8.3 remains open, and the complete original count does not change.

## 1. Statement

A nonvacuous H-induced-saturated tournament G is H-free, has at least one arc, and reversing any single arc introduces an induced H. For every finite tournament H on 3,4,5,6 or 7 vertices such a countable G exists. The cases through five were already given in the public [September 2026 partial proof](https://github.com/graph-theory-AI/Graph-Theory-LLM-Proofs/blob/main/attacks_retry/2506.08810__02/output.md); we do not claim priority for them. The proof here for six and seven is a finite exhaustive certificate, with exact finite graph theory and an explicit infinite lexicographic lemma. The code is [verify_small_tournaments_agent60.py](../sims/verify_small_tournaments_agent60.py); it uses only the Python standard library, no heuristic solver or probabilistic test.

## 2. Finite circulant seeds

For an odd q and a set R of nonzero residues containing exactly one member of each pair d,-d, let C(q,R) have arc i→j iff j-i∈R, on Z/qZ. All translations preserve arcs. Every arc therefore normalizes to 0→d for some d∈R. When q is prime and R is the nonzero squares (q≡3 mod 4), this is Paley P_q, and multiplication by a square further normalizes every arc to 0→1.

For a fixed target order k, let A(G) be the isomorphism types of induced k-vertex subtournaments of G. In a circulant all these types can be obtained from subsets containing 0, by translation. For d∈R, let B_d be the types of k-vertex subtournaments in G with arc 0d reversed, restricting to subsets containing 0 and d. Every type in

    (intersection over d∈R of B_d) minus A(G)

has G as a single-arc-saturated host. In a Paley tournament only d=1 need be considered. This is both a necessary and sufficient test for the fixed circulant, since an introduced type must contain the changed arc.

The following seeds suffice, together with the infinite hosts below:

* Paley P7,P11,P19,P23,P31.
* Signed circulants with (q, mask) = (11,1),(13,1),(13,5),(17,5),(19,5),(25,141). A mask's d-1 bit selects positive d if one and negative d (q-d) otherwise, for d=1,...,(q-1)/2.

No claim of minimality is made. The checker enumerates all needed subsets, forms their exact orientation masks, looks up isomorphism classes, and computes the displayed intersection and difference. It assigns a host for 53 of the 56 order-six classes, and 411 of the 456 order-seven classes. All remaining classes have the infinite construction in section 3.

## 3. A finite recursive criterion for countably infinite hosts

For a fixed finite arc-transitive tournament B, choose a periodic sequence b in V(B)^N in which every vertex appears. Let L(B) have the countable set of sequences equal to b from some index onward. Distinct sequences are oriented according to their first differing coordinate. This is the lexicographic tournament used in the earlier public treatment. The following full recursive age test and rooted reversal criterion also handle decomposable targets.

A finite tournament A belongs to the age of L(B) iff either |A|≤1 or there is a partition P of its vertices into at least two nonempty blocks, each of smaller size, such that:

1. Every pair of blocks has uniform orientation between them.
2. Their quotient tournament embeds as an induced subtournament of B.
3. Every block's induced tournament belongs recursively to the age of L(B).

Necessity follows by partitioning an embedded finite set at its first nonconstant coordinate. Sufficiency follows by taking a quotient embedding at a chosen coordinate, and realizing the smaller blocks recursively in their disjoint prefix fibers. All prefix fibers have the same age because a finite prefix is arbitrary. This is a finite recursion decreasing the number of vertices. The exact test enumerates every set partition, checks the orientations, and tests quotient embedding by recursively assigning distinct compatible base vertices.

We use the stronger rooted realization observation. Given a member A of this age, a distinguished vertex a, a sequence x of L(B), and a finite fixed prefix of x, one can embed A rooted at x as a, all within that prefix, and moreover each nonroot vertex can be allowed an infinite prefix cylinder independent of the choices of the other vertices. To see this, recurse on a partition as above. Pick the first differing coordinate after the specified prefix at a position where x has the base label assigned to a's block; such positions exist arbitrarily far because x is eventually periodic. Put the other blocks in their assigned fibers and use induction in the root block, always following x. The root-free blocks similarly recurse at deeper coordinates and end with disjoint finite prefix cylinders, whose cross orientations and orientations to x are fixed. Every cylinder is infinite. This also establishes the root-free realization with independently selectable infinite cylinders.

**Lemma.** Let H be a finite tournament outside the age of L(B). Suppose for some arc reversal F=H^e there is a partition of F meeting conditions 1--3, with the reversed endpoints in distinct blocks. Then L(B) is H-free and any nonempty locally finite reversal of its arcs introduces H.

Proof: choose a reversed arc xy, originally x→y, and let k be the first coordinate at which they differ. Their base labels form an arc of B. By arc-transitivity, a quotient embedding of F can be mapped to those two labels for the endpoint blocks in their original F orientation. Use the common prefix and those quotient labels at k; apply rooted realization in each of the two endpoint blocks and root-free realization elsewhere. All nonroot vertices have independent infinite cylinders with the required F relations. Choose them sequentially outside the changed-neighbor sets of x,y and earlier selected vertices, and any prescribed finite forbidden set. Only xy is reversed within the witness, so the resulting tournament is H. Since H is outside the age, the host is initially H-free. Repetition produces arbitrarily many witnesses disjoint outside the root. ∎

The checker implements precisely this lemma. For each target not already assigned a finite host, it tests B in P3,P7,P11,P19,P23. It first rejects B if H belongs to the age, then enumerates all reversals and all partitions of F, retaining one only if the reversed endpoints belong to different blocks, every block is in the age, and the quotient embeds in B with the two roots at 0,1. The endpoint order is the original orientation in F. The embedding search assigns one base vertex at a time and intersects the remaining candidate domains with its appropriate in- or out-neighborhood; all choices are tested. The age recursion is memoized. This produces witnesses for the remaining 3 order-six and 45 order-seven classes.

## 4. Completeness of the finite certificate

Encode a labeled n-vertex tournament by one bit for each pair i<j in lexicographic order, one for i→j, zero otherwise. To enumerate classes, precompute for each permutation p of the n labels the destination pair index of each source bit and whether the orientation is complemented (because p(i)>p(j)). Sweep all 2^(n(n-1)/2) masks in increasing order. When a mask is unassigned, give it a fresh class and assign all its n! permuted masks to that class. A permutation orbit is exactly an isomorphism class, so this partitions the entire finite search space without assuming an external enumeration or database. The checker asserts no conflicting assignments and reproduces 56 classes at n=6 and 456 at n=7.

For each finite host, the subset mask is taken in its actual listed order; because the entire orbit is assigned, its labeling is immaterial. The before enumeration contains all target types by translation, and the postflip enumeration contains every possible new type through the normalized root. For every remaining target the exact recursive test proves absence in the lex host, not merely absence from a finite sample. Each successful partition produces a concrete rooted witness by the preceding lemma. There is also a rational-order one-flip test in the code, but the stated seeds already cover those classes and it assigns none.

Local execution output:

    Explicit T7 circulant: all 12 arc classes PASS
    Order 6: 56 classes; finite 53; rational 0; lex 3; ALL PASS
    Order 7: 456 classes; finite 411; rational 0; lex 45; ALL PASS

Thus all 512 order-six and order-seven types are covered. The infinite assignments satisfy the stronger locally finite property, not merely a single flip. The finite assignments assert only single flips.

## 5. Compact direct certificate for transitive T7

For q=25 and mask=141, R={1,3,4,8,13,14,15,16,18,19,20,23}. Every 6-subset of R contains a cyclic triangle (924 subsets; exact kernel certificate below). Since any transitive 7-set has a first vertex and translations normalize that vertex to 0, the host is T7-free. After reversing 0→d, the following lists are transitive orders, covering all 12 arc classes:

    d     order
    1     1,21,0,15,16,4,19
    3     3,11,6,0,1,4,19
    4     4,2,17,5,0,20,18
    8     5,8,6,21,9,24,0
    13    9,24,12,13,2,0,3
    14    11,24,14,12,2,0,15
    15    2,15,10,5,0,3,18
    16    2,16,17,5,6,0,20
    18    2,17,5,18,6,21,0
    19    6,19,9,7,22,10,0
    20    2,17,5,6,20,21,0
    23    7,22,10,23,11,0,1

[Lean 4.36.0-rc2 finite certificate](../sims/TransitiveSevenAgent60.lean): all six declarations pass with no axioms, including exact normalized out-neighborhood, all 924 six-subsets with triangles, and every root witness. The mathematical translation and source-vertex reduction and complete six/seven-order enumeration are not fully formalized in Lean. The accompanying Python independently verifies the transitive number of the out-neighborhood (5), using the exact recursive formula from our preceding checkpoint, and all 12 witness orders.

## 6. Scope and novelty

The original source is [Bonamy et al., journal DOI 10.4153/S0008414X26102132](https://doi.org/10.4153/S0008414X26102132), Problem 8.3, also [arXiv:2506.08810v3](https://arxiv.org/abs/2506.08810v3). The public September 2026 partial treatment proves the order-three to order-five positive classification and T6, and explicitly lists C3⊕C3 and transitive T_h for h≥7 as untreated. The April 2026 [Xinyue Fan thesis, On Induced Saturation in Graphs and Tournaments](https://hdl.handle.net/10012/23134), abstract and indexed Chapter 5, establishes TT4, TT5, TT6 normality via Paley seeds and a cyclic-composition extension; those known transitive cases are not claimed here. The exact order-six/seven classification and T7 witness appear new relative to these checked sources; broader priority and independent review remain pending. The 2026-05-01 indexed [open-problem record](https://graph-theory-ai.github.io/graph-conjectures/arxiv/AX_induced_saturated_countable_tournament_arc_reversal/) found no general solution. Strong universal saturation was externally disproved, and our finite classifications do not alter that conclusion. No verified distinct-original count increment. For larger orders, the general recursive infinite criterion and small circulant spectra can be reused; the complete unbounded classification is still unresolved.
