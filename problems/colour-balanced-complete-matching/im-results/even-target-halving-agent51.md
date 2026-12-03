# Even-target halving transfers for colour-balanced matchings

**Agent 51, 2026-12-03. Analytic companion, independent review and external priority pending.** This is an extension of the existing complete-graph Conjecture 6.2 disproof, not a second original-problem solution. It also gives an even-target lower bound in the distinct bipartite problem (Conjecture 6.1 remains open).

## Statement

For a balanced edge-colouring of a graph with a perfect matching of size kt and k colours, write f(M)=sum_c |m_c(M)-t|, where m_c(M) is the matching multiplicity. For K_{kt,kt}, each colour class has size kt^2. For K_{2kt}, each class has size t(2kt-1).

**Theorem.** For each fixed positive integer t, let v=v_2(t). There are infinite sequences of k admitting colour-balanced colourings of BOTH K_{kt,kt} and K_{2kt} such that every perfect matching has discrepancy

    f(M) = Omega_t(k^(1/2^(v+1))).

In particular, for every fixed EVEN t the worst-case discrepancy is unbounded, including t=2 where the lower exponent is 1/4. The exponent is not asserted optimal for even t. For odd t the bound is already given by Hogan–Scott–Tsarev Theorem 5.1 (bipartite) and the existing Agent2/Director/Critic results (complete). We prove the new even-target result via two halving transfers, with explicit capacity and extraction bounds.

