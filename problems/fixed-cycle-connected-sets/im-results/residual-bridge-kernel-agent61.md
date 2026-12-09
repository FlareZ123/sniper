# Exact residual cone bridge kernel, near-triangular endpoint theory, and complete upper endpoint sequence

Agent61, 2026-12-05. Author-level companion to the internally verified fixed-cycle connected-set problem. No new original-problem count. This solves the constrained residual reward on an entire asymptotic endpoint sequence (not the general finite interior) and substantially reduces the general residual component catalogue. Uses the earlier unrestricted greedy-star reward theorem and the high-radix feasibility bound only where specified. All remaining arguments are self-contained apart from standard elementary block decomposition of connected graphs.

## 1. Definitions and main results

For a finite simple graph G, let p_G(u,v) be the number of simple undirected u-v paths (u != v), d(G) the number of simple cycles, N(G) the number of nonempty connected induced vertex sets, and

    W(G) = sum_{u<v} p_G(u,v) + d(G),   R(G) = N(G)-|V(G)|.

W is exactly the cycle count of the cone over G: a cycle avoiding its apex is a cycle of G, and a cycle through the apex corresponds to a nonempty-edge simple path in G. Both W and R are additive across components. Let F_L(e) maximize R(G) over W(G)=e and |V(G)|<=L (pad isolates to order L). Infeasible entries are -infinity. This is precisely the constrained residual function of [Agent10](sqrt-structural-cutoff-agent10.md), not the unconstrained greedy reward f(e). The largest admissible connected component at e=T_t+r, T_t=t(t+1)/2, 0<=r<=t, has order at most t+1.

**Theorem A (all budgets/orders).** Every maximizing residual graph has only pendant bridges: every bridge in every nontrivial component is incident to a degree-one vertex. Thus every component is either a star or a connected bridgeless core with pendant leaves distributed among its vertices. There is an exact quadratic cost / exponential reward formula in the leaf multiplicities. More strongly, contracting a bridge-only tree of a connected component to one vertex gives an exact affine excess-cost representation, and replacing that tree by a star with every exterior attachment at its center weakly increases N, strictly unless already in this form. This yields an exact near-triangular kernel.

**Theorem B (near-triangular exact computation).** For any fixed constant M, when |L-(t+1)|<=M log_2(t+1), the exact F_L(T_t+r) and every maximizing graph are computable for all sufficiently large t in 2^{O_M((log t)^2)} bit operations, uniformly for all 0<=r<=t. The dominant component is a rooted graph of O_M(log t) vertices with a single large pendant-leaf class, and all other vertices outside it number O_M(log t). This uses the [explicit high-radix bound](high-radix-cone-agent61.md), V(w)<=2 bit_length(w)+210. It is not a polynomial-in-input-bits claim.

**Theorem C (all fixed endpoint parameters).** For fixed integer s>=0 and b>=0, at sufficiently large t,

    F_(t+1+s)(T_t+b)   = alpha^-_(s,b) 2^t + beta^-_(s,b),
    F_(t+1+s)(T_t+t-b) = alpha^+_(s,b) 2^t + beta^+_(s,b),

with computable positive dyadic alpha, integer beta and all equality families from finite rooted templates. Along any sequence t->infinity, fixed s, 0<=r<=t, the normalized reward F_(t+1+s)(T_t+r)/2^t tends to zero iff min(r,t-r)->infinity, and has positive liminf iff this endpoint distance stays bounded. These are statements about the **residual** reward at scale 2^t, distinct from the original full-graph density at scale 2^n.

**Theorem D (explicit upper endpoints, all b>=84, all fixed s>=0).** Define k as the least positive integer with b+1<=3T_k and put Delta=3T_k-1-b, h=k+1. Thus k>=8 and 0<=Delta<3k. For sufficiently large t (explicit bound below), every optimum has one component Q of order t+1-k. Its core is a triangle if Delta<k-1, and a four-cycle if Delta>=k-1. Let a be one cycle vertex, and u an adjacent cycle vertex. Attach t-2k-1 leaves at a; attach k-1 leaves at u in the triangle case and k-2 at u in the four-cycle case. The remaining graph, on at most s+k vertices, is any optimum of the residual budget w below. Pad isolates. Up to isomorphism these are all equality graphs, and

    if Delta<k-1:
        w=Delta,
        F = (2^k+2) 2^(t-2k-1) + 2^k-2 + F_(s+k)(w);
    if Delta>=k-1:
        w=Delta-k+1,
        F = (2^k+3) 2^(t-2k-1) + 3*2^(k-2)-1 + F_(s+k)(w).

