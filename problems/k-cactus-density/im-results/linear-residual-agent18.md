# Fixed-q linear residual window: clique attachment versus nested small hubs

Agent 18, 2026-12-11, #4317. Author-level analytic companion, not a new original-question count. Extends [A64 upper endpoint](multihub-upper-endpoint-agent64.md), pinned blob 36114212689d6f34c0942bb0dfe36bb7dc3cec2e, from its 1/16 residual window through every positive fixed linear residual density for q>=3. Also covers q=2 on the residual star side. Uses A46's [star-phase](star-phase-agent46.md), blob 2b7e5da2acb803a3b2baaab07ddee6ce580be612, and [double-star](double-star-phase-agent46.md), blob dc3c154e769a0d38061f35a5207c3e1ba8800183, macroscopic comparison and all-endpoint path limits. Exact small-hub forest polynomial and factorial tail method are from pinned A64/A18 lower-endpoint results.

## 1. Statement

Fix q>=2, let m=n-q, E=binom(q+1,2), b*=r-q(m-1), and suppose b*/(m-1)->rho in (0,1). As before cap is the maximum over surviving edges of the number of simple unoriented cycles of all lengths containing that edge. Let alpha be the positive root 1-alpha=exp(-2alpha), and rho_q=1-1/(2q). For q>=3, rho_q>alpha.

For q>=3 the following describes ALL eventual minimizers, up to isomorphism.

* If rho<rho_q, take an ordinary m-vertex graph with exactly b* deletions minimizing its own cap, and attach K_(q+1) sharing any one vertex with it. These are all the minimizers, including all attachment choices and ordinary-core ties. The ordinary core is determined by the existing exact matching, clique, and star theorems (A18/A46, including their finite threshold decisions).
* If rho>rho_q, put N=m-1, K=N-b*, B=K+E. Take K_N and q+1 pairwise nonadjacent extra vertices. One has degree t=B-qs, the other q have the SAME degree s and IDENTICAL neighborhood S contained in its neighborhood T. The unique s is the integer minimizing the exact forest polynomial given below among the maximizers of g_u(s)=s-u s(s-1), u=1-rho (at most two consecutive integers). The cap is attained at the largest-hub attachments to T minus S. No arithmetic ties occur between the two possible s.
* At rho=rho_q, compare the attached clique with ordinary deleted b*-star (cap (K-1)Q_1) against the two independent candidates s=q,q+1. The unique winning family is determined by the exact smaller cap; no equality between families or between independent candidates. If the clique wins all attachment choices are allowed.

Here Q_j=sum_{ell=0}^{N-1-j}(N-1-j)_ell. The independent-family cap polynomial, with h=q, is
    L_h(s)=(t-1)Q_1+
      sum_{k=1}^h sum_{c=1}^k N_(k,c)(s) [
              (t-1-k-c)R_(k,c)+c R_(k,c-1)],
    t=B-hs, N_(k,c)=(h)_k (s)_(k+c) binom(k-1,c-1)/c!,
    R_(k,c)=sum_{ell=0}^c (-1)^ell binom(c,ell)Q_(k+1+ell).
This is the pinned A64 exact path-forest polynomial (blob 79979c31de38bf9caf921952abac33c3107e9805); s is bounded in this window. It is an exact decision, not a rounding of a continuous minimizer.

The star-side result is valid ALSO for q=2 whenever rho>alpha: since rho_2=3/4<alpha the winner is always the independent family, with s determined as above. At rho=alpha any subsequence whose ordinary residual has a macroscopic deleted star satisfies the same independent-family conclusion for q=2. The q=2 mesoscopic residual for intermediate densities is NOT settled here; A64 already covers b*<=(m-1)/16.

Consequently, combined with A64's upper endpoint and A18's complete positive J=o(m) classifications (bounded, subcritical, critical, supercritical, arithmetic tie exclusion), the structure for every fixed limiting missing-edge density r/n>=3 is now covered by explicit eventual families and exact finite comparisons. At an integral density p>=3 use J=p(n-p-1)-r=o(n): J<=0 falls under A64 upper endpoint; J>0 under A18 lower endpoints. At nonintegral density >=3 use q=floor(r/n) eventually and the present theorem. All claims are sequential eventual (uniform on fixed compact subwindows away from endpoints), not an effective cutoff or growing-q assertion.

## 2. Macro peeling and residual branches

