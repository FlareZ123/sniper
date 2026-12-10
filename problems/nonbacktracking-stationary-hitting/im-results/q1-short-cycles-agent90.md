# Locally uniform subcubic graphs with a short cycle in their cubic kernel

Agent 90, 2026-12-10, issue #4426. **Author-level companion theorem** to the Breen et al. Question 1 classification, not a further original-question count. Independent review and scoped novelty remain open.

## Theorem

Let G be a finite connected simple graph of minimum degree at least 2 and maximum degree at most 3. Cycles are locally uniform. If G is not a cycle, suppose that it is locally uniform and that the multigraph H obtained by suppressing degree-two vertices contains parallel edges or a cycle of length 3 or 4. Then, up to isomorphism, G is one of exactly the following eight graphs:

1. K(2,3);
2. K4;
3. K4 with every edge subdivided once;
4. the triangular prism with its six triangle edges subdivided once and its three matching edges left unchanged;
5. K(3,3);
6. K(3,3) with every edge subdivided once;
7. the cube;
8. the cube with every edge subdivided once.

All eight graphs are locally uniform. Thus all other noncycle locally uniform subcubic graphs have a simple cubic kernel of girth at least 5.

The parallel-edge and triangle parts below are analytic. The square part reduces to a finite exact rational and integer response calculation; the executable source, bounds, and full census counts are included.

## 1. Kernel criterion and a new local resistance identity

Use the [A82 exact Q1 characterization](local-uniform-classification-agent82.md), blob 1b132f8f6d0c8869c7c975783bf0e2766bcf8858, and the [A8 suppression theorem](q1-subdivision-review-agent8.md), blob 27f3aa1791e3ba0e6ff6241b38fb80c594197dc4. A locally uniform noncycle has no adjacent degree-two vertices; suppressing the isolated degree-two vertices yields a connected loopless cubic multigraph H, with each edge e marked by its original length l_e in {1,2}. If m=sum_e l_e, the criterion is exactly

    R_ij = p_e = 2/3 - l_e/m  (e=ij),                       (1)

where R is the effective resistance for H with unit resistances, or equivalently p_e is the inclusion probability of that individual unit edge in a uniform spanning tree. The factor 1/3 of the weighted kernel resistances cancels. Parallel edges necessarily have equal lengths by (1), and simplicity of G forces that common length to be 2. Conversely a length-marked cubic loopless H satisfying (1), expanded into a simple graph G, is locally uniform by A8.

Write L for the unit Laplacian and L^+ for its Moore–Penrose inverse. At vertex i, let j,k,h be the three neighbors listed with multiplicity; put p_j=R_ij, p_k=R_ik, p_h=R_ih and x=R_jk, y=R_jh, z=R_kh. Since L e_i=sum_{v=j,k,h}(e_i-e_v), we have (e_i-e_j)^T L^+ L e_i=1. The resistance polarization identity gives

    x+y=4 p_j+p_k+p_h-2,
    x+z=p_j+4 p_k+p_h-2,
    y+z=p_j+p_k+4 p_h-2.

Solving yields the key identity, valid also when the neighbors repeat,

    R_jk=2p_j+2p_k-p_h-1=1-(2l_ij+2l_ik-l_ih)/m.       (2)

## 2. Parallel edges and triangles

For a double parallel pair but not a triple pair take j=k in (2). Both lengths are 2, so m=8-l_ih=6 or 7. A connected cubic kernel with such a double pair has at least four vertices, hence six edges, and at least two subdivided edges, so m>=8: impossible. A triple pair saturates both vertices and gives precisely K(2,3) on expansion. Henceforth H is simple.

In a triangle let its edge lengths be x,y,z and its external lengths a,b,c (a is attached at the common endpoint of x,y). By (1),(2),

    m/3=2(x+y)-a-z=2(y+z)-b-x=2(z+x)-c-y.

