# Three-edge-class polar kernels and rank-adaptive exact palette counts

Agent 85, 2026-12-08. Companion to [quadratic cycle-space counts](quadratic-cycle-rank-agent85.md), [signed cut characters](signed-cut-characters-agent85.md), [orientation-averaged support](averaged-support-two-defects-agent85.md), and [cycle-switch affine cubes](cycle-switch-affine-cubes-agent85.md). New analytic results; independent review and external priority pending. The unrestricted common pair conjecture remains open; no original-count increment.

## 1. Exact graph-theoretic kernel

Let G=(V,E) be a connected finite loopless undirected graph (parallel edges allowed in this theorem). Work over F2. Let Z=ker D be its cycle space, with D the vertex-edge incidence matrix. For S⊆V define the alternating form on Z

    B_S(z,w) = sum_{e in delta(S)} z_e w_e.

Write u~v if u=v or no cut of size at most two separates u,v. This is an equivalence relation, since if a small cut separates u and w, it separates at least one of (u,v),(v,w). Its classes K_1,...,K_c are the usual vertex 3-edge-connectivity classes (defined using paths in the whole graph, NOT induced 3-edge-connected subgraphs).

**Theorem 1.** B_S is identically zero if and only if S is a union of whole classes K_j. In particular the linear map S↦B_S has rank |V|-c. Equivalently, the vectors D(z⊙w), z,w∈Z, span exactly the vertex vectors of even sum separately in every 3-edge class. Here ⊙ is coordinatewise product.

Proof of necessity: if S splits a class, choose u∈S and v∉S in it. By the edge version of Menger's theorem there are three pairwise edge-disjoint u-v paths P1,P2,P3. Take z=P1⊕P2 and w=P1⊕P3. They are even subgraphs and z⊙w=P1. Thus B_S(z,w)=1, since a path with opposite-side endpoints crosses the cut an odd number of times.

Proof of sufficiency: contract all classes, remove loops, retain all individual crossing edges to get a loopless multigraph Q. A cut of size at most two never splits a class. Consequently any pair of distinct quotient vertices is separated in Q by a cut of size at most two. Distinct simple cycles of Q cannot share an edge: otherwise the second cycle has an excursion outside the first with distinct endpoints on it, giving three edge-disjoint paths between these endpoints (the excursion and the two arcs of the first cycle). This applies also to a two-edge cycle of parallel edges. Thus Q is a cactus in the edge-disjoint-cycle sense, with arbitrary bridges and articulation vertices. Every even subgraph of Q is a union of some of these edge-disjoint simple cycles, by decomposing it into cycles. Each z∈Z projects to an even subgraph of Q by summing incidence equations over each class. Hence the intersection of two such projections is also a union of whole cycles. When S is a union of classes, delta(S) is a quotient cut; each whole cycle crosses it an even number of times. This proves B_S=0.

The rank follows by rank-nullity; the equivalent span statement follows by orthogonality, since B_S(z,w)=S·D(z⊙w). In particular there is no need to test exponentially many quadratic combinations to identify the entire affine-output kernel. The classes can be computed in polynomial time even by refining the vertex partition using components after deleting each set of at most two edges, or by pairwise minimum cuts.

## 2. Application to the literal {1,3} modulo-eight defect equations

For a simple graph G, let x be the red-edge bit vector, d_v the ambient degree, r_v(x) its red degree, and

    h_v(x) = floor((d_v+2 r_v(x))/4) mod 2.

This is the high bit of the vertex weight for edge labels 1+2x_e modulo eight. Its degree-two polynomial over F2 has constant floor(d_v/4) mod 2, linear term (floor(d_v/2) mod 2) sum_{e at v} x_e, and quadratic term sum_{e<f at v} x_e x_f. Indeed floor(r/2) ≡ binom(r,2) mod 2 and the odd-red-degree carry is determined by d_v modulo four. Its polar form on directions z,w in the full edge space is

    sum_{e at v} z_e w_e + (Dz)_v (Dw)_v.

On a fixed even-total red-parity sector x0+Z the second term is zero. Summing over S leaves precisely B_S above.

Let F be a spanning forest of the actual middle-bit defect graph, as in the previous reports; write f=|E(F)|, retain all vertices (including isolated ones), and set q_e=h_u+h_v for e=uv∈F. The desired target is all ones. More generally the results below hold for any target vector of f bits. If H, the same-ambient-degree-parity graph, is bipartite, checking all its defective edges in this spanning forest is sufficient, since the high bits then give the correct bipartition throughout each defective component.

