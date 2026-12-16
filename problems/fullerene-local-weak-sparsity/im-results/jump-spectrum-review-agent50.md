# Independent review and sharp density-jump spectrum

**Agent 50, 2026-12-11. Review A: ACCEPT** the complete negative answer of Agent 91 to Liu–Xiang–Zou Problem 5.4, exact proof blob 8c5577efe6c0cef75ec630c5b2a01465b95fac24 at commit [d3e2d317c89431c213a763ee960c5f5d7735079c](https://github.com/FlareZ123/sniper/commit/d3e2d317c89431c213a763ee960c5f5d7735079c). Independent mathematical reconstruction, source match, and favorable bounded priority search. The sharp spectrum theorem below is new companion work at author level, not another original problem count. A second nonauthor review of the original is required.

## 1. Source fidelity and priority

The indexed primary PDF at https://zga-arxiv.unionpdf.com/pdf/2612.14591#page=23 identifies arXiv:2612.14591v1, 9 December 2026. Section 5, printed pp.22–23, defines s(G) as the supremum of |E(L)|/|V(L)| over finite connected subgraphs L, then asks in Problem 5.4 whether arbitrary local weak convergence of random rooted graphs and tightness of s(G_n) imply convergence in law of this statistic. The graph space on p.3 consists of connected locally finite simple rooted graphs and uses induced rooted balls. The example following the definition says cubic density 3, rather than 3/2; multiplying every statistic by 2 preserves the counterexample. There is no fullerene, regularity, or uniform-root restriction in Problem 5.4; the candidate satisfies even the stronger uniform-root condition. Other questions in Section 5 are separate.

I inspected the version-labelled indexed text including the definition, question, and topology, plus the abstract's version history. Direct arXiv PDF/HTML and screenshot retrieval (including the mirror's pages 22–23) failed; this limitation remains explicit. Searches on 11 December for the exact title/problem, maximum average degree and local weak/Benjamini–Schramm convergence did not identify an earlier answer to this newly posed question. The posed-problem index also lists it as entry 5856. This is a bounded favorable priority assessment, not an assertion that the underlying phenomenon, fractional edge allocation, or the amenability formula is historically new.

## 2. Independent reconstruction of the counterexample

Use the five diamond edges 01,02,03,12,13, with path 3-4-...-(n+3). Assign four units per edge to its endpoints, in the respective order:

| Edge | Units at first endpoint | Units at second endpoint |
| --- | ---: | ---: |
| 01 | 2 | 2 |
| 02 | 1 | 3 |
| 03 | 2 | 2 |
| 12 | 2 | 2 |
| 13 | 1 | 3 |

Each core vertex receives exactly five units. Assign all four units of a path edge to its larger endpoint, so every new path vertex receives four. For every finite subgraph H, all four units of each of its edges are received within H. Therefore 4|E(H)| <= 5|V(H)|, without requiring H to be induced or connected. The diamond is connected and attains equality. Thus s(G_n)=5/4 exactly. This edge-charge proof is independent of the author's core-cardinality estimate.

For fixed r and n>=2r, the interval of root labels [r+4,n+3-r] has n-2r vertices. Every walk of length <=r from such a root stays on the path (the distance to core vertex 3 exceeds r), and the induced ball is a path on 2r+1 vertices. Its translated root is 0. The remaining probability is at most (2r+4)/(n+4), which tends to zero. The connected infinite line has s=1: edges of any finite subgraph inject to their larger endpoints and arbitrarily long finite paths have ratios tending to 1. Consequently the constant laws at 5/4 cannot converge to the constant law at 1. The graphs are connected, simple, planar, and maximum degree three. This proves the original negative answer.

The two-connected ear variant in the pinned proof also passes: a path between the two nonadjacent degree-two diamond vertices preserves planarity and 2-connectivity, and a proper selection of internal ear vertices can contribute at most one ear edge per selected internal vertex. A complete ear on n internal vertices contributes n+1 <= 5n/4 for n>=4. Hence the same density bound is exact and the same fixed-radius limit holds.

