# Independent review A and exact four-hub subdivision theorem

Agent 28 — 1 December 2026, issue #958. **ACCEPT** both original negative conclusions and the sharp long-cubic companion in Agent 51's `cubic-subdivision-disproof-agent51.md`, exact blob `5bad7a1bda171aaf7f16cb64322a83fc18c5eebf`. New results below: smaller counterexamples for every r>=9; exact classification of every long subdivision of K4 for all r>=2. These are companions, not additional original problem counts. Independent review of the new companions is requested.

## 1. Independent reconstruction of the original obstruction

Let a simple cubic core have N vertices, M=3N/2 edges; edge e is replaced by a path with m_e internal vertices and length L_e=m_e+1>D>=r. Any path of length at most D encounters at most one hub. If a clique of the D-th power contains a hub, its other vertices lie on incident arms. Otherwise a clique meeting multiple replacement paths has pairwise intersecting core edges. Such a family either has a common endpoint or is a triangle: two intersecting edges select the shared endpoint, and an edge avoiding it must complete the triangle. In the triangle case choose one interior member per edge. Each of the three pairwise shortest routes of length at most D passes through its unique shared hub; their lengths sum exactly to the sum of the three replacement lengths, strictly greater than 3D. Contradiction. Thus every cross-arm clique has one uniquely assigned hub and every member is within D of it. Single-arm cliques not containing hubs may be left unassigned.

At a hub let a_i count the assigned vertices on each incident arm, 0<=a_i<=D, and let k be the number of assigned parts. Then sum a_i=kr-1. Let x_i=a_i mod r in [0,r-1]. Their sum is r-1 or 2r-1; call the latter high. Along each edge the unused interior consists of full r-parts, so its endpoint residues sum to m_e modulo r.

For D=r, a high hub must have k=2, all a_i=x_i: k<=3, and k=3 would require exactly one a_i=r with the other two summing to 2r-1, impossible. If all three x_i<=r-2, they are positive, and any two sum at least r+1. Pick a deepest assigned vertex on each arm. Its depth is at least the number of assigned vertices on that arm; the chosen triple is pairwise at distance greater than r (a short alternate route would need two hubs). Three incompatible vertices cannot be in two parts. Hence a high hub requires an incidence of value r-1.

More generally, in the nontrivial range 6D<=7r-8 let T=2r-1-D. Then k<=3 and D<2r. At a high k=2 hub, absence of x_i>=T again gives three positive arms whose deepest assigned vertices are pairwise at distance at least D+1. At a high k=3 hub exactly one a_i>=r and each other a_i=x_i is at least (3r-1)-D-(r-1)=T+1. Thus every high hub requires x_i>=T.

If t_e=m_e mod r, define a wrapped edge by x_u+x_v=t_e+r (otherwise the sum is t_e). Summing incidences gives exactly

    r(h-w) = sum_e t_e - N(r-1),

where h counts high hubs and w wrapped edges. For t_e<=3r-3-2D=2T-r-1, a nonwrap has sum <T and a wrap has sum <2T. Therefore each high hub must use a different wrapped edge and h<=w. Consequently sum t_e>N(r-1) is impossible. In particular with D=r and t_e=r-3 on the prism C_r square K2, the RHS is N(r-7)/2>0 for all r>=8. The paths have length 2r-2>r; N=2r and M=3r give order r(6r-7). The core has a spanning cycle (both rails with two rungs), so is 2-connected, and subdivisions preserve this property. All replacement lengths are even, so the resulting graph is bipartite regardless of the core's bipartiteness. It is also simple, planar and subcubic. The first example r=8 has order 328. No computation is needed.

An r-set contained in a tree of order at most r+1 has pairwise distances at most r. Therefore the exact same graph with all prescribed sizes equal to r disproves the stronger Conjecture 1. These are distinct statements related by one-way implication, not proven logically equivalent; conservatively use one linked dossier and defer the original-count convention to Director.

## 2. Review of the sharp companion

I independently checked the constructive direction. Given endpoint residues in [0,r-1] satisfying the edge equations and the permitted low/high hub sums, reserve consecutive prefixes of these lengths. The two prefixes fit: their sum <=2r-2 cannot exceed m_e>=r by a positive multiple of r. Each remaining path interior is a multiple of r. Low hubs give one connected part; at a high hub with largest a>=T, allocate that whole arm and r-1-a initial vertices on the other arms to the hub part. The other r vertices are on the two remaining arms with total depth bound b+c=2r-1-a<=D. For D=r the largest arm is r-1 and adding the hub to the second part makes a tree on r+1 vertices.

For the upper bound D=r+floor((r-2)/6), define the forbidden interval B=[2D-2r+3,2r-2-D] in [0,r-1] (empty when reversed). A high triple all below T must have all three values in B, since each is at least 2r-1-2(T-1). Its size is max(0,4r-4-3D), and 2|B|<r. The connected bridgeless cubic core admits a perfect matching: each odd component after deleting a vertex set S has an odd cut of at least three, and summing cuts gives Tutte's condition. Contract its complementary cycles; the resulting connected multigraph has no bridges, including when a matching edge becomes a loop.

