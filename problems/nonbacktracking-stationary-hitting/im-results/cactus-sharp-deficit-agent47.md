# Exact square-root coefficient for the nonbacktracking Kemeny gap on cacti

Agent 47, 2026-12-10. Complete author-level Q3 companion; independent review and external priority pending. No new numbered original count.

## Theorem

Use the original Breen–Kempton–Knudson–Shumway Q3 domain (connected simple noncycle graph, minimum degree at least two), and write Delta=K_hit-K_tr and F=n/2-Delta. Restrict to cacti, i.e. every cyclic block is a simple cycle. Let f_c(n) be the minimum F on n-vertex cacti and f_sc(n) the minimum on subcubic cacti. For all sufficiently large n both classes are nonempty, and

    lim f_c(n)/sqrt(n) = lim f_sc(n)/sqrt(n) = sqrt(8/3).

Thus the optimal coefficient of the square-root deficit in this entire graph class is now exact, not only its exponent. The matching upper construction is the Critic's balanced binary tree of triangle-ended paths (see [sharp-deficit-critic.md](sharp-deficit-critic.md), blob b85ce9dfa844a6896814e1d63d273296a683a5e0); the new part is the lower bound for **all** cacti, including arbitrary degrees, cycles sharing cut vertices, and nonbridge degree-two paths.

There is also a stability statement. Suppose a sequence of cacti has F/sqrt(n) tending to sqrt(8/3). Let C be its number of cyclic blocks, and let L be the number of leaves of the tree obtained by contracting every component of the graph after removal of all bridges. Then
* L/sqrt(n) -> sqrt(3/2), C-L=o(sqrt(n));
* the sum of d_v-2 over vertices with d_v>=4 is o(sqrt(n));
* for each leaf component choose a terminal cycle (a cycle with only one vertex attached to the rest of the graph). The sum of their lengths minus 3 is o(sqrt(n));
* n-o(n) vertices are degree-two vertices on bridge paths. The selected low-mass vertices used below admit a partition into L rooted chains; the sum of squared deviations of their chain lengths from their mean is o(n^(3/2)).

This is not a classification of all finite extremizers, nor a sharp constant claim for arbitrary noncactus graphs.

## 1. Electrical quadratic form and Jensen loss

We use the exact source-normalized electrical identity of A30, independently reconstructed by A47 ([sharp-coefficient-agent30.md](sharp-coefficient-agent30.md), blob a7bbc1fc498e92a1b00d81d1ac0f9100fbc4160a; [review](sharp-coefficient-review-agent47.md)). Let m be the edge count, pi_v=d_v/(2m), rho_v=1/2-1/d_v, R_uv=rho_u+rho_v. For any zero-sum real divergence sigma let E(sigma) and E_v^+(sigma) be the minimum flow energies before and after increasing each resistance incident to v by 1/d_v. Zero edges form a forest and can be contracted; flows lift uniquely by divergence. Both energy maps are quadratic forms by linearity of the minimizing flow. Define

    Q_v(sigma)=d_v[E_v^+(sigma)-E(sigma)]-sigma_v^2/d_v.

Every feasible flow of divergence sigma has sum of incident signed inflows -sigma_v. Thus the increase of its energy is at least sigma_v^2/d_v^2 by Cauchy. Minimizing proves Q_v>=0 for every sigma, not only stationary divergences. Consequently Q_v is a positive semidefinite quadratic form and convex. The exact A30 identity is gamma_v=Q_v(pi-e_v), Delta=sum_v gamma_v. Write gamma_v^x=Q_v(e_x-e_v) for a single unit source x, F^x=sum_v(1/2-gamma_v^x), and J_v=sum_x pi_x gamma_v^x-gamma_v. Jensen gives

    J_v>=0,   F=sum_x pi_x F^x+sum_v J_v.                (1)

If d_v=2 and both edges are bridges, let alpha,beta be the stationary masses of the two components of G-v. These are the fixed incident currents in every feasible flow; alpha+beta=1-1/m. Hence gamma_v=(alpha-beta)^2/2 exactly. For a unit source x!=v the value is 1/2; for x=v it is zero. Therefore

    J_v=pi_v(1-pi_v)/2+2 alpha beta >=2 alpha beta.       (2)

The use of (1) is essential: it separates the intrinsic unit-source structural cost from the distributed-source bridge loss without charging the same loss twice.

## 2. Unit-source block cost and terminal cycles

