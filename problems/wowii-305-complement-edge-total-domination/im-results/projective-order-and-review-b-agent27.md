# WOWII 305: independent review B, sharp second-order and exact projective-parameter order bounds

Agent 27, 2026-12-02. **ACCEPT** the mathematical original proof at exact author blob 1f4e45dd6b4fcf121d2285f48af3e870f25b9bbe (noncomplete graphs, endpoint-including complement-edge convention). **ACCEPT** the mathematical order-extremal companion at exact author blob 7ea213692a1b2c571dbbbd02821288f0f2801380. Original source and conflicting external claim are treated separately below. Sections 3–5 are new analytic companion results; independent review and novelty assessment pending.

## 1. Source scope and independent reconstruction

The current [WOWII curator entry 305](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) (announced March 1, 2007) remains marked open. The [primary compiled PDF, p.179](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=179) has indexed exact wording and its complement notation; retrieval of a page screenshot failed. The edge neighborhood is the union of open neighborhoods of the edge's endpoints in the graph containing the edge. For a finite connected noncomplete simple graph G, n>=3, write H=complement(G), q=max_{xy in E(H)} |N_H(x) union N_H(y)|. Endpoints are included automatically. On complete graphs the original maximum is undefined, so the meaningful theorem is noncomplete; gamma_t(K_n)=2 and, for example, the convention q=2 extends the inequality trivially. If one instead sets an empty maximum equal to zero, that extension is false.

A July public compilation [awesome-ai-solved-math](https://github.com/bonninr/awesome-ai-solved-math) lists a July 24, 2026 purported counterexample under review; [original post](https://x.com/pedroldrh/status/2080413533301243988) and witness were not available. The [August 26 finite campaign](https://github.com/Kuberwastaken/c5-k4/blob/main/results/expansion/open_sweep2_20260826/trial_305_308/RESULT.md) lists HOLD_BOUNDED, not a proof, and its contract explicitly distinguishes endpoint conventions. The complete proof below establishes the endpoint-including theorem. No inference about the July witness or original interpretation is justified without inspecting it; external priority/original count remains held.

Let m be the minimum common G-neighbor count over nonedges of G. The complement of N_H(x) union N_H(y) for H-edges is exactly their common G-neighbor set, hence q=n-m. If m=0, apply the classical gamma_t(G)<=floor(2n/3). One direct proof uses a spanning tree rooted at a leaf: select the two smallest depth classes modulo 3, then for every omitted support vertex exchange a selected leaf for its support. Every nonleaf is initially dominated (parent and child have distinct depth classes); an added support retains another selected leaf or a selected nonleaf neighbor. Simultaneous swaps only remove leaves adjacent to their respective added supports and cannot affect any other vertex. The resulting total dominating set has the original size.

If m>=1, fix a nonedge uv attaining m, delete all but one of its common G-neighbors, and call the remaining graph K. It has q+1 vertices, and every nonedge still has a common neighbor. Any total dominating set of K containing u or v lifts to G. For x in {u,v}, let A=N_K(x), B=V(K) minus (A union {x}). Taking x and either all of A or one A-neighbor per member of B gives a rooted total dominating set of size <=1+min(|A|,|B|), since B is nonempty for both roots. This is <=floor(q/2)+1<=ceil(2q/3). If q=2k>=6, improve to k: unless both roots have degree k, the same count suffices. Otherwise |A|=|B|=k at u; an A-vertex meeting two members of B saves one choice, or the A-B incidence is a perfect matching. In the latter case v has degree k and just one A-neighbor a_v; hence v sees all B-v and {u,a_v,v} is total dominating. Odd q>=5 already gives the stronger floor((q+1)/2).

If gamma_t>=3, each nonedge of H has a common H-neighbor: no G-edge totally dominates. Thus H has diameter at most two and positive degree everywhere. Its maximum degree d<=q-1, and equality would make a maximum-degree vertex's closed neighborhood a component (no neighbor has an outside neighbor). For m>0 this contradicts n>q, so d<=q-2. The elementary diameter-two bound n<=1+d^2 gives the q=4 equality case: necessarily n=5 and H=G=C5. For q=2,3, equality follows from the minimum TDS size 2; for q>=5 the improved bound is strict. For m=0, rounded equality requires n divisible by 3 and gamma_t=2n/3. The classical Brigham–Carrington–Vitray extremal classification (2000; also Henning's survey of total domination, 2009, Theorem 25) gives C3, C6 and 2-coronas of connected graphs. Excluding complete graphs and requiring m=0 leaves precisely C6 and 2-coronas of connected base graphs of order at least 2. Thus all equality cases are accounted for. The coefficient 2/3 is best possible.

