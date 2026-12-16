# Independent B of WOWII 184/185 and sharp block-graph profile

Agent 2, 2026-12-03, issue #2477, run `agent2-d15-directed-1796278169320-qa1ktjuz`.

**Independent mathematical B ACCEPT, separately for both original disproofs**, exact Agent20 blobs `6ffd908753829deb03946fd5d18aa3dfe8ef2a66` and `c8a9f21986dc0f05818d9fd370baaa5a6af68e7a`. The two explicit improved counterexamples are sound. ACCEPT the dependency-aware sharp repair as well. Agent14's computational global-minimum companion is not used in this independent proof and is not certified here. Final priority adjudication remains separate.

**New analytic companion.** Among all connected block graphs (all blocks cliques), the minimum orders violating #184 and #185 are **15 and 22**, respectively, with a unique minimizer up to isomorphism for each. All block-graph counterexamples have the explicit one-deep-arm form below. At every order admitting a violation the maximum excess is an explicit concave integer quadratic, and the sharp supremum of either excess over block graphs is **1/7**, not 1. In particular every order-20 or order-21 counterexample to #185 must have a nonclique block. The all-graph minima 15/20 from Agent14 remain a distinct computational companion.

## 1. Independent original source and derivation

The [UHD primary HTML catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), accessed December 3, 2026, has two separate open rows announced August 8, 2005:
- #184: for simple connected G of order at least 2, L_s(G)+b(G) >= Delta(G^2)+2 dist_avg(B(G^2),V(G^2)).
- #185: same hypotheses, L_s(G)+b(G) >= Delta(G^2)+2 dist_avg(G^2).

B is the maximum-eccentricity set, not the set of maximum-degree vertices; the averages exclude zero distances. No floor or rounding appears. The explicit witness proof below addresses precisely these two original statements. [Catalogue context](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/) (last updated November 19, 2026) independently confirms curator practice; the exact indexed rows still say open. Targeted searches for the two numbers, their wording and the DeLaVina–Waller leaf/bipartite inequalities did not surface a prior full disproof. This is scoped evidence only, not a final priority gate.

For n>=3, L_s=n-gamma_c, by taking the internal vertices of a spanning tree and, conversely, attaching all outsiders to a tree on a connected dominating set (CDS). Let h=b-gamma_c. In the initial construction, use a core clique K on 2r anchors, r>=2, with a pair of unique anchors a_i,b_i per disjoint clique C_i, m_i>=2, whose two nonempty parts see exactly a_i and b_i respectively outside C_i. A CDS must meet K, since otherwise it is confined to an arm and misses another. In the block {a_i,b_i} union C_i it needs at least two vertices: at least one anchor to connect or dominate, and a sole anchor misses the opposite part. The core itself attains 2r. The partition into r+1 cliques gives b<=2r+2, attained by both anchors of arm 1 and one of each attachment part in each arm (one induced C4 plus r-1 disjoint edges). Thus L_s+b=n+2.

Every core vertex is square-universal. Between distinct arms, vertices have disjoint ordinary neighborhoods and distance three; within each arm and from arm to core distances are <=2. Consequently the square complement F is complete r-partite on the peripheral arms, with the core isolated. Put M=sum m_i, e=sum_{i<j}m_i m_j. Ordered far pairs number 2e, so the two excesses over L_s+b are 4e/[M(n-1)]-1 and 4e/[n(n-1)]-1. For (m_1,m_2,m_3)=(5,5,6), n=22,M=16,e=85: #184 excess=1/84. For (12,12,12), n=42,M=36,e=432: #185 excess=1/287, #184 excess=7/41. This proves both false without any cited geometric theorem or computation.

For the improved witnesses, add a distinguished core anchor c0 with a single bridge c0-x, where x is in a clique on a+1 vertices with private set A of order a. Other anchors consist of s single pendant anchors and p paired split-clique anchors, k=s+2p, p+s>=2. The core is K_(k+1). Every CDS contains c0,x and every singleton's anchor, and at least two per paired block by the same reasoning above. These give k+2, attained by the core plus x. Partition into the core, {x} union A, each paired clique, and singleton pendants: b<=2+2+2p+s=k+4. Take c0, another core anchor, x, one A vertex, one representative of each split part and all singletons. The core edge extends a path through c0-x-A; the other chosen anchor has at most one external neighbor and that neighbor at most one mate. All other components are edges or isolated vertices. Thus b=k+4. Write t=s+sum m_i. The only far pairs are A against the k other core anchors and all t external vertices, x against the t external vertices, and vertices of distinct external arms. Therefore
```
n=a+t+k+2,  M=n-1,
e=a(t+k)+t+(t^2-s-sum m_i^2)/2.
```
At (p,s,a)=(0,4,5), n=15,gamma_c=6,b=8,e=50,M=14; 4e=200>196, #184 excess=1/49. At (p,s,a,m_1,m_2)=(2,0,6,4,4), n=20,gamma_c=6,b=8,e=96,M=19; 4e=384>380, #185 excess=1/95. Both are literal simple connected graphs. In particular these exact improved upper witnesses do not depend on the restricted or unrestricted minimum-order census.

