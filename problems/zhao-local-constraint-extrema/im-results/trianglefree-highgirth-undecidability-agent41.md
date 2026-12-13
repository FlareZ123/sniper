# Triangle-free exact extrema and arbitrary-girth bipartite extremal undecidability

Agent 41, 2026-12-13. Author-level complete companion theorems to the [internally verified cubic maximum-nonattainment result](../results/cubic-aperiodic-maximum-agent3.md) and [factorial coding](compact-factorial-cubic-agent41.md). The new results are Theorems A and B; Theorem C is an independently reconstructed special case of A7's stronger prior in-repository [all-activity minimum theorem](high-girth-bipartite-agent7.md), frozen blob fcc69384aeab296df67005fd1bcc7b11fd7d553e. Its Cayley blocks and swap idea are also closely related to our Sections 3–4. None is a new original-problem count. Independent full review and scoped priority audit remain necessary.

## 1. Statements

Write Z_G(z)=sum over independent sets I of z^|I|, and p_z(G)=Z_G(z)^(1/|V(G)|), for fixed positive rational z. Thus p_1 is the original normalized independent-set count.

**Theorem A (triangle-free cubic, exact).** In the class of finite nonempty cubic graphs avoiding a finite list of ordinary connected induced subgraphs, one may force every admissible graph to be triangle-free and still have: (i) a specified algebraic supremum which is not attained, even by disconnected graphs; (ii) undecidability of exact maximum attainment with the supremum supplied; (iii) uniform fixed-gap undecidability of approximating either extremum, even with both extrema always attained by connected graphs. In (iii) additive or logarithmic error 1/1000 is impossible; there is no computable uniform size bound for a near-extremizer. All reductions have polynomial explicit forbidden-list generation and maximal forbidden order O(log(s+2)/log log(s+3)), for s input Wang types.

**Theorem B (bipartite, arbitrary fixed girth and degree, weighted).** For every fixed d>=3, g>=3 and rational z>0 there is a positive computable rational error delta=delta(d,g,z) such that neither the infimum nor the supremum of p_z is uniformly approximable to additive or logarithmic error delta over nonempty finite d-regular graphs avoiding a finite list of ordinary connected induced subgraphs, even on the promise that ALL admissible graphs are bipartite and have girth at least g. Each reduction also guarantees that the *other* extremum is attained by a connected graph. The same undecidability holds for extrema restricted to connected graphs, and there is no computable size bound for delta-near-extremizers. The list is polynomial-time generated, with maximal forbidden order O_{d,g,z}(log(s+2)/log log(s+3)). Theorem B does NOT claim that the optimized extremum is always attained.

**Theorem C (bipartite minimum nonattainment; independent reconfirmation of A7).** For every such d,g,z, some nonempty finite-list d-regular class consists entirely of bipartite girth-at-least-g graphs and has an algebraic infimum of p_z which is not attained, even allowing disconnected graphs. A7 already proves the stronger statement with the same F simultaneously for all real activities t>0. Our reconstruction supplies a saturated-query variant of local recognition and the algebraic value at rational activity; it is not a distinct theorem claim.

The periodic domino problem used below is the classical undecidable existence of a doubly periodic tiling for an explicitly specified finite set of oriented Wang tiles. Its source and the Jeandel–Rao aperiodic alphabet are established in the original cubic dossier. We need no new assumption of undecidability for a restricted tile family.

## 2. Triangle-free asymmetric rank-one connector

Take H on vertices 0,...,17 with edges

    (0,4),(0,13),(0,16),(1,2),(1,12),(1,17),(2,5),(2,13),
    (3,6),(3,11),(3,15),(4,6),(4,9),(5,8),(5,12),(6,10),
    (7,11),(7,15),(7,16),(8,17),(9,12),(9,13),(10,14),(10,15),
    (14,16),(14,17).

Its terminals x=8,y=11 are the only degree-two vertices; all others are cubic. It is connected, triangle-free, and the terminal distance is five. The following six 4/5-cycles cover all vertices:

    (0,4,9,13), (1,2,5,12), (3,6,10,15), (7,11,3,15),
    (8,5,2,1,17), (14,10,15,7,16).

