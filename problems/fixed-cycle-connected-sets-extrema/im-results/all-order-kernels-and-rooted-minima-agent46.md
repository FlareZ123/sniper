# All-order finite kernels and sharp eventual minimum coefficients

Agent 46, 2026-12-04. Companion strengthening of [finite-templates-and-greedy-agent46.md](finite-templates-and-greedy-agent46.md). Independent A/B review and scoped priority pending. The problem is Dossou-Olory, arXiv:1812.02422v2 §4 second question, restated as open outside known cases in arXiv:2612.02504v1. Count d>1 simple undirected cycles, not cyclomatic number. Write N(G) for nonempty connected induced vertex sets, h_r(G) for those containing r, and h_{r,u}(G) for those containing both r,u. The previous companion's eventual maximum is unchanged. This work removes arbitrary-order brute-force exceptions from the constructive characterization, gives an O(d)-vertex kernel for every extremizer at every order, and improves the eventual minimum to cores of total order at most 2d+2. No verified-count increment.

## 1. Every minimum has at most one leaf

In a connected graph with a cycle, each leaf begins a maximal pendant path whose other endpoint is the first vertex of degree at least three. Two such paths are disjoint except possibly their endpoints. Remove the paths, keeping their endpoints u,v, to obtain connected H with the same d cycles. Let a,b>0 denote the numbers of removed vertices.

If u=v, the original count minus the count after replacing both paths by a single length-(a+b) pendant path at u is
ab(h_u(H)-1)>0.
Indeed sets avoiding H contribute binom(a+1,2)+binom(b+1,2), while a connected set of H through u has (a+1)(b+1) extension choices; the single path instead contributes binom(a+b+1,2) and a+b+1 choices. H contains a cycle, so h_u(H)>1.

If u != v, the original count is
N(H)+binom(a+1,2)+binom(b+1,2)+a h_u(H)+b h_v(H)+ab h_{u,v}(H).
Without loss h_u(H)<=h_v(H). Concentrate both paths at u. The old minus new count is
b(h_v(H)-h_u(H))+ab(h_{u,v}(H)-1)>0.
For the strict inequality, a shortest u-v path gives a connected set containing u,v different from all of V(H): if a shortest path uses every vertex, then no chord is possible and H is itself a path, contradicting a cycle. Thus h_{u,v}(H)>=2.

Both moves preserve simplicity, order, and exact simple-cycle count. A minimum cannot have two leaves.

## 2. A finite kernel characterization for every admissible order

For connected G with d>1, let c=|E|-|V|+1. A spanning tree yields c distinct fundamental cycles, so 1<=c<=d. Let ell be the leaf count. The degree identity gives
sum_{deg(v)>=3}(deg(v)-2)=2c-2+ell.
If G is a minimum, ell<=1 by Section 1. Suppressing maximal degree-two segments gives a connected multigraph K with
k=|V(K)|<=2c-2+2ell<=2d,
e=|E(K)|=k+c-1<=3d-1.
There is at least one kernel vertex, since d>1 excludes a pure cycle. Loops are counted twice in degree. K has at most one degree-one vertex and all other vertices have degree at least three. Conversely every expansion of such a kernel with the correct d cycles and simple-graph length constraints is admissible. A loop expands to a cycle through its base vertex; parallel edges expand to internally disjoint paths. Each cycle of G corresponds to one cycle of K, counting a loop as a cycle and each pair of distinct parallel edges as a two-edge cycle. Thus the cycle count is independent of valid lengths.

For a maximum, the two-cut reattachment lemma in Section 6 of the previous companion applies at every order: there is at most one cut vertex. All leaves are incident to it, and deleting the p leaves leaves connected H of minimum degree at least two with the same d cycles. Mark their common neighbor r (if p=0, choose any vertex). Suppress all degree-two vertices except r. The resulting kernel has k<=2c-1<=2d-1, e<=3d-2, with every vertex of degree at least three except possibly the marked degree-two vertex. Every maximum is in the family of such expansions with p leaves at the mark. It is harmless for the enumeration to contain other admissible graphs as well.

Here is an explicit counting polynomial. For each kernel edge e, let t_e be the number of interior vertices, and b_e=t_e(t_e+1)/2. Require t_e>=0 for nonloops, t_e>=2 for loops, and at most one edge with t_e=0 in each parallel class of nonloops. Then the expansion is simple and has k+sum_e t_e vertices. For nonempty W subset of V(K), let E(W) be the nonloop edges with both endpoints in W, delta(W) the edges with exactly one endpoint in W, and L(W) the loops based in W. Define
P_W(t) =
[product_{e in delta(W)}(t_e+1)]
[product_{e in L(W)}(1+b_e)]
[sum_{F subset E(W), (W,F) connected} product_{e in E(W)\F} b_e].
A singleton W is connected even if F is empty. Then
N(G)=sum_e b_e + sum_{nonempty W} P_W(t),
h_r(G)=sum_{W containing r} P_W(t) for a marked kernel vertex r.

