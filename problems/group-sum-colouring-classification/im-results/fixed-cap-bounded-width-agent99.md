# Fixed-cap interpolation and uniformly bounded cutwidth in planar Hamiltonian cubic detection

**Theorem (author level).** The all-orders optimal logarithmic nowhere-zero incidence-sum distinguishing theorem holds on simple plane bipartite cubic Hamiltonian cyclically 4-edge-connected graphs of cutwidth at most 600000 (and therefore pathwidth at most 600000). The width bound is explicit and absolute, independent of the order, exponent, ranks, and particular pair of groups. It does not increase witness order in the existing asymptotic transfer. In addition, the very same two fixed separated mirror-tree caps used in the large-order face-rail construction give invertible four-port transfers for **every** h>=34, with no group-dependent choice of cap. Exact interpolation therefore works on any plane bipartite cubic multigraph for all such h.

This strengthens the [all-orders theorem](planar-three-connected-all-orders-agent99.md) (1e579f0a1374f706ec01e3c8957bbe1c6a9ef05e) and its [Hamiltonian/cyclic-connectivity refinement](hamiltonian-cyclic4-planar-agent99.md) (b00be6d3b4bba55744f6e70411a84d5a2a6c93b3). The original lower bound remains applicable. Author-level companion, independent review and external priority pending, no original P3.5 increment.

## 1. Quantitative inverse bounds, fixed cap

Use the notation of [mixing and convolution-inverse theorem](planar-three-connected-mixing-agent99.md) (56e9f019b788f6a46771caf88e47c6c5526052be). In the base model omit all three boundary-dependent comparisons at each terminal. Its count Z_base is positive. Write Q=h-1 and v for a single-terminal probability of passing all three restored comparisons. For h>=34 that proof gives

    l = (h-6)/(h-3),
    w = 2(9h^2-56h+86)/((h-4)(h-3)^2 Q),
    l <= v <= l+w.

The strict margin can be made uniform. Put delta=1-(3/2)Qw/l. Then

    delta = (h^3-40h^2+222h-330)/((h-6)(h-4)(h-3)) >= 1/100.

Indeed, with s=h-34, 100 times the numerator minus the denominator equals 99s^3+6111s^2+94362s+2160, positive. Also l>1/2.

Consider a total-t block of the weighted relay B_v. The full h-by-h Hankel matrix, before deleting state 0, is F(a,c)=f(a+c), with f(t)=0, f(s)=v(t-s,s) elsewhere. Divide by the nonzero-position mean c0>=l, so f/c0=1-delta_t+epsilon. The mean-zero epsilon satisfies

    Q||epsilon||_infty + ||epsilon||_1 <= (3/2)Q w/l <= 99/100,
    ||epsilon||_1 <= Qw/(2l) <= 1/3.

Here the mean absolute deviation estimate is the one proved in the mixing theorem. For convolution inverse g0=(1/Q)1-delta_(-t) of 1-delta_t, the perturbation eta=g0*epsilon is a signed translate of epsilon. Its inverse series gives g=(delta_0+eta)^(-1)*g0 and

    ||g||_1 <= 2/(1-||eta||_1) <= 3,
    ||g-g0||_infty <= ||epsilon||_infty/(1-||epsilon||_1).

Since |g0(0)|>=1/Q, we obtain |g(0)|>=(1/100)/Q. Let U denote the inverse of F/c0. Reflection is an isometry, and the convolution operator norm on ell^2 is at most the ell^1 norm of its kernel, by the triangle inequality for translated vectors. Thus ||U||<=3 and |U_00|>=1/(100Q). The block inverse identity for a principal minor gives

    ((F/c0)_(S,S))^(-1) = U_(S,S) - U_(S,0) U_00^(-1) U_(0,S),
    ||B_v^(-1)|| <= (3+900Q)/l <= 2000h.

For clarity the principal minor is invertible by the nonzero cofactor U_00; the displayed identity follows from ordinary block multiplication. The total-t blocks are orthogonal, so the bound holds for the whole relay. The ordinary edge tensor E has ||E^-1||=1. Hence the inverse norm of the ideal product of four profile-weighted relays on the two rails is at most (2000h)^4, uniformly over h,H and every admissible profile.

