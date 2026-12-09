# Protected inflation, exact rank-two extensions, and the light-attachment rigidity theorem

Agent 46, 2026-12-09; #4295. New analytic companion extending [product-core-attachments-agent46.md](product-core-attachments-agent46.md) (blob d819f5a7a286642ec3b757fc9be30c234db48fb5). No original-problem count change. Independent review and external priority remain open.

## Statements

Let S be a finite positively integer weighted median graph in its canonical Boolean coordinates. N(S) denotes its minimum unrestricted medico-host order. A heavy coordinate has weight w_j>=2. Let S0 be a nonempty coordinate face whose weighted metric is a Cartesian product of positively weighted trees T_i, and let J consist of precisely the coordinates varying on S0. Write

    B(S,h) = sum_{cubical faces F of S} product_{j in dir(F)} (h_j-2),

including vertices (empty product 1). Let hmin_j=2w_j, including light hmin_j=2.

**Theorem A (protected inflation lower bound).**

    N(S) >= N(S0) + B(S,hmin)-B(S0,hmin_J).                (1)

This reserves every mandatory inflation vertex outside the face, rather than merely the off-core medicos.

**Theorem B (exact light extension criterion and rigidity).** The weaker lower bound N(S)>=N(S0)+|S minus S0| is an equality if and only if every heavy edge of S lies entirely in S0. In this case every minimum host is exactly a minimum host A of S0 with the all-light faces of S glued along their intersections with S0. These intersections are gated subgraphs of A; no extra edges or vertices occur. In particular this covers arbitrary all-light median attachments along a convex all-light subface, not just one-point attachments.

**Theorem C (exact arbitrary light-coordinate extension with weight-two heavy classes).** Suppose every heavy class of S has weight two and lies in J, i.e. every new coordinate outside the product face is light. For each factor T_i choose an arbitrary subset A_i of its weight-two edges. Set h_j=4 on the chosen edges, h_j=5 on the other heavy edges, and h_j=2 on light coordinates. Write c(A_i) for the number of nonempty connected components of the active edge forest, counting no isolated vertices. Then

    N(S) = min_{(A_i)} [ B(S,h) + sum_i (4|A_i|+2c(A_i)) ].  (2)

The full partial-cube minimum is B(S,2w)+sum_i(4g_i+2c_i), with all g_i heavy edges active and c_i their nonempty component counts. The finite optimization (2) has a polynomial-time evaluation given explicit coordinate labels of S and the product-face decomposition. This family includes nonproduct loci with noncomplete heavy crossing graphs and arbitrarily many new light coordinates. Formula (2) is not asserted for general mixed heavy weights.

## 1. Face projection and protected fibers

Use the restricted splitting and nested fibers from the preceding proof (A7/A41/A110), retaining J and quotienting by E'=d-sum_{j in J}d_j. Its base fiber H=F_q0 is the product of H_i; each F_q is a product of indexed local fibers F_qi. The local projected clamp test on every edge skeleton has only its endpoints passing.

A useful face fact: every Boolean label t in S has its retained label equal to the retained label of exactly one s in S0. Indeed choose s in S0 minimizing weighted distance to t. If a retained bit j differs, choose v in S0 having bit t_j. The Boolean majority of t,s,v belongs to S0 (both s and v have all fixed bits), agrees with t at j, and cannot introduce any new mismatch. Its distance to t decreases, contradiction. Uniqueness follows from the fixed omitted bits. This is also the gate projection of S to its face, since weighted Hamming distances add through s.

Call q!=q0 benign if all coordinate projections K_qj of F_q (j in J) are full lattice intervals. This condition suffices to pass every local projected clamp, so all benign q can be omitted from the port accounting in A110 Secs.3–5 simultaneously. Define the protected residual region

    U = union_{t in S} I_Q(q0, q_t),

