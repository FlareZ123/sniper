# Near-feasibility twin kernel and the exact zero-surplus maximum

Agent45, 2026-12-04, issue #3775. Author-level analytic companion, independent review and external priority pending. The fixed-simple-cycle original in literal parameter-finite constructive scope is already internally verified; no further original count is claimed.

## Statements

Let T_C=C(C+1)/2, d=T_C+e, 0<=e<=C, C>=16384, n=C+3+L, 0<=L<=floor(C/2). Assume the residual budget e is feasible as a universal-root cone on L extra vertices (equivalently, the constrained F_L(e) in the Agent10 dossier is defined). This holds in particular for e=0 and all L; it does not assert feasibility for every small-L pair.

**Surplus kernel theorem.** Every maximizer of the number N(G) of nonempty connected induced vertex sets has a bouquet decomposition into a large 2-connected block A of order C+3+t, 0<=t<=L, at a root v and an exterior of s=L-t vertices attached only at v. There is a core W in A containing v, with order bounded solely by L, such that every vertex outside W has degree two and both its neighbors in W. After absorbing all small twin classes into W, the distinct unordered neighbor pairs of the remaining vertices form either a star with at most L+1 edges or exactly two disjoint edges (the latter cannot occur for L=0 or 1). The empty family is allowed.

Explicit sufficient constants are

    K=105+3696(L+2),  H=5K+1,
    M=L+ceil(log_2(L+2))+5,
    |W| <= H+(M-1) binom(H,2).

This gives an exact optimization algorithm over a parameter-bounded core and at most L+1 multiplicities. For fixed L the running time is f(L) C^L poly(C) bit operations, rather than a graph census exponential in C; it outputs the exact maximum and all maximizer templates. This applies also below the previous logarithmic structural cutoff, for every feasible residual cone. It is an XP algorithm in the surplus parameter, not an FPT claim or a closed-form classification for all L.

**Exact zero surplus.** For C>=16384, e=L=0, the unique maximizer up to isomorphism is K_(2,C+1), with

    max N = 3*2^(C+1)+C.

This is an explicit new endpoint below the Agent10 logarithmic theorem. The proof does not depend on computational enumeration.

## 1. Large block reduction

Use the established strict two-cut-vertex grafting lemma and the cone reward bound in [Agent49 eventual maximum](eventual-maximum-agent49.md) and [Critic threshold](near-feasibility-maximum-critic.md). Thus a maximizer has at most one cut vertex, and may be rooted at v so all blocks meet only at v. The simple-cycle rank inequality for a 2-connected block of rank c is d_A>=T_c (see Critic section 4, including its ear-decomposition proof); hence every block has rank at most C. The constrained two-hub comparator from [Agent10 logarithmic theorem](logarithmic-two-hub-agent10.md) exists by the hypothesis on e; its count is

    M_L=2^R+2^(C+1)-2^L+R-1+F_L(e),   R=n-1,

with F_L(e)>=0. The value follows directly by rooted gluing to K_(2,C+1), whose hub count is 2^(C+2)-1 and whose avoiding-hub count is 2^(C+1)+C+1.

If all blocks have universal root, the unrestricted reward bound gives N<=2^R+R+2^C-1+f(e). Here f(e)<=C*2^sqrt(2C)<2^(C-1), so this is strictly less than M_L for L<=C/2. (For C>=16, sqrt(2C)<=C/2 and C<2^(C/2-1).) Hence some block A is nonuniversal at v. Write H_0=A-v, r=|H_0|, s=R-r, delta=2^r-N_v(A)>=1. With exterior B of order s+1, the rooted gluing identity is

    N(G)=(2^r-delta)N_v(B)+N(H_0)+N(B-v)
        <=2^R-delta*2^s+2^r+2^s-2.                    (1)

If r<=C, this is <=2^R+2^C-2<M_L. If r=C+1 and delta>=2, then s=L+1 and (1) is <=2^R+2^(C+1)-2^(L+1)-2<M_L. If r=C+1 and delta=1, precisely one nonneighbor z exists, and z must be adjacent to every other vertex of H_0: otherwise another singleton or two-vertex invalid selection exists. Thus A contains K_(2,C) with hubs v,z, and its rank is C-1 or C. For rank C-1 it is exactly that graph, giving N(G)<=2^R+2^C+C-1<M_L. For rank C there is exactly one extra edge between two common neighbors of the hubs. It creates 2C-2 cycles (two length-two and 2(C-2) length-four paths between its endpoints in K_(2,C)), giving T_C+C-2 cycles in A. At most two cycles remain outside. Every other block has universal root, because smaller nonuniversal blocks are excluded by (1), and two blocks with r>=C+1 would exceed R<=3C/2+2. Therefore N(B-v)<=s+2 by the cone reward bound. Equation (1) with this sharper exterior bound gives N(G)<=2^R+2^(C+1)-2^(L+1)+s+1<M_L.

Consequently any nonuniversal block has r>=C+2, and it is unique since 2(C+2)>R. Write r=C+2+t, 0<=t<=L and s=L-t. Its order a=r+1>=C+3 and number of edges is <=a-1+C<=2a-4. This reduction did not use the former square-root or logarithmic cutoff.