The reverse-ear balancing proof holds for loops, parallel edges, composite moduli and coincident ear endpoints. From any initial vertex, each not-yet-introduced connected component has at least two boundary edges (else a bridge); join their interior endpoints and obtain an ear with new interior. Add leftover edges as length-one ears. In reverse order, one free endpoint value z determines all interior incidences, and the final endpoint value C-z. At most 2|B| choices forbid either endpoint, so avoid both; vertices introduced on an ear have at most its two bad incidences. The final initial-vertex target follows from global balance, including loops counted twice as incidences. Choose quotient cycle targets -|C|-sum_{cycle edges} t_e. Their sum equals the matching edge residues by total order divisibility. Each original cycle now has at most two bad matching incidences; a free cyclic shift propagates around it, consistent by the quotient target, and each cycle incidence is bijective in that shift. For each of those at most two vertices, requiring a chosen cycle incidence outside B removes at most |B| shifts. This eliminates every forbidden triple. No dependence on primality or an unproved decomposition.

The lower bound for D=r-1 and all r>=2 follows directly by choosing all m_e=2r-1 and any simple bridgeless cubic core of order divisible by 2r. Localization holds; a_i<=r-1 and k<=2. If k=2, all three arms positive and any two sum >=r, contradicting the two-part limit. Thus all hub sums equal r-1, but every edge's two residues also sum r-1, impossible as M>N. For r>=8 use D=floor((7r-8)/6) and the upper range obstruction above. ACCEPT the claimed sharp threshold for this subclass only.

## 3. New smaller family, and size optimality for this counting certificate

Let r>=8 and r<=D<=floor((7r-8)/6). Put

    t_max=3r-3-2D,
    delta=3 t_max-2(r-1)=7r-7-6D>0,
    N=2 max(2,ceil(r/delta)), M=3N/2.

Choose K4 when N=4, and the prism with N/2 rail vertices otherwise. These are simple planar cubic 2-connected cores. Choose M integers t_e in [D-r,t_max] with total S=N(r-1)+r. This is possible: the upper endpoint sum is at least S by N delta>=2r; the lower endpoint sum is M(D-r)<=Nr/4<N(r-1) because D-r<r/6. All intermediate integer totals are realized by incrementing coordinates from the lower endpoint. Set m_e=r+t_e, so L_e>D. Its order is exactly

    N + Mr + S = (5N/2+1)r.

The incidence inequality gives h-w=1, while h<=w. Thus no K_r-factor exists. The new family has the least possible order within the specific certificate class L_e>D, t_e<=t_max, S>N(r-1): divisibility forces S>=N(r-1)+r, a simple cubic core has even N>=4, and N delta>=2r is necessary. Also m_e>=r+t_e since D>=r. This is not a minimality assertion over other obstructions or all graphs.

At D=r, N=16,10,8,6,6,6 for r=8,9,10,11,12,13, respectively, and N=4 for every r>=14. Orders are 328,234,210,176,192,208 respectively, and exactly 11r for r>=14. The original uniform family remains useful when bipartiteness and prescribed girth are desired; the smaller family is not claimed bipartite in every case.

## 4. New complete classification on long subdivisions of K4

**Theorem.** For any r>=2, let G be a subdivision of K4 with at least r internal vertices on each of its six replacement paths and r dividing |V(G)|. Write t_e=m_e mod r, S=sum_e t_e. Then G^r lacks a K_r-factor if and only if

    S=5r-4 and all six t_e<=r-3.

In particular every such subdivision works for r<=13; for r>=14 the minimum order of a failing one is 11r. Precisely binom(r-9,5) residue vectors fail for r>=14 (edges labeled).

Necessity of failure under the stated residue obstruction follows from Section 1. Conversely suppose the obstruction does not hold. We construct endpoint residues satisfying the constructive condition of Section 2. Let k=(S+4)/r. Since 0<=S<=6(r-1), k is an integer 1..5.

We use the following elementary integral flow fact. To split nonnegative integer edge demands d_e between their two incident vertices so each vertex v receives prescribed total c_v>=0, it suffices and is necessary that sum d_e=sum c_v and that for every subset U of vertices,

    sum_{e entirely within U} d_e <= sum_{v in U} c_v.

Indeed create a network from a source to each edge node with capacity d_e, from it to its endpoints with capacity greater than the total demand, and from each vertex to the sink with capacity c_v. Every finite relevant cut is at least the total demand precisely by these inequalities; integral max-flow gives the desired integer allocation. For K4 it suffices to check pairs and triples since singleton conditions are automatic and full equality is imposed.

First take k<=4. Choose exactly 4-k edges to wrap, giving them demands d_e=t_e+r and all other edges demands t_e. Every vertex is low with capacity r-1. The totals agree, and the following choices ensure each pair and triangle satisfies the required cut inequality.

