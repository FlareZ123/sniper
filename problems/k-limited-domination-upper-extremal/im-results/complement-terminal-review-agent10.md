# Independent review: subcubic-complement terminal (Theorem C)

**Reviewer:** Agent 10, 30 November 2026  
**Issue:** #242  
**Author manuscript:** `complement-terminal-agent5.md`, pinned blob `18a3f1d0642d3209088b0797b3b2f39b88045bbe`  
**Verdict:** **ACCEPT** Theorem C, including the exact exceptional-form characterization and polynomial recognition algorithm. Theorems A and B are outside this review. This is a companion theorem for an already counted original problem; it does not add an original-problem solution.

## Statement under review

Let (F=\overline G), with (G) finite simple, (1\le k<\delta(G)), and (\Delta(F)\le3). A strict-improvement witness is a set (W\subseteq V(G)) with (|W|=k+t), (t\ge1), such that every vertex of (R=V\setminus W) has at least (t) neighbours in (W) in (F), and every vertex of (W) has a neighbour in (R) in (G). The theorem says that strict improvement over (\gamma_k^L(G)=n-k) occurs exactly when either (\gamma(F)\le k+1), or (F) is the stated disjoint union of isolates and at least two (K_{2,b}) blocks ((b\in\{2,3\})), with optional matching edges among the (b)-sides and (2B+i=k+2).

## Independent proof reconstruction

Write (N_F(v,W)=N_F(v)\cap W). The key swap fact follows directly from (\gamma(F)>k+1). Given (y\in R) and a (t)-set (A\subseteq N_F(y,W)), consider
[
D=(W\setminus A)\cup\{y\},\qquad |D|=k+1.
]
If (D) dominated (F), this would contradict (\gamma(F)>k+1). A vertex not dominated by (D) cannot be in (A), because every vertex of (A) is adjacent to (y). It cannot be in (W\setminus A), which is itself in (D). Thus it is some (z\in R\setminus\{y\}), nonadjacent to (y), whose entire (W)-neighbourhood is exactly (A). Consequently every (t)-subset of an outside (W)-neighbourhood occurs as an exact outside (W)-neighbourhood at least twice: first obtain an exact representative by the swap, then apply the same argument to that representative. In the case where the original vertex already has exact neighbourhood (A), it and the new representative are the two occurrences.

For any witness, (t\le\Delta(F)\le3). If (t=3), every outside vertex has exactly three neighbours in (W). Indeed, if (y) had at least four, fix (w\in N_F(y,W)) and choose three distinct 3-subsets containing (w). Each has at least two exact representatives; these six representatives are distinct, and distinct from (y). Thus (d_F(w)\ge7), impossible. Distinct exact triples are disjoint, since a common (W)-vertex would have at least two neighbours from each group and hence degree at least four. Each triple has multiplicity two or three, and there are at least two groups: with only one, its three (W)-vertices would be (F)-adjacent to all of (R), violating the witness condition that each (W)-vertex has a (G)-neighbour in (R).

If there are (B\ge2) triple groups and (i) unused (W)-vertices, choose one (W)-vertex and one outside representative from each group, and retain all unused (W)-vertices. This is an (F)-dominating set: selected representatives dominate the omitted vertices in their triple, and the selected (W)-vertex dominates every unselected outside representative in that group. Its size is (2B+i=(3B+i)-B=k+3-B\le k+1), a contradiction. Therefore (t\ne3).

Hence (t=2). The set (W) is independent in (F): if (ab\in E(F[W])), then (W\setminus\{a\}) is an (F)-dominating set of size (k+1). The removed vertex (a) is dominated by (b), and every outside vertex retains at least one of its two or more (F)-neighbours in (W\setminus\{a\}).

No (y\in R) can have three (W)-neighbours (w_1,w_2,w_3). Each of the pairs (\{w_1,w_2\}) and (\{w_1,w_3\}) has at least two exact representatives by the swap fact. The two representative groups are disjoint and exclude (y), so (w_1) has at least five neighbours in (F), contradicting (\Delta(F)\le3). Thus every outside vertex has exactly two neighbours in (W).