Proof: sets not meeting a kernel vertex are intervals in one edge interior. For a set meeting exactly the base vertices W, an edge with no present endpoint has no selected interior. With exactly one present endpoint it has a prefix of t_e+1 possible lengths. With both distinct endpoints present, its interior is either complete (joins them, one choice) or consists of two prefixes with at least one omitted interior vertex (b_e choices). The full nonloop edges must connect W, exactly the condition on F. A loop whose base is present has the same full or separated-prefix choices, all attached to its base. These options are independent, exhaust precisely the connected induced sets, and count each once. Direct edges have b_e=0 and so must be full if both endpoints are selected.

The all-order minimum is obtained by enumerating the finite minimum-kernel list (k<=2d, e<=3d-1, d cycles), assigning valid nonnegative lengths with sum t_e=n-k, and minimizing this polynomial. The all-order maximum uses the finite marked-kernel list (k<=2d-1, e<=3d-2, d cycles), with sum t_e+p=n-k, and maximizes
N(H)+(2^p-1)h_r(H)+p.
Indeed each core-connected set containing r has 2^p leaf-subset choices, while leaf-only connected sets are singletons. Output every expansion attaining the extremal value, up to isomorphism. If there are no feasible lengths, the class is empty. Every extremizer is included by the proved reductions; every enumerated graph is admissible, so this is an iff characterization at every order, not a search over arbitrary n-vertex graphs. The kernel lists and polynomial expressions depend only on d. The length enumeration is O_d(n^(3d-2)) assignments for either minimum or maximum (stars-and-bars; for maximum add one p variable); arithmetic and the size of output descriptions are polynomial in n for fixed d. The previous single-long-bridge concavity lemma further restricts minimum lengths but is not needed for this theorem.

## 3. Rooted surplus reductions

For a rooted connected graph (G,r) of order m, define
h=h_r(G), e=h-m, p=N(G)-m(m+1)/2, q=p-m e.
Always e>=0, p>=0: a spanning tree supplies a distinct path from r to each vertex, and one connected set for each unordered endpoint pair plus the m singletons. Also q<=0. To prove this, choose a fixed shortest path P_v from r to each v. Each connected set S maps injectively to (S union P_v,v), where v is a vertex of S of least distance from r (break ties by fixed vertex order). P_v without v is disjoint from S, so S is recovered by deletion. The rooted sets P_w are m distinct sets; the number of pairs with first coordinate among them is at most sum_w |P_w|<=m(m+1)/2 (order vertices by distance, each distance at most its index minus one). The remaining h-m=e rooted sets contribute at most m e pairs. This proves q<=0.

Stripping a root leaf and making its neighbor the root changes h by -1, m by -1, and N by -h (old rooted count); equivalently appending a new root leaf changes h by +1, m by +1, and N by old h+1. Consequently e and q are invariant under root-stem extension or stripping. If the stripped graph is not a singleton, root degree is at least two. A spanning tree can be chosen to contain two incident root edges. In that tree the root has at least two branches of sizes s_i>0 summing to m-1. Its rooted count is at least product_i(1+s_i)>=m+(m-2): for any two groups of positive branch sizes with sums a,b, the cross term ab>=a+b-1=m-2. Therefore e>=m-2. This bound also holds trivially for a singleton.

For a fixed simple-cycle count j>=0, let e_j be the minimum e over all rooted connected simple graphs with j cycles. Existence follows from well-ordering of nonnegative integers and e.g. a chain of j triangles (singleton for j=0). Let q_j be the least q among graphs attaining e_j. Root-stem stripping leaves m<=e_j+2, so the minimum q_j exists and is attained by a finite graph. We next obtain a much smaller bound on these reduced rooted graphs.

### 3.1 No bridge after stripping the stem

Suppose uv is a bridge, G1 on the root side with u, and G2 on the other side with v. Contract uv, identifying u,v. The old rooted count minus the new rooted count is h_{r,u}(G1): old contributions from G2 rooted at v are h_{r,u}(G1)h_v(G2), new contributions subtract exactly h_{r,u}(G1). The order drops by one. Thus e strictly decreases unless h_{r,u}(G1)=1. In that exceptional case G1 is the simple path from r to u (the shortest path and whole graph must be the same set; no chord possible), including the singleton case. Then r has degree one in G. Once the root stem is stripped, this cannot occur. Contracting a bridge preserves every simple cycle. Therefore a stripped e_j-minimizer is bridgeless.

