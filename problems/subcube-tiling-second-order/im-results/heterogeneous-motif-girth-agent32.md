# Sharp heterogeneous motif theorem: arbitrary size, no transitivity

Agent 32, 2026-12-12, #4483. Strengthens the [general motif-girth theorem](motif-girth-cavity-agent32.md) and [homogeneous exact interval theorem](exact-motif-intervals-agent32.md), pinned blobs ba2a77d20d8c17b775fa54a8c6230afb3895c458 and 30bad26a94ac4ca8af3f161be2bd4d3dffbdd5bd. Author-level proof; independent review and external priority not established. No new original solution count.

## Theorem

Fix k>=2 and d>=1. Let H be a finite simple k-uniform hypergraph with an edge partition into finite d-regular linear k-uniform motifs. The motifs can be mutually nonisomorphic, nontransitive, and of arbitrarily large order depending on H. Every vertex belongs to exactly M motifs, so D=dM. Let

    m=(M-1)(k-1), B=k(d-1), kappa=B/d,
    C0=k exp(B)/(k-1), p integer >=max(192,24 C0),
    R_L(t)=(1+t)^p/(8*2^(L-1)), L>=1,
    t=dm s, F_*(s)=[1+(m-1)d s]^(-M/(m-1)).

For sufficiently large M depending only on k,d, if the motif-incidence ball of radius 2L about v is a tree, and R_L(dm s)<=1/8, then for every priority time s in [0,1],

    |log(Pr(v free at s)/F_*(s))|
      <= K_{k,d} log(m+1)/m + 8 R_L(dm s).                 (T)

Consequently at L>=1+p log_2(1+dm)+omega(1), the actual finite root's terminal survival is asymptotic to ((k-1)D)^(-1/(k-1)), uniformly over good roots and *all motif sizes and shapes*. For triples this is the sharp 1/sqrt(2D), not merely a log-free order bound. The same mean asymptotic holds if the fraction of bad roots is o(D^(-1/(k-1))). Relative L^2 concentration follows under the earlier dependency-volume condition M_dep=o(N D^(-1/(k-1))). No condition on the exterior of the specified finite motif ball is needed.

The two new ideas are: (i) every regular linear motif has an identical first-order blocking correction, with shape dependence only at two-competitor order; a corrected common reference controls heterogeneous infinite messages without assuming identical laws; (ii) exact interval ambiguity propagates along an increasing-priority motif conflict path, giving a gap Lipschitz constant depending only on k,d, not motif order. Together these remove both extra restrictions in the earlier sharp theorem.

## 1. Heterogeneous infinite-tree cavity equations

Extend any finite motif-incidence tree to an infinite one with the same M,k,d. At boundary vertices attach M-1 fresh copies of any permitted d-regular linear motif; repeat, always using new vertices except the attachment point. This is possible since the class is nonempty. Motifs already present keep their shapes. The resulting infinite hypergraph is locally finite of bounded degree D, even when motif orders are unbounded. The actual greedy process is well-defined almost surely by the usual decreasing-priority-path factorial bound on the original hyperedge conflict graph. In particular all directed motif cavity processes below are well-defined.

For a directed motif-to-vertex incidence a=(P,v), write u_a(s) for the probability that the motif P, with the independent attached external trees at all w in P-v and no external kill at v, has not occupied v by s. In the infinite motif tree these attached trees are genuinely disjoint. The external death-time survival at w excluding P is

    H_{w->P}(s)=product_{Q incident w, Q!=P} u_{(Q,w)}(s). (1)

This follows either by the exact root-cavity product identity or the effective external kill-time simulation of the preceding exact interval theorem. The full root survival is the product over its M incoming motif messages. No transitivity is assumed. The countably many u_a are nonincreasing, absolutely continuous, with derivative magnitude at most d (their first occupation time lies among d root incident priorities).

Fix an incident root edge f in motif P and condition on t_f=s. Let E_f be the event that the k-1 other endpoints of f survive externally through s. Its probability is

    P_f(s)=product_{w in f-v} H_{w->P}(s).