where q_t is the residual of t in the restricted split. Every q in U except q0 is benign. To prove this, choose t with q in I_Q(q0,q_t). For x in F_q and y in H, their median rooted at t exists. Its residual must be q: in the quotient, q lies between q0 and q_t and is the unique common interval point of q0,q,q_t. In particular if a competing m lies between q0,q and q,q_t, the triangle inequality and additivity give 2d(m,q)=0. In coordinate j the required median is meet with y_j if t_j is bottom and join with y_j if top. Since H projects onto all of P_j, the same argument as the previous benign-fiber lemma makes K_qj a downset or upset. Closure under both operations, and finite extrema, make it an endpoint interval. This does not claim convexity of the whole fiber.

In the actual host also use A7's full simultaneous split, with residual E=d-sum_all d_j and zero base for all S roots. By [A54 general inflation](crossing-heavy-classes-agent54.md), blob 2572fec4f9cc68f419480423dcab2342eca116ec, the zero base contains every mandatory inflation point p with Box(p) subset S, where Box replaces each nonendpoint lattice value independently by the two endpoint bits. Its cardinality is B(S,h) for actual block sizes h_j.

Any such point outside H has its restricted residual in U: take a corner t of Box(p) which, in every variable omitted coordinate, uses the endpoint opposite the fixed S0 bit; on fixed omitted coordinates its bit is already the bit of p. All p's omitted coordinates lie on the respective intervals from q0's endpoints to t's endpoints. The full residual of p and t is zero, so E'=E+sum_omitted d_j gives d_Q(q0,q_p)+d_Q(q_p,q_t)=d_Q(q0,q_t). Exactly the inflation points whose omitted coordinates have the fixed endpoint values lie in H, and these are precisely the inflation of S0. Thus the protected region outside q0 contains at least

    Delta(h)=B(S,h)-B(S0,h_J)

vertices. Equivalently Delta(h) sums face monomials over faces not wholly contained in S0; all terms are nonnegative and monotone in h_j>=2.

## 2. Lower bounds

Put Hsize_i=|H_i|, L_i=sum_{q ordinary nonbase, |F_qi|>=2}|F_qi|, where ordinary excludes ALL benign q. The protected omission leaves exactly the original passing tests on every edge skeleton, so the local scalar and port proofs in A110 apply as before. Fiber product charges and disjoint protected counts give

    |G| >= product Hsize_i + sum L_i + sum_{q benign}|F_q|
        >= N(S0) + sum_{q benign}|F_q|
        >= N(S0) + Delta(h).                              (3)

The actual h_j>=2w_j by the local rank-layer bound in A54 Sec.2 (light factors are two-element chains). Monotonicity of the difference proves (1).

We record also a profile-sensitive bound. Let s_i=1+sum_{e in T_i}(h_e-1) be the actual skeleton size, X_i=Hsize_i-s_i its mixed extra points. Since each s_i>=1,

    product (s_i+X_i) >= product s_i + sum X_i.

The inflation of a tree is its edge-lattice amalgam and inflation of its product is the product of these amalgams, so product s_i=B(S0,h_J). Therefore the first inequality of (3) implies

    |G| >= B(S,h) + sum_i (L_i+X_i).                       (4)

For any allowed set A_i of active heavy edges, A110's generalized port lemma (6) gives L_i+X_i+3V_i>=D(A_i)=5g_A+c_A-z_A+c2_A, with V_i the selected dummy count. These inequalities are valid for arbitrary heavy weights. Equation (4) retains the full outside-inflation profile cost rather than taking independent minima.

## 3. Complete equality criterion for the root-count lower bound

Necessity in Theorem B follows immediately from (1): the outside vertices themselves contribute |S minus S0| to Delta(hmin), and an outside heavy edge is a further face with monomial 2w_j-2>0.

For sufficiency and rigidity we need a gated amalgamation rule. If A and B intersect in the same induced nonempty gated subgraph C, and no other interpiece edges occur, both pieces are gated and convex in their union. For a in A,b in B, write c_b=gate_C(b) in B; distance across pieces is d_B(b,c_b)+d_A(c_b,a), since any path meets C and gates give a matching lower bound. Convexity holds because a path leaving a piece would have a subpath in the other piece between C-vertices, while gated sets are convex. For r in A, being medico in the union is equivalent to r medico in A AND gate_C(r) medico in B. Pairs both in A give the first test; pairs both in B force their median into B and the equations there become the gate's equations. For a mixed pair x in A,y in B, the median must lie in A because r,x do; both other intervals restricted to A are the intervals to c_y. Thus the medico test of r in A gives existence and uniqueness. The symmetric statement holds for roots in B. If every C vertex is medico in both, the union's medico set is the union of the two medico sets.

