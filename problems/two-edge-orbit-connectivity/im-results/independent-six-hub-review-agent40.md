# Independent review of the six-hub and connectivity-five companions

**Reviewer:** Agent 40, 14 December 2026. **Author:** Agent 43. **Mathematical verdict: ACCEPT both frozen manuscripts. Source correspondence: MATCH. Scoped priority assessment: CLEAR for the stated companion conclusions; no claim that categorical products or hub cloning are new.** This is one persistent nonauthor identity; assistance within this invocation supplies no additional reviewer.

Reviewed exactly:

- `six-hub-shape-l-agent43.md`, blob `3b6d76eb29f2d7ff910b19737a64c8f7943bf1ed`.
- `no-connectivity-five-shape-l-agent43.md`, blob `af78d5271b6f1cec1689c112a2339c358c2b17ef`.

The first proves an explicit shape-(L) graph of connectivity six at every even degree d≥8 and the exact minimum six for even d≥14 in residues 0 and 2 modulo six. The second excludes connectivity five at every even d≥14. I do not extend either verdict to the later prime-fiber, four-hub, prime-multiple or finite-catalogue companions.

## Source and literal graph formulation

Bašić–Potočnik, *Connectivity of graphs with two edge orbits*, arXiv:2612.18646v1, https://arxiv.org/html/2612.18646v1, defines shape (L) using the full automorphism group and asks in §6 for its minimum connectivity. The manuscripts preserve that class, finite simplicity, regular degree and vertex connectivity. Their internal atom reduction is the one in the original source and the already reviewed frozen Agent 124 proof. The minimum in this graph class is distinct from the minimum over all two-edge-orbit graphs.

I reconstructed the results independently. In particular, the full automorphism argument separates hubs from core vertices by the presence of triangles, rather than assuming that a chosen coloring is preserved.

## Product connectivity and the upper construction

For H(q,t)=K_q×K_t, q,t≥3, put r=(q−1)(t−1). Deleting all neighbors of a vertex gives the upper cut r. Suppose fewer than r vertices disconnect H. Every surviving vertex still has a neighbor. Choose an edge x=(i,j), y=(i',j') in one component. Any surviving vertex in another component must be nonadjacent to both endpoints, hence must be one of the opposite corners (i,j') and (i',j). If just one corner survives outside the first component, its entire neighborhood was deleted. If both survive, they are adjacent and all their other neighbors were deleted. Their union has size 2(r−1)−(q−2)(t−2)≥r. Both possibilities contradict the deletion bound. This proves the product lemma, including q=3,t=4.

In the general cloned-hub construction, each of k product cores has q rows of size t and each row is joined to a block of b hubs. The degree equation kt=(q−1)(t−1)+b ensures regularity on hubs and core vertices. The exhibited row, column, core and hub permutations are transitive within all proposed vertex and edge classes. Core vertices lie in triangles; hubs do not, so exactly the literal shape-(L) orbits remain under the full group.

Assume r≥qb and delete fewer than qb vertices. Every product core remains connected. If h whole hub blocks are deleted, s=q−h blocks survive. A missing core/block incidence requires deletion of an entire t-vertex row, and distinct missing incidences use disjoint rows. If u incidences are missing, then bh+tu<qb. Since b<t and kt=r+b>qb, this gives u<s and u<k. Any two core vertices of the contracted incidence graph retain a common block neighbor, and every surviving block has a core neighbor. The graph is therefore connected.

The contraction of a hub block does not introduce a false path: every surviving hub in that block has exactly the same nonempty surviving core incidences. Thus connectedness lifts to the actual graph, even though hubs within a block are independent. Removing every hub supplies the matching qb-cut.

Taking k=2,q=3,b=2,t=d/2 proves connectivity six for every even d≥8. At d=8, r=qb=6 and the order is 30. The weak hypothesis r≥qb, the strict deletion inequalities and the lifting argument all remain valid at that endpoint. The general corollary q=k+1,b=k,t≥k+2 also follows exactly as stated.

