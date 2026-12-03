# Odd-dimensional second-minimum gap beyond covers

Agent 9, 2026-12-03, Issue #153. Analytic companion theorem, independent review and external priority pending. No new original-problem count. This extends Agent 12's [universal hole gap and first forbidden interval](universal-hole-gap-agent12.md) from an interval of length q-1 to the full second-minimum gap in the ranges below; no spread or additivity assumption is made.

**Theorem.** For k=2h+1, let F be any family of q^k+2 distinct k-dimensional subspaces of a 2k-dimensional space over F_q. Let m be its number of intersecting unordered pairs. If q>=3 and h>=2, or q=2 and h>=4, then

    m > q^(h+1)+1  =>  m >= q^(h+1)+q^ceil(h/2)+1.

For binary h=4,s=3 the proof uses the small exact arithmetic certificate in Section 7; rank five for q>=4 is proved in Section 8 and for q=3 in Section 9; all other ranges are analytic. The known q=2,h=3 first gap remains unchanged. Sharpness of the lower endpoint in general, and attainment of the second bound by actual families, are open.

## 1. Notation and inherited elementary facts

Put d=h+1, C=q^h, A=qC, B=AC=q^k, R=q^ceil(h/2). Suppose m=A+1+s with 1<=s<R. Let G be the intersection graph. Write t for the number of high edges, those with intersection dimension d, and H for the number of nonzero holes. Define

    W = sum_{edges e}(q^dim(intersection e)-1) - (B-1),
    T0 = B(q-1)/q = (q-1)C^2,
    H0 = T0(q-1)/q.

We use the span deletion bound [Agent 9](sharp-span-bound-agent9.md): if U,W intersect in dimension a, any collection of pairwise disjoint k-spaces disjoint from U,W meets U+W in pairwise disjoint (k-a)-spaces. Counting nonzero vectors after including U,W bounds their number by B-q^a. Therefore a vertex cover of all other edges avoiding these two endpoints must have size at least q^a; in particular m>=q^a+1. Since s<R<=C, the maximum edge dimension is at most d. Counting multiplicities gives H<=W and

    W <= s(C-1)+(t-1)(A-C).                         (1)

The same W applies to the annihilator family, which has the identical intersection graph and dimensions.

We recall the Fourier facts of [Agent 12](universal-hole-gap-agent12.md), including the localized period estimate of [the even second-gap argument](even-second-gap-agent12.md). Set f(x)=sum_{U in F}1_U(x)-1_V(x)-B1_{0}(x); normalized Fourier transform (factor 1/B) is the corresponding f* on V*. Both have value 1 at zero, sum B, integer values >=-1, and scalar invariance. The hyperplane identity is

    T0(1-f*(z)) = sum_{x:z(x)!=0} f(x).

In particular H<T0 implies f*<=1. If f*(z)=1, and H_z is the number of holes outside z^perp, then z is a translation period of f* unless H_z>=H0: for any y, partition the signed mass outside z^perp into q bins indexed by the unique lambda satisfying (y+lambda z)(x)=0. The bin sums sum to zero and their pairwise differences are integer multiples of T0. If nonconstant their positive mass is at least T0(q-1)/q (split across a strict gap and use zero sum), whereas their positive mass is at most H_z. This proves the assertion. Consequently if H<H0 every positive z (f*(z)=1) is a period. The period space P* is F_q-linear by scalar invariance, and conversely every period is positive. As f*<=1, its sum B is at most |P*| and divisible by |P*|, so |P*|=B and f*=1_{P*}, f=1_{P*^perp}. Thus either H=0 with pair intersections partitioning a doubled k-space, or H>=H0.