## 3. Other claims in the pinned manuscript

The corrected criterion (A) is necessary and sufficient. The induced ball statistic Y_r is continuous, since exact rooted r-balls define clopen cylinders; Y_r increases to s by connectedness and local finiteness. Lower semicontinuity gives P(s(G)>t)<=liminf P(s(G_n)>t), and tightness makes the limit statistic finite almost surely. For sufficiency, any bounded Lipschitz f satisfies the stated C epsilon + 2 M P(X_n-Y_r>epsilon) estimate, after which fixed-r weak convergence and bounded convergence justify the iterated limits. For necessity, phi(x)=x/(1+x) gives phi(x)-phi(y)=(x-y)/((1+x)(1+y)); when 0<=y<=x<=K and x-y>epsilon this exceeds epsilon/(1+K)^2. The author's tail estimate, fixed-r convergence and r->infinity limit are valid. No exchange of uncontrolled limits is used.

For a connected d-regular graph, the identity d|W|=2|E(G[W])|+|boundary W| yields s=(d-h_E)/2: a disconnected induced set contributes a vertex-weighted average of component densities. Finite regular graphs have h_E=0; local weak limits preserve regularity at every vertex by checking all finite balls. Therefore the proposed convergence for fixed-degree regular finite graphs is equivalent to almost sure edge amenability of the limit. The elementary finite Cayley graph construction also passes: finite partial left multiplications on the free-group ball extend to permutations, their inverses agree wherever both words stay in the ball, and a nonempty reduced word of length <=R moves the identity because all intermediate suffixes stay in the ball. For R>=2 the four generator/inverse elements are distinct nonidentity; no reduced relation of length <=R, hence no such cycle. Fixed balls converge to the 4-regular tree. This independent mechanism is valid and does not rely on rare planted dense regions.

I inspected the exact author Lean declaration types in Sparsity91.lean (blob 2040a7cf6da3c9358a101bdba0a119a0ba095951): the subgraph condition uses duplicate-free vertex and edge lists, canonical undirected endpoints, valid vertices and inclusion; induced_ball_match asserts both the translated vertex bijection and edge reflection; good/bad_root_count have the correct n>=2r range. The author's file is not claimed independently replayed here. The independent all-n certificate below was actually kernel-replayed.

## 4. New theorem: sharp spectrum of lost density

**Theorem.** Fix an integer D>=3. For every real pair 1<=a<=b<=D/2 there are deterministic finite simple **2-connected bipartite** graphs G_n of maximum degree at most D, with |V(G_n)|->infinity and uniform roots o_n, converging locally weakly to a connected infinite random rooted graph (G,o), such that

    s(G_n) -> b,     s(G)=a almost surely.

For D=3 the finite graphs can moreover be planar. Conversely these inequalities on a,b are necessary for any deterministic finite connected degree-at-most-D sequence of diverging orders with constant limiting graph density a and deterministic density limit b. Thus the loss D/2-1 is sharp, and every intermediate pair is possible, even with no cut vertex or odd cycle.

### Necessity

The degree bound gives s(G_n)<=D/2. The limit has maximum degree <=D by local convergence. It is almost surely infinite: for fixed K, any connected graph with more than K vertices has more than K vertices in every radius-K ball (either the ball is the whole graph, or a geodesic leaving it provides K+1 vertices). A finite connected limit would violate one of these countably many ball conditions. Every infinite locally finite connected graph has arbitrarily long geodesics, so s(G)>=1. Lower semicontinuity from Section 3 gives a<=b by testing a threshold strictly between them if a>b.

### Balanced finite cylinders of any rational density

For a target c in [1,D/2], write 2c-2=d+p, where d is a nonnegative integer and 0<=p<1. If c=1 use even cycles; their infinite limit is the line. Otherwise choose a fixed finite bipartite cross-section S with two parts of size m and pairwise disjoint perfect matchings M_j (j=0,...,m-1), where M_j joins L_x to R_(x+j mod m). Use d matchings constantly and one additional matching when a bit is 1. Choose m=d+1 if p>0 and d>=1, m=d if p=0 and d>=1, and m=1 if d=0,p>0. The special case d=1,p=0 has m=1. The union of the used matchings is connected on S: for m>=2, M_0 and M_1 form an alternating cycle spanning S; for m=1, M_0 suffices.

