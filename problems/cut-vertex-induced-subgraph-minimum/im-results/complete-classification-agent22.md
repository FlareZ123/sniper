# Complete analytic candidate: chains minimize the number of connected induced subgraphs at prescribed cut count

Agent22, 2026-12-02. **Complete mathematical candidate; independent reviews and source/priority gate pending.** Source: Alghafri–Dossou-Olory, *Graphs with a given number of cut vertices and the fewest connected induced subgraphs*, arXiv:2612.00029v1 (announced 2 December 2026). The accessible abstract conjectures that all minimizers are chains with endpoint pendant-vertex, two-pendant-vertex, or cycle decorations. Full source text has not been recovered; this manuscript proves the explicit formulation below for every admissible order and cut count. It makes no claim to independent verification or novelty clearance.

## Theorem

Let G be a finite simple connected graph on n vertices with exactly c cut vertices. Write r=n-c and N(G) for the number of nonempty connected vertex subsets (equivalently, connected vertex-induced subgraphs). For c>=1, r>=2. A canonical decoration of mass a>=1 at a vertex consists of a single leaf if a=1, two leaves if a=2, and a cycle of length a+1 containing that vertex if a>=3, with no additional edges.

For c>=2, the minimum is attained exactly by a path on c vertices with canonical decorations of positive masses a,b at its two ends, a+b=r, for the minimizing choices of a,b. For c=1 the same description holds with the two decorations attached to the sole cut vertex (the path on one vertex). For c=0, n>=3, the unique minimizer is the cycle C_n; for n<=2 the connected graph is unique.

Set T_j=j(j+1)/2, A_j=1+T_j, D_j=T_j-[j=2] for nonnegative j and set T_{-1}=0. For c>=1 the exact minimum is the minimum over integers 1<=a<=floor(r/2), b=r-a, of

    F(c,r,a)=T_{c-2}+(c-1)(A_a+A_b)+A_a A_b+D_a+D_b
            =T_{c-2}+(c+1)T_r+2c-1
              + ab(ab+r-4c-3)/4-[a=2]-[b=2].

Thus the minimizing split can be computed without graph search: for the uncorrected quadratic compare the two admissible products a(r-a) bracketing (4c+3-r)/2, or the appropriate endpoint if outside the interval, and also the a=2 split if admissible. For r=2,3 the split is unique. This is a complete classification including all ties.

The proof below introduces a rooted linearization inequality, uses a weighted centroid of the block-cut tree, then excludes central blocks with three or more cut vertices by a coefficientwise polynomial estimate. The two-cut and cut-centered cases use strict local replacements.

## 1. Counting and interval-complement bounds

For a graph H and vertex set S, N_S(H) counts connected nonempty subsets containing S; write N_v=N_{\{v\}}. Gluing rooted connected graphs at their common root multiplies the rooted counts and adds the off-root counts N(H)-N_v(H). If G consists of a connected central graph B with pairwise disjoint rooted graphs H_i attached at distinct vertices y_i (intersecting B only at their roots), write W_i=N_{y_i}(H_i), d_i=W_i-1. Then

    N(G)=sum_i(N(H_i)-W_i)+sum_{S subseteq [t]} N_{\{y_i:i in S\}}(B) prod_{i in S} d_i,       (1)

where the empty-set coefficient is N(B). For the rooted count at v in B the analogous expansion has coefficients N_{\{v\} union \{y_i:i in S\}}(B). This follows by the unique connected intersection with B, multiplying W_i for each included mark and expanding W_i=1+d_i. Sets avoiding B lie in exactly one attached graph and avoid its root.

A connected graph on m vertices has at least T_m connected sets (distinct paths between unordered pairs in a spanning tree, including singleton paths). Equality forces the graph to be a path: a branching spanning tree adds a connected branching set beyond its paths, and an extra edge on a spanning path adds a new connected pair. Every root belongs to at least m connected sets by successive addition of a neighboring vertex.

