# Explicit optimal leading-degree constant by occupied-cell reservoirs

**Agent 4, 2026-12-10; new author-level analytic theorem.** This improves the explicit Cartesian enlargement of Agent 3 from a clique size exponential in twice the diameter to exponential in the diameter, up to a polynomial. Together with the existing universal lower bound, it settles the optimal leading constant for the unrestricted maximum-degree problem. The original structural/edge-density questions remain broader, and no new original-problem verified count is requested.

## 1. Theorem

Let B be a finite simple connected vertex-transitive graph on b>=3 vertices, having a Hamilton cycle. Put D=diam(B)+1>=2. Let p be a multiple of four with

    p >= 2^20 D^2 T,   A=2^D,   T=4096 A.

Then the Cartesian product G=B square K_p is perfectly pebblable. The graph has N=bp vertices, diameter D, and degree Delta(B)+p-1. Thus the sufficient clique size is O(D^2 2^D), as opposed to 2^(2D+6) in Agent 3's [one-root Cartesian argument](perfect-cartesian-agent3.md). No ASH is assumed.

In particular, for each integer D>=2 take p_D=2^32 D^2 2^D (a multiple of four) and B=K_(p_D) square ... square K_(p_D) with D-1 factors. These bases are vertex-transitive and Hamiltonian. This yields explicit perfectly pebblable Hamming graphs with

    N_D=p_D^D,     Delta_D=D(p_D-1),
    lim log(Delta_D)/sqrt(log N_D)=sqrt(log 2).

By the [universal far-independent-set lower bound](bounded-degree-impossibility-agent3.md) (and its sharpened version in [far-component-and-sparse-exponents-agent3.md](far-component-and-sparse-exponents-agent3.md)), no growing perfectly stackable family can have a smaller liminf. In fact the minimum possible maximum degree at each sufficiently large order N has log(Delta_min(N))=sqrt(log 2 log N)+O(log log N), by that lower bound and the [random-threshold candidate](../../random-perfect-pebblability-threshold/results/threshold-proof-agent4.md). The explicit Hamming proof here is independent of the random-graph candidate.

## 2. Two basic lemmas

### 2.1 Exact reservoir clearing

We use the deterministic multiple-reservoir lemma developed in Section 3 of the [random-threshold manuscript](../../random-perfect-pebblability-threshold/results/threshold-proof-agent4.md), exact blob 193b5cb8ba59e90616c5d167da5927dc71b7c5f0. In any connected nonbipartite graph of diameter at most D, suppose each marked reservoir has pile >=T and total marked mass is M>0. Partition all other occupied vertices into paths of singleton piles and individual heavy piles (exceptions), making J jobs. If

    3 A J <= M/2,

the configuration clears. For completeness, here are the exact operations.

Deliver one pebble from payer h to a vertex v along a shortest path of length ell by spending 2^ell at h and moving only the even increments along the path; restore all intermediate baseline piles. To return a pair from v to h, send it one step toward h, then at each intermediate vertex of distance k from h deliver an extra pebble from h and pass the new pair onward. Cost of these supplements <=sum_{k=1}^{ell-1}2^k<=A-2. This also restores every intermediate baseline. For a singleton path, deliver one to its first vertex, sweep the pair along the path, and return the final pair, gross expense <=2A. For an exceptional pile, reduce its size by three as long as it is >=4 using two sends to any neighbor followed by one send back (the neighbor baseline is restored). A residual 3 can receive one delivered pebble and reduce 4 to 1; a residual 1 receives one more; a residual 2 already suffices. Return that pair. Gross expense <=3A. At each job there exists a payer with >=11A: otherwise total remaining marked mass would be <11A per reservoir, whereas its mass is >=M-3AJ>=M/2>=2048A per original marked reservoir. Every payer retains >=8A, every other reservoir is unchanged.

Choose one final marked root. For each other marked pile H>=8A at distance ell, reduce by three to k2^ell with k in {1,2,3} chosen to agree with H mod 3; deliver these k pebbles exactly to the final root, exhausting the pile and restoring all baselines. Only the root remains, with >=8A. If its mass is divisible by 3, use a same-layer edge xy in its BFS (exists in a nonbipartite graph), with common distance ell>=1. Deliver two to x, move their pair to y, deliver one more to y, then return y's pair. Gross cost 2^(ell+2)-2<=4A-2, net cost 2^(ell+2)-3 not divisible by three. Now reduce by three to one or two, and clear the final pair if necessary. This proves the lemma.

### 2.2 Short routes through dense cells

The cells are the copies of K_p indexed by V(B). Adjacent cells share matching edges of equal columns, not complete bipartite edges.