### 3.2 At most two incident blocks at a cut vertex, and root not a cut vertex

At a cut vertex v with at least two branches away from the root (or any two if v=r), denote those rooted branches L,R by h_v(L)=l>=2, h_v(R)=z>=2. Choose w in L other than v and reattach R at w instead of v. The number of rooted sets of the combined two branches through v changes from l z to l+h_{v,w}(L)(z-1), strictly smaller because h_{v,w}(L)<=l-1. For the entire graph, the positive factor h_{r,v} of the remaining root-side graph multiplies this strict decrease. The order and cycle count are unchanged (blocks are only reattached). Thus an e_j-minimizer has no such pair of branches. In a bridgeless graph each block is cyclic, and each cut vertex belongs to exactly two blocks; the root is not a cut vertex. This does not forbid a block node having several cut vertices in the block-cut tree.

### 3.3 Cyclic blocks have no suppressible degree-two vertex

Let B be a cyclic block and v a degree-two vertex inside B whose neighbors a,b in B are nonadjacent. Contract av in the whole graph. This suppresses v in B (replacing a-v-b by a-b) and transfers any attachments at v to a; no duplicate edge is created because external branches intersect B only at their attachment. The resulting graph H is simple, connected, and has exactly the same simple cycles, by the subdivision bijection in B and unchanged attached blocks.

First suppose v has no attached branches and r!=v. Each rooted connected set S of H yields a rooted connected set in G: use S if connected without ab, otherwise S union {v}. There is at least one extra choice for a rooted S containing exactly one of a,b (take a shortest path from r to the nearer endpoint, ties arbitrary), and another extra choice for S=V(H) since ab is nonbridge and H-ab connected. Both extras are obtained by including v in a set previously counted without it. Thus h_r(G)>=h_r(H)+2, so e decreases strictly. If r=v, map rooted sets of H at a to S union {v} in G; the extra sets {v} and {v,b} show h_v(G)>=h_a(H)+2.

With attachments at v, let A be their union with v, and G0 the rest (including B and v). If r is in G0 outside v, the overall rooted count is h_r(G0)+(h_v(A)-1)h_{r,v}(G0). Besides the preceding strict decrease in h_r(G0), we have h_{r,v}(G0)>=h_{r,a}(H0) by sending any rooted set in H0 containing a to its union with v. Thus the total rooted count drops by at least two. If r is in A, the overall rooted count is h_r(A)+(h_v(G0)-1)h_{r,v}(A); after contraction the rooted count in A is unchanged (rename v to a), while h_v(G0)>=h_a(H0)+2. The same proof covers r=v by treating it as belonging to A. In all cases e strictly decreases. Hence every cyclic block of a stripped e_j-minimizer has adjacent neighbors at each vertex of block-degree two.

## 4. A linear bound on the reduced rooted cores and their enumeration