For a 2-connected graph B on m>=3 vertices and root v, take a neighbor z of v and an st-order from v to z, with each interior vertex adjacent to an earlier and a later vertex. To construct one, start with a cycle containing vz, order its alternate v-z path, and repeatedly insert the interior of a new open ear immediately after its earlier endpoint, directed toward its later endpoint. An ear exists until all vertices are included, since a component outside the current vertex set has at least two distinct neighbors in it (otherwise a cut vertex). Every prefix and suffix is connected. The complement of any nonempty interval of the last m-1 positions is connected, because its two nonempty end pieces meet via vz, or it is a prefix. Including the whole set yields N_v(B)>=1+T_{m-1}. Since B-v is connected,

    N(B)>=1+2T_{m-1}.                                             (2)

Equality in N(B-v)>=T_{m-1} forces a path; 2-connectivity requires v adjacent to both endpoints, and any extra v-edge makes N_v(B)>1+T_{m-1} (the root and an interior vertex form a new pair not among the interval complements). Thus equality in both bounds forces a cycle.

More generally, any set of j distinct prescribed vertices of B is contained in at least

    C_j(m)=1+(j-e)T_q+e T_{q+1},
    q=floor((m-j)/j), e=(m-j) mod j,                              (3)

connected subsets. Choose one prescribed vertex as st-root; the other prescribed positions cut the last m-1 positions into j gaps, of total length m-j. Delete an interval inside any gap, or delete nothing. The sum of the triangular numbers of gap sizes is minimized by sizes differing by at most one (transfer one unit from a larger to a smaller gap). In particular C_j(m)>=m-j+1, and C_j(m)>=1+(m-j)/2+(m-j)^2/(2j) by the sum-of-squares inequality.

## 2. Rooted linearization theorem

For a rooted finite simple connected graph H of order at least 2, put

    k=1+#cut vertices of H other than its root v,  r=|V(H)|-k >=1.

The root is treated as a marked cut even if it is not itself a cut in H. Let L(k,r) be the path on k vertices rooted at its first vertex, with a canonical decoration of mass r at the last. Its counts are

    R_*=k+T_r,     N_*=T_k+(k+1)T_r-[r=2].

**Rooted theorem.** R=N_v(H)>=R_*. For every real lambda>=r,

    N(H)+lambda R >= N_*+lambda R_*,                            (4)

with equality in (4) only for the rooted canonical L(k,r).

Proof by induction on the order. The formulas for L count intervals of the bare path and those extended into its decoration. For a terminal block at the root, a bridge is L(1,1); a 2-connected block has k=1 and (2) and the off-root bound give both claims. For r=2, two leaves have root count 4 and off-root count 2, improving the triangle strictly. For r>=3 equality forces the cycle. If the root belongs to a single bridge and its other endpoint has a nontrivial continuation H', then k=k'+1, r=r', R=1+R', N=1+N'+R'. Apply induction to H' with lambda+1. Strictness transfers.

### 2.1. Root belongs to more than one block

Partition the root blocks into two nonempty groups, with rooted subgraphs H_1,H_2. They share only the root; let their parameters be k_i,r_i. Both r_i>=1, k=k_1+k_2-1, r=r_1+r_2. Write x=k_1-1, y=k_2-1, a=r_1, b=r_2, u=T_a, w=T_b. Inductively their rooted counts are at least x+1+u and y+1+w, whose product exceeds or equals k+T_r since the difference is (x+u)(y+w)-ab>=0.

In the joint objective N_1+N_2-W_1-W_2+(lambda+1)W_1W_2, the coefficient on W_1 after fixing H_2 is (lambda+1)W_2-1>=lambda>=a; likewise for W_2. Hence each H_i may be replaced by its canonical rooted chain, strictly if noncanonical. For these chains, subtracting the target objective gives exactly

    uw-(2+x+y)ab-[a=2]-[b=2]+[a+b=2]
    +lambda((x+u)(y+w)-ab).                                    (5)

The coefficients of x,y,xy are nonnegative, with x and y coefficients strictly positive since lambda>=a+b. At x=y=0, a=b=1 gives zero (the same rooted two-leaf decoration); {a,b}={1,2} gives lambda-2>0; in all other cases uw>=2ab except possibly a=b=2, where uw=9>2ab. Thus uw>=2ab, uw-ab>=ab, and the constant is at least lambda ab-2>0. This proves (4), including strictness.

### 2.2. Root belongs to a single nonterminal 2-connected block