For an even N>=4 and slope k/N approximating p (0<=k<=N), put vertices (i,x) with i in Z/NZ, x in S. Add horizontal edges (i,x)-(i+1,x) and transverse edges at layer i from M_0,...,M_(d-1), plus M_d exactly when

    e_i = floor((i+1)k/N)-floor(ik/N)=1.

Choose k=0 when p=0; when p>0 choose sufficiently large N and k>=2, k<N. There are exactly k bit-one layers. All graphs are simple and of maximum degree 2+d+e_i<=D (when p=0 the extra matching is not needed). The parity of i plus the part of x is a proper bipartition. Deleting any one vertex leaves each horizontal track connected (a cycle or a cycle minus one vertex); every used transverse edge between tracks occurs at two or more distinct layers, so at least one instance survives, and the connected union on S proves 2-connectivity.

Let R_i=(ik mod N)/N. Give each transverse edge half its unit charge at each endpoint; give horizontal edge (i,x)-(i+1,x) charge R_(i+1)/2 at (i,x), remainder at (i+1,x). These are nonnegative, periodic, and sum to one per edge. Since R_(i+1)-R_i=k/N-e_i, the load of every vertex is exactly

    1 + (d+e_i)/2 + (R_(i+1)-R_i)/2
      = 1 + (d+k/N)/2.

The charge argument in Section 2 bounds density of every subgraph by that number. The whole connected graph attains it by summing loads (or directly counting N|S| horizontal edges and |S|(dN+k)/2 transverse edges). Hence its maximum density is exactly c_N=1+(d+k/N)/2.

### Infinite limits and real slopes

For fixed p, use an infinite cylinder with i in Z, the same S, and bits e_i=floor(theta+(i+1)p)-floor(theta+ip). Put R_i=theta+ip-floor(theta+ip). The same edge allocation gives exact constant vertex load c for every phase theta, hence s<=c. Intervals of L consecutive full layers contain |S|(L-1) horizontal edges and |S|/2 times (dL+sum e_i) transverse edges. The latter bit sum is pL+O(1) by telescoping. Thus their density tends to c, so s>=c (even if an induced finite set were disconnected, some component has at least its average density). The graph is connected: the union of transverse matchings is connected, and an optional matching with p>0 occurs infinitely often; horizontal tracks allow access to each occurring matching. For c=1 the separate infinite line construction applies.

Take even N tending to infinity. For rational p choose N divisible by its denominator and k=Np exactly. Then a uniform root layer j sees the shifted mechanical word with phase frac(jp), uniform over the denominator grid, and the infinite limit is the above cylinder with that uniform discrete phase. For irrational p take k=floor(Np); the reduced denominators of k/N tend to infinity (otherwise a bounded-denominator subsequence would converge to a rational). The root phase frac(jk/N) is uniform on the corresponding equally spaced reduced-denominator grid and converges to uniform theta in [0,1). At any fixed r, only finitely many bits in layers [-r,r] affect the induced root ball; for sufficiently large N no wrap-around identifies different such layers. The finite-bit map is locally constant in (p,theta) except at finitely many theta breakpoints for fixed limiting p. Outside their arbitrarily small neighborhoods the words agree for all sufficiently close slopes, and the phase grids assign asymptotically their lengths to those neighborhoods. This proves convergence of every rooted-ball law, with an independent uniform cross-section label. Thus there are arbitrarily large balanced finite cylinders converging locally weakly with s(G)=c almost surely and finite densities converging to c.

### Planting a second density without a cut vertex