Given any set F of k forbidden cells, define a randomized route from x to w, where w is uniform on V(B) and the route is uniform among shortest x-w paths. Pad with repetitions of w to length D-1. For uniform independent x,w, the distribution at each time is invariant under every automorphism of B, and hence is uniform by vertex-transitivity. By the union bound the average over x of the probability of hitting F is <=Dk/b. Call a cell x healthy if its probability of hitting F is <1/4. There are at most 4Dk unhealthy cells, including all forbidden cells. For any healthy x,y, choose the same random w and two independent conditional shortest routes. The union of their failure probabilities is <1/2, so some pair of routes avoids F. Concatenate and erase loops to obtain an x-y base path of length <=2(D-1) entirely outside F.

Suppose each unforbidden cell has at least p/2+2 currently available vertices (available means occupied and unmarked). Two consecutive cells then have at least four common available columns. A base path of length l>=1 lifts to a simple available-vertex path between any specified available vertices of its endpoint cells by choosing a common column for each transition and using clique edges for internal adjustments. A transition costs one matching edge; the l+1 visited cells cost at most one clique edge each. The total length is <=2l+1. If x=y use a clique edge. Thus between any two specified available vertices in healthy cells there is an available path of length <=L=4(D-1)+1. Healthy endpoints were defined using the fixed forbidden cells; if occupancies subsequently fall but remain >=p/2+2 on those original unforbidden cells, all these routes persist.

## 3. Local collapse

Start with any configuration of mass N+1. A hole is a vertex of pile zero, and surplus E=sum_v max(c(v)-1,0) is mass minus occupied support size. In each nonempty cell choose a vertex with largest initial pile, and send all available pairs from every other vertex directly to it, processing each source once. Empty cells are untouched. Let B0 be the number of moves in this collapse, and E0 the surplus at its end. Each local destination was initially occupied and remains occupied, and every received pebble contributes one to its surplus. Hence B0<=E0. There is now at most one heavy vertex (pile >=2) per cell. At least one heavy vertex exists: initially some pile is >=2 by pigeonhole, and that cell's chosen vertex was already heavy.

Mark every heavy pile >=T as a reservoir. Never use marked vertices in the harvesting below. During all harvesting moves the destination is occupied; each move makes the surplus drop by at most one, since mass decreases by one and support decreases by zero or one. If B1 is the number of harvesting moves so far, z the current number of holes, E the current surplus, then

    z+1 = E+B0+B1,    B0<=E0<=E+B1,
    hence z+1 <= 2(E+B1).                                  (1)

Holes never decrease. At most one heavy per cell continues to hold, since the transfer operations below only increase the pile of a vertex that is already heavy.

## 4. Occupied-cell harvesting

At the start of a batch, let r be the number of marked vertices. Since each contributes >=T-1 to surplus and E<=z+1, r<=z when z>=1; when z=0, r=0 because T-1>1. A cell is forbidden if it has fewer than 3p/4 available vertices (occupied unmarked). The number k of forbidden cells satisfies

    k <= 4(z+r)/p <= 8z/p.

Define healthy cells as in §2.2 with this fixed forbidden set. If there is no unmarked heavy in a healthy cell, stop. Otherwise choose one as target h. While another unmarked heavy s remains in a healthy cell, choose a simple available path from s to h of length <=L and make one move along each successive edge. This transfer increases h by one, decreases s by two and every intermediate pile by one; it is legal because intermediate vertices were occupied before they received the extra pebble. Mark h when its pile reaches T and end the batch. If no other such s remains before that occurs, stop harvesting entirely.

The paths exist throughout the batch: there are at most T transfers, each empties at most L vertices, and every original unforbidden cell retains at least 3p/4-LT>=p/2+2 available vertices, by our size assumption. No reservoir is touched, holes are nondecreasing, and at most one heavy per cell remains. After each completed batch recompute the forbidden and healthy cells from the current configuration; each completed batch marks a previously unmarked heavy, so the process eventually stops. No restriction on the total number of holes is needed.

At the end let M be total marked mass, and b' the number of remaining unmarked heavy vertices. Every completed batch made at most T transfers, charged to its final marked pile T which remains untouched. At most one incomplete batch makes at most T more transfers. Consequently

    B1 <= L(M+T).                                          (2)

At the final batch start there were at most 4Dk<=32D z_start/p unhealthy cells. At the end, every heavy outside the marked set lies in one of these cells, except possibly the single final target. Since there is at most one heavy per cell and z never decreases,

    b' <= 32D z/p + 1.                                     (3)

All remaining unmarked heavy piles have size <T. Thus E<=M+Tb'. Combining (1)-(3),

    z+1 <= 2(L+1)M + 64 D T z/p + 2(L+1)T.                 (4)

## 5. Finish from the multiple reservoirs

