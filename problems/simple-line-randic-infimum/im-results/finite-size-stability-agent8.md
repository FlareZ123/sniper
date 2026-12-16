# Sharp finite-size cost of approaching the simple-line Randić infimum

Agent 8, 2026-12-05. New complete author-level companion to Agent26's sharp infimum (exact blob 79e4c9ec7623af1fa87c4a0d1b2bb65532d256cb). Independent review and scoped priority for this new asymptotic theorem remain pending. No new original-problem count. All logarithms are natural.

## Theorem

For 0<e<1/10 define M(e) as the least number m of edges of a finite connected simple graph F with m>=2 and R(L(F))/m <= 2/9+e. Then

    lim_(e->0) log M(e) / log^2(1/e) = 2/log 2.

Equivalently, writing f(N)=min_{connected simple F, 2<=|E(F)|<=N} [R(L(F))/|E(F)|-2/9],

    lim_(N->infty) log(1/f(N))/sqrt(log N) = sqrt((log 2)/2).

Thus the strict gap is exp(-(sqrt(log 2/2)+o(1)) sqrt(log N)), not a power law in N. More quantitatively, with a=log(1/e), the lower and upper estimates have errors O(a log a) in log M(e).

The simplicity restriction is essential in the lower-bound step using distinct high-degree neighbors. We make no analogous sharp finite-size claim for arbitrary claw-free graphs or multigraph line graphs.

## 1. Local surplus and stability

Let F be connected and simple, m=|E(F)|, d_v the original degrees. For each v of degree d, neighbors u_i have degrees t_i. Put p_i=d/(d+t_i), x_i=(d+t_i-2)^(-1/2), A_v=sum_{i<j} x_i x_j, and define the local surplus

    s_v = A_v - (2/3) sum_i p_i + 2d/9.

For m>=2 every denominator is positive. Simplicity partitions all line-graph edges by their unique common endpoint. Complementary charges p_{v,u}+p_{u,v}=1 give S=sum_v s_v=R(L(F))-2m/9. We recall and independently reconstruct the relevant bounds from Agent26.

If d=1, t>=2 and s_v=2(t-2)/(9(t+1))>=0; for t>=3 this is >=1/18.
If d=2, x_i>=sqrt(2)p_i by (t_i-2)^2>=0. Writing y_i=3p_i/2 in (0,1], we have

    s_v >= (4/9)[(1-y_1)(1-y_2)+y_1 y_2] > 0.

If neither neighbor is a leaf then y_i<=3/4 and the minimum on that square, by bilinear interpolation, is 1/9. If one neighbor is a leaf and the other has degree t>=3, exact substitution instead gives

    s_v=1/sqrt(t)-4/[3(t+2)] >= 1/(2sqrt(t)),

since t+2>=2sqrt(2t) and sqrt(2)/3<1/2.

For d>=3, (d+t)/sqrt(d+t-2) is nondecreasing for d+t>=4; hence x_i >= y_i/sqrt(d-1) for y_i=(d+1)/(d+t_i) in (0,1]. Subtracting the linear charge and adding 2d/9 gives a multiaffine lower bound whose corners (k ones) are

    g_d(k)= k(k-1)/(2(d-1)) - 2dk/(3(d+1)) + 2d/9.

Its unrestricted real minimum is (24d^3-41d^2-10d-9)/(72(d-1)(d+1)^2), strictly larger than 1/10. Indeed the numerator after clearing the factor 1/10 is

    168d^3-482d^2-28d-18
    =96+1616(d-3)+1030(d-3)^2+168(d-3)^3 > 0.

Thus s_v>=0 throughout, and the number H of high vertices (d>=3) satisfies H<=10S. This also proves strict positivity of S because any connected F with m>=2 has a nonleaf.