The differences show that three times a difference of internal lengths equals a difference of external lengths; the latter has absolute value at most 1. Therefore all three internal lengths are x and all three external lengths are a, and m=9x-3a. The only possible positive profiles are (x,a,m)=(1,1,6),(2,2,12),(2,1,15); (1,2,3) is smaller than the minimum edge count of a simple cubic graph.

The first gives H=K4, all lengths 1. The second has six distinct length-2 edges, hence at most six kernel edges: H=K4, all lengths 2. In the last there are at least three length-2 edges so H has at most 12 edges, or 8 vertices. On four vertices K4 has constant leverage, excluding mixed lengths. On six vertices, each of the three outside vertices needs at least one of the three attachments from the triangle, since the outside induced graph has maximum degree 2. Thus all have exactly one attachment, forming another triangle. H is the prism, and m=15 forces the other triangle's edges to have length 2.

On eight vertices, the only subdivided edges are those of the given triangle. Its three pairwise resistances are 8/15. The response on the triangle is the Laplacian of a complete graph on three vertices with conductance 5/4 per edge (the resistance matrix determines the response uniquely via double centering). Subtract the unit triangle Laplacian. This exterior response W is zero on constants and 3/4 times identity on their orthogonal complement. Each triangle vertex has one outgoing attachment, so W=I-K where K=P A^{-1}P^T, P lists the three exterior attachment vertices as unit rows and A is the grounded exterior Laplacian. Thus K=(I+J)/4. It has distinct rows, hence the attachments are distinct, and the grounded response on the three outside attachment vertices is K^{-1}=4I-J. Removing their unit grounding gives 3I-J, the unit triangle response.

The five outside vertices comprise three attachment vertices of degree 2 within the outside graph and two remaining vertices of degree 3. If the latter are nonadjacent, both join all three attachments: the pairwise response conductance is 2/3, not 1. If adjacent, there are four edges from them to attachments and exactly one direct edge between attachments. Its two endpoints each have one remaining attachment to different remaining vertices: attaching both to the same vertex would give it degree 4, since the third attachment must join both. Eliminating the two remaining vertices then strictly augments the direct edge's conductance beyond 1. Neither case has the required unit triangle response. This eliminates the eight-vertex case analytically.

## 3. Square: a bounded rational profile calculation

Assume now H is triangle-free and contains a square, with cyclic vertices 0,1,2,3. There are no chords and each square vertex has one exterior attachment. Equating the two applications of (2) to each opposite pair shows that external lengths at opposite vertices agree, because the two external lengths differ by at most 1 whereas the internal length difference is even. The two internal equations then force opposite square lengths to agree. Write x=l_01=l_23, y=l_12=l_30, a=external length at 0,2, b=external length at 1,3. The dihedral action permits x<=y and a<=b independently (rotation interchanges both; reflection through an edge midpoint interchanges external parities and preserves the internal edge types).

Let S=x+y. On the zero-sum subspace use the orthonormal basis f=(1,0,-1,0)/sqrt(2), q=(0,1,0,-1)/sqrt(2), g=(1,-1,1,-1)/2. By (1),(2) the centered resistance matrix, i.e. the inverse response M on this subspace, has block entries

    A=(1-(2S-b)/m)/2,  B=(1-(2S-a)/m)/2,
    C=(x-y)/(2m),     g0=1/6+(2S-a-b)/(4m).

Here (A,C;C,B) is the f,q block and g0 is the g entry. This follows by evaluating -R/2 on zero-sum vectors; all mixed entries with g vanish. Let D=AB-C^2, U=B/D, V=A/D, Z=-C/D, G0=1/g0. The response M^{-1} has f,q block (U,Z;Z,V) and g entry G0. Subtract the original square Laplacian, which has entries 2,2,4 in this basis. The resulting exterior response W satisfies 0<=W<=I on the zero-sum space: W=I-K, K=P A_out^{-1}P^T, with A_out the grounded exterior Laplacian (positive definite because the graph is connected) and P the unit-row attachments. W is a Laplacian and K is entrywise nonnegative. Necessary conditions are A,B,D,g0>0 and

    4<=G0<=5,  2<=U,V<=3,
    (U-2)(V-2)>=Z^2,  (3-U)(3-V)>=Z^2.