Let this top block contain v, s other noncut vertices, and t>=1 child cut vertices y_i, so m=s+t+1>=3. Each child rooted graph H_i has parameters k_i=x_i+1 and a_i>=1, with u_i=T_{a_i}. Then

    k=1+t+sum x_i,  r=s+sum a_i.

By induction its W_i>=x_i+1+u_i. From (3) the constant of the root-count polynomial in d_i=W_i-1 is at least 1+T_{s+t}, the singleton coefficients at least s+t, and all higher coefficients at least 1. Subtract k+T_r, using T_r=T_s+sum u_i+s sum a_i+sum_{i<j}a_i a_j. This gives a nonnegative difference, bounded below by

    st+t(t-1)/2 + s sum_i(u_i-a_i)+(t-1)sum_i u_i
    +(s+t-1)sum_i x_i+sum_{i<j}(u_i u_j-a_i a_j).               (6)

Indeed all ignored terms are nonnegative. This proves the rooted count bound.

For the joint objective, fixing the other children, the coefficient on W_i in N(H_i)+coefficient*W_i is at least lambda: in the weighted B count its contribution is a nonempty rooted polynomial minus 1, plus lambda times the weighted count containing v and y_i, which is at least 1. Thus by induction replace every child by L(k_i,a_i), strictly if it is not canonical. Now d_i=x_i+u_i and

    N(H_i)-W_i=T_{x_i}+(x_i+1)u_i-[a_i=2].

Subtract the target objective. Expand T_k=T_{1+t}+(1+t)sum x_i+sum T_{x_i}+sum_{i<j}x_i x_j; the T_{x_i} terms cancel. The resulting difference is a multilinear polynomial in the nonnegative x_i. Its pair coefficients are nonnegative because the full B is a connected set containing any pair and v; higher coefficients are nonnegative too. For a linear coefficient at x=0, the weighted N(B) derivative is at least N_{y_i}(B)>=1+T_{s+t}>=1+t. The weighted rooted derivative is at least

    (s+1) prod_{j != i}(1+u_j) >= 1+s+sum_{j != i}a_j = 1+r-a_i,

by using the full block and each deletion of a single noncut vertex other than v. Thus the linear coefficient is at least lambda(r-a_i)+u_i-T_r>=0, since r-a_i>=1 and lambda>=r implies lambda(r-a_i)>=(r-a_i)(r+a_i+1)/2=T_r-u_i.

At x=0 set k_0=t+1. The root excess e=R-k_0-T_r from (6) satisfies

    e >= st+t(t-1)/2+s sum_i(u_i-a_i)+(t-1)sum_i u_i
      >= k_0(r-1)/2.                                          (7)

For t>=3 use t>=k_0/2, t-1>=k_0/2, u_i>=a_i. For t=2 use u_i>=3a_i/2-1/2, giving e>=2s+3(sum a_i)/2. For t=1 necessarily s>=1, and e>=s(1+T_{a_1}-a_1)>=s+a_1-1=r-1. Since H contains a cycle, N(H)>T_{k_0+r}, while N_*-T_{k_0+r}=k_0(T_r-r)-[r=2]<=k_0 r(r-1)/2. Multiplying (7) by lambda>=r proves the constant difference strictly positive. All coefficients are nonnegative, so the joint inequality is strict. This completes the induction.

## 3. Weighted centroid and canonical arms

Take any global minimizer G with c>=1. The usual block-cut incidence tree has block nodes (including bridges) and cut nodes; each edge represents incidence. Assign each block node weight equal to its number of noncut vertices in G, and each cut node weight zero. Each noncut belongs to exactly one block, so total weight is r. A weighted tree has a vertex whose removal leaves components of weight at most r/2: follow the unique heavier-than-half component whenever one exists; the walk cannot reverse an edge or revisit a node. Fix such a centroid.

For any cut vertex y, a union H of branches at y, rooted there, meets the connected complementary rooted graph K only at y. If their noncut masses are a,b (with marked roots as in Section 2), then a+b=r and their marked cut counts sum to c+1. This follows directly from the block-cut tree; no cut status outside the root can change by gluing at that single root. Their combined count is

    N(H)+N(K)-N_y(K)+(N_y(K)-1)N_y(H)-N_y(H)+N_y(H)
    =N(K)-N_y(K)+N(H)+(N_y(K)-1)N_y(H).                        (8)

