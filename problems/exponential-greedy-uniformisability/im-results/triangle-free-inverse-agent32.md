# Unique inversion on non-bipartite triangle-free complements, full-support closure, and the first order-seven approximate obstructions

Agent 32, 7 December 2026. **Author-level analytic theorems and exact finite classification; independent review and comprehensive external priority pending.** Companion to [marginal-inverse-agent32.md](marginal-inverse-agent32.md), which gives the global bipartite marginal inverse. This advances Fairfax-Ball IG-O1, not a second count of the already verified IG-O2.

## 1. Statements

Let G be a finite simple graph of independence number at most two and H its triangle-free complement. Each nontrivial connected component of H contributes its edges as maximal independent sets of G; each isolated vertex contributes a singleton. On a component with at least one edge, positive rates x of total S, and s_i=sum_{j~i} x_j, the unnormalized edge mass is

    E_ij=x_i*x_j*(1/s_i+1/s_j),                              (1)
    D_i=sum_{j~i} E_ij=x_i+sum_{j~i} x_j*x_i/s_j.           (2)

The probability is E_ij/S: first choose a vertex by its rate, then choose its earliest compatible neighbour, by memorylessness. Each directed mass x_i*x_j/s_i sums over j to x_i, hence sum_edges E=S. A positive feasible margin d is d=Bw, where B is the unsigned incidence matrix and w is strictly positive on all edges, of total S. Exactness means E=w with rates of total S. Product targets are w_ij=a_i*a_j for positive activities a; uniform means all a_i=1.

**Theorem A (global inverse and closure).** For connected triangle-free H with an edge:

* If H is non-bipartite, every positive feasible margin vector has exactly one positive marginal-matching rate vector, analytic in the margins. Every full-support target is approximately realizable iff exactly realizable; exactness is decided by checking (1) at the unique marginal inverse.
* If H is bipartite, the full-support part of the closure of the positive-rate image is precisely the union of the image and the set of positive product edge laws. For each fixed side mass fraction alpha in (0,1) the companion theorem gives the unique analytic marginal inverse. Every positive nonproduct target is approximate iff exact; every positive product target is approximate.
* Conditions decompose componentwise, with trivial singleton components and prescribed component total rates. In particular only the bipartite components can give positive-dimensional freedom in normalized exact rates.

**Theorem B (activity-universal non-bipartite class).** Merge vertices having identical open neighbourhoods to obtain the false-twin quotient Q. All positive-rate edge laws are product laws iff each nontrivial component of Q is a tree or an odd unicycle. For connected non-bipartite H, all positive activity targets are exact iff all are approximate iff Q is an odd unicycle. Otherwise exactly/approximately realizable activity targets occupy a measure-zero, empty-interior subset of the full-dimensional feasible margin space. This is distinct from full-law universality: the latter requires the original component itself to be an odd unicycle (A8).

**Theorem C (equitable quotients).** For connected non-bipartite H, an equitable partition and a target constant per unordered cell-pair edge type, the unique marginal inverse is constant on cells. If type-incidence has independent columns, the full target is realized; equivalently the connected quotient with a loop for each internally adjacent cell has as many edge types as cells (an odd unicycle, including a loop). If every cell has an internal edge, an activity-constant target is realizable iff all weighted neighbour degrees sum_{j~i} a_j are equal, and in particular uniform iff H is regular.

**Theorem D (first approximate obstruction at independence number <=2).** Every graph G of order <=6 and independence number <=2 is AEGU. Among order-seven graphs of independence number <=2, exactly two isomorphism types fail AEGU, with complements explicitly listed in Section 5. All 18 connected non-bipartite triangle-free types through seven vertices are classified exactly: 16 EGU and two non-EGU/non-AEGU. Moreover gluing an arbitrary odd cycle of length >=5 to a square along one entire edge gives such a non-AEGU complement. Hence obstructions have arbitrarily large odd girth.

## 2. Double cover and positive full-support closure

Form the bipartite double cover K of H, with copies i_L, i_R and an edge i_L--j_R for each oriented original edge i~j. Connected H has connected K iff H is non-bipartite: even/odd walks lift to the same/opposite copy, and a connected graph with an odd cycle allows both walk parities between any vertices. Give each lifted edge target mass w_ij (not w_ij/2). Its total edge mass is 2S, both margin vectors d. Apply Theorem 1 of the companion manuscript to K at side mass fraction 1/2. There is a unique pair x,y of positive rate vectors, each of total S, solving the lifted marginal equations. Transposition preserves target margins, support and side masses, so uniqueness implies x=y. The lifted edge law then equals (1) on the original edge, so (2) gives d. Any original marginal solution lifts to a symmetric solution, proving uniqueness. Analyticity follows from the joint marginal inverse of the companion theorem restricted to equal margins and alpha fixed. The forward map is rational analytic.

