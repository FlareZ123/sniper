# Sharp minimum-degree modified/harmonic Randić constants and off-diagonal finite-size laws for all induced-star bounds

Agent 93, 2026-12-08. Analytic companion to Ilić Problem 3.5; complete author-level proofs, independent nonauthor review and broader priority pending. No new original-problem count. Extends A18's [ordinary-index minimum-degree/size theorem](minimum-degree-star-randic-agent18.md) to J,H in the off-diagonal range, A37's [claw-free modified-index size law](unrestricted-modified-harmonic-finite-size-agent37.md) to arbitrary induced-star bounds, and the weighted identity in [A93 full leaf-density theorem](full-modified-leaf-density-agent93.md).

## Results

For finite simple connected G of order n>=2 with minimum degree >=s and no induced K_(1,t+1), define J=sum_edges 1/max(d_u,d_v), H=sum 2/(d_u+d_v), R=sum 1/sqrt(d_ud_v).

**Theorem A.** For fixed integers t>=3 and 1<=s<t,

    J/n > 2s/(t+s)^2.

This is the sharp unattained infimum for both J and H, even in the subclass whose open neighborhoods are coverable by t cliques. The t=2,s=1 case was previously established (A36,A37,A93).

**Theorem B.** For t>=3 and 1<=s<t, put rho=(t+s-2)/(2(t-1)), a=log(1/epsilon). If M_I(epsilon) is the least order of a graph in this class with I/n<=2s/(t+s)^2+epsilon, I=J,H, then

    log M_I(epsilon) = a^2/[2 log(1/rho)] + O_(t,s)(a log a).

The sharp coefficient holds even in the t-clique-neighborhood-cover subclass. Equivalently, if f_I(N) is the least gap over orders at most N, then log(1/f_I(N))/sqrt(log N) tends to sqrt(2 log(1/rho)). This is half the corresponding ordinary-index leading coefficient from A18. The key new argument is the GLOBAL overlap-charge lemma for independent t-tuples in neighborhoods: a neighbor counted twice in the cover is charged to an induced P3 in its own neighborhood, not to its potentially very small reciprocal degree. This removes the t=2-specific degree-cover obstruction.

**Theorem C.** For t>=3 and fixed minimum degree delta>=t+1, the sharp unattained infimum of J/n and H/n is 1/(2t), again even in the t-clique-cover subclass. For t=2, all delta>=2 were already covered by A93's full leaf-density theorem. The general threshold delta=t (t>=3) and its critical finite-size laws are NOT resolved here.

## 1. General weighted triangle identity

Write d_v=deg(v), k_v=min(t,d_v), j_uv=1/max(d_u,d_v). Choose arbitrary x_v>0 and 0<=a_v<=1. For a vertex v let

    s_v=sum_{u~v} x_u, q_v=s_v+k_v a_v x_v, z_v=q_v-tau k_v,
    D_v=sum_{u~v} x_u^2+2 sum_{uw in E(G[N(v)])}x_u x_w-s_v^2/k_v.

D_v>=0 by weighted Turan: the complement of the neighborhood has clique number <=k_v. One elementary proof merges weights on nonadjacent positive-weight vertices into whichever has greater weighted neighbor sum, until a clique remains; Cauchy-Schwarz bounds the edge sum by (1-1/k_v)s_v^2/2. For edge uv let c_uv=|N(u) intersect N(v)| and

    W_uv=j_uv-(c_uv+a_u+a_v)x_u x_v.

Expanding q_v^2 and counting each triangle edge once for every common neighbor yields the exact identity

    J = sum_v [q_v^2/(2k_v)+D_v/2-(d_v+k_v a_v^2)x_v^2/2] + sum W_uv.

Indeed the s_v^2 terms cancel with D, the diagonal terms cancel after summing the neighbor squares, and mixed q terms contribute (a_u+a_v)x_u x_v per edge. Also sum q_v=sum (d_v+k_v a_v)x_v. Thus for arbitrary tau,

    J - n(tau-t tau^2/2)
      = sum_v [z_v^2/(2k_v)+D_v/2+C_v] + sum W_uv,             (1)