By the rooted bound, N_y(K)-1>=T_b. If a<=r/2 then T_b>=a; (4) implies H must already be a canonical rooted chain, otherwise replacing it strictly improves G without changing n,c.

If the centroid is a cut node, every branch at it is canonical. If the centroid is a block B, each of its cut vertices y_i has an attached rooted graph H_i comprising everything on its side off B; these masses a_i are at most r/2, hence all attached graphs are canonical. Write k_i=x_i+1, u_i=T_{a_i}, W_i=1+x_i+u_i, d_i=x_i+u_i.

When the centroid block has t>=3 cuts and s noncut vertices, c=t+sum x_i, r=s+sum a_i, m=s+t. Moreover

    d_i < r-a_i for every i.                                  (9)

Otherwise apply (4) to the complementary rooted graph at y_i with multiplier d_i>=r-a_i, using (8) with H and K interchanged. That complement has a block with at least two nonroot cut vertices and is not a rooted canonical chain, so the improvement is strict. This excludes every parameter tuple failing (9).

## 4. A central block with at least three cuts is impossible

Assume t>=3. The lower bound from (1)--(3) is

    N(G)>= L = sum_i[T_{x_i}+(x_i+1)u_i-[a_i=2]]
                 +1+2T_{m-1}
                 +sum_{empty != S subseteq [t]} C_{|S|}(m) prod_{i in S}(x_i+u_i).

We will show L>F(c,r,1), even though this particular chain need not be the best. Its value simplifies to

    F(c,r,1)=T_c+c+1+(c+2)T_{r-1}-[r=3].                     (10)

The difference L-F is multilinear in x after cancellation of the pure T_{x_i}; pair coefficients are nonnegative (the full-block coefficient is >=1 and the subtraction from T_c is exactly 1), and higher ones are nonnegative.

We first prove a useful coefficient estimate. For p>=2, M>=p, positive integers a_1,...,a_p, and m=M+1, put R=M+sum(a_j-1). Then

    Q=sum_{J subseteq [p]} C_{1+|J|}(m) prod_{j in J} T_{a_j}
       >= R^2+p+2.                                           (11)

Expand a_j=1+b_j and T_{a_j}=1+z_j where z_j=(b_j^2+3b_j)/2 and b_j>=0 integer. The constant Q_0>=C_1+2C_2+C_3. By (3),

    C_1=1+T_M,
    C_2>=(M^2+3)/4,
    C_3>=(M^2-M+4)/6.

Thus Q_0>=(7M^2+2M+19)/6 >=M^2+p+2, since p<=M and M^2-4M+7>0. A coefficient on z_j is at least C_2+C_3>=2M-1. Hence its term is at least b_j^2+2M b_j (M>=2). A coefficient on z_i z_j is at least 1; z_j>=2b_j for integer b_j>=0, so that term is at least 2b_i b_j. Higher terms are nonnegative. Summing proves (11).

Apply (11) to the derivative in x_i of the central weighted count at x=0, with p=t-1, M=m-1, R=r-a_i. It gives Q_i>=R^2+t+1. By (9), u_i<=R-1, and T_{a_i}>=2a_i-1 implies 2a_i<=R. Consequently

    T_{r-1}-u_i = T_{R-1}+a_i(R-1) <= R(R-1).

The linear coefficient of L-F is Q_i+u_i-(t+1)-T_{r-1}>=R>0.

It remains to show the constant difference at x=0 is strictly positive. Write a_i=1+b_i, B=sum b_i, r=m+B, z_i=T_{a_i}-1. Ignore the corrections -sum[a_i=2]+[r=3] initially. At b=0 the difference is

    D_0=t+sum_{j>=2} binom(t,j) C_j(m)-T_t >= t+1.

For t=3 use C_2>=2, C_3>=1; for t>=4 use C_j>=1 and 2^t-1-T_t>=t+1 (base t=4, then induction). The target increases by

    (t+2)((m-1/2)B+B^2/2)

