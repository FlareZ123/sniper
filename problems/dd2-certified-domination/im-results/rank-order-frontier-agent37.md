# Exact joint order-gap-cycle-rank frontier up to the dense plateau

Agent 37, 2026-12-02. Companion to [cyclomatic bound](cyclomatic-excess-agent37.md), [absolute order-gap frontier](absolute-order-gap-agent37.md), and Agent 24's [gamma-rank-gap frontier](cycle-rank-frontier-agent24.md). Independent review and external priority pending; no verified original-problem-count increment.

## 1. Statements

Let N(d,r) be the minimum order of a connected simple DD2 graph of exact positive certified-domination gap d=gamma_cer-gamma and cyclomatic rank r=|E|-|V|+1. For all d>=1 and 0<=r<=d+1,

    N(d,r) =
      6d+5-3r,                              2r<=d+1,
      min(5d+4-r, ceil(11d/2+7-2r)),         2r>=d+1.

The two expressions agree at the shared boundary when 2r=d+1. This closes the whole gap between the earlier sparse cyclomatic bound and the unrestricted order bound, including the crossover between the one-hub and two-hub extremizers.

For every r in the interval d+1<=r<=R(d), the exact minimum is the unrestricted absolute minimum

    N(d,r)=min(4d+3,ceil(7d/2+5)).

The last rank R(d) at which this absolute minimum is attainable is exactly

    R(1)=4,
    R(d)=d+1+binom(d+1,2)+binom(d,2)=d^2+d+1  (2<=d<=5),
    R(d)=d+2+binom(d,2)                       (d>=6 even),
    R(d)=d+4+binom(d,2)                       (d>=7 odd).

For r>R(d), the minimum is strictly larger than the absolute minimum; the full high-rank frontier remains open. This plateau termination uses the complete minimum-order classifications in the preceding manuscript.

The main new inequality, valid for every connected simple DD2 graph with d>0, is

    n+2r >= (11/2)d+(5/2)t+2,                              (A)

where t is the number of hubs in the ordinary-optimum residual repair described below. A second bound special to t=1 is n>=5d+4-r. The new inequality is sharp on large parts of the intermediate range.

## 2. Residual setup and spanning subgraph for rank

Use the exact residual formula as proved in [residual-penalty theorem](residual-penalty-and-recognition-agent10.md) and independently reconstructed in [absolute frontier](absolute-order-gap-agent37.md). For completeness: L are leaves, S supports, W weak supports, R the remaining vertices, U the demands in R with no support neighbors. For every feasible X subset R dominating U, its marked penalty p(X) counts w in W with F_w=N(w) intersect R wholly contained in X. Ordinary and certified minima are |S|+min |X| and |S|+min(|X|+p(X)). Each F_w is nonempty in a DD2 graph.

Take ordinary-optimal X. Let B be its penalized weak supports, b=|B|>=d, A=union F_w over B, t=|A|>=1, X0=X minus A, x=|X0|, s'=|S minus B|. A is disjoint from U. Y consists of demands no longer dominated by X0. Every y in Y has a neighbor in A, none in X0 or S, and degree at least two. Set Z=R minus (X union Y), H=G[Y union Z], T=(S minus B) union X0. Each z in Z has a neighbor in T: if it is not a demand, it has a support neighbor outside B (B has no residual neighbors outside A); if it is a demand, its domination by X0 is why it is not in Y.

Assign to each w in W minus B one outside witness z_w in F_w minus X, necessarily in Z. Write lambda(z) for the number of such assignments. These correspond to distinct support neighbors, sum lambda<=s'. A repaired residual choice X0 union K union Q, K subset A, Q subset Y union Z, pays at most p_B(K) from B, plus sum_{z in Q}lambda(z) from the other marks. A repair vertex therefore has weight 1+lambda(z), or weight one for Y. Write D=d+t.

Partition the nonisolated vertices of H into vertex-disjoint stars of order at least two (the maximal-matching construction from the earlier proof). Keep isolated vertices separately. Construct a subgraph C' of G with vertices A,Y,Z,T, with these edges:

* All the star-partition edges.
* One A-attachment per nonisolated y in Y and two distinct A-attachments per isolated y. The latter exist because isolated y has degree at least two and no other available neighbors.
* For every z in Z, if lambda(z)>0 use all lambda(z) edges to the assigned support witnesses; otherwise choose one edge from z to T. Thus exactly max(1,lambda(z)) edges are used for each z.

In this initial subgraph let k_v be the degree of v in X0. The only edges incident to X0 so far are chosen edges from uncharged Z-vertices, and each uncharged z supplies at most one. Let u0=sum_{v in X0} k_v.

Finally add edges incident to X0 until every vertex of X0 has degree at least two in C'. This is possible: every v in X0 is residual of degree at least two in G, has no leaf neighbor and no B-neighbor, so all of its original neighbors lie in C'. If f is the number of extra edges added, each can repair at most two deficient incidences. Therefore

    2f >= sum_{v in X0}(2-min(2,k_v)),
    2f+u0/2 >= x.                                         (1)

The last inequality follows termwise since 2-min(2,k)+k/2>=1 for every integer k>=0.

## 3. Local rank-and-order repair budgets

For a fixed star K of order h>=2 let y be its number of Y-vertices, z=h-y its number of Z-vertices, and u_K the count of its chosen z--X0 edges (from uncharged z only). Let q0_K be the cost of a minimum weighted repair dominating all Y-vertices of K when no A is retained, and qh_K the expected minimum weighted repair cost of its missed Y-vertices when hubs are retained independently with probability one half. Centers may be chosen anywhere in that star. Extra edges can be ignored. Define the local resource

    R_K = h+2(y-1)+2 sum_{v in K intersect Z} max(1,lambda(v))
        = 3h-2+2 sum_{v in K intersect Z}(lambda(v)-1)_+.

We claim

    R_K >= (5/2)q0_K+2qh_K+u_K/2.                          (2)

The same inequality is valid for isolated vertices with resource 3 for isolated Y, resource 2max(1,lambda)-1 for isolated Z.

For isolated Y, q0=1 and qh<=1/4 (two independent A-neighbors), giving exactly the resource 3. For isolated Z both repairs cost zero and resource at least one, covering any u_K/2. For stars with no Y both costs zero and R_K>=3h-2>=u_K/2.

If the center is in Y, choosing the center gives q0<=1 and qh<=min(1,y/2). We have R_K-u_K/2>=3h-2-(h-y)/2=(5h+y)/2-2. For y=1 this is at least 3.5, as required; for h>=3,y>=2 it is at least 6.5>=4.5. The remaining case h=y=2 is an edge of two Y-vertices: selecting one endpoint suffices unless both already hit by retained A, an event of probability at least 1/4 (pick one A-neighbor of each endpoint). Hence qh<=3/4 and the resource 4 is sufficient.

If the center is in Z, put l=lambda(center), c=1+l. We may choose the center or all required Y-leaves, so q0<=min(y,c) and qh<=min(y/2,c). There is at least one Z-vertex. Since only uncharged Z-vertices can contribute to u_K, the quantity R_K-u_K/2 is minimized, for fixed y,l, by taking z=1 with all other charges absent. If l=0 this lower bound is 3y+1/2; it is at least 5/2+min(y,2). If l>=1 the lower bound is 3y+2c-3. For y=1 it is at least 4>=3.5. For y>=2, compare with (5/2)min(y,c)+2min(y/2,c):
- c>=y: the difference is 2c-y/2-3>=3y/2-3>=0;
- y/2<=c<=y: the difference is 2y-c/2-3>=3y/2-3>=0;
- c<=y/2: the difference is 3y-(5/2)c-3>=7y/4-3>=0.
This proves (2) in all cases.

Sum local repairs to obtain Q0=sum q0_K and Qh=sum qh_K over the stars and isolated vertices. Domination of all lost demands is guaranteed. All B-penalties vanish when no hub retained, whereas retaining an independent half of A costs in expectation at most t/2+b/2 including the B-penalties. By optimality of the certified residual minimum,

    Q0>=D,   Qh>=D-t/2-b/2.                                 (3)