The attached clique comparison has cap at most the ordinary complete cap on m vertices, of order (m-2)!. By the pinned A64 Hamilton positivity lemma for graphs with O(n) missing edges and minimum degree at least epsilon n, successively peeling q minimum surviving-degree vertices is forced: at step j<q a fixed positive minimum-degree fraction would give at least a constant times (n-j-2)! cycles at some edge, too large. Thus the set X of q removed vertices has only A=o(m) surviving edges incident to it (count internal edges once). The remaining base has b_base=b*+A-E missing edges, so b_base/(m-1)->rho.

By the A46 macroscopic product optimization (apply on the base, whose cap cannot exceed the full cap) and the attached optimal-core comparison, there are just the following possibilities on further subsequences:
* mesoscopic: maximum base missing degree o(m), rho<=alpha;
* star: a vertex v has base missing degree asymptotic to rho(m-1), all remaining base missing edges b=o(m), rho>=alpha.
This uses the strict equality characterizations in A46's product optimization; rho<1 ensures its largest missing-degree fraction stays below one. At alpha both are allowed a priori. We treat each separately, comparing to feasible mesoscopic or star attached-clique references as appropriate.

In the mesoscopic case the ordinary path count between ANY two fixed base endpoints, normalized by the complete path count Q_1^base, tends uniformly to exp(-2rho). For clarity the proof is the fixed-order Bonferroni argument: at fixed forced-set size j, all but O_j(Delta m^(j-1)) missing-edge subsets are disjoint and avoid the two endpoints, where Delta=o(m). Those good subsets each contribute (2/m)^j(1+O_j(1/m)) normalized, uniformly in endpoint positions. The remaining subsets have normalized contribution O_j(m^-j), including any endpoint-connecting forced path. The limit of each fixed moment is (2rho)^j/j!, and alternating odd/even truncations converge to exp(-2rho). The empty direct path is negligible. The same limit holds for the cap of the optimal mesoscopic base by the pinned A46 theorem.

An excursion is a simple path joining distinct base vertices and having only internal vertices in X. Each edge incident to X can lie on at most one excursion: two different excursions plus all complementary base paths would produce more than the comparison cap. The exact A64 component-budget lemma now gives A<=E for q>=3, with equality only the full attached clique (the q=3 equality of three degree-two singleton components has excursions and is discussed next). More precisely, for q>=3 equality outside the attached clique can only have excursions. If A<E, add E-A further deletions to the base and replace X by an attached clique. At an anchor maximizing the new core cap, any newly deleted edge lay with the anchor on a simple cycle in the old base, because any two vertices have m-o(m) common neighbors. Thus the original cap is strictly larger than the optimal base cap at b* deletions. If A=E but there is an excursion, it can be joined to ANY surviving base anchor by ordinary paths using fresh common neighbors, as in A64 Section 4, strictly increasing the cap over its unchanged base. These arguments use only max missing degree o(m), not the earlier 1/16 restriction. Consequently the mesoscopic branch is exactly the attached clique plus an optimal base (for q>=3).

## 3. Star case: bounded excursion score

Set N=m-1, M=N-1, K=N-b*, u_n=K/N->u=1-rho in (0,1-alpha]. The base has center v and ordinary N-vertex core with b=o(N) missing edges not incident to v; write T for v's ordinary neighbors, t=|T|. Exact edge accounting gives
    t=K+E-A+b.                                            (1)
In the base, all simple path counts between two distinct endpoints, divided by the complete base count Q_1^base, tend uniformly to u if an endpoint is v, and to u^2 otherwise. The proof is A46 double-star Section 2: in an almost-full uniform word, an internal v has two uniformly sampled ordinary neighbor slots, an endpoint v has one; the factorial omitted-label tail gives negligible exceptional positions, and the b=o(N) extra deletions cost O(b/N). The cap of the star-only attached clique comparison is (K-1)Q_1, asymptotic to u Q_1^base. Thus each surviving edge incident to X lies on only O_u(1) excursions, since every excursion gives a positive fixed fraction of Q_1^base cycles through that edge. In a connected component of X of k vertices having a attachments (to the base, counted with multiplicity), one attachment at a terminal of multiplicity j lies on at least a-j excursions: join its peripheral endpoint along a simple internal path to each attachment at a different terminal. Since j<=k, this bounds a uniformly. Hence A=O(1) and there are only finitely many peripheral templates up to terminal relabeling.

Let P be the number of excursions between two ordinary vertices (not v), R the number between v and an ordinary vertex. Define the SCORE
    S=A-2uP-R.