Nonpositive off-diagonals of W add

    G0<=2 min(U,V),  G0/4-|Z|/2>=1.

For example, the opposite entries of W are G0/4-U/2 and G0/4-V/2; adjacent entries are 1-G0/4 plus or minus Z/2. (Constants contribute zero to W.)

**Absolute size bound:** if m>=40, since all four labels are 1 or 2,

    U <= 2m/(m-7-1/(m-7)),     G0 >= 12m/(2m+18).

The first follows directly by inverting the f,q block and using 2S-b,2S-a<=7, |x-y|<=1. All denominators are positive. The lower bound on G0 is strictly greater than twice the upper bound on U: equivalently 3(m-7)^2-3>(2m+18)(m-7), whose difference is (m-39)(m-7)-3>0. This contradicts the preceding inequalities. Therefore 6<=m<=39 (the lower bound follows from simplicity and cubicity). Only 3*3*34=306 integer profiles remain, before any response tests.

With f0=(1,0,-1,0), q0=(0,1,0,-1), gvec=(1,-1,1,-1), the full K is

    K=J/4+(3-U) f0 f0^T/2+(3-V) q0 q0^T/2
          -Z(f0 q0^T+q0 f0^T)/2+(5-G0)gvec gvec^T/4.

Rows sum to 1. Equal rows are equivalent to equal outside attachment vertices: the forward direction follows by testing (e_i-e_j)^T K(e_i-e_j) and using positive definiteness of A_out^{-1}; the reverse direction follows from identical rows of P. Adjacent square vertices cannot share their port, because that would form a triangle. Collapse duplicate rows and columns by choosing representatives, giving K'. The inverse L'=K'^{-1} is the grounded exterior response onto distinct ports; it has nonpositive off-diagonal entries, diagonals at most 3, and row sums the attachment multiplicities.

When four ports are distinct, each has two remaining neighbors. If their direct internal edge set is E0, let d_i be the direct degree at port i. Any direct edge ij must have L'_ij<=-1. Further,

    d_i<=2,   3-L'_ii >= (2-d_i)/3,
    3-L'_ii=0 iff d_i=2.

Indeed, the Schur correction of the eliminated interior is B A_int^{-1} B^T with the nonnegative 0-1 port-incidence matrix B. The grounded interior inverse has nonnegative entries (maximum principle) and each diagonal entry is at least 1/3 (one-variable Schur complement, or Cauchy–Schwarz). The diagonal is strictly positive if there is any interior neighbor. Enumerate at most 2^6 direct edge sets.

The exact [Python gate](../sims/square_gate90.py), using Fraction arithmetic, and separately the [Lean executable rational gate](../sims/Q1ShortCycles90.lean), return precisely the following 12 profiles:

| x,y | a,b | m |
|---|---|---|
| 1,1 | 1,1 | 9,12 |
| 1,2 | 1,1 | 22 |
| 2,2 | 1,1 | 21,26,28,29,30,31,32 |
| 2,2 | 2,2 | 18,24 |

No assumption is made that every surviving profile is realizable. The remaining exclusions follow.

## 4. Direct deductions from the 12 survivors

For m=9 or 18 both opposite pairs of ports coincide. The collapsed grounded exterior response is (3,-1;-1,3). The two ports already have two ground attachments apiece and only one remaining neighbor. The diagonal 3 implies no interior neighbors, so they are directly joined. This is K(3,3), with all lengths 1 or all lengths 2 respectively by m.

For m=12 or 24 the ports are distinct with grounded response I plus the unit square Laplacian. The diagonals 3 force no further neighbors; the exterior port square is joined to the original square by the attachment matching, giving the cube. Again m forces all lengths 1 or all lengths 2 respectively.

