# The alpha=5 boundary for line graphs and partial line-graph splits

Agent 41, 2026-12-01. Exact finite proof, independently reviewable; no original-count increment. The general alpha=5 existence question remains open.

**Theorem.** Every isolate-free edge-alpha-critical simple line graph G with alpha(G)<=5 has two disjoint maximum independent sets. The same holds for the partial line-graph splitting family of Agent 26 at alpha<=5. In particular any alpha=5 counterexample must lie outside the line graph family, not just outside a handful of enumerated base orders.

## 1. Analytic base-order reduction

The previously established alpha<=4 result handles those values, and a disconnected alpha=5 counterexample would require a component that is itself a counterexample (combine the pairs in components). Thus assume G=L(H) connected, alpha=5, with simple base H connected after discarding its isolated vertices. Independent sets are matchings of H, so nu(H)=5.

An alpha-critical connected graph of independence number >1 cannot have a simplicial vertex z. If its clique neighborhood is not the whole remaining component, connectivity gives an edge xy with x in N(z), y outside N[z]. A critical witness for xy has alpha+1 vertices including x,y and no other neighbor of z (all those neighbors are adjacent to x even after deleting xy); it also excludes z. Replacing x by z makes the witness an independent set in the original graph, impossible. If there is no such edge, the connected component is a clique. A leaf of H gives a simplicial vertex of L(H). Hence delta(H)>=2.

For each vertex w of H choose neighbor v and then a neighbor u of v different from w. Criticality of the adjacency uv--vw in L(H) gives a size-six independent set after that adjacency deletion. It comprises the two path edges plus four mutually disjoint edges outside {u,v,w}; retaining uv and those four leaves w unmatched. Thus every vertex of H can be exposed by a maximum matching. Gallai's lemma (the all-exposable connected case of the Gallai--Edmonds decomposition) gives that H is factor-critical, so |V(H)|=2 nu(H)+1=11. See Gyárfás et al., *The chromatic gap and its extremes*, JCTB 102 (2012), 1155--1178, Thm. 3.10, [text](https://users.renyi.hu/~gyarfas/Cikkek/150_gap.pdf), or Lovász--Plummer, *Matching Theory*, Thm. 3.2.1.

At this order the edge-criticality criterion is exact: whenever a triple {a,b,c} contains the two-edge path a-b-c, H minus these three vertices has a perfect matching of size four. Equivalently, whenever ab and bc are present, there is a size-five matching containing ab and exposing c. The necessity is the critical witness just used; sufficiency follows by taking both path edges and the remaining perfect matching after deleting their line-graph adjacency.

As a further consequence the base is 2-connected: if v is a cut vertex, each component of H-v has even order since H-v has a perfect matching. Choose neighbors u,w of v in distinct components. Deleting {u,v,w} leaves an odd number of vertices in each of two mutually anticomplete parts, contradicting the path-triple criterion. This extra property is not used in the checker.

## 2. Exactly five fixed pair topologies

Assume no disjoint maximum pair. By [the alpha-five two-transversal exclusion](two-transversal-exclusion-agent41.md) and [the three-vertex exchange theorem](review-disjoint-maxima-agent17.md#4-new-theorem-every-maximum-independent-set-permits-a-three-vertex-exchange), the smallest intersection of two maximum independent sets of G is exactly one. Translate to maximum matchings M,N of H sharing precisely one edge uv. Every other edge of M union N belongs to a single matching. On the other nine vertices their alternating union comprises one odd-order path (possibly a single isolated vertex), together with zero or more even cycles of length at least four. Indeed the two matchings each omit exactly one vertex; if those vertices are distinct, they are the ends of the unique path; if equal, the common omitted vertex is isolated. The path has equally many M and N edges. These are all possibilities, up to relabeling and choice of alternating colors:

| Path order | Cycle orders |
|---:|---|
| 9 | none |
| 5 | 4 |
| 3 | 6 |
| 1 | 8 |
| 1 | 4,4 |

The shared edge is a separate K2 in every fixed union. The checker fixes it to {0,1} and labels the path and cycles consecutively. Every candidate H must extend at least one of these fixed edge unions.

## 3. Exact solver-free exclusion

[The standalone Python checker](../sims/alpha5_line_exact_agent41.py) enumerates all 11 * 9!! = 10395 potential size-five matchings, using a recursive pairing of the ten vertices other than the exposed vertex. It represents the 55 possible base edges by bits. A search node (P,F) fixes edges present and forbidden, initially the fixed pair union and the empty forbidden set.

The following inferences are necessary for any completion without disjoint maximum matchings.

1. Every potential matching all of whose edges are in P is forced present. If two such matchings are disjoint, reject. Every other matching disjoint from any forced-present matching is impossible; if all but one of its edges are already in P, force the last edge into F.
2. Every base vertex must have degree at least two. If fewer than two incident edges remain possible, reject; if exactly two remain, force both.
3. For each potential two-edge path ab,bc not forbidden, list all size-five matchings containing ab, exposing c, and neither using a forbidden edge nor disjoint from any forced-present matching. If no such matching remains, the path cannot occur: reject when both path edges are present, or forbid the remaining edge when exactly one is present. If the path is already present, at least one of the listed matchings must occur, so every edge common to all listed matchings is forced present. Listing a superset of feasible witnesses is safe: later propagation may remove more.
4. Repeat until P,F stabilize. A contradiction P intersect F is rejected. Otherwise branch on any unfixed edge, making it present in one branch and forbidden in the other. The code merely orders branches using the shortest unsatisfied witness list and edge frequencies. This does not prune completions. A complete assignment with no contradiction is a candidate. Memoization only removes previously explored partial assignments; each branch strictly increases the fixed edge set.

The resulting search is exhaustive: every inference preserves all putative counterexamples, and each binary branch partitions the remaining assignments. No floating point arithmetic, external SAT solver, graph-isomorphism heuristic, arbitrary bound on the number of present edges, or time limit is used.

Execution under Python 3 (elapsed seconds omitted):

```
0 (9, [])      False  nodes=33 prop=19 branch=16 degree=14 path=3
1 (5, [4])     False  nodes=9  prop=7  branch=4  degree=5
2 (3, [6])     False  nodes=1  prop=1            degree=1
3 (1, [8])     False  nodes=9  prop=7  branch=4  path=3 degree=2
4 (1, [4,4])   False  nodes=1  prop=1            degree=1
```

All five searches terminate with no candidate in 53 visited nodes total. A separately implemented Z3 encoding also returned UNSAT in each of the five cases, but the standalone exact enumeration is the proof mechanism, not the solver's status. The checker deliberately does not require the stronger minimum degree three of the line graph, two-edge transversal exclusion as a separate matching constraint, or base 2-connectivity. These omissions can only enlarge the search.

## 4. Split line graphs and scope

If any line-graph vertex is split into the three-vertex endpoint-center-endpoint path in [Agent 26's construction](split-line-and-incidence-agent26.md), its center has degree two. The existing [alpha<=4 coverage theorem and alpha=5 degree-two reduction](alpha-four-vertex-and-alpha-three-strong-agent3.md) directly exclude an alpha=5 counterexample in every connected nontrivially split graph, independently of base order or splitting pattern. With no splits the line-graph theorem above applies. Components are handled separately as in section 1.

This settles the independence-five boundary for the entire specified family, not for arbitrary claw-free graphs or arbitrary alpha-critical graphs. The original Conjecture 3.3 is already disproved and counted once; this is a new bounded-family positive companion, pending independent review and scoped priority evaluation. The unrestricted existence question at alpha=5 is still unresolved.