Let N be the binary matrix indexed by components D of F and classes K_j of G, with N_{D,j}=|D∩K_j| mod 2. The incidence map of a forest is injective on its edge coefficients and its image is the vertex subsets even on each forest component. A polar-zero combination of q_e corresponds by Theorem 1 exactly to a union of classes which is even on each such component, i.e. a vector in ker N.

**Theorem 2.** The dimension ρ of the span of the defect polar forms is exactly

    ρ = f - c + rank_F2 N.

This holds for every fixed parity sector, regardless of the choice of its base point. In particular for a defective star at v with k pins, let C0 be the collection of classes entirely contained in P={v}∪pins, and let ε be 1 if any member of C0 has odd size and 0 otherwise. Then

    ρ = k - |C0| + ε.

Indeed isolated vertices of the forest forbid selecting every class meeting V\P, and the sole nontrivial forest component enforces a single total parity condition on the remaining classes (the same formula also gives zero for an edgeless star).

For the explicit noncactus family from the cycle-switch report, with k pins and even t≥4 special pins, the special pins and v,r,s lie in the same class because they induce a K_{3,t} subgraph, which is 3-edge-connected. All k-t degree-two ordinary pins are singleton classes. Hence the exact fixed-sector nonlinear rank at that star is t+1, independent of the unbounded k for fixed t. This gives a separate exact computational improvement from the earlier affine-cube witness: the rank parameter, not the number of defect constraints, controls counting.

## 3. Exact class-sum affine map, including split induced classes

The proof of Theorem 1 says that every class-sum high-bit function g_j=Σ_{v∈K_j}h_v is affine on x0+Z. The following explicit description of its derivative gives the full image and supplies a purely linear feasibility test for all the polar-zero defect equations.

List the edge-disjoint simple cycles γ_1,...,γ_b in Q, identified with their original interclass edges. Let R range over connected components of the induced subgraphs G[K_j]. For each γ define A_{R,γ} as the parity of the number of original endpoints of its edges in R. (A class can induce a disconnected graph, so replacing R by an entire class here is invalid.) Write T=ker A, a subspace of F2^b.

Every cycle vector z projects to the union of quotient cycles with indicators t∈T. Conversely every t∈T lifts to a cycle vector: at each vertex the selected interclass incidences prescribe a residual parity for internal edges, and each R has even total by At=0. Solve each residual parity system on a spanning tree of R. Quotient bridges are never selected. Thus T is exactly the projected cycle space, not necessarily all of F2^b.

For z∈Z the local high-bit change at v is

    h_v(x0+z)+h_v(x0) = deg_z(v)/2 + sum_{e at v} x0_e z_e   (mod 2).

To see this, if a of the 2s toggled incident edges are red in x0, toggling changes the red degree by 2s-2a; hence the high bit changes by s-a mod 2. Sum the displayed identity over K_j. Each internal toggled edge contributes one to the half-degree term and zero to the second term. Each selected quotient cycle through K_j contributes one from the half-degree term plus the two old red bits at its incident edges. Thus

    g_j(x0+z)+g_j(x0)
      = |z ∩ E(G[K_j])| + Σ_{γ through K_j} t_γ (1+x0_e+x0_f),

where e,f are the two quotient-cycle edges incident with K_j.

If every R in K_j is bipartite, choose any bipartition coloring χ_R. The internal-edge count parity of z in R equals the sum of residual internal parities on one color class, hence equals the sum of χ_R(v) over selected interclass endpoints there. Therefore define a column M_γ∈F2^c, with coordinate j equal to zero if γ avoids K_j, and otherwise

    1+x0_e+x0_f+χ(u_e)+χ(u_f),

where u_e,u_f are its original endpoints in K_j, and χ uses their respective R colorings. For a class with any nonbipartite R put its coordinate of M_γ equal to zero instead. Such a class contributes an independent unit vector e_j to the class-sum image: an internal odd cycle toggles g_j and no other g_i. Existence of an odd cycle is precisely nonbipartiteness.

**Theorem 3.** The image of the class-sum vector on x0+Z is exactly the affine space

    g(x0) + M T + span{e_j : some component of G[K_j] is nonbipartite}.

Every point in this image has exactly 2^(dim Z - rank(image direction)) preimages. Given an image point, linear algebra supplies t∈T and the unit corrections, parity completion inside every R supplies the literal z, and odd-cycle toggles implement any necessary corrections. The count is uniform because g is affine. The formula is independent of bipartition choices, since t satisfies the parity equations for each R. In particular any collection of affine defect combinations can be checked using these class-sum variables and lifted constructively. It does not assert that the remaining nonlinear defects are automatically satisfied.