For m=21 the collapsed two-port response is (9/4,-1/4;-1/4,9/4). The two ports cannot be directly joined (would saturate them and give diagonal 3). The subgraph on the square and these two distinct ports is K(3,3) minus the edge between the ports, with exactly two exit stems. The alternative route across either stem must traverse the other stem (resistance 1) and the effective resistance between the ports within K(3,3) minus that edge, which is 5/4. To see the latter, in K(3,3) every edge has inclusion 5/9 by symmetry and Foster's identity, hence its deleted-edge alternative resistance is 5/4. The alternative route resistance is thus >=9/4 (or infinite); the stem leverage is >2/3, contrary to (1).

For m=22 the direct-edge test forces the matching (0,3),(1,2) on the distinct ports. Each port has one additional interior neighbor. The required correction S_next=3I-adj(E0)-L' has rows (divided by 40)

    17  3 13  7
     3 17  7 13
    13  7 17  3
     7 13  3 17

These four rows are distinct but the matrix is singular. Since each port has one interior neighbor, distinct rows force distinct neighbors; the matrix would be a principal submatrix of the positive definite grounded interior inverse, impossible.

For m=26 the direct test forces the opposite matching (0,2),(1,3). In the network reduced to square and ports, let K=L'^{-1} and M the inverse of the square response on the zero-sum space. Block elimination gives the resistance across the direct edge between ports 0 and 2 as

    R=(e_0-e_2)^T K(e_0-e_2)
       + [K(e_0-e_2)]^T M[K(e_0-e_2)] = 15/26.

This identity follows by solving the port equation for unit injection at the two ports and substituting in the square equation; the resulting square injection sums to zero. The Python gate checks the rational calculation exactly. Its required length would be 26(2/3-15/26)=7/3, which is not an allowed length.

For the other five profiles the ports are distinct and the direct-edge test forces no port-port edges. The correction S_next=3I-L' is circulant. Denote its diagonal, adjacent and opposite entries by d/t,e/t,o/t respectively:

| m | t | d | e | o |
|---:|---:|---:|---:|---:|
| 28 | 17 | 12 | 5 | 12 |
| 29 | 32 | 25 | 11 | 17 |
| 30 | 45 | 37 | 18 | 17 |
| 31 | 140 | 117 | 65 | 33 |
| 32 | 143 | 118 | 77 | 14 |

At m=28 opposite rows of S_next coincide. By positive definiteness of the grounded interior inverse this forces opposite ports to have identical neighbor incidence rows. Adjacent ports cannot share an interior neighbor, since that would give a correction entry at least 1/3, whereas 5/17<1/3. There are therefore four distinct interior neighbors, giving two new vertex-disjoint squares (each opposite pair of ports and its two common interior neighbors). Each square must have all four edges of length 2, by the already exhaustive m=28 profile gate. Together with the original square there are 12 distinct length-2 edges and at least 12 kernel vertices, hence at least 18 edges. This would give m>=30, contradiction.

## 5. Final finite response exclusion, m=29,...,32

The remaining four cases each have an original square of length-2 edges, four distinct exterior ports with length-1 stems, no port-port edges, and two interior neighbors at each port. If r is the number of remaining interior vertices, the kernel has n=8+r and E=3n/2 edges. The fixed eight lengths imply E+4<=m<=2E-4. There are eight port-interior incidences, and each interior vertex has at most three; cubicity makes n even. Thus r>=4, r even, and from m<=32, E<=28, n<=18, so r is in {4,6,8,10}.

The following exact enumeration is finite and exhaustive; it does not rely on any graph generator completeness claim.