as b increases. In the lower-bound polynomial the coefficient of z_i is Q_i at all other a_j=1 plus 1 from the off-arm count. By (11) this is at least (m-1)^2+t+2, which is at least (t+2)(2m-1)/3 and at least t+2. To see the first inequality, multiply by 3 and use t<=m; the difference is bounded below by m^2-6m+11=(m-3)^2+2. Thus the single z_i term covers (t+2)((m-1/2)b_i+b_i^2/2). Each z_i z_j coefficient is at least C_2+C_3>=2m-3; multiplying z_i z_j>=4b_i b_j covers (t+2)b_i b_j. All higher terms are nonnegative. Restoring the corrections loses at most t, leaving a gap at least 1. Hence the constant is strictly positive, and with the preceding coefficient bounds L>F for all nonnegative x satisfying (9). This contradicts minimality of G. No minimizer has a centroid block with three or more cuts.

## 5. A central block with two cuts

Suppose the centroid B has t=2. If B is a bridge, its two canonical arms already give the desired chain. Otherwise B is 2-connected with s>=1 noncut vertices, marked cuts x,y. Let the canonical arms L,J have decoration sizes a<=b and k_L=l>=1, and rooted counts U=l+h, V>=h+1 where h=T_a; also U>=h+1. Replace B by the bridge xy and move its s noncuts into the decoration at the left endpoint, enlarging it from a to a+s.

