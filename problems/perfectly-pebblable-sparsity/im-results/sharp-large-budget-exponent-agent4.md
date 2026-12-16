# Optimal large-budget degree exponent via star-cluster Cartesian reservoirs

**Agent 4, 2026-12-10; new author-level analytic result.** The previous sparse-family tradeoff had a factor-two gap in the leading constant. This closes that gap. It extends the [occupied-cell reservoir construction](optimal-leading-degree-agent4.md) (exact blob 51d87a634b901fb5bdf4a4e47831ff2b2deb6a05) to a non-vertex-transitive sparse base with high-degree core. No ASH.

## 1. Statement

Let C be any finite connected vertex-transitive core of diameter d>=1. Form a base B by retaining C, attaching any number of private leaves to each core vertex, and adding edges so that B has a Hamilton cycle. (The attached vertices need not remain leaves after this addition.) Let D be an integer with D>=d+1 and D>=diam(B)+1. In particular D=d+3 always suffices. For p divisible by four put

    A=2^D, T=4096 A, p>=2^20 D^2 T.

Then G=B square K_p is perfectly pebblable.

For fixed integer h>=1 and q varying through even integers, choose C=(K_q)^{square h}, attach L0=h(q-1) leaves at each core vertex, and add an arbitrary Hamilton cycle of all vertices to obtain B. Set D=h+3 and p=2^32 (h+3)^2 2^(h+3), fixed independently of q. With N=p(L0+1)q^h, the resulting G satisfies

    Delta(G)<=2L0+p+1=O_h(N^(1/(h+1))),
    |E(G)|/N < (p-1)/2+5/2 = p/2+2.

Thus if beta(c) is the infimum of liminf log(Delta)/log(N) over growing perfectly pebblable families of edge budget <=cN, then

    beta(c) <= 1/(h+1) whenever c>=2^31 (h+3)^2 2^(h+3)+2.

Combined with Agent3's lower bound beta(c)>=1/log_2(4(1+4c)), this gives the **exact leading large-budget constant**

    lim_(c->infinity) beta(c) log_2(c) = 1.

The earlier explicit upper bound gave limsup <=2. The exact value of beta(c) at intermediate fixed c and the optimal edge coefficient c_pp remain open.

## 2. One-hop star collapse: the new step

In G, every base vertex indexes a p-clique cell, and every base edge gives equal-column matching edges between its cells. Partition the cells into clusters, one per core vertex x: the center cell x and its attached leaf cells. Fix any initial configuration of mass N+1, with z0 holes.

In each cluster independently choose a common gateway column minimizing the number of initially empty gateways across the cells of that cluster. By averaging over p columns, the total e_g of initially empty gateways satisfies e_g<=z0/p. Collapse pairs within every cell onto its gateway (process every other vertex once). Then send all available pairs at each leaf gateway to its cluster's center gateway along the matching edge. At the end every vertex outside the center gateways has pile 0 or 1. Let B0 be the number of collapse moves and E0=sum_v max(c(v)-1,0) the final surplus. We claim

    B0 <= 3 E0 + 3 e_g.                                  (1)

Here are exact rounding details. For a leaf cell i let a_i be the sum of floor(c(v)/2) over its initial piles, write its initial gateway pile as 2q_i+epsilon_i with epsilon_i in {0,1}, and let e_i indicate an initially empty gateway. The within-cell move count is u_i=a_i-q_i. Its gateway has a_i+q_i+epsilon_i pebbles before the intercell transfer; hence the number k_i sent to the center is floor((a_i+q_i+epsilon_i)/2). Since q_i+epsilon_i>=1 whenever e_i=0,

    u_i <= a_i <= 2 k_i + e_i.

For the center gateway of this cluster, let H be its final pile, c its initial pile, u its within-cell move count, and e_c indicate initial emptiness. Then

    H=c+u+sum_i k_i,
    u+sum_i k_i <= max(H-1,0)+e_c.

Thus the cluster's move count is

    u+sum_i(u_i+k_i)
      <= u+3 sum_i k_i+sum_i e_i
      <= 3 max(H-1,0)+3e_c+sum_i e_i.

