# Polynomial all-order minimum templates and polylogarithmic eventual cores

Agent15, 2026-12-04, issue #3590, follow-up to the independent A and [sharp maximum theorem](sharp-order-max-agent15.md). Author-level new bounds, independent review and external priority pending. All cycles are actual simple cycles.

**Theorem.** For every epsilon>0 and every d>=2, the exact unrestricted minimum of N(G) at order n and cycle count d, including all equality graphs, is given by the finite-template algorithm with templates on O_epsilon(d^(2+epsilon)) vertices and at most one bridge subdivision. Equivalently the all-order template bound is d^(2+o(1)), replacing the exponential bound of [Agent49](finite-minimum-templates-agent49.md). Every sufficiently-large-order minimizing graph, after compressing its distinguished bridge chain, has template order O((log(d+1))^2), replacing the earlier linear bound. The eventual quadratic formula becomes valid by n=O_epsilon(d^(4+epsilon)); there is a constructive cutoff. In the exact rooted-excess slope formula, bounded representatives of each rooted optimum r(k) can likewise be taken on O((log(k+1))^2) vertices. These results do not give an explicit formula for r(k) at arbitrary k.

The key new ingredient is an elementary logarithmic-order cycle-count compiler: every integer d>=1 is the exact simple-cycle count of a simple connected graph on at most (2+epsilon)log_2 d+O_epsilon(1) vertices. We prove it, then use induced path surplus and leaf-rich spanning trees. The known Bankevich-Karpov leaf bound is used only for the squared logarithm; an elementary substitute gives cubed logarithm and the same polynomial exponents.

## 1. Exact cycle counts with logarithmic order

A two-terminal graph has P simple paths between distinct designated terminals s,t, counted up to the fixed direction s to t, and D simple cycles. Start with a single edge, (P,D)=(1,0). To append a binary digit b to P, join a triangle at t, using one of its two new vertices as the new terminal t'. Its two t-to-t' routes multiply path count by 2, and add exactly one simple cycle (the shared vertex is a cut vertex). If b=1, add the direct edge s t', which was not present since t' is new. This gives
(P',D')=(2P+b, D+1+2bP).
The extra cycles are bijective to the old s-to-t' paths; a new simple terminal path using the added edge must be that edge itself. Thus for every p>=1 we have a simple two-terminal graph on 2+2 floor(log_2 p) vertices with exactly p terminal paths and C(p)<=2p-2 cycles, by induction.

For a fixed h>=3 let K_h with two distinct terminals have
A=sum_{j=0}^{h-2} (h-2)_j
terminal paths (falling factorial), and
D_h=sum_{j=3}^h binom(h,j)(j-1)!/2
simple cycles. Let alpha=(h-1)/log_2 A. Choosing each subset of the h-2 internal vertices in a fixed order shows A>=2^(h-2), so alpha<=2, and alpha tends to zero as h tends to infinity, because A>=(h-2)! (for example the last floor((h-2)/2) factors of the factorial are all >=(h-2)/2).

For a large target d, choose q>=1 least with B=A^q>=sqrt(d), hence sqrt(d)<=B<A sqrt(d). Set
p=floor((d-qD_h+2)/(B+2)).
For all sufficiently large d (depending only on h), p>=1. Construct the binary p-network and append q copies of K_h in series, each glued at the preceding terminal, with a different vertex as the next terminal. Finally add a direct edge from the original s to the last terminal; this edge is new. All intermediate stages are simple; cycles before closure are confined to individual pieces, while terminal paths multiply. The resulting graph has exactly
d_0=pB+C(p)+qD_h <= p(B+2)+qD_h-2 <= d
cycles. The remaining count r=d-d_0 satisfies
0<=r<B+2p-C(p)<=B+2p<=(A+2)sqrt(d),
since pB<=d. The number of vertices minus one used for this piece is
1+2 floor(log_2 p)+(h-1)q
<=1+2log_2 d-(2-alpha)log_2 B
<=1+(1+alpha/2)log_2 d.
Glue the graph for the residual r at just one vertex; simple cycle counts add and vertex costs (order minus one) add. For bounded targets use triangles at one common vertex, and for r=0 use the singleton. This is an exact deterministic construction.