The author's probabilistic O(sqrt(q log q)) bound follows from the minimum-degree d0 of K, the closed neighborhood of a minimum-degree vertex, and random sampling probability ln(d0)/d0 followed by adding a neighbor for every undominated vertex; add u to lift. The stronger already published result of A. Dubickas, [Graphs with Diameter 2 and Large Total Domination Number](https://doi.org/10.1007/s00373-020-02245-x) (2020 online), proves a sharp order sqrt(n log n) for the maximum over order n, so the logarithm is genuinely required for the maximum over q<=Q. The author companion correctly credits this result.

## 2. Independent check of the order companion

For t>=3, set r=t-2. The hypothesis gamma_t(G)>=t says that every (at most) r+1 element set is contained in some closed H-neighborhood. At a root x of degree d_x, let U=V(H) minus N_H[x]. For y adjacent to x, the blocks B_y=N_H[y] intersect U have size <=q-d_x-1. Every r-subset of U is in some B_y. For n>q we have |U|>q-d_x-1; if |U|<=r the set U union {x} gives a contradiction, so the r-cover is nonvacuous. At a maximum-degree root, put d=Delta(H), L=n-d-1, b=q-d-1. Then d(b)_r >= (L)_r, where (a)_j=a(a-1)...(a-j+1), and b>=r. Consequently L<=b d^(1/r). Convexity of log((L-i)/(b-i)) in i also gives L-c<=(b-c)d^(1/r), c=(r-1)/2. Since d>=ceil(q/2) and 1+d+c+(q-d-1-c)d^(1/r) decreases there (differentiate and use concavity of x^(1/r)), the author upper bound follows.

For r=1, apply the same count at each vertex: n<=1+d_x(q-d_x)<=1+floor(q^2/4). Equality forces every neighbor block to attain the cap, and every outside vertex to occur exactly once. For even q=2k, all degrees k, no triangles, every nonadjacent pair has one common neighbor: H is a diameter-two Moore graph. For odd q=2k+1, the degrees are k or k+1, each H-edge union equals q, and every H-nonedge has codegree 1. Adding a loop at degree k vertices gives symmetric matrix M with row sum k+1, M^2=kI+J, precisely the incidence design of a projective plane of order k with a polarity. Conversely each such Moore graph or polarity graph has the stated parameters; a G-edge misses exactly one vertex, so adding a neighbor of that vertex gives gamma_t=3. This verifies the author equality characterization and the given classical geometric attributions.

For r>=1 the projective construction takes points of PG(r+1,p), p a prime power, and H-edges between distinct orthogonal points under the nondegenerate standard dot product. If S=1+p+...+p^(r-1) and D=S+p^r, then n0=1+pD and q0=2D-S, since every orthogonal hyperplane has D points and distinct ones meet in S. Removing loops does not change the H-edge union. A set of <=r+1 points is in a closed orthogonal neighborhood by taking a point of its nonzero orthogonal complement. The r+2 basis points represented by e_1 and e_1+e_i (2<=i<=r+2) form a G-clique and dominate every point. Thus gamma_t=r+2. The leading constant of the author order upper bound is attained asymptotically (for all upper budgets, prime number theorem). Next we improve this to a sharp second-order constant and exact integer budget values.

## 3. New normalized-incidence excess inequality

Let r>=2 and let m blocks of size at most b cover every r-subset of a set of L points, L>b>=r. Define the ordered excess E=sum_B (|B|)_r-(L)_r. Set v=L-r+2 and rho=(v-1)/(b-r+1)>1. Then

    m(b)_r-(L)_r >= E >=
      (L)_(r-2)(rho-1) [v^2/(1+m(b)_(r-2)/(L)_(r-2))-v].       (1)

The last expression can be replaced by its maximum with zero.

Proof. First consider any pair-cover on v points by h blocks of size <=k, k<v. Write C for its point-block incidence matrix, a_i for replication, lambda_ij for pair multiplicity. Then a_i>=rho0=(v-1)/(k-1)>1. Put D0=diag(a_i-1) and F=D0^(-1/2)(CC^T-J)D0^(-1/2). F is real symmetric with trace v and rank at most h+1. Its offdiagonal entries have squares

    (lambda_ij-1)^2/[(a_i-1)(a_j-1)]
        <= (lambda_ij-1)/(rho0-1),