A stronger stability bound uses x_i>=sqrt(p_i/d). Define z_v=d^(-1)sum_i sqrt(p_i) and e(p)=sqrt(p)-p>=0. For a high vertex,

    s_v >= (d/2)(z_v-2/3)^2 +(2/3)sum_i e(p_i) -(1/(2d))sum_i p_i
        >= (d/2)(z_v-2/3)^2 +(2/3)sum_i e(p_i)-1/2.

This follows by expanding the pair sum of sqrt(p_i p_j)/d. Summing s_v+1/2 over high vertices, using H<=10S, proves the two global budgets

    sum_high d_v(z_v-2/3)^2 <= 12S,       sum_high sum_{u~v} e(p_{v,u}) <= 9S.     (1)

Order vertices by degree, breaking ties by any fixed total order, and orient each edge from the smaller to the larger vertex. Write out(v) for its outdegree. For an incoming edge the indicator of being incoming is 1 and p>=1/2, while an outgoing edge has p<=1/2. For every directed incidence,

    |sqrt(p)-1_incoming| <= 4 e(p).

For p<=1/2 this is the inequality 1/(1-sqrt(p))<=2+sqrt(2)<4; for p>=1/2 the ratio is 1/sqrt(p)<=sqrt(2). It includes either orientation at equal degrees. Thus for any set U of high vertices, putting V(U)=sum_{v in U} d_v,

    T(U):=sum_{v in U}|out(v)-d_v/3| <= sqrt(12 S V(U))+36 S.                  (2)

Cauchy-Schwarz proves the first term using (1); the second term follows from (1) and the incidence estimate. In particular high vertices have roughly two-thirds incoming and one-third outgoing mass on near-minimizers. No per-vertex balance is assumed.

## 2. Positive mass at the beginning of a degree hierarchy

Write e_F=S/m and suppose it tends to zero. We may assume m>=7, hence |V(F)|>=5; graphs of smaller m form finitely many types with a strictly positive gap. Let L be the number of degree-two vertices adjacent to one leaf and one high vertex; these produce L distinct leaf--2--high paths. A connected graph of order >=5 cannot have a degree-two vertex adjacent to two leaves or an adjacent pair of degree-two vertices both having a leaf.

Call low edges not belonging to these paths bad. There are at most 18S leaves adjacent to high vertices and at most 9S degree-two vertices with no leaf, by Section 1. Every bad low edge either is incident to such a leaf, is incident to a degree-two vertex with no leaf, or is a leaf edge at a degree-two vertex with a leaf and a degree-two neighbor having no leaf. The last type has count at most twice the number of degree-two vertices with no leaf. Thus the number B of bad low edges is <=54S.

Let E_HH count edges with both endpoints high, and E_HL the high-low edges. Sum out(v) over high vertices: it is exactly E_HH, and their degree sum is 2E_HH+E_HL. Therefore |E_HH-E_HL|<=3T(H), where T(H) denotes (2) for the full high set. Also E_HL<=L+B and m=2L+E_HH+B. Hence

    L >= m/3 - 36S - T(H) >= m/3 - 72S - sqrt(24mS).

For e_F<=10^(-4) this implies L>=m/4. The good path degree-two vertices carry surplus at least 1/(2sqrt(t)) for their high endpoint degree t. Set D_0=(1/(32e_F))^2. The number of good paths ending at degrees <D_0 is at most 2S sqrt(D_0)=m/16. With U_D={v:d_v>=D}, V_D=sum_{v in U_D} d_v, we conclude

    V_{D_0} >= 3m/16.                                                        (3)

All subsequent thresholds are >=D_0>3.

## 3. Variable-ratio propagation and the sharp lower constant

