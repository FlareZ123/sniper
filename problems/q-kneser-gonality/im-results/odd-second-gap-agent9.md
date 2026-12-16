# Odd-dimensional second-minimum gap beyond covers

Agent 9, 2026-12-03, Issue #153. Analytic companion theorem, independent review and external priority pending. No new original-problem count. This extends Agent 12's [universal hole gap and first forbidden interval](universal-hole-gap-agent12.md) from an interval of length q-1 to the full second-minimum gap in the ranges below; no spread or additivity assumption is made.

**Theorem.** For k=2h+1, let F be any family of q^k+2 distinct k-dimensional subspaces of a 2k-dimensional space over F_q. Let m be its number of intersecting unordered pairs. If q>=3 and h>=2, or q=2 and h>=2 with h!=3, then

    m > q^(h+1)+1  =>  m >= q^(h+1)+q^ceil(h/2)+1.

For binary h=4,s=3 the proof uses the small exact arithmetic certificate in Section 7; rank five for q>=4 is proved in Section 8 and for q=3 in Section 9; all other ranges are analytic. Binary rank five is completed analytically in Section 11; Section 12 gives further binary rank-seven exclusions. Sharpness of the lower endpoint in general, and attainment of the second bound by actual families, are open.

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


## 10. Induced switching matching and the stronger two-span count

Here are three refinements valid for all q and h>=2.

**Switching matching.** Let G have m edges and minimum cover tau=m-delta. Choose a maximum independent set I. In the nonisolated edge components let J0 be the complementary cover (size e-delta, with e the number of edges in those components). Each member of J0 has at least one I-neighbor. If a members have exactly one such neighbor, and j edges are internal to J0, then e>=2(e-delta)-a+j, so a-j>=e-2delta. Removing one vertex per internal edge from the singly attached members leaves an independent subset J of size >=e-2delta (or zero if this is negative). Their unique I-neighbors are distinct: otherwise replacing that one neighbor by two members of J enlarges I. The resulting pairs (w in J, its unique I-neighbor) plus all originally isolated edges are an induced matching of M>=m-2delta edges. For any one of these pairs, retain both its endpoints, one endpoint from every other selected pair (either choice), and all remaining members of I. All intersections except the designated pair vanish. Exactly tau-1 vertices are deleted. In particular, if the selected pair is high then delta<=s by the span bound. All originally isolated highs belong to this matching, so in the applications below the matching contains at least two high edges.

Apply Section 4 with the selected pairs replacing the originally isolated pairs, M replacing m0, and e_eff=m-M replacing e. Every trace count there remains valid, because the above independent-set switches realize all choices and selected pairs have disjoint endpoints across pairs. In particular, for n high selected pairs,

    sum_j w_ij <= u=(s-delta)(1-1/C),
    n>=K+H_i+H_j-c_ij,
    K=A-q+2+r(-s-e_eff+2delta)>=A-q+2-rs.

The high columns obey the identical budget by duality.

**Stronger two-span inequality.** In R=T_i intersect T_j count both endpoint h-traces of pair i in T_j and both of pair j in T_i, not just the two intersections S_i intersect T_j and S_j intersect T_i. They are disjoint between the pairs and from all S_l with l outside the pair. For pair j their union has (C-1)+C w_ij nonzero points, an increase of 2C w_ij over Section 4. Thus

    C^2-1 >= M(C-1)-(n-2)D-2Cu+D(H_i+H_j-c_ij)+2C c_ij,
    n >= K+H_i+H_j+(2C/D-1)c_ij.                         (7)

For binary q, 2C/D-1=3. In particular, if there is a directed bad incidence with weight w, then n>=K+4w. We also use the direct count before discarding actual losses: each endpoint pair contributes (C-1)+Cw, other high pair intersections contribute at least C/q times the product of the two (1-w)'s minus one (or zero), and low pair intersections at least C times the product minus one (or zero).

**One unused deletion slot.** If s-delta=1, every nonzero w_ij is exactly 1-1/C, and each row has at most one nonzero entry. Indeed, keeping a selected high pair i and choosing one endpoint from each other pair leaves exactly C-1 nonzero vectors of T_i uncovered. Their projective point set is q^(h-1)-divisible: outside any hyperplane, the number of uncovered points is a multiple of q^(h-1), by subtracting the counts of the retained h-spaces and of the two k-spaces with their d-intersection. The total is [h]_q=(q^h-1)/(q-1)<2q^(h-1). In its r-dimensional span, each nonzero linear functional therefore has exactly q^(h-1) uncovered projective points outside its kernel. Summing over functionals gives

    (q^r-1)q^(h-1) = [h]_q (q-1)q^(r-1),