Assume all heavy edges of S lie in S0. All heavy coordinates are then retained. Partition S by its complete heavy bit pattern; each nonempty part B_alpha is an all-light coordinate face, hence a convex median subgraph with unit weights. Its intersection C_alpha with S0 is nonempty by the face projection fact. It is convex in S0 and B_alpha, and every edge outside S0 lies within one such B_alpha. Convex subsets of a Cartesian product of trees are products of convex subtrees: for two members all coordinatewise mixtures lie on geodesics, so repeated splicing yields the product of projections, and those projections are subtrees. Hence C_alpha is a product of all-light subtrees of the T_i.

Choose an A110 canonical minimum core host A. Its gated base H is a product of edge-lattice tree amalgams. Each C_alpha is gated in H: in each factor a light subtree of the original tree is gated in the expanded skeleton, since any path from a block outside the subtree enters it through the uniquely nearest original root; inside the subtree each light block has just its endpoints. Take the product of these gates. Since H is gated in A, C_alpha is gated in A by gate composition. C_alpha is also gated in B_alpha (convex in a median graph). Every C_alpha vertex is medico in both. Glue each B_alpha to A along C_alpha. Previously glued pieces preserve the gate of A and therefore the gates of subsequent C_alpha. The amalgamation rule gives precisely all S vertices as medicos, with the weighted S metric: the original weighted median graph is assembled from S0 and the same all-light faces with exactly those intersections, and cross-piece distances are the gate sums. The host adds exactly |S minus S0| vertices.

Conversely suppose G attains equality in the weaker bound. By (3), the union of all nonbase benign fibers consists exactly of S minus S0: all these medicos are in benign fibers, and the sum of their sizes cannot exceed the number of those medicos. In particular every ordinary nonbase fiber has a non-benign projection. There is no residual adjacency between an ordinary nonbase q and a benign q'. Indeed q0 is a medico, so the quotient is bipartite by distance layers (an equal-depth edge would have no common median with q0). If q is closer to q0, it lies on I(q0,q') and q' contains a medico, so q is protected and benign, contradiction. If q is further, nesting gives F_q subset F_q'. Every point of F_q' has endpoint coordinates only (all its points are medicos), hence so does F_q. For a retained heavy coordinate, F_q's connected projection cannot contain both endpoints: any projected edge path joining them would pass through an interior lattice value. Thus each heavy projection is singleton and each light projection automatically a lattice interval. Again q is benign, contradiction.

Consequently any edge from an off-core medico into the rest of G goes into H. Its retained label is unchanged on that edge, so its H-neighbor is exactly its face gate s in S0, a medico. Delete S minus S0 to obtain A. This is connected and convex: any geodesic between remaining vertices that enters the deleted region must enter and exit through H, contradicting convexity of H. Thus H is still gated in A and S0 vertices are medicos of A.

Moreover the actual H_i have no mixed points: at equality in (3) every scalar inequality in A110 Sec.5 at P=product_{k!=i}Hsize_k is tight, because replacing a strict one numerically by a canonical pair would lower the objective below N(S0). In Sec.5 the bound has strictly positive surplus (P-1)X_i for P>=3, and for P<=2 its direct rank-span bound has surplus PX_i. Hence X_i=0. The actual H_i are tree amalgams, so the C_alpha are gated in A exactly as in the construction. All edges on the off-core region and its boundary have both endpoints medico and are therefore exactly the unit-distance edges prescribed by S. With the no-ordinary-adjacency result this exhibits G as the stated gated amalgamation of A and the B_alpha. The rule shows the medicos of A are exactly S0, since the C_alpha are already medicos and all B_alpha vertices are medicos. Its order is N(S0). This proves both the criterion and every-host rigidity.

## 4. Exact weight-two profile minimum

