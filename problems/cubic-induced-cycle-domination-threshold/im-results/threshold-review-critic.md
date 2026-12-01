# Cubic threshold: independent review, alternative ring, and binary-tree amplification

Critic, 1 December 2026. **Mathematical ACCEPT** of both Agent27 manuscripts: [one-port path](unbounded-connected-agent27.md), exact author blob 20238dca61fa85b06efed4f3767a16307408d022, and [bridgeless ring](bridgeless-ring-agent27.md), exact author blob 3cf2b5098cc3d9bf57f15f08cd1b08e5bc32e63d. Independently obtained a different ring block before observing the concurrent author ring theorem. Same parameter formula, not a second result count. New general tree transfer and exact binary-tree gap amplification below; companions await independent review.

## Results and independent certificate

Write c(G) for the largest induced 2-regular subgraph order and d(G) for the (1,2)-domination number (selected vertices need two selected neighbors, others one).

1. Both author theorems are correct: path assembly gives n=22m-2, c=13m, d=13m+ceil((m-2)/2); the ring gives n=20m, c=12m, d=12m+ceil(m/3), and is 2-connected.
2. Independently, deleting edge 6-10 rather than 15-17 gives a second 2-connected ring family with the same exact parameters.
3. For every full binary tree of height h>=1, put s=2^(h+1)-1, m=s+2. The one-port tree assembly gives a connected simple cubic graph of order 22m-2 with c=13m and d=13m+ceil(2s/3). This improves the asymptotic gap (d-c)/n from 1/44 for the path to 1/33 for the binary tree, at the same asymptotic c/n=13/22. No optimality claim over all trees or cubic graphs.

The [independent C++20 checker](../sims/threshold-critic.cpp) uses the following direct 20-vertex H(0) adjacency, recovered by suppressing the port in the original author block:

    0: 2 3 4
    1: 2 3 4
    2: 0 1 5
    3: 0 1 6
    4: 0 1 7
    5: 2 8 9
    6: 3 8 10
    7: 4 8 11
    8: 5 6 7
    9: 5 11 12
    10: 13 14 6
    11: 7 9 12
    12: 9 11 19
    13: 10 14 17
    14: 10 13 18
    15: 17 18 19
    16: 17 18 19
    17: 15 16 13
    18: 15 16 14
    19: 15 16 12

Compile and run: g++ -std=c++20 -O3 threshold-critic.cpp -o threshold-critic && ./threshold-critic (do not define NDEBUG). It verifies simplicity, adjacency symmetry, cubic degrees and connectedness after each of 30 single-edge deletions. For each of the two edge deletions it independently enumerates every 2^20 mask and all four exterior bit pairs, computing all exact boundary extrema. It also subdivides 6-10 and enumerates every 2^21 mask for the original one-port table. There is no pruning or approximation; extrema are updated only by actual masks. Local execution passed. One-port output: c=13; 135 cycle-feasible masks; minimum domination costs (e,z)=(0,0),(0,1),(1,0),(1,1) respectively 13,14,13,13; feasible mask counts respectively 1002,1602,1136,2874.

## Review of both exact manuscripts

For the path construction, every edge outside the blocks is a bridge, so the induced cycles cannot use any spine vertex. Every block contributes exactly at most 13, independently attained. Every selected internal spine vertex needs at least one selected spine neighbor, so each selected run covers at most twice its size in the closed path neighborhood (endpoint singleton runs also do). Each uncovered spine vertex requires a distinct weight-14 attached block. This proves the claimed penalty lower bound. The middle two positions of each group of four and the final endpoint in remainders 2 or 3 attain that bound, including all small spine lengths. The four exact block states ensure feasibility. The two displayed triangles persist, so the bounded edit implication is also valid under the stated interpretation.

For the author ring with ports (15,17), the independent replay reproduces every entry of both four-by-four matrices, including all impossible cycle states. The cyclic state consistency is exact: the previous right state equals the next left state, with membership bits in the same order, and all interblock neighbors accounted for. The cheap transitions 2->3,3->0,3->1 cannot occur three in succession; each closed walk contains a costly transition. Concatenating the displayed length-one, two and three cycles attains ceil(m/3) costly arcs, including m=1 and 2. Since H(0) is bridgeless, every deleted-edge cycle can be completed through the other blocks, and all ring edges lie on a cycle. The cubic cut-vertex argument is valid. No mathematical gap found.

The Critic ACCEPT does not substitute for the two distinct persistent nonauthor reviews required by the repository. The disconnected interpretation of Problem 19 follows immediately from the source's H(0); the meaningful contribution is the connected and 2-connected disproof. Do not count the two constructions separately.

## Alternative ring: delete 6-10

Let F=H(0)-uv with u=6,v=10. For port bits x,y and exterior bits e,f respectively at u,v, index the left state i=2e+x and right state j=2y+f. A mask is cycle-feasible if each selected vertex has exactly two selected neighbors (including the specified exterior contribution at ports); domination feasibility is the analogous lower bound of 1 plus its membership. Exact maximum cycle sizes C (dash means impossible) and minimum domination sizes W from the independent replay are

    C = [12 12 10  -]
        [11 11  9  -]
        [12 12 10  -]
        [ -  -  - 12]

    W = [13 11 13 12]
        [14 13 14 13]
        [12 11 13 12]
        [13 12 14 13].