Now fix the **original** two caps of [face-rail proof](planar-three-connected-face-rails-agent99.md) (85cf2dc92b032507db1763a6597524ece7082c0a), R=30000, L=3R+10=90010. The event of passing the three comparisons at one terminal depends on at most six internal edge labels. Different terminal supports are at dependency distance >=128: each support lies within two edges of its terminal, each dependency step moves at most four edges, and terminal distances exceed R. The explicit heat-bath estimate from the mixing theorem has row sum rho=12/(h-5)<=15/h<=1/2. Restoring the terminal comparisons one terminal at a time and telescoping the four conditional probabilities gives

    |W_raw/Z_base - product_i v_i| <= 18 rho^128/(1-rho) <= 36 rho^128.

Each conditional matrix entry of the physical four-port block sums over at most Q^2 choices of the two horizontal labels. The matrix has dimension |X|^2=(hQ)^2<=h^4, and ||E tensor E||<=h^2. Consequently the normalized transfer M(E tensor E) is within norm 36 h^8 rho^128 of the ideal product. Multiplying by the preceding inverse-norm bound, the relative error is at most

    36*2000^4*h^12*(15/h)^128
    <= 36*2000^4*15^128/34^116 < 1/64.

The last inequality is an exact integer inequality, kernel-checked below. Thus the original fixed caps work simultaneously for EVERY abelian H of every order h>=34. The original, unnormalized integer matrix is invertible as well; the group-dependent Z_base is used only in the proof of invertibility, never as an interpolation coefficient.

For H,K of common order h>=34, the direct-sum characteristic polynomial gives common rational identity interpolation by positive powers through degree 2|X|^2, separately for both cap parity patterns. This exact transfer uses the same fixed caps as the asymptotic filter, rather than a compactness argument with pair-dependent R. Together with the asymptotic uniform linear-size approximation already proved for h>=h0, and a finite maximum over 34<=h<h0, this still gives the uniform logarithmic witness order. The exact interpolation by itself has O(h^4 N) blocks, not uniform linear order.

## 2. Width-preserving planar cubicization

Use cutwidth of a given linear vertex order, i.e. the maximum number of edges between a prefix and its complement (parallel edges counted separately). The following elementary observation will be used twice. If a new graph has clusters in the old vertex order, all cluster-boundary cuts have at most c edges, each cluster has at most M vertices, and maximum degree <=3, then any order within the clusters gives cutwidth <=2c+3M: a cut through a cluster has its external crossing edges included among the preceding and following boundary cuts, and at most 3M additional internal edges. Restricting an order to a subgraph cannot increase width.

### 2.1 Arithmetic circuit input

Use Agent27's [compact signed-wire circuit](compact-signed-wire-detector-agent27.md) (7e4c2e10898aab776cb4b8fa806e90ae78f3d3fd) in Agent70's [planar bipartite comb/spine embedding](girth-transfer-agent70.md) (36f6c158ad417480c284410e61ff00590cadf11b), section 5. The abstract graph consists of the two paths (coefficient-1 fanout comb and arithmetic spine), monotone rungs, and source leaf; parallel spine wires are allowed at a doubling. Sweep the two paths in their forward orders, introducing the next endpoint pair of a rung in nondecreasing order on both tracks. At any intermediate cut, each track has only its latest introduced vertex with any unprocessed rung neighbor: earlier rung endpoints belong to already processed endpoint pairs. There are at most two such frontier vertices, each of degree at most three. Crossing rung edges can be charged to their processed frontier endpoints; crossing track edges also have their processed endpoint at a frontier vertex, including any doubled spine edges counted with multiplicity. Source leaf adds at most one. In particular the loose cutwidth bound <=9 holds. This loose bound also covers the case of absent rungs or endpoint ties. 

Each wire branch has at most 27 internal vertices and exactly one incidence at each terminal; the final tester stub uses at most two new vertices. Assign all wire vertices to the earlier terminal cluster and the final tester to its attachment cluster. Boundary cuts have at most the number of crossing abstract wires, including multiplicity. Cluster size <=1+3*27+2=84. Every resulting physical branch has width <=2*9+3*84<=300; a distinguishing connected component inherits the order. The claw for P_min=2 is smaller still. All order and bipartiteness proofs are unchanged.