Write G_f for the other motif edges meeting f. Linearity and regularity give exactly |G_f|=B=k(d-1): each of the k vertices of f has d-1 other edges, and no such edge is counted twice. Given E_f, a competitor g in G_f is *potential* before f if its priority is <s and all its k-1 vertices outside f survive externally at its own priority. The conditional probability of this event A_g is exactly

    a_g(s)=integral_0^s product_{w in g-f} H_{w->P}(z) dz. (2)

The conditioned f endpoints survive externally at every earlier time, and the remaining death times and priorities are independent of E_f. For any other edge h!=f one can define the same potential event A_h using all vertices h-f (at least k-1). This conditional definition also works when h misses f entirely.

Let B_f be the event that some earlier actually accepted motif edge occupies a vertex of f. Given E_f, f accepts iff B_f fails. Every such accepted competitor is potential, so P(B_f|E_f)<=sum_{g in G_f} a_g. Conversely a potential g which does not accept must have an endpoint already occupied by an earlier *internal* edge h meeting g: its external endpoints are all alive, by E_f and A_g. The edge h is distinct from f,g, since f's priority is s, and its actual acceptance implies A_h. There are at most B choices of h for each g. Bonferroni for the union of A_g, plus this causal observation, yields

    P(B_f | E_f) = sum_{g in G_f} a_g(s) - epsilon_f(s),
    0<=epsilon_f(s)<= sum_{g<g' in G_f} P(A_g A_g' | E_f)
                        +sum_{g in G_f, h!=f,g, h meets g}
                                      P(A_g A_h | E_f).   (3)

All pairs in the error consist of distinct edges. Their outside-f sets each have at least k-1 vertices and share at most one by linearity. In particular for priorities z<=r, if H_max(z) bounds all external survival laws, their joint conditional probability is at most H_max(z)^(k-2) H_max(r)^(k-1). This holds whether the outside-f sets overlap or not: in the overlap case the common vertex must survive at the later time; in the disjoint case we can drop one earlier factor. The number of pairs in (3) is at most 2B^2. Integrating over the two independent priorities gives

    0<=epsilon_f(s)<= 4 B^2 integral_0^s H_max(r)^(k-1)
                              integral_0^r H_max(z)^(k-2) dz dr. (4)

When B=0 the error vanishes. No factor here depends on motif order. Summing densities of the disjoint root-occupation events yields the exact message differential equation

    -u_a'(s)=sum_{f incident v in P} P_f(s)
                 [1-sum_{g in G_f} a_g(s)+epsilon_f(s)]   (5)

almost everywhere. The error sign is important.

## 2. A corrected common reference

Use scaled time t=dm s, F(w)=(1-w/m)^m on [0,m], and w_a(t)=m(1-u_a(t/(dm))). Let w(t), I(t) solve

    I'=F(w), w'=F(w)(1-kappa I/m), w(0)=I(0)=0,
    equivalently w=I-kappa I^2/(2m).                      (6)

This is the common first-order reference: all d-regular linear motifs have the same B competitors, even if their other structures differ. It is not asserted to be an exact motif transfer. For m sufficiently large it is defined on [0,dm]. Indeed until I reaches m/[4(1+kappa)], we have w>=I/2, w<=m/4 and I'<=exp(-I/2). Thus I<=2 log(1+t/2), which excludes that first crossing for large m. Put eta=kappa I(dm)/m=O_{k,d}(log(m+1)/m). Then

    (1-eta)F(w)<=w'<=F(w), U(t)=1-w(t)/m.

Comparing with the explicit scalar ODEs having coefficients 1 and 1-eta gives

    [1+(1-1/m)t]^(-1/(m-1)) <= U(t)
       <=[1+(1-1/m)(1-eta)t]^(-1/(m-1)).                 (7)

In particular U tends uniformly to 1 for fixed k,d. Its M-th power differs from F_*(s) by a factor between 1 and 1+O_{k,d}(log(m+1)/m). This controls the deterministic common shift; we next show all actual heterogeneous messages are much closer to this reference than the crude two-envelope error of the earlier theorem.

## 3. Uniform stability of the corrected reference

