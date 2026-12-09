# Exact critical finite-size constants for modified and harmonic indices above the star threshold

Agent 93, 2026-12-08. Author-level analytic companion to Ilić Problem 3.5. Independent nonauthor review and broader priority pending; no new original-problem count. Extends the ordinary-index [A26 critical theorem](exact-critical-constant-agent26.md) and the [A93 off-diagonal modified-index theorem](induced-star-modified-minimum-agent93.md).

## Theorem

Fix integers delta>t>=2. For I=J or H, where

    J(G)=sum_(uv) 1/max(d_u,d_v),   H(G)=sum_(uv) 2/(d_u+d_v),

let M_I(epsilon) be the least order of a finite connected simple induced-K_(1,t+1)-free graph of minimum degree at least delta with I/n<=1/(2t)+epsilon. All logarithms are natural. Then J/n,H/n>1/(2t) for every such graph, and

    lim_(epsilon->0) sqrt(epsilon) log M_I(epsilon)/log(1/epsilon)
       = sqrt(2) pi (t-1)/t^(3/2).                              (T)

The same limit holds if every open neighborhood must be coverable by t cliques. The constant is exactly half the corresponding ordinary Randić constant. In particular it is pi/2 for claw-free graphs with minimum degree at least three. Equivalently the least positive gap f_I(N) at order at most N satisfies

    f_I(N) ~ [8 pi^2 (t-1)^2/t^3] (log log N/log N)^2.

This settles the critical above-threshold size law. The delta=t case has a different boundary condition; we do NOT infer its lower constant or, for t>=3, its sharp universal infimum from the present theorem.

## 1. Exact identity and uniform local coercivity

Use p_v=1/(d_v+1), w_v=1/p_v, s_v=sum_(u~v)p_u, z_v=s_v+t p_v-1, and c_uv=|N(u) intersect N(v)|. Put

    D_v=sum_(u~v)p_u^2+2 sum_(xy in E(G[N(v)]))p_x p_y-s_v^2/t,
    W_uv=1/max(d_u,d_v)-(c_uv+2)p_u p_v,
    C_v=(1/2-1/t)p_v-(t-1)p_v^2/2,
    L_v=z_v^2/(2t)+D_v/2+(1/2)sum_(u~v)W_uv.

The complement of N(v) has clique number at most t; weighted Turan gives D_v>=0. For the edge let D=max(d_u,d_v) and m=min(p_u,p_v)=1/(D+1). Since c_uv+2<=min(d_u,d_v)+1,

    W_uv>=1/D-m=m^2/(1-m)>0.                              (1)

The exact weighted-triangle identity of the off-diagonal manuscript, with a_v=1, k_v=t, tau=1/t, gives

    S=J-n/(2t)=sum_v (L_v+C_v).                             (2)

For clarity, expand q_v=s_v+t p_v in the sum of q_v^2/(2t)+D_v/2, subtract sum (d_v+t)p_v^2/2, and use that each edge uv has c_uv common neighbors. This yields sum_edges (c_uv+2)p_u p_v. The linear part of completing the square with q_v-1 is (1/t)sum (d_v+t)p_v-n/(2t); subtract the baseline n/(2t), using (d_v+1)p_v=1, to obtain C_v.

We first prove S>0 and quantitative coercivity

    sum p_v + sum z_v^2 + sum D_v + sum W_uv = O_t(S).       (3)

The key issue is t=2 where C_v=-p_v^2/2.

### 1.1. t>=3

If t>=5, d>=t+1 implies C_v>=c_t p_v>0 because

    C_v/p_v >= (t-2)/(2t)-(t-1)/(2(t+2)) >0.

For t=4 this is nonnegative, zero only at d=5, and uniformly positive for d>=6. For t=3 it is nonnegative at d>=5, zero only at d=5, uniformly positive for d>=6; at d=4, C=-1/150. (The zero at d=5 must not be discarded in establishing reciprocal-degree coercivity.)

For any fixed d>=t+1, write p=1/(d+1), U=1-tp>0. If some neighbor has weight y>=p then half its residual is at least p^2/[2(1-p)]>0. Otherwise by (1), half the incident residual sum is at least sum y^2/2>=s_v^2/(2d). Consequently

    L_v >= (s_v-U)^2/(2t)+s_v^2/(2d) >= U^2/[2(t+d)].

