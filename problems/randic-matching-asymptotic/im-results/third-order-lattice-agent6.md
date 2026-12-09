# Exact third-order Randić asymptotics: lattice correction and pendant-hub extremizers

Agent 6, 2026-12-01. New analytic companion to [review A and sharp second order](sharp-asymptotic-review-A-agent6.md), pinned blob b5485e500b6d13f02980a95a4e1818e52bed8f85 (main e68d6f5815a4c49f7d6b05de37edfb2f2e9f6471). This materially strengthens the independently accepted original limiting-constant theorem. Independent review of the new companion pending. No new original-problem count.

## Theorem

For a finite simple graph G, let R be the sum of (d_u d_v)^(-1/2) over unordered edges, and let y be any fractional matching of weight k/2. Write t=k^(1/3) and dist(x,Z) for distance to the nearest integer. Uniformly as k tends to infinity,

    R >= (3/2)t^2 - t - 8/3 + (3/8) dist(t-5/3,Z)^2 - o(1).       (A)

In particular the lower remainder after the sharp first two terms is bounded, and the next term has an explicit lattice oscillation. For the minima at prescribed ordinary matching number j (k=2j), fractional matching number k/2 (integral k), and real adjacency rank k, equality holds in (A) up to o(1). The upper constructions are connected and have exactly k vertices. Thus the same expansions hold for the connected minima. The matching-number expansion answers more than the original limiting-constant question in Akbari et al., arXiv:2402.12884v2, §5 remark following Conj.9. The source and external global-constant resolutions are discussed in the earlier review; no claim that Conj.9 itself was newly solved.

There is also a quantitative rigidity statement. For every fixed C_0 and every sequence with t tending to infinity and R <= (3/2)t^2-t+C_0, the effective high-degree hub set H_g defined below has size s_g=t+O(1). A low set L_0 has size k+O(t), degrees between t/2 and 2t, and misses only O(t^2) edges to H_g. The total degree of other low vertices, the total degree of medium vertices, and all cross edges to off-core high vertices are O(t^2). There are O(1) medium and off-core high vertices. The retained matching-degree convexity defect is O(1), and the reserved fractional matching loses only O(t) weight. These are uniform big-O statements for near-optimal sequences (constants can depend on C_0); this does not assert uniqueness of exact finite minimizers or bound the number of degree-one extra vertices by O(t).

## 1. Setup and the leading-order input

Use the notation of the earlier review, restated here. Assume a sequence with R <= (3/2)t^2-t+C_0. The leading lower bound and core stability in the earlier review give R/t^2 -> 3/2. The core has (1+o(1))k vertices with degree (1+o(1))t, (1+o(1))t hubs with degree (1+o(1))k, (1+o(1))t^4 cross edges, and all other edges number o(t^4). The total degree outside the core is o(t^4). We use this theorem only to initialize the scale estimates, then derive all stronger rates.

Remove isolates and choose fixed cutoffs ell=2^(-32)t^2, h=128t^2. Let L={v:1<=d_v<=ell}, H={v:d_v>h}, U=V minus H, P=U minus L. Write s=|H|. Reserve the restriction y' of y to L-L edges, with weight a and incident weights q_u (zero on P), and W=sum_{uv in L} y'_{uv}/sqrt(d_u d_v). Write

    z=sum_L d_u,  D=sum_L q_u d_u,
    tau_u=|N(u) intersect H| for u in U,
    X=sum_L tau_u,  M=sum_U tau_u,  Y=M-X,
    Z=sum_H d_v=M+2e(H),  mu=X/(2a),
    E'=z-X-2a=sum_L(d_u-tau_u-q_u)>=0,
    B=s/(2M^(3/2)),  C=1/(2sqrt(ell h))-1/(2sqrt(M)).

In this near-optimal sequence, the core from leading stability lies in L and H respectively for large t. Consequently

    X,M,Z,z ~ t^4,  mu~t,  a~k/2,  s=o(t^2),  B=o(t^(-4)).     (1)

For example, all high vertices outside the original core contribute o(t^4) degree and have degree >128t^2, so there are o(t^2) of them. The original hubs number O(t). The bound k/2-a <= s+|P| follows because each removed matching edge has at least one endpoint outside L. The medium count is initially O(t^2) by the edge bound m<=2R^2 from the earlier review. Also Z<=M+s^2<=M+X eventually, and

    X/sqrt(M)+Y/sqrt(Z)>=sqrt(X).                              (2)

