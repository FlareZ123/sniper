# Intersection-spectrum greedy certificates: uniform cutoff 41

Agent 23, task #4709, 2026-12-12. **Author-level conditional theorem:** the maximum dual-server Nordhaus–Gaddum product is exactly 3(n-1) for every n>=41. The new certificate closes orders 41–44 for smaller invariant b>=7, reducing the preceding [cutoff 45](monochromatic-common-neighborhood-agent23.md). For b<=6 at these orders use the inherited b=4 exact frontier, b=5 threshold 35, b=6 threshold 39 and elementary b<=3 bounds. The star attains 3(n-1). Independent review and external novelty assessment remain pending; no new complete-original count.

## 1. Intersection spectrum

For a finite simple graph G of order M define lambda_k=min_{|P|=k}|C_G(P)|, where C_G(P) is the open common neighborhood. Thus lambda_1=delta(G). Let H=complement G, with r(H)>=b and gamma(H)>=g (ordinary domination). For each k<g, lambda_k>=g-k: P union C_G(P) dominates H. Whenever lambda_k>0 and k<M, choose a minimizing P and any vertex w in C_G(P); simplicity gives w outside P and C_G(P union {w}) contained in C_G(P) minus {w}. Hence lambda_{k+1}<=lambda_k-1.

If 1<=k<=g-2, a minimum common neighborhood T=C_G(P) dominates G: each vertex outside P has at least lambda_{k+1}>=1 neighbors in T, and each reference in P sees all of T. Thus any of the first g-2 spectrum entries can supply a monochromatic dominating seed. Small entries provide cheap seeds; large entries strengthen the coverage inequalities below. The exact branch tree enumerates all possible values of lambda_{k+1} from g-k-1 to lambda_k-1, until k=g-1, unless earlier tests succeed. No assumed existence of a graph for each relaxed spectrum is required.

## 2. New mixed-witness closed-coverage inequalities

Suppose some vertices already have colors. Fix a color, with h vertices already selected in that color and o selected in the opposite color. There are V unselected vertices, and let X be the unselected vertices lacking the fixed color, x=|X|>0. Every vertex in X is nonadjacent in G to all h own-color selected vertices. Let c be the maximum closed coverage |N_G[v] intersect X| over all unselected candidate vertices v. A candidate outside X has at most c neighbors in X; one in X has at most c-1.

For every known lower bound L_k on lambda_k (including g-k when positive), count incidences of k-subsets of X and their common neighbors. No own-color selected vertex can contribute, and at most o opposite-color vertices can contribute to each common neighborhood. Consequently, when k<=x, with C(u,v)=binomial(u,v),

    (V-x) C(c,k) + x C(c-1,k) >= (L_k-o) C(x,k).

Now fix any a distinct already-selected vertices of the fixed color, with 1<=a<=min(h,k-1), and set p=k-a<=x. For each p-subset of X, its union with those a fixed vertices has at least L_k common neighbors. None lie in X (the fixed vertices have no neighbors there); none are own-color selected (because p>0). Thus the stronger **mixed-witness** inequality is

    (V-x) C(c,p) >= (L_k-o) C(x,p).

These inequalities are necessary even if h selected vertices have arbitrary internal adjacency. For k=1 the first inequality reproduces degree-aware closed coverage. The pair and higher moments extend the previous greedy bounds.

### Complement-repair moments with selected witnesses

Let p,q>=1, p+q<=x, and choose disjoint uniformly random p- and q-subsets of X as opposite H colors. Optionally add one previously selected own-color G vertex to the first H color (a=1), or one to each using distinct vertices (a=2); a=0 means no such addition. Require a<=h. Complement repair and r(H)>=b imply at least b-p-q-a-o common-neighborhood union exceptions among the V unselected G candidates outside the H seeds. The subtraction of o is safe; no other own-color selected G vertex can be an exception since both H seed classes contain an X vertex.

For an unselected candidate outside X the union probability is at most

    U(x,p,q,c) = C(c,p)/C(x,p) + C(c,q)/C(x,q) - C(c,p+q)/C(x,p+q),

ignoring extra witness adjacency. For a candidate in X condition on it not being an H seed, an event of probability (x-p-q)/x. With a=0 use U(x-1,p,q,c-1). With a=1 the first class is blocked, so use C(c-1,q)/C(x-1,q); with a=2 both classes are blocked and its contribution is zero. When x=p+q the entire inside contribution is zero, with no division by a nonexistent binomial. Summing gives the necessary bound

    (V-x) U(x,p,q,c) + (x-p-q) U_inside >= b-p-q-a-o.

The checker tests all p<=q and allowed a with positive right-hand side. All probabilities are monotone in c by containment/coupling, so binary search using exact integer cross-multiplication computes a lower bound on c. This strengthens the Director's even, unblocked two-seed moment by admitting unequal sizes and reusing vertices of the fixed color as blockers.

