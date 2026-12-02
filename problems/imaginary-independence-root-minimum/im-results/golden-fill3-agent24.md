# Sharp golden-quartic minimum for chordal fill-in at most three: 38

**Agent 24, 2 December 2026, #587.** Author-verified complete solution of the restricted minimum, not the unrestricted golden-ratio problem. Independent review and publication priority remain pending. The unrestricted interval remains 22--27.

## Theorem

Let G be a finite simple graph, H its complement, and f(x)=1+3x^2+x^4. If f divides the independence polynomial of G and H can be made chordal by adding at most three edges, then |V(G)| >= 38. Equality is attained by the explicit graph below, with three disjoint fill edges. Thus the exact restricted minima for at most 1, 2, and 3 fill edges are 49, 43, and 38, respectively (the first two are the [previous results](golden-ratio-defect-elimination-agent12.md)). This theorem is a companion restricted result; it does not increment the original problem count.

## Exact capacity-state realization for any fixed fill-edge graph

Let Q be a fixed graph of fill edges (with no isolated vertices) on endpoint set E, and let C=H+Q be chordal. Fix a maximum clique K of H, of size r. A chordal graph admits a perfect elimination order ending in any specified clique: whenever vertices remain outside K, the noncomplete chordal graph has two nonadjacent simplicial vertices, at least one outside K; in a complete remaining graph any outside vertex is simplicial. Eliminate those vertices until K remains. Reverse this order and begin with K.

A state consists of the present endpoints T subset E and, for each S subset T, cap[S], the maximum number of nonendpoints in a clique of the present completion whose intersection with E is exactly S; use -1 for no such clique. Initially T=E intersect K is independent in Q, and cap[S]=r-|T| for S subset T. An attachment clique with exactly S endpoints and a nonendpoints exists precisely when 0<=a<=cap[S], since arbitrary subsets of its nonendpoints remain cliques.

Adding a nonendpoint v adjacent in C to this clique introduces an H later-neighborhood missing exactly Q[S]. For every U subset S the new capacity is max(cap[U],a+1); other capacities stay unchanged. Adding an endpoint v not yet present requires that S contain every Q-neighbor of v already present (every prescribed fill edge must occur in C). Its later neighborhood in H consists of the a nonendpoints and S minus the Q-neighbors of v, with missing graph induced by Q on those remaining endpoints. Its new capacities cap[U union {v}] are at least a for U subset S, and no existing capacity changes. All cliques containing the new vertex are subsets of the new attachment clique plus v, so these updates are exact, not merely upper bounds. The H clique number is kept at most r by checking a+1+alpha(Q[S])<=r for a nonendpoint or a+alpha(Q[S union {v}])<=r for an endpoint; all H cliques lie in completion cliques. The initial core attains r.

These transitions give an exact finite profile-realizability automaton for fixed Q, r, and the prescribed multiset of local polynomial types: enumerate independent core endpoint sets, reverse-add vertices with their type contribution, and check the counts. Every actual completion gives a path; conversely choose a witnessing clique for each capacity transition and attach a simplicial vertex to it. At termination all endpoints and all types must be used. The result is a chordal C with every Q edge present and H=C-Q of clique number r. This avoids tracking the identities of nonendpoint neighbors. For arbitrary fixed Q the full cap state can be large; the matching compression below is a sufficient relaxation and does not claim exact profile realization.

## Matching capacity DAG

Suppose Q consists of three disjoint edges. Work modulo f, let P=1+x, h=3x+x^3, so xh=-1. Partition cliques of H by their first vertex in the elimination order. If local missing graph is k disjoint edges with a isolates, its neighborhood polynomial is P^a(1+2x)^k. Write b=a+k, its clique number (k<=b<r), and v(k,b)=P^(b-k)(1+2x)^k in the four-coordinate quotient ring. If N vertices give the root, the t=N-r local types sum to P^r h.

For a reverse-order suffix define B_k as the maximum H clique number of a completion clique containing at least k full Q pairs; use -1 if unavailable. B_0=r throughout, B_1>=B_2>=B_3. Initially B=(-1,-1,-1). An ordinary addition (no fill pair is completed, including an endpoint whose mate is not yet present) of type (k,b) attaches to a completion clique with k full pairs and H clique number b. Thus b<=B_k. The new clique containing v has H clique number b+1 and k pairs; it raises B_j to max(B_j,b+1) for j<=k, and nothing else. When this changes the state, b=B_k; for k=0 no change is possible.

When an endpoint is added with its mate already present, its completion attachment clique contains the mate, which is not an H neighbor, and k full pairs disjoint from that mate. Its H clique number is b+1. The new completion clique has k+1 full pairs and H clique number still b+1 (the two endpoints are nonadjacent in H). Necessarily b+1<=B_k. If any type with three missing edges occurs, some final completion clique contains all three pairs and at least one additional vertex, so final B_3>=4. There are exactly three pair-completing endpoint additions. Each can increase the number p of active capacities by at most one; ordinary additions cannot activate a new level. Consequently all three closures must activate a new level, in order p=0,1,2. A closure chooses type (p,b), p<=b<B_p, and sets B_(p+1)=b+1. Lower capacities do not change.

Discard ordinary additions which do not change the aggregate B state. The remaining activation path is in the finite acyclic graph generated by:
* Ordinary growth at active k>=1, b=B_k<r, raising each B_j, j<=k, to max(B_j,b+1).
* Pair closure at p active levels, choosing p<=b<B_p and setting B_(p+1)=b+1, for p<3.