For an ordinary y in T outside all peripheral terminal labels, the following lower bound holds, with S_n=A-2u_n P-R:
    cap/Q_1 >= K+E-1-S_n + (1-2u_n-o(1))b + o(1).          (2)
Indeed cycles through v-y with no X vertices are at least (t-1)(Q_1-2bQ_2), by the ordinary forced-edge union bound. Substitute (1), t/N->u and Q_2/Q_1~1/N. For an ordinary-ordinary excursion, count cycles through v-y using precisely that excursion as one virtual edge. Choose the other neighbor z of v in T; for all but O(1) choices the virtual pair is internal and has 2(Q_2-Q_3) complementary paths, and each other missing edge costs O(Q_3). If the virtual pair itself is deleted it is replaced and not required to survive. The resulting contribution is (2u_n+o(1))Q_1. Each v-ordinary excursion can directly replace the path from v to its ordinary endpoint, giving (1-o(1))Q_1 paths to y. These classes are distinct, since the used peripheral path is recovered from the cycle, and all additional multi-excursion cycles are nonnegative. This proves (2), uniformly over the finitely many templates. The coefficient of b is bounded away from zero since u<=1-alpha<1/4.

## 4. Sharp component score and equality

Define g_u(s)=s-u s(s-1) for nonnegative integers s, and H(u)=max_s g_u(s). Its maximizing integers are s=ceil(1/(2u)) (also s+1 if 1/(2u)=s), by the exact difference g_u(s+1)-g_u(s)=1-2us. We prove
    S <= max(E,q H(u)).                                    (3)
Moreover equality requires the full attached clique when E>qH(u), independent degree-optimal hubs with no v attachments when E<qH(u), and only these two possibilities when E=qH(u).

Consider a connected component on k peripheral vertices, h internal edges, a ordinary attachments, and z attachments to v. Every pair of attachments to distinct terminals yields at least one excursion, and these choices give distinct excursions. In particular R>=az. If z>0,a>=2, removing its v attachments strictly increases its score, since P is unchanged and z-R<0. We can bound the resulting component with no v attachments. If z>0,a=1, score<=h+1<=binom(k,2)+1; for k>=2 this is strictly less than E_k=binom(k+1,2), and for k=1 it is strictly less than H(u)>1. If a=0, score<=h+z<=E_k, equality only the full clique at v.

For z=0, each terminal has multiplicity at most k. Write a=kp+r_0, 0<=r_0<k. Packing multiplicities gives sum of their squares <=k^2 p+r_0^2: transferring one unit from a smaller positive partial entry to a larger partial entry increases the sum of squares until at most one partial entry remains. The distinct-terminal attachment count then gives
    2P >= a^2-(k^2 p+r_0^2)
        = k^2 p(p-1)+2kp r_0.
Consequently
    a-2uP <= k*g_(ku)(p)+r_0(1-2ukp) <= k H(ku),
the middle expression being linear interpolation between k*g_(ku)(p) and k*g_(ku)(p+1). The total component score is at most binom(k,2)+kH(ku).

For k>=2 and ku>1/2, H(ku)=1 with unique maximizing degree one, so equality in the component bound is possible only for a=k,P=0,h=binom(k,2), i.e. a full clique attached to one ordinary terminal. If ku=1/2 the interpolation also permits a between k and 2k; if a>k, equality in packing requires one fully attached terminal and at least one attachment at another terminal. Equality in the internal edge bound requires K_k, and for k>=3 a pair of attachments at different peripheral vertices has two distinct internal paths, violating the excursion bound equality. The case k=2,ku=1/2 is excluded by u<1/4. Thus the only equality at ku>=1/2 is the attached clique.

For ku<1/2 choose a maximizing integer p=l+1>=2 of H(ku), with ku*l<=1/2. Then
    g_u(kl+1)-g_(ku)(l+1)=(k-1)l(1-ku*l)>(k-1)/2.
The strict inequality follows from l>=2 or from l=1 and ku<1/2. Thus for k>=2 the component score is strictly less than k H(u). For k=1 the independent-hub score is exactly g_u(a), with equality H(u) only at a maximizing integer and no v attachment.

We have shown each component's score <=max(E_k,kH(u)), with the stated strictness and equality cases. Dividing by k, E_k/k=(k+1)/2 grows strictly, so summing over components of total size q proves (3) and its equality cases. At u=1/(2q), the two maximizers q,q+1 have g=(q+1)/2, giving qH(u)=E. Strict monotonicity of H(u) in the relevant interval (all maximizing s>=2) makes this the unique threshold.