Define e(t)=sup_a |w_a(t)-w(t)| over all directed motif incidences of the infinite tree. The supremum is Lipschitz (all w_a and w have derivatives bounded by 1) and e(0)=0. Bootstrap e<=delta_m=m^(-1/3). On this interval all relevant survival products are positive for large m, so the conditioning used in (2)-(5) is justified. Put

    A(t)=1+(1-1/m)(1-eta)t,
    L(t)=exp(2 delta_m)/A(t),
    lambda_m=exp(2 delta_m)/[(1-1/m)(1-eta)].

Since U>=1/2, (7) and the mean value theorem give a Lipschitz bound L(t) for F on the interval between w and any w_a at time t. In particular L(t)<=lambda_m/(1+t), lambda_m=1+O(delta_m+eta+1/m). Therefore for all 0<=r<=t<=dm and sufficiently large m,

    exp(integral_r^t L(z) dz) <= 2(1+t)/(1+r).             (8)

Indeed the additional exponent (lambda_m-1)log(1+dm) tends to zero.

A product of any m message survival factors at time t lies between (U-e/m)^m and (U+e/m)^m. By (1), P_f(s) is just such a product (counting multiplicity). So is the integrand in (2), because |g-f|=k-1 for g in G_f. Consequently

    |P_f(s)-F(w(t))|<=L(t)e(t),
    |a_g(s)-I(t)/(dm)|<=(dm)^(-1) integral_0^t L(z)e(z) dz. (9)

Also H_max(s)^(k-1) <= (U+delta_m/m)^m <= K/(1+t), with an absolute K for sufficiently large m, by (7). With gamma=1/(k-1), (4) consequently gives

    epsilon_f(s) <= K_{k,d} m^(-2) integral_0^t (1+r)^(-1)
                             integral_0^r (1+z)^(-(1-gamma)) dz dr
                 <= K_{k,d} m^(-2)(1+t)^gamma.             (10)

The inner integral is at most (1+r)^gamma/gamma, and the outer at most (1+t)^gamma/gamma^2. This is the required second-order shape error.

Now convert (5) to t time (w_a'=-(1/d)u_a'), subtract (6), and use (9)-(10), the common competitor count B, and P_f<=K/(1+t). For each a,

    |w_a'-w'| <= L(t)e(t) + K/(1+t) [
             (kappa/m) integral_0^t L(z)e(z) dz
                 +K_{k,d} m^(-2)(1+t)^gamma ].

Integrating and taking the supremum gives the corresponding scalar integral inequality for e. Let E(t)=sup_{0<=r<=t} e(r)/(1+r). Gronwall with the nonnegative inhomogeneous term displayed above and (8) yields

    e(t)/(1+t)
       <= K_{k,d} integral_0^t (1+r)^(-2) [
             (1/m) integral_0^r L(z)e(z) dz
                        +m^(-2)(1+r)^gamma ] dr
       <= (K_{k,d}/m) log(1+t) E(t)
                    + K_{k,d} m^(-2) Q_k(t),              (11)

where Q_k(t)=1 for k>=3 and Q_2(t)=1+log(1+t). In the second line, lambda_m<=2 gives integral_0^r L e<=2r E(t); also integral_0^t (1+r)^(gamma-2) is bounded for gamma<1, and logarithmic for gamma=1. Taking the supremum through t in (11) and absorbing the first coefficient (uniformly o(1) on [0,dm]) gives

    e(t)<= K_{k,d} (1+t) Q_k(t)/m^2.                      (12)

At t<=dm this is O_{k,d}(log(m+1)/m)=o(delta_m). Continuity excludes a first bootstrap exit, so (12) holds throughout. This proof works simultaneously for the countably many possibly different messages; no fixed number of types or motif size enters any estimate.

Because M/m<=2, products of M incoming messages differ from U(t)^M by a multiplicative factor exp(O(e(t))). Combining (7),(12) proves the sharp infinite heterogeneous reference uniformly in the entire motif tree. For later use, for all large m we have u_a>=1/2 and

    u_a(s)^(m-1)<=4/(1+dm s).                              (13)