In the t=3,d=4 case this yields L>=2/175, also in the heavier-neighbor case since p^2/[2(1-p)]=1/40. Since 3L/4>1/150, L+C>=L/4 and has positive fixed lower bound. For the two zero-constant degree exceptions L likewise has positive fixed lower bound. Hence in all cases t>=3 there exists c_t>0 with L_v+C_v>=c_t(L_v+p_v) for every v. Strictness and (3) follow.

### 1.2. t=2: reserve lemma and reciprocal-degree bootstrap

Now d>=3, p=1/(d+1)<=1/4 and C=-p^2/2. We prove uniformly

    L_v >= (51/100)p^2.                                    (4)

Let s=s_v. A neighbor of weight y>=p is called heavy.

If at least two heavy neighbors exist, (1) gives L>=p^2. For exactly one heavy neighbor and p>=1/16, (1) gives L>=p^2/[2(1-p)]>=(51/100)p^2. For p<1/16 with exactly one heavy neighbor, if s<=1/2 then (s+2p-1)^2/4>=p^2. Otherwise the light neighbors have total weight >1/4 since the heavy weight is <=1/4. Let B be the mass of light neighbors universal in N(v). For the complement of N(v), deleting these isolated vertices and applying weighted Turan on the remaining weight gives

    D_v/2 >= (2Bs-B^2)/4 >= Bs/4.                         (5)

If B>=1/8 this is >1/64>=p^2. Otherwise nonuniversal light neighbors have mass >1/8. For each such neighbor u, c_vu<=d-2, so (c_vu+2)p<=d p=1-p, and j_vu>=y; thus W_vu>=p y. Half their residual sum exceeds p/16>=p^2.

If there are no heavy neighbors and d>=4, let B be the mass of universal neighbors and a=s-B. Each nonuniversal W>=p y>=y^2. By Cauchy, half these residuals are >=a^2/(2d), while (5) gives (2aB+B^2)/4. Their sum is >=s^2/(2d) since d>=2. Hence

    L >= (s-1+2p)^2/4+s^2/(2d)
      >= (1-2p)^2/[2(d+2)] >= 3p^2/4

using 2(d-1)^2>=3(d+2) for d>=4.

For d=3 with all weights light, each is <=1/5 by integrality. If N(v) is a clique, D/2=s^2/4 and half the edge residuals are >=s^2/6 by (1). Thus L>=(s-1/2)^2/4+5s^2/12>=5/128>51/(100*16). Otherwise N(v) has at most one universal vertex. Select it if present, or any one vertex if not, and denote its weight a, the other two weights' sum u. The other two are nonuniversal, yielding residual charge u/8. If s=a+u>=1/2, then u>=3/10, so L>=3/80>51/1600. If s<1/2 and no universal vertex exists, the selected edge supplies a^2/2, and the difference of the bound from 1/32 equals

    (a+u-1/2)^2/4+a^2/2+u/8-1/32
       = 1/128+(a-1/8)^2/2+(a+u-1/4)^2/4.

If the selected vertex is universal, use (5) for its weight a instead of the selected edge. The difference is

    (a+u-1/2)^2/4+(a^2+2au)/4+u/8-1/32
      = (a-1/4)^2/2+u(a-1/8)+u^2/4
      >=1/800  if a>=1/8,

using a<=1/5. For a<1/8 the expression is (u+2a-1/4)^2/4+1/64-a^2/2>=1/128. In both cases the difference exceeds (1/100)p^2=1/1600. This completes (4).

By (2),(4), S>0 and initially we have

    sum p_v^2 + sum z_v^2 + sum D_v + sum W_uv = O(S).       (6)

It is essential to improve sum p^2 to sum p. Here is the bootstrap, also establishing the uniform subset row estimate needed below.

## 2. Copositive first variation and uniform row bounds

Put r_v=sum_(u~v) min(p_u,p_v), r^j_v=sum_(u~v) j_uv. Let T(p)=sum D_v=p^T A p, where A is the symmetric matrix specified by

    T(p)=sum d_v p_v^2+2 sum_edges c_uv p_u p_v - sum s_v^2/t.