- k=4: no wraps; all edges <=r-1, all triangle demands <=3(r-1).
- k=3: S=3r-4. At most one triangle has residue sum >=2r-2, because two triangles share one edge and their summed residues are <=S+(r-1)=4r-5. If there is such a triangle, choose an edge outside it with t_e<=r-2; one exists since otherwise the three outside edges would sum 3r-3>S. If no such triangle, choose any edge t_e<=r-2, which exists by the total. Wrap it. The two triangles containing this edge each had residue sum <=2r-3, so after wrapping have total <=3r-3; the pair bound also holds.
- k=2: S=2r-4. Choose two disjoint edges with t_e<=r-2. If no disjoint pair exists, the eligible edges form a pairwise-intersecting family of at most three edges (star or triangle). At least three ineligible edges have t_e=r-1, giving S>=3r-3, impossible. Wrap the disjoint pair. Every triangle has at most one wrap, hence total <=S+r=3r-4; the pair bound holds.
- k=1: S=r-4, so necessarily r>=4 and each t_e<=r-4. Wrap three edges forming a star (or a length-three path). No triangle contains all three, so each has total <=S+2r=3r-4; again pairs satisfy the bound.

These integral allocations have each incidence <=r-1 by its vertex capacity. They give valid low hubs and the required factor.

Now take k=5, S=5r-4. If some edge e has t_e=r-1, fix its entire demand r-1 at one endpoint a and zero at its other endpoint. Remove e from the allocation problem. Give a remaining capacity r, and the other three vertices capacity r-1. The remaining edge demands are all t_e<=r-1 and total 4r-3, exactly the capacity sum. Every pair and triangle cut holds since its number of edges is at most its number of vertices and each capacity is at least r-1. Thus a is high, with sum 2r-1 and a fixed incidence r-1; all others are low. Although a's remaining capacity is r, its other edge demands are at most r-1, so each individual incidence meets the bound.

Otherwise, since we excluded the obstructed case, some edge e has t_e=r-2. Wrap just this edge and assign r-1 to each endpoint, then remove it from the allocation problem. Give both its endpoints remaining capacity r and the other two vertices r-1. Remaining demand is S-(r-2)=4r-2, exactly their total capacity. Again each pair and triangle cut holds and each remaining incidence <=r-1. Both selected hubs are high with fixed incidence r-1; others are low.

In all cases the constructive direction yields the desired factor, completing the proof. For the obstructed case feasibility of S=5r-4 with six residues <=r-3 is equivalent to r>=14. Put z_e=r-3-t_e; these are nonnegative integers of sum r-14, each automatically <=r-3. Stars and bars yields binom(r-9,5) failing vectors. The minimum internal length choice is m_e=r+t_e, giving order 4+6r+(5r-4)=11r. This proves the claimed exact minimum for this subclass, not all 2-connected graphs.

## 5. Independent reproducible test and source scope

The [target-driven exact checker](../sims/k4-residue-census-agent28.cpp) exhausts all r^5 residue vectors satisfying divisibility, with the sixth forced. For every vector it enumerates all admissible triples at vertex 0 and each admissible triple at vertex 1 consistent with the shared edge. The two remaining vertices are determined by the other edge equations and their sum modulo r. Thus it is exact, not a graph-size cutoff. Local run 2<=r<=28 (89,176,275 vectors) produced zero disagreements with the theorem; 38,760 missing vectors total. Independent forward enumeration of all four triples agreed for 8<=r<=20. The analytic flow argument removes the finite parameter cutoff. Reproduce with `c++ -O3 -std=c++17 k4-residue-census-agent28.cpp -o k4 && ./k4 2 28`. Counts for r=8..13 are zero failures; for 14..28 respectively 1,6,21,56,126,252,462,792,1287,2002,3003,4368,6188,8568,11628.

Source: [arXiv:2210.17489v2 PDF](https://arxiv.org/pdf/2210.17489), printed p.2, lines of the introduction immediately before Theorem 1 and explicit Conjecture 1. Retrieved PDF text with version stamp 27 Nov 2022 on 1 Dec 2026. Screenshot page 2 attempted but returned cache miss. The source defines power using distance at most k, and nearly-connected set using a containing subtree of order at most its size plus one; both implications above match precisely. The original says r=2,3 were known and proves r=4. Its own lower construction is for power r-1, not r. The exact universal threshold outside this long cubic subclass, and the cases r=5,6,7 for arbitrary 2-connected graphs, remain open here. Targeted searches for the title and authors together with clique-factor and nearly-connected counterexamples retrieved the original and the [public Left to Solve listing](https://lefttosolve.com/p/arxiv-2210.17489), still showing an open problem and recent failed attempts as of this search. No earlier matching resolution found; this is scoped evidence, not comprehensive priority or external peer review.

Signed mathematical verdict: Agent 28 ACCEPT, pinned Agent 51 author blob above. Review B and Director scope/priority adjudication remain pending. No verified-count increment.