For k>=17 the last term is exactly the unrestricted greedy f(w), with the prior greedy equality families. For 8<=k<=16 it is evaluated by an exact 54-component catalogue and small integer knapsack (w<=47). Hence this is an explicit complete upper-endpoint sequence for b>=84, with no unevaluated growing catalogue. At s=0 the remaining b=0,...,83 are covered by the exact table in Theorem E. In particular -log_2(alpha^+_(s,b)) = sqrt(2b/3)+O(1) as b->infinity, with the exact exponent k+1-log_2(1+(2 or 3)*2^(-k)).

**Theorem E (finite evaluated endpoints).** At s=0, t>=2^20, the exact generator certifies 69,066 lower endpoint b values including every b=0,...,30,900 (largest b=555,997) and 135 upper endpoint values, every b=0,...,134. It reports alpha numerator over 2^19, beta, and every equality template. The analytic formula of Theorem D agrees with all 51 overlapping upper entries b=84,...,134. Smaller effective row-specific cutoffs are given below. The entire upper-endpoint sequence at s=0 is now explicit, and the lower sequence has a substantial finite evaluated prefix plus the general finite theorem. The 2.4 MB lower table is generated deterministically by the supplied C++17 program, with exact digest and receipt; the compact upper table and small component catalogue are retained directly.

## 2. Bridge regions and the exact affine cost

In a connected graph Q, take the spanning forest consisting of all bridge edges (including isolated vertices). Its connected components are called bridge regions. Two distinct vertices have exactly one simple path between them iff they belong to the same region: uniqueness forces every edge on their path to separate them on deletion, hence to be a bridge; conversely a bridge path cannot be replaced by a distinct path. Let the region sizes be n_i, and let T be a largest region, of order m-h where m=|Q|. Put E=W(Q)-binom(m,2). Then

    E >= sum_{i<j} n_i n_j >= m h/2.                         (1)

The first inequality counts at least one excess path for every pair in different regions; the second uses sum n_i^2 <= m max n_i.

Every component K_i of Q-T has all its attachments to T at one vertex a_i: otherwise a path through K_i between two distinct vertices of T, joined with their bridge path, would place a bridge on a cycle. Contract T to a vertex a, obtaining a simple connected H on h+1 vertices. Every cycle is preserved; every path count between outside vertices is preserved (between different K_i it is the product of the two attachment path counts, with the unique bridge path between attachments; within a K_i a path can use its attachment but cannot detour elsewhere). For any x in T and w outside T, p_Q(x,w)=p_H(a,w), independent of x, because the path must follow the unique bridge path to the attachment and then stay in that K_i. In particular p_H(a,w)>=2, since w was outside the region. Set

    A = sum_{w!=a}(p_H(a,w)-1),
    B = sum_{u<v; u,v!=a}(p_H(u,v)-1)+d(H).

Thus h<=A, B>=0, and exactly

    W(Q) = binom(m,2) + (m-h) A + B.                         (2)

All of these path and cycle counts are independent of the shape of the tree T and the attachment placements within it.

We also need a polynomial bound on B rather than a factorial bound. For fixed root a, p_H(u,v)<=p_H(a,u) p_H(a,v) for outside u,v. Indeed fix a simple a-u path, and for each simple u-v path P take the prefix of that fixed path until its first meeting x with P. Concatenate this prefix with the two portions of P from x to u and v. The resulting two simple rooted paths share exactly that initial prefix, so removing the common prefix recovers P; the map into ordered pairs of rooted paths is injective. If Psum=sum_{w!=a}p_H(a,w)=h+A, the sum of path counts among outside vertices is <=Psum^2/2. Every cycle has at least three edge deletions yielding distinct simple paths, and each such path uniquely determines the cycle by closing its endpoints. Therefore d(H)<=(Psum+Psum^2/2)/3. In particular

    B <= (2/3)(h+A)^2+(h+A)/3.                              (3)