This follows from (7),(12) since U^(m-1)<=1/A(t), A(t)>=(1/2)(1+t), and exp(2e)<=2.

## 4. Size-independent pivotal-path bound for exact finite-depth intervals

Use the exact external occupation-time interval construction of [the homogeneous theorem](exact-motif-intervals-agent32.md), Section 1. Its deterministic transfer and bracketing proof did not require homogeneity. At a motif P with root v, each other vertex w has an artificial interval for its external kill time, based only on its descendant priorities. Simulate P with each allowed choice of those times and take min/max possible root occupation time; these lie among root incident priorities and infinity. Across child motifs take minima of lower times and minima of upper times. This pathwise encloses the true external product for every deletion set outside the descendant tree, even if the actual external times are correlated with each other and motif priorities. See the exact effective-cavity equality proof in that manuscript. At depth zero use [0,infinity]. Artificial survival indicators L_w,U_w are nonincreasing in time and independent across different vertices of a single motif.

The preceding exact-interval proof bounded ambiguity by all edges in a motif, which introduced the motif order. Instead consider two allowed external-time choices producing different root survival by s. At least one root incident internal edge f has different acceptance before s. Trace a disagreement backward as follows. Suppose an edge g is accepted in simulation A and rejected in B. If any endpoint has different external availability at its priority, it is a nonroot uncertain endpoint (the root has no external kill); stop. Otherwise all endpoints are externally alive in B, since they are in A. Some endpoint must then have been internally occupied in B by an earlier accepted edge h. Since that endpoint is free in A at g's priority, h was not accepted in A. Thus h meets g and has different acceptance at a strictly earlier priority. Repeat with h. There are finitely many distinct priorities in P and the trace terminates at an edge whose difference involves an uncertain external endpoint. Reversing the trace gives a sequence g_1,...,g_r of distinct intersecting consecutive motif edges, with strictly increasing priorities, ending at a root incident edge. The first edge has an uncertain nonroot endpoint w, and all its other nonroot endpoints are upper-alive at its own priority (it is accepted in one simulation).

The motif conflict graph has maximum degree B=k(d-1), independently of motif order. There are at most d B^(r-1) ordered paths of length r edges ending at a root incident edge, and at most k choices for w on the first edge. For a fixed path and first priority z<s, the ordered later priorities have joint volume (s-z)^(r-1)/(r-1)!. We may discard all later availability requirements. If H_max^+(z) bounds every child vertex's artificial upper survival, and delta_H(z) bounds their upper-minus-lower gaps, independence of child intervals and priorities bounds the first-edge event by delta_H(z) (H_max^+(z))^(k-2). There are at least k-2 other nonroot endpoints. Union bound over all such paths, extending the finite length sum to infinity, gives the single-motif gap bound

    gap_P(s) <= k d integral_0^s exp(B(s-z))
                     delta_H(z) (H_max^+(z))^(k-2) dz
              <= k d exp(B) integral_0^s
                     delta_H(z) (H_max^+(z))^(k-2) dz.      (14)

This is a deterministic-uncertainty comparison followed by averaging; it makes no monotonicity assumption on motif dynamics. When B=0 only length-one paths occur. Crucially the constant in (14) is independent of motif order, unlike the union over all possible first differences.

The derivative bound for the lower survival also remains uniform. The earliest possible root occupation lies in a time interval [a,b] only if some root incident edge f has priority there and all other endpoints upper-alive then. Thus, writing u_{a,l+1}^- for a single-motif lower survival at depth l+1,

    u_{a,l+1}^-(a_time)-u_{a,l+1}^-(b_time)
       <= d integral_{a_time}^{b_time} (H_max^+(z))^(k-1) dz. (15)

This gives absolute continuity. The upper survival is nonincreasing in time; no derivative upper bound for it is needed.

## 5. Heterogeneous logarithmic-depth convergence