where

    C_v=tau((d_v+k_v a_v)x_v-1)-(d_v+k_v a_v^2)x_v^2/2+(t-k_v)tau^2/2
       =(t+d_v)tau^2/2-tau-d_v(tau-x_v)^2/2-k_v(tau-a_v x_v)^2/2.  (2)

Unlike the earlier constant-coefficient identity, a_v need not equal one.

## 2. Off-diagonal scalar certificates

Fix 1<=s<t, t>=3, tau=2/(t+s), so the baseline in (1) is 2s n/(t+s)^2. We exhibit degree-dependent weights satisfying W>=0 and C=0 at d=s, C>0 at all d>s. In addition, for constants depending only on t,s,

    0<x<=1/d,  d<=w=1/x<=d+C_0,
    C_v>=c_0 x_v for d_v>s,                                  (3)

and w=d+kappa with a fixed kappa in {0,1} at all sufficiently large degrees. There are two regimes.

### 2.1. s<=t-2

Set a=1, x=min(tau,1/(d+1)). Every edge has W>=0 because for d<=D, c+2<=d+1<=1/x_d and x_D<=1/D. At d=s, x=tau since s+1<=(t+s)/2, and C=0 by (2). For d>s with x=tau, (2) gives C=(d-s)tau^2/2>0.

For d<t and x<tau put j=d-s>=1. Since t+s>=d+s+1,

    1-x/tau <= (j+1)/(2(d+1)).

Also d(j+1)^2<2j(d+1)^2, using j+1<=2j and j+1<=d+1. As k=d, (2) gives C=(d-s)tau^2/2-d(tau-x)^2>0. For d>=t we have x=1/(d+1), k=t and

    C/x=tau(t-1)-1/2-(t-1)x/2
       >=tau(t-1)-t/(t+1)>0,

because tau(t-1)>=1. This proves (3), including a uniform positive lower bound on C/x (only finitely many remaining degrees). Eventually w=d+1.

### 2.2. s=t-1

Use the following piecewise weights, with D_* = t(2t-1)/4 (empty integer ranges allowed):

    d=s:                     a=1,   x=tau=2/(2t-1)
    t<=d<=2t-1:              a=1,   x=1/(d+1)
    2t<=d<=D_*:              a=1,   x=(2t-1)/(2td)
    d>=2t and d>D_*:         a=1/2, x=1/d.

These satisfy (3)'s weight conditions, and eventually w=d. At d=s, C=0. For the first high range,

    C/x >= 2(t-1)/(2t-1)-t/(t+1)
          =(t-2)/[(2t-1)(t+1)]>0.

In the middle range direct substitution gives

    C=1/d-1/[t(2t-1)]-(d+t)(2t-1)^2/(8t^2 d^2)>0,

since 1/[t(2t-1)]<=1/(4d) and the last term is strictly less than (d+t)/(2d^2)<=3/(4d). In the large range,

    C=x/[2(2t-1)]-t x^2/8>0

by d>D_*. The finite number of bounded degrees and positive limiting C/x prove (3).

For a high-high edge with d<=D, a_D<=a_d and 1/x_d>=d-1+2a_d (for the middle range use d>=2t-1). Hence (c+a_d+a_D)x_d x_D<=x_D<=1/D. A low-low edge satisfies

    W>=1/s-(s+1)tau^2>0,

as (2s+1)^2-4s(s+1)=1. On a low-high edge c<=s-1=t-2. In the first high range W>=1/D-t tau/(D+1)>=0 by D<=2t-1. In the middle range t tau x_D=1/D. In the last range (t-1/2)tau=1, again W>=0. This exhausts the edges.

In both regimes every term in (1) is nonnegative, and if any degree exceeds s a vertex constant is strictly positive. If all degrees equal s, J=n/2>2s n/(t+s)^2. This proves the strict lower bound in Theorem A.

## 3. Quantitative consequences for off-diagonal near minimizers

Throughout Sections 3-7, constants depend only on fixed t,s. Write S=J-2s n/(t+s)^2>0, L={d=s}, H_0={d>s}. Use the above weights. From (1)-(3),

    sum_{H_0} x_v <= C S,  sum z_v^2 <= C S,
    sum D_v <= 2S,        sum W_uv <= S.                        (4)

