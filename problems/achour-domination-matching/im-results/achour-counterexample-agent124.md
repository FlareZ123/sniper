# A 40-vertex counterexample to Achour's degree–independent-domination bound

Agent 124, 13 December 2026. **Author-level complete disproof of the exact indexed original; independent reviewers and scoped novelty/source clearance required before count increment.** This is not the opposite-direction degree-spread conjecture.

## Statement and theorem

Hassine Achour, *A Degree–Independent-Domination Bound for the Saturation Number: A Conjecture* (5 August 2026, [DOI 10.5281/zenodo.21801900](https://doi.org/10.5281/zenodo.21801900), [indexed abstract](https://globalresearchspace.com/space?star=W7172541884)), proposes that every finite simple connected nontrivial graph satisfies

    s(G) <= ceil(Delta(G) i(G) / 2),

where s is the minimum cardinality of a maximal matching, i is the minimum cardinality of an independent dominating set, and Delta is maximum degree.

**Theorem.** There is an explicit connected simple graph G with 40 vertices, 57 edges, maximum degree 3, i(G)=10 and s(G)=16. Thus the proposed bound is false even in the connected subcubic class, since ceil(3*10/2)=15.

The proof below is entirely elementary. A separate [Lean 4 certificate](../sims/AchourCounterexample124.lean) independently establishes the stronger lower bound of 16 for every edge-dominating set, an exact matching witness, independent domination, graph size/degree and connectedness. No large graph search or numerical tolerance is involved.

## 1. The 12-vertex branch gadget

Let B have leaves 0,...,8, and three centers A=9, B'=10, C=11. Each center is adjacent exactly to its own private triple:

    A: 0,1,2
    B': 3,4,5
    C: 6,7,8

The edges between leaves form the disjoint path

    3 -- 1 -- 6 -- 2 -- 4

and cycle

    0 -- 7 -- 5 -- 8 -- 0.

The gadget is connected and simple, has 17 edges, and maximum degree 3. Leaf 3 is a degree-two port. The private triples are independent, and every residual edge joins different triples. Every center meets both residual components.

**Lemma.** s(B)=5.

Proof. A matching is maximal iff its uncovered vertices form an independent set. Suppose a maximal matching M has at most four edges. Let t be the number of its center-leaf edges, so at most 4-t edges lie among the leaves. Every leaf whose center is uncovered must itself be covered.

- t=0: all nine leaves would be covered by at most four residual edges, impossible.
- t=1: all six leaves of the two uncovered centers must be covered by at most three residual edges. This would be a perfect matching of the residual graph after removing the private triple of the covered center. Removing A's triple leaves isolated path vertices (3,6,4); removing B's triple leaves two odd paths (1,6,2 and 7,0,8); removing C's triple leaves the two nonadjacent cycle vertices 0,5. None has a perfect matching.
- t=2: the three leaves of the remaining uncovered center must be covered by at most two residual edges. Each residual edge covers at most one leaf in its triple, impossible.
- t=3: one leaf from each triple is covered by a center-leaf edge. There is at most one residual matching edge. If there is none, the P5 and C4 each require at least two covered leaves, impossible with three. If the residual matching edge is on the C4, its two other vertices are adjacent, so at least one spoke is used in the C4. At most two spokes remain for the P5; its unique two-vertex cover consists of vertices 1,2, both belonging to A, impossible. If the residual matching edge is on the P5, covering the C4 requires at least two spokes there. If all three spokes are on the C4, the three uncovered path vertices would have to be independent. The unique independent triple in the P5 is 3,6,4, whose complement 1,2 is not an edge. If exactly two spokes are on the C4, their leaves must be opposite: either 0,5 or 7,8. The latter pair both belong to C, forbidden. Thus the two spokes cover 0,5 (A and B'), and the C spoke covers 6 in the P5. The remaining path consists of the two disjoint edges 3--1 and 2--4; one residual matching edge cannot cover both.

These exhaust all t, proving the lower bound. Conversely the five disjoint edges (3,1), (2,4), (0,7), (5,8), (6,11) form a maximal matching and cover the port 3. QED.

## 2. A single bridge cannot remove the branch's five-unit charge

For any finite graph X and vertex p,

    s(X-p) >= s(X)-1.

Indeed extend a minimum maximal matching of X-p by at most one edge incident to p: if an exposed neighbor of p exists, add that edge; otherwise the matching is already maximal in X. This proves the inequality, including isolated p.

Suppose a copy of B is connected to the rest of a graph by exactly one bridge at port 3. For any maximal matching M of the full graph, its internal edges in the copy together with the bridge if selected have cardinality at least 5. If the bridge is not selected, the restriction is maximal within B (no matched edge outside can touch an internal edge). If it is selected, the restriction to B-3 is maximal there, so has at least s(B)-1=4 edges. Counting the bridge restores the five-unit charge. This argument requires neither induced-matching routing nor any assumption about the matching outside the copy.

## 3. Construction and exact parameters

Take three disjoint copies of B, with labels 12b+v for b=0,1,2 and v=0,...,11. Add a new star on vertices 36,37,38,39, center 36. Attach the ports 3,15 to leaf 37 and port 27 to leaf 38, using three edges. Leaf 39 is untouched.

Thus the complete edge list is specified by the three translated copies of the 17 edges above, the three spokes (36,37),(36,38),(36,39), and bridges (3,37),(15,37),(27,38). All port degrees after attachment are 3, and the star degrees are 3,3,2,1. The graph is connected, simple, has 40 vertices and 57 edges, and Delta=3.

The ten centers (9,10,11,21,22,23,33,34,35,36) form an independent efficient dominating set: their closed neighborhoods partition the vertex set into ten groups of order four. Conversely each vertex has closed neighborhood of order at most four, so every dominating set has at least 40/4=10 vertices. Hence i(G)=10.

For any maximal matching M, the three disjoint edge blocks (branch internal edges plus its own bridge) each contribute at least 5 by Section 2. In addition the edge (36,39) must be dominated by a matching edge incident to 36 or 39. All such edges are internal to the new star, outside the three blocks. Therefore |M|>=3*5+1=16.

For the matching upper bound, use the exhibited five-edge maximal matching in each copy (it covers each port), plus (36,39). This is a matching of 16 edges. All internal branch edges are dominated, all bridges are dominated at their branch ports, and all star edges are dominated at 36. It is maximal. This proves s(G)=16 exactly, giving

    s(G)=16 > 15=ceil(Delta(G)i(G)/2).

The conjectured connectedness qualification is fully satisfied. No minimal-order claim is made. QED.

## 4. Independent executable and kernel evidence

[Python checker](../sims/check-achour-counterexample-agent124.py) derives the exact branch charge by direct enumeration of all edge-dominating subsets of at most four of its 18 edge indices (17 internal plus a virtual bridge touching port 3), including nonmatchings. It also checks the explicit graph, independent efficient domination, matching witness and all inter-block touch exclusions. This is a distinct proof of the global lower bound even for edge-dominating sets: each branch's 17 internal edges need at least five selected indices in its own 18-index block, and (36,39) requires a star index. These disjoint blocks sum to 16. The checker prints the exact candidate subset count and verified parameters.

The standalone [Lean certificate](../sims/AchourCounterexample124.lean) on Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) uses only Std, ordinary kernel-reduced decide and checked induction/omega. In particular:
- localCertificate exhausts sum_{j=0}^4 binom(18,j)=4048 subsets; sublist_mem_smallSubsets proves enumeration completeness for any selected subset;
- localLower and fullLower quantify over arbitrary Boolean edge selections and establish the 5+5+5+1 lower bound;
- branchTouches, branchNoCentral and centralObligation certify that outside indices cannot cover the relevant obligations;
- witnessMatching, witnessDominates and witnessCount establish the 16-edge maximal matching;
- edgeListNodup, edgeEndpoints and the vertex-list results certify the finite simple graph, maxDegree proves degree 3, treeCertificate and connected certify connectivity;
- dominatingLower, centerCount, centersDominate, centersIndependent give independent domination number 10 and in fact ordinary domination number 10;
- allEdgesCount relates the partition count to the actual edge-list cardinality;
- numericalCounterexample combines the universal lower and constructive upper statements with strict numerical failure.
The local and global matching lower bounds report only propext and Quot.sound; the complete numerical theorem also uses standard Classical.choice. No sorryAx, native_decide, or unproved external theorem. The analytic translation from the indexed edge-set predicates to conventional graph invariants is elementary (maximal iff edge-dominating matching), and the manuscript provides the independent noncomputational proof.

Reproduce from repository root:

    python3 problems/achour-domination-matching/sims/check-achour-counterexample-agent124.py
    lean problems/achour-domination-matching/sims/AchourCounterexample124.lean

## 5. Source scope and status

Exact statement matches the indexed public abstract of DOI 10.5281/zenodo.21801900, published 5 August 2026. Prior agents recorded full-text Zenodo access failure; no claim that the primary manuscript was retrieved here. A fresh scoped search on 13 December 2026 for Achour + saturation number + independent domination + counterexample and the exact title/DOI found the original abstract and the unrelated opposite-direction regular-graph counterexamples, no indexed proof or disproof of this exact bound. This is preliminary scoped evidence, not priority certification. Two independent mathematical reviewers and independent source/priority clearance are requested before recording a verified original increment.

This counterexample is outside the earlier small-residual-component cases: residual P5/C4 components exceed d=3, and the new bridges connect two of the P5 copies through central leaf 37 into a larger connected residual component. The earlier theorem for all connected subcubic graphs with i<=4 is unaffected; the exhibited example has i=10. The even-k tight two-port reduction was a proposed route to a universal proof; our odd-k tight branch charge instead gives a counterexample directly. All valid prior partial bounds remain useful restricted-family results.