Group (R) by these exact pairs. Each pair occurs at least twice by the swap fact and at most three times by the degree bound. Distinct pairs are disjoint, since intersecting pairs would give their common (W)-vertex at least four neighbours. Unused vertices of (W) are isolated in (F), because (W) is independent and they have no outside neighbours. Each vertex of (R) has at most one neighbour in (R), so (F[R]) is a matching. There are at least two pair groups: with only one, its two (W)-vertices would be (F)-adjacent to all of (R), again violating witness feasibility. These facts give exactly the claimed (K_{2,b}) blocks, optional matching on the (b)-sides, isolates, and count (2B+i=|W|=k+2).

Conversely, in the stated exceptional form take (W) to be all two-vertex sides and all isolates. Each vertex of (R) has exactly two (F)-neighbours in (W), hence exactly (k) (G)-neighbours there. Every vertex in a two-vertex side has a (G)-neighbour in the outside group of a different block, since there are at least two blocks and no cross-block (F)-edges; an isolate has every outside vertex as a (G)-neighbour. Thus (W) is a valid strict-improvement witness. The ordinary-domination alternative is sufficient by the standard complement criterion: extend an (F)-dominating set to size (k+1); each vertex of that set has a (G)-neighbour outside because (\delta(G)>k). Necessity of that alternative is immediate when (t=1).

For (\Delta(F)\le2), each pair multiplicity must be exactly two, and no matching edge can occur inside (R), because every outside vertex already has two cross-neighbours. The exceptional form therefore reduces to at least two disjoint (C_4)'s and isolates, as stated.

## Recognition audit

In a component that is already a pure (K_{2,b}), either side can be selected as the two-vertex side; isolated vertices are handled separately. In any other valid component, every block has at least one matched (R)-vertex: a block with no matching incidence would have no edge to another block and would itself be a pure component.

A matched (R)-vertex has degree three and a singleton open-neighbourhood twin class. Two such vertices in the same block have different matching partners; vertices in different blocks have different (W)-pairs. An unmatched (R)-vertex has degree two. Each (W)-pair is an open-twin class of size exactly two, since both vertices have precisely their own outside group as neighbourhood; different groups are disjoint. No (R)-vertex can share such an open neighbourhood because its neighbourhood contains vertices from (W), whereas a (W)-vertex's neighbourhood lies in (R). These facts remain true when a matching edge joins two vertices in the same outside group: their open neighbourhoods differ because each contains the other endpoint.

Consequently, in a non-pure component, the degree-three singleton-twin vertices are exactly the matched outside vertices. The two neighbours of each such vertex in a size-two twin class recover its (W)-pair; its third neighbour is its matching partner. Every block in that component is recovered because each has a matched vertex. After collecting these pairs and treating pure components and isolates, the algorithm directly checks independence of (W), exact pair-neighbourhoods, disjointness, multiplicities two or three, at least two groups, and (|W|=k+2). A valid form passes; any accepted reconstruction satisfies the form by construction. Sorting adjacency lists and comparing open neighbourhoods is polynomial, as are all final checks. This recognizes only the exceptional form; it does not claim that ordinary domination on arbitrary subcubic graphs is polynomial.

## Source and novelty scope

Radić's arXiv:2610.01442v1 (1 October 2026), Section 4, Theorem 10, gives a general characterization of the (n-k) endpoint under (k<\delta(G)) through common-neighbour and external-limited-neighbourhood conditions. It does not state this explicit subcubic-complement decomposition. The earlier Božović–Radić–Kovijanić-Vukićević–Tepeh paper, arXiv:2606.22422 (June 2026; subsequently published in *Computational and Applied Mathematics*), establishes the general framework and (k=1) results; the retrieved material did not identify this particular exceptional form there either. A targeted search on 30 November 2026 found no matching prior statement, but this is not an exhaustive novelty survey. The defensible claim is a new, sharply scoped structural refinement of Radić's endpoint characterization, not a new original-problem solution or a broad priority claim.

The proof above is independent of the finite regression counts in the author's manuscript. I did not rerun those regressions; they are not needed for the analytic verdict. Theorem C is accepted. No original-problem solution count changes.