### 2.2 Stretch and fill faces with bounded open buffer

In the [face-balanced planar cubicization](face-balanced-planar-bipartite-cubic-agent99.md) (7533258d5669ab72cf74928bd8e5c379364c5043), stretch every edge by a physical relay branch with at most 42 new vertices. Assign them to the earlier endpoint. Cluster size <=127, boundary width <=300, so stretched graph G' has width <=2*300+3*127<=1000. Balance the signed missing stubs around each face exactly as in that proof.

We now choose a particular noncrossing partition of each balanced cyclic signed boundary word. Cut the word at any starting point and scan. Keep a stack of at most two unassigned marks, all of the same sign. On reading an opposite sign, pair it with the top and pop; on reading a third same sign, triple the two pending marks and the new mark and empty the stack; otherwise push. Removed pairs have signed surplus zero, triples +/-3. Hence the final stack is empty because the word's total surplus is zero mod 3 and a nonempty stack has surplus in {-2,-1,1,2}. This is a noncrossing partition: when a block closes, its members are consecutive in the ordered list after removal of all already-closed blocks, and can be joined in a thin strip in the remaining disc. Equivalently, two different closed blocks cannot interlace, by the last-in-first-out rule. Moreover, every block spanning any cut of the linear word has a distinct member still pending at that cut. Thus at most two blocks span each word cut.

Fix a prefix of the vertex order of G'. Mark each stub by whether its incident vertex lies in that prefix. In a cyclic facial walk, between each successive pair of stubs with different membership lies a crossing edge occurrence; the facial-walk segments between successive stubs are disjoint. Summing over faces, there are at most twice the number c of crossing original edges, since each undirected edge has exactly two face-side occurrences, even if it is a bridge. A block with members of both memberships must span at least one transition between successive marks in the chosen linear word. At most two blocks span each transition. Therefore at most 4c blocks are mixed, summed over all faces.

Replace vertices with the three-port tensors as before; replace a pair by an all-ones wire, a triple by three such wires and a fresh ordinary vertex. Assign the entire filling gadget of each block to the cluster of its earliest original stub vertex. Each mixed block contributes at most three crossing edges between clusters. The original edges contribute at most c, so the new cluster-boundary width is <=c+12c=13c. A vertex gadget contains <=2049 vertices; a block gadget contains <=1+3*62=187 additional vertices. Each original vertex can own at most three blocks because it has at most three missing stubs. Hence the largest cluster has at most 2049+3*187=2610 vertices. With c<=1000, the resulting plane cubic multigraph has width <=2*13*1000+3*2610<=34000.

No count identity was changed: the exact face-balanced expansion allows any noncrossing pair/triple partition. The same coefficient and size bounds apply. If the two groups differ at 2-torsion, use the cube directly instead, so no additional input type is needed.

## 3. Width of every face-rail physical branch, independent of chain length

Let G be the cubic plane bipartite multigraph of width c<=34000. Assign the entire interior of each original edge corridor (all four slots, their chains and caps) to the earlier original endpoint cluster, keeping each original vertex in its own cluster. Every corridor has six external incidences: one main edge at each endpoint and two auxiliary corner connections at each endpoint. At a cluster-boundary cut, an original vertex in the prefix has all incident corridors already introduced. At an original vertex outside the prefix, any introduced corridor belongs to a crossing original edge. Thus each crossing original edge can contribute at most its main connection at the later vertex and its two auxiliary corner connections there. Boundary width <=3c. This argument uses the actual face-side incidences, so also handles parallel edges and digon faces.

Inside a cluster, introduce the original vertex and then its at most three owned corridors one at a time. External crossing edges are bounded by the sum of neighboring boundary widths, <=6c. Edges between the original vertex and different owned corridors, or between two owned corridors, are bounded by their at most 18 external incidences plus three vertex incidences, <=21. Within the current corridor, order the blocks in main-rail traversal order. At a block boundary, the main rail has at most one crossing, and each incident face-side rail at most one: the f-side and g-side auxiliary paths run monotonically along their own blocks, skipping the other side's blocks. So there are at most three crossings. At a cut through one block, edges between blocks are counted in its two neighboring boundary cuts, at most six. It remains to order the block itself.

### Mirror-tree cap order