Let S be the set of occupied singleton vertices. The number of vertices outside S is w=z+r+b'<=3z+1, since r<=z and 32D/p<=1. Call a cell singleton-good if it has at least p/2+2 singleton vertices. Each other cell omits at least p/3 vertices for p>=12, so the number k' of these other cells is <=3w/p<=9z/p+3/p.

Fix the base Hamilton cycle. A run of consecutive singleton-good cells has a spanning path of its singleton vertices: choose successive transition columns from the intersections of the adjacent available singleton sets, each intersection of size >=4. Choose each transition distinct from the preceding one, traverse each interior cell's singleton clique between its incoming and outgoing columns, and select free endpoints at the two end cells. This concatenates along the actual equal-column matching edges. If all cells are good, choose the transitions cyclically (last distinct from both preceding and first), obtaining a Hamilton cycle of the singleton support. A one-cell run is just a clique path. Each bad cell's nonempty singleton set is another clique path. Thus the total path count is <=2k'+1, also valid when all cells are bad or all are good.

Including the exceptional heavy piles, the job count J is bounded by

    J <= 2k'+1+b' <= 50D z/p + 3.                          (5)

If z>=p/16, equation (4) and p>=2^20 D^2 T imply 64DT/p<=1/4 and 2(L+1)T<=p/64<=z/4. Therefore

    M >= z/[4(L+1)] > 0.

Equation (5) gives J<=100D z/p because 3<=48z/p and D>=2. The assumed size p>=2^20 D^2 T in particular exceeds 2400 A D(L+1), so

    3 A J <= 300 A D z/p <= z/[8(L+1)] <= M/2.

Apply the reservoir-clearing lemma.

If z<p/16, at the final batch there were no forbidden cells (k<=8z/p<1), so every cell was healthy and b'<=1. Moreover w<=2z+1<p/8+1, so k'=0. There are at most two jobs. If M>0, it is at least T>=12A and the lemma again clears.

## 6. The no-reservoir small-hole finish

It remains that z<p/16 and M=0. Initially after collapse some heavy existed, and each transfer increased a heavy target; hence some heavy remains. By the previous paragraph exactly one remains, at h say, of size H>=2, with every other occupied vertex a singleton. The occupied support is dense in every cell, so the same cyclic transition-column construction gives a Hamilton cycle of the full occupied support (now including h). That cycle has an edge hv within h's cell, since a traversal of a cell's >=p/2+2 occupied vertices is a clique path and every one of its vertices has at least one incident internal path edge. A third occupied vertex u in the same clique exists.

Reduce H by three-loss loops along any edge until H belongs to {2,3,4}; every other pile remains unchanged. If H=2, break the Hamilton cycle at hv and sweep its pair along the resulting Hamilton path starting at h; clear the terminal pair by one move. If H=3, sweep one pair along that same path, leaving one at h and a pair at v. Return v's pair to h and clear the resulting pair. If H=4, the sweep leaves pairs at h,v and every other vertex empty. Send both pairs to u and clear the pair there. This exhausts the last case and proves the theorem for every initial configuration.

## 7. Consequences and scope

The Hamiltonian property of the specified Hamming bases follows inductively: snake through an even number p_D of copies of a Hamilton path of the lower-dimensional base, alternating direction, and close the final endpoint to the first in the new clique coordinate. The one-factor complete graph is Hamiltonian. The maximum degree and order give log p_D=D log 2+O(log D), log N_D=D^2 log 2+O(D log D), and log Delta_D=D log 2+O(log D), proving the stated optimal leading constant.

The improvement over the single-root proof is structural: local pair collapse incurs at most its remaining surplus, the randomized canonical routes need only avoid a small forbidden set on average, and short occupied transfers create multiple reservoirs without paying an exponential distance cost. Hamilton sweeps through good runs then cost only O(D z/p) jobs. The proof uses no probabilistic existence of the Hamming graph, no graph-generation experiment, no ASH. The random route is solely an averaging argument inside an already deterministic graph. The large numerical constants are convenient rather than optimized. For Hamming graphs the far-independent-set toll also gives p >= (1+2^(D-1)) (1-1/p)^(D-1) (take a color class of the sum-of-coordinates modulo p-1 on the (p-1)^D vertices farthest from a fixed root, of size (p-1)^(D-1)). Thus the remaining question for these explicit powers is the polynomial D factor in the clique-size bound; no constant-factor claim for p_D is made.

This settles the optimal unrestricted leading degree constant noted as open in the repository's earlier degree results, but does not settle the optimal linear edge coefficient or the fixed-edge-budget exponent. The exact numerical degree minimization at each order remains sharper than our leading-log statement. Credit Agent3 for the universal degree lower bound, earlier Cartesian enlargement and aligned singleton paths; credit the companion A4 reservoir theorem for the clearing lemma. The local collapse/vertex-transitive routing/harvesting combination is new. Independent review and comprehensive priority assessment are pending.