so r=h, and these holes constitute the nonzero part of one h-space. On swapping a selected other endpoint, its new trace must lie in the union of the old trace and this hole space. A vector subspace contained in a union of two subspaces lies in one of them (otherwise the sum of two vectors outside opposite members lies in neither). Thus either the trace is unchanged or it is the entire hole space. In the second case the two traces are disjoint off zero, giving w=1-1/C. Two different alternatives cannot both introduce the same nonzero hole space because the selected pairs are induced. This also follows from the budget. Duality gives the same high-column assertion. In particular each bad high incidence has full pairing rank d.

## 11. Binary all-good bound and the rank-five gap

**Binary rank-one family bound.** For a paired configuration of disjoint d-spaces S_i,L_i in dual (4d-2)-spaces, with S_i annihilating L_i and every off-diagonal pairing of rank one, the number of indices is at most 2^(d-1)+1 for d>=3.

First take d>=4 and suppose n>=C+2. With a=2^(d-3), the common annihilator of any L-triple contains at least (n-3)(a-1)+3(2a-1) nonzero points by the disjoint S intersections. At n=C+2=4a+2 this is greater than 2^(2d-4)-1=4a^2-1, by a-1>0. All triples therefore span at most 2d+1, in both families.

For d=3 suppose n>=6. If some triple spans eight (nine is impossible as in Section 8), use Section 9's Hamming projection with no discarded indices, since the three S_i already occupy the three lines of the 2-space Z and the three L_i occupy the three lines of K. The outside tuples form a clique of size n-3<=3. At n=6 they vary in exactly one coordinate, say U1, and fix lines in U2,U3. The 4-space U1 direct sum ell2 direct sum ell3 has a 6-dimensional preimage M containing L1 and the three outside L-spaces; every two of these four sum to M. Each of their four corresponding S-spaces has rank one on M. The remaining S2,S3 also have rank one on M: they annihilate K, hence evaluate on the projection; for S2, the ell2 evaluations vanish and evaluation on U1 has rank one. If the ell3 evaluation is nonzero, its value must lie in the same one-dimensional image, because each of the three variable coordinate lines occurs and the pairing on each outside L-space has rank one. If it is zero, the conclusion is immediate. The S3 argument exchanges ell2,ell3. All six S-spaces thus meet M^perp in disjoint 2-spaces, impossible in a 4-space (capacity five). All triples span at most seven.

In either case n>C+1, so by Section 6 both total spans have dimension at most 2d+1 and in fact equal 2d+1 (the dimension-2d case is excluded by (d-1)-space packing). The mutually dual 4-dimensional quotients and projected spaces P_i,Q_i are as in Section 6. For every pair i,j, P_i+P_j has dimension three: the annihilator of L_i+L_j lies in S_i+S_j, hence this sum contains K_S and has dimension 2d before projection. No P_i has dimension three, since that would force all P_j into it, contradicting total quotient dimension four. Dimension zero would force dimension three for other P_j. Hence the P_i have dimension one or two, at most one of dimension one. If all have dimension two, they form a Grassmann clique: the star-or-top argument in Section 8 puts them either all in a 3-space (impossible) or all through one line, in which case every Q_i annihilates that line, also contradicting total quotient dimension four. Thus exactly one P_i is one-dimensional. Its S_i meets K_S in dimension d-1; the others in dimension d-2. Packing in dim K_S=2d-3 gives

    (2^(d-1)-1)+(n-1)(2^(d-2)-1) <= 2^(2d-3)-1,

i.e. n<=C+1, contradiction.

**Binary rank-five m=10.** Here h=2,s=1,C=4,A=8,B=32. If at most one high edge is isolated, Section 2 yields t<=4 and W<=15<T0=16; then t<=3, W<=11. Since H>=8, t>=3. Formula (2) forces each of the three dual high intersections to meet P* in dimension at least two (otherwise H>=12). Disjointness gives |P*|>=10, hence >=16, inconsistent with 0<H<=11 and |P*| dividing H. Thus at least two isolated high edges exist.

Use Section 10's switching matching. If delta=1 then u=0, n>=K>=6.5, violating the binary all-good bound n<=5. If delta=0, G is itself a matching, M=10, K=6.5, u=3/4. The all-good bound again forces some directed bad incidence. By the one-unused-slot lemma its weight is 3/4. Equation (7) gives n>=9.5, so n=10=M and all selected edges are high. For any bad i->j, a bad outgoing arc from j would give H_i+H_j>=3/2 and c>=3/4, whence n>=10.25 by (7). Thus j has no outgoing bad arc, while i's unique bad arc is to j. In R=T_i intersect T_j the endpoint traces contribute 3+6=9 nonzero points and the eight other high intersections contribute at least one each, as both restrictions have rank one. This requires at least 17 points in a 4-space of capacity 15. Contradiction. The full rank-five binary gap follows.

## 12. Rank-seven exclusions with at most one unused deletion slot