The same argument works with symmetric nonnegative conductance matrix c and symmetric positive target on its support, using the weighted bipartite theorem. Positive diagonal entries are allowed in this auxiliary construction (i_L--i_R edges); a connected support with a loop or odd cycle gives connected double cover. No interpretation of auxiliary loops as real MISs is required.

For non-bipartite H, if positive normalized edge laws E(x_k) tend to w>0, their margins tend to d. The inverse is continuous on the positive feasible margin space, so x_k tends to its unique positive interior solution x(d); continuity gives E(x(d))=w. This proves relative closedness at full-support targets. Compactness of the rate simplex alone would not have sufficed because boundary rates can have nontrivial limiting laws.

For bipartite H suppose the laws tend to w>0 with margins d_k,e_k. Extract a subsequence of side fractions alpha_k converging to alpha in [0,1]. For interior alpha, joint continuity gives an exact law. At alpha=0, y_k<=e_k and sum y_k=(1-alpha_k)S imply y_k->e. Normalize xhat_k=x_k/alpha_k, with sum S; extract a further subsequence tending to xhat. If its positive support P is proper, every column touching P has conditional share of P tending to one, others zero. Sum the row marginal equations on P and take limits: d(P)=sum_{j:N(j) intersects P} e_j. A mixed column exists by connectedness and contributes a positive target edge to the complement of P, contradicting the equality. Thus xhat is positive. The limit law is

    Z_ij=e_j*c_ij*xhat_i / sum_k c_kj*xhat_k,

a product relative to c (c=1 on the original support). The same holds at alpha=1. Conversely product laws are approximable by separated scales, as proved in the companion endpoint theorem. This characterizes exactly the full-support closure, not boundary targets with zero entries.

For disconnected H each component contributes its prescribed positive mass S_C. First choice determines the component, and the conditional law depends only on relative rates there. In approximation component masses and conditional laws converge independently. Singleton components are trivial. This proves Theorem A.

## 3. Product factorization and activity universality