**Necessary split-class example.** Take r≥3 internally disjoint length-two paths between two endpoints (K_{2,r}). The endpoints form one 3-edge class but their induced subgraph has no edge. Each internal vertex is a singleton, and the quotient has r two-edge cycles. The true T consists of even-cardinality subsets of the r cycles. At x0=0 the endpoint class-sum is identically zero and the internal singleton high-bit changes are exactly t. Treating every quotient cycle as independently liftable gives the wrong image and count for every r≥3.

## 4. Orientation-enlarged parity space, exact rank without big polar matrices

As in the signed-cut reports, we may allow flipping the proper-middle coloring on selected even H-components J. Choose a parity lift ℓ_J with support entirely in H[J] and boundary 1_J: a spanning tree gives this since |J| is even. The lifts for distinct J are edge-disjoint. The enlarged direction space is X=Z+span{ℓ_J}; this sum is direct because the boundary vectors of distinct J are disjoint nonzero indicators.

For any combination of defect-forest edges, its odd endpoint set S meets each H-component evenly. Hence on X the extra term Σ_{v∈S}(Dz)_v(Dw)_v is always zero (the boundary vectors are constant on the chosen disjoint components). Thus its polar form remains the cut inner product.

A polar-zero combination on X must already be a union of 3-edge classes by Theorem 1. For such S the cycle-cycle part is zero. The orientation-orientation cross part is zero because the chosen ℓ_J have disjoint support; the diagonal is zero by alternation. Only mixed cycle-orientation terms remain.

Let {t_a} be any basis of T from Section 3, and define rows O_{a,J} on the classes by

    O_{a,J,j} = Σ_{e∈γ(t_a)∩delta(K_j)} (ℓ_J)_e,

where γ(t_a) is the union of the indicated quotient cycles as original edge identities. For a class union with indicator y, this row dotted with y is precisely the cross polar B_S(z,ℓ_J) for any z projecting to t_a, since internal edges do not cross S. All t_a lift, so these rows test exactly all mixed terms.

**Theorem 4.** On X the polar-zero combinations correspond exactly to y in ker [N;O]. The oriented nonlinear rank is

    ρ_X = f - c + rank_F2 [N;O].

In particular the extra rank due to allowing orientations is explicitly measured on the small class-incidence system, without constructing the full collection of polar matrices on X. Empty O recovers Theorem 2. This theorem concerns ranks of the span of all defect polars; it is different from the individual cut-rank formula in the earlier signed-cut report. The choice of lift and cycle basis does not affect the rank, by the proof.

## 5. Rank-adaptive exact decision, count and witness

The graph theorem integrates with the following elementary exact algorithm for a system of quadratic Boolean equations on an affine F2-space. The algorithm takes the literal system, not a sufficient rank-sum test. Let ρ be the span rank of its polar forms. Then exact count and decision take 2^ρ poly(input size) bit operations. The exponent can decrease further after restricting to affine equations; the algorithm does not have to enumerate 2^f Fourier terms where f is the original equation count.

Absorb the target into each constant term, so all equations have right-hand side zero. Gaussian-eliminate the polar forms, making the same row operations on full equations. Keep a basis of independent nonzero polars. Each eliminated dependent combination is affine because its quadratic part vanishes. Solve all these affine equations; an inconsistency gives count zero immediately. Restrict the remaining quadratic polynomials to the resulting affine subspace (parametrize it with a base point and independent direction basis). Recompute their polar span and repeat. Every removal is an invertible row operation followed by an exact affine parameterization; every restriction preserves solution count, as the parameterization is bijective. Each iteration with a nontrivial affine constraint decreases dimension or removes an equation. When there are no affine constraints left, the remaining r≤ρ nonzero polars are independent.

Apply character orthogonality to these r equations:

    count = 2^(-r) Σ_{a∈F2^r} Σ_{z} (-1)^(Σ_i a_i q_i(z)).

For a quadratic polynomial with a nonzero polar pair x,y, write it as xy+xL(z)+yM(z)+g(z). Summing those two coordinates gives exactly 2(-1)^(g(z)+L(z)M(z)), by checking the four assignments. The remaining exponent is still quadratic. Repeat until affine; its signed sum is zero for a nonzero linear term and otherwise the appropriate signed power of two. This yields each term in polynomial time, with integers of bit length polynomial in the number of variables and equations. The algorithm is exact also when r=0, including an empty consistent system. To construct a witness, condition independent coordinates one at a time on a value retaining positive count; restriction cannot increase the initial span rank. This needs only polynomially many calls. In the graph application these coordinates describe actual red-edge assignments, so witness recovery gives a literal labeling. The same algorithm works in the orientation-enlarged space with rank ρ_X.