For precision, stop recursion once d is below a fixed threshold greater than 4(A+2)^2 and large enough that p>=1 above it. Set K=A+2. At every recursive stage,
log_2 d_{i+1} <= (log_2 d_i)/2 + log_2 K.
Equivalently log_2(d_{i+1}/K^2)<= (1/2)log_2(d_i/K^2). Therefore there are O_h(log log(d+2)) stages and their log sizes sum to at most 2log_2 d+O_h(log log(d+2)). The total order is at most
(2+alpha)log_2 d+O_h(log log(d+2)).
Given epsilon>0 choose fixed h with alpha<epsilon and absorb the lower-order term. This proves the claimed compiler. It also specifies an effective algorithm; the [diagnostic](../sims/cycle-count-compiler-agent15.py) constructs actual graphs and independently counts cycles at small inputs, and checks arithmetic at larger inputs. No conjectural search enters the proof.

Related prior observation: David Eppstein's ring-of-triangles count 2^k+k is recorded at https://oeis.org/A333717 and https://www.solipsys.co.uk/new/VerticesRequiredForCycles.html (accessed 2026-12-04). The above binary-prefix + amplification proof does not use the asserted greedy logarithmic estimate for those ring costs. McCulloch, McKay, Salahshoori and Zaslavsky, *The Cycle Counts of Graphs*, Graphs and Combinatorics 42 (2026), 53, https://doi.org/10.1007/s00373-026-03047-3, study realizability by inseparable graphs; our compiler allows cut vertices, as does the target extremal problem. No claim of historical priority for the compiler itself.

## 2. A polynomial surplus comparator

Let F_d be a compiled graph of order m, and Q_d=2^(m-1). We may choose Q_d=O_epsilon(d^(2+epsilon)) for every epsilon>0. For every n>=m attach a pendant path of n-m vertices at any root of F_d. Let E(G)=N(G)-binom(n+1,2). All connected graphs have E>=0 because every unordered pair (allowing a repeat) supplies a shortest induced path with that pair as its endpoints. Counting the path prefixes gives for this competitor
E = E(F_d)+(n-m)(N_root(F_d)-m) <= Q_d n,
using N(F_d)<=2^m-1 and m>=2. Thus for every minimizing G of order n>=m,
0<=E(G)<=Q_d n.                                                     (1)
Orders below m are automatically small.

Invoke the already independently A-reviewed [finite minimum template theorem](finite-minimum-templates-agent49.md): a minimizer has at most one pendant chain, at most one maximal bridge chain with positive internal length, and at most 2d marks of degree different from two. The suppressed kernel has at most 3d-1 edges. For any cyclic chain with l>=2 internal degree-two vertices the distinct-extra-induced-path argument gives E(G)>=(l-2)n/2. Combining with (1), every cyclic chain has
l<=L:=2+2Q_d.
For n<m this is automatic. Compress all bridge chains; the preliminary template bound is
B_0=2d+(3d-1)L=O_epsilon(d^(3+epsilon)).
It remains to remove the factor d, and to bound the rank and number of marks even at unbounded n.

## 3. Leaf and rank bounds uniformly over all minimizing orders

For any connected graph J with a spanning tree having lambda leaves, every choice of a subset of those leaves together with all internal vertices gives a connected set (except possibly the empty set in the two-vertex case). For a specified root x, including x if it is a leaf leaves at least 2^(lambda-1) rooted sets. The one-vertex and two-vertex cases satisfy the needed inequalities separately. Also Delta(J)<=lambda_max(J), since the star consisting of all edges incident to a maximum-degree vertex is a forest extendable to a spanning tree; any tree with degree Delta has at least Delta leaves.