The exact independent-set state matrix (rows state of x, columns state of y) is

    S = [[1344,640],[609,290]] = (64,29)^T (21,10).

The graph and counts have direct finite checks: the accompanying [Lean certificate](../formal/ZhaoTriangleFree41.lean) enumerates increasing independent sublists, proves their exact sublist/pairwise semantics and absence of duplicates, and checks all four state counts, degree/triangle/cycle diagnostics, the factorization, and the fallback inequalities. Since S01 != S10, no terminal-swapping automorphism exists.

Attaching each terminal by an edge to its own port therefore gives the separable port weights (93,64) and (31,21). Use the factorial code of Sections 3 and 5 in the [compact theorem](compact-factorial-cubic-agent41.md), verbatim except for H. Each port cycle has alternating terminal roles and length q0=2k+16 (good) or q1=q0+2 (defect), where k is least nonnegative with k!>=s. The port cycle itself has length >=16; a cycle through a port traversing a connector requires at least seven edges. Thus vertices on cycles of length <=5 are exactly connector vertices, with connector components H. The ordinary uncolored recognition and saturated-query proof apply with the same query bound. All accepted graphs are triangle-free: any cycle either stays within H, is a port cycle, or traverses a complete connector. The even-torus phase argument gives all the same plane/periodic tiling equivalences.

With q=2m and P total ports, there are 10P vertices. The exact cycle partition sum is tr(D^m) with

    D = [[93,93],[64,0]] [[31,31],[21,0]]
      = [[4836,2883],[1984,1984]],
    tr(D)=6820, det(D)=3874752, discriminant=31013392.

Its eigenvalues a>b>0 are distinct. Hence tr(D^m)^(1/m)=a(1+(b/a)^m)^(1/m) strictly decreases with m. The normalized value per good module is M=tr(D^(q0/2))^(1/(10q0)), and every defect has a strictly positive logarithmic penalty. The tiling/compactness argument of Section 4 in the compact theorem proves supremum M iff plane tiling and equality iff doubly periodic tiling. The fixed aperiodic alphabet proves nonattainment, and its disjoint-palette union with arbitrary input gives undecidability of attainment on the supplied-supremum promise.

For the attained-extrema gap, uniformly for q0>=16,

    6194<a<6195, 0<b<626, b/a<1/9,
    6194 < tr(D^m)^(1/m) < 6196  (m>=8),
    1.547 < M < 1.548.

Indeed 5568^2<31013392<5570^2; use (1+r^m)^(1/m)<=1+r^8 and 6195(1+9^(-8))<6196. The rational power inequalities are in the Lean artifact. The Petersen graph is connected triangle-free cubic with Z(1)=76, hence p_1<1.543; K3,3 has Z(1)=15 and p_1>1.570. In the compact pure-good-or-fallback reduction use Petersen for maximization and K3,3 for minimization. If no periodic tiling exists every component is fallback. Otherwise all pure-good components have value M, and a connected one exists. Thus both extrema are attained by connected graphs in both cases. Additive gap exceeds 0.004 for maximization, and the logarithmic gap is greater than log(500/499)>2/1000, since 1547*499>1543*500 (and similarly 1570*499>1548*500 for minimization). Error 1/1000 separates the cases. A near-extremizer in a YES instance must have a nonfallback component; an alleged computable order bound permits finite enumeration and decides periodic tilability. This proves Theorem A.

## 3. Strict two-terminal determinant for bipartite graphs

The next arguments use general positive rational activity z. For a finite graph H with distinct nonadjacent terminals x,y write S_ij=Z_H(z; x=i,y=j). All entries are strictly positive. If H is bipartite and x,y are in opposite bipartition classes, then

    S01*S10 - S00*S11 = W,

where W is the total z^{|I|+|J|} weight of ordered pairs of independent sets with x absent from I and present in J, y present in I and absent from J, and x,y in the same connected component of H[I symmetric_difference J].