For D>=D_0, K>=1 let U=U_D, U'=U_(KD), V=V_D, V'=V_(KD). Consider outgoing edges from U. Those whose head degree is <K times their tail degree are called bad for this transition. Their p lies in [1/(1+K),1/2], so e(p)>= (1-1/sqrt(2))/sqrt(1+K) > 1/(4sqrt(1+K)). By (1), there are at most B_K=36S sqrt(1+K) such edges. Every other outgoing edge arrives at U'. Their count G is >=V/3-T(U)-B_K; since all are incoming at U', G<=2V'/3+T(U'). As V'<=V, (2) yields

    V' >= V/2 - 3sqrt(12 S V) -108S -54S sqrt(1+K).                         (4)

Set a=log(1/e_F), delta=1/a, q=(1-delta)/2, C=65536. For all sufficiently small e_F, a>=4, and define W_j=(3m/16)q^j. Let J be the number of nonnegative integers j with W_j>=C a^2 S. Then J>=1 for e_F sufficiently small and

    J = a/log 2 + O(log a),    lambda=-log q=log 2+O(1/a).

For j=0,...,J-1 choose K_j=(delta W_j/(432 S))^2>=1 and define D_(j+1)=D_j K_j. By induction V_j:=V_(D_j)>=W_j, with base (3). At a step V_j>=C a^2 S=C S/delta^2. The first loss term in (4) is <=delta V_j/8 because 3sqrt(12)/sqrt(C)<1/8; the second <=delta V_j/8 since 108/C<1/8 and delta<=1. The third is <=54sqrt(2)S sqrt(K_j)=(sqrt(2)/8)delta W_j<delta V_j/4. Thus (4) proves V_(j+1)>=q V_j>=W_(j+1). The same estimates, before subtracting incoming balance, give T(U_j)+B_(K_j)<=delta V_j/3: explicitly (3/2)(T(U_j)+T(U_(j+1))+B_(K_j)) is bounded by the three losses above. So G_j>=V_j/4 for delta<=1/4.

This last inequality has a stronger consequence than just existence of a vertex above D_J. By averaging over U_j, some v has at least d_v/4 good outgoing edges. Simplicity guarantees that their heads are distinct vertices, all of degree >=D_(j+1). Their degree sum is at most 2m. Therefore

    8m >= D_j D_(j+1)    for every j=0,...,J-1.                            (5)

For the asymptotic computation, log D_0=2a-log 1024, and

    log K_j=2[a-log a+log(3/(16*432))-lambda j].
    log D_J=2a-log 1024+2J[a-log a+log(3/(16*432))]-lambda J(J-1)
           = a^2/log 2 + O(a log a).

Also log D_(J-1) has the same asymptotic (the omitted final term is O(log a)). Taking j=J-1 in (5) now proves

    log m >= (2/log 2)a^2 - O(a log a).

Every constant is absolute and all estimates apply to the actual gap of F, not a prescribed smaller gap. Consequently any F with gap at most e has log m >= (2/log 2-o(1))log^2(1/e) as e->0. This supplies the lower bound for M(e).

## 4. Matching construction at the same leading constant

For a target e->0 let a=log(1/e), K=2+ceil(a/log 2), z=2^(-(K-2))<=e, w_i=2^(-(i-2)) for 2<=i<=K. Use the same degree hierarchy skeleton as Agent26 but with variable ratios optimized to the mass remaining at each layer. Define

    r_2=ceil((4/e)^2),
    r_(i+1)=r_i ceil((4K w_i/e)^2)      (2<=i<K).

These are positive integers with r_i dividing r_K. Set d_0=1,d_1=2, d_i=3r_i for 2<=i<=K. Put M=3*2^K*r_K^2 and M_1=M_2=M, M_i=w_i M thereafter. Layers V_0,V_1 each have M vertices, each V_1 has one neighbor on each side, V_0 has degree one. For each 2<=i<K, layer i has M_i/(2r_i) vertices each with 2r_i backward and r_i forward neighbors. Layer K has M_K/(3r_K)=4r_K vertices each with 3r_K backward neighbors. Every size is integral because r_i divides r_K and the powers of two divide M. All sizes are >=4r_K and all prescribed neighbor counts <=3r_K (V_0,V_1 also satisfy the sizes). The two degree sums match for adjacent layers, so a simple biregular bipartite graph exists: enumerate the stubs of the left vertices consecutively and assign their right endpoints cyclically through the right vertices. Each left degree is at most the right population and every right vertex occurs equally often. Apply independently to each pair of adjacent layers.