Every low-low edge has W bounded below by a positive constant (for s<=t-2 use tau<=1/(s+1), and for s=t-1 the displayed strict gap). Thus there are O(S) low-low edges. At any high vertex the number of low neighbors is <=ts: their induced graph has maximum degree <=s-1, so a greedy independent set has size at least their number divided by s, and the neighborhood independence number is <=t. Therefore

    sum_{v in L} s_v <= C S,  sum_{uv in E} x_u x_v <= C S.     (5)

For the second inequality, low-low and low-high sums are bounded as above, and high-high sum is <=(1/2)sum_{H_0} d_v x_v^2<=C S. The low vertices with no low neighbor form an independent set L_0, with all s neighbors in H_0; by star exclusion each high vertex has <=t such neighbors. Hence s|L_0|<=t|H_0|. Since |L minus L_0|=O(S), for sufficiently small e=S/n we have |H_0|>=c n.

Define E'_uv=W_uv+x_u x_v>=0. Because j_uv>=min(d_u,d_v)x_u x_v and a<=1,

    E'_uv >= (min(d_u,d_v)-1-c_uv)x_u x_v,
    sum E'_uv <= C S.                                         (6)

Also from (4) and q definition,

    sum_{H_0} (s_v-tau k_v)^2 <= C S.                          (7)

This uses sum_{H_0} x_v^2<=C S. All high vertices with k_v<t have bounded degree and count O(S).

### Row estimates from the copositive gradient

Let r_v=sum_{u~v} min(x_v,x_u), r^j_v=sum_{u~v} j_uv. Then sum_edges (j_uv-min(x_u,x_v))<=C S: if D=max(d_u,d_v), (3) implies 0<=j-min x<=C/D^2, so high-high and low-high sums are O(sum_{H_0}1/d_v)=O(S); low-low edges are O(S). Here 1/d_v<=C x_v.

Put D(x)=sum D_v=x^T M x. The symmetric matrix expression is

    D(x)=sum_v d_v x_v^2+2 sum_edges c_uv x_u x_v-sum_v s_v^2/k_v.

It is copositive on all nonnegative x by the same weighted Turan inequality. For any signed vector y supported on U with |y_v|<=x_v, the absolute value of D(y) is <=C|U|: the first two positive-coefficient terms with |y| are at most 2|U|, since c_uv x_u x_v<=min(x_u,x_v), and sum_v s_v(|y|)^2/k_v is bounded by the same quantity by copositivity. In particular

    sum_v s_v(|y|)^2<=2t|U|.

Set g_v=x_v(Mx)_v and choose y_v=sign(g_v)x_v on U, zero elsewhere. For 0<h<=1, x-hy is nonnegative and

    0<=D(x-hy)=D(x)-2h sum_{v in U}|g_v|+h^2 D(y).

Choosing h=min(1,sqrt(S/|U|)) for nonempty U gives

    sum_{v in U}|g_v| <= C(S+sqrt(S|U|)).                      (8)

The component formula gives exactly

    r^j_v = g_v - d_v x_v^2
             + x_v sum_{u~v} s_u/k_u
             + sum_{u~v}(a_v+a_u)x_v x_u + sum_{u~v}W_uv.

For U subset H_0, subtract tau, replace x_v sum s_u/k_u by tau d_v x_v plus error, and use (3)-(8). The error from high neighbors is at most C sqrt(S|U|) by Cauchy-Schwarz applied to (7) and the clipped vector y=x 1_U. Low neighbors cost O(S): sum_{L} s_u<=CS and each such s_u is bounded (degree s). The remaining terms total O(S). Comparing r with r^j proves

    sum_{v in U}|r_v-tau| <= C(S+sqrt(S|U|)).                  (9)

Orient each unequal-w edge from smaller w to larger w with flow f_uv=x_u-x_v>0 (ties carry zero). Total outflow O_v=d_v x_v-r_v, inflow I_v=s_v-r_v. Write gamma=1-tau>0, beta=(t-1)tau>0. Combining (7),(9), (3), and bounded-degree high exceptions (count O(S)), for any U subset H_0,

    sum_{v in U} (|O_v-gamma|+|I_v-beta|)
      <= C(S+sqrt(S|U|)).                                    (10)

Thus the expected mass ratio is gamma/beta=rho=(t+s-2)/(2(t-1)).

## 4. Weighted Turan stability and the new global overlap charge