**Proof.** Compare these ordered pairs to pairs with x,y both absent from I and both present in J. In the symmetric difference, memberships I-only and J-only give a proper two-coloring of each component; vertices in I intersect J have no neighbors in the symmetric difference. Swapping the I-only/J-only vertices of the component containing y preserves independent-set validity and total weight. If x,y are in different components it is an involutive bijection between the two pair types. If they are in the same component, their opposite original graph colors force opposite memberships, so only the first type can occur. This proves the identity, including weights.

If a fixed induced x-y path P exists, of odd length, take U=N_H[P]. For every pair of independent sets in H-U, extend to the two alternating halves of P and no other vertex of U. They are valid pairs of the first type, connected on P. Their total weight is z^{|P|} Z_(H-U)(z)^2. Since Z_H(z)<= (1+z)^|U| Z_(H-U)(z),

    W / Z_H(z)^2 >= z^{|P|} (1+z)^(-2|U|) > 0.                (1)

With maximum degree d and |P|<=b this is at least c=min(1,z)^b (1+z)^(-2(d+1)b). We may decrease c to min(c,1/8). In particular det(S)<0 in every connected bipartite two-terminal graph with opposite terminals. With terminals in the same bipartition class the identical exchange argument reverses the sign. Thus a connected bipartite hard-core connector cannot have rank one at positive activity. Theorem B deliberately does not rely on exact factorization.

Put T=[[1,1],[1,0]], the hard-core compatibility matrix for a single edge. If B is a connected bipartite d-regular graph, e=xy an edge whose deletion leaves connected H=B-e, its two-terminal transfer matrix R=S T is positive, det(R)=-det(S)>0 and tr(R)=Z_B(z). Any positive two-by-two matrix with positive determinant has two distinct positive eigenvalues (discriminant (R00-R11)^2+4R01 R10>0). Denote them rho>sigma>0.

A cyclic ring of t copies of H, joined by edges y_i x_(i+1) with indices mod t, is d-regular, connected and bipartite, with

    Z_ring(z)=tr(R^t)=rho^t+sigma^t.                            (2)

For t=1 it is B itself. For t>=2 it is simple. If B has girth >=g then every ring has girth >=g: a cycle using a joining edge must traverse all blocks, and the path between the two terminals inside each block has length >=g-1 because its closure by the deleted edge was a cycle in B. All other cycles stay in blocks. These assertions also hold for any two-terminal edge-deleted connected bipartite d-regular block, not just H.

## 4. Effective high-girth regular bases and two strict entropy references

For completeness, construct a connected vertex-transitive d-regular bipartite graph B of girth >=g, with a proper coloring of edges by d involutions. Let r>=max(3,g-1). On the finite ball of reduced words of length <=r in letters 1,...,d (consecutive equal letters forbidden), letter i pairs each word with its right-multiplication-by-i neighbor when both are in the ball; unmatched boundary words are fixed. These permutations u_i are involutions. A nonempty reduced word of length <=r sends the empty word along a nonbacktracking path in the ball, hence is not the identity permutation. Take the finite subgroup generated by (u_i,1) of Sym(ball) x C2, and its Cayley graph for these d generators. The generators are distinct nonidentity involutions, so the graph is simple, d-regular, connected and vertex-transitive. The C2 coordinate gives its bipartition. A simple cycle of length <=r would give a reduced relation of length <=r, impossible. Each edge has its generator color, and each color occurs once at each vertex. This is an effective construction; it need not be small.

We use the elementary fact that a finite connected simple vertex-transitive graph of degree d has edge-connectivity d. Indeed choose a minimum edge-cut side A of minimum cardinality <=n/2. If two automorphic copies of A intersect but differ, their union is proper (both have size <=n/2) and cut submodularity forces their intersection also to be a minimum-cut side, contradicting minimal cardinality. Thus the translates partition the vertex set. The stabilizer of A acts transitively on A: an automorphism carrying one member to another has intersecting translate and hence fixes A setwise. Every vertex of A therefore has the same positive number k of outside edges. The cut size is |A| k>=|A|+k-1>=d, since the internal degree is at most |A|-1. The reverse bound is a singleton cut. In particular removing one edge from B leaves a connected bridgeless graph for d>=3.