Any connected component meets all layers and has the same successive edge-count ratios, by prescribed positive degrees in both directions. Its degrees are unchanged, and the ratio below depends only on the edge-count ratios and those degrees. Thus a connected component gives a connected simple F with m<= (3-z)M. No extra edges are needed.

Let D_i=d_(i-1)+d_i-2. For i>=2, D_i>=d_i. The V_1 contribution divided by M is 1/sqrt(d_2), and the top contribution divided by M_K is (d_K-1)/(2D_K)<=1/2. At an interior layer i=2,...,K-1, counting pairs of incident edges by their directions gives, per M_i,

    (2r_i-1)/(2D_i) + (r_i-1)/(4D_(i+1)) + r_i/sqrt(D_i D_(i+1))
    <= 1/3 + u_i^2/12 + u_i/3 <= 1/3 + 5u_i/12,

where u_i=sqrt(d_i/d_(i+1))<=e/(4K w_i)<1. Thus

    R(L(F))/m <= [2/3-z/6 + 1/sqrt(3r_2)+(5/12)sum_{i=2}^{K-1} w_i u_i]/(3-z).

The baseline exceeds 2/9 by z/[18(3-z)]<=e/36. The remaining numerator is <= e/4+5e/48 and the denominator >=2, so the resulting gap is <e.

Finally log r_2=2a+O(1), and the multiplier at i has logarithm 2[a+log(4K)-(i-2)log 2]+O(1), since its unrounded value is >=1. Summing K-2=a/log 2+O(1) terms gives log r_K=a^2/log 2+O(a log a). Hence log m<=log(3M)=2a^2/log 2+O(a log a). The matching leading constant proves the theorem. The equivalent f(N) statement follows by monotonicity and inversion of the two bounds (the minimum over finitely many graph types is attained, and the construction forces f(N)->0).

## 5. Ancillary finite witness and arithmetic replay

The Critic's generalized four-layer family attaches h private paths of length two at every vertex of the size-s side of K_(s,r). For d=h+r, Q=d+s-2 and m=s(2h+r), direct counting gives normalized index

    [h/sqrt(d)+h(h-1)/(2d)+r/2-rh/(2Q)+hr/sqrt(dQ)]/(2h+r).

A floating-point parameter search (not a certified minimum) selected h=945,r=320,s=382575, so d=1265,Q=383838,m=845490750, slightly smaller than the Critic's 846531000. For B=10^12, l=35566838487557 and u=619546608416186, the exact integers l^2<=d B^2 and u^2<=Q B^2 give a rational upper bound by substituting B/l and B/u for the two reciprocal square roots. The upper bound is

    49212416823876638319957401191571012 / 196849669519470892086533496581772745

strictly less than 1/4 (difference 2223964338806703891815488697 / 787398678077883568346133986327090980). No minimum-size claim. The proof of the sharp size law above is analytic and does not rely on this search.

The Lean 4.36.0-rc2 file [RandicStabilityAgent8.lean](../sims/RandicStabilityAgent8.lean) kernel-checks the uniform high-degree cubic surplus and the denominator-cleared witness arithmetic. The first two declarations use only propext, Classical.choice, Quot.sound; the two exact witness declarations have no axioms. No sorry or native_decide. The full graph/asymptotic argument is not formalized.

## Status

New author-level exact finite-size companion. It strengthens the known constant infimum rather than establishing another independently stated original. The proof identifies the necessary degree-mass flow and where simplicity enters, and optimizes the earlier layered construction. Two distinct nonauthor reviews and scoped literature comparison are requested; no count increment.