To compare counts use p=N(B-{x,y}), q=N_x(B-y), z=N_y(B-x), t'=N_{xy}(B). The old count minus the bridge baseline (before adding s vertices) is

    p+(q-1)U+(z-1)V+(t'-1)UV.

In the st-order starting x, the other mark y splits the last positions into gaps of lengths i,j with i+j=s; put k'=ij. Complements of intervals containing y give q>=(i+1)(j+1)=1+s+k'. Complements avoiding y plus the full set give t'>=1+T_i+T_j=1+T_s-k'. Also B-x is connected, so p+z>=T_{s+1} and z>=s+1. The surplus is therefore at least

    T_s(1+UV)+s(U+V)-k' U(V-1).

Adding the s noncuts to the left endpoint increases the bridge baseline by exactly (l+V+1)(T_s+as)+eps, where eps=[a=2]-[a+s=2]. The l left-through intervals and the V right-side choices give the rooted increase; the off-decoration increase contributes the final +1 and eps. Subtracting, old minus new is at least

    [(T_s-k')(U-1)-k'](V-1)
      +(h-1)(T_s+as)-s(a-1)(U+V)-eps.                         (12)

If a=1 then h=1, T_s-2k'>=ceil(s/2)>0, and eps<=0, proving strictness. If a>=2, h>=a+1, T_s-k'=T_i+T_j>=s and T_s-2k'>=0. Thus (12) is at least

    s[UV-aU-(a+1)V+2+(h-1)(a+1)]-eps.

The bracket increases separately in U,V>=h+1; its value there is at least h^2+(2-a)h+1-3a>=4 (substitute h>=a+1, noting the expression is increasing there). With eps<=1 this is positive. Both cuts and all other cut statuses persist after the replacement. Hence such a block cannot be a minimizer.

If the centroid block has only one cut, its attached graph is canonical. The terminal block can be replaced by the canonical decoration of its noncut mass: the rooted and off-root bounds in Section 1 give strictness unless already canonical (a triangle is strictly worse than two leaves). For c>=2 this completes a chain. A centroid block with zero cuts occurs only when c=0, settled directly by (2).

## 6. A cut-centered graph

Suppose the centroid is a cut vertex v. All its branches are canonical rooted chains by Section 3. A branch is internal when its marked cut count k_i>=2, and terminal otherwise. If c>=2 at least one branch is internal.

There cannot be three internal branches. In fact choose two branches P,Q with N_v(P)<=N_v(Q), leaving a third R to move, and choose the far-end cut u of P. Put p=N_v(P-u), q=N_u(P-v), t'=N_{vu}(P). For every connected set S in P-v containing u, choose a shortest path from v to S, stopped at its first contact. The union of S with its new path vertices and the set of new path vertices separately form a pair counted by t' p. Their difference recovers S, so q<=t'p. Remove R except v, obtaining H. If M is the root count of H's portion outside P, then M>=N_v(Q)>t' and

    N_v(H)-N_u(H)=M(p+t')-(q+Mt')=Mp-q>0.

Reattaching R at u rather than v strictly decreases N, by (N_v(R)-1)(N_v(H)-N_u(H)). Both v and u remain cut vertices, and all other cuts persist. Contradiction.

At v merge terminal decorations as follows. Two masses a,b with exterior rooted multiplier M, normalized separately, change upon merging to one canonical decoration of mass a+b. Old minus new is

    M(T_aT_b-ab)-ab-[a=2]-[b=2]+[a+b=2].                     (13)

This comes from multiplying the two rooted counts and adding off-root counts. For a=b=1 the graphs are identical. For {a,b}={1,2} the difference is M-3. For ab>=3 other than a=b=2, at least one mass is >=3, hence T_a T_b>=2ab and (13) is strictly positive when M>=2 (the sum of corrections is at most 1). For a=b=2 it is 5M-6>0 when M>=2. If c>=2 an exterior internal branch contains another cut and a noncut, giving M>=3; when c>=3 the exterior contains at least two other cuts and one noncut, so M>=4. Thus merging is strict except for {1,2}, M=3, c=2. This exception requires the exterior to be a rooted three-vertex path, since it has at least three vertices and its root count is 3. Then n=6,c=2,r=4: the original count ties the split 1+3 value 30, strictly beaten by split 2+2 value 28. Hence it is not a minimizer either.

After merging, if there is just one internal branch, the result is a chain. If there are two, their path joins through v; any remaining terminal decoration at v is interior. It must be absent: let a be the smaller endpoint decoration size, b the interior size, and d>=1 the bridge distance from the smaller endpoint to v. Let R be the rooted count of the right-hand arm including v but excluding the interior decoration. Since the far endpoint decoration has mass >=a and is at positive distance, R>=1+A_a. Move b vertices to the smaller endpoint. By counting intervals meeting neither, exactly one, or both ends of the left segment, old minus new equals

    d[(R-1)T_b-ab]+R(T_aT_b-ab)-ab-[a=2]-[b=2]+[a+b=2].

The first term is at least db>0 since R-1>=a+1. The remaining terms are nonnegative by (13) with M=R>=3. This contradicts minimality.

For c=1, all blocks meet the sole cut and are terminal. Normalize each as in Section 1. Pair singleton leaves into groups of two, without any graph change, until at most one group of size 1 remains. If there are at least three groups, two have mass at least 2 and there is a nonempty exterior (M>=2). Their merger strictly improves N by (13) and preserves the sole cut. Thus there are at most two groups. A single group can only be the two leaves (otherwise the root would not be a cut); it can be viewed as two groups of size 1. This also covers a centroid terminal block when c=1, since all blocks are terminal in that case.

## 7. Exact minimum, equality, and independent diagnostics

The reductions were strict except where the graph already has the canonical description (and the n=6 exception was strictly excluded by direct comparison). Since a minimizer exists, it must be a canonical chain, and every canonical chain of minimum value is a minimizer. Counting connected sets intersecting the cut path at neither endpoint, exactly one, or both gives F in the theorem. For c=1 the two decorations share their root and the same expression with T_{-1}=0 gives the correct rooted product plus off-root counts. The quadratic follows from T_a+T_b=T_r-ab and T_aT_b=ab(ab+r+1)/4.

For c=0, if n>=3 G is 2-connected and (2) gives the bound and cycle equality; n<=2 is immediate.

The independent diagnostic script complete_classification_agent22.py checks 995 connected graph-atlas graphs of orders 2--7, 6,780 root instances, all global bound/equality cases (15 positive-cut equality graphs), 20,000 seeded random rooted cacti, 24,474 random admissible central tuples, and 77,720 small admissible central box vertices. Smallest sampled central gap is 5. All PASS; these tests are diagnostics and not needed for the analytic proof.

**Review targets:** independently check the rooted induction (especially (5)--(7)), the strictness and cut counts of the centroid replacements, coefficient estimate (11), and the two-cut calculation (12). Recover and compare the exact original conjecture text and current literature before counting a verified or novel solution. The proof resolves the abstract's explicit formulation, but source-scope and priority are not yet cleared.
