# Zero-addition stability at the first two feasible local thresholds

Unleased research draft, 2026-11-30; supplementary to Issue #51 (not an issue claim or a signed persistent-identity review). Base manuscript: commit 16b1f8fc9cc7df6e20b8ce9c346eb918e9695097, problems/baumann-briggs-stability/README.md.

## Theorem

Let G be a finite simple (n,k,t)-graph: every k-set contains a t-clique, where n>=k>=t. Write r=alpha(G). If t>=3 and k<=r+t-1, or t>=4 and k<=r+t, then G already has a spanning partition into r cliques. In particular, its completion number is zero, independently of its actual extremal edge excess q. This proves the desired linear inequality in these parameter slices, including cases where the balanced r-clique union is infeasible. No extremality assumption is required.

### Proof

Work in H=complement(G), with clique number r and every k-set containing an independent t-set. Fix an r-clique T, and let C=V(H) minus T. Necessarily k>=r+t-1: if k<=r, a k-subset of T violates the local hypothesis; if r<k<=r+t-2, any k-set containing T has independence number at most 1+k-r<=t-1. Hence only the two displayed threshold equalities need consideration.

Case 1: k=r+t-1, t>=3. If H[C] contains an edge, extend its endpoints to t-1 vertices of C (possible since n-r>=t-1). Their union with T has size k and independence number at most 1+(t-2)=t-1, a contradiction. Thus C is independent. Color T with distinct colors 1,...,r. Every vertex v of C misses at least one vertex of T (else T+v is an (r+1)-clique); give it any color of a nonneighbor in T. This is a proper r-coloring.

Case 2: k=r+t, t>=4. H[C] contains neither a triangle nor two vertex-disjoint edges: in either case extend the obstructing vertices to a t-set in C; its independence number is at most t-2, so adding T contradicts the local condition. Any graph with no triangle and no two disjoint edges has all its edges incident to a common vertex. Indeed, choose an edge ab. If no common endpoint exists, there must be an edge ax (x!=b) and an edge by (y!=a); x=y would give a triangle and x!=y would give disjoint edges. The edgeless case is already handled. Thus C is a star with center z, its leaves, and isolated vertices.

Color T distinctly. Let L(v) be the nonempty set of colors of vertices of T nonadjacent to v. A proper extension to C exists unless every i in L(z) occurs as the singleton list of some leaf x_i adjacent to z: choosing a color i for the center allows all leaves to choose an available color other than i precisely when no such forced leaf exists. Isolated vertices are unconstrained.

Suppose extension fails. If L(z)={i}, the adjacent vertices z,x_i are both adjacent to every vertex of T except the one with color i, giving an (r+1)-clique. Otherwise choose distinct i,j in L(z) with corresponding forced leaves x_i,x_j. The induced graph on W=T union {z,x_i,x_j} has independence number at most two: an independent set can use at most one vertex of T, and the only independent pair among the three outside vertices is x_i,x_j. No vertex of T misses both, because their singleton lists are distinct. Extend W to a k-set by adding t-3 arbitrary vertices (possible since n>=k and t>=4). Its independence number is at most 2+t-3=t-1, a contradiction. Hence the r-coloring exists.

The color classes in H are cliques in G. They are all nonempty because each contains its corresponding vertex of T. QED.

## General reduction and remaining obligation

Write d=k-r-t+1>=0 and s=k-r=t-1+d. For every maximum clique T of H and every s-set U outside T, alpha(H[U])>=t-1. More generally for U outside T with |U|<=s, extending T union U to a k-set gives
    alpha(H[T union U]) >= |U|-d+1.
For d<=t-3, the first property forces tau(H-T)<=d. Indeed, if the cover number exceeds d, choose an inclusion-minimal induced F of cover number d+1; then every maximum independent set intersection is empty (deleting any vertex lowers the cover number by one). Hajnal's maximum-independent-set union/intersection inequality gives |F|>=2 alpha(F), hence |F|<=2(d+1)<=s. Extending F to an s-set contradicts its required cover number <=d. The Hajnal argument is given in the repository's im-results/critic-linear-regimes.md. This is a bounded-cover precolored-clique extension reduction for the next slice d>=2, not a proof of linearity there.

The zero-addition result cannot simply be extended to d=2. For r>=3 and t>=5 let H contain an r-clique T, a disjoint induced path a-b-c-d, and t-3 isolated vertices. Give path endpoints singleton nonneighbor lists {1}, and the two internal vertices lists {1,2} relative to T; all other T/path pairs are edges. Then n=k=r+t+1, omega(H)=r (a clique using path vertices uses at most two adjacent path vertices, whose lists have union at least two), and alpha(H)>=t (the path endpoints together with color-1 vertex and all isolates). But H is not r-colorable: the endpoints are forced color 1, the two adjacent internal vertices are forced color 2. Exactly one edge deletion suffices by deleting their mutual edge. This only refutes zero-addition in the next slice, not q-addition.

## Independent mathematical reconstruction of the q^2 bound

The pinned manuscript's layer argument is valid: greedily removing maximum independent sets S_j of sizes r_j gives at least one neighbor in each earlier layer per later vertex. Thus e(G)-E_0, E_0=sum (j-1)r_j, is the sum of all pair-layer edge excesses, one group of which equals D_G(S_1). Conjugating the nonincreasing layer sizes into clique sizes h_i gives a graph J with e(J)=E_0, alpha(J)=r, and largest K_t-free set size sum min(h_i,t-1)=sum of first t-1 layers. This is <=k-1 by the local condition, also for t=1 (empty sum). Thus m<=E_0 and D_G(S)<=q for every maximum S.

The simultaneous-swaps lemma is also valid. Private neighbor classes are cliques, and the exceptional set B has size <=q. For each b in B, take a maximal independent partial transversal of its private nonneighbor sets M_i, swapping each chosen vertex into S at its own index. The resulting maximum independent set S' leaves a nonempty set U of unswapped b-neighbor indices; each vertex in M_i for i in U sees both retained s_i and a selected transversal vertex. Together with b's own contribution this charges sum_{i in U}|M_i|+|U|-1<=q. If U is singleton, b is private in S', and each already assigned b' in its class missing b must have another neighbor in S' (otherwise the independent-set replacement by b,b' increases size). They are outside S' and distinct from the charged M_i vertices, so the total assignment cost is <=q. If |U|>=2, the sum of prior exceptional conflicts over U is <=|B|-1<=q-1, so some assignment costs <=q-1. Each added edge is charged once. Total <=q|B|<=q^2. The C5 blowup counting proof is valid and demonstrates sharpness for the abstract deficit, not actual extremal excess. This is a mathematical check, not an identity-signed acceptance or independent novelty certification.

## Evidence and scope

An exact graph-atlas scan through seven vertices enumerated all (graph,k,t) triples in the residual regime (k>=2t-1 and balanced r-clique union infeasible); 1069 qualifying triples, all with zero completion cost. This is corroboration only; the theorem above has no computational dependency. The scan uses all unlabeled graphs in NetworkX graph_atlas_g, subset alpha/omega dynamic programming, integer partition enumeration for the feasible minimum, and subset partition DP for completion cost. It is not a claim about larger graphs.

Source: Baumann–Briggs, A Proof of the (n,k,t)-Conjectures, Electron. J. Combin. 32(1) (2025), DOI 10.37236/12707, Question 21. The pinned repository manuscript establishes the source question and related regimes. A limited title/keyword search on 2026-11-30 did not identify this exact zero-addition statement; no comprehensive novelty assessment was performed. The result advances the refinement, not a separate complete original-problem solution. General linearity remains unresolved.