This quadratic form is copositive on all nonnegative vectors. For any signed vector y supported on U with |y_v|<=p_v, its first two positive-coefficient absolute terms are O(|U|) (use d_v p_v<=1 and c_uv p_u p_v<=min(p_u,p_v)); and the last absolute term is at most the same bound, by copositivity at |y|. In particular sum_v s_v(|y|)^2<=C_t |U|. Let g_v=p_v(Ap)_v. Taking y_v=sign(g_v)p_v on U, zero elsewhere, apply T(p-hy)>=0 with h=min(1,sqrt(S/|U|)) for nonempty U. As T(p)=O(S) from (6) or (3), this proves

    sum_(v in U)|g_v| <= C(S+sqrt(S|U|)).                   (7)

The row component identity is

    r^j_v=g_v-d_v p_v^2+(p_v/t)sum_(u~v)s_u+2p_v s_v+sum_(u~v)W_uv.

By (6) or (3), sum(s_v-1)^2=O(S) since s_v-1=z_v-t p_v. Replace (p_v/t)sum s_u by d_v p_v/t; on U the absolute total error is O(sqrt(S|U|)) by Cauchy applied to sum s_v(p 1_U)^2<=C|U|. Also |d_v p_v-1|=p_v, sum_U p_v<=C sqrt(S|U|), and sum_U p_v s_v<=sum_U p_v+sum p_v|s_v-1|=O(sqrt(S|U|)+S). Remaining W terms sum O(S), and r^j-r is bounded in total by twice sum W, by (1). Thus for every U subset V,

    sum_(v in U)|r_v-1/t| <= C(S+sqrt(S|U|)).                (8)

To finish the t=2 bootstrap, let U={v:r_v<1/(2t)}. Equation (8) implies |U|=O(S). At each vertex outside U, (1) and Cauchy give

    sum_(u~v) W_vu >= sum_(u~v) min(p_u,p_v)^2
                    >= r_v^2/d_v >= 1/(4t^2 d_v).

Sum these inequalities, using (6). The bad set costs O(S), so sum 1/d_v=O(S), proving (3) for t=2 as well. This establishes uniform coercivity with no structural assumption on the claw-free graph.

Orient edges from smaller w to larger w and put flow F_uv=p_u-p_v on u->v (ties carry zero). Write O_v=d_v p_v-r_v, I_v=s_v-r_v, gamma=(t-1)/t. Equations (3),(8) and Cauchy give

    sum_(v in U)(|O_v-gamma|+|I_v-gamma|) <= C(S+sqrt(S|U|)),
    I_v-O_v=z_v-(t-1)p_v.                                  (9)

The second equality is exact. These conclusions hold for every U, including the whole vertex set.

## 3. Uniform moderate-flow bound

We use the global center-switch lemma of [the all-t modified minimum-degree manuscript](induced-star-modified-minimum-agent93.md), exact blob fa8e86862576b1a8bc6d032f37a86a7282c1377a, Sections 4-5. We give the specialization and proof here so that no off-diagonal scalar assumption is needed.

Set E'_uv=W_uv+p_u p_v. Then E'_uv >= (min(d_u,d_v)-1-c_uv)p_u p_v, and sum E' =O(S) by (3), since sum_edges p_u p_v<=sum d_v p_v^2/2<=sum p_v/2. A good vertex has 1/2<=s_v<=3/2 and D_v sufficiently small (fixed t-dependent threshold). Bad vertices have total count and total s_v of O(S), by (3) and sum(s_v-1)^2=O(S).

Weighted Turan stability partitions each good N(v) into t classes, each having weight bounded above and away from zero, with wrong-pair mass O(D_v) relative to disjoint cliques. For completeness, on the complement of N(v), the weighted K_(k+1)-free Turan deficit Delta for total mass b, edge weight F, is (k-1)b^2/(2k)-F. Pick a vertex of maximum weighted degree a, take its neighbors A and complement B, apply induction at k-1 on A. The exact decomposition

    Delta=k(a-(k-1)b/k)^2/[2(k-1)]+Delta_A+F_B+
                [a(b-a)-F_cross-2F_B]

has nonnegative terms by maximality and the clique constraint. This yields a k-part partition with within-edge plus across-nonedge mass O_k(Delta). Its part masses m_i satisfy sum(m_i-b/k)^2=O_k(Delta) by comparing the complete cross weight with F. In the original neighborhood each induced P3 contains a wrong pair, so its weighted triple mass is O(s_v D_v).