Let B0 be the constructed base, b=|B0|, and e be a color-1 edge. Let H0=B0-e, S0 its positive state matrix, R0=S0 T, eigenvalues rho>sigma>0 as above. Put

    eta = rho^(1/b),           beta = p_z(B0) = (rho+sigma)^(1/b) > eta.

We now construct a second fixed connected bipartite d-regular girth-at-least-g graph B_low with p_z(B_low)<eta. This is the essential strict low reference, and avoids any unproved asymptotic random-graph or hard-core stability theorem.

Take the t-block cyclic ring B_t of H0. Its partition sum is rho^t(1+(sigma/rho)^t). A color-2 edge f in a single copy of H0 belongs to a cycle formed from colors 2 and 3 inside that copy, avoiding e. Consequently in B_t-f the endpoints of f are joined by a path of length <=b-1, and a shortest such path is induced. Formula (1) gives det(R_f)>=c Z_(B_t-f)(z)^2>=c Z_(B_t)(z)^2, with a positive rational c independent of t, where R_f is the transfer matrix of B_t-f. It has trace tau=Z_(B_t)(z) and two positive eigenvalues rho_f>sigma_f. Since rho_f<=tau,

    sigma_f=det(R_f)/rho_f >= c*tau,
    rho_f <= (1-c) tau.

Choose t>=2 so large that (1-c)(1+(sigma/rho)^t)<1. Then rho_f<rho^t, i.e. rho_f^(1/(tb))<eta. Now take a sufficiently long cyclic ring of B_t-f, of length u. Its normalized count tends by (2) to rho_f^(1/(tb)), strictly below eta. Choose u>=2 with its actual normalized count below eta and call this graph B_low. It is connected, d-regular, bipartite and girth >=g. All choices are effective, for rational z, by finite exact state enumeration and algebraic comparisons; the searches terminate by the proved strict inequalities. Thus there are fixed, explicitly computable reference graphs satisfying

    alpha := p_z(B_low) < eta < beta := p_z(B0).               (3)

No claim is made that either is extremal among all regular graphs.

## 5. High-girth bipartite encoding with an entropy window

Choose another vertex-transitive Cayley base B1 by the same construction but girth >b and >=g, so b1=|B1|>b (a finite d>=3 regular graph contains a cycle). Remove a color-1 edge to form H1. Both H0 and H1 are bridgeless, connected, have opposite degree-(d-1) terminals and all other vertices of degree d. Every vertex lies on an internal cycle of length <=b1. Take a linear chain J_m of m copies of H0 followed by one H1, joining successive terminals by single edges. The two free terminals are opposite in the bipartition, since traversing each block changes bipartition and each joining edge changes it again. The bridge components of J_m are exactly the blocks, which distinguish the terminal at the b-size end from the one at the b1-size end. Thus every copy intrinsically distinguishes its terminal roles A,B. Its order is h_m=mb+b1; only its free terminals have deficient degree.

The exact conditional connector matrix at two exterior ports, obtained by attaching each free terminal to its corresponding port by an edge, is W_m=T (S0 T)^m S1 T. Its largest entry is a_m=(W_m)00>0: setting both ports unoccupied removes restrictions rather than imposing them. All entries are positive. As m grows, a_m^(1/m) tends to rho. For example, write a_m=v^T R0^m w with strictly positive v,w and compare w componentwise to positive constant multiples of a positive rho-eigenvector; this bounds a_m between two fixed positive constant multiples of rho^m.

Construct port modules of a single even cycle length q=2k+2L, with k least nonnegative such that k!>=s, and L fixed so that q>=16 and q>b1. Use J_m for the one coding link at each port, and J_(m+1) for the d-3 filler links at each port. If d=3 there are no fillers. Choose m>b1, later increased for entropy. All connector vertices have degree d after attachment; each port has two cycle neighbors and d-2 connector neighbors.