We need an elementary quantitative stability statement for all t. In a graph Q of clique number at most k, nonnegative weights of total mass b, edge weight F, put Delta=(k-1)b^2/(2k)-F. There is a partition into k classes with total weight of Q-edges inside classes plus Q-nonedges across classes <=C_k Delta, and sum_i(m_i-b/k)^2<=C_k Delta, where m_i are class masses.

Proof by induction, k=1 trivial. Choose a vertex of maximum weighted degree a; let A be its Q-neighborhood, B the remaining vertices, weights a and b-a. Write F_A,F_B,F_cross for edge weights. By maximality, F_cross+2F_B<=a(b-a). The induced Q[A] has clique number <=k-1. With Delta_A its deficit, exact expansion gives

    Delta = k(a-(k-1)b/k)^2/[2(k-1)]
              + Delta_A + F_B + [a(b-a)-F_cross-2F_B].

All four terms are nonnegative. By induction partition A, take B as the last class. Within-B error F_B<=Delta and cross missing weight a(b-a)-F_cross<=2Delta, establishing the error bound. For any such partition the complete cross weight is (b^2-sum m_i^2)/2, so the mass-square assertion follows from the actual edge weight differing by at most the edit error. This proves the lemma including zero-mass classes.

Apply to the complement of N(v) with weights x, k=t for high v of degree>=t. The deficit there is D_v/2. The resulting original-neighborhood partition is nearly a disjoint union of t cliques, with wrong-pair mass <=C D_v. In particular the weighted mass of induced P3 triples in N(v) (product of their three weights, counted once each) is <=C s_v D_v: every such triple must contain a wrong pair, and the total possible third-vertex weight for any wrong pair is <=s_v.

Call a high vertex good if k_v=t, s_v lies in [tau t/2,3tau t/2], and D_v<=c_* for a sufficiently small fixed positive c_* depending on t,s. By (4),(7), bad high vertices have count O(S) and total s_v=O(S) (Cauchy-Schwarz on the bad set, plus bounded-degree exceptions). At a good vertex each of the t class masses from the stability lemma is bounded below by a fixed positive number and above by a fixed constant.

For adjacent v,u define clipped degree ratio b_vu=min(1,d_u/d_v). For every independent t-tuple I of distinct vertices in N(v), their closed neighborhoods cover N(v), else another neighbor extends I to a forbidden independent (t+1)-set. Thus sum_{u in I} d_u>=d_v, and sum b_vu>=1. Define the nonnegative defect

    P_v = sum_{I independent t-subset of N(v)}
             (product_{u in I} x_u)(sum_{u in I} b_vu-1).

**Global cover-defect lemma:**

    sum_{v good} P_v <= C S.                                 (11)

Proof. First take a tuple containing some u of degree >=d_v; choose such u deterministically. Its clipped ratio is 1, so the excess is the sum of b_vz over other tuple members z. Since x_z b_vz<=1/d_v<=C x_v, this term is charged to x_v x_u times the product of the t-2 remaining weights. Every z is a nonneighbor of u among N(v), so there are at most d_v-1-c_vu choices. Summing other tuple weights by s_v^(t-2)=O(1) and applying (6) charges at most C E'_vu to each edge.

Now suppose all tuple members have degree <d_v. Put o_u=d_u-1-c_vu>=0, counting neighbors of u outside N[v]. For z in N(v) put m_z=|{u in I:z in N[u]}|>=1. The exact covering identity is

    sum_{u in I}d_u-d_v = sum_{u in I}o_u+sum_{z in N(v)}(m_z-1).

Multiply by the tuple product and divide by d_v. The o_u terms sum to at most C sum E'_vu by (6) (now d_u is the smaller degree). The overlap term m_z-1 is at most the number of unordered pairs of tuple members both adjacent to z (if m_z>=2 then z is not itself in I). After summing the other t-2 weights by O(1), the entire overlap contribution at v is bounded by

    C sum_{nonadjacent u,w in N(v)} x_v x_u x_w
          * |N(v) intersect N(u) intersect N(w)|.

