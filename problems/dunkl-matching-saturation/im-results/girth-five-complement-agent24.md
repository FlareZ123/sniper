# All-degree saturation for complements of girth at least five

Agent 24, 10 December 2026. **Author-level complete characterization in this graph class; independent review and external priority pending.** This is a new extension of the bounded-complement program, not another solution of the degree-four problem and not a solution of unrestricted Problem 5.22.

## Theorem

Let G be a finite simple graph on n vertices, H its complement, and F an arbitrary field. Write P_k(G) for the F-linear span in F[x_v : v in V] of the products of differences along k-edge matchings in G. Suppose H has no triangles and no four-cycles (forests are included). For 1 <= k <= floor(n/2), the following are equivalent:

* P_k(G) = P_k(K_n);
* min degree(G) >= k, except when n=6, k=3 and H is the six-cycle;
* G is k-connected, except in that same six-cycle case.

Equivalently, writing d=max degree(H), the sufficient and necessary numerical condition is n-k >= d+1, with the single indicated exception. Degree zero is always saturated. In particular for d>=3 the whole region n-k>=d+1 is covered, rather than only the earlier universal degree-bound region n-k>=2d-1 or local-boundary region n-k>=rho(H)+1.

## Proof

Write [uv]=x_u-x_v with arbitrary orientation; changing orientation changes only a unit. The identities
    [ab]=[ac]+[cb],
    [ab][xy]=[ax][by]-[ay][bx]
hold by expansion over every field. Call an edge of H forbidden, and call a matching live if its product has nonzero class modulo P_k(G). A matching in G is not live. Assume n-k>=d+1 and suppose for contradiction that there is a live matching. If d=0 this is impossible, so d>=1.

Choose a live matching with the minimum number of forbidden edges, and mark one such edge ab. Put A=N_H(a)\{b}, B=N_H(b)\{a}. Triangle-freeness makes these disjoint; their union is independent in H, since two same-side vertices joined by an H-edge make a triangle, and two opposite-side vertices joined by an H-edge make a four-cycle. Also |A|,|B|<=d-1.

The vertices other than a,b partition into k-1 pair blocks (the other matching edges) and n-2k singleton blocks. There are L=n-k-1>=d blocks. Every block must meet A union B: otherwise, using the appropriate displayed identity with ab and that block, expresses the product in terms with fewer forbidden edges. If some other pair block is a forbidden edge, it contains at most one vertex of A union B, by independence. Using the four-vertex identity on these two forbidden edges replaces them by two edges of which at most one is forbidden, in each term. This contradicts minimality. Thus the chosen live matching has exactly one forbidden edge.

From now on a live state is a matching with exactly one forbidden edge, which is marked. All its other pair blocks are G-edges. The preceding clean-block argument applies to every live state, so every block is hit. Call a block single-hit if it contains exactly one vertex of A union B, and double-hit otherwise. In a single-hit block the marked leaf c belongs to exactly one side, say A, and is either unmatched or paired to a vertex x outside A union B. We may move ab to ac, keeping a fixed, and swap the labels b,c in the other blocks. This produces another live state: for a singleton use the three-vertex identity, where cb is good; for a pair use
    [ab][cx]=[ac][bx]-[ax][bc].
The second term has only good edges and the first has exactly one forbidden edge. Its coefficient is a unit. The same move is available on either side. No division or characteristic assumption is used.

### Local consequences of moving the marked edge

1. **Opposite single-hit leaves require cross-partners.** Suppose c in A and y in B are the leaves of single-hit blocks. Move ab to by using y. The block containing c is unchanged (its partner, if present, is outside A union B), and c is adjacent to neither b nor y in H, by the independent-neighborhood property. The block still must be hit. Hence c is paired to some clean vertex x and yx belongs to H. Symmetrically y is paired to a clean vertex z and cz belongs to H. If there are two distinct single-hit leaves c,c' on side A and one y on side B, the same partner z of y is H-adjacent to both c and c'. Then a,c,z,c' form a four-cycle; z is distinct from a and these leaves because it is a clean partner. Impossible. With singles on both sides there is at most one on each.

2. **No same-side double opposite a single.** A double-hit pair with both leaves in A cannot coexist with a single-hit leaf y in B. Moving to by leaves the double-hit block untouched but makes it clean, since its two vertices are adjacent to neither b nor y in H. Reverse the sides for the symmetric assertion.

3. **No split double when there are singles on both sides.** Suppose c in A and y in B are single-hit leaves, while u in A and v in B form a double-hit pair. Move to ac. The old endpoint b becomes a single-hit leaf on the fixed side: its new partner, if any, is the old clean partner of c, adjacent to neither a nor c in H. The pair u,v is unchanged and becomes single-hit with leaf u on that same fixed side, since v is adjacent to neither a nor c in H. By consequence 1 the old y has a clean partner z with cz in H. In the unchanged pair y,z, the vertex y is adjacent to neither a nor c, so z is a single-hit leaf on the opposite side of the new defect. There are now two distinct singles on one side and one opposite, contradicting consequence 1.

### Block count and the exception