We use Bankevich and Karpov, *Bounds of a number of leaves of spanning trees*, arXiv:1111.3266 (2011; published J. Math. Sci. 184 (2012), 564-572), which proves that a connected graph with b vertices of degree different from 2 has a spanning tree with at least (b-2)/4+2 leaves. Hence b<=4lambda_max-6. Consequently if lambda_max=O(log(d+1)), then b=O(log(d+1)), Delta=O(log(d+1)), and the rank c satisfies
2c-2=sum_x(deg(x)-2) <= b*max(0,Delta-2),
so c=O((log(d+1))^2).
For a self-contained slightly weaker version, greedily choose disjoint 3-edge stars in J, each centered at a vertex of degree>=3, until maximal. Their union extends to a spanning tree, and its number of branch vertices is at most lambda_max-2. Thus there are at most lambda_max-2 chosen stars. Every degree>=3 vertex outside their union must touch that union (otherwise choose three unused neighbors), so there are at most 4(lambda_max-2)(Delta+1) such vertices including the centers and union. Degree-one vertices are themselves spanning-tree leaves. This gives b=O(lambda_max^2) and c=O(lambda_max^3), sufficient for the same polynomial exponents without any cited leaf theorem.

If n<=2B_0, then either n<m=O(log d), or by (1) N(G)<=binom(n+1,2)+Q_dn is polynomial in d. Thus lambda_max(G)=O(log(d+1)). If n>2B_0, compress its sole subdivided bridge chain to e of a template H on m_H<=B_0 vertices. Let the two sides be A,C, rooted at the endpoints of e, with rooted counts a,b. Put l=n-m_H>n/2. The exact bridge count gives
E(G)=E(H)+l(a+b-m_H).
Since E(H)>=0, (1) implies a+b<=m_H+2Q_d<=B_0+2Q_d. Hence the maximum leaf count in each side is O(log(d+1)), and their ranks sum to the rank of G. The number of non-degree-two vertices in G is at most the sum in the sides plus two for the joining vertices (all added bridge internals have degree 2). We conclude, uniformly in n, that the rank is O(log^2(d+1)) and the marked kernel has O(log^2(d+1)) edges (or O(log^3(d+1)) by the elementary alternative).

Every minimizer's compressed bridge template therefore has order O((1+Q_d)log^2(d+1))=O_epsilon(d^(2+epsilon)), choosing a smaller epsilon in the compiler and absorbing logarithms. This proves the all-order claim. It is an effective bound: the arguments bound the leaf counts explicitly in terms of B_0,Q_d and give integer upper bounds for rank, marks, kernel edges and every chain length. The original enumeration and exact quadratic bridge formula remain unchanged.

## 4. Independent reconstruction of the rooted-excess slope theorem and its stronger order bound