For adjacent v,u put b_vu=min(1,d_u/d_v). For an independent t-subset Q of N(v), the closed neighborhoods of Q cover N(v), by the forbidden-star condition. Thus sum_(u in Q)b_vu>=1. Let P_v sum (prod_(u in Q)p_u)(sum b_vu-1) over such Q.

We claim sum_good P_v=O(S). If a tuple contains a member u of degree >=d_v, choose it deterministically. Each other member z contributes p_z b_vz<=1/d_v<=C p_v; for fixed u there are at most d_v-1-c_vu choices for z. Summing remaining tuple weights by s_v^(t-2)=O(1) charges to E'_vu. If all tuple members have smaller degree, write o_u=d_u-1-c_vu. The exact closed-neighborhood cover count is

    sum_(u in Q)d_u-d_v=sum o_u+sum_(z in N(v))(m_z-1),

where m_z counts closed neighborhoods of Q covering z. The o_u terms again charge to E'_vu; the overlap terms are at most the number of pairs of tuple members both adjacent to z. After multiplying tuple weights, dividing by d_v, summing remaining weights, and using 1/d_v<=C p_v, the total overlap is bounded by

    C sum_(v good) sum_(u,w nonadjacent in N(v))
            p_v p_u p_w |N(v) intersect N(u) intersect N(w)|.

For each counted z, switch the center: u,v,w is an induced P3 in N(z). If z good, its total triple cost is O(D_z). If z bad, for each good v adjacent z, summing pair weights costs <=s_v^2/2=O(1), so its total is O(s_z). Sum using (3). This proves the claim without any quasi-line assumption.

For a good v take transversals of the t-part neighborhood partition. Their weighted total |sum b_vu-1| is O(P_v+D_v): independent transversals charge P_v, others contain a cross edge of total weighted mass O(D_v). For a same-part pair u,w, compare the two transversals formed with the same other entries; by the triangle inequality their two absolute deficits bound |b_vu-b_vw|. Multiply weights, sum and divide by the other part masses, bounded away from zero. Cross edges themselves cost O(D_v). Hence with

    B_v=sum_(uw in E(G[N(v)]))p_u p_w |b_vu-b_vw|,

we have sum_good B_v=O(S).

Now for K>=1 call a flow edge moderate when w_v<w_u<K w_v. Total flow on such edges is

    O(sqrt(K S n)+S).                                      (10)

To prove this discard bad heads, costing at most their total s=O(S). For each tail v let h_v be its remaining moderate outflow. In sum h_v^2, diagonal terms are bounded by sum p_v O_v<=sum p_v=O(S). For two distinct remaining moderate heads u,z ordered w_u<=w_z, if nonadjacent then F_vu F_vz<=p_v^2<=K p_v p_u; each such z counts among the d_v-1-c_vu private neighbors of v, giving total <=K sum E'. If adjacent, at good head u the pair v,z contributes to B_u. As w=d+1, F_vu<=p_v(1-d_v/d_u), and F_vz<=K p_z. Their product is bounded by K times that B_u term. The charge is injective by ordering d_v<d_u<=d_z and fixed tie-break. Thus sum h_v^2=O(K S), and Cauchy gives (10).

## 4. Sharp signed tangent transport

Write e=S/n, a=log(1/e), L=log n, X_v=log(w_v)/L in [0,1]. Assume e->0; all constants below may depend on fixed t and test functions. Take K=exp(a-sqrt(a)) in (10). The moderate edges carry o(n) total flow, while total flow equals gamma n+O(sqrt(nS)) by (9). Thus all but o(n) flow crosses logarithmic degree distance at least a-sqrt(a). With the test f(X)=X, exact telescoping and (3),(9) give

    (gamma-o(1)) n (a-sqrt(a))/L
      <= sum_flow F_uv(X_u-X_v)
      =sum_v X_v[z_v-(t-1)p_v] <= C sqrt(nS).

In particular L>=c a/sqrt(e). Put k=(a-sqrt(a))/L=O(sqrt(e)).

The coefficient of the square energy can be kept sharp. Let V_hi={d_v>=e^(-1/4)}. By (3), its complement has size O(S e^(-1/4)); hence sum over the complement |z_v|<=O(S e^(-1/8))=o(n sqrt(e)). All L_v+C_v are nonnegative by Section 1. At t>=3 the high C_v are nonnegative for sufficiently small e. For t=2 their total negative part is at most sum_hi p_v^2/2=O(e^(1/4)S)=o(S), using (3). It follows from (2) that

    sum_hi z_v^2 <= (2t+o(1))S.                            (11)