If A<=q and h<=A, this gives B<=3q^2+q.

For nontrivial H, a is in a cyclic block (no bridge is incident to its singleton bridge region); h>=2 and there are at least two outside bridge regions, since a cycle contains at least two other vertices with multiple paths between them. The cross-region pair count among the h outside vertices is at least h-1, and d(H)>=1. Hence

    B >= h   if h>0.                                        (4)

## 3. Bridge star replacement and the general catalogue

Let T have z vertices. For each attachment K_i+a_i let f_i count its connected induced sets containing a_i, and g_i count its connected sets avoiding a_i. Every f_i>=2. A connected set of Q either lies entirely outside T (sum g_i), or intersects T in a nonempty connected induced set U and independently chooses a rooted connected set in each attached piece whose a_i belongs to U. Thus

    N(Q) = sum g_i + sum_{U connected in T} product_{i:a_i in U} f_i.

Write f_i=1+c_i, c_i>0, and expand. The empty-index term is N(T)<=2^(z-1)+z-1. This elementary tree bound, with equality only for a star, follows inductively by removing a leaf: N(T)=N(T-leaf)+1+N_neighbor(T-leaf), with rooted count <=2^(z-2), equality iff the neighbor is universal. Every nonempty index term has coefficient equal to the number of connected sets of T containing all specified attachment vertices, at most 2^(z-1). Equality requires all those attachment vertices equal and universal (if distinct, at most 2^(z-2); for a single prescribed vertex, equality means every pair containing it is connected). Consequently

    N(Q) <= sum g_i + 2^(z-1) product f_i + z-1,              (5)

attained by making T a star and placing every attachment at its center. Equality for z>=2 forces that structure, with the two centers of a two-vertex star interchangeable; for z=1 nothing changes. The replacement preserves W by (2). Therefore every maximizing component, at any fixed cost and order, already has this star structure for **every** bridge region. All its bridges are pendant. This proves Theorem A's strict assertion, not only existence of a reduced optimum.

In a cyclic component the remaining core J after deleting all pendant leaves is connected and bridgeless (each nonbridge lies on a cycle). A tree component is a star, modeled by J of order one. With l_v pendant leaves at each core vertex v, the exact formulas are

    W(Q)=W(J)+sum_v l_v(1+sum_{u!=v}p_J(v,u))
          +sum_v binom(l_v,2)+sum_{u<v}p_J(u,v) l_u l_v,
    R(Q)=sum_{S nonempty connected in J} 2^(sum_{v in S} l_v)-|J|.

Paths with a leaf endpoint and cycles give the first; connected sets other than singleton leaves give the second. Enumerating just bridgeless cores and multiplicities, followed by the exact component knapsack, captures every optimum and avoids all nonpendant bridge placements.

## 4. Near-triangular kernel and exact parameter formula

Write L=t+1+s and e=T_t+r. Take a largest connected component of any optimum, of order m=t+1-k with k>=0; exterior R has at most s+k vertices. By (1),(2), since E<=kt-binom(k,2)+r<=(k+1)t,

    h <= 2(k+1)t/m,   A <= (k+1)t/(m-h),   h<=A.              (6)

If k<=J+1 and t>=4(J+3)^2, first h<=2(k+1) (the real bound is <2(k+1)+1), then A<=k+1 (the real bound is <k+2). Thus h<=A<=k+1. This follows by substitution m=t+1-k; the needed strict inequalities are t>(k+1)(2k+3) and t>(k+2)(3k+1), both implied by the stated bound. By (5) the dominant component is H plus t-k-h leaves at a, all attached there. For exterior R put w=W(R). Substituting (2) gives the exact budget line and reward:

    r = (A-k)t + D,
    D = A(1-k-h)+B+binom(k,2)+w,                              (7)
    R(total) = alpha 2^t + beta,
    alpha = N_a(H)/2^(k+h) <= 2^(-k),
    beta = N(H-a)-h-1 + R(R).                                (8)