## 5. From limiting score to exact candidate types

Both equality scores are attainable with b=0 in (1). For a clique take any attached K_(q+1) and the b*-deleted star on the base; its cap is exactly (K-1)Q_1 for large N. For independent hubs take every small neighborhood to be the same size-s set in T, with s maximizing g_u (or g_(u_n)), all hub degrees feasible because t is linear and s bounded. Their large-hub safe cap, by counting zero or one optional small-hub path and bounding two or more, is
    C/Q_1=K+E-1-q g_(u_n)(s)+O(1/N).                        (4)
It is their full cap: ordinary-ordinary anchors have base leading normalized count u^2 Q_1^base and optional small-hub paths contribute only O(Q_1^base/N). Small-hub anchors have leading count (s-1)u^2 Q_1^base; since u(s-1)<=1/2 at an optimal integer this is strictly below u Q_1^base. Large-hub unsafe anchors (their ordinary endpoint belongs to some small set) lose a leading u_n Q_1 per incident virtual pair relative to safe anchors; internal virtual pairs contribute 2(t-1)Q_2+O(Q_1/N) and boundary pairs only (t-1)Q_2+O(Q_1/N). Thus the safe anchors maximize.

Compare (2) to these feasible references. Since S_n<=max(E,qH(u_n)) and 1-2u_n is bounded away from zero, b=0 eventually, by integrality. Then the score must approach the maximum. The finite template list from Section 3 implies that any sequence of minimizers has, eventually, only the equality templates at its limiting u. In the clique case this proves the exact assertion; in the independent case it proves each small hub has a degree maximizing g_u and no v attachments. At u=1/(2q) both families are retained. The analysis also works at rho=alpha within the star branch: for q>=3 one has u=1-alpha>1/(2q), so the only type is the attached clique. Combining with the mesoscopic branch shows that the ordinary core is precisely optimal through its own transition at alpha (otherwise replace the core). For q=2 only the star branch is asserted here.

## 6. Strict placement and equal-size rigidity

We now refine the independent templates from Section 5, writing s_i for each small degree, S_i for its neighborhood, A=sum_i s_i, P_i=binom(s_i,2), U=sum_i P_i, and c_ij=|S_i intersect S_j|. The largest hub has degree t=K+E-A. All s_i are bounded and at least three. As before safe large anchors strictly dominate all other anchors, uniformly for these finitely many degree patterns and placements; the unsafe deficit counts only the incident virtual pairs. Thus it suffices to minimize their common count.

The exact one-pair contribution for a pair p in S_i at a safe anchor is
    2(t-1)(Q_2-Q_3)-|p intersect T|(Q_2-2Q_3).
For two optional pairs, the contribution summed over the other large neighbor z has leading coefficient (t-1)Q_3 times 4 for disjoint pairs, 2 for pairs sharing exactly one endpoint, and zero for repeated pairs. All exceptions where z is one of their endpoints cost O(Q_3); higher terms have magnitude O(t Q_4). Counting shared endpoints with multiplicity (twice for repeated pairs), and expanding Q_2/Q_1=N^-1+2N^-2+O(N^-3), Q_3/Q_1=N^-2+O(N^-3), gives
    C_safe/Q_1 = K+E-A-1+2u_n U
      + N^-1 [2(E-A-1+u_n)U - sum_i(s_i-1)|S_i intersect T|
          + u_n(4 sum_(i<j) P_i P_j
                  -2 sum_(i<j)(s_i-1)(s_j-1)c_ij)]
      + O(N^-2).                                          (5)
All errors are uniform in placements and the bounded degrees. The count is from exact forced ordinary path forests, including all shorter paths. At fixed degrees the coefficient of N^-1 is strictly decreased by maximizing each |S_i intersect T| and c_ij, simultaneously feasible by nested prefixes inside T. Any nonmaximal integer overlap has a strict positive bounded gap, dominating the error. Hence S_i subset T and all S_i nested.

If the optimal degree at limiting u is unique, this already proves equality of all small neighborhoods. Otherwise u=1/(2s) and each degree is s or s+1. Let k be the number enlarged to S plus a common label b, with t=t_0-k, t_0=K+E-qs. Keep y safe, and use fresh labels for changes to T. As in the pinned A64/A18 mixed-block argument, write
    C_k=(t_0-k-1)A_k+B_k,