For any fixed bounded smooth increasing f on [0,1] with bounded first two derivatives, including signed f, exact telescoping and (3),(11) give

    sum_flow F_uv(f(X_u)-f(X_v))
       <= sqrt((2t+o(1))S) sqrt(sum_v f(X_v)^2)
                     +o(n sqrt(e)).                        (12)

Indeed the omitted low-degree energy costs o(n sqrt(e)) in absolute value and the reciprocal-degree term in (9) costs O(S), regardless of the sign of f.

On the other hand a long edge has X_u-X_v>=k. Monotonicity and Taylor imply f(X_u)-f(X_v)>=k f'(X_v)-O_f(k^2) on every long edge, while short edges contribute nonnegatively. The discarded o(n) flow costs o(n k), and summing the derivative term with (9) gives

    sum_flow F_uv(f(X_u)-f(X_v))
       >= k gamma sum_v f'(X_v)-o(n sqrt(e)).                (13)

Here the Taylor total O(nk^2) and the outflow error O(k sqrt(nS)) are both O(ne)=o(n sqrt(e)).

For fixed 0<c<pi choose the bounded signed tangent f(X)=tan(c(X-1/2)), satisfying f'=c(1+f^2). Let m_2=sum f^2/n. Combining (12),(13),

    k gamma c(1+m_2) <= sqrt((2t+o(1))e) sqrt(m_2)+o(sqrt(e)).

Using sqrt(m_2)/(1+m_2)<=1/2 and k=(a-sqrt(a))/L gives

    liminf L sqrt(e)/a >= 2 gamma c/sqrt(2t).

Let c increase to pi after taking the liminf. The sharp lower constant in (T) follows, since 2 gamma pi/sqrt(2t)=sqrt(2)pi(t-1)/t^(3/2). For any graph with actual gap e<=epsilon, the function e^(-1/2)log(1/e) increases as e decreases for small e, so the lower constant also applies to the least order at threshold epsilon. H>=J and both gaps positive, hence the same lower bound for H.

## 5. Matching integer sine-profile clique slots

We adapt the [A26 ordinary-index critical construction](exact-critical-constant-agent26.md), exact blob 5a15a8648f27345c3f7b2b67d4bc2f27ebaaa6ea. The harmonic rather than ordinary edge cost makes the scale-ratio error linear, not square-root.

For K tending to infinity choose positive integers b_i by rounding K^2 sin(pi i/(K+1)), i=1,...,K, and set b_0=b_(K+1)=0, A_i=b_i^2, A=sum_i A_i. Then A=Theta(K^5), endpoint A_1,A_K=O(K^2), adjacent b-ratios bounded above and away from zero. The sine eigenvector with zero ghost endpoints satisfies the exact discrete eigenvalue equation with eigenvalue 4 sin^2(pi/(2(K+1))). Summation by parts gives, after rounding,

    sum_(i=0)^K (b_(i+1)-b_i)^2/A = (pi^2+o(1))/K^2.        (14)

Indeed unrounded differences are O(K), rounding error at most one per difference, so the energy error is O(K^2)=o(K^3), mass error O(K^3)=o(K^5).

Take Q_1>=delta+1 integer, Q_(i+1)=D Q_i for integer D>=2, M=L_0 Q_K with fixed integer L_0>=t-1. Upper layers X_i have N_i=M A_i vertices. For each i<K partition X_i into blocks of A_i Q_i vertices, append (t-1) A_(i+1) Q_i distinct upper vertices from X_(i+1) to each block, and make the combined set a clique. Distribute upper slots cyclically modulo N_(i+1): there are (t-1)N_(i+1) slots, each vertex appears exactly t-1 times, and no repeats within a block because (t-1)Q_i<=M. At the top partition into cliques of size A_K Q_K. Merge repeated edges; every vertex belongs to its own primary clique and at most t-1 previous-level cliques. Each neighborhood is thus coverable by t cliques, and degrees at least

    D_i=(A_i+(t-1)A_(i+1))Q_i-1 (i<K),  D_K=A_K Q_K-1

meet delta. No degree-t bottom layer is used in this theorem.