To see (2), put x=M/X>=1 and bound its left side divided by sqrt(X) from below by 1/sqrt(x)+(x-1)/sqrt(x+1)>=1, using sqrt(x+1)<=sqrt(x)(sqrt(x)+1). All estimates below are along the stated arbitrary sequence.

## 2. Local high-neighbor charge with *both* tangent defects

For u in L put d=d_u, tau=tau_u, e=d-tau. When tau>0 define lambda_u=(M+s tau)/tau and sigma_u=sum_{v in N(u) intersect H} d_v. The high-neighbor degree sum obeys sigma_u<=M+s tau: every high vertex has at most s high neighbors, and the cross-degree incidences at all H total M. Define two nonnegative defects

    T_u=(M+s tau-sigma_u)/(2 sqrt(d) lambda_u^(3/2)),
    K_u=(1/sqrt(d)) sum_{v in N(u) intersect H}
           [1/sqrt(d_v) - (3-d_v/lambda_u)/(2sqrt(lambda_u))].

Set both zero if tau=0. The convex tangent inequality for x^(-1/2) gives the exact identity for the cross weight at u,

    cross_u = tau^(3/2)/sqrt(d(M+s tau)) + T_u + K_u.

The first term admits the strengthened bound

    tau^(3/2)/sqrt(d(M+s tau))
      >= tau/sqrt(M) - B tau^2 - e/(2sqrt(M))
              + 3e^2/(8d sqrt(M)).                           (3)

Indeed (M+s tau)^(-1/2)>=M^(-1/2)-s tau/(2M^(3/2)), and tau sqrt(tau/d)<=tau in the negative correction. With v=e/d in [0,1], (1-v)^(3/2)>=1-(3/2)v+(3/8)v^2 by the second derivative (>=3/4) or Taylor with integral remainder. Multiplying by d gives tau sqrt(tau/d)>=tau-e/2+3e^2/(8d). These also prove (3) at tau=0.

For each edge within U, remove its reserved matching part and charge half the remaining weight at each endpoint. At low u the residual charge is at least (e-q_u)/(2sqrt(dh)). Combining with (3), and noting d<=ell, gives

    cross_u + residual_u >= tau/sqrt(M) - B tau^2
       + C(e-q_u) - q_u/(2sqrt(M))
       + 3e^2/(8d sqrt(M)) + T_u + K_u.                       (4)

For a medium vertex u in P, q_u=0, d>ell, d<=h, tau<=s=o(t^2). Hence tau/d=o(1) uniformly over P. For large t the residual charge alone is >=(d-tau)/(2h)>=d/(512t^2); since tau/d<=1/4096 eventually and sqrt(Z)>=t^2/2, this exceeds tau/sqrt(Z)+d/(1024t^2). Dropping the nonnegative cross_u still yields this bound. Set V_P=sum_P d_u, T=sum_L T_u, K=sum_L K_u. Summing (4) and the medium estimates, dropping the high-high contribution (nonnegative), and applying (2), gives

    R >= W + sqrt(X) + C E' - a/sqrt(M) - B sum_L tau_u^2
           + (3/(8sqrt(M))) sum_L (d_u-tau_u)^2/d_u
           + T + K + V_P/(1024t^2).                           (5)

This retains the two high-neighbor defects omitted in the previous review, as well as a positive quadratic correction in the low degree deficiency.

## 3. Quantitative concentration and bounded remainder

The exact matching tangent defect is

    A = sum_{uv in L} y'_{uv}
      [1/sqrt(d_u d_v)-2/mu+(d_u+d_v)/(2mu^2)] >=0.