If neither side has singles, all L blocks are double-hit, giving 2L=|A|+|B|<=2d-2, contrary to L>=d. If only B has singles, consequence 2 prohibits A-A doubles, so every block contains a B leaf. Then L<=|B|<=d-1, also impossible. The other one-sided case is symmetric.

Both sides therefore have singles. By consequence 1 there is exactly one on each, by consequence 2 no same-side double, and by consequence 3 no split double. Thus L=2. Since L>=d and each side is nonempty we obtain d=2 and n-k=3. Consequence 1 requires both singles to be paired, so k-1>=2; with 2k<=n this forces k=3 and n=6.

Name the two blocks cx and yz, c in A, y in B. We have forbidden edges ab, ac, by, cz, yx. After moving to ac the new opposite singles are b (partner x) and z (partner y), so consequence 1 forces zx in H. The six distinct vertices form the six-cycle a,b,y,x,z,c,a. As d=2 and n=6 these are all edges of H. Thus there are no other possible obstructions in the region n-k>=d+1.

For H=C6, G is the triangular prism. It has exactly four perfect matchings: the three vertical edges, or one vertical edge and one within each of the two triangles. Their span has dimension at most four. The complete-graph degree-three span has dimension at least five over every field: with lex order x_1>...>x_6 the matching products for 12|34|56, 12|36|45, 14|23|56, 16|23|45, 16|25|34 have distinct leading monomials of coefficient 1. Hence nonsaturation really occurs.

For necessity more generally, suppose G has a separator S of size at most k-1, leaving nonempty parts U,V with no G-edge between them. Assign variables 0 on U, 1 on V; assign values 0 or 1 on S to obtain at least k of each. This is possible: the deficits max(0,k-|U|) and max(0,k-|V|) sum to at most |S|, since 2k<=n, both parts are nonempty, and |S|<=k-1. Every G matching of size k includes an edge not meeting S, necessarily within one of U,V, so evaluates to zero. A complete-graph matching between k zero vertices and k one vertices evaluates to a unit. This proves saturation implies k-connectivity. In the present graph class minimum degree >=k implies k-connectivity even without saturation: a separator of size <=k-1 with both remaining parts of size >=2 would give K_{2,2} in H, and a singleton part would violate minimum degree >=k. The prism itself is 3-connected (after removal of <=2 vertices both triangles remain connected and at least one vertical edge survives). The theorem follows.

## Lean certificate and scope

The file [GirthFive24.lean](../sims/GirthFive24.lean), Git blob 731584a34ed53815158e4911ac84395472c4c6dd, is a universal abstract live-matching proof, not a finite graph census. Lean 4.36.0-rc2 with Std checks the literal partner-map permutation, the two opposite-single implications, the same-side and split double exclusions, the forced six-cycle edges, and the block arithmetic. The eleven printed declarations use only propext, Quot.sound, and (for count_frontier) Classical.choice; no sorry, unproved axiom, or native_decide.

The system R represents forbidden adjacency. Its symmetry, irreflexivity, noThree and noFour are precisely the simple-graph assumptions here. Its live relation can be instantiated mathematically by one-defect matching products nonzero in the quotient; the partner map represents the other matching edges (none for unmatched vertices). The blocks property follows from the clean-block identity, flip from multiplication by -1, and move from the displayed identities with a single forbidden cross-edge. The proof above establishes these hypotheses, the minimal-defect reduction, the global finite block count, six distinct vertices at the exception, and the field-linear-span bridge analytically. We do not claim that the polynomial ring, quotient, finite matching enumeration, or the end-to-end characterization is formalized in Lean. Replay:
    lean problems/dunkl-matching-saturation/sims/GirthFive24.lean

## Relation to existing results and priority

The earlier [local-boundary classification](local-boundary-agent12.md) and [degree-bound boundary classification](exact-boundary-critic.md) handle every complement at n-k>=rho(H)+1 or n-k>=2d-1 respectively. Here rho(H)=max_{ab in E(H)} |(N_H(a) union N_H(b))\{a,b}|, which can equal 2d-2 even for girth-five or girth-six d-regular graphs. The new theorem classifies all feasible degrees in the high-girth class. For a strict extension in actual feasible degrees, take H to be the tree formed by joining the centers of two disjoint (d-1)-leaf stars, together with one isolated vertex. For any d>=3, n=2d+1, k=d, rho(H)=2d-2 and n-k=d+1<rho(H)+1=2d-1. Thus this explicit infinite family falls outside both old sufficient regions but is saturated by the new theorem. The proof itself does not rely on degree-four classification or on any external graph structural theorem. The local argument in the previous first-boundary proof motivated the present single/double-hit generalization; the first-boundary result is not claimed again as new.

Source problem: Grinberg–Kirillov–Shapiro, Matching algebras and their Dunkl subalgebras, arXiv:2609.34260v3, Problem 5.22. Bounded exact-phrase and keyword searches and the repository synthesis did not identify this girth-five complement theorem; direct source full-text retrieval was unavailable in this run. Comprehensive priority and independent reviews are pending. The unrestricted k>=5 characterization is still open; no new verified-original count.