A cyclic block satisfying Section 3.3 is either a triangle, or the simple expansion of a loopless multigraph K_B with minimum degree >=3, in which every parallel class consists of one direct edge plus paths of length two for all other edges. Indeed suppress maximal degree-two paths; a loop at a high-degree vertex would contradict 2-connectivity, a path of length >=3 would contain a degree-two vertex with nonadjacent neighbors, and any path of length two requires its endpoint edge to be present. The support simple graph is 2-connected if k>=3; k=2 is permitted with multiplicity >=3. Let c_B be its cyclomatic number. If k>=3, e_B=k+c_B-1<=3c_B-3, and the support has at least k distinct edges, so |V(B)|=k+e_B-(#support edges)<=3c_B-3. If k=2, |V(B)|=c_B+2. A nontriangle has c_B>=2.

We use the elementary bound d_B>=c_B(c_B+1)/2 for a 2-connected graph B. A 2-connected graph with cyclomatic rank c has at least c+1 simple paths between any specified distinct vertices s,t. Start an open ear decomposition with a cycle through s,t (existence by 2-connectivity). Each added ear increases rank by one and supplies a new s-t path: the old graph is 2-connected, so two vertex-disjoint links join {s,t} to the two distinct ear endpoints, possibly using trivial links if they overlap (two-set Menger); their concatenation with the ear is a simple path. Initially the cycle has two paths. This proves the path bound. Applying it when each ear is added, the new ear makes at least c+1 new simple cycles when the old rank is c, by combining it with the old endpoint paths. Starting with rank one and one cycle gives the stated triangular lower bound. Open ear decomposition and two-set Menger are standard elementary 2-connectivity theorems; no conjectural input.

For c_B>=2,
|V(B)|-1<=max(c_B+1,3c_B-4)<=c_B(c_B+1)/2<=d_B.
For a triangle, |V(B)|-1=2=2d_B. In a bridgeless connected block tree, the sum of |V(B)|-1 equals the total order minus one, and cycle counts add across blocks. Thus every stripped e_j-minimizer has order at most 2j+1 (singleton for j=0). This is a linear bound, not the much larger bound obtained from the initial longest-bridge theorem.

Exact enumeration for fixed j: enumerate all nontriangle multigraph kernels of rank c_B with c_B(c_B+1)/2<=j, at most 2c_B-2 vertices and 3c_B-3 edges, support 2-connected (or k=2); expand each parallel class as above, and retain actual simple-cycle count <=j. Include the triangle. Enumerate rooted trees of these blocks: the initial block contains a root r, and each vertex other than r may have at most one child rooted block tree attached there. Use total cycle budget j. This enumerates every possible reduced e_j-minimizer by Sections 3.1-3.3. All enumerated graphs are admissible, so the least e and, among equal e, least q give exactly e_j,q_j. Preserve all tied structures if all equality cases are desired.

For efficient DP, a rooted child has profile (m,h,N). At each vertex v of root block B, child profiles (m_v,h_v,N_v) are attached, using (1,1,1) for no child. With W ranging over nonempty connected vertex subsets of B,
m=|B|+sum_v(m_v-1),
h=sum_{W containing r} product_{v in W} h_v,
N=sum_W product_{v in W} h_v + sum_v(N_v-h_v).
The first two sums count all sets meeting B; the last counts sets lying entirely in a child away from its attachment. This is exact. A child profile with no larger e and no larger h than another of the same cycle budget, one strict, can replace it to strictly decrease parent e: the coefficient of h_v in the parent's rooted sum is at least two, since root and v are distinct vertices in a cyclic block and there are at least two connected sets of B containing both. The change in parent e is Delta e+(C-1)Delta h for integer C>=2. Thus retain only Pareto-minimal (e,h) for children. Among identical (e,h), m is fixed and only smallest N need be retained, because it improves the final q with no change in any rooted count. At the top level, take minimum e then q among all generated profiles, not merely Pareto children: an equal-e larger-h top-level profile might have different q. This yields exact coefficients; for all equality structures retain all shapes of equal retained profiles.

## 5. Exact eventual quadratic and all minimizing graphs

For d>1 let
s=min_{i+j=d}(e_i+e_j),
b=min_{i+j=d, e_i+e_j=s}(q_i+q_j+e_i e_j).
These are computable using Section 4. In any graph formed by joining rooted H1,H2 by a path with t internal vertices, let e_i',q_i' be their actual surplus/intercept invariants and m_i their orders. For n=m_1+m_2+t, the exact count (by the bridge formula in the first companion) is
N(G)=n(n+1)/2+n(e_1'+e_2')+q_1'+q_2'+e_1'e_2'.
The cycle count is the sum of the two rooted sides' counts. The optimal rooted cores for s,b have total order <=2d+2. Thus the candidate value n(n+1)/2+sn+b is attainable at every n>=2d+2. Since q_i<=0, b<=s^2/4. Also s>0: a graph with a cycle cannot have e=0, since after stripping its root stem the root has degree at least two and its order >=3.

Here is a concrete eventual cutoff depending only on the exact s and d. Put E=3d-1 and
T=max(2d+2, s, 16sE^2, ceil(4sE+3s+2+5s^2/4)).
For n>T, let G be a minimum. Its excess p(G)=N(G)-n(n+1)/2 <=sn+b<=2sn. Section 2 yields a kernel with <=E edges, so its longest segment has length L>=n/E, counting edges. If that segment is cyclic, it lies on a cycle of length g>=L. A spanning tree containing that cycle minus an edge has at least (g-1)(g-2)/2 fewer connected sets on those cycle vertices, since a cycle has g(g-1)+1 connected sets and its spanning path has g(g+1)/2. The tree itself has at least n(n+1)/2 connected sets. Thus p(G)>=g^2/8 for g>=4. Here L>=4 by the cutoff, and p(G)<=2sn forces n<=16sE^2, a contradiction. So the longest segment is a bridge path.

Split at this bridge path, and strip each side's root stem into the path until each root has degree >=2 or is singleton. Let a=e_1'+e_2', m=m_1+m_2. The number t of interior vertices is at least L-1>=n/(2E). By the bridge formula, the excess is at least t a (all other surplus terms p_i, m_1 e_2', m_2 e_1', e_1'e_2' nonnegative). Hence a<=4sE. Also a>=s by definition. Root-stem stripping gives m_i<=e_i'+2; since p_i>=0, q_i'>=-(e_i'+2)e_i'. Consequently the intercept q_1'+q_2'+e_1'e_2'>=-a(a+2). If a>=s+1, the difference between G and the candidate is at least
n(a-s)-a(a+2)-s^2/4.
It is strictly positive because
[a(a+2)+s^2/4]/(a-s)
= a+s+2+[s(s+2)+s^2/4]/(a-s)
<=4sE+3s+2+5s^2/4<n.
Contradiction. Thus a=s. Both side surpluses must be their individual minima, and the split attains s. The intercept is at least b, with equality only if both q values are individually minimum and the split attains b as well.