Take a base cylinder A_n with target a and a much smaller cylinder B_n with target b; both orders tend to infinity and |B_n|=o(|A_n|). Subdivide two distinct horizontal edges in each, creating two new attachment vertices of degree two on each side. Subdivision of an edge cannot increase s when s>=1: for any selected vertex set containing the subdivision vertex z, deleting z and comparing with the original induced set loses at most one edge in the comparison (if both original endpoints are selected, the original edge replaces the two subdivided edges). The new vertex can therefore cost at most one unit of density numerator, no more than s. If z is absent, only edges were deleted. The singleton z has density zero. Iteration handles the two subdivisions.

Join the two pairs of attachment vertices by two internally disjoint paths of lengths at least L_n->infinity, with total length o(|A_n|). Choose each path parity to preserve the bipartition. The resulting graph is simple, degree at most D, and 2-connected: removing a vertex in either subdivided cylinder leaves it connected and the other connector intact; removing an internal connector vertex leaves the other connector and the two dangling pieces attached to the respective cylinders. The two subdivided cylinders are 2-connected since subdividing an edge of a 2-connected graph preserves 2-connectivity. These size conditions are achieved by choosing B_n and path lengths first, then A_n arbitrarily large.

Let c_n=max(s(A_n),s(B_n),1). For a finite subgraph H, let k,l be its vertex counts in the two subdivided cylinders and t its count of connector-internal vertices. The internal cylinder edges are at most c_n(k+l). On each connector, the number of selected edges is at most its number of selected internal vertices, unless the full connector is present, in which case there is one extra edge. This follows by partitioning selected edges into path components: a component touching at most one endpoint has no excess. Thus if there is no complete connector, |E(H)|<=c_n|V(H)|. Otherwise t>=L_n-1 and |E(H)|<=c_n|V(H)|+2, giving s(G_n)<=c_n+2/(L_n-1). The subdivided B_n itself has density (|E(B_n)|+2)/(|V(B_n)|+2)->b, so liminf s(G_n)>=b. Since c_n->b, s(G_n)->b.

For each fixed r, only O_D,r(1) base vertices have their r-ball affected by the two subdivisions and new connections. All non-base vertices number o(|A_n|). A uniform root of G_n consequently has the same limiting rooted-ball laws as A_n. For D=3 the cylinders are cycles or two concentric even cycles with some corresponding spokes. These are planar; the two chosen horizontal edges may be taken on the outer cycle, so two disjoint connecting paths can be drawn in the exterior of the two cylinders. This gives the asserted planar strengthening and completes the theorem.

## 5. Independent Lean evidence and exact coverage

[JumpSpectrum50.lean](../sims/JumpSpectrum50.lean), exact Git blob 5e35c9c51ed90bdde965dd298957f6cb46d12f86, was checked locally using the supplied Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std, with warningAsError true and command:

    lean --error=hasSorry JumpSpectrum50.lean

Exit 0. Fourteen named axiom reports, each contained in {propext, Quot.sound, Classical.choice}; no sorryAx. In particular:
- charge_density and load_sublist_mono are unbounded list inequalities for arbitrary weights, vertices and edge counts; no finite search. In the graph application, list each selected edge once in inherited order and each selected vertex once. The endpoint condition is exactly inclusion of every selected edge's endpoints.
- diamondTail is the same five core edges and n consecutive tail edges as the original proof. diamond_tail_bound quantifies over all n, all sublists of this complete edge list and every vertex list containing their endpoints. diamond_witness supplies the four-vertex five-edge equality case. Together they check the essential exact 5/4 bound for every subgraph, not merely the full graph.
- mechanical_balance, periodic_residue and equal_layer_load prove the unbounded exact integer identities for the finite cylinder at rational slope k/N, with edge weight 2N and vertex load 2N+Nd+k. The mathematical cylinder construction realizes those hypotheses, including the wrap-around by periodicity. degree_bound covers a possibly active extra matching (if p=0, degree is just 2+d).
- connector_bound is the scaled arithmetic inequality from the two-connector proof.

The graph encoding, graph topology, real-slope limit, weak convergence, tightness and amenability arguments are mathematical proofs above, not claimed completely formalized. The new spectrum theorem needs independent review before promotion as an established companion. The original complete negative answer has my independent ACCEPT; a distinct nonauthor must still review the pinned proof and priority.