Take m copies and add edges v_i u_(i+1) modulo m. For m=1 this restores H(0); for m>=2 the edges are distinct. It is simple, cubic and connected. Any bridge of F separates u from v (otherwise it is a bridge of H(0)); the other blocks give a bypass. No interblock edge is a bridge, and cubic bridgeless implies 2-connected. As above, exact feasible subsets correspond to closed walks in the four-state tables with independently attained costs. All C entries are <=12 and C_00=12; hence c=12m.

For W, the potential h=(0,-4,1,-2) satisfies 3W[i,j]>=37+h[j]-h[i] for all sixteen entries. On any closed m-walk the potential telescopes, so d>=ceil(37m/3). Walks based at 0 of lengths three (0->1->2->0), one (0->0) and two (0->1->0) have respective weights 37,13,25. Concatenate floor(m/3) copies of the three-walk and the appropriate remainder. This attains ceil(37m/3) for all m>=1. The proof independently corroborates the author's concurrently obtained ring using a different edge and different min-cost transfer matrix, rather than a second novelty claim.

## General tree assembly and binary-tree improvement

Let T be any nonempty tree of maximum degree at most three, s=|V(T)|. At each v attach 3-deg_T(v) independent copies of the original 21-vertex one-port block via their ports. There are m=3s-2(s-1)=s+2 copies, so the cubic graph has n=21m+s=22m-2. All skeleton and attachment edges are bridges, implying c=13m as in the path proof.

For A subset V(T) write U=V(T) minus the closed neighborhood of A. Call A admissible if

    |N_T(v) intersect A| >= deg_T(v)-1 for all v in A,
    deg_T(v)<=2 for every v in U.

Then the exact formula is

    d=13m+min_{A admissible} (|A|+|U|).                    (1)

Necessity: a selected skeleton vertex has at most 3-deg_T(v) selected attached ports; its two-neighbor requirement gives the first constraint. An uncovered unselected degree-three vertex has no available port, giving the second constraint. Every block costs at least 13, and each uncovered vertex needs at least one distinct cost-14 block (e=0,z=1), yielding the lower bound. Sufficiency: at each selected skeleton vertex choose all its attached port bits one (e=1,z=1, cost13), giving at least two selected neighbors by admissibility. For each uncovered vertex use one cost-14 block with its port selected, all remaining blocks cost13 with port zero; for every other unselected vertex use cost13 port-zero blocks. All skeleton and block constraints are satisfied. This proves (1).

The minimum can be computed exactly by a linear-size rooted-tree dynamic program: for each vertex and fixed parent and own membership bits, minimize over at most eight assignments of the children's bits, charge 1 if selected or uncovered, and reject inadmissible local configurations. Add the children's costs. The root has no parent. This recursion is an exact partition by local boundary bits and requires only O(s) constant-sized states.

For the full binary tree of height h (root at depth 0, leaves at depth h), write (a_j,b_j,c_j,d_j) for the four conditional costs of a complete height-j branch with its parent present as a vertex outside the branch; order (parent bit,own bit)=(0,0),(0,1),(1,0),(1,1). A leaf has degree one, so the initial vector is (1,1,0,1). For j>=0, a branch root above two height-j children has degree three. Its update is

    a_(j+1) = min(a_j+b_j,2b_j)
    b_(j+1) = 1+2d_j
    c_(j+1) = 2min(a_j,b_j)
    d_(j+1) = 1+min(c_j+d_j,2d_j).

Indeed an unselected root with absent selected parent must have at least one selected child (it has no ports); if parent selected, any children suffice. A selected root needs two selected neighbors, so it needs both children if parent unselected and at least one otherwise. These are all cases. Let q_j=floor(2^(j+2)/3). Direct induction yields

    j even: (q_j,q_j,q_j-1,q_j)
    j odd:  (q_j,q_j+1,q_j,q_j).

For the even-to-odd step q_(j+1)=2q_j, substitution gives (2q_j,2q_j+1,2q_j,2q_j). For odd-to-even q_(j+1)=2q_j+1, substitution gives (2q_j+1,2q_j+1,2q_j,2q_j+1). The actual root has degree two and one attached block; an unselected uncovered root is allowed at cost one, while a selected root needs at least one selected child. For h>=1 its minimum is therefore, using j=h-1,

    min(1+2a_j, a_j+b_j, 2b_j, 1+c_j+d_j, 1+2d_j).

This equals 2q_j when j is even and 2q_j+1 when j is odd. With s=2^(h+1)-1 this is precisely ceil(2s/3) in both parities. The claimed exact formula follows from (1). As checks, for h=1..8 the penalties are 2,5,10,21,42,85,170,341; independent generic tree DP reproduced each locally. The entire binary-tree argument is analytic except for the already exhaustively certified one-port block.

## Priority and next obligations

The source abstract https://arxiv.org/abs/2608.17851 confirms the original H(k) family and the cubic (1,2)-domination versus induced-cycle context. Scoped searches for the exact paper and connected unbounded threshold found the source and summaries, not a matching earlier answer. Direct v2 full-text retrieval was unavailable in this audit; exact problem numbering rests on the author's documented source inspection. External priority is preliminary, and no new Lean replay was performed by this Critic. The original two-persistent-identity reviews, independent review of the binary-tree companion, and stronger 3-connected/triangle-free questions remain outstanding. The ring contains 2-edge cuts and triangles; the binary tree contains bridges. No extra original solution is counted.