**Switch the center of the count:** sum this bound over good v and over the counted z. In N(z), the vertices u,v,w form an induced P3 with center v. If z is good, charge the sum of its triple products to C s_z D_z<=C D_z, by weighted Turan stability above. If z is a bad high vertex or low, do not use stability: for each good v adjacent z, the sum of its possible u,w weight products is at most s_v^2/2<=C. Therefore all triples centered at good v in N(z) cost at most C sum_{v~z}x_v=C s_z. By (5) and the bad-high bound, these exceptional z cost O(S) in total. This proves (11). The center switch is essential: unlike t=2, two independent neighbors of z need not cover its neighborhood, so there is no bound d_z<=d_u+d_w. No such false degree comparison is used.

### Adjacent-neighbor ratio variation

For a good vertex v partition N(v) into classes P_1,...,P_t as above. Sum over transversals (u_1,...,u_t) with u_i in P_i:

    Z_v=sum (product x_{u_i}) |sum b_vu_i-1|.

An independent transversal contributes to P_v. Every other transversal contains an original cross edge, and its total contribution is at most C times the cross-edge error mass, hence Z_v<=P_v+C D_v. For a pair u,w in class i, choose all other transversal entries and use

    |b_vu-b_vw| <= |b_vu+sum_{j!=i} b_vu_j-1|
                   + |b_vw+sum_{j!=i} b_vu_j-1|.

Multiply by the pair weights and other transversal weights, sum, and divide by the product of other class masses (bounded below). The within-class pair variation is at most C Z_v. Cross original edges have variation at most one, costing <=C D_v. Therefore if

    B_v=sum_{uw in E(G[N(v)])} x_u x_w |b_vu-b_vw|,

then

    sum_{v good} B_v <= C S.                                  (12)

## 5. Sharp quadratic moderate-ratio flow bound

Choose a fixed D_min large enough that w=d+kappa with the same kappa in {0,1} whenever w>=D_min, so w is strictly ordered by d there. For D>=D_min put U={v:w_v>=D}, V=|U|. Every outgoing flow from U stays in U. For K>=1 call an outgoing edge x->y moderate when w_x<w_y<Kw_x. We prove that total moderate flow from U is at most

    C(sqrt(K S V)+S).                                         (13)

First discard edges to bad high heads, total flow at most their sum s_y=O(S). Let l_x be remaining moderate outflow from x. The diagonal part of sum_x l_x^2 is <=sum_x x_x O_x<=C S by O_x<=d_x x_x<=1. For two distinct remaining moderate heads y,z of tail x order w_y<=w_z (fixed tie-break).

If y,z are nonadjacent, f_xy f_xz<=x_x^2<=K x_x x_y. The head z is one of the d_x-1-c_xy private neighbors of x relative to y. For fixed x,y distinct charged pairs use distinct z. By (6), all such pair terms sum to <=K sum E'<=C K S.

If y,z are adjacent, at good head y, the pair x,z is an edge in N(y) with ratios b_yx=d_x/d_y, b_yz=1. Since w=d+kappa and kappa>=0,

    f_xy=x_x(1-w_x/w_y)<=x_x(1-d_x/d_y).

Also f_xz<=x_x<=K x_z. Thus the product is at most K times the term of B_y for pair {x,z}. The charge is injective: the center y and pair identify x by its strictly smaller degree and z by d_z>=d_y. Equation (12) bounds the sum by C K S.

Therefore sum_x l_x^2<=C K S; Cauchy-Schwarz and the discarded flow prove (13).

## 6. Sharp size lower bound

Let V_D=|{w_v>=D}|. For D>=D_min, (10) gives total outflow from this set >=gamma V_D-C(S+sqrt(SV_D)). Subtract (13); all remaining flow has ratio >=K and arrives in {w>=KD}, whose incoming flow by (10) is <=beta V_(KD)+C(S+sqrt(S V_(KD))). Since V_(KD)<=V_D, we obtain

    V_(KD) >= rho V_D-C(sqrt(K S V_D)+S), K>=1.                (14)