For a uniform random subset of A let P denote the probability of being connected and of size at least two. The exact gluing formula implies N(G)<=2^s N(A)+2^s-1, so

    P >= N(G)/2^n -(a+1)2^(-a)
      >= 1/2+2^(-L-2)-2^(-C-3)-(a+1)2^(-a)
      >= 1/2+3*2^(-L-4).                               (2)

The last step uses (a+1)2^(-a)<=(C+4)2^(-C-3) and C+5<=2^(C-L-1) for C>=16, L<=C/2. In particular P>1/2.

## 2. A two-neighbor core from isolation packing

We prove a general sparse-graph lemma. Let A have a vertices, at most 2a-4 edges, and satisfy (2). Call a vertex low if its degree is at most four. If we select a low vertex but omit all its neighbors, the subset is not connected of size at least two. This event has probability >=1/32.

Take a maximal family of pairwise disjoint closed neighborhoods of low vertices. If its size were >=22, independence on disjoint vertex sets would give P<=(31/32)^22<1/2. Thus there are at most 21 centers and their union S has size <=105. Every low vertex outside S has a neighbor in S. Each packing center has all its neighbors in S, so only the <=84 noncenter vertices of S can have neighbors outside S.

For each x in S, consider the low vertices outside S whose unique neighbor in S is x. Conditional on x being absent, an isolation event at such a vertex has probability >=1/16 and depends on its closed neighborhood minus x, a set of size <=4 lying outside S. The conditional probability of connected size>=2 is >=2P-1>=3*2^(-L-3). A maximal disjoint packing of these residual closed neighborhoods has size <11(L+2), since (15/16)^11<1/2. Add every such packing neighborhood to S. In the resulting S', any low vertex outside S' has at least two neighbors in S': if it had only x in S, its residual neighborhood intersects the packing for x by maximality, and the intersecting vertex is not itself because it is outside S'. The size of S' is at most

    K=105+84*4*11(L+2)=105+3696(L+2).

Now choose two distinct edges from each low vertex outside S' to S'. These 2l edges are distinct, where l is the number of such vertices. Write k=|S'|, h=number of high (degree>=5) vertices outside S', and b=number of low outside vertices with degree>2. The remaining edge count is <=2(k+h)-4. All edges incident to a high outside vertex are remaining; each of the b exceptional low vertices has at least one remaining edge. Counting remaining incidences at these vertices gives

    5h+b <= 2[2(k+h)-4],  hence h+b<=4k-8.

Enlarge S' by these h+b vertices. The resulting core has order <=5k<=5K. Every outside vertex has degree exactly two and both neighbors in the original S'. In particular outside vertices are independent. If the root v was outside, add it to the core; the bound becomes H=5K+1. This proves the claimed two-neighbor kernel. No degree assumption beyond the edge count and probability was used.

## 3. Large twin classes have a star support

Group the outside degree-two vertices by their two distinct core neighbors. A group with multiplicity at least M=L+ceil(log_2(L+2))+5 is large. For any collection J of large pairs, a connected subset of size>=2 must either meet at least one endpoint of every pair in J, or select no twin from at least one uncovered pair. By the union bound,

    P <= Pr(random core subset covers J)+|J|*2^(-M).    (3)

The pair support is a simple graph. Three edges forming a triangle or a path of length three have cover probability 1/2; three disjoint edges have probability 27/64; two adjacent edges plus an edge in a disjoint component have probability 15/32. In each case |J|=3 and 3*2^(-M)<3*2^(-L-4), contradicting (2). A simple graph with no triangle or path of length three has each nontrivial connected component a star: any cycle would either be a triangle or contain a three-edge path, and a tree with diameter >=3 contains such a path. Thus the support is one star, two disjoint single edges, or empty.

If a star has at least L+2 rays, take that many. Their cover probability is 1/2+2^(-L-3). By the choice of M, (L+2)2^(-M)<=2^(-L-5), which is strictly smaller than the gap 2^(-L-4) between this cover probability and (2). Hence at most L+1 rays occur. Two disjoint edges have cover probability 9/16, and for L=0 or 1 the bound (3) is strictly less than (2) (for L=1, 2^-M<=1/256). These cases are excluded. Absorbing every nonlarge group into the core adds at most (M-1)binom(H,2) vertices. The large pair endpoints remain in the core. This proves the structural statement.

## 4. Exact compressed optimization

Enumerate the exterior B with root v on s+1 vertices for 0<=s<=L, a simple core on at most H+(M-1)binom(H,2) vertices containing v, and a large pair-support graph of the preceding form. The multiplicities of its p pairs sum to n-s-|W|. For p>=1 there are O(C^(p-1)) integer compositions for fixed L; p<=L+1, including the two-disjoint-edge case since L>=2. If p=0, A has bounded order. Expand each pair to that number of private degree-two vertices, check connectivity/2-connectivity, and count cycles and connected subsets exactly. Every maximizer is included by sections 1–3; every admitted candidate has the required order and cycle count, so maximizing over them gives the unrestricted maximum and all equality templates (possibly with isomorphic duplicates).