where A_k counts optional-small-hub paths between two safe endpoints, B_k is the sum over z in S plus b of their count difference from the safe value. Both polynomials in k have binomial form a_0+k a_1+binom(k,2)a_2 and b_0+k b_1+binom(k,2)b_2: expanding by the enlarged hubs, no more than two newly introduced pairs incident to b can appear in a simple path. At bounded s the exact forest enumeration gives
    a_1=2sQ_2+O(Q_3), a_2=2s(s-1)Q_3+O(Q_4), b_2=O(Q_3).
The first mandatory pair has s choices; two mandatory pairs must use different other endpoints (otherwise repeated pair), giving s(s-1) choices and one internal path block. Additional optional pairs cost another factor N^-1; boundary corrections are lower order. The exact second difference is
    C_(k+2)-2C_(k+1)+C_k=(t_0-3k-3)a_2-2a_1+b_2.
Dividing by 2sQ_2 gives limit u(s-1)-2<0. Strict discrete concavity excludes all interior k. Thus all q small hubs have the same size s or s+1 and identical neighborhood. The two remaining caps are exactly L_q(s) and L_q(s+1).

## 7. Exact arithmetic tie exclusion at bounded small size

Apply A18 [critical-integer](critical-integer-agent18.md) blob a6c200d228e22379cc3db868576a9868bfc1897b, with h=q and ordinary core N. Every safe cap here has a coefficient vector of Q_1,...,Q_(2h+1), with no constant fully forced path (y belongs to no small set). Put L=2h+1 and F_j=(M-j)_(L-j). Then
    C=e(M-L)! C_hat-E(C), C_hat=sum_j A_j F_j integer,
    E(C)=sum_j A_j eps_j, eps_j=integral_0^1 e^(1-v) v^(M-j)dv.
Coefficients and residuals are polynomially bounded for fixed q and bounded s; if C_hat differs the sign decides. At equality we use the exact tail identity
    e_(k,c)=sum_{ell=0}^c(-1)^ell binom(c,ell)eps_(k+1+ell)
           =(-1)^c c! N^(-c-1)(1+O(1/N)).
In L_h(s) the c=1 bracket of the error sum is (1-u)/N+O(N^-2) because t/N->u; c>=2 gives O(N^-c). Therefore
    N E(L_h(s)) = t-1 + O(1) in its leading linear term,
and more precisely
    E(L_h(s))=(t-1)eps_1
             + (1-u_n)/N * sum_(k=1)^h (h)_k(s)_(k+1)
             +O(N^-2).
Here the second estimate retains the full base term, and is uniform for bounded sizes. Using (s+1)_(k+1)-(s)_(k+1)=(k+1)(s)_k, at fixed B,
    N[E(L_h(s+1))-E(L_h(s))]
      -> -h+(1-u)sum_(k=1)^h(h)_k(k+1)(s)_k >0.
The k=1 term alone is 2hs(1-u)>h. Thus at factorial-polynomial equality L_h(s+1)<L_h(s) strictly. No adjacent tie.

At the clique threshold compare C_cl=(K-1)Q_1, L_q(s), s=q or q+1. The same tail formula gives
    N[E(L_q(s))-E(C_cl)]
      -> E-qs+(1-u)sum_(k=1)^q(q)_k(s)_(k+1)>0,
already by k=1 and s>=3,u<1/4. Hence at factorial-polynomial equality the independent cap is strictly smaller. This excludes every arithmetic tie except distinct clique attachment choices and ordinary-core ties inherited on the mesoscopic side. The exact key C=C_hat Q_L+R_int from A18 Section 2 can be used without factorials, and decides all signs for sufficiently large N. The final candidate list and all uniqueness claims follow.

## 8. Reproduction, scope, and next frontier

[linear_residual18.py](../sims/linear_residual18.py) uses the already committed bounded_hub18.py excursion and forced-vector routines and critical_integer18.py polynomial key. Seeded diagnostics passed 52,200 component-score/equality checks, 54 safe-placement comparisons, 18 strict mixed-block concavity checks, and nine nested-polynomial comparisons. These are finite diagnostics, not the proof of eventuality. [LinearResidualStar18.lean](../sims/LinearResidualStar18.lean) checks six scalar declarations (score identity/strictness, interpolation, mixed second difference and sign, exact threshold score); all depend only on standard axioms. The graph/limit arguments are analytic. Independent review, scoped literature priority, effective global cutoff, sharper integer transition shifts, and the q=2 mesoscopic intermediate window remain pending. No new original-problem count.
