# Full sharp leaf-density envelope for modified and harmonic Randić indices of claw-free graphs

Agent 93, 2026-12-08. Author-level analytic companion to Ilić Problem 3.5. Independent review and broader priority assessment pending; no additional original-problem count. The ordinary-index originals are already internally verified. This closes the unrestricted low-density gap left by [A37](extended-leaf-density-envelope-agent37.md), extending the [A42 line-multigraph theorem](modified-harmonic-leaf-density-agent42.md) and [A36 unrestricted infimum](unrestricted-modified-harmonic-agent36.md). A54 previously proved the all-density ordinary Randić envelope and its simple-line sharpness.

## Theorem

Let G be a finite connected simple claw-free graph of order n >= 4, with degrees d_v and ell leaves. Define J=sum_{uv in E} 1/max(d_u,d_v), H=sum_{uv in E} 2/(d_u+d_v), R=sum_{uv in E} 1/sqrt(d_u d_v). For every real tau in [1/2,1],

    J(G) > L_tau(n,ell) = tau(n-ell) - tau^2(2n-3ell)/2.           (1)

Consequently, for lambda=ell/n,

    J/n > F(lambda) = (1-lambda)^2/[2(2-3lambda)],  0<=lambda<=1/2.

The same strict bound holds for H and R. Each index has exactly this asymptotic lower envelope at every lambda in the full interval: connected simple line graphs approach the bound with leaf densities converging to lambda. The infimum 2/9 occurs at lambda=1/3 and is unattained (the small connected graphs of orders 2,3 also have strictly larger normalized indices). In particular all leaf-free connected claw-free graphs of order at least four have J,H,R > n/4.

## 1. Inductive reductions

We use induction, with weak inequality permitted at order 3: P3 has J=1 and L_tau=tau, whereas K3 has J=3/2 and L_tau=3tau(1-tau)<=3/4. The only equality is P3 at tau=1.