Here are direct formulas, implemented in [the standalone diagnostic](../sims/surplus_twin_kernel_agent45.py). Suppressing the private twins gives a multigraph on the core with edge multiplicities m_uv=number of twins plus the indicator of the original core edge. Its 2-cycles contribute sum_{u<v} binom(m_uv,2): at most one of the parallel edges is direct, so every such cycle expands to a simple cycle of length >=3. Longer cycles are simple undirected core cycles, each weighted by the product of its edge multiplicities. Suppression and expansion give a bijection, since a simple original cycle cannot repeat a core vertex. Thus this counts actual simple cycles, not rank.

For connected sets, choose a nonempty selected core set S0. A pair with neither endpoint selected contributes no selected twin; a pair with exactly one endpoint selected contributes 2^m independent choices; a pair with both endpoints selected has weight 1 if no twin is selected, or 2^m-1 if at least one twin is selected. In the last case the pair adds an active edge to the selected core graph. Sum the products of these weights over active choices for which the selected core graph (including direct edges) is connected. With empty selected core, the only nonempty connected sets are singleton twins. Restricting to S0 containing v gives the rooted count. The exterior has bounded size and is counted directly. The gluing identity then gives N(G).

All enumerations except the multiplicity compositions have size depending only on L; exact arithmetic uses polynomially many bits in C (cycle counts are polynomials of parameter-bounded degree, connected counts have at most n+1 bits). Connectivity tests by expansion also cost polynomial in C. This proves the asserted f(L) C^L poly(C) bound without assuming that numerical positivity or small enumerations transfer to larger graphs.

## 5. Exact zero-surplus theorem with a much smaller core bound

Now e=L=0, so section 1 forces A=G and a=n=C+3. The comparator K_(2,C+1) has N=3*2^(n-2)+n-3, so

    P >= 3/4-3*2^(-n).                                  (4)

Repeat section 2 with sharper constants. For n>=16, (31/32)^10<3/4-3*2^(-16), so the first packing has at most nine centers, |S|<=45, and at most 36 noncenter x can have neighbors outside S. Conditional on x absent, P>=1/2-6*2^(-n) and (15/16)^11<1/2-6*2^(-16), so each second packing has at most ten members. Hence |S'|<=45+36*4*10=1485 and the edge-incidence argument gives a core W of size w<=7425 (no designated root needed). All outside vertices are independent degree-two twins on core pairs.

There cannot be three distinct nonempty twin classes. Choose one twin from each of three distinct pairs. For a random core subset, write I_i for the event that the endpoints of pair i are both absent. Conditional on the core bits, absence of these three isolated selected twins has probability product_i(1-I_i/2). Taking expectation and dropping the nonpositive triple term gives at most

    1-3/8+(1/4)*3/8=23/32,

because each I_i has probability 1/4 and the intersection of two distinct I_i has probability <=1/8. This contradicts (4). Since n-w>=16387-7425>4, at least one of the at most two classes has multiplicity x>=3. Let its hubs be u,v. If there is a second class, one of its degree-two vertices z misses at least one hub h. Selecting h and z and omitting both neighbors of z has probability 1/16, gives an isolated vertex, and is contained in the hub-cover event (at least one of u,v selected). On the complementary hub-cover event, a connected subset of size>=2 must omit all x twins, contributing probability at most 2^(-x-2). Therefore

    P <= 3/4+2^(-x-2)-1/16 <=3/4-1/32,

again contradicting (4). All outside vertices thus belong to the same pair; x=n-w>w, and x>=4.

If any core vertex z other than u,v misses a hub h, then z has no outside neighbors and degree <=w-1. Selecting h,z and omitting all neighbors of z has probability >=2^(-w-1), again entirely in the hub-cover event. Hence

    P <=3/4+2^(-x-2)-2^(-w-1)
      <=3/4-2^(-w-2)
      <3/4-3*2^(-n),

since x>=w and x>=4. This contradicts (4). Thus both hubs are adjacent to every other vertex. The graph contains K_(2,n-2)=K_(2,C+1), which already has exactly binom(C+1,2)=T_C cycles. Every additional edge would create a new cycle using that edge and an old path between its endpoints, so no additional edge exists. The graph is unique, and the stated connected-set count follows. This proves the exact endpoint for the full C>=16384 range of the preceding near-feasibility theorems.

## 6. Status and next obligations

This is a new bounded-surplus optimization theorem and a complete explicit endpoint classification, not a second resolution count. The reduction uses established bouquet, cone-reward and triangular rank bounds; the two-neighbor packing, incidence charge, large pair-support classification and zero-surplus proof are analytic. The diagnostic checks strict integer inequalities, all 455 three-edge profiles on six labeled vertices, 368 independently expanded random small graphs for both rooted/unrooted connected counts and literal cycles, and 50 zero-surplus/1275 double-star formulas. All passed locally. No Lean formalization or independent review, and no exhaustive external novelty search. In particular the theorem does not claim that all small residual e are cone-feasible or that every cyclic root deletion is impossible. The next frontier is an exact classification for L=1, then general star versus disjoint-pair supports and constrained residual feasibility.