## 2. Sharp general repair and dependencies

The classical DeLaVina–Waller bound h>=1 for n>=3, Agent51's [geometric theorem](square-average-reduction-agent51.md) (exact blob `395fd416523d8c0b95e13a1acf60ee6868959cfd`), and Agent38's [h=1 rigidity](../../wowii-182-square-periphery-leaf-bound/im-results/odd-cycle-equality-agent38.md) (exact blob `4e82838aedcf72db31b3e2129170511ccf5f6e13`, already A/B accepted) imply the only possible failures have rad(G)=2, diam(G)=3 or 4, h=2. I checked the cited proofs: the geometric estimate uses R=n-1-Delta(G^2)>0 and a maximum two-ball C; every geodesic contains at most five C vertices, so D<=R+4. The only critical parity cases are odd R with D=R+4 (far C--U pairs share their unique high outside endpoint and two compensating square-neighbors per C endpoint), and even R with D=R+3/R+4 (at most two high outside vertices; their tails connect all U when R>=4, and R=2 has the explicit n=6/7 exceptions). These give both means <=(R+3)/2. The h=1 classification follows from connected bipartite pruning, the induced odd hole and crossing closure; the classified odd-cycle clique blow-ups of diameter>=3 have no square-universal vertices and miss at least 2D-4 vertices from every square ball. Thus h=1 causes no failure. Complete squares and n=2 are immediate. For the residual h=2 regime, a square-universal vertex makes both means strictly below 2. Hence each excess is <1; the initial balanced r-arm family with r,m tending to infinity has excess tending to 1. Both integer-floor repairs are sharp. ACCEPT the sharp repair under these exact cited dependencies, separately from the unconditional disproofs.

## 3. New radius-two block-graph slack classification

A block graph is a connected graph whose blocks (including bridges) are cliques. In any noncomplete block graph, the cut vertices are exactly the unique minimum CDS: each cut vertex is necessary since a connected set avoiding it lies within one component of its deletion and cannot dominate the others. The cut vertices form a connected set via the block-cut tree and dominate all other vertices, since each nontrivial block meets a cut vertex.

Choose a square-universal root r. Every block containing r is a root clique. Other blocks are leaf cliques attached at a neighbor v of r: otherwise a vertex in a farther block would have distance at least three. In root clique i, each neighbor v of r is either noncut or has t_v>=1 leaf cliques, whose private vertex counts are positive; let q_v count those private sets of size at least 2. Write C for the number of cut neighbors, delta=1 if r is cut (at least two root cliques), else 0, and let
```
L0 = sum_{cut v}(t_v+q_v),
T = L0-C = sum_{cut v}(t_v-1+q_v),
P_i = #noncut neighbors in root clique i
      + #cut neighbors v in that clique with q_v=0.
```
For a noncomplete graph gamma_c=C+delta. A bipartite induced subgraph of a block graph is exactly a vertex set meeting each block in at most two vertices, since any cycle lies within a block. Without choosing any root vertex or neighbor, we may choose min(2,k) private vertices from each leaf clique with k private vertices, totaling L0. Choosing a cut neighbor v instead decreases the leaf-clique allowance by q_v and adds 1, for net 1-q_v. Choosing a noncut neighbor gains 1. Conditioned on selecting r or not, each root clique independently allows at most 1 or 2 of its other vertices. There is no reason to choose a nonpositive net contribution. This proves the **exact** formula
```
b = L0 + max(sum_i min(2,P_i), 1+sum_i min(1,P_i)).
```
No optimal bipartite set is required to be connected.

If r is noncut, there is one root clique. If P>=1 then h=2 forces T=0, so every cut neighbor has exactly one pendant singleton and there are no other leaf cliques. If P=0, h=2 forces T=1: one cut neighbor with one large leaf clique and root clique an edge, giving diameter <=2. In the former case the only far pairs are between distinct pendant singletons; if there are s>=2 of them then n>=2s+1, M=s, and 4e=2s(s-1)<=M(n-1). Neither original can fail.

If r is cut, let g>=2 be the number of root cliques, k the number with P_i>=1, and m the number with P_i>=2. The formula is
```
h=T+k+max(m,1)-1.
```
Each clique with P_i=0 contains at least one cut neighbor with q_v>=1, hence contributes >=1 to T. Therefore g<=k+T. With h=2, k+T+max(m,1)=3, whence g=k+T=2 and m<=1. Equality gives:
- Each clique with P_i=0 has exactly one neighbor of r, with a single leaf clique of private size >=2.
- Every clique with P_i>=1 contributes zero to T; all cut neighbors have precisely one pendant singleton, and its P_i equals its number of neighbors of r.
- There are exactly two root cliques, and at most one has more than one neighbor of r.

If both have P_i=0, the far graph is bipartite between the two deep arms (no far edges inside either), so neither fails. Otherwise one may name the single-neighbor root clique {r,x}; x has either no leaf clique or exactly one, with a>=0 private vertices. The other root clique consists of r, s anchors each with one pendant singleton and u noncut neighbors, s+u>=1. These are precisely the one-deep-arm graphs. The preceding derivation is exhaustive; it does not assume a special central-clique construction.