The cap consists of two copies of a plane tree, with corresponding leaves linked by an alternating leaf cycle. In the first half then the second half, take depth-first preorder (left child before right); introduce both corresponding copies of each vertex consecutively. At paired-vertex boundaries, each tree has at most 2(L+2)+1 crossing tree edges, since any crossing child edge leaves a vertex on the active recursion stack, whose depth is at most L+1, plus possibly the central edge. The visited leaves are an initial segment of the leaf order, so the alternating cycle contributes at most two crossing edges at these boundaries. Between paired introductions the degree-three bound adds at most three. This gives cutwidth <=4L+20 for J, and deleting the two marked edges cannot increase it. Put the four rail vertices of the block before this cap order. The at most four attachments and two internal horizontal edges yield block width <=4L+30.

The complete branch thus has cutwidth

    <= 6c+21+6+4L+30
    <= 6*34000+21+6+4*90010+30
    < 600000.

The bound does not involve the number of blocks in any slot. Consequently it applies both to exact Cayley-Hamilton branches for h>=34 and to all retained large-h uniform-order approximants. By the Hamiltonian/cyclic-connectivity manuscript, these very same graphs are simple, plane, bipartite, cubic, 3-vertex-connected, Hamiltonian and cyclically 4-edge-connected. The cube and the two finite cyclic-lift witnesses (48 and 80 vertices) have width trivially below 600000. This proves the theorem for every h, with the original order upper and lower bounds.

A path decomposition of width <=cutwidth follows directly: before introducing a vertex, keep the already introduced vertices having an unprocessed neighbor, and add the new vertex. There are at most as many such frontier vertices as crossing edges. Vertex occurrences form intervals and every edge is covered.

## 4. Algorithmic and fixed-order consequences

For a supplied order of cutwidth c, the nowhere-zero count is computable by an exact transfer dynamic program with at most (h(h-1))^c states. Each crossing edge stores its nonzero label a and the already processed endpoint's sum b of other edge labels. When introducing a vertex, choose the nonzero labels of its outgoing edges (at most h^3 choices in a cubic graph), take its full incident sum using known incoming labels, and check b!=new cavity sum on every incoming edge. Put the new half-edge states on outgoing edges, aggregating integer multiplicities. This counts every labeling once, and uses O(N h^(2c+3)) arithmetic operations, with counts of O(N log h) bits. For the witness family c is an explicit absolute constant. No claim is made that this enormous exponent is practically efficient.

The fixed-order count-profile threshold remains Theta(log P_max(h)) inside this narrower bounded-width class, where P_max(h)=max_{p^a||h,a>=2} p^floor(a/2). Indeed every pair of distinct abelian types has a first differing primary torsion threshold at most this maximum (primary partitions determined by counts through floor(a/2)); for a maximizing prime take partitions (k,k) versus (k+1,k-1) when a=2k, and (k,k+1) versus (k-1,k+2) when a=2k+1, omitting zero parts. They first differ at p^k and all other primary factors can be identical. This is a count-profile statement, not a single predetermined universal graph.

## 5. Checks and limitations

[Exact Python diagnostic](../sims/bounded_width_agent99.py) checks 43691 balanced words through length 16, 29241 mixed-side assignments through length 8, eight mirror-tree cap layouts and fifteen explicit rail layouts through 20808 vertices, as well as exact rational margin calculations for 34<=h<=10000. It enumerates the blocks, checks that they do not interlace and that at most two span each prefix, and directly counts layout crossing edges. These finite checks are not a premise of the general proof.

[Lean certificate](../sims/PlanarWidth99.lean) checks eleven declarations by the ordinary kernel, including the five-state buffer scan residue invariant for arbitrary words, the shifted uniform margin, inverse and perturbation constants, and the final width bound. Five declarations are axiom-free; the others use only standard Lean axioms. The graph layout and analytic mixing proofs remain mathematical arguments, not fully Lean formalized.

Constants are very loose. The asymptotic spectral filter threshold h0 is still unspecified numerically, so the *order* constant is not optimized or numerically supplied; the cutwidth bound and the fixed-cap choice are explicit. The new exact interpolation applies h>=34; small-order detection uses the already-certified finite witnesses. Independent review and scoped external priority requested. No new original problem or Barnette-conjecture claim.