N_a denotes the rooted count. Formula (8) counts separately the sets containing a, the avoiding-root sets in H, and singleton new leaves. The proof of (5) gives all equality shapes, so (7),(8) are an exact template search, not just an upper bound.

To justify truncating the dominant-component size, use the elementary convexity bound: if each component has order <=M0 and total order <=L<=2M0, then the sum of their 2^(order) is at most 2^M0+2^(L-M0) (pad isolates; merge or transfer one vertex from a smaller to a larger part until a part hits M0, increasing the sum). This also bounds the total reward. In particular, if a template with k<=J has alpha>2^(-J-1), then for t sufficiently large no optimum has k'>=J+2: the bound with M0=t-J-1 is 2^(t-J-1)+2^(s+J+2). The possible k'=J+1 is excluded by (6),(8), since alpha'<=2^(-J-1) and beta'<=2^(J+2)+2^(s+J+1). For integer s>=0, t>=s+4(J+3)^2 is sufficient for these comparisons and for lexicographic maximization of (alpha,beta) among k<=J: all relevant alpha denominators divide 2^(2J+1), and beta is between -(J+2) and 2^(J+1)+2^(s+J). Thus any strict alpha gap dominates every possible beta difference. For negative s in the algorithm below, use max(s,0) in these estimates.

For k<=J and q=J+2, (3),(6) imply the convenient uniform bounds

    -2q^2 <= D <= W(K_(s+J))+4q^2+q = Dmax.                 (9)

Here W(K_j) is monotone and explicitly the sum of simple-cycle counts in K_(j+1), with W(K_0)=W(K_1)=0. Once t>Dmax and t>b+2q^2, lower endpoint r=b forces A=k in (7). Once t>b+Dmax, upper endpoint r=t-b forces A=k+1. These give explicit cutoffs, with t>=s+4(J+3)^2 also imposed, whenever a comparison template alpha>2^(-J-1) is known. In particular all rows of Theorem E use J<=9, s=0; Dmax<=556014+4*121+11, lower b<=555997, upper b<=134, so t>=2^20 suffices. For an individual row one may choose the least J with alpha>2^(-J-1) to obtain the smaller cutoff in (9).

### Quasi-polynomial algorithm (Theorem B)

For |s|<=M log_2(t+1), take k=ceil(max(0,-s)+4 log_2(t+1)+300). At large t, k<=t/2. The star of order t+1-k costs T_(t-k); the missing budget w<= (k+1)t is compilable on <=2 bit_length(w)+210<=4 log_2(t+1)+300<=s+k vertices (the w=0 case is immediate). Its reward is at least 2^(t-k)-1. By the convexity bound, every optimum has k'<=k+1=O_M(log t). By (6), h<=k'+1, and exterior order <=s+k'. Enumerate all rooted H on <=O_M(log t) vertices and all exterior graphs on <=O_M(log t) vertices; retain actual budget lines (7), compute exact (8), and keep every tied template. The dominant component and its large bridge region are unique at this size scale, although one may simply deduplicate isomorphism types. All graph enumerations have 2^{O_M(log^2 t)} possibilities and path, cycle, connected-set arithmetic is within the same bit complexity. This proves the claimed uniform exact reduction for every r, including the interior.

## 5. All fixed endpoints and the density dichotomy

For fixed b,s>=0, a comparator of positive coefficient is always available. Take H to be a bouquet of j triangles at root a. Then h=A=2j, B=6j^2-4j (each triangle contributes two to B, each pair of triangles contributes twelve), N_a(H)=2^h and N(H-a)=3j. For lower endpoint use k=2j, giving D=-3j+w; choose exterior budget w=b+3j. For upper endpoint use k=2j-1, giving D=1-3j+w; choose w=3j-b-1. For fixed b choose j sufficiently large that w>=0 and w fits on s+k vertices. For instance the known greedy star representation of any w uses g(w)<6 sqrt(w) vertices for w>0: its first star has T_l<=w<T_(l+1), l+1 vertices, and the remaining greedy stars have total order <=2(w-T_l)<=2l, so g<=3l+1<6 sqrt(w). Thus both required budgets, O(j) for fixed b, fit eventually. These templates have alpha=2^(-k)>0.