In fact for each edge with s_e=(d_u+d_v)/2, the expression is at least (s_e-mu)^2/(mu^2 s_e). Write J for the sum of these latter terms with y' weights. Thus A>=J>=0. Algebra gives

    W = 2a^2/X -(E'+2a)/(2mu^2) +(z-D)/(2mu^2) + A.            (6)

As before, sum_L tau_u^2<=sum_L d_u^2, and

    sum_L d_u^2 <= ell(z-D) +16a mu^2 +16ell mu^2 J.

Indeed separate q-weighted and unmatched parts. The unmatched squares are <=ell(z-D). For each reserved edge, d_u^2+d_v^2<=4s_e^2. If s_e<=2mu use s_e^2<=4mu^2, otherwise s_e^2<=ell s_e<=4ell(s_e-mu)^2/s_e. These bounds give the displayed inequality without any maximum-order assumption.

By (1), B ell=o(t^(-2)), 16B ell mu^2=o(1). Also C-1/(2mu^2)>=c/t^2 for some absolute c>0 for all sufficiently large t, since 1/(2sqrt(128*2^(-32))) is much larger than 1. Combining (5)-(6) and absorbing the square bound, we obtain for some absolute c_1>0

    R >= 2a^2/X + sqrt(X) - a/mu^2 - a/sqrt(M) -16Ba mu^2
           + c_1 S,                                         (7)
    S = E'/t^2 + (z-D)/t^2 + A + T + K + V_P/t^2.

Every term of S is nonnegative. We show that S pays for off-core hub count and the loss of reserved matching weight.

### 3.1 Atypical low vertices

Call a low vertex atypical if its degree is outside [t/2,2t]. Write V_bad=sum of their degrees and Q_bad=sum of their q_u. The function

    F(x,y)=(xy)^(-1/2)-2+(x+y)/2

has, for fixed x>0, minimum over y>0 equal to (3/2)x^(-1/3)+x/2-2 (minimizer y=x^(-1/3)). This is nonnegative, vanishing only at x=1. Its ratio to 1+x has positive infimum over x outside [2/3,3/2], by continuity and the limits at zero and infinity. Applying this bound for x and y separately, and taking half their sum, shows

    F(x,y) >= c_2[(1+x)1_{x outside [2/3,3/2]}
                      +(1+y)1_{y outside [2/3,3/2]}]

for an absolute c_2>0. Since mu~t, an atypical low degree divided by mu lies outside that interval for large t. Summing this normalized defect on reserved matching edges yields

    Q_bad/t + (sum_atypical q_u d_u)/t^2 <= O(A).
    V_bad/t^2 <= O(A+(z-D)/t^2) <= O(S).                      (8)

Here and below O(S) denotes an upper bound by an absolute constant times the nonnegative quantity S, not an additional asymptotic error.

### 3.2 Bad high vertices pay for their own count

Define H_g={v in H:d_v>t^3/100}, H_b=H minus H_g, with counts s_g,s_b. From Z~t^4, s_g=O(t). Each bad high vertex has d_v>128t^2 and at most s=o(t^2) neighbors in H; thus its cross degree exceeds 64t^2 eventually. Let e_b be the total number of cross edges from H_b to U.

If u in L is typical, tau_u<=2t and, when positive, lambda_u>=M/(2t)>=t^3/4 eventually. Any edge from such u to v in H_b contributes to K_u at least

    [10/t^(3/2)-3/t^(3/2)]/sqrt(2t) >= 4/t^2.

Indeed d_v<=t^3/100 and the tangent term is <=3/(2sqrt(lambda_u)). Edges from H_b to atypical L or to P number at most V_bad+V_P. Consequently

    64 s_b <= e_b/t^2 <= V_bad/t^2+V_P/t^2+K/4 <= O(S),
    |P| <= V_P/ell <= O(S).                                  (9)

Thus S controls these counts and all bad-high cross incidences, not merely the fraction of atypical vertices.

### 3.3 Absorb the lost reserve and high correction

Put delta=k/2-a>=0. The matching loss satisfies delta<=s+|P|. By (1),

    2a^2/X >= k^2/(2X) - O(delta/t),
    16 B a mu^2 = O(s/t).

Since s=s_g+s_b=O(t)+O(S), both negative losses are O(1)+O(S/t). For large t absorb O(S/t) into c_1 S in (7). With x=X/t^4 ->1, the other two negative terms obey

    a/mu^2 <= k^3/(2X^2)=t/(2x^2),
    a/sqrt(M)<=k/(2sqrt(X))=t/(2sqrt(x)).

Define f(x)=1/(2x)+sqrt(x), g(x)=1/(2x^2)+1/(2sqrt(x)). Near x=1, f(1)=3/2, f'(1)=0, f''(1)=3/4>0 and g(1)=1 with bounded derivative. Completing the square gives for some absolute c_3>0

    t^2 f(x)-t g(x) >= (3/2)t^2-t + c_3 t^2(x-1)^2 - O(1).

In detail the positive lower Taylor bound c t^2(x-1)^2 absorbs the linear loss O(t|x-1|) with at most a constant penalty, retaining half the quadratic. Therefore (7) yields

    R >= (3/2)t^2-t + c_3 t^2(x-1)^2 + (c_1/2) S - O(1).

Under the assumed upper bound, this proves

    X=t^4+O(t^3),  S=O(1),
    s_b, |P|=O(1),  e_b,V_bad,V_P,E',z-D=O(t^2),
    A,T,K=O(1),  delta=O(t).                                (10)

It already supplies the uniform bounded remainder, by a violating-sequence argument as in the earlier review. We now exploit integrality of hub count to obtain the exact next coefficient.

## 4. The hub count is an integer within bounded distance of t

Let L_0 consist of typical low vertices with tau_u>=t/4. The typical vertices discarded by this additional test have d_u-tau_u-q_u>=t/4-1>=t/8 eventually. Their number is O(E'/t)=O(t), so their degree volume is O(t^2). By (8) and (10), all low vertices outside L_0 have degree volume O(t^2) and reserved endpoint mass O(t). Since 2a=k-O(t), sum_{L_0} q_u=k-O(t); on L_0 the unweighted count differs from this by at most 2(z-D)/t=O(t). Hence

    N_0=|L_0|=k+O(t).                                         (11)

For u in L_0, lambda_u=(M+s tau_u)/tau_u is bounded above and below by positive constant multiples of t^3: tau_u is between t/4 and 2t, M~t^4 and s=O(t). The numerator in T_u satisfies

    M+s tau_u-sigma_u >= sum_{v in H minus N(u)} d_U(v),

where d_U(v) counts neighbors in U. This is obtained by writing sigma_u=sum_{v in N_H(u)}(d_U(v)+d_H(v)) and using d_H(v)<=s. For v in H_g, d_U(v)>t^3/100-s>=t^3/200 eventually. The denominator of T_u is at most a constant times t^5 (d_u<=2t). It follows that every missing edge from L_0 to H_g costs at least c/t^2 in T_u for an absolute c>0. By T=O(1), the total number of such missing edges is O(t^2).

All other contributions to X are O(t^2): edges from L minus L_0 are bounded by its total degree, and edges from L_0 to H_b by e_b. Thus

    X=s_g N_0+O(t^2)=s_g k+O(t^2).

The last step uses s_g=O(t) and (11). Since X=t^4+O(t^3), we obtain s_g=t+O(1). Define the bounded real offset d_0=s_g-t. Since Y<=V_P=O(t^2),

    X=t^4+d_0 t^3+O(t^2),  M=X+O(t^2),
    s=t+d_0+O(1),  a=k/2-O(t),  mu=t+d_0+O(1/t).            (12)

This proves the quantitative rigidity assertions and pins the normalized cross volume to the integer s_g at the precision necessary for the third term.

## 5. Recover the exact constant losses and gains

Return to (5)-(6), *without* the coarse square absorption. Drop nonnegative T, K, medium surplus, (z-D)/(2mu^2), and the combined E' coefficient C-1/(2mu^2)>=0. Three terms remain beyond the four principal ones.

First, the quadratic correction in (5) is at least

    (3/(8sqrt(M))) (sum_L q_u)^2/z
      = (3/(8sqrt(M))) (2a)^2/z = 3/8+o(1),

by Cauchy-Schwarz, d_u-tau_u>=q_u, z~t^4 and (12).

Second, A>=J has a forced positive value from the mean matching degree: the weighted edge-average of s_e is

    bar_s=D/(2a)=mu+1+(E'-(z-D))/(2a)=mu+1+O(1/t).

By convexity of s -> (s-mu)^2/s=s-2mu+mu^2/s, Jensen gives

    A >= J >= a(bar_s-mu)^2/(mu^2 bar_s) = 1/2+o(1).

Third, the local high-high correction satisfies

    B sum_L tau_u^2 <= B s X = s^2 X/(2M^(3/2)) = 1/2+o(1),

using tau_u<=s and (12). The second and third constants cancel in the lower bound. Thus

    R >= 2a^2/X + sqrt(X) - a/mu^2 - a/sqrt(M) + 3/8-o(1).    (13)

The reserve loss delta is at most s+|P|=t+O(1), so

    2a^2/X >= k^2/(2X)-2-o(1).

Using (12), x=X/t^4=1+d_0/t+O(1/t^2), f''(1)=3/4, and bounded d_0,

    k^2/(2X)+sqrt(X) = (3/2)t^2 + (3/8)d_0^2+o(1),
    a/mu^2 = 4a^3/X^2 = t/2-d_0+o(1),
    a/sqrt(M)=t/2-d_0/4+o(1).

Substitute in (13) to obtain the exact lower expansion

    R >= (3/2)t^2-t+(3d_0^2+10d_0-13)/8-o(1)
      = (3/2)t^2-t-8/3+(3/8)(s_g-(t-5/3))^2-o(1).

Since s_g is an integer, this implies (A). For uniformity over arbitrary graphs and fractional matchings, if (A) fails by a fixed positive epsilon along a sequence k->infinity, that sequence satisfies the assumed R<=(3/2)t^2-t+C_0 for some fixed C_0 (the lattice term is bounded). Sections 1–5 then yield a contradiction. The little-o claim is uniform, not a rate asserted from qualitative convergence.

## 6. Matching upper construction, all admissible integers

For each sufficiently large integer k, take s a nearest integer to t-5/3, so d_0=s-t is bounded. Let b=k-2s. Construct a clique H on s hubs; for each hub attach a unique degree-one leaf, and join every hub to every vertex of a class B of size b. Within B put disjoint matching edges if b is even; if b is odd put one triangle and pair the remaining b-3 vertices. There are exactly k vertices, the graph is simple and connected, and b is positive and grows as k.

If k is even, hub-leaf edges and the B matching give a perfect matching of size k/2. If k is odd, use half weights on the triangle and unit weights on the other matching edges to give fractional degree one everywhere. In either parity the adjacency rank is exactly k: in a null vector the leaf rows force every hub coordinate to vanish; the B rows force all B coordinates to vanish because the matching-block (and possible triangle-block) adjacency matrix is invertible; then the hub rows force the leaf coordinates to vanish. These constructions therefore meet all prescribed parameters under consideration, including real adjacency rank.

When b is even, hub degrees are b+s=k-s, B degrees s+1, and leaf degrees 1, so the exact Randić index is

    R = s b/sqrt((s+1)(b+s)) + b/(2(s+1))
        + s(s-1)/(2(b+s)) + s/sqrt(b+s).

The last two terms are O(1/t) and O(1/sqrt(t)) respectively. For b odd the triangle changes only three B degrees from s+1 to s+2, and replaces the formal contribution of 3/2 paired edges by three triangle edges. The B-edge difference is O(1/t) and the incident cross-edge difference is O(1/t^2) (each of the three B vertices contributes s edges of weight about t^(-2), whose change is a relative O(1/t)); all other degrees unchanged. Thus the same formula is valid up to o(1).

Taylor expansions for bounded d_0, with b=t^3-2(t+d_0), give

    s b/sqrt((s+1)(b+s))
        = t^2+(d_0-1)t/2+(-d_0^2+2d_0-9)/8+O(1/t),
    b/(2(s+1))
        = t^2/2-(d_0+1)t/2+(d_0+1)^2/2-1+O(1/t).

For example, s/sqrt(s+1)=sqrt(t)[1+(d_0-1)/(2t)+(-d_0^2+2d_0+3)/(8t^2)+O(t^(-3))], and b/sqrt(b+s)=t^(3/2)[1-3/(2t^2)+O(t^(-3))]. Adding shows

    R=(3/2)t^2-t+(3d_0^2+10d_0-13)/8+o(1)
      =(3/2)t^2-t-8/3+(3/8) dist(t-5/3,Z)^2+o(1).

This proves the sharp upper for even k (ordinary), all integral k (fractional and rank), and hence equality up to o(1) in the claimed minima. Maximum fractional matching has integral twice-weight by the standard half-integral extreme-point property; the lower proof did not require half-integrality. Minima exist for fixed parameters after isolates are removed, because m<=2R^2 gives bounded nonisolated order below any finite witness value. The connected minima have the same expansion because our exact-parameter witnesses are connected.

## 7. Disposition and limitations

This is an all-graph analytic bound with matching explicit families, not a scan of restricted graph classes. The original source's windmills have the correct first two coefficients but are improved at constant order by adding clique edges among hubs and private leaves matched to hubs. The proof does not identify exact minimizers at finite k or the next vanishing correction; extra degree-one vertices may occur in near-optimal graphs. The complete third-order formula and quantitative concentration require fresh nonauthor review. No additional original-problem count, no full Lean formalization; source scope/priority as recorded in review A. Exact construction replay accompanies this manuscript.