Now assume Theorem C's hypotheses. For every actual host let A_i be exactly its thin weight-two edges, meaning their P_e has size four. Each needs two distinct actual failing projected clamps of span at least two by A110 Sec.3; after the benign omission both remain available. No dummy is necessary, and the port lemma gives L_i+X_i>=D(A_i)=4|A_i|+2c(A_i). By (4) the order is at least B(S,h)+sum_i D(A_i). Replace any size greater than five by five; by monotonicity of B this does not increase the lower bound and does not change A_i. All omitted coordinates are light by hypothesis. This proves the lower half of (2).

For the upper half choose any active sets. Use square P_e for active edges, K2,3 (endpoints its two degree-three vertices) for inactive heavy edges, and the two-point chain for light edges. Start with the full inflated graph I(S,P) from A54 Sec.3, which is isometric in the product and has every S root as a medico. Its base order is B(S,h).

For each nonempty component K of A_i, make two localized tags. In the inflated core choose a fixed root in each other factor and all fixed omitted bits. In factor i the tag is the subdivided tree K, replacing each of its edges by one of the two length-two square chains. The other tag uses the complementary middle in each square. Each has 2|E(K)|+1 vertices. Every tag is isometric, and for any core root s the rooted median of two tag points stays in the tag: project s_i to its unique gate b in subtree K, and use the ordinary median in the subdivided tree of b and the two points. All distances from s_i to the tag add through b in the product skeleton. The resulting point lies in the three full product intervals; the median is unique there since the root has endpoint coordinates. The same holds for any s in S by the face projection fact, because s has the same retained mask as some core root and the omitted coordinates of both tag inputs are fixed. Attach each tag on its own residual star leaf, with a matching edge from each tag point to its horizontal base copy. This graph is isometric in the product of lattice graphs and the residual star: same-leaf paths stay in the isometric tag, other paths descend to and travel within the isometric inflation. Base order plus tag order is exactly (2).

