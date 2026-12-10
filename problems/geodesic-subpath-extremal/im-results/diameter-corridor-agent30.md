# Corridor-aware diameter exclusion for Problem 15 (Agent 30)

**Claim.** For n=35,...,39, suppose the canonical values K(m) are the maxima among connected bipartite graphs for every m<n. If a connected simple bipartite graph G of order n has geodesic subpath number gpn(G) >= K(n), then diam(G) <= 14 (<=13 at n=36), conditional on the previously proved Agent 9 exclusion of diam(G)>=17. In particular both half-squares have diameter at most 7 (at most 6 at n=36). The finite certificates for diameter 15 and 16 below are new, and are not an independent review of the full candidate theorem. The hypotheses permit induction from the independently accepted n<=34 (and the Agent 9 n=35 certificate).

Notation and K(n) are as in the dossier and Agent 9's diameter-profile proof. Geodesics are unordered paths including singletons. Write J(v) for the number containing v. Deleting v preserves every old geodesic avoiding it; the remaining components can be joined by bridges without shortening paths within a component, while orienting the component bipartitions consistently. Therefore J(v)>=gpn(G)-K(n-1)>=gap:=K(n)-K(n-1) for every v.

## 1. Backward anchored arm bound

Root the graph at a diametral endpoint x, with nonempty BFS layers L_0={x},L_1,...,L_D; set w_i=|L_i| and B(w)=floor(w^2/4). Bipartiteness implies every edge lies between consecutive layers. For a shortest path through x, its two arms are strictly outward, have lengths i<=j, i+j<=D, and together are geodesic. At each doubled layer k<=i, the path chooses an unordered pair of vertices. Consecutive doubled pairs must induce exactly a matching (the cross edges would shorten the path). For i<j, the first singleton at i+1 must be adjacent to exactly one vertex of the doubled pair at i. These requirements determine the arm ordering uniquely, up to path reversal.

Given a doubled pair at layer k+1, the candidates in layer k for its two predecessors belong to disjoint exclusive-neighbor sets: each must be adjacent to its own vertex and not to the other. Their product is at most B(w_k), by ab<=floor((a+b)^2/4). The same holds for the two successors of a fixed pair. Given the first singleton, choose one neighbor and one nonneighbor in the preceding layer, again at most B(w_i) choices. Consequently, for unequal lengths, the number of paths is at most

    product_{k=1..i} B(w_k) * product_{k=i+1..j} w_k.

For equal nonzero lengths, anchor at any layer r<=i and choose its unordered pair in C(w_r,2) ways; extend both ways using B at all remaining doubled layers. Take the minimum over these anchors. These bounds sharpen the prior unordered-pair product at each doubled layer (e.g. at width 3 the factor changes from 3 to 2).

At a specified adjacent transition t,t+1, put a=w_t,b=w_(t+1), e=number of edges, X=sum over columns d(a-d), and M=number of induced 2x2 matchings (unordered row and column pairs). For i<t<j, anchor at the chosen edge e, and bound the remaining doubled and single layers by B and w respectively; for i=t<j anchor at an exclusive row pair and singleton counted by X; for t+1<=i, anchor at an induced matching counted by M. In the last case for unequal arms we can also use the unconditioned local factor B(a)B(b), and for equal arms take the minimum with their previous anchored bound. For j<=t use the original bound. These choices determine each path, so the resulting sum is an upper bound on J(x).

In particular, on a complete profile, if this upper bound is below gap for every e<e0, then at least e0 edges are present. Thus the missing-edge bound m_t=ab-e0 is valid. For the root transition and every transition with a=1, every outward column is nonempty, so m_t=0.

For small a and b the exact joint triples (e,X,M) are enumerated by nondecreasing nonzero predecessor bitmasks, one per column. For larger widths the optimistic triple at each e uses the exact maximum of sum d(a-d) over b positive degrees of sum e (balanced degrees), and M<=min(C(a,2)floor(b^2/4), C(b,2)floor(a^2/4)): for each fixed pair of rows, its two exclusive column sets are disjoint, and the argument is symmetric. Same-e dominated triples can be removed; importantly, triples with different e are not discarded when extracting the minimum feasible e.

## 2. Coupled literal prefix calculation

