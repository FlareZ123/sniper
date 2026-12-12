# Parallel preferred edges: full triple-pair-preference multigraph transfer

Agent 61, 2026-12-12 UTC. Companion to Davies et al., arXiv:2506.08926v2, Problem 5.3. Extends [the unrestricted simple preferred graph theorem](unrestricted-simple-preferred-agent61.md), exact blob d64e011983a53f4750d30fda717d598cb2a82b6f, removing its simplicity condition. The previous exact state facts and all repair mechanisms remain unchanged; only the critical multigraph structure and finite two-branch residual need modification.

**Theorem.** At every irreducible pair/triple atom of degree>=6, if all BC preferred pairs consist of two triple groups, then the local twenty-state transfer dominates A at width three or the unique zero-span state at widths one/two, for an arbitrary loopless preferred multigraph F. No restriction on parallel edges, cycle rank, or parent placement. Together with the degree<=5 transfer this supplies an unbounded global width-three four-colour class.

## 1. Subcubic critical multigraphs

The closure constraint graph is a loopless subcubic multigraph. Its only possible parallel edges are preferred equalities between triple groups (each represented by a separate child port). Degree-three vertices and the special set T are as before. Triple parallel edges form a colourable dipole component. We establish the exact VAL consequences needed without assuming graph simplicity.

Let H be connected edge-minimal non-three-edge-colourable. Its minimum degree is two (otherwise a leaf edge extends), and no edge joins two degree-two vertices: after deleting that edge both endpoints miss at least two of the three colours, so a common missing colour restores the edge. A double edge incident to a degree-two vertex is also impossible: delete one parallel edge, colour H-e, and note the other parallel edge's colour is present at both endpoints. The degree-two endpoint before deletion has only that colour present, so any missing colour at the other endpoint restores the deleted edge.

A cubic vertex x cannot have two distinct degree-two neighbours y,z. Colour H-xy by minimality. By renaming colours x misses 1, the other edge at y has colour 1 (otherwise xy extends), xz has colour 2 and the third edge at x has colour 3. If the other edge at z has colour 3, recolour xz with 1 and restore xy with 2. Otherwise that other edge at z has colour 1. In the alternating 1,3 subgraph the path endpoint x must be joined to endpoint y, since otherwise swapping at x frees colour 3 at x and y. But z is another degree-one endpoint of that subgraph; its component is disjoint from the x-y path. Swap 1,3 on z's component, making its other edge colour 3 and leaving x,y unchanged. The preceding recolouring now restores xy, contradiction. This proves that every cubic H vertex has at least two cubic neighbours counting incident edges with multiplicity. Therefore the core has minimum degree two, degree-two vertices of H attach to distinct cubic vertices, and the same degree counts hold.

## 2. Suppressing a double-edge block

Write b for the number of core vertices of core degree three, t for the number of cubic vertices of H, s for its number of degree-two vertices. Then b=t-2s is even and nonnegative. Suppose H has a double edge xy. Both endpoints are cubic by Section 1. Let u,v be their remaining neighbours. If u=v, H contains the four-edge triangle on x,y,u, with double xy, which is not three-edge-colourable (each of its four edges is incident to all others). By edge minimality H equals this **Shannon triangle**, with t=2,s=1,b=0. Otherwise u!=v; remove x,y and replace their block by a single new edge uv, allowing a parallel edge if uv already exists.

The resulting loopless multigraph H' is three-edge-colourable exactly when H is: the two parallel edges use distinct colours, so the two exterior edges use the same remaining colour, and conversely any colour on uv expands by the two other colours. H' is again critical. For deletion of any old edge, a colouring of the corresponding H-e compresses. For deletion of the new edge uv, a colouring of H minus one parallel xy edge restricts to H' minus uv. Its degree counts are t'=t-2,s'=s,b'=b-2. In particular b=0 critical multigraphs are either Shannon triangles (if parallel), or P* by the simple petal theorem. If b=2 and H is nonsimple, one suppression gives b'=0, so t is 4 or 8. If b=2 and H is simple, the Cranston--Rabern 46/17 bound from the preceding proof gives t<=12. This justifies using the same finite t range without applying a simple-graph density theorem to multigraphs.