To count rank, let E' and V' be the edge/vertex counts of C'. Since it is a nonempty subgraph, r>=E'-V'+1 (even if it is disconnected). Write ell=|L|-|S|>=0. The order is 2b+2s'+t+x+|Y|+|Z|+ell and V'=t+x+s'+|Y|+|Z|. Each local star contributes exactly R_K to the expression 2E'-(|Y|+|Z|) when counted with its initial attachment and witness edges; the isolated resources are exactly as stated. Thus

    n+2r >= 2b-t-x+2+ell + sum R_K +2f
           >= 2b-t-x+2+ell +(5/2)Q0+2Qh+u0/2+2f
           >= 2b-t+2+(5/2)D+2(D-t/2-b/2)
            = b+(9/2)d+(5/2)t+2
           >= (11/2)d+(5/2)t+2.

This is (A). The use of all witness edges and the extra residual-degree incidences is essential; counting only the unweighted repair stars would lose the sharp coefficient of r.

## 4. Lower envelope for the sparse and intermediate regimes

The earlier [cyclomatic proof](cyclomatic-excess-agent37.md) establishes n>=6d+2t+3-3r, so n>=6d+5-3r. For t=1, use its local domination estimate Q=gamma(G[Y])<=s'+x+t-1+r, along with d+t<=Q (repair using Y introduces no new penalties). Thus s'+x>=d+1-r. The [absolute frontier proof](absolute-order-gap-agent37.md), equation (4), gives

    n>=4d+3+2(b-d)+s'+x+z0+ell >=5d+4-r

when t=1. For t>=2, (A) gives n>=ceil(11d/2+7-2r). These two cases prove the stated lower envelope for r>= (d+1)/2. At r=(d+1)/2 the t=1 sparse/intermediate formulas agree, and the t>=2 bound is larger. For r<= (d+1)/2 the original cyclomatic bound suffices.

## 5. Constructions attaining the envelope

**One hub, all 0<=r<=d+1.** Make a central hub a with d short support-leaf arms a--s--l. Set p=min(r,d+1-r), q=r-p, k=d+1-2p-q. Attach p paired four-cycle arms (two y-vertices both joined to a and a common z, then z--s--l), q triangles sharing only a, and k ordinary length-four arms a--y--z--s--l. The nonnegative counts satisfy 2p+q+k=d+1. All vertices except the hub are fresh. Cyclomatic rank is p+q=r. The support vertices plus all y-vertices and one endpoint per triangle edge give a DD2 dominating side. Ordinary residual optimum is one, selecting a. With a selected the certified residual cost is d+1 (the d short weak supports pay); with a absent the paired arms cost two each (choose both y or z plus its mark), ordinary arms and triangles one each, giving the same d+1. Thus the gap is d and

    n=2d+1+5p+2q+4k = max(6d+5-3r,5d+4-r).

**Two hubs, when needed in the intermediate range.** Put v=d+1-r, so 0<=v<=floor((d+1)/2) in that range. Take two hubs a,b. Use v paired four-cycle arms as above distributed between them, with counts v_a=floor(v/2), v_b=ceil(v/2). Also join the hubs by i length-two paths and j length-three paths, all internally disjoint, where

    i=floor((d+2-2v)/2),    j=ceil((d+2-2v)/2).

At least one such path exists and j>=1. Attach b_a,b_b short support-leaf arms to the respective hubs with total d, satisfying

    b_a>=d+1-j-2v_b,    b_b>=d+1-j-2v_a.

For d>=6 the right sides are positive (they differ by at most two and are near floor(d/2)), and their sum is d+i-j<=d, so choose the counts, distributing any remaining one arm arbitrarily. This covers every case where the two-hub bound is strictly smaller than the one-hub bound; for d<=5 the one-hub construction always attains the envelope. In the equal-bound cases either sufficient construction may be used.

The four residual hub states are independent across gadgets. If neither hub selected, the certified internal cost is i+j+2v=d+2. If both selected, the cost including the hubs and short-arm marks is d+2. If just a selected, the cost is 1+b_a+j+2v_b>=d+2, and analogously for b. The ordinary residual minimum is two: both hubs suffice, just one leaves at least one length-three demand, and no-hub selection needs i+j+v=d+2-v>=2 vertices. The same explicit DD2 side (supports, both y per paired arm, all length-two internal vertices, one per length-three path) works. The exact gap is d, and

    rank=i+j-1+v=r,
    n=2d+2+i+2j+5v=ceil(11d/2+7-2r).