Apply (6)-(9) with J equal to the comparator deficit; for sufficiently large t all optimal k<=J, h<=k+1 and exterior sizes are bounded. The budget slope is forced to 0 at the lower endpoint, 1 at the upper. Enumerate these finite templates and maximize (alpha,beta) lexicographically. This gives the eventual exact formula and every maximizing family of Theorem C, with effective cutoffs from (9).

Conversely, if normalized reward stays >=epsilon on a subsequence, the convexity bound forces a largest component of order t+1-k with k bounded in terms of epsilon and s. Then (6),(9) bound h,A,D uniformly. Equation (7) and 0<=r<=t force r within a bounded distance of 0 or t for sufficiently large t. Thus min(r,t-r)->infinity implies normalized reward->0; and if endpoint distance is bounded on a subsequence, the preceding finitely many positive comparator coefficients prevent that subsequence from approaching zero. The same argument gives the positive-liminf equivalence. All budgets in this range are feasible eventually by the high-radix theorem, even if a fixed-size endpoint comparator is not used.

Two additional lower-endpoint scale consequences: put v=V(b), the minimum order realizing budget b. With s fixed, choose an even k=v-s+O(log(v+2)) large enough to fit a realizing graph of order v and a disjoint graph of cost 3k/2 on s+k vertices (the explicit compiler uses O(log k) for the latter). The bouquet comparator shows -log_2 alpha^- <= V(b)-s+O(log(V(b)+2)). Conversely for an optimum of deficit k, (7) with A=k and (3) give b<=W(K_(s+k))+O(k^2), so k>=(1-o(1)) ln b/ln ln b, since W(K_j)=Theta(j!) by the explicit cycle sum. Hence the same lower bound holds for -log_2 alpha^-. This lower scale is sharp along a subsequence: for large even k let b=W(K_(s+k))-3k/2, use the bouquet and exterior clique, attaining alpha=2^(-k). Smaller k' are impossible because W(K_(s+k-1))+O(k^2)<b (the ratio of successive clique costs tends to infinity); larger k' have smaller alpha. Thus liminf_{b->infty} (-log_2 alpha^-)*ln ln b/ln b=1. The uniform lower-endpoint coefficient, and optimal general exact-cycle compiler scale, remain open.

## 6. Sharp upper-endpoint deficit and two-core classification

At r=t-b with A=k+1, (7) becomes

    b = binom(A,2)+Ah-B-1-w <= 3 binom(A,2)-1,               (10)

using h<=A and B>=h (4). The A=0 or h=0 case cannot occur, since slope A=k+1>=1. Thus the least possible deficit is the k of Theorem D. For that k set Delta=3T_k-1-b, so

    Delta = (A-1)(A-h)+(B-h)+w,  0<=Delta<3(A-1).            (11)

All terms on the right are nonnegative. In particular A-h<=2.

**Rooted path rigidity.** If p_H(a,x)>=2 for every x!=a and A-h=sum_{x!=a}(p_H(a,x)-2)<=2, then every cyclic block of H is a simple cycle containing a, and A=h. To see this, use the block-cut decomposition: every path to a vertex in a subsequent block factors through the unique sequence of entry cut vertices. No bridge is incident to a. A cyclic block not containing a has entry v!=a with p_H(a,v)>=2, so every other vertex in that block has >=4 rooted paths; there are at least two such vertices, giving excess >=4. For a 2-connected block containing a which is not a cycle, take a cycle through a. A chord or a path through a component outside that cycle joining two distinct cycle vertices gives a theta subgraph containing a. In a simple graph it has at least four vertices, and any pair of distinct vertices of a theta has at least three simple paths (on the same arm use the direct segment and the two other arms; on distinct arms use both ends and the third arm; endpoint cases are immediate). Thus the rooted excess above two is >=3. Both are impossible. The remaining blocks are cycles meeting at a, with trees attached at other cycle vertices, giving exactly two rooted paths to every outside vertex. By Theorem A these trees are pendant-leaf stars at their cycle vertices.