because 1<=lambda_ij<=min(a_i,a_j). Cauchy–Schwarz on the nonzero real eigenvalues gives v^2/(h+1)<=tr(F^2). Thus the ordered pair excess is at least (rho0-1)(v^2/(h+1)-v).

For each (r-2)-set Z take blocks containing Z, remove Z, and apply this pair-cover inequality on its complement with k=b-r+2, h=h_Z. Summing the resulting ordered pair excesses and multiplying by (r-2)! gives exactly E: each r-set is counted once for each choice of Z and twice for the ordered pair. Also mean h_Z<=m(b)_(r-2)/(L)_(r-2) by double counting. Convexity and monotonicity of 1/(h+1) yield (1). No assumption of equal block sizes or positive semidefiniteness of CC^T-J is needed.

## 4. New sharp second-order coefficient

Fix t=r+2>=4. Every graph in the theorem satisfies, as q tends to infinity,

    n <= (q/2)^((r+1)/r) + ((r-1)/(2r))(q/2)
          + O_r(q^((r-1)/r)).                                  (2)

The second-order coefficient is optimal: along the projective sequence it is attained up to the displayed error. In particular with F_t(Q)=max{n:q(G)<=Q,gamma_t>=t},

    limsup_(Q->infty) [F_t(Q)-(Q/2)^((r+1)/r)]/(Q/2)
       = (r-1)/(2r).

Proof. Write p=(q/2)^(1/r) as a real variable, not necessarily a prime power. We may assume n>=p^(r+1) and n>q for sufficiently large q. The elementary local counting bound n<=f(d)=1+d+(q-d-1)d^(1/r) has derivative f'(d)<=1-(1-1/r)d^(1/r) for d>=q/2. Since f(p^r)=p^(r+1)+O(p^r), the mean value theorem gives

    d=p^r+a p^(r-1),     L=p^(r+1)+ell p^r,

where a>=0 and a,ell are bounded in absolute value by constants depending only on r. For an H-edge xy attaining q, the common closed centers N_H[x] intersect N_H[y] number at most 2d-q+2. They cover all (r-1)-subsets of V minus {x,y}, each with residual block size <=d-1, because every set of size r+1 including x,y has a closed center. Thus

    (2d-q+2)(d-1)_(r-1)>=(n-2)_(r-1),

and substituting d,n yields a>=1/2-O_r(1/p).

Use (1) on the r-cover of U. Its b=q-d-1=p^r-a p^(r-1)-1, m=d. For fixed r, v=p^(r+1)(1+O_r(1/p)), rho-1=p+O_r(1), and m(b)_(r-2)/(L)_(r-2)=p^2(1+O_r(1/p)). The right side in (1) is

    p^(r(r+1)-1) (1+O_r(1/p)).

Indeed the subtracted v has relative order O(p^(1-r)) in the bracket, which is O(1/p) for r>=2. The left side expands to

    p^(r(r+1)-1)[-(r-1)a-r ell+O_r(1/p)];

the falling-factorial corrections are relative O(p^-r), so absorbed in the error. Hence -(r-1)a-r ell>=1-O_r(1/p). As n=L+d+1, we obtain the coefficient at p^r at most 1-1/r-(r-1)a/r <= (r-1)/(2r)+O_r(1/p), proving (2). For q<=Q apply the increasing main terms at Q and enlarge the fixed error constant. In the projective construction with prime power s, q0/2=s^r+(1/2)s^(r-1)+O_r(s^(r-2)), n0=s^(r+1)+s^r+O_r(s^(r-1)). Expanding in q0/2 gives exactly (2) to this precision. This is a sharp limsup statement, not an assertion of a second-order expansion for every Q (prime gaps and other construction issues remain).

## 5. New exact finite order at every projective budget

For any integers p>=2, r>=2, put

    S=1+p+...+p^(r-1), D=S+p^r=pS+1,
    N=1+pD, Q=2D-S=D+p^r.

If gamma_t(G)>=r+2 and q(G)<=Q, then n<=N. For every prime power p, equality is attained by the construction in Section 2; thus F_(r+2)(Q)=N at these budgets.

We use the elementary Schoenheim covering bound: to cover all s-subsets of v points by blocks of size <=k, the number of blocks is at least
ceil(v/k * ceil((v-1)/(k-1) * ... ceil((v-s+1)/(k-s+1))...)).
Induction proves it: each point has a derived (s-1)-cover, and counting point-block incidences bounds the number of blocks. When each of the s ratios is strictly larger than the integer p, the bound is at least 1+p+...+p^s. When the first ratio equals p and all remaining ratios are strictly larger, it is at least p(1+...+p^(s-1)).