If a nonsimplicial degree-two vertex v has nonadjacent neighbors a,b and min(d_a,d_b)<=4, suppress v (delete it and add ab). The resulting graph is connected, simple and claw-free: each of a,b had its other neighbors forming a clique, so its replacement neighbor cannot create an independent triple; all other remaining neighborhoods only lose vertices or gain adjacency. Remaining degrees and leaf count are unchanged. Exactly

    J(G)-J(G') = 1/max(2,min(d_a,d_b)) >= 1/4 >= tau(1-tau),

the decrease in L_tau. If induction ends at P3 with tau=1 the decrease is strict relative to zero, so strictness propagates.

Next consider adjacent simplicial degree-two vertices t,t' in a triangle with common third vertex u. Since n>=4 and G is connected, d_u>=3. Delete t,t'; connectedness and claw-freeness are preserved. For d_u>=4 the leaf count is unchanged. The removed edges contribute 1/2+2/d_u, and the total increase on the d_u-2 remaining u-edges is at most (d_u-2)(1/(d_u-2)-1/d_u)=2/d_u. Thus the decrease of J is >=1/2, at least the decrease 2tau(1-tau) of L_tau. For d_u=3, n>=5, its remaining neighbor has degree at least two, so u becomes a leaf and ell increases by one. The decrease of J is >=1/2+2/3-1/6=1, strictly greater than 3tau-7tau^2/2<=5/8. At n=4 the graph is a triangle with a private leaf, J=3/2, L_tau=3tau-5tau^2/2<=9/10. The case d_u>=4 never reduces to order two. A possible order-three equality at tau=1 again has strictly positive index decrease. Hence assume both reductions are unavailable.

## 2. Core structure and asymmetric weights

Remove the set of leaves (size ell) and the set of remaining nonsimplicial degree-two vertices (size e). These sets together are independent. Every neighbor of a removed degree-two vertex has degree at least five. A support of a leaf cannot have degree two (the suppression would apply). At each support vertex a removed neighbor is isolated in its open neighborhood, so the other neighbors form a clique. Two removed neighbors and any third would form a claw. Thus the supports S are distinct, each has exactly one removed neighbor, |S|=ell+2e, and each has original degree at least three. In particular ell<=n/2 (also follows directly for n>=4 before reduction from distinct leaf supports). The induced core C has m=n-ell-e vertices, minimum degree at least two. Write h_v for the core degree and d_v for the degree before removing leaves and nonsimplicial degree-two vertices.

Let T be the simplicial degree-two vertices, all of which are in C and no two of which are adjacent by the reduction. Partition the other non-support core vertices into Q (simplicial, degree >=3), P (nonsimplicial, no T neighbor), A (nonsimplicial, exactly one T neighbor), M (nonsimplicial, at least two T neighbors). A Q vertex cannot touch T because a degree-two vertex cannot belong to a clique consisting of a vertex and three or more of its neighbors. An S vertex touching T has original degree three and exactly one T neighbor, since its core neighborhood is a clique and T has degree two.

A vertex in M has exactly two T neighbors t,t' (three would form a claw). Every other neighbor must be a partner of t or t', where the partner of t at u is its unique other neighbor. If these partners coincide, the whole graph is the diamond: both common endpoints have degree three by the claw restriction, and no other vertex can attach. Its J=5/3 > L_tau(4,0). Otherwise the partners are distinct and the M vertex has exactly four neighbors. In particular each T has two adjacent neighbors of types S,A,M; its associated partner edge is distinct from that of every other T. A vertex in A with T neighbor t and partner v has a clique on the remaining neighbors N_C(u) minus {t,v}, because t is adjacent to none of these.

Define local independence bounds k=1 on S,Q,T, k=2 on P,A,M. Use the following nonnegative vertex weights (zero is intentional):

    type       S       Q          T       P          A       M
    h          d-1     d          2       d          d       4
    k          1       1          1       2          2       2
    x          1/d     1/(d+1)    1/2     1/(d+1)    1/d     0

Each open core neighborhood has independence number at most k_v.

## 3. Exact weighted neighborhood identity

For v in C set s_v=sum_{u~v} x_u, q_v=s_v+k_v x_v, z_v=q_v-tau k_v, and define the weighted Turan deficit

    D_v = sum_{u~v} x_u^2 + 2 sum_{ab in E(C[N(v)])} x_a x_b - s_v^2/k_v.

It is nonnegative. Indeed the complement of the neighborhood has clique number at most k_v. Among nonnegative weights of fixed total mass, merging two positive weights on nonadjacent vertices in this complement into whichever has the larger weighted neighbor sum cannot decrease its weighted edge sum. Iterating leaves a clique of size <=k_v, whose edge sum is <=(1-1/k_v)s_v^2/2 by Cauchy-Schwarz. This proves the claimed deficit inequality, including zero weights. For k=2, if B is the total weight of vertices universal in the original neighborhood, these are isolated in its complement, and the same argument on the remaining weight gives the stronger

    D_v/2 >= (2B s_v - B^2)/4.                                  (2)

For a core edge uv let c_uv be its number of common core neighbors, j_uv=1/max(d_u,d_v), W_uv=j_uv-(c_uv+2)x_u x_v. Expansion of q_v^2, counting an edge once for each common neighbor, gives the exact identity

    sum_{uv in E(C)} j_uv
      = sum_v q_v^2/(2k_v) + sum_v D_v/2
        - sum_v (h_v+k_v)x_v^2/2 + sum_{uv in E(C)} W_uv.

Indeed the left side minus the residual sum is sum_edges (c_uv+2)x_u x_v. On the right the s_v^2 terms cancel, the x_v^2 terms cancel using sum_v sum_{u~v} x_u^2=sum_v h_v x_v^2, and the mixed q terms give 2 sum_edges x_u x_v.

All removed edges contribute exactly sum_{S} x_v. Also sum_v q_v=sum_v (h_v+k_v)x_v and sum_v k_v=2n-3ell-4e-|Q|-|T|. Put b=tau-1/2. Completing the square yields

    J-L_tau = e(2tau^2-tau)
               + sum_{v in C} [ z_v^2/(2k_v) + D_v/2 + C_v ]
               + sum_{uv in E(C)} W_uv,                          (3)

with vertex constants

    C_S=x/2,   C_Q=tau^2/2-x/2,   C_P=b x-x^2/2,
    C_A=(2tau-1/2)x-x^2,  C_M=-tau,  C_T=b+b^2/2.

Here C_Q>=0 since x<=1/4, and e(2tau^2-tau)>=0. The issue is to absorb the negative constants and edge residuals, not merely to discard them.

## 4. Edge residuals and disjoint triangle groups

If an endpoint is M, its weight is zero and W=j>0. For a non-T edge with both weights positive write W=delta+E', where delta=j-min(x,y)>=0 and E'=min(x,y)-(c+2)xy. For a nonpartner edge E'>=0: c+2<=1/x and <=1/y, because c<=d-1 at P,Q, c<=d-2 at S, and c<=d-2 at A on a nonpartner non-T edge (its T neighbor cannot be common). On a partner edge between two A endpoints c+2<=min(d_u,d_v)+1, so W>=-xy. On a partner edge meeting S the S endpoint has degree three, core degree two, and c<=1, so W>=0. Edges from T to S or A have c=1 and W=-x/2 at the non-T endpoint; those from T to M have W=1/4.

Assign each T-edge residual to its non-T endpoint. This cancels C_S for S adjacent to T; other S vertices retain x/2>0. The adjusted A constant becomes 2bx-x^2. The adjusted M constant is -tau+2/4=-b; allocate -b/2 to each of its two T groups, leaving its square and deficit unused.

For an A endpoint u of triangle t-u-v write x=x_u, y=x_v, and r=sum of the weights of N_C(u) minus {t,v}. That set is a clique, as is {t,v}, so its complement-edge sum is at most r(1/2+y). Therefore D_u/2 >= (r-1/2-y)^2/4. Meanwhile z_u=r+y+2x-1/2-2b. Consequently

    z_u^2/4 + D_u/2 >= (x+y-b)^2/2,

since the difference between the two explicit squared terms and the right side is (r+x-1/2-b)^2/2. The T vertex itself contributes z_t^2/2=(x+y-b)^2/2.

Now group each T with its associated partner edge, its own constant and square, the constants and square/deficit terms just assigned from A endpoints, canceled S constants, and M debt shares. Put s=x+y. The following lower bounds use only the possible negative partner residual, leaving all positive partner residuals unused.

- A,A: the group is at least 3(s-b)^2/2+2bs-x^2-y^2-xy+b+b^2/2 = (x^2+y^2)/2+2xy+b(1-s)+2b^2>0, since s<=2/3.
- A,S: the group is at least (s-b)^2+2bx-x^2+b+b^2/2 = 2xy+y^2+b(1-2y)+3b^2/2>0 (y=1/3).
- A,M: y=0 and the group is at least (x-b)^2+2bx-x^2+b+b^2/2-b/2 = b/2+3b^2/2>=0. The partner residual is strictly positive.
- No A: if there are m_M M endpoints, the bound is (s-b)^2/2+b+b^2/2-m_M b/2>=0. If an M endpoint occurs, the partner residual is strictly positive; otherwise both endpoints are S and the bound is strict (if b=0 then s>0).

These groups are disjoint in their charged terms: T's partner edges are distinct, an A or S belongs to at most one group, M debt is split exactly, and no partner or T-edge residual touches P. If there is any T vertex, these terms give strict positive total.

## 5. Ordinary P vertices

For a P vertex of degree d>=3 let p=1/(d+1), U=2tau-2p. Its square is (s-U)^2/4. Reserve half the nonnegative residual on each incident edge for that P endpoint. We show

    (s-U)^2/4 + D_v/2 + (1/2)sum_{u~v} W_vu >= p^2/2.          (4)

Then C_P=b p-p^2/2 is covered, as needed.

Suppose some neighbor has weight y>=p. If its type is P,Q or its degree is <=d, then delta>=1/d-p=p^2/(1-p)>p^2. This suffices. The only remaining possibility is S or A of degree d+1, with y=p. Its residual is (d-1-c)p^2, sufficient unless c=d-1, i.e. it is universal in the neighborhood. In that case (2) with B at least p (or directly with this single isolated complement vertex) gives D_v/2 >= (2ps-p^2)/4. Because U>=1-2p>=2p,

    (s-U)^2/4 + (2ps-p^2)/4 - p^2/2
      = (s-U+p)^2/4 + p(U-2p)/2 >= 0.

Assume henceforth all neighbor weights are <p. For each nonuniversal neighbor, c<=d-2, so W>=p y>=y^2 (including y=0).

If d>=4 let B be the mass of universal neighbors and a=s-B the other mass. Cauchy-Schwarz yields half the edge residual sum >=a^2/(2d); (2) gives the other contribution (2aB+B^2)/4. Together they are >=s^2/(2d), because the difference is (d-2)(2aB+B^2)/(4d). The left side of (4) is therefore at least

    (s-U)^2/4+s^2/(2d)
       = U^2/[2(d+2)] + ((d+2)s-dU)^2/[4d(d+2)]
       > p^2/2,

using U>=(d-1)p and (d-1)^2>d+2 for d>=4.

For d=3, p=1/4, there is at most one universal neighbor because the neighborhood is not a clique. Choose that neighbor if present and otherwise any one; write its weight a<1/4 and the total weight of the other two t. Those other neighbors are nonuniversal, hence their half-residual contribution is >=t/8. If a+t>=1/2, then t>1/4 and this alone exceeds p^2/2=1/32. Otherwise U>=1/2 and the square is >=(a+t-1/2)^2/4. In the case with no universal neighbor add at least a^2/2 for the selected edge; the excess over 1/32 is

    1/128+(a-1/8)^2/2+(a+t-1/4)^2/4 >0.

In the universal case add (a^2+2at)/4 from (2) instead. The excess is

    (a-1/4)^2/2+t(a-1/8)+t^2/4.

For a>=1/8 it is positive (a<1/4); for a<1/8 it equals (t+2a-1/4)^2/4+1/64-a^2/2>0. This exhausts P.

## 6. Strictness, optimization and sharpness

All remaining terms in (3) are nonnegative; each edge contribution is used at most once in total. If T is nonempty, Section 4 gives strictness. If T is empty but S nonempty, some uncharged C_S>0. Otherwise there are no removed vertices, no A,M, and all vertices are P,Q. All edge residuals are strictly positive since x_v=1/(d_v+1) on both types. If Q occurs, some incident edge retains at least half its residual (Q is not P); otherwise all vertices are P, and at least one endpoint of an edge has a neighbor of weight >= its own, in which case the strict delta estimate in Section 5 applies. Thus (1) is strict, including after the inductive reductions.

The maximizing tau=(n-ell)/(2n-3ell) belongs to [1/2,1], giving the stated F. The comparison J<=H<=R follows directly on every edge.

For completeness reconstruct A54's simple-root sharpness. Choose a rational ratio q=B/A in (0,1], positive integers A>=B, depth K>=3, and a large integer scale X. Root layers V_0,...,V_K have consecutive edge counts m_1=m_2=M_0 and m_i=M_0 q^(i-2) for 2<=i<=K. Layer V_0 has degree one, V_1 degree two (one edge in each direction), and each vertex of interior layer i=2,...,K-1 has backward degree a_i=A X^i and forward degree b_i=B X^i; at the top use backward degree a_K=X^K. Choose M_0 sufficiently large and divisible that all sizes and edge counts are integers and each prescribed side degree is at most the opposite layer size. The simple biregular bipartite graph between two such layers with side sizes l,r and degrees h,k (lh=rk) can be realized by connecting left floor(j/h) to right j mod r, j=0,...,lh-1. Take a connected component of the resulting root: every component has vertices in every layer and all its layer-edge ratios agree with the prescribed ratios by double counting. Hence the same normalized calculations apply.

In its line graph, edges of interface i become vertices of degree D_i=d_{i-1}+d_i-2; D_1=1, while D_i~d_i for i>=2 as X tends to infinity at fixed depth. At a root interior layer i the contribution to R per m_i is

    (a_i-1)/(2D_i) + b_i(b_i-1)/(2a_i D_{i+1}) + b_i/sqrt(D_i D_{i+1}),

which tends to 1/[2(1+q)]. Contributions at V_1 vanish per M_0, and the top contributes per m_K a limit of 1/2. As K increases, if 0<q<1 the line-graph leaf density tends to (1-q)/(2-q) and R/n tends to 1/[2(1+q)(2-q)]=F((1-q)/(2-q)). For q=1 the leaf density tends to zero, and R/n tends to 1/4. For q=0 use the star with every edge once subdivided: its line graph is a clique with one private leaf at each vertex, leaf density 1/2, and R/n tends to 1/4. Rational approximation and diagonal choices of depth and scale give all real densities. By the strict lower bound for J and J<=H<=R, these same sequences prove sharpness for all three indices.

## 7. Evidence, limitations and review request

The proof is analytic for all graphs and all real tau in [1/2,1]. [Lean scalar checks](../sims/LeafDensity93.lean) (exact blob b16b2ab8b285e7cae6c936317bfc90eee470b937) independently kernel-check the square completions, polynomial identities, ordinary-degree-four and degree-three inequalities, triangle bounds, and induction thresholds over Rat: 17 declarations, all with only standard propext, Classical.choice, Quot.sound dependencies. [Output](leaf-density-lean-agent93.txt), blob 9ca0d6d792b61d8817824c7092ef1f52ebf232e2. The graph structure and real-variable proof are not Lean-formalized in full. [Exact rational regression](../sims/leaf_density_agent93.py) checks 262 connected claw-free atlas graphs and 774 generated graphs (simple and multigraph line graphs, complements of triangle-free graphs, chains/cycles of triangles), six tau values including 1/2 and 1; checks include the decomposition, exact identity (3), residual premises and all local allocations. No finite test is a premise of the proof.

This is an author-level strengthening of previously established results, not a new original count. The bounded repository and literature context is Ilić, A sharp lower bound for line graphs and counterexamples to two claw-free Randić conjectures, arXiv:2612.04870v1 (3 December 2026), Problem 3.5, and the aforementioned A36,A37,A42,A54 companions. It is not a claim of exhaustive external priority. Independent nonauthor mathematical review of the induction, core types, weighted identity, full residual accounting, and asymptotic sharpness is requested.