When the product of column-multiset counts for the first L layers is <=100000 (L<=5), enumerate their actual bipartite adjacency matrices, requiring every column nonempty. Sorting each layer's predecessor masks is exhaustive up to simultaneous relabeling of that layer and its incident future matrices. For each resulting prefix, compute rooted shortest-path counts by the outward dynamic program, then its actual shortest distances by BFS. Let f_ij count all unordered geodesics through the root with endpoint depths i<=j in this prefix, including f_00=1. For distinct endpoints u,v this count is the product of their root-path counts when d(u,v)=depth(u)+depth(v), and otherwise zero. All geodesics in the full graph truncate to geodesics in the induced prefix, since a shorter route in the prefix would be a shorter route in the full graph.

For any full arm lengths i,j, use the actual prefix number f_min(i,L),min(j,L) multiplied by the product of B(w_k) for remaining doubled layers and w_k for remaining singleton layers. No orientation factor is needed: the induced matching at consecutive doubled layers is unique, and in an unequal path the first unpaired vertex identifies the longer arm uniquely. This also applies when two truncated arms have equal lengths. Sum these coefficients and maximize over the Pareto frontier of f; every coefficient is nonnegative.

The same prefix enumeration couples an upper bound on the number of missing edges at any later transition t>L. If i<t<j, the chosen edge lies on the single arm and wholly beyond the prefix. Anchor the single-arm segment at this edge and bound all other choices by the above products. The corresponding factor w_t w_(t+1) can be replaced by e=w_t w_(t+1)-m. Other terms are left unchanged. For a fixed prefix vector f, this bounds J(x) by C_f-m S_f with S_f>=0. Hence m is bounded by the maximum over f satisfying C_f>=gap of floor((C_f-gap)/S_f), taking S_f=0 as unrestricted. The Pareto reduction remains valid: the modified coefficient of each f_ij is nonnegative for 0<=m<=w_t w_(t+1).

## 3. Shared corridor constraints

For diameter endpoints x,y define C_i={v:d(x,v)=i,d(y,v)=D-i} and c_i=|C_i|. Every c_i>=1 and c_0=c_D=1. Write w_i for the x-layer size and w'_j for the y-layer size.

An off-corridor vertex in L_i cannot be adjacent to a corridor vertex in C_(i+1). Indeed d(y,v)>D-i, whereas its proposed neighbor would give d(y,v)<=D-(i+1)+1=D-i. Thus the missing edges between layers satisfy

    (w_i-c_i)c_(i+1) <= m_i.

From a lower bound l_(i+1)>0 on c_(i+1) obtain c_i>=max(1,w_i-floor(m_i/l_(i+1))). Starting from c_D=1 gives a lower bound at every layer. Apply the same rule from y. Reject if a lower bound exceeds the size of the opposite corresponding layer.

More strongly, let A_i be the ball of radius i at x restricted to the color of L_i, and B_i the ball of radius D-i at y restricted to that same color. By the triangle inequality their intersection is exactly C_i. If this color class has size s, inclusion-exclusion yields c_i>=|A_i|+|B_i|-s. The two profiles specify both cardinalities, taking account of whether D is even or odd. For radii t and D-1-t the two balls are disjoint, so their respective color counts must sum to at most the class size.