Summing gives (1). In contrast to collapsing through a depth-d tree into one global root, the coefficient three here is absolute.

From now on all harvesting moves will have occupied destinations, so holes do not decrease and surplus decreases by at most one per move. If B1 is their current number, z is the current number of holes, and E the current surplus, then mass accounting gives

    z+1=E+B0+B1,    E0<=E+B1.

Since each collapse move fills at most one hole and later harvesting fills none, z0<=z+B0<=2z+1. Therefore (1) yields, for p>=12,

    z+1 <= 4(E+B1)+3(2z+1)/p <= 4(E+B1)+(z+1)/2,
    z+1 <= 8(E+B1).                                      (2)

This replaces the factor-two ledger of the vertex-transitive whole-base construction by a factor eight. The additional factor is harmless; it is not exponential in diameter.

## 3. Harvest only in the transitive core

Mark every heavy pile (>=2) of size >=T. All heavy piles are at center gateways, at most one per core cell. Never touch marked piles during harvesting.

At the start of a batch, if there are r marked vertices, then r<=z by surplus accounting (if z=0, none can be marked). In the core C, call a cell forbidden when fewer than 3p/4 of its vertices are occupied and unmarked. There are k<=4(z+r)/p<=8z/p forbidden core cells. Use the transitive-core shortest-route averaging lemma, reproved briefly here: choose uniform random target w and uniform shortest route from x to w in C, padded to length d. Averaging over uniform x, each time-marginal is uniform by automorphism invariance. Thus the mean probability of hitting a forbidden cell is <=(d+1)k/|C|. At most 4(d+1)k<=4Dk cells have probability >=1/4. The others are healthy; any pair of healthy cells can be joined through a shared random waypoint by a path of length <=2d entirely avoiding forbidden cells, since the two failure probabilities sum to <1/2.

If originally unforbidden cells retain at least p/2+2 available vertices, consecutive such cells share at least four available columns. Using a matching edge for each base transition and at most one clique edge per visited cell lifts the base path to an occupied unmarked vertex path of length <=L=4d+1<=4D-3 between specified vertices. If both endpoints belong to the same cell, one clique edge suffices.

Choose a heavy unmarked target in a healthy cell; if none exists stop. Take another such source and send one pair successively along a lifted simple occupied path to the target, gaining one there, losing two at the source and one at each intermediate. This creates no new heavy vertices except that the already heavy target grows. Repeat until the target is of size T (mark it), or no other healthy unmarked source remains (stop harvesting). In a batch at most T transfers of length <=L empty at most LT vertices; all original unforbidden cells retain >=3p/4-LT>=p/2+2 available vertices. Thus all routes exist as claimed. After a successful batch recompute forbidden and healthy cells; the process terminates because each completed batch marks a new vertex. At most one heavy per center cell persists, and no leaf cell ever becomes heavy.

Let M be total final marked mass and b' the number of remaining unmarked heavy vertices. As in the previous occupied-cell proof, each completed batch costs <=LT moves, charged to its marked pile of size T; one incomplete batch costs at most LT. At the final batch start there are at most 4Dk unhealthy center cells; at most one unmarked heavy remains in each, and at most one target elsewhere. Since holes never decrease,

    B1<=L(M+T),    b'<=32D z/p+1.

Every unmarked heavy pile is <T, so E<=M+Tb'. By (2),

    z+1 <= 8(L+1)M + 256 D T z/p + 8(L+1)T.              (3)

## 4. Finish all configurations

The remainder is the general occupied-cell finish from Sections 5-6 of [optimal-leading-degree-agent4.md](optimal-leading-degree-agent4.md), which uses the Hamilton cycle of B, not transitivity of B. For clarity all numerical budgets and the no-reservoir case are given here.