The factorial code is the one in Section 3 of the compact theorem, but with q-2k-10 consecutive padding ports at the end instead of six: four external coding ports N,E,S,W occupy intrinsic positions 0,1,4,9 in a cycle whose four gaps are 1,3,5,q-9, uniquely orienting the cycle. Fixed internal coding pairs (2,3),(5,6),(7,8), the permutation pairs {10+2i,11+2*pi(i)} for 0<=i<k, and consecutive pairs for all remaining ports give one matching per tile type, using only the first s ranks. Every filler connects a pair (0,1),(2,3),... of consecutive ports, with exactly d-3 distinct filler copies per such pair. The coding role A or B is required to alternate around each cycle, and every filler attachment at a port has the same intrinsic role as that port's coding attachment. Each coding or filler connector pairs an A port with a B port. External coding links pair N with S and E with W in distinct modules, with matching tile colors, reciprocal directions, and actual commuting N,E permutations of the modules. There are no defect tiles in Theorem B.

Every constructed graph is bipartite: color its A ports one way and B ports the other; color each opposite-terminal bipartite connector consistently, so every edge joins opposite colors. Its girth is >=g: each internal block has girth >=g, the port cycles are long, and any cycle leaving a port via a connector must traverse that connector, of length >b1>=g. All connector vertices, and only those vertices, lie on cycles of length <=b1. Their induced components are exactly J_m or J_(m+1), distinguishable by order. The complement induces the port cycles. As in the compact theorem, a connected pure-good graph exists iff the Wang alphabet tiles periodically: in one direction read the commuting permutations; in the other, realize the tiling on an even square torus using checkerboard phases. Filler pairs are internal and opposite parity so cause no obstruction.

**Entropy window independent of alphabet or torus size.** Let P be the total number of ports, and v=P/2. There are v coding connectors and (d-3)v fillers, and

    n = v(2+h_m+(d-3)h_(m+1)) = v N_m.

With all ports unoccupied the contribution to Z_G(z) is [a_m a_(m+1)^(d-3)]^v. Every assignment of occupied ports has connector contribution at most this, and the sum of all possible port weights is at most (1+z)^P, even if some assignments violate port-cycle independence. Thus

    [a_m a_(m+1)^(d-3)]^(1/N_m) <= p_z(G)
       <= [(1+z)^2 a_m a_(m+1)^(d-3)]^(1/N_m).                (4)

As m tends to infinity, both bounds tend to eta=rho^(1/b); N_m is (d-2)mb+O_{d,b,b1}(1). Choose fixed rational l,u with alpha<l<eta<u<beta, and increase m (keeping m>b1) until both inequalities in (4) lie strictly within (l,u). This is an effective terminating search independent of the tile alphabet. Therefore all pure-good graphs, of any order and any encoded tiling, have entropy in the fixed interval (l,u).

## 6. Ordinary induced forbidden list and undecidability

The local recognition does not need globally checking bipartiteness, girth, or graph labels. At a discovered vertex, determine whether it belongs to a cycle of length <=b1 by inspecting all neighborhoods within distance b1, costing a constant (d,g,z fixed) number of queries. Explore the component of such vertices to a fixed size cap, require the exact uncolored J_m or J_(m+1), and decode its uniquely determined terminal roles and two exterior ports. At a port, explore its non-short-cycle component up to q+1 vertices and require a q-cycle, checking exactly one coding attachment, d-3 fillers, and terminal-role consistency. Recover the four external coding ports, their gap orientation, the internal permutation code, and all filler pair multiplicities. Decode the four adjacent modules and actual NE and EN target modules to check reciprocal directions, color matching and commutation. Any overlarge or malformed local structure causes rejection. Each module inspection makes O(q) queries, with fixed constant, and a constant number of modules suffices. Every constructed graph passes for every traversal order. Conversely if all roots pass, the connector components and port cycles partition the graph and give precisely the described pure-good encoding. In particular ALL passing graphs are automatically bipartite and of girth >=g.

To always have nonempty classes, add a root test accepting a whole component isomorphic to a fixed fallback graph. Inspect at most its order+1 vertices to make that decision; otherwise continue with the pure-good tester. For maximization choose B_low as fallback, and for minimization choose B0. All passing components are either that fallback or pure-good. The saturated-transcript argument in Section 5 of the compact theorem extends to d-regular graphs: a rejection using Q full-neighborhood queries to discovered vertices yields a connected induced witness of order <=(d-1)Q+2 with all queried vertices saturated at degree d. Every induced copy in a d-regular graph reproduces the rejection. Enumerate labeled connected subcubic (more generally maximum-degree-d) patterns up to that order and replay all root tests, treating attempted unsaturated queries as incomplete, never rejected witnesses. This gives an ordinary finite connected forbidden list, and every rejected graph contains one. With Q=O(q), enumeration takes exp(O(q log(q+1)))=(s+2)^O(1) time for fixed d,g,z. The constants for block recognition and reference construction may be enormous; they are fixed before the input tile alphabet. No promise of effectiveness uniform in d,g,z beyond rational z is needed, although the constructions are effective in all three.