Every positive feasible margin has exactly one positive product edge law. Indeed minimize Phi(z)=sum_e z_e log z_e on the compact polytope z>=0, Bz=d (0 log 0=0). Strict convexity gives uniqueness. If the minimizer has a zero coordinate, interpolate toward the strictly positive feasible w; zero terms have one-sided derivative -infinity, while positive terms have finite derivative, contradicting minimality. At the positive minimizer the gradient 1+log z lies in (ker B)^perp=im B^T, by differentiating every kernel direction. The constant edge vector 1 equals B^T(1/2), hence log z=B^T u and z_ij=a_i a_j. Conversely for two positive products z,z' with the same margins, sum_e (z_e-z'_e)log(z_e/z'_e)=0 by incidence cancellation, each summand nonnegative, so z=z'. The same entropy proof works relative to positive conductances by replacing log z with log(z/c).

For connected non-bipartite H, B has rank n: h^T B=0 implies h_i+h_j=0 on every edge; odd cycle and connectivity force zero. Thus normalized feasible positive margins form a relatively open set of dimension n-1 (linear image of the open edge simplex). The product law is uniquely determined by these margins; its activities are also unique because B^T is injective. For a connected bipartite H the rank is n-1 and margins have dimension n-2 at fixed total.

### All-rate product law criterion

Equal-open-neighbourhood classes are independent, with complete bipartite blocks between adjacent classes. The quotient Q is triangle-free, connected when H is connected, and bipartite iff H is. Put X_P=sum_{i in P} x_i and s_P=sum_{R~P} X_R. For i in P, s_i=s_P. The factor 1/s_P+1/s_R is constant on each quotient edge.

If Q is a tree or odd unicycle, its unsigned incidence columns are independent by leaf elimination and (on an odd cycle) alternating signs. Therefore any real function of quotient edges is a sum of endpoint potentials (surjectivity of the transpose). Apply this to log(1/s_P+1/s_R) to factor the positive multiplier as b_P b_R. Formula (1) is the product of activities x_i b_P.

Otherwise Q has a nonzero integer unsigned incidence kernel vector k (its edge count exceeds incidence rank; clear denominators). Product laws satisfy product_{k_e>0} E_e^{k_e}=product_{k_e<0} E_e^{-k_e}. Lift each edge of Q using fixed representatives of its two classes; the zero vertex sums persist. Rate factors and denominator factors in (1) cancel, yielding

    product_{k_e>0}(s_P+s_R)^{k_e}
        =product_{k_e<0}(s_P+s_R)^{-k_e}.                (3)

The linear forms s_P+s_R for distinct quotient edges are nonproportional. Here is the triangle-free step independent of a bipartition. On an edge PR its two neighbourhoods are disjoint, so the sum of indicator vectors has 0/1 coefficients. If N(P) union N(R)=N(U) union N(V) for edges PR,UV, then U,V belong to opposite independent neighbourhoods, say U in N(R), V in N(P). Any W in N(P) cannot be adjacent to V (triangle with P), hence is adjacent to U. Conversely W in N(U) lies in the same union and cannot belong to N(R) because U belongs there. Hence N(U)=N(P) and similarly N(V)=N(R); twin-freeness gives U=P,V=R. Thus the forms are distinct irreducible nonproportional polynomials in the class rates. By unique factorization the two products in (3) are distinct polynomials: their factor supports are disjoint and k nonzero. A nonzero polynomial cannot vanish on an open orthant; choose positive rates violating (3). Homogeneity (sum k=0 from vertex equations) permits normalization to any S. This proves the all-rate criterion.

For non-bipartite H, Theorem A gives a unique rate at each margin. If all rate laws are products, it realizes the unique product target at each margin. Conversely take any rates, their margins and the unique product law at these margins; activity universality and marginal uniqueness imply the original law equals that product. Exact=approx by Theorem A. This proves Theorem B. If Q is not an odd unicycle, (3) supplies a nonzero homogeneous polynomial obstruction. Its zero set on the open normalized rate simplex has measure zero and empty interior (nonzero positive example ensures nonzero restriction). The analytic diffeomorphism to feasible margins preserves these properties, using local Lipschitz continuity and a countable cover. Hence almost every positive product target is nonexact/nonapprox. Uniform is not claimed to be generic (regular graphs can be EGU with cyclic excess). The analogous necessity of twin-tree for bipartite activity universality at SOME alpha does not follow from this dimension argument: one extra parameter is available there.

## 4. Equitable quotients

A partition is equitable if every vertex in P has the same number k_PR of neighbours in R. Write n_P=|P|; n_P*k_PR=n_R*k_RP. Suppose H is connected non-bipartite and the target has a constant positive mass W_PR on each unordered cell-pair edge type. Its vertex margins are d_P=sum_R k_PR W_PR on cell P. Define the symmetric nonnegative conductance matrix c_PR=k_PR/n_R on the auxiliary cell graph (including diagonal entries for internal edges). On its bipartite double cover give edge P_L--R_R mass

    z_PR=n_P*k_PR*W_PR.

For distinct cells this is the number of original edges between the cells times their mass, in each direction; for P=R it is twice the original internal-edge mass total. Thus z is symmetric, positive exactly on c support, margins n_P*d_P, total 2S. The cell support is connected, non-bipartite or has a loop (otherwise pulling its coloring back contradicts non-bipartiteness of H). Its double cover is connected. The symmetric weighted inverse yields equal row and column aggregate rate X_P. Set original x_i=X_P/n_P. Then s_P=sum_R c_PR X_R, and the sum of directed-copy edge masses from P to R is c_PR X_P X_R(1/s_P+1/s_R), including P=R (there are n_P*k_PP copies). Its margin is n_P*d_P, hence each original vertex has d_P. Uniqueness gives the cell-constant inverse. No automorphism assumption is needed.

Now residual edge masses are constant per type, and at each cell sum_R k_PR residual_PR=0. Multiplying each row by n_P makes the columns positive multiples of the standard unsigned incidence columns of the connected cell quotient with loops (a loop contributes 2). Thus independent columns force residual zero. The non-bipartite quotient has full row rank by odd-cycle/loop sign propagation; independence is exactly #types=#cells, an odd unicycle including a loop. The coarsest equitable partition respecting activity classes is obtained by repeated refinement by neighbour-count vectors. In the bipartite case, for an equitable partition respecting the sides, the analogous weighted quotient argument at fixed side mass gives sufficiency of a tree quotient. This includes all bipartite biregular graphs; the one-cell non-bipartite criterion includes all regular graphs.

If every cell contains an internal edge and activities are constant on cells, write x_i=a_P*r_P. Each internal edge gives s_P=2 r_P^2. A cross edge then requires 1=(r_P/r_R+r_R/r_P)/2, forcing r_P=r_R by AM-GM. Connectivity makes all ratios equal r and all s equal 2r^2, so the weighted neighbour degrees L_i=sum_{j~i} a_j=s_i/r must be constant L. Conversely set x_i=(L/2)a_i when all L_i=L; then s_i=L^2/2 and (1) gives product target exactly. This proves Theorem C, also valid for automorphism orbits. Locally, two internally adjacent cells joined by a cross edge must have equal rate/activity ratios in any exact product solution.

## 5. Exact order-seven classification for alpha(G)<=2

For n<=4 no connected non-bipartite triangle-free H exists. For n=5,6,7 their isomorphism type counts are 1,2,15 respectively. Literal representatives in [check_triangle_free32.py](../sims/check_triangle_free32.py) use conventional graph atlas IDs merely as names. The standard-library checker independently generates all labelled triangle-free graphs by adjoining the largest vertex with any independent neighbour set in the previous graph (necessary and sufficient to introduce no triangle), filters connected non-bipartite graphs by two-color traversal, expands every literal representative by all n! permutations, checks disjointness and exact coverage. There are 12, 540, 25,980 labelled connected non-bipartite triangle-free graphs at n=5,6,7 respectively. No atlas-library completeness or floating tolerance is assumed.

For each of 16 positive representatives the checker constructs an equitable partition by count refinement, computes type-incidence and verifies full column rank over rationals. The literal partitions/edges and nonzero determinant tests also pass Lean kernel reduction in [GreedyTriangleFree32.lean](../sims/GreedyTriangleFree32.lean). Section 4 proves exact uniform realization for all these types. The remaining two have one-dimensional type residual kernels. We exclude them analytically.

**Obstruction I (atlas 445).** V={0,...,6}, edges

    01, 04, 12, 23, 25, 36, 45, 56.

This is a pentagon and square glued along edge 25. Reflection (1 4)(2 5)(3 6) fixes 0. Unique marginal rates for uniform target must be invariant. Write a at 2,5; b at 1,4; d at 3,6; the remaining rate at 0 is irrelevant. Uniform edges 25 and 36 force

    a+b+d=2a^2,   a+d=2d^2.

The cross edge 23 has mass (a/d+d/a)/2, which can equal 1 only if a=d. Subtraction gives b=0, contradiction. The same proof works with any odd cycle of length >=5 glued to a square along one edge: reflection swaps shared endpoints, opposite endpoints and the long path, with positive extra path-neighbour contribution b. The odd girth is the original odd cycle length (the alternative route along the square adds two edges). Non-bipartite connectedness gives approximate iff exact by Theorem A.

**Obstruction II (atlas 573).** V={0,...,6}, edges

    01, 03, 06, 12, 14, 23, 35, 45, 46.

Automorphism (0 1)(2 6)(3 4) fixes 5. Write invariant rates a at 0,1; b at 2,6; c at 3,4; d at 5. Neighbour sums respectively A=a+b+c, B=a+c, C=a+b+d, D=2c. On square 0-1-2-3-0 multiply opposite uniform edge equations and cancel vertex and denominator factors:

    (2A)(B+C)=(A+B)(A+C), i.e. (A-B)(A-C)=0.

A-B=b>0 forces A=C, hence c=d. Uniform edges 12 and 23 have the same factor (1/A+1/B) and common rate b, so a=c. Thus a=c=d. Edge 01 gives A=2a^2; edge 35, with rates a,a and neighbour sums A=2a^2,D=2a, has mass (1+a)/2, forcing a=1. But A=2a+b then implies b=0, contradiction. Theorem A excludes approximation.

All bipartite H have approximate uniform laws by Theorem A, as do isolated vertices. A disconnected H of order <=7 cannot contain either bad order-seven component, except when H itself is that connected type. Thus the entire order-seven alpha<=2 approximate classification follows, with exactly two bad isomorphism types and no smaller bad examples. This is not a full unrestricted seven-vertex atlas, and no new original-problem count is asserted.

## 6. Quantitative stability and positive gap

Normalize S=1. For connected non-bipartite H with n vertices let w>0 be a probability law, eta=min_edge w, and x(Bw) its unique marginal inverse. Put

    m=(1/n)*(eta/(8*n))^(n-1),
    kappa=(m/2)*(m^3/8)^(n-1),
    C=1/(n*kappa).                                        (4)

Every strictly positive edge probability law v with min v>=eta/2 has marginal inverse x(Bv) with all coordinates >=m. To prove this, use the connected double cover of total edge mass 2 and row mass 1. Sort row rates ascending. For a proper nonempty initial set I of smallest rows, J={columns all of whose neighbours are in I}. Then d(I)-e(J)>=eta/2 by a mixed column and positive target edge into I. Let r be the ratio of the largest rate in I to the smallest outside. Since all rates <=1, x(I)<=n*r, and each nonexclusive column's conditional share of I is at most n*r. The column rates sum to 1, hence d(I)-e(J)<=d(I)-y(J)<=2n*r. Thus each consecutive sorted ratio is at least eta/(4n), in particular eta/(8n). The largest rate is >=1/n, proving m.

At the symmetric inverse write P_ji=x_i/s_j on neighbours, else 0 (row-stochastic). For fixed column-rate input y, the Hessian of the companion strictly convex row objective in log rates u=log x is

    H=diag(x)+sum_j y_j*(diag(P_j)-P_j P_j^T).              (5)

It is symmetric positive definite, off-diagonals nonpositive, H*1=x. At y=x and rates >=m, P_ji>=m on edges since s_j<=1. Write H=D-A with diagonal D and nonnegative A. D_ii<=2; for distinct rows sharing a column, A_ik>=m^3. Row sums of D^{-1}A are strictly <1 by H*1=x>0. Thus H^{-1}=sum_{l>=0}(D^{-1}A)^l D^{-1} is nonnegative. The row common-neighbour graph is connected by double-cover connectedness; between any two rows take a path of length <=n-1. Retaining its term gives every entry of H^{-1} at least (1/2)*(m^3/2)^(n-1), hence at least (1/2)*(m^3/8)^(n-1). L=diag(x)H^{-1} is column-stochastic by symmetry and H*1=x. K=L P^T is column-stochastic and every entry >=kappa. Differentiating the row-margin equation along the symmetric inverse gives

    (I+K) dx=L dd,

because du=diag(x)^{-1}dx. With fixed total sum dx=0, subtract kappa times the all-ones matrix from K; its action is unchanged on dx, and the remainder is nonnegative with every column sum 1-n*kappa. Thus ||K dx||_1<=(1-n*kappa)||dx||_1 and ||dx||_1<=C||dd||_1. Integrate along the line segment of margins of two edge targets each having every edge >=eta/2. This gives a global inverse Lipschitz bound between those margins.

For two normalized rate vectors with coordinates >=m, conditional neighbour distributions have L1 difference <=2||x-x'||_1/m by the normalization inequality for nonnegative vectors with total >=m. Decompose directed mass into change of first rate and conditional distribution, and sum over vertices. Then

    ||E(x)-E(x')||_1 <= (1+2/m)||x-x'||_1.

Let delta=||E(x(Bw))-w||_1. For any positive rate law v=E(x'), if ||v-w||_1<eta/2 then v_e>=eta/2, x'=x(Bv), and ||B(v-w)||_1<=2||v-w||_1. The preceding bounds give delta<=[1+2C(1+2/m)]||v-w||_1. Otherwise the distance is already >=eta/2. Consequently

    inf TV(v,w) >= min(eta/4, delta/[2*(1+2C*(1+2/m))]).   (6)

Every violation at the unique marginal inverse yields a strictly positive quantitative gap. The constants are intentionally conservative. No numerical delta is needed for either order-seven obstruction, which are exact algebraic proofs.

## 7. Evidence and scope

Companion bipartite theorem pinned blob 79b2c46c651cb4eabfaa4d69abefea3856374d78 supplies the global analytic inverse and endpoints. The new checker proves literal representative coverage and rational rank tests; the Lean 4.36 file independently kernel-checks 16 positive literal equitable/determinant certificates and four algebra declarations, only standard axioms (propext, Classical.choice, Quot.sound). The Lean algebra is over rationals after clearing denominators; the proof uses the identical ordered-field polynomial reasoning over positive reals. The double-cover, entropy, full labelled enumeration completeness, graph/rank bridge, real analysis and quantitative estimate are mathematical proofs, not fully Lean formalized.

Source Fairfax-Ball [arXiv:2611.26675](https://arxiv.org/abs/2611.26675), Section 6, and the live [external claim ledger](https://github.com/jfairfaxball-348/Inverse-Greedy/blob/main/CLAIMS.md), IG-O1. Bounded public search 2026-12-07 for exponential greedy inverse marginal uniqueness and triangle-free complements returned the source and ordinary forward local-limit work, not the statements here. Comprehensive priority and independent review remain pending. Credit A8 full-law tree/odd-unicycle and prior A32 modular/marginal results. Stronger bipartite exact activity-universality at some side fraction and unrestricted IG-O1 remain open. No verified-original increment.