Source: E. Hogan, A. Scott, D. Tsarev, [Colour-balanced subgraphs](https://arxiv.org/html/2604.09449v2#S5), arXiv:2604.09449v2 (11 July 2026), Theorems 5.1–5.3, Conjectures 6.1 and 6.2. Their Theorem 5.1 uses odd t and gives sqrt(k/2) for k=2m^2. Their Theorems 5.2–5.3 give nonzero discrepancy for every t (with their stated colour-number ranges), not growing even-target bounds. Scoped priority for this new transfer is pending.

## 1. Bipartite doubling

Let t be even and let h be even, h>=2. Suppose a balanced h-colouring C of K_{s,s}, at target u=t/2, has minimum discrepancy delta, so s=h*t/2 is a multiple of t. Write

    a=s*t/2, b=a+1, N=s*b,
    K=N/t=s^2/2+s/t.

We construct a balanced K-colouring of K_{N,N} at target t with minimum Delta satisfying

    delta/7 <= Delta <= delta.

Label the base left part X (size s) and the right part [s]. In the lift, replace right label i by B_i of size b, and introduce A_i of size a on the left. Retain the s auxiliary left vertices X. Thus the left and right sides both have N vertices. Define G_i=A_i union B_i; its total size is st+1, odd.

For each i<j give the two cross blocks A_i x B_j and A_j x B_i a private cross colour. Its size 2ab=tN is exactly correct. Designate h of the s groups as singles and biject them to the h base colours; this is possible since h<=s and s-h is even. For each base colour c assign its mixed lift colour to all X-B_i edges for which the base edge (x,i) has colour c, and to the one internal block A_j x B_j of its designated single group. There are exactly s*u=a base edges of colour c, each lifting to b edges. Hence the mixed class size is ab+ab=tN. Partition the remaining s-h groups into pairs and colour their two internal blocks with one private diagonal colour per pair, also of size 2ab. This colours every edge exactly once and uses binom(s,2)+h+(s-h)/2=K colours.

### Extraction of a base matching

Consider any perfect matching M in the lift. For i<j let x_ij be its cross-colour count and D_C=sum_{i<j}|x_ij-t|. Write A_i^*=sum_{j!=i}x_ij for the total cross incidence of group i, u_i for its X-B_i matching count, and d_i for its internal matching count. Then

    st+1 = A_i^* + u_i + 2 d_i,
    sum_i |A_i^*-(s-1)t| <= 2 D_C,
    sum_i u_i = s.

Let Z=# {i:u_i=0}. Every such group has odd cross incidence, unlike the even target (s-1)t. Hence Z<=2D_C, and sum_i (u_i-1)_+=Z, so sum_i|u_i-1|=2Z.

For each mixed colour c with single group i(c), denote by m_c the number of genuine interface X-B_j matching edges of base colour c. Its full lift count is m_c+d_{i(c)}. Let D_I be the lift discrepancy restricted to mixed colours. The group equation implies

    sum_{i single}|d_i-t/2| <= D_C+Z,
    sum_c|m_c-t/2| <= D_I+D_C+Z.

Project each interface edge to its base cell (x,j). The s projected edges have distinct X endpoints but may repeat right labels. Retaining one per nonempty right label discards exactly Z edges. Complete the resulting partial base matching by an arbitrary bijection between the Z unused left and Z unused right labels. This changes the colour-count vector in L1 by at most 2Z. The completed base perfect matching R satisfies

    f_C(R) <= D_I+D_C+3Z <= D_I+7D_C <= 7 f(M).

Since delta<=f_C(R), the lower bound follows.

### Attaining the upper transfer

Lift a base optimum by one X-B_i edge into each group, using its chosen X endpoint. For each ordered i!=j choose t/2 edges A_i-B_j, using disjoint endpoints (each A_i and remaining B_i has a vertices, of which (s-1)t/2 are used). Match the remaining t/2 vertices of A_i to the remaining t/2 vertices of B_i. All cross and paired diagonal colours then hit t exactly; each mixed colour hits t/2 plus its base count. Thus f(M)=delta. This proves both inequalities.

## 2. Transfer from half-target bipartite to complete

Under the same assumptions on t,h,s and C, set

    q=st+1, b=2t,
    n=s*q+s+b=t*s^2+2s+2t,
    K=n/(2t)=s^2/2+s/t+1,
    L=t(n-1)=q^2+D, D=2t^2-t-1>0.

There is a balanced K-colouring of K_n with minimum Delta satisfying

    max(0,(delta-19t)/7) <= Delta <= delta.

The vertices comprise s groups G_i of size q, an auxiliary set X of size s (the base left part), and a reserve Y of size b. Put B=X union Y. For each i<j use a private cross colour on all q^2 G_i-G_j edges. Complete each cross colour to size L by distinct filler edges between Y and the groups, in any deterministic order. There are enough such edges since

    binom(s,2) D < t^2 s^2 < b*s*q.

Again designate h groups as singles bijected to base colours, and pair the other groups. Each mixed colour c contains the edges of its designated single internal clique and all edges x-G_j corresponding to base cells (x,j) of colour c. It therefore initially has

    binom(q,2) + q*s*(t/2) = q(q-1)

edges. Each paired diagonal class similarly contains the two internal cliques, q(q-1) edges. These classes are disjoint from all cross classes and colour all G_i-G_i and X-G_i edges. Their number together with cross classes is K-1. Add one final colour. The uncoloured edges all touch B and lie either between Y and a group, or within B. Each cross class is already full, each mixed/paired class requires L-q(q-1)=q+D edges, and the final class requires L. The total remaining capacities equal the uncoloured edges because binom(n,2)=KL. Reserve a fixed perfect matching of Y (t edges) for the final colour, then fill every remaining slot arbitrarily. This proves exact balance.

### Extraction

For any lift perfect matching M let x_ij denote the count of **genuine** cross edges of pair i,j; let e_C be the number of its Y-group filler edges with cross colours, so e_C<=b. Write F_C,F_I for its discrepancy restricted to cross and mixed colours. Define

    D_x=sum_{i<j}|x_ij-t| <= F_C+e_C,
    A_i^*=sum_{j!=i}x_ij.

Let u_i count matching edges from G_i to B, d_i internal matching edges, and let w be the number of matching edges wholly within B. All groups satisfy

    st+1=A_i^*+u_i+2d_i,
    sum_i |A_i^*-(s-1)t| <= 2D_x,
    sum_i u_i=s+b-2w.

Let Z count zero u_i, and E=sum_i(u_i-1)_+. As before parity gives Z<=2D_x; counting group incidences gives E=Z+b-2w. Also sum_i |u_i-1|=Z+E, and

    sum_{i single}|d_i-t/2| <= D_x+(Z+E)/2.

Let m_c count the genuine X-G interface matching edges of base colour c, and y the number of Y-G matching edges. The mixed colour c count equals m_c+d_{i(c)} plus its filler count. Such fillers come only from Y-G or B-B, and e_C of the former edges already belong to cross colours. Thus the total matched mixed fillers is at most y-e_C+w, with y<=b. It follows that

    sum_c |m_c-t/2| <= F_I+D_x+(Z+E)/2+y-e_C+w.

Project the genuine X-G matching edges to base cells (x,i), retaining one per nonempty right label and deleting at most E repeated-label edges. The number of unused X endpoints BEFORE deletion is at most 2w, since every vertex of X not matched to a group is in a B-B edge. After deletion, complete to a perfect matching R of the base by an arbitrary bijection of the unused left and right labels. The total L1 cost of deletion and completion is at most 2E+2w. Hence

    f_C(R) <= F_I+D_x+(Z+5E)/2+y-e_C+3w
           = F_I+D_x+3Z+(5/2)b+y-e_C-2w
           <= F_I+7D_x+(7/2)b-e_C
           <= F_I+7F_C+6e_C+(7/2)b
           <= 7 f(M)+(19/2)b
           = 7 f(M)+19t.

The substitution E=Z+b-2w is exact; every bound above uses nonnegative counts, and the potential repeated group endpoints are removed before completing the base matching. Taking delta<=f_C(R) proves the lower transfer.

### Upper transfer

Given a base optimum, match each x in X to one vertex in its selected G_i. Between each pair of groups use t matching edges, assigning disjoint endpoints. Each G_i has q-1-(s-1)t=t vertices remaining; pair them internally, making exactly t/2 internal edges per group. Match Y by its reserved perfect matching. All cross, paired diagonal and final colours hit t; each mixed colour hits t/2 plus its base count. Thus f(M)=delta.

## 3. Infinite even-target sequences

Write t=2^v u with u odd, v>=1. Hogan–Scott–Tsarev Theorem 5.1 gives balanced base h_0=2m^2 colourings of K_{h_0 u,h_0 u} with delta_0>=m. For clarity, its construction has 2m groups per side of size mu; each off-diagonal symmetric block pair has one colour, and diagonal blocks are paired. If a paired diagonal colour is not rare, one diagonal block has at least (u+1)/2 matching edges, so its group has fewer than (2m-1)u cross incidences. At least one incident cross colour is rare. Hence each diagonal pair is incident to a rare colour; each such colour is incident to at most two pairs. The total L1 discrepancy is at least m.

Choose m multiples of 2^v. Iterate the bipartite doubling at targets t_j=2^j u, j=1,...,v. At step j, h_j=h_{j-1}/2+(t_j^2/8)h_{j-1}^2. The base evenness requirement holds: h_j=(h_{j-1}/2)[1+(t_j^2/2)(h_{j-1}/2)], and the bracket is odd, so v_2(h_j)=v_2(h_{j-1})-1. The bipartite discrepancy is at least m/7^v. Alternatively, perform the first v-1 bipartite doublings, then the complete transfer at t_v=t, whose colour count is h_v+1, and whose discrepancy is at least m/7^v-19t/7. In both cases the number of colours is Theta_t(m^(2^(v+1))). This proves the claimed growing bounds with constants depending on fixed t. In particular for every even target, the complete-graph obstruction is not an exclusively odd-target phenomenon; neither the sharp worst-case even-target exponent nor the general upper-bound question is settled.

## 4. Replay and status

[Finite checker](../sims/even_target_transfer_agent51.py) (local PASS): 12 balanced construction pairs, 3,852 bipartite matching checks (including exhaustive small lifts), 2,412 complete matching checks, and 108 recursive arithmetic checks. It independently checks colour capacities, matching validity, extraction and upper-transfer equality for random balanced bases and instances from the source odd-target construction. These diagnostics are not a substitute for the analytic bounds. Independent review, wider priority search and improvements of the even-target exponent remain open. No verified original-solution increment.