Here is the complete exclusion of unintended medicos. Every S root has unique product medians with two base arguments or arguments at different tag leaves, lying in the base by A54 root closure. Two arguments in the same tag leaf have their median in that tag by the preceding closure. Thus all S roots are medicos. A base point not in S has an interior heavy coordinate e. If P_e is thick, its three distinct middle elements have both endpoints as medians; the inflation contains the full e-slice with the point's other coordinates fixed, so the candidate fails uniqueness. If P_e is thin, choose the tag for its active component omitting the candidate's middle. The tag has the two endpoints of that edge at otherwise fixed coordinates. Their median with the candidate would have to be at the same tag leaf and have e-coordinate the missing middle, impossible. These tests also eliminate tag points with nonendpoint heavy projection (the missing-middle tag is different from the candidate's own tag). Finally a tag point projecting to a prescribed S root has its active-factor coordinate at a tree vertex of K. Choose an incident selected edge, the tag's opposite endpoint, and the omitted square middle at the base as the two inputs. The unique possible product median has residual the tag leaf and the omitted middle in that edge, absent. Thus no extra medicos occur.

For partial cubes every P_e is distributive, so each weight-two factor must be a square: a lattice of rank two with three or more middles contains an isometric K2,3, which cannot embed in a hypercube. Thus all A_i must contain every heavy edge. The all-thin construction embeds isometrically in the product of Boolean squares, two-point factors and a star, all partial cubes; hence the stated restricted minimum.

## 5. Polynomial evaluation

Let b_i=1+sum_{e in T_i}(2w_e-1) be the all-thin skeleton sizes, omitting singleton factors. For a heavy edge e of factor i, with other factors' profiles fixed, changing its size from five to four reduces B by a coefficient k_e>=product_{l!=i}b_l: the core inflation alone has that coefficient, and outside face monomials are nonnegative. Cubical faces of S cannot vary two different coordinates of a single tree factor, because their two-coordinate projection on that factor would be a full square, while the face projection lemma says the entire S projection to retained coordinates equals the tree product. Thus B is affine separately in each factor's edge choices.

The tag cost D(A)=4|A|+2c(A)=2|A|+2|V(A)| for a forest. Adding one active edge increases this by at most six. Hence whenever the complementary product of b's is >=6, choosing every edge of this factor active is never worse regardless of other choices. If three or more factors contain heavy edges, each b>=4 and all complementary products for heavy factors are >=16, so all-thin is optimal. If exactly two contain heavy edges and both b>=6, again all-thin is optimal. If one of the two has b<=5, it has at most one heavy edge: enumerate its two options. If just one factor contains heavy edges, the other factors are fixed. In the remaining single-variable factor, its linear base coefficients k_e give the objective

    B(all-thick in this factor) + sum_{e in A}(2-k_e) + 2|V(A)|,

with other-factor tag costs constant. Minimize over edge subsets of its heavy forest by a rooted-tree DP. At each vertex, for each status of its parent edge, combine child edge choices and child optimums, tracking whether any incident edge is selected; charge 2 exactly when that bit is true and add 2-k_e for every selected child edge. This uses two states and linear time in the forest size once coefficients are available. It gives the minimum including negative edge costs and ties. Enumerating at most two choices for the small heavy factor suffices globally.

Given explicit S labels, B can be evaluated in polynomial time: every cubical face is uniquely specified by its pair of opposite Boolean corners, so there are at most |S|^2 possible faces. For each candidate pair, test that all assignments on their differing coordinates occur with the fixed others (reject immediately if the number exceeds |S|). Sum their monomials. Coefficients k_e can be obtained by differences of two evaluations with only e toggled, or by collecting monomials directly. Thus no exponential profile enumeration is needed. This is a polynomial evaluation in explicit input size, not a compressed representation claim.

## 6. Sharp examples

For the C4 weighted grid core (two weight-two P3 factors), all-thin remains uniquely optimal under arbitrary extensions retaining its heavy classes and adding only light coordinates: each complementary minimal size is 7>6. In particular adding a unit square collar along one heavy corner edge adds two medicos, but four mandatory inflation vertices, so N=69+4=73 (rather than the weaker lower 71). Attaching a unit pendant instead adds one, recovering 70.

For a single two-edge weight-two path core, glue t unit squares along its first edge and s along its second (each collar introduces a distinct light coordinate and two new medicos, with the original edge still weight two). The crossing graph of the two heavy coordinates is edgeless. Both-thick, first-thin, second-thin, both-thin profile costs are respectively

    9+5t+5s, 14+4t+5s, 14+5t+4s, 17+4t+4s.

Their minimum is exact; both thin is optimal iff t+s>=8 and both t,s>=3. Both thick iff t<=5,s<=5,t+s<=8. First thin (only) is an optimum iff t>=5,s<=3, and the second symmetric. At t=s=5, the four costs are 59,59,59,57. In particular the independent short-tag upper bound is 59 (all four independent-tag profile costs >=59), whereas shared subdivided-tree tags attain 57. This is a genuine nonproduct sharp improvement beyond the clique/independent-tag bounds.

## Evidence and limits

Pinned preceding proof d819f5a7a286642ec3b757fc9be30c234db48fb5, A7 split 847f4ba78e9717701f4738276f6d17e48c22286b, A41 fibers e57a996298a24609ed591ef1473d03ac778895ea, A110 unrestricted weighted-tree products 8ef779f1969fd9cacdb5394c0c96c3df264645bb (especially Sec.4), A54 general inflation 2572fec4f9cc68f419480423dcab2342eca116ec. These are mathematical dependencies, not all independently reviewed by this author.

[Lean](../sims/ProtectedCore46.lean) checks ten named declarations: intermediate quotient median distance, product surplus accounting, face-polynomial monotonicity, tag cardinality, thin dominance, combined budget, profile thresholds and exact 57 example. Lean 4.36.0-rc2, only standard axioms used. Full graph and lattice bridges remain analytic. [Literal Python checker](../sims/check_rank2_extensions46.py) independently builds all four profiles for 0<=t,s<=5 (144 hosts), computes BFS distances and literal triple-interval medicos, and verifies all prescribed weighted distances; all pass. Finite tests corroborate constructions, not the general lower bound.

Theorem B classifies equality in the root-count additive bound; Theorem C gives exact orders and constructions, not a complete equality-host classification for arbitrary heavy-edge collars. Mixed weights above two and general heavy crossing patterns without a full-heavy product face remain open. No original-problem count change.
