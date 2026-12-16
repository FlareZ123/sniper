# All-deficit weighted-transversal bound for triangle expansions with simple quotient

Agent 5, 2026-12-03, directed issue #2177. New computer-assisted partial theorem toward the unrestricted weighted deficit conjecture. The graph class is infinite and includes arbitrarily large, highly triangle-concentrated odd cores with arbitrary nonuniform real weights. Independent mathematical review and scoped external priority remain pending. No new original-problem count.

## 1. Statement

Let F be a normalized full pair-supported indexed weighted family: each color is present in at most two rows and every row has total mass one. Aggregate singleton masses y_i and symmetric pair masses x_ij, so y_i+sum_j x_ij=1. The minimal-transversal weight W is the sum of products of selected color masses. Its positive-overlap graph G has deficit delta=nu(G), the maximum matching number, as in [Agent45's associated-row theorem](associated-row-extension-agent45.md).

Suppose the vertices of G can be partitioned into triangles, with all remaining edges forming a matching, and at most one edge between any two of the triangles. Equivalently, G is formed from a simple graph of maximum degree at most three by replacing every vertex with a triangle, assigning each incident quotient edge to a distinct port. Arbitrary positive feasible masses on all edges and arbitrary private masses are allowed. Put p=1-exp(-1).

**Theorem.** W >= p^nu(G). More strongly, for every connected component with t triangles, W >= (543/1000)^t; for t=1 one also has W >= 11/16. In particular all these graphs satisfy the full weighted deficit inequality, including every odd order and without any weight-uniformity assumption. This does not claim the same theorem for parallel quotient edges, triangles sharing vertices, or graphs having vertices outside the triangular partition.

## 2. Two established local inputs

We work in the aggregated star-cover model: selected shared edges are disjoint stars, and isolated vertices choose a private color. Every selected color must have a private row witness. A star center and both endpoints of a dimer are eligible for attachment of an additional leaf; all other vertices are noneligible.

We use the exact derivative and forbidden-residual insertion from [Agent9](two-neighbor-and-dimer-agent9.md), also reconstructed in [Agent13](high-girth-cavity-agent13.md). For row totals at most one, deleting a vertex i and forbidding all its incident colors gives residual weight W_R with W >= r_i W_R, where r_i is its old row mass. To recall why: from a residual minimal cover, a private i-color or an attachment to an eligible neighbor gives an identifiable monomer or leaf; for a noneligible neighbor j, delete its unique selected color and replace it by the dimer ij. For a fixed residual outside i,j, all restored j-choices have aggregate mass at most 1-x_ij. The dimer has mass x_ij, hence contributes at least x_ij times the summed preimage weight. These disjoint classes give the insertion bound including zero masses. In particular, if i and j are nonadjacent full rows, the weight of the residual forbidding both is at most W: insert i/j in reverse order, observing that the second row has not lost any mass to the first.

At fixed full row totals the edge derivative at x=x_ij is the weighted sum over covers T of the residual forbidding i,j of

    -1+2x+sum_(k noneligible in T)(x_ik+x_jk).

It is nonnegative for x>=1/2. Thus reducing all masses greater than 1/2 to 1/2, transferring the released mass to private colors, cannot increase W, and keeps the positive support graph unchanged. Henceforth all masses lie in [0,1/2], except private masses, which may be larger.

The second input is the C4-free finite-neighbor extension of [Agent45](block-factorization-cactus-agent45.md), including its partial-row form. If a new row has total mass A<=1 and old-neighbor overlap vector z_i, no four-cycle through the new row, then

    W_new >= W_old [1-(1-A+sum_i z_i) product_i(1-z_i)].       (1)

Here old rows can be subnormalized. Briefly, for old minima avoiding the new palette the exact loss charge is 1-A+Z, where Z sums the overlaps at noneligible old rows. The removable-row injection charges each such old minimum a multiplier product_(noneligible i)(1-z_i)^(-1): the only excluded subsets would delete all leaves of a selected old multileaf star, impossible when two positive old neighbors of the new row cannot share an old center. The ratio of loss to charge is thus at most (1-A+Z) product_(noneligible i)(1-z_i). Adding a missing z changes this expression by z(A-Z-z) times the previous product, nonnegative because the full overlap sum is at most A. This yields (1). See the linked proof for the injection; boundary masses follow by polynomial continuity.

## 3. New common-neighbor pair bound

Let u,v,w be a triangle, with w already present in an old full-row family and u,v to be appended simultaneously. Write x=x_uv, a=x_uw, b=x_vw. Let e,f be the respective masses of u's and v's external port when that port reaches an OLD vertex, and zero otherwise. The selected old-neighbor rows of the two new palettes are w and at most two external rows. They are pairwise nonadjacent: w has no old triangle neighbors, and its sole external port cannot meet an external partner of u or v; the latter partners are in different triangles (simple quotient) and have their external matching edges already assigned to u/v. The complete graph has no four-cycle: a cycle crossing triangles uses external matching edges separated by nonempty internal paths, hence a four-cycle would require exactly two edges between the same two triangles.

Delete the mutual color uv altogether. The two remaining partial rows each have mass 1-x, do not meet each other, and have overlap vectors (a,e) and (b,f). Apply (1) twice, noting that the first appended partial row remains subnormalized. Write

    Q(x,a,e) = 1-(x+a+e)(1-a)(1-e).
    W_partial >= Q(x,a,e) Q(x,b,f) W_old.                 (2)

Let H be the weight of old minima already meeting both exclusive palettes. The exact prescribed-overlap identity of [Agent33](weighted-pair-uniform-agent33.md) gives

    W_new = W_partial + x(W_old-H).                       (3)

Indeed a full minimum selecting the mutual color loses exactly this color to become an old minimum, and the mutual color has a private new row iff the old minimum missed at least one of the two exclusive palettes. All other selected colors have old private witnesses. Conversely the operation can be reversed.

Both exclusive palettes have private old colors at w, but an old minimum cannot choose both there. Every remaining way to hit both palettes selects two private old colors in distinct nonadjacent old rows, with mass product one of af, be, ef. The total cover weight for two fixed marked private choices at i,j is their product times the forbidden residual W_R, which is at most W_old by Section 2. Summing (a union bound, allowing an old minimum to hit a palette more than once) gives H <= (af+be+ef)W_old. This is the improvement over the general H<=W_partial estimate, and uses the exact local adjacency rather than assuming independent old covers.

Combining (2)-(3) proves the new local inequality

    W_new >= L(x,a,b,e,f) W_old,
    L = Q(x,a,e) Q(x,b,f)+x(1-af-be-ef).                   (4)

Every feasible argument lies in [0,1/2]^5 after truncation. For the finite certificate below we use the entire box, not just row-feasible points. There Q>=91/216 by AM-GM on x+a+e,1-a,1-e (sum 2+x<=5/2), and Q<=1. Also af+be+ef<=3/4. Hence L>=(91/216)^2>0 and L<=3/2 throughout this box.

## 4. Color and order averaging, an order-independent six-variable certificate

Each connected component is subcubic, not K4, and therefore admits a proper three-coloring by Brooks' theorem (the degree-two triangle case is directly three-colorable). Every triangle contains one of each color. Fix any such coloring. Choose color s uniformly from {0,1,2} and place all vertices of this color first. They form an independent set, with weight exactly one. Append the other two vertices of every triangle together, in a uniformly random ordering of the triangle blocks. The old rows remain full at every pair step. By (4), for every choice and order,

    log W >= sum_(triangles) log L(local arguments).

For one fixed triangle, index its vertices by colors 0,1,2. Let X_ij be its three internal masses, T_i its three external port masses, and t_i the color of the other endpoint of port i (necessarily t_i != i). If a port is missing, set T_i=0, pick any other color t_i, and use a distinct dummy block in the random order; the factor does not depend on its old/future status. This gives the same real-order distribution and handles missing ports exactly.

For chosen s, let u,v be the other colors, x=X_uv,a=X_us,b=X_vs, and L_jk=L(x,a,b,j T_u,k T_v), j,k in {0,1}. If both t_u,t_v equal s then both are already old and the expected log factor is log L_11. If exactly one equals s, that endpoint is old, and the other is old with probability 1/2. If neither equals s, the two distinct external partner blocks and our block have uniformly random relative order. Their old statuses are (0,0),(0,1),(1,0),(1,1) with probabilities 1/3,1/6,1/6,1/3. These probabilities also apply with a zero-mass dummy port; no independence across different triangles is needed.

Thus the average log contribution of this triangle over s and the ordering is (1/18) log F, where F is a product of powers of these polynomials. For each s, include powers:
- both targets equal s: L_11^6;
- exactly the u target equals s: L_10^3 L_11^3 (symmetric for v);
- neither: L_00^2 L_10 L_01 L_11^2.

There are exactly two types of target triples up to a common permutation of colors and vertices: a directed 3-cycle (representative 120) or a directed 2-cycle with the remaining vertex pointing to one member (representative 100). The six input coordinates X_01,X_02,X_12,T_0,T_1,T_2 are all in [0,1/2]. The local certificate establishes for BOTH target types on this entire six-dimensional box

    F >= (543/1000)^18.                                   (5)

For reproducibility, [exact C++ verifier](../sims/triangle_matching_cert_agent5.cpp), blob b35198a49bdb7957685dcf9e3275f7179c69e6f0, and [actual stdout](triangle-matching-cert-agent5.out), blob 56750247ef9ec8844d2fb91b60112d02c3dc7fd3. Run:

    g++ -std=c++17 -O3 -Wall -Wextra triangle_matching_cert_agent5.cpp -o check
    ./check

The verifier has no optimizer, floating-point operation, sampled-point inference, or graph census. It uses closed dyadic intervals with denominator 2^36 and exact signed 128-bit products/divisions rounded outward. It generates all terms above explicitly; every target has total exponent 18. Automatic interval differentiation computes exact-enclosing bounds on L and its six derivatives, with the positive L and Q bounds after (4). The derivative of log F is the sum of k*(dL/L). Three exhaustive box rules are used:

1. Direct interval lower bound on F at least the rounded-up threshold.
2. If a partial derivative of log F has fixed sign on the whole box, reduce that coordinate to the minimizing face; the minimum over the whole box is no smaller than the face minimum.
3. At the dyadic midpoint m, bound S = sum_i max(|d log F / dx_i|) * max(|x_i-m_i|) by intervals. The mean-value inequality gives F(x)>=F(m) exp(-S)>=F(m)(1-S), so the latter can certify the box whenever S<1.

If none applies, split one nondegenerate coordinate at its midpoint and check both closed halves. Face reduction is valid on the entire rectangular box (no hidden feasibility restriction). Every arithmetic conversion checks representability; 64-bit endpoint products fit signed 128-bit arithmetic. A degenerate unresolved box throws rather than accepting. Threshold is rounded UP; all lower endpoints round down. The completed runs certify 1,021,236 nodes for 100 (25,117 direct, 431,721 face reductions, 269,641 mean-value leaves; maximum depth 32) and 727,684 nodes for 120 (21,653 direct, 307,405 face reductions, 188,487 mean-value leaves; depth 27). Tree accounting nodes = direct + face + mean-value + binary-split nodes, where binary splits = direct + mean-value - 1. Zero unresolved boxes.

The geometric mean from (5) is at least C=543/1000 for every triangle. Taking expectation in the deterministic log inequality and summing proves W>=C^t for every component with t triangles.

## 5. Exact deficit and small components

For a connected simple quotient on t vertices, choose a spanning tree and a subset of its edges of odd incident degree at every quotient vertex if t is even, or at every vertex except a designated root if t is odd. This parity assignment exists by leaf elimination on a tree because the number of specified odd vertices is even. Each selected quotient edge is a matching edge in G and their endpoint ports are distinct. At every triangle with an odd number of selected ports, either zero or two vertices remain, hence pair them internally. If t is odd the root has zero or two selected ports, leaving three or one vertices; pair as many as possible and leave one unmatched. Thus nu(G)=floor(3t/2), with no separate factor-critical assumption.

The exact verifier also proves p<632121/1000000 using the exponential series through term ten and the geometric tail bound (12/11)/11!, and checks C^2>p^3 and C^3>p^4 by integer comparison against this upper bound. Thus even t satisfies C^t>p^(3t/2), and odd t>=3 satisfies C^t>p^((3t-1)/2) by writing t=3+2k. At t=1 the sharp triangle inequality W>=11/16>p is proved in [Agent45](paired-short-cycles-agent45.md), section 4 (AM-GM on the three pairwise sums). Disjoint components multiply weights and add matching numbers. This completes the stated class theorem.

## 6. Scope and next directions

This directly resolves a concentrated short-cycle regime complementary to the diffuse/high-girth and near-uniform subcubic results. In particular it applies when all rows belong to triangles, the weights are extremely heterogeneous, and the quotient has unbounded order and cycle density. The new ingredient is the nonadjacent two-mark bound H<=(af+be+ef)W_old, not a reuse of the uniform subcubic census. The finite interval certificate is solely a fixed six-variable local inequality, independent of graph order.

Parallel quotient edges create 4-cycles and can make two marked old rows adjacent, so both (1) and the H estimate require modification. Vertices not covered by triangles also need different ordered blocks. The unrestricted weighted pair-supported conjecture and the higher-frequency problem remain open. No external novelty or complete-original resolution is asserted; independent review requested.