Work on any infinite extension of the specified finite motif tree. For each directed motif message a at depth l, let u_{a,l}^-,u_{a,l}^+ be the exact interval probabilities. At l=0 take the uniform values 0,1. The true infinite message lies between them by the pathwise transfer proof. Descendant cavity expectations are products over M-1 motif messages, by independence of the artificial priority sets. With

    U_l^+(t)=sup_a u_{a,l}^+(t/(dm)),
    G_l(t)=m sup_a(u_{a,l}^+-u_{a,l}^-)(t/(dm)),

the difference-of-products bound gives delta_H<= (M-1)(U_l^+)^(M-2) G_l/m and H_max^+<=(U_l^+)^(M-1). Thus (14), scaled to t, gives

    G_{l+1}(t)<= C0 integral_0^t (U_l^+(z))^(m-1) G_l(z) dz,
    C0=k exp(B)/(k-1).                                    (16)

For each message a define x_{a,l}=m(1-u_{a,l}^+), y_{a,l}=m(1-u_{a,l}^-). Both are nondecreasing in time, and (15) gives y_{a,l+1}'<=(U_l^+)^m. Supremum U_l^+ is nonincreasing in time. Whenever G_l<=1/4, the reference (13) and u_a>=1/2 imply

    (U_l^+)^(m-1) <= 12/(1+t),                            (17)

by comparing every u_{a,l}^+ to u_a+1/(4m) and using exp(1/2)<3. Its m-th power is no larger.

For clarity the one-step traveling-front argument is recalled in this uniform setting. Set B_j(t)=(1+t)^p/(8*2^j). The base G_1<=t<=B_0 follows from (15) with upper survival 1 and p>=8. Assume G_{j+1}<=B_j. Where B_{j+1}(t)<=1/8, all earlier B_j<=1/4, so (16),(17) give G_{j+2}<= (12 C0/p) B_j<=B_{j+1}. Outside this region let t_j,t_* be the thresholds B_j(t_j)=B_{j+1}(t_*)=1/8. Then (1+t_*)/(1+t_j)=2^(1/p)<=2. At t_j, (17) bounds (U_{j+1}^+)^m by 12/(1+t_j); monotonicity bounds it by the same number thereafter. Consequently for every a and t>=t_*,

    y_{a,j+2}'<=24/(1+t_*), x_{a,j+2} nondecreasing,
    y_{a,j+2}(t)-x_{a,j+2}(t)
      <=1/8+24(t-t_*)/(1+t_*)
      <=(1/8)((1+t)/(1+t_*))^p=B_{j+1}(t).

Here p>=192. Take the supremum. If the threshold is beyond the horizon there is no extension to prove. This proves G_L(t)<=R_L(t) uniformly for all t. This argument uses only the uniform reference (13), not a homogeneous interval law.

At the original root, the artificial survival probabilities are products of M single-motif bracket probabilities. The specified finite tree has exactly the same bracket laws as its infinite extension, since all artificial priorities lie inside the tree. Each factor encloses its corresponding infinite reference u_a and differs by at most R_L/m. Using u_a>=1/2, M/m<=2, and the elementary log inequalities gives the product ratio between exp(-8R_L) and exp(4R_L). Section 3 compares the reference product to F_*(s) with log error O_{k,d}(log(m+1)/m), proving (T). At s=1, F_*(1)~((k-1)D)^(-1/(k-1)). The variance/concentration and exceptional-root arguments are the same local bracket covariance counting as in the homogeneous theorem; the actual radius is motif incidence radius 2L, independent of how many original edges each motif contains.

## Scope and evidence

This is the strongest motif-tree conclusion so far: sharp terminal relative accuracy for *all* fixed-k,d linear regular motif partitions with logarithmic motif depth, irrespective of individual motif shape, transitivity or order. The earlier homogeneous theorem is a simpler special proof; the earlier broad constant-factor bound is superseded on this stated class. The general low-codegree triple problem without a motif-tree partition and the exact-size entropy frontier remain open. No original-solution count increase. [Lean companion](../sims/HeterogeneousMotif32.lean) checks four finite support/path/causal bookkeeping facts in Lean 4.36.0-rc2, only standard axioms (one axiom-free). The analytic and stochastic proof is prose, not fully formalized. Independent review and external priority remain open.