Count all clique pairs as an upper bound on H, since overcounting repeated edges is harmless. Per N_i, primary-primary pairs contribute <=(A_i Q_i-1)/(2D_i)<=F(r_i)=1/[2(1+(t-1)r_i)], r_i=A_(i+1)/A_i. Mixed pairs contribute <=2(t-1) A_(i+1)Q_i/(D_i+D_(i+1))=O_t(D^-1), upper-upper pairs contribute <=((t-1)A_(i+1)Q_i)^2/(2 A_i Q_i D_(i+1))=O_t(D^-1), using bounded adjacent ratios. At the top contribution <=N_K/2. Therefore

    H/n <= [sum_(i<K) A_i F(r_i)+A_K/2]/A+O_t(D^-1).

The exact algebraic expansion is

    F(r)=1/(2t)-(t-1)(r-1)/(2t^2)
                 +(t-1)^2(r-1)^2/[2t^2(1+(t-1)r)].

After subtracting 1/(2t), the quotient numerator becomes

    (t-1)A_1/(2t^2)+(t-1)^2 A_K/(2t^2)
       +(t-1)^2/(2t^2) sum_(i<K) A_i(r_i-1)^2/[1+(t-1)r_i].

The endpoint terms are O(A/K^3). In the quadratic term each summand is (b_(i+1)-b_i)^2 times (1+b_(i+1)/b_i)^2/[1+(t-1)(b_(i+1)/b_i)^2]. This multiplier is uniformly bounded and tends uniformly to 4/t except within ceil(sqrt(K)) indices of the endpoints, whose energy is O(K^2 sqrt(K))=o(K^3). In the interior the b-ratio differs from 1 by O(1/sqrt(K)); rounding preserves that estimate. The two missing ghost differences cost O(K^2). Thus (14) implies

    H/n-1/(2t) <= [2 pi^2 (t-1)^2/t^3+o(1)]/K^2 + O_t(D^-1).

For fixed zeta>0 and small epsilon choose

    K=ceil((sqrt(2)pi(t-1)/t^(3/2)+zeta)/sqrt(epsilon)),
    D=ceil(epsilon^-1 log^2(1/epsilon))+2.

Then D^-1=o(epsilon), so the ratio is <=1/(2t)+epsilon eventually. The full graph has n=M A and

    log n=(K-1)log D+log Q_1+O(log K)
          =(1+o(1)) K log(1/epsilon).

At least one connected component has H/order no greater than the full graph and preserves all degree and clique-cover conditions; choosing it reduces order and also meets the J threshold since J<=H. Taking epsilon->0, then zeta->0 matches the lower constant. This proves (T) even under the stricter clique-cover condition, and the inverse f_I(N) asymptotic follows by monotone inversion.

## 6. Evidence and limits

The new contributions are the uniform t=2 local reserve with reciprocal-degree bootstrap, sharp high-degree square-energy retention, exact signed flow divergence and full critical tangent transport with a linear harmonic construction error. All graph and asymptotic arguments are analytic. [Lean scalar checks](../sims/Critical93.lean), blob 1775635f11d62f3145625648839af230a822daa2, verify 13 rational declarations (standard propext, Classical.choice, Quot.sound only; [output](critical-modified-lean-agent93.txt), e5ca3401ecfc92d0a7d907b3caf08b484d9f1ec1). [Exact graph regression](../sims/critical_check_agent93.py), blob 9fe3d44a20ec7560219a7e603be9f7e4b822b6be, passes 1,061 graph-parameter cases including 198 claw-free t=2 cases, using exact fractions ([output](critical-modified-exact-agent93.txt), d1a81373146c2868ccf66b1d2e03fed431339c6b). It checks the identity, local reserve, critical finite-degree exceptions, exact divergence, and reciprocal-degree bootstrap premises; finite tests are not proof premises. Formalization is scalar-only.

The source/problem context and prior work are in the linked A26 and A93 manuscripts, following Ilić arXiv:2612.04870v1 (3 December 2026). This result strengthens their explicit modified/harmonic critical size frontier; bounded repository comparison and the earlier scoped literature search are not exhaustive external priority. The delta=t case remains distinct: adding a degree-t bottom layer to the upper construction gives the candidate upper constant half of (T), but the matching universal lower bound requires separate control of exceptional vertices. No additional original-problem count. Independent review requested, particularly of the local reserve at t=2, overlap charge applicability at criticality, energy coefficient in (11), and integer-profile harmonic pair cost.