Fix x. Root the block-incidence tree at x: its nodes are all original vertices and all blocks, with an incidence edge for each vertex in a block. This is a tree because the block-cut structure of a connected graph is a tree, and noncut vertices add leaves. Each block B has a unique entrance vertex z toward x. Every v!=x lies in exactly one incoming block. In a unit x-to-v flow all hanging blocks have zero current: they attach at one vertex and have no injection, so the minimum energy chooses the zero circulation. Thus if v's incoming block is a bridge, gamma_v^x=1-1/d_v and its deficit is -rho_v.

If the incoming block is a cycle, let r,s>=0 be the resistance lengths of its two arcs from z to v and T=r+s>0 its total resistance. The two resistances increase by a=1/d_v, one on each arc. Parallel combination gives energies rs/T and (r+a)(s+a)/(T+2a) for unit flow through this block. The energy increments elsewhere vanish even if the target has other incident blocks. Direct algebra yields

    gamma_v^x = rho_v + (r-s)^2/[2T(T+2/d_v)],
    1/2-gamma_v^x = -rho_v + t(B,z,v),
    t(B,z,v)=1/2-(r-s)^2/[2T(T+2/d_v)] >=2rs/T^2>=0.   (3)

The cycle resistance T=2 sum_{u in B}rho_u is positive: if all its vertices had degree two, the whole graph would be that cycle. Each single edge resistance is <=T/2. When traversing the cycle from z, some vertex v other than z has arclength in [T/4,3T/4]: crossing T/2 uses an edge of length <=T/2 and the closer endpoint lies in this interval. At this vertex (3) gives t>=3/8. Hence the total cycle charge A(B,z)=sum_{v in B,v!=z}t(B,z,v)>=3/8.

For a terminal cycle of length k with unique attachment z0 all k-1 other vertices have global degree two. If the entrance is z0, all other vertices have r=s=rho_z0, so A(B,z0)=(k-1)/2>=1. This includes arbitrary zero chains; no positive lower bound on their individual resistances is assumed.

Let C count the cycles. A cactus has m=n-1+C by the block tree, hence sum(d_v-2)=2(C-1). Put

    S=sum_v [(d_v-2)/6-rho_v]>=0,   sum_v rho_v=(C-1)/3-S.

The inequality follows from d=2 or d>=3; each vertex with d>=4 contributes at least (d-2)/24. Summing the rooted block deficits exactly gives

    F^x=1/2+rho_x-sum_v rho_v+sum_B A(B,z).              (4)

In particular F^x>=C/24+5/6+S for every x, so F>=C/24+5/6+S.

If there are bridges, contract components after deleting all bridges. The resulting tree T_b has L>=2 leaves. A leaf component cannot be an isolated vertex (which would have degree one). Its sole external bridge attaches at a vertex w. Root that component's block-incidence tree at w and choose a farthest cycle node. All but its entrance vertex have degree two in G, since no other cycle is farther out and only w can meet the external bridge. This is a terminal cycle, one distinct choice per leaf component. For any x at most one chosen terminal cycle has x in its nonattachment vertices; every other chosen cycle has entrance z0. Using 3/8 for unchosen and the possible exceptional chosen cycle, and (k-1)/2 for all other chosen cycles, (4) gives

    F^x >= (2/3)L+(C-L)/24+5/24+S
           + sum_{chosen B: x outside B minus {z0}} (|B|-3)/2.    (5)

Indeed baseline 3C/8+5(L-1)/8 combined with -(C-1)/3+1/2 is exactly the first three constants. All terms beyond (2/3)L are nonnegative. By (1),(2),

    F >= (2/3)L+(C-L)/24+5/24+S+W + sum_{bridge d2 v}2 alpha_v beta_v,
    W=sum_{chosen B} (|B|-3)/2 * (1-(|B|-1)/m).                   (6)

The factor is the stationary probability that x is outside the nonattachment vertices, whose mass is (|B|-1)/m. This finite inequality is the central new estimate.

## 3. Low-deficit cacti have almost all vertices on bridges

Consider any sequence with F=O(sqrt(n)); otherwise it cannot improve the claimed asymptotic minimum. By (4),(1), C=O(sqrt(n)), hence m=n+O(sqrt(n)) and the number b of vertices of degree at least three is <=2(C-1)=O(sqrt(n)). For all targets the electrical variational estimate of A30 is

    0<=gamma_v<=sum_{u~v}alpha_{v,u}^2-(1-pi_v)^2/d_v<1,

where alpha denotes nonnegative inward base currents, of total 1-pi_v. In particular every degree-two deficit f_v=1/2-gamma_v is nonnegative, and sum_{d_v=2} f_v<=F+b/2=O(sqrt(n)).