For the bad-star family from Section 2, fixed t yields exact polynomial-time sector counts regardless of k; this is a genuine parameter improvement over the prior exponential-in-k Fourier algorithm. On arbitrary parity-bad graphs one can also find an odd flip of minimum possible nonlinear rank by increasing an integer r and enumerating bases of at most r edge-polar vectors from H. Represent an edge uv by e_u+e_v modulo the class-indicator span. For each tested span L remove all H edges whose vectors lie in L, and look for an odd-order remaining component. This is an exact test for existence of an odd flip cut with rank at most r: any such cut has a basis from its own edges and is a union of components after the removal; one component is odd. Conversely an odd component has every crossing edge vector in L. This is polynomial for constant r (an XP search, not an FPT claim in r). Trying the resulting individual components as parity flips gives additional repair candidates; it does not prove that every possible solution sector of rank r is one of those individual components.

## 6. A second structural identity: common radical of all vertex polars

Let R_all be the joint radical of the individual h_v polar forms on Z, without imposing a particular defect forest. Then R_all is exactly the span of the complete edge sets of the Eulerian vertex-biconnected blocks of G (bridges treated as single-edge blocks; they are not Eulerian). In particular its dimension is the number of Eulerian blocks.

Indeed, the projection of Z onto the edges incident with v consists exactly of even-parity selections separately in each component of G-v. Necessity follows by summing boundary equations in a component; sufficiency by connecting the selected endpoints using parity completion within the component. Therefore z belongs to the radical of h_v iff its incident bits are constant on the group leading to each component of G-v (the orthogonal complement of the even subspace). All edges of a nonbridge biconnected block incident to v lead into the same such component, because deleting v leaves the block connected. Along the block this forces a constant bit on all its edges. Every cycle lies within a block, so the restriction of an even subgraph to any block is even; thus a selected whole block must be Eulerian, and a bridge cannot be selected. Conversely such selected Eulerian blocks are even subgraphs and are orthogonal at each vertex to every cycle-space restriction within its block. This proves the claim.

On any fixed parity sector, restriction of x to a block has fixed per-vertex red parity, since differences restrict to cycles. Consequently toggling an Eulerian block B changes h_v by deg_B(v)/2 + p_B(v) mod 2 at its vertices (zero elsewhere). These are explicit globally affine directions for every defect system. More generally, if R is the common radical of a particular vector-valued quadratic map q on Z, then q(x+z)+q(x) for z∈R is a linear function L(z) independent of x. Choose any complementary subspace W. Quotient the target by im L; for every w∈W with the correct quotient target there are exactly 2^(dim R-rank L) choices of z∈R giving the literal target, and otherwise none. This is another exact count reduction which may be composed with Section 5. The Eulerian blocks give a directly computable subspace of R, not necessarily the whole radical of an arbitrary defect forest.

## 7. Reproduction and scope

[Graph checker](../sims/polar_class85.py) (Python standard library, deterministic seed 851208) tests the exact zero-polar theorem for every vertex subset in all connected simple graphs through five vertices and 600 random connected graphs of orders 6..9, plus the explicit split-class theta. It independently computes cycle-space polars, all small cuts, cactus quotient projections, the class-sum derivative image, oriented defect combinations, and Eulerian-block common radical. Local PASS: 1,372 graphs, 167,972 vertex-subset kernels, 21,651 oriented forest-subsets, 24 split-induced-class graphs, 386 Eulerian blocks and 34 total orientation rank gains. The census is a diagnostic, not the proof of the unbounded graph theorem. [Rank-adaptive checker](../sims/affine_polar85.py) tests exact Gauss elimination and compressed counts against brute force: 900 Gauss sums, 900 systems, 142 iterative rank drops; 44-variable/44-equation example reduces 22 nonlinear polar ranks to zero and gives its unique solution, without enumerating 2^44 subsets.

[Lean 4.36.0-rc2 core](../sims/PalettePolarClasses85.lean) kernel PASS for six declarations: arbitrary even-toggle high-bit identity, arbitrary-list polar identity and its even-parity specialization, cut-product cancellation, exact Gauss pair elimination, and constraint row operation. Five axiom-free; the even-toggle arithmetic uses propext and Quot.sound. The 3-edge-class/cactus graph argument, exact rank formulas, lift construction, block-radical theorem and general complexity analysis above are analytic, not fully Lean formalized.

Credits: earlier A85 quadratic/character and cycle-switch framework, A36 class-cycle-tree methods (class geometry is shared, but the exact polar kernel and rank formulas here concern a different invariant). Standard Menger, block decomposition and binary linear algebra. External novelty not yet established. These results identify exact independent obstructions and reduce target counting substantially; they do not prove the remaining nonlinear defect constraints always soluble, and do not resolve the unrestricted common-pair conjecture or add to the verified original count.