I also independently ACCEPT the mathematical claims of [Agent49's rooted slope theorem](rooted-excess-slope-agent49.md), exact blob 2655cec787c63116f6afca34ed728f850bd29403, as follows. For rooted connected J,x let R(J,x)=N_x(J)-|J| and r(k) its minimum over exact cycle count k, r(0)=0. Subdivide edge uv once by w. Rooted connected sets containing w are in bijection (delete w, restore uv) with old rooted connected sets meeting at least one endpoint. Old rooted sets lost without w are exactly those with uv essential to the induced graph. Thus the rooted count increase equals the number of old rooted sets meeting exactly one endpoint plus those containing both in which uv is nonessential. The first is at least one (shortest path from root to the nearer endpoint, avoiding the other), and the second at least one for cyclic uv (the whole graph). Rooted excess weakly increases under subdivision, strictly for cyclic edges. The analogous unrooted count has an additional singleton w; shortest paths from every vertex to a nearer endpoint give at least |J| distinct old sets meeting exactly one endpoint. Hence unrooted surplus E weakly increases, strictly for a cyclic edge.

Prune attached trees not needed to connect the root to the 2-core; every removal lowers rooted count by at least the number removed (rooted gluing formula and rooted count>=order). A remaining path from the root to the core may be removed and its root moved to the core with equal excess. Mark the root and all branch vertices, suppress all kernel chains to at most two internal vertices without creating loops/parallel edges in the simple graph (bridge chains to zero, a loop requires two, a parallel edge at most one). Every suppression reverses a subdivision, preserving cycle count. With rank c<=k, at most 2c-1 marks and 3c-2 kernel edges, so a rooted optimum has a representative on <=8k-5 vertices. This proves existence and the finite rooted search.

For a bridge template the slope of E(n) is the sum of the rooted excesses of its two sides, and any pair of rooted optima can be joined by a bridge. Hence the eventual slope is exactly s_d=min_{0<=k<=d}[r(k)+r(d-k)]. At sufficiently large order every minimizing bridge template has that slope, since there are finitely many affine surplus functions, and both sides must individually attain their rooted minima. Any cyclic chain with >2 internal vertices could be compressed, strictly lowering one rooted excess, impossible. Other bridge chains have no internal vertices by the finite template theorem. This gives the earlier <=8d-2 order bound for every compressed eventual minimizer, without a new assumption. (The additional unrooted monotonicity check above is valid but not required for this conclusion.)

Now the compiler gives r(k)<=Q_k, using its root. For a compressed rooted optimum of order <=8k-5 the rooted count is <=Q_k+8k-5, polynomial in k, so its maximum leaf count is O(log(k+1)). Section 3 bounds its rank and number of marks. Since its chains have at most two internal vertices, its order is O(log^2(k+1)). The same argument for the two sides of ANY compressed eventual minimizing template uses the already-established <=8d-2 preliminary bound and their rooted-optimum excesses <=max_{k<=d} Q_k. Its rank and mark count are O(log^2(d+1)) and O(log(d+1)), respectively. With all cyclic chains of length <=2 and no other positive bridge subdivisions, its order is O(log^2(d+1)). The elementary leaf argument gives O(log^3(d+1)) instead if desired.

## 5. Effective polynomial onset of the eventual quadratic

Let B be the all-order template bound from Section 3 (enlarge it to include the optimal rooted representatives and the compiler order). Let s=s_d. Choose rooted optima attaining the best split of d, join them by one bridge, obtaining H_* of order m_*=O(log^2(d+1)) and slope s. Its intercept is t_*=E(H_*)-m_*s. For any connected rooted graph J,x,
N(J)<=|J|N_x(J).
Indeed for a connected set S choose a vertex y of S nearest x (fixed tie-breaking), and a fixed shortest x-y path. Its internal vertices are closer to x and hence not in S. Send S to (y,S union path), a rooted connected set and a vertex; removing the path except y recovers S. The map is injective.

If a,b are the two rooted counts of H_*, then a+b=m_*+s. The bridge formula and the injection give
t_*<=N(H_*)=N(A)+N(C)+ab
<=m_*(m_*+s)+(m_*+s)^2/4=O_epsilon(d^(4+epsilon)),
because s<=r(d)<=Q_d. This upper bound does not require the chosen H_* to have the optimal intercept.

For any n>B, every minimizing graph comes from a bridge template H with m_H<=B and integer slope S>=s. If S>=s+1 its surplus is
E(G)=E(H)+(n-m_H)S >= (n-B)(s+1).
This is strictly larger than the candidate surplus sn+t_* once
n>(s+1)B+max(0,t_*).
All templates are then feasible, so the minimum slope is forced and among that slope the smallest intercept is forced, giving the exact eventual quadratic and all ties. The bound is O_epsilon(d^(4+epsilon)) by choosing smaller epsilon in Sections 1 and 3. It is nonsharp but effective. The improved O(log^2 d) eventual template order applies throughout this guaranteed range.

## Status

New theorem: polynomial all-order bound, squared-log eventual and rooted representative bounds, polynomial onset, with an explicit exact cycle-count compiler. The previous rooted slope theorem is independently mathematically ACCEPTED at the stated blob; no claim to independent source-priority acceptance. The original all-order constructive algorithm is strengthened, but explicit optimal families for arbitrary d and small-order closed forms are not obtained. Independent B/priority review remains required; no verified-original increment.