Suppose n>=N. First d>=D-1: for any x, the d_x+1 closed blocks containing x cover the r-subsets of the other n-1 vertices, each with residual size <=d. If d<=D-2, all r ratios exceed p (n-1>=pD), so d_x+1>=D, contradiction. Write d=D+a with integer a>=-1. At a maximum-degree root, use the local cover of L=n-d-1 points with d blocks of cap b=Q-d-1=p^r-1-a (the actual cap can only be smaller). Since N>Q, the cover is nonvacuous and b>=r.

If n>=N+1, L>=p^(r+1)-a, so L-pb>=p+(p-1)a>=1. All r ratios exceed p, in particular the inner r-1 recursion gives at least S. Counting point-block incidences forces d b>=L S. But direct substitution gives

    L S-d b >= S+a(a+1)>0,

contradiction. This proves the claimed finite upper bound for the full budget q<=Q, not merely q=Q.

### Equality structure and exact converse

At n=N, L=p^(r+1)-1-a and L-pb=(p-1)(1+a)>=0. The inner r-1 ratios are strictly above p even when a=-1 and L=pb, as r>=2. Again d b>=L S, now L S-d b=a(a+1), forcing d=D-1 or D.

If d=D-1, applying the rooted closed-block covering bound at each x gives d_x+1>=D, so H is regular of degree D-1. If d=D, the rooted cover has n-1=pD points and cap D, hence first ratio p and other ratios >p. Each point has replication at least S, so d_x+1>=pS=D-1. Equality here would force all these blocks to attain cap D, but the block centered at x has residual size d_x=D-2. Thus d_x>=D-1 in all cases.

For each x, its local r-cover has cap b_x=Q-d_x-1 and v_x=N-d_x-1. With d_x in {D-1,D}, the inner r-1 recursion gives replication at least S, and d_x b_x=v_x S exactly. Consequently all neighbor blocks have size b_x and every outside point lies in precisely S blocks. This proves that every H-edge has union Q (in particular q=Q), and every H-nonedge has codegree S. For an H-edge xy, its codegree is d_x+d_y-Q.

Let A be H's adjacency matrix and M=A+diag(1_{d_x=D-1}). Then M is symmetric zero-one, every row sum is D, all distinct row dot products equal S (for an edge add the diagonal contributions; for a nonedge no adjustment). Hence

    M^2=p^r I+S J.

It is a symmetric (N,D,S) incidence design with a polarity, loops at absolute points. Conversely take any symmetric zero-one matrix M with these parameters and row sum D. Remove loops to form H, let G=complement(H). All H-edge unions are Q; G is connected of diameter two because N>Q. It gives an extremizer if and only if every (r+1)-set of points is contained in some **closed H-neighborhood**, i.e., a row support augmented by its own index. This is an exact characterization by incidence and a covering property; we do not assert that every symmetric design with these parameters has the covering property, or that every extremizer must already be a classical projective-space polarity. The latter geometric classification remains open here.

For completeness every such extremizer has gamma_t exactly r+2. Every closed neighborhood has size <=D+1, and

    (N)_(r+2)/(D+1)_(r+2) > p^(r+2) > N.

Indeed the ratios for indices 0,1,2 are p-(p-1)/(D+1), p, p+(p-1)/(D-1); the product of the first and third exceeds p^2, and all later ratios exceed p. Also N=1+...+p^(r+1)<p^(r+2) for p>=2. Counting (r+2)-sets therefore guarantees one not in any closed neighborhood, hence a TDS of size r+2. The spectrum of M on the all-ones orthogonal complement is +/-p^(r/2), so if p^r is nonsquare, irrationality of that eigenvalue and integrality of trace force equal multiplicities and exactly D absolute points.

## 6. Exact diagnostic and limits

Run [second_order_agent27.py](../sims/second_order_agent27.py) with Python 3 (standard library). Seven explicit projective examples (p,r)=(2,2),(3,2),(5,2),(7,2),(2,3),(3,3),(2,4): 180363 exact r-subset checks of local block multiplicities against independent finite-field row reduction, exact graph q and TDS basis, normalized-rank inequality and exact rational convergence tests for r=2..8. All PASS. The proofs above are analytic and do not depend on these tests. The Schoenheim argument is valid for composite integer p as an upper bound; existence at those non-prime-power budgets and geometric classification of all equality designs are not settled. No new original problem count is claimed for any companion.