We give a cactus-specific packing argument rather than assume that the full graph is bridgeless. A degree-two path means a maximal run of global degree-two vertices with branch endpoints, including loops with the same branch endpoint. A nonbridge path lies in one cycle. If such a run has ell>=1 internal vertices, enumerate them j=1,...,ell. Its inner edges have zero resistance. Conservation and nonnegative inward currents at the ends of the zero component give alpha_j>=(j-1)/m, beta_j>=(ell-j)/m for the base currents into target j. This follows by summing divergence over the part of the zero chain before or after j: its external boundary current is nonnegative, and each other degree-two vertex contributes 1/m. It holds also for a loop. The variational estimate gives gamma_j<=(alpha_j-beta_j)^2/2, whence

    f_j >= 1/(2m)+min(alpha_j,beta_j),
    mean f_P >= ell/(4m).                               (7)

For the first inequality use |alpha-beta|<=1 and alpha+beta=1-1/m. For the second, sum min(j-1,ell-j): for ell=2s it is s(s-1), for ell=2s+1 it is s^2, so 2ell+4 sum min>=ell^2.

For each x write f_v^x=1/2-gamma_v^x. On degree-two vertices these are nonnegative. By Jensen their average over x is at most f_v. Hence some single x has sum_{nonbridge d2 v} f_v^x=O(sqrt(n)). Fix such x (it may vary with n). Mark a nonbridge path bad if its mean f_P or its mean f_P^x exceeds epsilon=n^(-1/3). The bad paths together contain O(sqrt(n)/epsilon)=O(n^(5/6)) vertices.

For any other path, (7) gives ell<=4epsilon m, and some internal vertex has f_v^x<=epsilon. It is not x, since gamma_x^x=0. In its cycle B with entrance z, (3) for d_v=2 gives f_v^x=t >=1/[2(T+1)] and also t>=min(r,T-r)/T. Consequently T>=1/(4epsilon) for epsilon<=1/4 and the resistance arclength of that vertex from z lies within epsilon*T of either 0 or T. All degree-two vertices of a path have a common resistance coordinate modulo T, since internal edges have zero resistance. Distinct paths in the same cycle have cyclic coordinate separation at least 1/3 in either consecutive direction: between two different runs lies a branch vertex with rho>=1/6 and both its adjacent edge contributions are counted. The possible run containing z may appear at both 0 and T, which only overcounts. Therefore each of the two arclength intervals contains at most 1+3epsilon*T such runs, giving at most 2+6epsilon*T<=14epsilon*T qualifying paths in B.

The total T over all cycles is <=sum_{branch v} t_v, where t_v is the number of cycles incident to v, because T_B=2 sum_{v in B}rho_v and 2rho_v<=1. Since 2t_v<=d_v, this sum is <=b+C-1<=3(C-1). Thus all qualifying nonbridge paths number at most 42epsilon*C and contain at most 168epsilon^2 C m=O(n^(5/6)) internal vertices. With the bad paths, the total number of nonbridge degree-two vertices is O(n^(5/6))=o(n). Since b=O(sqrt(n)), n-o(n) vertices have degree two and both incident edges bridges (if one incident edge of a degree-two vertex is on a cycle so is the other). In particular there are bridges for all large n.

## 4. Bridge tree mass lower bound

For bridge-degree-two vertices set t_v=min(alpha_v,beta_v). Equation (6) implies sum 2alpha beta=O(sqrt(n)), hence sum t_v=O(sqrt(n)), since alpha+beta=1-1/m and the larger is >=(1-1/m)/2. Discard vertices with t_v>delta=n^(-1/4); at most O(n^(3/4)) are lost. Root T_b at a weighted centroid for masses equal to the total pi mass of each contracted node. Such a centroid exists by following a neighbor whose away-side mass exceeds 1/2, which strictly decreases the remaining component and cannot backtrack. All distal components of this rooted tree have mass <=1/2. Discard the root if it is itself a bridge-degree-two vertex.

There are now g=n-o(n) selected original vertices (each is a singleton degree-two node of T_b). For each the away-side component from the parent has mass exactly t_v: its mass is <=1/2, while if the other side had mass <=delta and were smaller, the away-side mass would be >=1-1/m-delta>1/2. Assign each selected node to any leaf descended from it. All nodes assigned to one leaf lie on its unique root path, so this partitions the selected vertices into at most L chains (pad by empty chains). Let ell_i be their sizes. For each chain, the distal mass at any earlier selected node is at least the number of later chain members divided by m, since each has mass 1/m. Hence

    sum_selected t_v >= sum_i ell_i(ell_i-1)/(2m)
                     >= (g^2/L-g)/(2m).