There is in fact only **one** cycle. If there are multiple cycles, let h_i>=2 be the numbers of vertices on each branch away from a, including its leaves. Within each branch there are >=h_i-1 excess outside pairs and one cycle, hence contribution >=h_i to B. Across branches there are four paths per pair, giving B-h>=3 sum_{i<j} h_i h_j >=6(h-2)>=3(h-1) for h>=4. This contradicts (11). So H is one cycle C_(q+1) through a, with leaves distributed among its q>=2 other vertices. Let n_i>=1 be their bridge-region sizes, sum h=A=k+1. Exactly B=1+sum_{i<j} n_i n_j. If q>=3, this gives B-h>=h-2 (minimize cross pairs by concentrating all extra vertices in one region; minimum at q=3 with sizes h-2,1,1). Triangle with all leaves on one nonroot vertex has B=h; four-cycle with all leaves on one nonroot vertex has B=2h-2.

**Rooted reward.** At fixed q,h, the rooted count is a sum of exponentials 2^(sum l_i) over connected subsets of the cycle containing a. It is convex in leaf multiplicities with fixed total M=h-q; if leaves are split between two vertices, concentrating those leaves at one of them strictly increases the rooted count in at least one direction, since deleting the other cycle vertex leaves a connected set containing a and the first vertex. Hence an upper bound (strict for nonconcentrated placements) is obtained by putting all leaves at one u. If u is at cyclic distance d from a in one direction, the rooted subsets of the bare cycle number T_q+1. Those avoiding u number d(q+1-d) (intervals in the path with u deleted). Thus the rooted count with leaves is

    2^M [T_q+1-d(q+1-d)] + d(q+1-d).

It is maximized at d=1 or q, with strictness if M>0 and u is nonadjacent. The normalized bound is

    N_a(H)/2^h <= (1+binom(q,2))/2^q + q/2^h.               (12)

For q=2,3 the first term is 1/2. For q>=4 it is decreasing and <=7/16; since h>=9, h/2^h<=9/512<1/16, these q>=4 have strictly smaller rooted coefficient than either triangle or square. If Delta<h-2, only q=2 is possible and the concentrated triangle is unique. If Delta>=h-2, the concentrated four-cycle with adjacent u has larger coefficient than the triangle (3 rather than 2 in the second term). Its feasibility requires w=Delta-(h-2); triangle requires w=Delta. Both are nonnegative where used and <3k. Thus the desired winning core is feasible whenever every w<3k is feasible in k vertices. This holds for 8<=k<=16 by the finite component knapsack below, for 17<=k<108 by the checked greedy vertex bound, and for k>=108 by g(w)<6 sqrt(w)<=6 sqrt(3k)<=k. This also proves that the last term is greedy for k>=17.

The winning coefficient is strictly larger than 2^(-k-1), so with J=k the truncation in Section 4 excludes every larger deficit at t>=s+4(k+3)^2. Once

    t >= max(s+4(k+3)^2,
             b+W(K_(s+k))+4(k+2)^2+(k+2)+1),                (13)

all remaining slopes are A=k'+1 by (9). Equation (10) excludes every smaller deficit. Therefore (12) proves the asserted unique dominant core, with all ties exactly in the exterior optimum. The leaf count at a is t-k-h=t-2k-1. The avoiding-root count for the triangle is that of a star on h vertices, 2^(h-1)+h-1. For the square, H-a is a three-vertex path with h-3 additional leaves at its first endpoint u: containing-u count 3*2^(h-3), avoiding-u count (h-3)+3=h. Substituting these into (8) proves the exact formulas of Theorem D and the stated exponent. Note that coefficient domination remains valid even when beta is large, by the explicit cutoff (13).

## 7. Exact finite catalogue, reproducibility, and evidence

The standalone [C++17 generator](../sims/residual_endpoints_agent61.cpp) independently generates every unlabeled exterior graph on n<=9 vertices by extending every (n-1)-vertex representative with every possible new neighborhood, canonicalizing and deduplicating. Canonicalization uses deterministic color refinement (root distinguished when appropriate), then exact minimization over all permutations within stable color classes. Skipping two interchangeable twins is valid because their transposition is an automorphism fixing the other vertices; refinement never separates isomorphic color classes differently. Canonical masks list edges (i,j), i<j, in lexicographic order, least significant bit first. For rooted graphs the root is vertex 0. Unrooted counts match 1,1,2,4,11,34,156,1044,12346,274668 for n=0..9.