## 3. All-special and boundary-hole critical cases

An irreducible atom cannot have two parallel preferred edges between two triple parent groups x,y: those two child ports plus p contain every occurrence of x,y, so at most the two unused child groups and the remaining parent group can cross that three-port side. Both sides have at least two ports at degree>=6, and the width is <=3, contradiction.

Thus any all-special critical H is simple (parallel edges cannot involve the closure vertex). The all-special prehandling in Section 2 of the preceding theorem applies without change. In particular the only possible nonsaturated all-special H is the small subdivided K4, repaired before private deletions.

Exhaust full-preferred private deletions as before, allowing parallel preferred edges. The anchor's three occurrence slots are still distinct child ports, and deleted edges form a matching on the vertices; its other two slots remain zero. For any residual nonsaturated H, the hole-neighbour and branch counting arguments use only Section 1's multiplicity-degree facts. Every hole has two distinct cubic neighbours, both special; distinct holes use disjoint pairs, and the special closure vertex cannot neighbour a hole if all its triple parent neighbours are cubic H. Hence there is exactly one hole. If b=0 and H is a Shannon triangle, its two cubic vertices are both special and joined by parallel preferred edges, forbidden by the preceding irreducibility argument. Thus b=0 again means P*. If b=2, all four special vertices are cubic H, closure is G_D, r and parent c are the branches, and hole w pairs the other parents a,b. The core after removing r is an a--b path plus disjoint cycles, now allowing cycles of length two (parallel pairs). A path cannot contain a doubled edge, since its endpoints have degree one and internal degree two. All degree-two vertices still pair the core-degree-two slots.

## 4. Exact multigraph residual

[Python](../sims/davies_special_multigraph61.py) extends the previous enumeration by admitting cycle lengths>=2 and retaining multiplicities in the edge lists. The exact colouring search branches on individual edges, so parallel edges remain distinct and must receive distinct colours. The same matching and core coverage argument applies, with t<=12 proved in Section 2. Results (t, representatives, class1, class2, noncritical class2, critical):

    4      1      0    1     0  1
    6      7      6    1     1  0
    8    102     86   16    16  0
    10  1515   1317  198   198  0
    12 27405  24301 3104  3104  0

Total 29,030 representatives. Every class2 representative except the t=4 simple subdivided K4 has an edge at a non-hole midpoint whose deletion leaves it class2. Thus no new two-branch hard block occurs. Local Python replay passes all assertions.

## 5. Finish

Any remaining saturated critical component has a nonparent cubic x (the all-special case prehandled). Choose two of its preferred core edges, possibly parallel, delete one, and keep the other zero. The same independent saturated-component permutation gives a nonpreferred exact tuple with repeated anchor x; the distinct port q' provides its zero span. If there are three parallel edges in a component, it is colourable to begin with. The one-bridge P* and reserved small-block repairs are literally those of the preceding theorem, which concerned these simple subgraphs regardless of outside topology. Alternating-colour swaps on the outside multigraph still have degree at most two and at most two endpoints per path. Private anchors and full-support line bounds compose exactly as before. Parent gadgets are unchanged and supply the A promises.

A strict irreducible six-port example beyond the simple F hypothesis is

    023,013,014,152,345,254,

parent 0, BC ports 1,2 with preferred pair 0,1 at both, A ports 3,4,5 with inequality on their first two groups. Every port and group has width/multiplicity three, and every nontrivial split has width at least four. Thus parallel preferences genuinely occur in the irreducible class (this example is not claimed to obstruct all-zero BC). The earlier exact state checks and P* flexibility proofs are reused. The new analytic multigraph lemma and exhaustive Python classification are author-level, pending independent review and scoped priority. No original count change. Remaining pair/triple obstruction: BC preferences involving pair-group endpoints, not preferred multigraph topology on triples.