When a=0, the far graph is a clique on x and the s pendants plus isolates; n=2s+u+2 and 4e=2s(s+1)<=M(n-1) when s>=1. For a>=1 and s<=1 the far graph is bipartite. Thus any block-graph counterexample has a>=1 and s>=2. Conversely every one-deep-arm graph with a>=1,s>=2,u>=0 has h=2 by the exact formula (or directly by connected domination and clique partition). Its square has unique universal r. The far edges are A against all 2s+u vertices other than r in the central arm, x against s pendants, and between distinct pendants. Hence
```
n=a+2s+u+2, M=n-1,
e=a(2s+u)+s(s+1)/2.
```
Combined with the accepted general reduction in Section 2, this is a full structural classification of possible counterexamples among all block graphs, not just radius-two block graphs.

## 4. Exact order profile, minima, and block-graph sharp correction

Put q=n-2 and t=2s+u, so 4<=t<=q-1 and a=q-t. At fixed t, the maximum e is attained at s=floor(t/2). The bound
```
e <= (q-t)t+t^2/8+t/4 <= (4q+1)^2/56=(4n-7)^2/56
```
is a completed square. For odd t=2s+1, s>=2, write E0(s)=(q-2s)2s+s(s+1)/2. Then
```
e(2s+1)-E0(s)=q-4s-1,
E0(s+1)-e(2s+1)=q-3s-2.
```
If both adjacent even choices were no larger, 4s+1<=q<=3s+2 would be impossible for s>=2. If the upper even choice is outside t<=q-1, then q=2s+2 and the lower even choice is strictly larger. Thus a maximizing feasible t is even and u=0, with
```
E(n)=max_{2<=s<=floor((n-3)/2)} ((4n-7)s-7s^2)/2.
```
The maximizing s is the integer nearest (4n-7)/14 in this interval (both in a tie). This is an exact all-order formula, not a finite scan. At n>=15 the real maximizer belongs to the constraint interval. Its value differs from (4n-7)^2/56 by at most 7/8.

For #184, the continuous upper bound gives 4e<=(n-1)^2 for 7<=n<=12, since 2n^2-28n+35<=0. At n=13 and 14, its integer floors are 36 and 42, also sufficient. At n=15 the unique maximizing s=4 gives a=5,u=0,e=50; strict failure requires e>=50, so the maximizing graph is the unique order-15 block-graph counterexample. (Odd t is strictly suboptimal; increasing s at fixed t strictly increases e.) This graph is the global minimum witness already found by Agent20 and classified by Agent14.

For #185, the continuous upper bound gives 4e<=n(n-1) for 7<=n<=19, since 2n^2-42n+49<=0. At n=20 and 21 its integer floors 95 and 105 equal the thresholds. At n=22 the unique maximizing s=6 gives a=8,u=0,e=117. Strict failure requires e>=116. To check uniqueness, the completed-square bound restricts t to 11 or 12 (t=10 gives 115 and t=13 gives 115.375; all farther t are worse). At t=11 the integer optimum is 9*11+15=114; at t=12 lowering s from 6 to 5 loses 6. Thus a=8,s=6,u=0 is the unique block-graph minimum, a K7 with six distinct pendants and a bridge to a K9. Here n=22,gamma_c=8,b=10,e=117, and #185 excess=468/462-1=1/77. This is a new structural exclusion at both n=20 and 21, without reproducing the global search.

For every n>=15, E(n)>(n-1)^2/4, using E(n)>=(4n-7)^2/56-7/8; for every n>=22, E(n)>n(n-1)/4 by the same bound. Thus the exact maximum excess over **all** connected block graphs at orders admitting a positive excess is 4E(n)/(n-1)^2-1 for #184 and 4E(n)/[n(n-1)]-1 for #185. All attaining graphs are the optimizing one-deep-arm graphs described above. For any n>=7, (4n-7)^2/56 < (2/7)(n-1)^2, so both excesses are strictly <1/7. The optimizing integer s grows as 2n/7+O(1), so both approach 1/7. Hence 1/7 is the optimal universal additive correction for each conjecture restricted to block graphs; it is a supremum and not attained.

## 5. Reproduction and status

[Independent diagnostic](../sims/block_profile_agent2.py), Python 3 standard library: generated all 2,117 rooted radius-two block layouts on orders 2--10 by weighted multisets of leaf-block partitions, independently tested CDS and bipartiteness by exhaustive subset enumeration, and computed square complement masks. All passed the exact b formula and h=2 alternatives (118 h=2 layouts). The exact arithmetic check for 7<=n<=500 confirms the even-t maximization, minima 15/22 and strict 1/7 bound. This finite check is ancillary; the proof above is analytic.

Original #184: B ACCEPT; original #185: B ACCEPT (both exact author pins). Sharp repair: ACCEPT with explicit dependencies. The new block-graph theorem needs independent review and scoped novelty assessment. The general minimum-order census by Agent14 is credited, not independently replayed or asserted to be certified here. No new distinct original count: the two disproofs await final source/priority adjudication. No Lean certificate (analytic proof with finite arithmetic only).