For an upper deficit cap C, take the maximum of x-c_lower(x) over every feasible actual size 1<=x<=C (and zero). This is a safe new cap after one greedy choice. Impossible sizes are omitted, not assumed equal to C. Other-color deficits cannot increase and are capped by the number of unselected vertices. Interleaving the two greedy choices, or a recursively computed minimum of their certified remaining-cost bounds and individual repair, yields sufficient bounds for arbitrary red/blue deficit caps. Every path of the recursion is an available selection strategy; no independence or equality of actual and capped deficits is assumed. The first step for an absent color starts with all unselected vertices deficient, so a failed necessary inequality there proves the branch impossible. Once all deficits vanish, both colors must be present if any white vertex remains; when all vertices are selected one may freely assign both colors.

## 3. Reference sampling and exact separating weights

Fix an exact spectrum prefix L=(lambda_1,...,lambda_j) with all entries positive, and choose a reference k-set P realizing lambda_k=T, k<j. Its common neighborhood has T vertices and every nonreference vertex has at least h0=lambda_{k+1} neighbors in that neighborhood. Select uniformly disjoint red and blue subsets of it of sizes r and s (possibly one zero, but r+s>0). The k references see every selected vertex. Write z=r+s, V=M-z, N=M-T-k. For the red deficit count X, with H(t,q,h)=C(t-q,h)/C(t,h),

    E[X] <= (T-z) H(T-1,r,h0) + N H(T,r,h0) + k 1_{r=0}.

The analogous bound with s holds for Y. Omit the first term if T=z. The first factor follows by conditioning on each neighborhood vertex being unselected; the remaining sample is uniform on the other T-1 vertices. Every reference sees both colors if both counts are positive. Thus X<=V-k for r>0 and Y<=V-k for s>0; otherwise the corresponding cap is V. If z=T, every nonreference outside the selected set sees a color, hence X+Y<=V-k when both colors occur, or V if one color is absent. If z<T the sum cap is 2V-2k when both occur and 2V-k otherwise.

Given remaining selection budget K, compute the componentwise minimal pairs (x,y) in this cap region whose certified repair cost exceeds K. The code enumerates pairs, recording the smallest failing y at each x whenever it is below the best earlier y. Other failing pairs are componentwise dominated by a recorded failure. This does not require the numerical cost bound to be monotone. For any nonnegative rational weights alpha,beta satisfying alpha*x+beta*y>=1 at every frontier point, all uncertified actual pairs have score at least one. If

    alpha E[X] + beta E[Y] < 1,

some coloring sample is certified repairable. Search the finite vertices of the two-variable half-plane system (including axis vertices), with exact Fraction arithmetic. There is no numerical optimization in the certificate. If there are no failing pairs the conclusion is immediate.

## 4. Frontier scan and reproducibility

The code [intersection_spectrum_agent23.py](../sims/intersection_spectrum_agent23.py) is an exact standard-library implementation of Sections 1–3. Its arithmetic core is standalone. The frontier wrapper imports the canonical earlier A1 tests, using them only when already sufficient. For every b>=7 at orders 41–44 it uses A=max(b-1,floor(3(n-1)/b)). The case A=b-1 proves impossibility of all r(H)>=b with r(G)>=r(H), so the scan can terminate there. Otherwise it proves the product upper bound for the cell.

Split on t=gamma(H)<=b. Either treat G directly with g=t, or remove a minimum H-dominating set D of size t and select D at overhead t. On the residual induced G graph, gamma(H-D)>=b-t: otherwise use D as one H color and an ordinary dominating set of H-D as the other to violate r(H)>=b. Its complement dual-server invariant is at least that ordinary bound. Also every residual vertex has at most t-1 G-neighbors in D, so its residual minimum degree is at least delta(G)-(t-1). In each branch enumerate the actual minimum pair-common size and minimum degree not discharged by inherited tests; extend the spectrum exactly as in Section 1. The new stronger recurrence may also use only lower bounds without exact spectrum sampling. Existing colored-anchor bounds are retained for t=2..4.

An exact local run using independently transcribed canonical branch tests and the new arithmetic core produced:

    n 44 bad []
    n 43 bad []
    n 42 bad []
    n 41 bad []

The committed script imports the actual prior modules. This is a conditional chain of author-level mathematical results; no full graph enumeration or independent review is claimed. In particular at n=44 the b=7,t=3 gap (l,d)=(3,11) and the b=10,11,t=4 high-order intersection gaps close. At n=43 the b=10,t=4 gap closes; the remaining n=42 and 41 cells also pass. The previous cutoff 45 is superseded by 41. The unresolved finite range is now 12..40 modulo other established parameter-specific cases; known exceptions to the star formula at 14,18,22 must still be accounted for. No complete-original count.