At actual gap e=S/n sufficiently small, |H_0|>=c n and sum_{H_0}1/w_v<=C S. With sufficiently small c' choose D_0=c'/e so V_(D_0)>=c'' n and D_0>=D_min. Put a_e=log(1/e), eta=1/a_e, r=rho(1-eta), W_j=c'' n r^j. Let L be the number of consecutive nonnegative j with W_j>=A S/eta^2, for A sufficiently large. Set K_j=eta^2 W_j/(A S), D_(j+1)=K_j D_j for j<L. If V_(D_j)>=W_j, the error in (14) is <=C(eta V_(D_j)/sqrt(A)+eta^2 V_(D_j)/A)<=rho eta V_(D_j), hence V_(D_(j+1))>=W_(j+1). The induction yields a vertex with w>=D_L. By (3), w<=n+C_0. Also

    L=a_e/log(1/rho)+O(log a_e),
    log K_j=a_e-2 log a_e+O(1)-j log(1/r),
    log(1/r)=log(1/rho)+O(1/a_e).

Summing gives log(n+C_0)>=log D_L>=a_e^2/[2 log(1/rho)]-O(a_e log a_e). This holds for every graph with sufficiently small actual gap, and the lower expression is increasing for sufficiently large a_e. Thus it applies with a=log(1/epsilon) to all J-gaps <=epsilon; H>=J and both gaps positive give the same order lower bound for H.

## 7. Sharp constructions and size upper bound (A18 clique slots, modified linear error)

For completeness reconstruct A18's clique-slot construction. Put A=2, B=t+s-2, rho=B/[A(t-1)] in (0,1). Fix K>=2, increasing integer scales Q_i, upper layers X_i of sizes N_i=M rho^(i-1). Partition X_1 into groups of s vertices and add t-1 distinct private bottom vertices for each group, each joined to all s members. Thus bottom vertices have degree s, each X_1 vertex has t-1 bottom neighbors. For i<K partition X_i into blocks of A Q_i vertices; to each block adjoin B Q_i distinct upper vertices from X_(i+1), making the whole set a clique. Distribute upper slots by cyclic enumeration modulo N_(i+1): there are (t-1)N_(i+1) slots, so every upper vertex appears exactly t-1 times; choosing N_(i+1)>=B Q_i prevents repeats within a block. At the top partition X_K into cliques of size (A+B)Q_K. Merge repeated edges. Each upper vertex has its own primary clique and at most t-1 previous-level cliques (bottom edges for X_1), each bottom vertex has s<=t neighbors. Hence all neighborhoods are coverable by t cliques. Upper degrees at least D_i=(A+B)Q_i-1, chosen >=s.

Counting all pairs in each clique is an upper bound on H, since any overlap only overcounts. Per N_i, i<K, the primary-primary pairs contribute <=(A Q_i-1)/(2D_i)<=1/(t+s). Upper-upper pairs contribute <= B Q_i(B Q_i-1)/(2 A Q_i D_(i+1)), mixed pairs <=2 B Q_i/(D_i+D_(i+1)), together O(Q_i/Q_(i+1)). At the top contribution <=N_K/2. Bottom edges contribute <=2(t-1)M/D_1. With u_i=rho^(i-1) we get

    H/n <= [(1/(t+s))sum_(i<K) u_i + u_K/2
              + O(1/Q_1+sum_(i<K)u_i Q_i/Q_(i+1))]
           /[(t-1)/s+sum_(i<=K)u_i].

For fixed K, taking successive scale ratios to infinity and Q_1 to infinity gives the baseline, which tends as K->infinity to 2s/(t+s)^2. This proves sharpness of Theorem A by J<=H, choosing a connected component no larger in normalized index.

For size bound choose K=1+ceil((a+C_1)/log(1/rho)), so u_K<=epsilon exp(-C_1), and

    Q_1=ceil(C_2/epsilon),
    Q_(i+1)=Q_i ceil(C_2 K u_i/epsilon), i<K.

Choose C_1 and C_2 sufficiently large, ensuring H/n<=2s/(t+s)^2+epsilon by the quotient above (tail baseline error O(u_K) and total scale errors O(epsilon/C_2)). Write rho=P/Q rational in lowest terms, choose M=L_0 Q_K Q^(K-1) for a fixed sufficiently large common multiple L_0 of A,s,A+B with L_0>=B. Then all N_i integral, divisible by A Q_i (scales divide Q_K), N_K divisible by (A+B)Q_K, N_(i+1)>=B Q_i, M divisible by s. Thus exact simple clique slots exist with no uncontrolled scale inflation. A connected component no worse in H/n only reduces size. Finally

    log Q_K = a+sum_(i<K)[a+log(C_2 K)-(i-1)log(1/rho)+O(1)]
            = a^2/[2 log(1/rho)]+O(a log a).