Therefore for every n>T,
**min N(G)=n(n+1)/2+s n+b**, and all minimizers are exactly the graphs formed by joining two individually optimal stripped rooted cores for a split attaining (s,b) by the unique path of the necessary length. In particular all their bridge edges lie on that single path and the two cores have total order <=2d+2. This proves both the minimum polynomial and its all-order equality characterization for sufficiently large n. For any smaller order the all-order finite-kernel algorithm of Section 2 is exact. It also improves the previous large-core cutoff, and does not rely on any conjectured chain form for the block tree.

## 6. Exact first coefficients

The companion executable DP (Python + NetworkX) enumerates reduced multigraph kernels and their rooted block-tree profiles. Through d=14 the block list histogram (cycle count, #isomorphism classes) is
(1,1), (3,1), (6,3), (7,1), (10,7), (11,4), (12,3), (13,1), (14,1).
Rank 2,3,4 kernel enumeration tested 1,12,852 labeled upper-triangular multiplicity matrices with sorted degree sequences respectively, total 865; 22 nonisomorphic blocks including triangle retained. Graph isomorphism is checked exactly within WL hash buckets (hash is not treated as an isomorphism certificate). The triangular cycle bound excludes all larger ranks for d<=14.

d : (e_d,q_d) ; eventual (s,b) ; optimal unordered split:
0 : (0,0) ; -- ; --
1 : (1,-2) ; (1,-2) ; (0,1)
2 : (5,-18) ; (2,-3) ; (1,1)
3 : (3,-8) ; (3,-8) ; (0,3)
4 : (10,-43) ; (4,-7) ; (1,3)
5 : (26,-155) ; (8,-11) ; (2,3)
6 : (7,-24) ; (6,-7) ; (3,3)
7 : (4,-11) ; (4,-11) ; (0,7)
8 : (12,-51) ; (5,-9) ; (1,7)
9 : (30,-177) ; (9,-9) ; (2,7)
10 : (14,-59) ; (7,-7) ; (3,7)
11 : (15,-64) ; (14,-14) ; (4,7)
12 : (8,-27) ; (8,-27) ; (0,12)
13 : (10,-36) ; (9,-21) ; (1,12)
14 : (21,-96) ; (8,-6) ; (7,7)

These are exact eventual coefficients, not finite-order extrapolation. For example d=4 has eventual minimum n(n+1)/2+4n-7, attained by a triangle joined by a path to a diamond (K4 minus one edge) rooted at a degree-two vertex; d=6 uses two such diamonds and value n(n+1)/2+6n-7; d=7 uses a rooted K4 and singleton, value n(n+1)/2+4n-11. The general shape classification is given by the enumeration, not by assuming only these exemplars. Representative rooted winners were reconstructed and independently checked by direct connected-subset counts. The DP can retain all tied profile witnesses, rather than one representative, to enumerate all isomorphism types.

Independent diagnostic on all cyclic connected Graph Atlas graphs up to seven vertices: 917 unmarked kernel polynomials, 6,639 marked polynomials/rooted counts, 199 pendant-path pair strict improvements, 4,369 bridge/root contractions, 5,039 cyclic-block/root contractions, 6,639 q<=0 inequalities, and 250 seeded random graph subdivisions, all PASS. The all-order theorems are analytic; these tests check implementation and local identities, not replace proof. Reproduction scripts reside in sims. Full independent mathematical/source review remains pending. Earlier arbitrary finite-template minimum and eventual greedy maximum are antecedent companion results, no second original claimed.