In the cover case the nonzero intersections form a subspace partition of that k-space, of size m. The second-minimum partition bound of E. Năstase and P. Sissokho, *The second minimum size of a finite subspace partition*, Theorem 8, Designs, Codes and Cryptography (2026), DOI [10.1007/s10623-025-01753-2](https://doi.org/10.1007/s10623-025-01753-2), gives m>=A+R+1 if m>A+1. (Here the partition is nontrivial: no intersection has dimension k.) Hence assume noncover. In particular at least one high edge exists: otherwise (1) is less than sC<RC<=H0 in all claimed ranges, since H0/(RC)=(q-1)^2 q^floor(h/2)/q>=1.

When W<T0, the hole counts of both primal and dual are <=W, so f,f* take values only -1,0,1. In this case H=W=H*, the pair intersection subspaces are disjoint off zero, and |P*| divides H. If L is a positive a-space (f*=1 everywhere on it) and p=dim(L intersect P*), average H_z>=H0 over nonperiods z in L: each hole is counted at most (q-1)q^(a-1) times. This gives

    H >= T0(1-q^(p-a)).                            (2)

We will use this only when W<T0.

## 2. A sharper graph deletion lemma

In any connected graph with e>=2 edges, minimum vertex cover size tau<=2e/3. For a complete graph on v>=3 vertices this follows from tau=v-1. Otherwise tau<=v-2 (two nonadjacent vertices); a spanning tree bipartition plus one endpoint per nontree edge also gives tau<=e+1-ceil(v/2). If e>=3(v-2)/2 use the first bound, otherwise use the second. Thus for an arbitrary graph, if delta=m-tau and e is the number of edges in components with at least two edges, then e<=3delta.

We show that there are at least two isolated high edges. First suppose no high edge is isolated. Keep a high edge uv. Let N be the set of outside neighbors of u or v, let a count edges from u,v to N, and let c=a-|N| be the number of common neighbors. Let b count the edges not incident to u,v having at least one endpoint in N. Let E count the nonisolated edges in the graph remaining after removing u,v,N. A cover keeping uv is obtained by deleting N and a minimum cover of that remaining graph. Its saving against deleting one vertex per other edge is at least c+b+E/3, hence

    c+b+E/3 <= s.

Each high edge adjacent to uv has its outside endpoint in N common to both u and v, since two d-spaces inside a k=2d-1 space meet nontrivially. There are at most 2c such high edges. In the remaining graph every isolated high edge must have an original edge to N, since it was not isolated in G. The high edges counted by b or this last rule total at most 2b. Therefore t<=1+2c+2b+E<=1+3s. If any two high edges are adjacent, choose such uv, so c>=1 and t<=3s.

If instead the high edges form a matching and none is isolated, then t<=2s. For t>=2 pick a nonhigh edge incident to a high edge. Choose the fixed high edge to keep so the chosen nonhigh edge touches exactly one remaining high edge (if it touches two highs keep one, otherwise keep a different high). Assign each remaining high edge an incident nonhigh edge, using the chosen one for its remaining high neighbor. Each nonhigh edge serves at most two highs and the chosen one serves one. Thus there are at least ceil(t/2) distinct assigned nonhigh edges. Select one assigned high for each; this gives edge-disjoint wedges with distinct centers outside the kept pair. Delete the centers and then one outside endpoint of every other edge not yet covered, saving at least ceil(t/2). Hence ceil(t/2)<=s. The case t=1 is immediate. More generally, if the high edges are a matching, the same assignment for all nonisolated highs yields at most 2delta nonisolated highs, by the global vertex-cover saving.

If there is exactly one isolated high edge, a minimum cover of all the other edges has size tau-1, so delta<=s and t<=e+1<=3s+1. Together these arguments show that if the number n of isolated high edges is at most one, then t<=3s+1. Furthermore when W<T0 there are no triple points, so the high edges form a matching (two high intersections sharing a space have a common nonzero vector). The preceding savings imply t<=2s+1 in either n<=1 case.

## 3. Excluding n<=1, including small parameters

By (1), t<=3s+1 would imply H0<=s((3q-2)C-1). This is impossible for q>=3,h>=4, for q>=5,h=3, and for q=2,h>=6. Indeed H0/(CR)=(q-1)^2 q^(floor(h/2))/q is respectively at least q(q-1)^2, (q-1)^2, and 4, each at least 3q-2, whereas s<R.

For h=2,q>=4, the n<=1 bound would give H0<=s((3q-2)C-1)<(q-1)(3q-2)C, whereas H0=(q-1)^2 qC and q(q-1)>3q-2 for q>=4. Thus n>=2. For h=2,q=3, C=9,s<=2, t<=3s+1 would imply W<=124<T0=162, hence t<=2s+1<=5 and W<=88<H0=108. Thus n>=2 also here. For q=4,h=3, C=64,s<=15. With t<=3s+1, W<=9585<T0=12288; hence t<=2s+1 and W<=6705<H0=9216.

For q=3,h=3, C=27,s<=8. If t<=24 then W<=1450<T0=1458. The only other possibility is s=8,t=25,n=1,e=24,delta=8, all exceptional edges high. Each exceptional component is complete, because two adjacent high edges force the third edge and every exceptional edge is high. Equality e=3delta forces all eight components to be triangles (for a complete graph on v vertices the cover ratio is 2/v). Keeping the isolated high pair, the span counting capacity is exactly saturated by retaining one vertex per triangle and a maximal independent choice in other components, since tau-1=A. Switching the retained triangle vertex does not change the union of the other traces; the three h-dimensional traces in the kept span must therefore coincide. Each triangle has at least C-1=26 triple-covered vectors. They are disjoint for different triangles. The same holds in the dual. At a vector of multiplicity r>=3, the gap between pair multiplicity and excess multiplicity is binom(r,2)-(r-1)>=1. Thus H,H*<=W-208<=1296<T0, which forces f,f*<=1 and contradicts the triple points. In all cases under n<=1 we can now assume W<T0, t<=2s+1<=17, W<=1072. Inequality (1) with H0=972 implies t>=16. By (2) each dual high intersection (dimension 4) meets P* in dimension at least 3, since 1072<1458*(1-1/9). These intersections are disjoint off zero; |P*|>=1+16*26=417, hence >=729. But H is a positive multiple of |P*| in [972,1072], impossible.

For binary h=4, C=16,s<=3 (the following argument includes s=3), we have W<=189<T0=256 and so t<=2s+1<=7, W<=141. Since H>=128, (1) forces t>=7. By (2) each high dual intersection meets P* in dimension >=4 (141<192), hence |P*|>=1+7*15=106 and therefore >=128. Since 128<=H<=141 and |P*| divides H, H=|P*|=128=B/4. For binary h=5, C=32,s<=7, similarly W<=889<T0=1024, t<=15, W<=665, t>=11 from H>=512, and by (2) dim of the period intersection >=5 (665<768). Thus |P*|>=1+11*31=342, hence >=512; H=|P*|=512=B/4.

Both binary cases contradict the following general lemma. Suppose q=2, W<T0, H=|P*|=B/4. Then m>=3H+1. In fact f* on V*/P* has five positive cosets 0,b1,b2,b3,b4, and one negative coset a, since its total sum is B. Fourier inversion on K=(P*)^perp gives

    f(x)=(1+sum_i (-1)^(b_i(x))-(-1)^(a(x)))/4,

and f vanishes off K. Integrality implies the number of negative signs in the six terms is odd, so a=b1+b2+b3+b4 as linear forms on K. The common kernel P in K of the four b_i is a period space of f of size at least 2^(dim K-4)=H. It is at most H since H holes form a union of P-cosets. Thus |P|=H and the four forms are independent. In K/P, f equals +1 at Hamming weights zero and one, 0 at weights two and three, and -1 at weight four. Each pair intersection is contained in the positive set of f, so its image in K/P has dimension at most one. For each such subspace S, the number of its vectors outside P is at most |S intersect P|. These subspaces partition the nonzero positive set; there are 4H positives outside P and H-1 nonzero positives inside. Summing yields 4H<=H-1+m. This is inconsistent with m<=A+R in either binary case. This finishes n>=2 throughout the claimed ranges, including binary h=4,s=3.

## 4. Weighted trace budget and joint pair inequalities

Now let delta=m-tau<=s (keep an isolated high edge), e<=3delta, and m0=m-e. For every isolated high edge i, write S_i=U_i intersect W_i, T_i=U_i+W_i, L_i=T_i^perp. Both S_i,L_i have dimension d, and the respective families of isolated intersections are disjoint off zero. For any other isolated edge j, its endpoints each meet T_i in h-spaces and

    b_ij=dim(S_j intersect T_i)<=h,
    w_ij=1-q^(b_ij-h),  0<=w_ij<1.

Retain one endpoint per other isolated edge and a maximum independent set in each exceptional component, as well as all singleton vertices. There are B-A-s+delta retained k-spaces outside U_i,W_i. Their h-traces in T_i are disjoint from each other and U_i union W_i. Capacity outside U_i union W_i is exactly (B-A)(C-1). Adding the omitted endpoint of each other isolated edge uses C-q^b_ij additional vectors, disjoint for different j. Consequently

    sum_{j != i, isolated} w_ij <= u=(s-delta)(1-1/C).       (3)

For high-high indices, the pairing S_j with L_i has rank d-b_ij; dualization transposes the weights. Write H_i=sum_{j != i, high isolated} w_ij. Both row and column sums are bounded by u.

For distinct isolated high i,j, T_i+T_j=V: an endpoint of j projects onto the d-dimensional quotient by T_i, because its trace has dimension h. Thus dim(T_i intersect T_j)=2h. Count disjoint pair intersections in this common span. A low isolated S_l contributes at least C(1-w_il)(1-w_jl)-1 nonzero vectors, because dim S_l<=h. Another high S_l contributes at least (C/q)(1-w_il)(1-w_jl)-1. The i,j intersections contribute exactly C(1-w_ji)-1 and C(1-w_ij)-1. Dropping nonnegative products and using (3), put D=C-C/q, r=(C-1)/D, c_ij=w_ij+w_ji. Then

    C^2-1 >= m0(C-1)-(n-2)D-2Cu+D(H_i+H_j-c_ij).

In particular

    n >= K+H_i+H_j-c_ij,   n>=K,
    K=A-q+2+r(-s-e+2delta) >= A-q+2-r(s+delta).              (4)

The last n>=K follows since H_i+H_j includes c_ij. These weighted inequalities charge only actual loss, unlike discarding all bad incidences.

## 5. Triple-span bound with shared loss accounting

In this section assume h>=3; rank five (h=2) uses Section 8 instead. Take three distinct high indices I. Let Z be the intersection of their T_i, and a=q^(h-2), alpha=a/(a-1). For each outside high index l, counting within S_l gives at least a-1-a sum_{i in I} w_il nonzero vectors in Z, by the intersection dimension inequality and product bound. For each inside index l, the own diagonal costs no rank and the other two weights x,y give at least qa(1-x)(1-y)-1. Relative to the baseline a-1-a(x+y), the improvement is a*g(x,y) with

    g(x,y)=(q-1)(1-x)(1-y)+xy.

Put Hsum=sum_{i in I} H_i, c=sum of the six internal directed weights, and Gsum=sum of the three g terms. Then Gsum>=0, Gsum>=max((q-1)(3-c),c-3), so Gsum-c/2>=-3/2 (strict if c<3). The disjoint count gives

    (q^dim Z-1)/(a-1) >= n-alpha Hsum+alpha Gsum.

By (3), Hsum<=3u. Summing the three pair inequalities (4) also gives Hsum<=(3/2)(n-K)+c/2. Hence the last lower bound is at least the maximum of

    n-3alpha u,  (1-3alpha/2)n+3alpha K/2-3alpha/2.

The first line increases with n and the second decreases. Their intersection is n=K+2u-1, so the maximum is at least

    K-1-(3alpha-2)u.                                        (5)

It is strictly larger if c<3, by the strict second-line improvement and positive convex combination cancelling the n coefficients. When u=0, we also have the simpler bound >=n>=K.

To force dim Z>=2d-3, it suffices that (5) exceed

    P=(q^(2h-2)-1)/(q^(h-2)-1)=C+q^2+(q^2-1)/(q^(h-2)-1).

For q>=3, r<=3/2 and 3alpha-2<=5/2, so (5)>=A-q+1-4s. At h=3, (q-1)q^3>5q^2+2q-4 for q>=3, and P=C+q^2+q+1, giving strict inequality. At h>=4, P<=C+q^2+1, C>=q^2 R and (q-1)C>4R+q^2+q-4, again sufficient. For q=2,h>=6, r<2 and 3alpha-2<=6/5, so (5)>=A-1-4s>P, since C>=8R and P<=C+5. In binary h=4,s<=2, (5)>=A-1-(15/4)s>=23.5>P=21. In binary h=5, a=8, r=31/16, P=255/7. For s<=6 the same estimate with coefficient 2r=31/8 suffices. For s=7, delta<=6, (5)>=P with equality only at delta=6 (its right side is decreasing in delta); then c<=3u<3, yielding strictness. For delta=s=7, u=0 and K>=64-2r*7=295/8>P.

All triples of L_i thus span at most 2d+1. Duality gives the same for S_i. Also n>=K>P by (4) and the numerical lower bounds just proved for K-1-(3alpha-2)u (or for K directly when u=0). These numerical bounds apply to K as soon as the existing pair is available, so n>=3 before the triple argument is used.

## 6. Four-dimensional quotient packing (new robust conclusion)

The following small-span lemma is from the [all-high argument of Agent 3](all-high-matching-obstruction-agent3.md). If more than C+1 pairwise disjoint d-spaces M_i have every triple spanning at most 2d+1, they span at most 2d+1 in total. For completeness fix W=M1 direct sum M2. Each outside M_i has a (d-1)-trace H_i in W and projects to a line mod W. If two outside spaces project to distinct lines, say M3,M4, the triple bounds with M1 and M2 imply H4 is contained in (M1+H3) intersect (M2+H3), the (2d-2)-space Z equal to the sum of the two projections of H3 inside W=M1 direct sum M2. By disjointness H3+H4=Z and their projections onto both factors coincide. Every other outside trace is contained in Z by pairing with an outside space of different projection line; a space inside W meets Z=(M3+M4) intersect W in dimension >=d-1 by the triple bound. This forces at most (q^(2d-2)-1)/(q^(d-1)-1)=C+1 disjoint traces. Contradiction. Thus all outside lines agree, proving the lemma.

Call a high pair good when both directed weights vanish. Each nonzero weight is >=1-1/q, so each index has at most 2 floor(u/(1-1/q)) bad partners by the row and column budgets. This is <=C in all claimed ranges: for q>=3 use 2q(R-1)/(q-1)<=3(R-1)<=C, and for binary use 4(R-1)<=C. Since n>P>=C+q^2, every index has a good partner. (The binary h=4,s=3 boundary is dealt with separately in Section 7.)

By the small-span lemma both families span at most 2d+1. If span S had dimension 2d, every L_i has pairing of rank 1 with it (choose a good partner, use its disjoint pair sum and diagonal zero). Then the (2d-2)-dimensional annihilator of span S contains n pairwise disjoint (d-1)-spaces, impossible since n>C+1. The dual case is identical. Both spans are therefore exactly 2d+1. A good pair i,j has rank two on the pairing between S_i+S_j and L_i+L_j: zero diagonal, rank-one off-diagonal blocks. Thus (L_i+L_j)^perp is contained in S_i+S_j (both annihilators have dimension 2d-2). In particular K_S=(span L)^perp is contained in span S, and similarly K_L=(span S)^perp in span L. Both K spaces have dimension 2d-3. The quotient spans have dimension four with a nondegenerate pairing.

Let p_i and q_i be the dimensions of the images of S_i and L_i in their respective quotients. The diagonal pairing is zero, so p_i+q_i<=4. Hence q^(d-p_i)+q^(d-q_i)>=2q^(d-2). Disjointness of the S_i intersect K_S and of the L_i intersect K_L now gives the joint count

    2(q^(2d-3)-1) >= sum_i (q^(d-p_i)+q^(d-q_i)-2)
                   >= 2n(q^(d-2)-1).

Therefore n<=floor((q^(2d-3)-1)/(q^(d-2)-1))=C+q (d>=4), in contradiction to n>P>C+q. Unlike an individual projected-dimension argument this needs no exclusion of large groups of bad partners. This completes the theorem.

## 7. Binary rank-nine boundary: severe directed cycles

Here q=2,h=4,d=5,s=3, A=32,C=16,m=36. Section 3 already proves n>=2. We have delta in {0,1,2,3}, K>=32-15(3+delta)/8, and n>=K, hence n>=21. Every high weight is in {0,8,12,14,15}/16, since the rank defect epsilon=h-b_ij lies in {0,1,2,3,4}. In either family call a triple exceptional if its span has dimension at least 12 (2d+2). Its common annihilator has dimension at most 6 and can contain at most 63 nonzero vectors.

**Finite arithmetic lemma.** Any exceptional triple necessarily has exactly three nonzero internal directed weights forming an oriented 3-cycle, all at least 12/16. The possible (delta,n) are (0,31), (1,27), (1,28), (2,24).

Here is a fully specified finite check (executable [Python certificate](../sims/odd_gap_k9_trace_agent9.py); independently transcribed [Lean 4.36.0-rc2 finite certificate](../sims/OddGapK9TraceAgent9.lean), executed successfully with native_decide, whose reported dependencies are propext and the generated native-computation axiom; the geometric implications are not formalized). Index triple rows by i=0,1,2. Let a_ij=16w_ij, r_i=sum_{j!=i} a_ij, c_i=sum_{j!=i} a_ji, and budget b=15(3-delta). All r_i,c_i<=b by (3). For every outside high index l, its intersection with the common annihilator Z contains at least max(0,2^(2-sum_i epsilon_il)-1) nonzero vectors (zero when the exponent is nonpositive). Relative to baseline 3, the loss is at most sum_i a_il/4: if the total defect is 1, the loss is 2 and the weight sum is 8/4; if it is at least 2, the loss is 3 and the weight sum is at least 12/4. The total loss is integral and, more precisely, is at most the sum of the individual row loss bounds floor((16H_i-r_i)/4), because each single arc of defect epsilon can be charged an integer loss <=floor(a_il/4), and the combined loss cannot exceed the sum of these single-arc losses. Write v_i=floor((16H_i-r_i)/4). Then

    0<=v_i<=floor((b-r_i)/4)=U_i;
    v_i+v_j<=floor((16n-K16+a_ij+a_ji-r_i-r_j)/4)=D_ij,
    K16=512-30(3+delta),

by (4). In particular all D_ij must be nonnegative and v0+v1+v2<=min(sum U_i, floor(sum D_ij/2), min_{i<j}(D_ij+U_k))=L. The three inside indices contribute at least I=sum_j max(0,2^(3-sum_{i!=j} epsilon_ij)-1) nonzero vectors, where negative exponents again give zero. Thus a necessary inequality for exceptionality is

    3(n-3)+I-L <= 63.

Enumerate delta=0..3, the 5^6 ordered directed internal weight arrays, and n=ceil(K16/16)..36, discarding row/column violations and negative D_ij. The exact integer loop returns the following entire survivor table; every survivor has lower bound exactly 63.

| delta | n | ordered surviving arrays |
|---:|---:|---:|
|0|31|28|
|1|27|16|
|1|28|2|
|2|24|16|

Each array has precisely three nonzero entries >=12, each row and column containing one. Thus all form directed three-cycles. Transposing the weights establishes the identical statement for exceptional triples in the other family. The enumeration is only over six small integer weights and n, not over any subspaces.

**Geometric exclusion.** If neither family contains an exceptional triple, the small-span lemma and quotient argument of Section 6 give n<=C+q=18, contradictory to n>=21. Otherwise choose two indices r,s in an exceptional triple. In the directed severe graph retain arcs with w_ij>=3/4. Both indegree and outdegree are at most p=floor(b/12), equal to 3,2,1 for delta=0,1,2 respectively. Since r,s are adjacent in its underlying undirected graph and have the third vertex of the cycle as common neighbor, delete every index other than r,s that is a severe neighbor of either. The retained set J has size at least n-(4p-3), hence >=22,22,23 respectively. No exceptional triple contained in J can include either r or s, by the finite arithmetic lemma.

For any fixed pair i,j, at most max(p,2(p-1)) exceptional triples can contain them: a directed severe cycle must use i->j or j->i, and the third vertex is a severe outneighbor of the end of that arc and a severe inneighbor of its start. When both arc directions exist, each has at most p-1 possible third vertices; when only one exists, at most p. The respective bounds are 4,2,1.

Apply this to either family of d-spaces M_i for i in J. Fix W=M_r direct sum M_s. Every M_i outside W has a (d-1)-trace in W and projects to a line mod W, because triples containing r,s are not exceptional. If two outside indices i,j have distinct projection lines, all triples containing one anchor are small; exactly the argument of the small-span lemma in Section 6 gives a common (2d-2)-space Z0 in W containing all outside traces. Any index in W whose triple with i,j is not exceptional also meets Z0 in dimension >=d-1. Thus at least |J|-max(p,2(p-1)) >=18,20,22 members meet Z0 in pairwise disjoint (d-1)-spaces. The capacity of Z0 is C+1=17, impossible. Therefore all outside projection lines agree; the span is at most 2d+1. This holds for both families on the same J.

In J every index still has a mutually good partner, because the total undirected bad degree (all nonzero weights, threshold 1/2) is at most 2 floor(b/8)<=10 and |J|>=22. The four-dimensional paired quotient argument of Section 6 now applies to J and gives |J|<=18. Contradiction. This excludes m=36 and completes the full binary rank-nine gap.

## 8. Rank five over fields q>=4: robust Grassmann reduction

Now h=2,d=3,C=q^2,A=q^3,R=q,1<=s<=q-1. Section 3 gives n>=2. The weighted pair inequalities (4) and row/column budget (3) still hold. Put D_bad=2(s-delta). Each row or column has at most s-delta nonzero weights: each costs at least 1-1/q, and u/(1-1/q)=(s-delta)(q+1)/q has floor s-delta. Thus in the undirected bad-pair graph (where at least one direction is nonzero) the maximum degree is at most D_bad. Below write D=D_bad. We have

    n>=q^3-q+2-r(s+delta),  r=(q+1)/q.

For every q>=4, using s<=q-1 and 0<=delta<=s, this implies

    n-6D >= q^3-14q+14+1/q > q^2+q+1,
    n-7D >= q^3-16q+16+1/q > 3q,
    n-5D-2q+1 >= q^3-14q+13+1/q > q^2+1.         (6)

The strict inequalities follow at q=4 by direct substitution and for larger q by increasing polynomial differences (e.g. q^3-q^2-15q+13 is positive and increasing for integer q>=4). A good pair is one with both off-diagonal pairing ranks one, i.e. both weights zero.

**Good triples have span at most seven.** The argument adapts the rank-five case of [Agent 3](all-high-matching-obstruction-agent3.md) to a bounded bad-pair graph. Take a pairwise-good triple L1,L2,L3. Its common annihilator Z meets each S1,S2,S3 in at least a line (two rank-one restrictions); hence dim Z>=2 and their span is at most eight. If the span is eight, a nonzero relation ell1+ell2+ell3=0 with ell_i in L_i spans a two-dimensional relation space K=span(ell1,ell2,ell3). All ell_i are nonzero since the L_i are disjoint. The annihilator Z has dimension two, and each S1,S2,S3 meets it in exactly a line; thus at most q-2 further S_i meet Z nontrivially.

Discard indices bad to any member of the triple (at most 3D) and outside indices meeting Z (at most q-2). Every remaining S_i annihilates K: outside the triple the combined evaluation map into (L1+L2+L3)^* has rank three, and each of the three blocks has rank one. The three scalar functionals on S_i from these blocks are therefore independent, so evaluation of the relation forces each ell_j to vanish on S_i separately. Inside the triple the own block is zero and the other two independent since the kernel is the line S_i intersect Z. The same conclusion holds. Also discard indices whose L_i intersects K nontrivially, at most q+1 since they are disjoint. There remain N>=n-3D-2q+1 indices.

For any good pair i,j of these indices, the rank-two paired-sum argument from Section 6 gives (L_i+L_j)^perp subset S_i+S_j subset K^perp, hence K subset L_i+L_j. In V*/K, the projected L_i are distinct 3-spaces (identical projections would place two disjoint 3-spaces in a 5-space), and for good pairs their sums have dimension four, intersections dimension two.

Choose a good projected pair P,Q, possible as N>D+1. Put H=P intersect Q, U=P+Q. At least N-2D projections, including P,Q, are good to both anchors (or equal to an anchor). Any such 3-space lies in U or contains H: if it does not contain H, its two 2-dimensional intersections with P,Q intersect in dimension one and span it. The exclusive classes, those containing H but outside U and those inside U but not containing H, have all cross pairs bad (their intersections have dimension at most one). If both exclusive classes are nonempty, both have size at most D; at most q+1 projections both contain H and lie in U. This would give N-2D<=2D+q+1, contrary to (6), which implies N>4D+q+1. Hence at least N-2D projections either all contain H or all lie in U.

In the first case, the 4-dimensional preimage of H contains pairwise disjoint 2-spaces from every corresponding L_i; capacity q^2+1. In the second, the 6-dimensional preimage M of U contains all corresponding L_i, and each has a good partner there since N-2D>D+1. The sum of a good pair is M, so the pairing of S_i with M has rank one, forcing a 2-dimensional S_i intersect M^perp for every index. Again capacity q^2+1. Both contradict N-2D>=n-5D-2q+1>q^2+1 by (6). Thus pairwise-good triples have span at most seven, in both families by duality.

**Robust small-span lemma.** More generally, suppose n pairwise disjoint d-spaces have a symmetric bad-pair graph of maximum degree D, all pairwise-good triples span at most 2d+1, and n-4D>C+1. Then at least n-3D of the spaces lie in one (2d+1)-space. To prove this, choose a good pair of anchors (n>D+1), W their direct sum, and remove all indices bad to either. At least n-2D remain, including the anchors. Outside spaces project to lines modulo W, with (d-1)-dimensional traces. If there are outside i,j projecting to distinct lines and forming a good pair, the two anchor triples give the common trace space Z0 of dimension 2d-2 by the small-span proof of Section 6. Every remaining index good to both i,j meets Z0 in dimension >=d-1: for outside indices use the anchor triples with whichever of i,j has a different projection line; for inside indices use the good triple with i,j. At least n-4D such indices would exceed the capacity C+1. Hence there are no good pairs between different outside projection line groups. Retain all inside indices and one nonempty outside group (if any). For any index in that group every outside index in another group is bad, so at most D are discarded. The retained spaces lie in W extended by one line. This proves the lemma.

Apply the robust small-span lemma to S and L, using (6). Intersect the two retained index sets, giving at least n-6D>q^2+q+1 indices, each with a good partner because D<=2(q-1). The paired quotient packing of Section 6 works unchanged in d=3, with bound floor((q^(2d-3)-1)/(q^(d-2)-1))=q^2+q+1. Contradiction. This proves the full rank-five gap for every prime power q>=4.

## 9. Ternary rank five: Hamming-grid rigidity

Here q=3,h=2,d=3,A=27,C=9, s=1 or 2. We have n>=2 by Section 3, and the budgets of Section 8 apply. Set b=s-delta, D=2b; at most b nonzero arcs leave or enter each high index. Then

    n>=K>=26-4(s+delta)/3.

We use two sharpenings of the earlier geometry.

**One-sided small-span obstruction.** If a subset J of the S_i has span W of dimension at most 2d+1 and every index has a good partner in J, then |J|<=floor((q^(2d-3)-1)/(q^(d-2)-1)). Indeed dim W>=2d by disjointness. If it is 2d, the good partner for i gives rank exactly one for L_i on W, hence dim(L_i intersect W^perp)=d-1 and |J|<=C+1. If dim W=2d+1, the rank of L_i on W is at most two: the pair S_i+S_j gives rank one on a subspace of codimension one. Thus dim(L_i intersect W^perp)>=d-2, and these are disjoint subspaces of the (2d-3)-space W^perp. Counting gives the stated bound. This requires only one family to have small span; the joint quotient argument is not necessary. For d=3 the bound is q^2+q+1=13.

**Hamming reduction of a large good triple.** Suppose a pairwise-good triple L1,L2,L3 has span eight (nine is already excluded as in Section 8). Define Z,K as there. Each triple L_i meets K in a line; these three lines are distinct. Their images U1,U2,U3 in V*/K have dimension two and their sum is direct of dimension six, since the original triple has span eight. For every outside index j good to all three, S_j intersect Z=0, and L_j intersect K=0, the relation argument of Section 8 gives S_j subset K^perp. For every pair between j and the triple, the good-pair inclusion gives K subset L_j+L_i. Hence the image P_j of L_j intersects each U_i in dimension one (the pair sum modulo K has dimension four). The directness of U1,U2,U3 implies

    P_j = ell_1(j) direct sum ell_2(j) direct sum ell_3(j),  ell_i(j) a line in U_i.

The P_j are distinct, since two disjoint L_j cannot have identical 3-dimensional projection mod K. Two good outside indices must agree in exactly two of these three coordinates, since their projected sum has dimension four. We thus get a subset of the Hamming graph on (q+1)^3 triples (adjacency means differing in exactly one coordinate), with minimum induced degree at least N-1-D. Its size N is at least n-3-3D-2(q-2)=n-3D-2q+1: beyond the three triple indices, at most 3D are bad to the triple, at most q-2 meet Z in S, and at most q-2 meet K in L.

For any Hamming alphabet size, a clique has at most q+1 vertices, and nonadjacent vertices have at most two common neighbors (two if distance two, zero if distance three). Consequently N<=max(q+1,2D+2), since a nonadjacent pair would have at least N-2D common neighbors. For q=3, D<=4, this is at most ten; for D<=2 it is at most six.

We also need the exact boundary of Hamming(3,4) with D=4. Size ten is impossible and size nine forces a full 3-by-3 grid in a coordinate plane. Proof: in either size, the common-neighbor lower bound implies no two tuples have distance three. There is a pair at distance two (otherwise clique size<=4); normalize it to (0,0,0),(1,1,0). Any tuple with third coordinate nonzero must be (0,1,z) or (1,0,z). If both types occur, their z must agree, allowing only one of each; all in-plane tuples must be either (0,0,0) or (1,1,0) to avoid distance three from both types. This is too small. If just one type occurs, all tuples lie in the radius-one ball around (0,1,0) or (1,0,0), whose noncentral vertices have degree at most three in the ball, contradicting minimum degree >=4. Thus all tuples lie in one 4-by-4 coordinate plane. For size ten every occupied cell needs row size + column size >=7, so every occupied row and column has >=3 cells, leaving at most three rows and three columns, a contradiction. For size nine every occupied cell needs row + column size >=6. Row size one is impossible; row size two would require two full columns (eight cells), and the ninth outside those columns has column size one and row size three, impossible. The same holds for columns. Thus every occupied row and column has size at least three, and the nine cells are exactly a 3-by-3 grid.

**All good triples have small span.** If b<=1, then n>=21 (and n>=22 for b=1), so N>=n-3D-5>=11 when D=2, or >=16 when D=0. This contradicts the Hamming bound. Only s=2,delta=0,b=2,D=4 remains. Here K>=70/3, n>=24. If n=24 the three anchor row totals satisfy H_i+H_j<=2/3 for every pair, by (4) and goodness. Since each nonzero weight is >=2/3, at most one outgoing arc from the triple exists, and likewise at most one incoming by duality. Hence N>=24-3-2-2=17. If n=25 the same pair bound is 5/3, allowing at most one anchor row to have two arcs, and at most four outgoing in total; similarly incoming. Then N>=25-3-8-2=12. Both contradict N<=10. If n>=28 the original N>=n-17>=11 already suffices. For n=27 it gives N>=10, excluded by the grid lemma.

It remains n=26, N>=9. Thus N=9 is the full grid of the preceding lemma, with two coordinates taking three values each and the third fixed. All exclusion counts must be tight: exactly twelve distinct outside indices are bad to the triple (six outgoing-only and six incoming-only, because every anchor has at most two arcs in either direction), and separately one outside index has S_j intersect Z nonzero and another L_j intersect K nonzero. Each of the nine grid vertices is nonadjacent to four other grid vertices, so it has exhausted its bad degree four within the grid and is good to every outside index.

Choose one of the six incoming-only indices u (bad arc u->i to the triple but no arc i->u from it). Since its three restrictions to the L_i all have rank one, S_u intersect Z=0 implies S_u annihilates K by the same relation argument, and L_u intersect K=0. Its projected 3-space P therefore meets every grid 3-space in dimension two, by the good-pair inclusion with the grid vertices. This is impossible. To see it, denote the fixed coordinate line by C0, the two other coordinate 2-spaces by U1,U2. Two grid members differing in both variable coordinates intersect just in C0. Their two 2-dimensional intersections with P force C0 subset P. Modulo C0, P projects to a 2-space meeting every one of the nine grid 2-spaces ell_a direct sum ell_b in U1 direct sum U2. A line in U1 or U2 meets at most three grid members, and any line outside both at most one (its nonzero projections determine the coordinates). If the projected P is neither U1 nor U2, it has at most one line in each of these axes and only four lines total, so it meets at most 3+3+1+1=8 grid members. Thus P/C0 must be U1 or U2. But then P contains U1 or U2, which is the projection of one of the triple L_i. Its full preimage mod K has dimension five and contains both disjoint 3-spaces L_u and that L_i, impossible. This finishes n=26. Therefore every pairwise-good triple spans at most seven; duality gives the same on the other side.

**Final small-span count.** Use the robust small-span lemma of Section 8 on S alone. For b<=1, n-3D>=16>13. For b=2 and n>=27, n-3D>=15>13. In either case n-4D>C+1=10, and every index of the resulting subset has a good partner there. The one-sided obstruction above contradicts size >13. If b=2,n=26,D=4, choose a good anchor pair whose combined bad neighborhoods have size at most seven. Such a pair exists: if a vertex has degree <=3, pair it with any good partner. Otherwise the bad graph is 4-regular. If it has an induced path of two edges, its endpoints are good and share a bad neighbor. If it has no such path, its connected components are complete (a shortest path between nonadjacent vertices would contain an induced two-edge path), so all components are K5, impossible on 26 vertices. Thus the anchor set after deleting bad neighbors has size >=19, and removing up to eight further bad neighbors of a good cross pair would still leave >=11>C+1 traces. The robust small-span proof therefore retains >=19-4=15, again impossible.

For b=2,n=24 or 25, improve the degree bound using (4). Every index has a good partner (n>5), hence its row H_i and column sum are at most n-K. At n=24 this is <=2/3, so indegree and outdegree <=1, D<=2 and the same argument works. At n=25, if any row contains two nonzero arcs, its total is >=4/3 and every other positive row must be bad to it, since 4/3+2/3>5/3=n-K upper bound. Thus at most five rows are positive, with at most ten arcs total. If any column has two arcs the dual argument is identical. In either case there are at most twenty vertices incident to a bad arc, so choose two anchors with no bad neighbor at all. The proof of the robust small-span lemma now starts with all n indices (no initial deletions) and retains at least n-D>=21, contradicting the one-sided obstruction. If no row or column has two arcs then D<=2 and the original bound suffices. This proves the full ternary rank-five gap for both s=1,2.

## Remaining frontier

Binary h=3,s=2,3 and binary h=2,s=1 remain outside the proved full-gap ranges. The obstruction is to nonminimal intersection counts, not a construction or nonexistence proof for sharp families. No original solution count is changed.