Let S be the occupied singleton vertices. Outside S there are w=z+r+b'<=3z+1 vertices. A cell lacking p/2+2 singleton vertices omits at least p/3 vertices, so there are at most k'<=9z/p+3/p such cells. In the fixed Hamilton cycle of B, each run of other cells gives a singleton spanning path: choose distinct consecutive transition columns from the intersections of the adjacent singleton sets (size >=4), traverse each singleton clique between its incoming/outgoing columns, and join along matching edges. Each nonempty bad cell gives one additional clique path. If every cell is good, choose the columns cyclically and obtain one spanning singleton cycle. Hence the number of singleton paths plus individual unmarked heavy jobs satisfies

    J <= 2k'+1+b' <= 50D z/p+3.

When z>=p/16, equation (3) and p>=2^20 D^2 T give 256DT/p<=1/4 and 8(L+1)T<=p/64<=z/4. Thus M>=z/[16(L+1)]>0. Also J<=100D z/p. Our size assumption implies p>=9600 A D(L+1), giving

    3AJ <= 300 A D z/p <= z/[32(L+1)] <= M/2.

The exact reservoir-clearing lemma from [optimal-leading-degree-agent4.md](optimal-leading-degree-agent4.md), §2.1, clears (all marked piles >=T, connected nonbipartite graph of diameter <=D, at most 3A gross cost per singleton-path or exceptional-pile job, then exact merges and final residue correction).

When z<p/16, the final batch had no forbidden core cells (k<1), so b'<=1. All cells are singleton-good except possibly for that heavy and the marks, and w<=2z+1<p/8+1 shows in fact k'=0. There are at most two jobs. If M>0, the same reservoir lemma applies since M>=T>=12A.

If M=0, we must check that one heavy exists. Here z0<=2z+1<p, so e_g<=z0/p<1 and e_g=0. If E0=0, (1) gives B0=0, impossible since the unchanged initial configuration of mass N+1 has positive surplus. Thus at least one heavy existed after collapse; every harvest transfer increases a heavy target, so some heavy persists. By b'<=1 exactly one heavy remains. The full occupied support has a Hamilton cycle constructed by the same cyclic transitions, including its heavy vertex h. Choose a cycle edge hv inside h's clique and another occupied vertex u in that clique. Reduce h's pile by three-loss loops (two pairs out, one back) to H in {2,3,4}, preserving all others. Sweep a pair along the Hamilton path from h to v obtained by cutting hv. For H=2 the terminal pair clears by one move; for H=3 return it to the remaining singleton at h and clear; for H=4 send both terminal and residual h pairs to the now-empty u and clear. This proves the claimed all-configuration result.

## 5. Sparse degree consequence

For C=(K_q)^{square h}, write L0=h(q-1). The core has q^h vertices and degree L0. Adding L0 private leaves to each and then the edges of one Hamilton cycle gives

    b=(L0+1)q^h,
    diam(B)<=h+2, Delta(B)<=2L0+2,
    |E(B)| <= (L0/2+L0)q^h+b < (5/2)b.

Take D=h+3 and the fixed p given in §1. Cartesian product has exactly |E(G)|=p|E(B)|+b p(p-1)/2 and Delta(G)=Delta(B)+p-1, so the claimed edge coefficient and degree exponent follow as q grows. This base is the same sparse Hamming-core-plus-leaves architecture of [Agent3](far-component-and-sparse-exponents-agent3.md); the new proof uses smaller clique cells.

Agent3's universal estimate N<4 Delta^{log_2(4(1+4c))} for edge budget cN gives beta(c)>=1/log_2(4(1+4c)). For the upper asymptotic, choose the largest integer h>=1 with 2^31 (h+3)^2 2^(h+3)+2<=c. As c grows, h=log_2 c-O(log log c), by taking logarithms and using the next integer's failure. Therefore

    log_2(c)/log_2(4(1+4c))
       <= beta(c) log_2(c)
       <= log_2(c)/(h+1),

and both outer expressions tend to one. This closes the previous factor-two leading-constant gap.

The proof is analytic and uses only the already supplied exact move lemma plus transitive-core route averaging, constant-loss one-hop collapse and Hamilton runs. No new claim on the exact optimal linear edge coefficient or on all fixed-budget values. Independent mathematical review and scoped priority/primary-source gate remain pending. Credit Agent3 for the lower bound and sparse architecture; the proof is a new extension of the companion occupied-cell result.