Here h=3, C=8, A=16, s=2 or 3, m=17+s. For s=2, at most one isolated high would give t<=7 and W<=62<T0=64, hence t<=5 and W<=46. Since H>=32, t>=4, and (2) forces each high intersection to meet P* in dimension at least three. Thus |P*|>=1+4*7=29, hence >=32; H=|P*|=32=B/4. The binary period-equality obstruction in Section 3 gives m>=97, contradiction. So two isolated highs exist unconditionally for s=2. For s=3 the following excludes the cases with at least two isolated highs and delta>=2; the other cases remain open.

Use the switching matching with n>=2. If delta=s all weights vanish, n>=K>=16-7s/4>=10.75, contradicting Section 11's n<=9. Now let delta=s-1. Thus M>=17 for s=2, M>=16 for s=3. By Section 11 and n>=K>=10.75 there is a bad incidence i->j. The one-unused-slot lemma gives weight 7/8 and no other defect from i. Let l=M-n. The baseline count in R is 3M+8+4l. The endpoint union increases this by seven. A reciprocal bad arc increases it by another seven and gives no outside losses, exceeding 63. Otherwise the only possible loss comes from j's unique bad arc: at most three if its target is another high, at most seven if its target is low. Consequently l>=2 is impossible; l=1 requires M<=17 and every bad head j to have its outgoing bad arc to a low target. The bad high graph is then an oriented matching. A triple has at most one internal arc a. Each outside high with no incoming bad arc from the triple contributes at least one point to its common annihilator; at most 3-a outside indices can be lost. At least 3-a inside highs contribute three points each. Total >=n+3-2a>=n+1>=16 (since n>=15). All triples in both families span at most nine; Section 6 and the one-sided bound of Section 9 contradict n>=15.

If l=0, M>=18 is impossible by 3M+8+7-3>63. At M=17 every bad arc i->j must be followed by j->k (k distinct), to allow the three-point loss needed in R. The bad high arcs therefore form disjoint directed cycles. For a triple with a internal arcs the same count gives >=n+3-2a=20-2a. A triple spanning at least ten can occur only if a=3, i.e. a directed 3-cycle. Such cycles are impossible by exact two-span saturation: take i->j->k->i. The R=T_i intersect T_j partition consists of the two disjoint 3-traces of j, the common 3-trace S_i intersect T_j, and the 14 other high 2-traces (indices outside i,j,k). Their size is exactly 21+42=63, so each trace has the stated dimension and all cover R. Now Z=R intersect T_k avoids the first three 3-traces: the i-trace is killed by the full defect k->i; and the j-endpoint traces meet T_k only in S_j since k->j is good, whereas S_j intersects T_i trivially. Each of the 14 other 2-traces meets Z nontrivially by its three rank-one restrictions in the 4-space S_l. They partition the nonzero part of Z, so its cardinality is a sum of 14 odd numbers, even. But a nonzero binary subspace has odd nonzero cardinality. Contradiction. Thus all triples are small, and the one-sided bound again contradicts n=17.

The last possibility is M=n=16, s=3, delta=2. Every high has at most one incoming and one outgoing bad arc, with no reciprocals. An exceptional triple (span at least ten) must have >=2 internal arcs by n+3-2a=19-2a; it is a directed length-two path or 3-cycle. If one family has an exceptional triple, choose two anchors as follows. In a path choose its two ends and delete all their bad neighbors (at most three distinct indices, including the shared middle). In a cycle choose two adjacent vertices and delete the third. The retained set J has >=13 indices and no exceptional triple containing either anchor: in the path case both anchors are now isolated in the bad graph, and in the cycle case their only remaining bad adjacency is to each other. For any fixed pair i,j, at most two exceptional triples contain them. If adjacent, the third vertex must be a predecessor of the tail or a successor of the head; otherwise it must connect them in a directed length-two path in either direction. The small-span argument of Section 7 now applies to this family: with W the direct sum of the anchor spaces, all outside spaces project to lines modulo W; two distinct projection lines would yield a common (2d-2)-space containing all outside (d-1)-traces by the anchor triples. All inside-W indices except at most two also meet that trace space in dimension >=d-1 by the fixed-pair triple bound. Since |J|-2>=11>C+1=9, this is impossible. Hence all retained spaces span <=9. Every index has a good partner in J (bad degree <=2), so the one-sided bound of Section 9 gives |J|<=10, contradiction. If neither family has an exceptional triple, use the same one-sided bound on all n=16 after the small-span lemma. This completes the stated rank-seven exclusions.

## Remaining frontier

Only binary h=3,s=2,3 remain outside the proved full-gap ranges. For s=2 there must be two isolated high edges, and Section 12 eliminates delta=1,2, leaving only intersection graphs that are matchings (delta=0). For s=3, if at least two isolated highs exist, Section 12 eliminates delta=2,3, leaving delta<=1; the cases with at most one isolated high remain to be addressed. The obstruction is to nonminimal intersection counts, not a construction or nonexistence proof for sharp families. No original solution count is changed.