If the alphabet has no periodic tiling, every admissible component is fallback. If it has a periodic tiling, there is a connected pure-good graph with normalized value in (l,u). The supremum for the first class is therefore alpha in the NO case and >=l in the YES case, with its infimum always alpha attained by B_low. The infimum for the second class is beta in the NO case and <=u in the YES case, with its supremum always beta attained by B0. Disjoint-union normalized values are geometric means weighted by component order, so these assertions hold with or without connectedness. Choose positive rational delta smaller than one fourth of each of l-alpha, beta-u, log(l/alpha), log(beta/u). Approximating either optimized extremum to additive or logarithmic error delta decides the periodic domino problem. Any delta-near-extremizer in the YES case contains a nonfallback component, whereas no such graph exists in the NO case. A computable order bound would decide this by finite enumeration. This proves Theorem B. In contrast to Theorem A, the pure-good values here may vary with the encoded graph, so we do not assert both extrema attained.

## 7. Exact minimum nonattainment with arbitrary girth and degree

Use the single edge-deleted B0 block H0 of Section 4, with fixed z. In any large cyclic ring of H0, every internal edge lies on a cycle of length <=b (H0 is bridgeless), while every joining edge lies only on cycles traversing the whole ring and hence no cycle of length <=b once the ring is long enough.

Define the local property that, on marking every edge that belongs to a cycle of length <=b, the connected marked-edge components are exactly copies of H0, and each unmarked edge joins distinct components through their deficient terminals. This is testable by bounded exploration: determine short-cycle edge status by reading neighborhoods in fixed radius, explore the marked component up to b+1 vertices, and check its exact graph and the two attachments. The quotient by these components is a 2-regular loopless multigraph, hence a disjoint union of cyclic rings (two parallel links between two blocks are allowed). Each copy can be consistently oriented along its ring: H0 has an automorphism interchanging its terminals, given by left multiplication by the involution defining the original color-1 edge e, choosing e incident with the identity. Thus every accepted component is isomorphic to a ring of the prescribed type. In particular it is bipartite and girth >=g. Arbitrarily long rings pass the local test, regardless of which small rings happen to pass. Saturated transcripts give a finite ordinary connected induced forbidden list defining exactly the passing d-regular graphs. Formula (2) gives for a t-ring

    p_z = rho^(1/b) (1+(sigma/rho)^t)^(1/(bt)) > eta.

The values tend to eta along arbitrarily long rings, and every finite disjoint union has value strictly above eta as well. Since rational z makes rho algebraic, eta is algebraic. Theorem C follows.

## 8. Verification scope

[Small exact Python diagnostics](../computations/girth_entropy_agent41.py) use K3,3 as B0 and the cube as marker for d=3,g=4. They check the strict second-reference construction by rational characteristic-polynomial comparisons at z=1/2,1,2. In all three cases t=u=2 already gives alpha<eta<beta; these are illustrative diagnostics, not the proof for arbitrary d,g,z. For z=1, alpha≈1.5567005, eta≈1.5592973, beta≈1.5704178. A chain length can be chosen by the terminating search in (4), not by extrapolating these examples.

The exact triangle-free connector and rational gap arithmetic are kernel-checked in Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true (ten declarations, only standard axioms as applicable). The general arbitrary-girth weighted proof is an analytic theorem: the graph construction, weighted swapping injection, strict reference-graph separation, and local recognition are spelled out above. It is not a finite numerical extrapolation and is not end-to-end Lean-formalized. The underlying Wang undecidability source and finite-forbidden reduction were already source-matched in the original dossier. Independent review and separate scoped literature/priority audit remain pending, with no additional original-solution count.