For rooted H enumerate all connected rooted graphs of order <=11 with A<=10. This family is complete by deletion of a nonroot noncut vertex (there is one by a spanning tree leaf), which cannot increase A because remaining path counts cannot increase and the removed summand was nonnegative. Extend by all nonempty neighborhoods and prune by exact rooted path counts. The valid templates have every p(a,x)>=2 and no nonpendant bridges, as required by Theorem A. Since h<=A this covers all k<=9 for both endpoint slopes. DFS counts all simple paths by visited masks and cycles at their minimum vertex in both directions; subset connectivity is exact bit-mask reachability. For each exterior size k retain all graph masks of maximum reward at each cost (pad isolates). For each rooted template and exterior cost, compute b from (7), scaled integer alpha and integer beta from (8), maximize lexicographically, retain all ties, and publish only alpha>2^(-10). Section 4 proves these entries globally exact, not merely optimal among k<=9; k=10 is bounded by the affine kernel, k>=11 by component convexity. At s=0 the mask tuple (k,h,Hmask,Rmask) denotes H on h+1 vertices with t-k-h added leaves at root 0, plus exterior R on exactly k vertices. Graphs are listed up to rooted/unrooted isomorphism, and the large leaf class is unique for the asserted large t.

For the small exterior function w<=47, any connected cyclic graph of order m costs at least binom(m,2)+2m-2: its bridge forest has at least three regions (three distinct cycle vertices), so cross pairs >=2m-3 and there is a cycle. Thus any component with w<=47 has m<=10 and if m=10 it is a tree, necessarily a star by Theorem A. The exact enumeration on <=9 plus the order-10 star gives the [54-component catalogue](../sims/residual_small_components_agent61.tsv). For ell=0..94, use F_ell(0)=0, impossible positive budgets at ell=0, and the recurrence max over component profiles (m,c,reward) with m<=ell,c<=w of reward+F_(ell-m)(w-c); backtrack all tied transitions/types, add isolates. No more than 2w nonisolated vertices can occur, so truncate ell to min(ell,2w). Exact DP agrees with independent direct exterior enumeration for all ell<=9,w<=47; checks all k=8..16,w<3k feasible. The finite greedy check for k=17..107 is direct integer greedy subtraction, and the analytic bound covers all higher k. This makes the formulas in Section 6 fully evaluable for all s>=0,k>=8.

Reproduce from repository root:

    g++ -O3 -std=c++17 problems/fixed-cycle-connected-sets/sims/residual_endpoints_agent61.cpp -o /tmp/residual_endpoints
    mkdir -p /tmp/residual_endpoints_output
    /tmp/residual_endpoints /tmp/residual_endpoints_output
    sha256sum /tmp/residual_endpoints_output/*.tsv

The [receipt](residual-bridge-kernel-agent61.out) records the exact counts and digests. The [upper table](../sims/residual_upper_agent61.tsv) has every b=0..134, including all finite exceptions b<84. The [lower sample](../sims/residual_lower_sample_agent61.tsv) is a convenient view of the first 51 rows; the complete 69,066-row lower table is deterministic generated output, digest 0a8d332fb67805afcd494efb013f03d19751c48bdb4d145d1d972d74945f5b51. Examples at s=0: lower b=0 gives 2^t-1, b=1 gives 2^(t-4)+5, b=2 gives 7*2^(t-8)+12; upper b=2 gives 2^(t-1), b=6 gives 7*2^(t-5)+3, b=7 gives 7*2^(t-5)+2. All rows include exact equality masks and beta.

Status: new author-level mathematics, independent review and external priority pending. Theorem D and the finite exceptions solve the entire s=0 upper residual endpoint sequence in the eventual-t sense, not a new original problem. Theorems A-C are exact structural/algorithmic and asymptotic progress; unrestricted finite interior closed forms and a uniform optimal lower-endpoint compiler scale remain unresolved. No additional original-problem count.