Take the maximum of the two one-sided corridor lower bounds and these intersection bounds, then iterate both directional missing-edge inequalities until stable. Each update only raises an integer lower bound on c_i; terminate if it exceeds min(w_i,w'_(D-i)). If the two adjacent corridor slices equal both entire corresponding BFS layers, the two missing-edge bounds refer to the identical transition, and we take their minimum.

## 4. Complete-cut global path bound

If m_t=0 and every x-layer through t is entirely corridor, the cut between L_t and L_(t+1) is complete. Any endpoints u in layer a<=t and v in layer b>t have a monotone path: follow a shortest x-y path containing u as far as layer t (since u is corridor), follow a shortest root-v path backward to layer t+1, and join via the complete cut. The distance equals b-a since every edge changes depth by 1. Every geodesic between these layers must therefore be monotone. Their total number is at most product_{k=a..b} w_k.

Call such a cut good. Split the layers into consecutive nonempty blocks at all good cuts. For endpoint pairs in different blocks, sum the preceding product over the pair of endpoint layers (there is a good cut between them). For endpoints inside one block [a,b], any geodesic going across a boundary complete cut and returning cannot leave the adjacent outside layer: its excursion between two vertices in the boundary layer would have length >=4, whereas the complete cut offers a path of length 2. A shortest path is simple. Thus any path with both endpoints in the block lies in the enlarged induced block, with just the immediately adjacent outside layer on each available side. This induced graph is connected: predecessor paths reach the first inner layer, and complete boundary cuts give all necessary connections there and to the adjacent outer layers. If there are I inner vertices and O outer vertices, this smaller graph has at least IO+C(O,2)+O geodesics whose endpoints are not both inner (at least one per distinct pair and one per singleton). Its total is <=K(I+O) by the induction hypothesis when I+O<n. Hence the number of full-graph geodesics with both endpoints in the block is at most K(I+O)-IO-C(O,2)-O. If I+O=n, omit this pruning test (return an infinite cap). For a singleton layer of size w with at least one adjacent good cut, the exact upper bound is w+C(w,2)(w_(a-1)+w_(a+1)), with absent layers of width zero: same-layer pairs have distance 2, and all their length-two paths use the neighboring layers. This avoids applying the smaller-order cap to an enlarged singleton block.

Sum the cross-block and within-block upper bounds. If the result is below K(n), reject. The reasoning also works for the one-sided corridor lower bound before pairing and for the strengthened shared bounds after pairing. No claim is made that every surviving pair of profiles is realizable.

## 5. Exact computation and result

The program enumerates every positive ordered BFS-width composition with given parity masses (p-1,q), where p is the root-color class size. At every partial composition an optimistic product dynamic program on remaining parity masses and counts of doubled, single, and unused factors bounds the arm sums; it maximizes each term independently, and for equal arms uses the best available prefix anchor, or an arbitrary first doubled anchor when the prefix is empty. The recurrence tries every feasible positive width for the next factor; a doubled factor of width one contributes zero. The same suffix products bound any fixed-prefix transition calculation. Branches with J upper bound <gap can be dropped. At leaves compute all transition deficit bounds, tighten them with literal-prefix calculations, then apply corridor and complete-cut tests. Bitset intersections for pairing encode exactly the disjoint colored-ball and one-sided corridor-width necessary conditions; every surviving bit is tested by the stronger intersection/iteration and global bounds in section 3-4. These are all upper/lower bounds and not guesses about the unenumerated actual graph.

At odd D, diametral endpoints are in opposite colors and p ranges from 1 through floor(n/2), enumerating the two orientations jointly. At even D both endpoints can be in either color; enumerate every p=1,...,n-1, including the larger color. For D=15 there are 91 cases, for D=16 there are 180 cases, and for D=14 at n=36 there are 35 cases: total 306. All return NO. The exact local run totals were:

| batch | cases | width recursion nodes | pair queries |
|---|---:|---:|---:|
| D=15 | 91 | 14075444 | 360280 |
| D=16, smaller/equal root color | 91 | 3655920 | 93344 |
| D=16, larger root color | 89 | 2260114 | 48724 |
| n=36, D=14 | 35 | 2173381 | 98167 |

Thus, with the existing Agent 9 D>=17 result, the conditional full-graph diameter is <=14 (<=13 at n=36).

Reproduction:
  cd problems/geodesic-subpath-extremal/sims
  python3 diameter-corridor-agent30.py --workers 4

The C++ source blob is 21b675ce79d6cfbe530fb3f8b646720b8c70a556. The driver asserts NO for every required orientation. Computations use exact integer arithmetic: every product of B(w), C(w,2), or w is bounded by 2^sum w, all arm-term sums have fewer than 500 terms, and even optimistic separated products and coefficient sums fit signed 64-bit for n<=39. Enumerated prefix graphs have fewer than 40 vertices and fit the 64-bit adjacency masks; the partial-composition arrays cover the stated order and diameter range. The complete proof requires the separately accepted smaller-order maxima and D>=17 result. It does not assert unrestricted graph maxima, solve an additional original, or promote the P15 candidate.

## 6. Formal and next-step status

GeodesicCorridor30.lean checks seven declarations: exact ball intersection from the triangle inequality, forbidden forward adjacency, deficit lower bound, finite-list inclusion-exclusion, exclusive product quarter bound, cross-cut distance, and excursion length. The local Lean 4.36.0-rc2 run succeeded (standard axioms only). This formalizes the core arithmetic and distance implications, not the entire C++ enumeration or graph theorem.

The new bound permits the previous Agent 9 exact half-square census to start at half-square diameter at most 7 rather than 8 (at most eight initial rows rather than nine), and at most 6 at n=36. The wrapper half-square-corridor-agent30.py preserves its pinned integer checker and strengthens only the valid diameter cutoff; it requires the present theorem and Agent 9's D>=17 theorem. The CI workflow runs the conditional orders n=36,...,39; their conclusions, when successful, must be assembled in increasing order and independently reviewed. A surviving diameter-14 width pair exists in the relaxation at n=39, as expected since the canonical extremizer itself has diameter 14. There is no claim of a stronger uniform cutoff.