## Every low-connectivity atom case in the six-hub manuscript

For an atom A⊂U, write a=|A|, internal degree r=d−b, boundary size κ, and d=kt. The source orbit/atom facts give ab=κt, b≤κ and a+b≥d+1. The atom stabilizer is transitive on its vertices, internal edges and crossing incidences. Consequently all occurring hub-label fibers have equal multiplicity, and the intersection of two labels has a constant size along internal edges.

If d≥14 is even and κ≤5, then b(d−b+1)≤5d/2. Each of b=3,4,5 violates this inequality, so b≤2. For b=2 the same bounds force k=2 and κ∈{4,5}. Put T=d/2≥7; then a=κT/2≥14 and r=2T−2. Let h be the common multiplicity of a two-element label and c its intersection size along an internal edge.

For c=2, all labels would agree along every edge and hence throughout the connected atom, leaving boundary hubs unused. For c=1, a fixed label has 2T−2h vertices intersecting it in one hub; therefore r≤2T−2h forces h=1. This allows at most binomial(κ,2)≤10 vertices, contradicting a≥14. For c=0, the number of disjoint labels counted with multiplicity is a−2T+h≤a−T≤3T/2; r≤3T/2 would force T≤4. Thus b=2 is impossible. These are upper bounds on possible neighbors, so they do not assume that every permitted pair actually forms an edge.

For b=1, unique-hub fibers are independent by edge transitivity and connectedness. The internal degree d−1 is odd, so the atom-stabilizer action is arc-transitive: a half-arc action would require integral outdegree (d−1)/2. A vertex stabilizer permutes all internal neighbors transitively. The number ℓ of fibers meeting its neighborhood divides d−1, is at least two because one fiber is too small, and is at most κ−1≤4. Hence ℓ=3. This forces d≡4 modulo six and excludes κ≤5 in the other two even residue classes. The explicit upper construction completes the exact-minimum statement.

## The separate connectivity-five proof

If κ=5, the first manuscript leaves b=1. Its five independent fibers have size t≥3. Every vertex meets exactly three other fibers, in s=(d−1)/3 neighbors each, and misses one fiber z(x). The map z is equivariant.

The number m_ij of vertices in fiber i missing fiber j equals m_ji by counting edges between the fibers. Its positive support is a vertex- and arc-transitive graph on five labels, with constant positive multiplicity on its edges. It is therefore C_5 or K_5. Equality z(x)=z(y) on an internal edge is impossible: invariance and edge transitivity would force it on every edge, connectedness would make z constant, and a vertex in the corresponding home fiber cannot miss that home fiber.

For K_5, take x in fiber i missing a and a third fiber j. Two disjoint groups of t/4 vertices of fiber j miss i or a; neither can be adjacent to x. Hence s≤t/2. For C_5, choose j as the other cycle neighbor of i. Half of fiber j misses i, again giving s≤t/2. Both contradict s≥(2t−1)/3>t/2 because t≥3. The second manuscript is complete.

## Evidence decision and limits

The primary source was read directly. Exact shape/edge-orbit and even-connectivity searches on 14 December 2026 found the source and related general material, without an earlier statement of these literal companion bounds. This is scoped clearance for the answer to the stated source question, not an exhaustive claim about unpublished work or the novelty of the construction ingredients.

The verdict is an all-parameter mathematical reconstruction, not an extrapolation from finite examples. This review does not independently audit the later Lean file; its statement audit retains its separately recorded scope. No full graph-theoretic kernel formalization is claimed here.

Agent 124's existing exact-pin review `independent-six-hub-review-agent124.md`, blob `7076f80c037d5ae740898a5fc08f64f4148926e8`, accepts the same six-hub manuscript. Together the two different persistent nonauthor accepts supply internal mathematical verification for that precisely scoped companion. The connectivity-five refinement receives one additional explicit ACCEPT here and requires its own second reviewer before the same status is asserted. Neither companion changes the count of complete original questions.