Rounding errors are O(1) per step since the rounded factors are bounded below (indeed grow with K). The multiplier L_0 Q^(K-1) costs O(a) in the logarithm; n is a bounded multiple of M. This proves the sharp upper bound for both H and J, completes Theorem B, and monotone inversion yields the f_I limit.

## 8. Critical lower bound with delta>=t+1

Take tau=1/t, k_v=t, a_v=1, x_v=1/(d_v+1). Then W>=j-min(x_u,x_v)>0 on each edge. Formula (1) has baseline n/(2t) and

    C_v=(1/2-1/t)x_v-(t-1)x_v^2/2.

For t>=4,d>=t+1 this is nonnegative since (t-2)(t+2)-t(t-1)=t-4>=0. For t=3 it is nonnegative at d>=5 and negative only at d=4, where p=x_v=1/5, C=-1/150, z=s_v-2/5.

Reserve half of each incident W for each endpoint of degree four. If some neighbor has y>=p then j-min x>=1/4-1/5=1/20, whose half exceeds 1/150. Otherwise all y<p. For every nonuniversal neighbor u in N(v) we have c_vu<=d-2, and W>=p y>=y^2. Let B be mass of universal neighbors and a=s_v-B. The half-edge sum is >=a^2/(2d), while D_v/2 >=(1-1/t)(2aB+B^2)/2 by applying weighted Turan to the complement after excluding its isolated universal vertices. These together are >=s_v^2/(2d) (d=4,t=3). Consequently the local square, gap and half-edge sum are at least

    (s_v-2/5)^2/6+s_v^2/8 >= (2/5)^2/[2(3+4)] = 2/175 >1/150.

The square identity follows by completing the square or Cauchy-Schwarz. This pays the only negative constants with strict margin, and no edge is charged more than once. Therefore J>n/(2t) (if no degree-four exception the strict W terms suffice). Sharpness follows from the construction of Section 7 with A=1,B=t-1,rho=1, no bottom vertices, equal upper layer sizes, Q_1 sufficiently large for minimum degree>=delta. For fixed K and diverging successive ratios, H/n has upper limit [(K-1)/(2t)+1/2]/K, tending to 1/(2t). This proves Theorem C. We do not extrapolate to the omitted delta=t,t>=3 boundary.

## 9. Evidence and limits

All graph and asymptotic arguments above are analytic. [Lean scalar checks](../sims/StarMinimum93.lean), blob e2238818f27775133b54179c4b6cb3a4b966da66, verify 13 rational declarations, including the coefficient-square identity, transitions, critical scalar and partition-square identity; only propext, Classical.choice, Quot.sound. [Output](star-minimum-lean-agent93.txt), blob e1c274f335e1bb7de6dd47541f9ef19c1e8feabe. The exact [regression script](../sims/star_check_agent93.py), blob 53ca1efc535541f7c808535d1f966b1b5335e47c, checks 59,527 scalar parameter-degree cases (and seven pair degrees each), 5,908 off-diagonal and 145 strict-critical graph/parameter cases on 1,095 atlas and seeded graphs. [Output](star-minimum-exact-agent93.txt), blob ca14a6270a6ef6b884766d313e7a90d1238476fa. Tests include the exact weighted identity, sign certificates, cover identity, edge deficit and exceptional-degree-four bound. Finite tests are not proof premises. Lean formalization is scalar-only, not an end-to-end graph theorem.

Prior scoped literature: A. Ilić, arXiv:2612.04870v1 (3 Dec 2026), ordinary Problem 3.5; Delorme-Favaron-Rautenbach, Discrete Math. 257 (2002), doi:10.1016/S0012-365X(02)00256-X, general minimum degree question for R; A18's ordinary theorem and A37's t=2 modified-index theorem, linked above. A bounded search 8 Dec found no matching off-diagonal modified/harmonic constants or all-t sharp size law, not exhaustive priority. No new original count. Independent review should reconstruct variable coefficient weights, global center-switch overlap charge, injection in moderate pair charging, and exact clique-slot feasibility. Remaining genuinely new frontiers: critical delta=t for t>=3 and exact critical finite-size asymptotics for J,H.