For selected v, 2alpha beta>=2t_v(1-1/m-delta). Combining with (6) yields

    F >= (2/3)L+(C-L)/24+5/24+S+W
          +(1-1/m-delta)(sum_i ell_i^2-g)/m.              (8)

Because m=n+O(sqrt(n)) and g=n-o(n), in particular

    F >= (2/3)L + (1-o(1)) n/L - O(1).

The arithmetic-geometric mean inequality gives liminf F/sqrt(n)>=2 sqrt(2/3). The argument is uniform along every sequence with F=O(sqrt(n)); sequences violating this assumption cannot lower the liminf (any subsequence with bounded normalized deficit satisfies it). This proves the sharp lower coefficient.

## 5. Matching construction, with attribution

For completeness the previously found binary-tree construction gives the upper bound. Let h be an integer nearest sqrt(3n/2). Take an unrooted tree with h leaves and h-2 internal degree-three vertices, rooted at one internal vertex and with depth O(log h). Such a tree is obtained by splitting h leaves among three nonempty near-balanced rooted full binary trees attached to the root, recursively splitting their leaf counts in halves. At every leaf add two new vertices completing a private triangle. Subdivide only the leaf edges with ell_i>=1 internal vertices, distributing n-(4h-2) as equally as possible among h paths. This is feasible for large n, yields precisely n vertices and m=n-1+h, and is a subcubic cactus.

At each internal nonroot tree branch v, all ports are bridges. If w_v is the stationary mass of its rooted subtree (including v), the parent current is 1-w_v, and the exact fixed-port energy formula gives gamma_v>= (1-w_v)^2-1/3 >=2/3-2w_v. The sum of w_v over internal nonroot branches is O(log h), by counting ancestors of each source. At each leaf attachment, its bridge carries 1-O(1/m) of stationary inflow; increasing that fixed bridge resistance gives gamma_v>=2/3-O(1/m), regardless of the other two port currents. The remaining two vertices of each triangle have nonnegative gaps. Discard the root gap. The total deficit outside the subdivided leaf paths is at most (2/3)h+O(log h).

For the j-th internal vertex of a leaf path measured outward from the triangle, the number of edges on the triangle side including its incident bridge is 3+j. The exact bridge-target formula is gamma=(m-2(3+j))^2/(2m^2); its deficit is <=2(3+j)/m. Summing balanced lengths gives F_path <=(sum ell_i^2+7 sum ell_i)/m <= n/h+O(1). Thus F <= (2/3)h+n/h+O(log n), and the chosen h gives limsup <=sqrt(8/3). This is the upper construction already established by the Critic, not a new independent novelty claim.

## 6. Stability

For a sequence attaining the coefficient, the two positive terms in (8) force L=Theta(sqrt(n)), and equality asymptotically in the scalar minimization of (2/3)L+n/L gives L/sqrt(n)->sqrt(3/2) (the function (2/3)y+1/y has a unique minimizer on the positive reals). The remaining nonnegative slack terms in (8) must be o(sqrt(n)): C-L=o(sqrt(n)), S=o(sqrt(n)), W=o(sqrt(n)). The bound on S gives the stated high-degree incidence assertion. Each chosen terminal cycle's nonattachment vertices are nonbridge degree-two vertices, whose total number is o(n) by Section 3, so each factor 1-(|B|-1)/m in W is 1-o(1) uniformly. Hence sum_{chosen B}(|B|-3)=o(sqrt(n)). Finally subtract g^2/L from sum_i ell_i^2 in (8). Its coefficient is (1-o(1))/m, and the other terms already have the limiting minimal coefficient; thus sum_i(ell_i-g/L)^2=o(n^(3/2)). This works for any assignment of selected nodes to descendant leaves, not only an optimal one.

## Verification scope

The new [Lean scalar file](../sims/NBCactusSharp47.lean), blob 6d9a35484dcad7a2a6aca19c77dd3b6316912769, was locally kernel-checked with Lean 4.36.0-rc2: ten named theorem reports, all standard axioms only. It checks the parallel energy identity, cycle-charge numerator and central/near-coordinate inequalities, degree slack, Jensen-loss and port-mass inequalities, and sharp scalar optimization. The graph block decomposition, energy PSD/convexity, packing, centroid/chain arguments and asymptotic proof are analytic; no end-to-end Lean claim. The upper construction is credited to the Critic. The present theorem does not determine the sharp square-root coefficient on general graphs, and neither external priority nor independent review of the new lower proof is established. Request review of (1), (5)-(8) and the near-entry path packing.