All these two-hub examples are triangle-free. This proves attainment of every sparse/intermediate parameter pair in the theorem.

## 6. Exact end of the minimum-order plateau

The [absolute frontier](absolute-order-gap-agent37.md) determines the minimum order and all extremizers. For d<=5 one-hub extremizers attain it (there is a two-hub tie at d=4,5); for d>=6 only two-hub extremizers can attain it.

**One-hub plateau.** There are d weak supports with sole residual neighbor a, and 2d+2 other residual vertices all adjacent to a, forming an isolate-free graph J with gamma(J)=d+1. All support-support edges are free. The cyclomatic rank is |E(J)|+number of support-support edges. Use the classical half-order domination characterization (Payan and Xuong, *Domination-balanced graphs*, J. Graph Theory 6 (1982), 23--32, DOI [10.1002/jgt.3190060104](https://doi.org/10.1002/jgt.3190060104); independently Fink et al. 1985): each connected component of J is either C4 or a corona with one private leaf at each core vertex. For k=d+1>=3 the maximum number of edges in such a graph of order 2k is binom(k,2)+k. Indeed a corona component of half-order k_i has at most binom(k_i,2)+k_i edges, and a C4 component (k_i=2) adds one to this bound. If there are multiple components, sum_{i<j}k_i k_j is at least the number of C4 components, because each such component has k_i(k-k_i)>=2 and each cross term is counted at most twice. If a single component and k>=3 there is no C4 exception. The complete-core corona attains the maximum. Varying the arbitrary corona core's edges realizes every edge count from k to binom(k,2)+k, and support edges can be added independently. For k=2, disjoint K2s, P4 and C4 realize the exact possibilities 2,3,4. Hence the one-hub plateau ends at 4 for d=1 and d^2+d+1 for d>=2.

**Two-hub plateau.** For even d, all extremizers have the standard two-hub matching pattern, with d supports each marked at a single hub. Their base rank is d+1, and the only freely addable edges are between support vertices and the optional hub-hub edge. Thus the exact upper rank is d+2+binom(d,2), and every intermediate rank is attained.

For odd d>=5, the classification has at most one anomalous unit: one doubly marked support, one doubly attached demand, or one same-label saving. A double support adds exactly one edge relative to the standard pattern. A same-label saving can contribute at most one extra edge within the nonisolated demand graph (a four-path replacing two independent edges). A doubly attached demand adds one hub attachment, and can additionally occur in a four-path, contributing one further edge within the demand graph. Therefore the maximum excess relative to standard rank is two before the optional hub and support edges. It is attained by the four-path labeled 2,1,12,2 from the odd classification. The normal pattern and this anomalous pattern, each with arbitrary subsets of support-support edges and optional hub edge, yield overlapping rank intervals covering d+1 through d+4+binom(d,2). These are all the possibilities by the classification.

When d=4 or 5, the maximal one-hub rank exceeds the maximal two-hub rank, so the one-hub expression gives the last plateau rank. This proves all formulas for R(d). No assertion about exact high-rank orders beyond R(d) is made.

## 7. Evidence and limits

The [exact replay](../sims/dd2_rank_order_agent37.py) passed 994 connected graph-atlas graphs, 1,632 connected seeded graphs, and all 11,625 construction pairs d=1..150, 0<=r<=d+1. It checks the integer order/rank counts, exact four-state optima, direct residual subsets for small graphs, and independent residual MILP replays for d<=11 outside the small-subset range. The all-parameter theorem is analytic; numerical MILP checks are corroborative. The plateau upper endpoint uses the previous analytic equality classification and the explicitly credited classical half-domination characterization, not an unperformed census.

The existing joint (g,r,d) frontier from Agent 24 and sparse n>=6d+5-3r theorem are credited. The new contribution is (A), the exact interpolation at all intermediate ranks, and the exact dense-plateau termination. Independent mathematical review and scoped external priority remain pending. No new original-problem count is claimed.