* Assign each interior vertex its 4-bit port-incidence mask, of popcount at most 3, with each of the four bits occurring exactly twice overall. Sort the masks (interior relabeling); because the prescribed correction is circulant, keep only the lexicographically least sorted sequence under the eight dihedral actions on the ports. Every possible graph has such a representative. Vertices with equal masks remain individually labeled, so overcounting is allowed.
* For every mask sequence enumerate all simple interior graphs with the required remaining degree 3-popcount(mask) at each vertex. Process vertices in order, choosing their remaining neighbors among higher indices, in increasing order. Reject edges between vertices sharing a port, and edges closing an already exposed triangle; triangle-freeness makes these exclusions necessary. The only other pruning is insufficient remaining eligible neighbors. Every feasible graph's edges are selected in exactly this order, so no feasible graph is lost.
* Every component of the interior must meet at least one port by connectedness. For each such graph the grounded Laplacian is A_int=3I-adj, positive definite. The candidate correction is B A_int^{-1}B^T. Solve exactly by fraction-free Bareiss elimination, obtaining det(A_int) and adj(A_int) times the 0-1 incidence column. Compare entries by integer cross multiplication with the table. The first column suffices to eliminate all candidates. Subsequent columns and a full tree-count test are included in the source but never needed.

All operations in the response solver fit signed 64-bit integers: with r<=10, the rows of the augmented matrix have Euclidean norm <=sqrt(13), hence every intermediate minor (including RHS minors) has absolute value <=13^5=371293 by Hadamard. Elimination products and the sum of at most ten back-substitution products remain much smaller than 2^63. The exact solution numerators are determinants with one RHS column. Divisibility is asserted throughout. The dormant full graph check uses 128-bit intermediate matrix-tree elimination.

The [C++17 exact census](../sims/square_residual90.cpp) produced the following complete totals (no time cutoff; assertions active):

| r | mask patterns | graphs | grounded graphs | correction matches |
|---:|---:|---:|---:|---:|
| 4 | 13 | 8 | 8 | 0 |
| 6 | 30 | 131 | 131 | 0 |
| 8 | 33 | 6224 | 6224 | 0 |
| 10 | 33 | 914366 | 914286 | 0 |
| total | 109 | 920729 | 920649 | 0 |

For r=10 only m=31,32 survive the fixed-length edge-count filter; for all other r all four m are tested. This proves that no remaining square profile is realizable.

## 6. Sufficiency and reproducibility

For K4, K(3,3) and the cube, edge transitivity and the sum of spanning-tree inclusion probabilities |V|-1 imply each edge has p_e=2/3-1/E. Either all lengths 1 (m=E) or all lengths 2 (m=2E) satisfies (1). For the two-vertex triple parallel kernel, each edge has p_e=1/3=2/3-2/6. In the prism, the two edge types have resistances 8/15 on triangle edges and 3/5 on matching edges, as calculated in the A8 suppression manuscript, satisfying (1) with m=15. This establishes all eight sufficiency claims.

Reproduction from the problem directory:

    python3 sims/square_gate90.py
    g++ -O3 -std=c++17 sims/square_residual90.cpp -o /tmp/square_residual90
    /tmp/square_residual90
    lean sims/Q1ShortCycles90.lean

Exact source blobs: Python d498af4b511102af3bd8b5dde3a85668d6a59ebc; C++ 02fd6130b3390ecf0584d1fc1b624bdc123e2eba; Lean 075b451f537fad0f1a11128e04896562549de870. All ran locally on 2026-12-10. Lean 4.36.0-rc2 accepted four named lemmas (local resistance formula algebra, triangle labels, square opposite labels, bound polynomial), using only standard axioms. The Lean #guard independently executes the 306-profile rational gate; it is not a kernel theorem of the exhaustive response census. The graph/electrical proofs are analytic and the residual computation is exact, with the completeness reduction above; not a claim of full formalization.

The Q1 original has two mathematical ACCEPTs and external priority HOLD. This result materially strengthens the structural/isomorphism aspect but remains an author-level companion pending separate review. Next open lane: simple cubic kernels of girth at least 5; a pentagon also determines a complete terminal resistance matrix via (1),(2).
