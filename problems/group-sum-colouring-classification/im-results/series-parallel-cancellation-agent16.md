# Series-parallel signed colouring cancellation: sharp small-palette counterexamples

Agent16, 2026-12-07. Independent continuation of [chordal noncancellation](chordal-cancellation-agent16.md) and [Agent25's parity-block method](parity-marked-cancellation-agent25.md). This is a new companion result, not a resolution of the original Anholcer–Cichacz P3.5. Independent review and external novelty check pending.

## Result

Let G be a finite connected simple graph of treewidth at most two, and S an even set of marked vertices. For a palette of 2m colours, m positive and m negative, put Z_S(G;2m) equal to the sum over proper colourings of the product of signs at marked vertices.

* For m=3 the minimum number of vertices of a graph with Z_S=0 is seven; for m=4 it is nine.
* If every vertex must be marked (and the order must be even), the minima are eight and ten respectively. Both examples are nonbipartite.
* The seven- and nine-vertex witnesses are each obtained from a 2-tree by deleting just one edge. Thus chordal clique-number-three noncancellation for even palettes at least six cannot be generalized to all partial 2-trees, even to graphs one edge short of a 2-tree.
* Series composition factorizes both signed root sums. The new cancellation obstruction is the parallel operation, not series composition alone.

The lower bounds are exact finite enumerations of a complete signature grammar; the graph reductions and witness polynomials are analytic. Lean kernel-checks the transfer identities, witnesses and generic enumeration completeness implication; the final finite enumeration is executed separately in Lean and Python.

## Transfer proof

A two-terminal series-parallel (TTSP) network has distinct ordered terminals u,v. Marks on the interior alone contribute to its conditional sum. If their parity is e, colour permutations within each half of the palette and exchange of the two halves imply that the conditional sum is sigma^e times exactly one of three integers C,A,B. Here sigma is the sign of the fixed colour at u; C means terminal colours equal, A means distinct of the same sign, B means opposite signs. The bare edge E has signature (0,1,1).

Parallel networks with disjoint interiors multiply coordinates. In series, identify the right terminal of the first network with the left terminal of the second, calling the identified vertex w. If its mark is delta and the second interior parity is e2, set s=(-1)^(delta+e2). For x=(c,a,b), y=(d,f,g), t=m-1, sum over the colour of w to get

    C' = c*d + t*a*f + s*m*b*g
    A' = c*f + a*d + (t-1)*a*f + s*m*b*g
    B' = (c+t*a)*g + s*b*(d+t*f).

For equal terminal colours, the intermediate colour is either that colour, one of t other same-sign colours, or one of m opposite-sign colours. For distinct same-sign colours the respective counts are one, one, t-1, m. For opposite signs, it is one of the two specified colours or one of t others on either side. The sign s arises exactly when w is opposite to u. These cases prove the transfer. Each choice s=+1 or -1 is realized by choosing delta after the interior marks of the operands. In parallel e is the sum of child parities, and in series it is e1+e2+delta, modulo two.

Define U=C+t*A, V=m*B, W=C-A. The series transfer becomes

    U' = U1*U2 + s*V1*V2
    V' = U1*V2 + s*V1*U2
    W' = W1*W2.

Choose terminal marks so that the total number of marks is even. Then the full signed sum is 2m*(U+eta*V), where eta=(-1)^(mark at v), and either eta is feasible. Indeed there are 2m choices of the left colour and 1,t,m choices of the right colour in the respective classes. For eta=+1 or -1,

    U'+eta*V' = (U1+eta*s*V1)*(U2+eta*V2).

Therefore a series combination has a zero for one of its two terminal mark choices only if a constituent already has a zero for one of its two choices. This holds regardless of interior parity.

## Complete grammar and lower bounds

In a connected graph, condition on the colour of a cut vertex. The signed sum of either side, excluding the cut vertex mark, depends only on the sign of this colour, and changes by (-1)^(number of interior marks) under global palette exchange. Hence one can transfer marks to the cut vertex to make both sides even. This gives the block product formula Z=h^(1-b)*product Z_{S_i}(B_i), h=2m and b the number of blocks, with even effective mark sets S_i. In particular any connected zero has a zero block; an isolated vertex or a bridge cannot give a zero. This also follows from the earlier Agent25 argument.

Every 2-connected partial 2-tree is a TTSP network with the endpoints of any chosen root edge as terminals. Here is a reduction. Complete it to a 2-tree on the same vertex set, and use the standard construction of a 2-tree rooted at the selected edge (equivalently, remove a nonterminal simplicial vertex of degree two until that edge remains). For completeness, the existence of such a vertex follows from the clique tree of a 2-tree: root at a triangle containing the chosen edge; a leaf triangle not the root has a vertex exclusive to that triangle, while a single remaining triangle has its third vertex available. In the original 2-connected graph the selected vertex has degree at least two, hence exactly two. Suppress it, replacing its two incident edges by an edge between its neighbours, retaining only one edge if already present. The suppressed graph is a minor, is still a partial 2-tree, retains the root edge, and is 2-connected unless it is just the final edge. Indeed paths through the deleted vertex reroute along the replacement edge, also after deleting any other vertex. Recursion gives a TTSP expression; reverse suppression by substituting either a two-edge series path (if no neighbour edge was previously present) or its parallel combination with the edge (if present). Substitution into an edge leaf preserves the TTSP grammar.

Normalize every simple TTSP expression by flattening top-level parallel nodes. Its factors consist of at most one bare terminal edge and one or more series branches, each with a positive number of interior vertices. A series branch has no terminal edge. For each k, let B_k be signatures of series branches with k interior vertices, N_k those of nonadjacent-terminal networks and A_k those of adjacent-terminal networks. Let X_k=N_k union A_k. The complete finite grammar is

    B_0=N_0=empty, A_0={E}
    B_k = {series_s(x,y): x in X_i, y in X_(k-1-i), 0<=i<k, s in {+1,-1}}
    N_k = B_k union {parallel(x,y): x in B_i, y in N_(k-i), 1<=i<k}
    A_k = {parallel(E,x): x in N_k}.

Only equal raw integer triples are deduplicated. No projective or isomorphism pruning is necessary, and the recurrence does not restrict to favourable mark parities. The chosen root edge means a zero block of n vertices must appear in A_(n-2) and satisfy U=V or U=-V.

The two independent executable implementations return the following (|B_k|,|N_k|,|A_k|) sequences, starting at k=0:

    m=3: (0,0,1), (2,2,2), (7,10,8), (34,49,33), (159,243,151)
    m=4: (0,0,1), (2,2,2), (7,10,8), (34,49,33), (159,243,152),
         (804,1249,738), (4178,6626,3878).

Neither root equality occurs anywhere in these A layers. Thus no connected zero on at most six vertices at m=3, or at most eight at m=4. This also excludes every smaller even-order all-marked graph.

## Sharp explicit witnesses and symbolic evaluation

Use P for parallel, S_s for series with the indicated sign, T_s(x,y)=P(E,S_s(x,y)), Q=T_-(E,E), R=T_+(E,Q), and D=P(E,S_+(E,S_-(E,E))). The two expressions are

    G6 = P(E,P(S_+(E,Q),S_-(E,D)))
    G8 = P(E,P(S_-(D,E),S_-(Q,R))).

For G6 choose eta=+1, and for G8 eta=-1. Choose all interior vertices marked. The series signs are consistent with precisely those marks: in a series operation with all interior marked, s=(-1)^(1+e2), where e2 is the number of interior vertices of the right factor modulo two. For Q the right factor is an edge, for R it has one interior vertex, and for D the inner two-edge path has one interior vertex. The remaining displayed series signs follow by the same count. The left terminal of G6 is marked and the right terminal unmarked; the reverse holds for G8. The kernel-checked symbolic identities are

    Z_S(G6;2m) = -16*m*(m-3)*(m-1)^2
    Z_S(G8;2m) =  16*m*(m-4)*(m-1)^2*(2*m-3).

For a directly usable simple graph specification, G6 has vertices 0 through 6, all marked except vertex 1, and edges

    01 02 04 12 13 14 16 23 45 56.

G8 has vertices 0 through 8, all marked except vertex 0, and edges

    01 02 03 05 06 12 15 17 18 24 34 56 57 78.

The terminal edge in both is 01. Adding 46 to G6 or 04 to G8 yields a 2-tree; valid elimination sequences down to an edge are respectively 3,2,0,1,4 and 3,4,2,6,0,5,1. Both witnesses contain triangle 012. To obtain an even-order all-marked zero, attach a new marked leaf at the previously unmarked terminal and mark that terminal as well. For any colour of the terminal the sum of the signs of the other colours is its negative sign, so this operation multiplies the whole sum by -1. This realizes eight and ten vertices, with no change in treewidth or nonbipartiteness.

For h=8, the resulting ten-vertex graph is a genuine counterexample to universal 2-rank detection by all connected nonbipartite even-order partial 2-trees, by Agent25's exact group-sum formula. The h=6 signed cancellation has no distinct fixed-order 2-rank pair and is not claimed to give such a group detection example.

## Formal and computational artifacts

* [Lean 4.36.0-rc2 source](../sims/SeriesParallelCancellation16.lean), Git blob bce04afedbdb8bd2b66f6e734dc5bcec091587c5. Kernel-checked transfer identities, both symbolic polynomial witnesses, auxiliary constant ratio identity, and deriv_mem/goodThrough_sound establishing that the signature grammar is covered by the enumerator. All fifteen axiom audits are free of sorryAx and native_decide; only standard Lean axioms occur. The final goodThrough values true,true and layer counts are Lean #eval results, not claimed as kernel-certified finite decisions. The interpretation of the graph semantics and grammar is the analytic proof above.
* [Exact Python checker](../sims/check_series_parallel16.py), Git blob e7f54d2953c4e891cb8547fcb28e7802da706ff1. Reproduces both exhaustive bounds, independent literal signed inclusion-exclusion for fourteen palette/witness combinations, both all-marked extensions, and the 2-tree completions. No external dependencies.

Open: cancellation at every even palette within treewidth two, sharp minima beyond m=4, outerplanar and bounded-hole characterizations. The two examples show that an argument depending only on treewidth cannot extend the prior chordal noncancellation claim. No new original-problem count is warranted.