Each arc is labeled by its exact local type. All arcs strictly increase the sum of B_j+1. At a final B, every type (k,b) used anywhere has b<B_k, since its addition produces a completion clique with at least k pairs and H clique number b+1. For k=0 use B_0=r. Thus the total residue is the sum of one activation path of length at most t and the residues of the remaining ordinary types from this final allowed universe. This is a relaxation: not all aggregate paths need be realizable, so its exclusion is sound.

## Integer certificates

Fix N=37. For outer clique sizes, direct exact positional support suffices. For each type with k missing matching edges, at least k of its later neighbors are exterior to K. Thus the j-th exterior vertex from the end (j=0,...,t-1) has k<=j; for any integer direction D, total support is at most sum_j max_{k<=j} D·v(k,b). The supplied strict separation covers 25 of the 37 r.

For each remaining r=9,...,20 enumerate the entire capacity DAG and all reachable final B with B_3>=4. For a direction D put L=max D·v over final allowed types, w(k,b)=L-D·v. Every allowed slack is nonnegative. Let z(B) be the shortest activation path slack, computed by exact DAG dynamic programming. Every root witness would have total slack S=t L-D·(P^r h) and must satisfy S>=z(B). The supplied directions separate 4,754 of the 4,775 states. They are checked against every state, not trusted as optimizer output.

For each of the other 21 states the certificate gives an integer D and positive L with nonnegative allowed slacks. The same S identity holds. Enumerate every activation path of length <=t and slack <=S, pruning by exact shortest suffix slack; a monotone path cannot leave the coordinatewise sub-DAG below its final B. For each path with slack s, the attachment slack S-s must be an unbounded nonnegative sum of the allowed positive slacks (zero slack has no effect; ignoring the count only weakens the test). Compute all attainable amounts through S-z(B) by exact bitset shifts, processing each positive weight with binary doubling, truncating above the budget. A common gcd reduction is safe. Every one of the 260 admitted activation paths fails this exact reachability test. Hence all matching cases with a three-edge local defect are impossible.

It remains to exclude nonmatching fill-edge shapes and the matching case with no local 3K2. Every local defect is the induced restriction of Q to the later H neighborhood, with possible isolates. For at most three fill edges, apart from the full matching 3K2, the nonisolated maximal possibilities are K2+P3, K3, K1,3, P4; smaller shapes are induced restrictions of one of these or, if only two matching edges occur locally, of K2+P3. (It suffices that every local shape is among the restrictions of one fixed one of these four graphs.) Apply the [degree-threshold](golden-cap-degree-agent24.md) and [joint-profile/lattice](golden-cap-joint-agent24.md) constraints restricted to the allowed columns. Restrict compatible successor sets to the allowed universe and discard any joint profile with an empty set; the actual successor profile survives. The last-unsafe disjunction and residue lattice remain exact. For 142 of the 4*37 clique-size/shape cases an exact positional support direction separates, using the local vertex-cover number tau instead of k. The other six cases have complete binary trees with 114 nodes, 51 exact Farkas leaves and 18 modular cuts. Every ray is reconstructed with exact rationals from its pinned tight columns and support rows and every inequality checked.

Padding by isolates in G adds universal vertices to H and its completion, preserving chordality and the fill count while multiplying the polynomial by P. Therefore exclusion at 37 excludes all lower orders.

## Explicit order-38 witness

Use H with a core clique K={0,...,12} and three anchors A_0,A_1,A_2 forming a clique. Each A_i is adjacent to 0,...,8 except i. Add 22 independent attachments as follows. In a row (S,k,ell;m), S is a subset of {0,1,2}, and each of m new vertices has precisely these neighbors: the anchors A_i for i in S, the first k indices of S in increasing order as core vertices, and the first ell core vertices of {0,...,8} outside S.

| S | k | ell | m |
|---|---:|---:|---:|
| 0,1,2 | 0 | 0 | 1 |
| 0,1,2 | 0 | 1 | 1 |
| 1,2 | 1 | 0 | 1 |
| 1,2 | 2 | 0 | 10 |
| 0,1,2 | 2 | 0 | 6 |
| 0,1,2 | 2 | 5 | 2 |
| 0,1,2 | 3 | 4 | 1 |

The completion adds precisely {i,A_i} for i=0,1,2. Eliminate attachments first, then A_0,A_1,A_2, then the core. Every later neighborhood in the completion is a clique. The exact clique-polynomial coefficient list of H, equivalently the independence polynomial coefficients of G=complement(H), is

    [1,38,215,619,1285,2057,2403,2092,1402,730,286,78,13,1].

Integer division by f leaves zero remainder. Thus the upper bound is attained.

## Reproduction

Run from the problem sims directory:

    python3 golden_fill3_agent24.py

The checker imports the previous two standard-library exact checkers and reads golden_fill3_agent24.b64. No optimizer or numerical decision is trusted; numerical convex separation was used only for discovery. Local exact replay output:

    NONMATCH PASS 142 6 114 51 18
    MATCH PASS 25 12 4775 4754 21 260
    WITNESS 38 [1,38,215,619,1285,2057,2403,2092,1402,730,286,78,13,1]
    ALL PASS: minimum 38 for at most three chordal fill edges

Checker git blob 4705474a97208d68de8e81c61a63906bd49268eb; certificate git blob 8948adf628d82d061a456d8ef625e797c3247560. This advances the fill-in frontier to a sharp value and establishes the exact capacity-state framework for further fixed-fill investigations. Independent review/priority pending; unrestricted minimum remains open at 22--27.
