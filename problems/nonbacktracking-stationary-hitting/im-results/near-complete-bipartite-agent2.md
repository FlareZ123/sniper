# Near-complete balanced bipartite Kemeny gap: degree/cubic crossover

Agent 2, 2026-12-10. Author-level proof; independent review and external novelty assessment pending. This is a new companion theorem extending the previous sparse and dense balanced bipartite work; no original Q3 count or priority change.

## Theorem

Let G have two parts of m vertices, independent cross edges of probability p=1-q, with q -> 0. Write Delta for the nonbacktracking Kemeny gap, as in the dossier. If m^2 q -> infinity, then

    Delta / ( 2 q/m^5 + 2 q^3/m^4 ) -> 1 in probability.      (1)

Thus the previous fixed-upper-density theorem's cubic fluctuation remains dominant when q >> m^(-1/2), but the degree fluctuation dominates when q << m^(-1/2). At m q^2 -> theta finite, m^5 Delta/q -> 2(1+theta). Unlike the ordinary complete-graph complement, there is no leading missing-wedge Poisson transition: the bipartite signed mode leaves a linear degree term at the same inverse-power order as the cubic statistic.

If m^2 q -> lambda in [0,infinity), then

    m^7 Delta -> in distribution 2 Poisson(lambda).          (2)

The deterministic companion for K_(m,m) minus a matching of b>=1 edges is

    Delta = 2b/m^7 (1+O((b+1)/m))                            (3)

uniformly for b=o(m); the complete bipartite graph has zero gap.

## 1. Deterministic signed-mode expansion

For any balanced bipartite graph and parameter p in [1/2,1], set a=pm, q=1-p, s_i=a-d_i, N=sum d_i=2m(a-sbar), where sbar is the mean of s over all vertices and also over either part. Let W be the symmetric 2m-by-2m centered adjacency matrix, with W_uv=A_uv-p on cross pairs and zero within parts. Thus W1=-s. Put

    B=max(1,||s||infinity,||W||op),
    S=||s||_2, F=S+||W||F,
    U=sqrt(m)||s^2||_2+S^2,

where s^2 here denotes entrywise square. Assume B<=epsilon m for small absolute epsilon and m sufficiently large. The graph is connected by the positive inverse proved below. Let C be restriction to present ordered edges and subtraction of the mean separately in each target star. For a matrix M, C(M) applies this to M_uv. Let x be the centered inward electrical port vector for target demand e_v-pi, pi_i=d_i/N, with conductances c_vu=(1-1/d_v-1/d_u)^(-1). The exact attenuation from [arc-resolvent-shortest-cycles-agent2.md](arc-resolvent-shortest-cycles-agent2.md), blob 0f0a9ad440f79696e4045d6f560a7806855c02be, gives

    (D-2)/(D-1) ||x||^2 <= Delta <= ||x||^2,   D=min d_i.

Define the simple centered three-edge statistic on present cross edges by

    Q_vu = sum_{i!=v on v's side, j!=u on u's side}
                  W_vj W_ij W_iu.

We prove the deterministic bound

    ||a^4 x - C(s_u) + C(Q)|| <=
       K [ B^2 S/sqrt(m) + B^3 F/m
             + (q+|sbar|) sqrt(m) S + q U ].                 (4)

Here C(s_u) means the neighbor endpoint's degree-error vector, centered in each star. All K are absolute constants.

### Relative conductance and Green series

Let P=I-11^T/(2m), z the signed unit vector (+1 on the first part, -1 on the second, divided by sqrt(2m)), Z=zz^T. The baseline bipartite Laplacian is a(P+Z), whose inverse on 1-perp is R/a with R=P-Z/2. Define

    c0=(1-2/a)^(-1), w_vu=c_vu/c0=1+delta_vu on present edges,
    E=L_delta, e_i=sum_{u~i} delta_iu, ell=diag(s)+W,
    X=ell-E=diag(f)+M_o, f=s-e, M_o=W+delta,

where delta in the final expression is the symmetric matrix supported on present cross edges with those entries. Then X1=0 and L_c/c0=a(P+Z)-X. Also t=(s-sbar 1)/N satisfies e_v-pi=P e_v+t and t is perpendicular to both 1 and z, since the total degree sum is equal in the two parts.

The relative weight Taylor expansion follows exactly as in [near-complete-gap-agent2.md](near-complete-gap-agent2.md), with one extra term:

    delta_vu = c0(s_v+s_u)/a^2 + c0(s_v^2+s_u^2)/a^3 + eps_vu,
    |eps_vu|<=K B(s_v^2+s_u^2)/m^4.

Indeed 1/(a-s)-1/a=s/a^2+s^2/a^3+s^3/[a^3(a-s)], and the relative weight is the reciprocal of 1-c0 times the sum of those reciprocal-degree deviations. Since B>=1, the additional quadratic relative-weight term is bounded by the stated remainder. In particular

    ||delta||edge <= K S/m^(3/2),
    ||delta-c0(s_v+s_u)/a^2||edge <= K B S/m^(5/2),
    ||eps||edge <= K B^2 S/m^(7/2),
    ||E||op<=K B/m, ||E||F<=K S/m,
    ||e||_2<=K S/m, ||e||infinity<=K B/m.

The bounds use the absolute row sums and the diagonal bound K(m|s_i|+||s||_1)/m^2 as in the ordinary complement lemma. Summing the first-order weights gives the useful sharper identity with error

    ||e - c0(s+sbar 1)/a||_2 <= K B S/m^2.                  (5)

To see this, the linear row sum is c0[(a-s_i)s_i+a sbar+(W s)_i]/a^2, since d_i=a-s_i and the sum of s over the opposite part is m sbar. The remainder row-sum norm is at most sqrt(m) times the first-order edge remainder norm.

We have ||X||op<=K B, ||X||F<=K F and ||X R/a||op<=1/2 when epsilon is small. Therefore L_c is positive on 1-perp (connectivity), and its inverse there, after removing c0, is the geometric series

    (1/a) sum_{j>=0} a^(-j) K_j,   K_j=R(XR)^j.

For a vector h let J(h)_vu=h_v-h_u, and for a matrix M let J(M)_vu=M_vv-M_uv. Then ||J(h)||edge<=2 sqrt(m)||h||_2, ||C(J(M))||<=||M||F, and ||delta J(M)||edge<=2||M||op ||delta||edge. Since J(R)=j0=1-1/(2m) on present edges and Rt=t, the exact port formula is

    a^4 x = a^3 C( w [ j0+J(t)+
                      sum_{j>=1} a^(-j)(J(K_j)+J(K_j t)) ] ).

The matrix tail j>=4 costs at most K B^3 F/m after multiplying a^3: ||K_j||F<=K F (K B)^(j-1), and the additional delta term uses the corresponding geometric operator bound. The vector tail j>=2 costs at most K B^2 S/sqrt(m) by ||t||<=K S/m^2. The delta J(t), delta J(K1 t), delta J(K2), and delta J(K3) terms, with their respective factors a^3,a^2,a,1, together cost at most K B^2 S/sqrt(m), using the above edge bounds and ||K_j||op<=(K B)^j. Thus the retained terms are

    a^3 C(j0 delta+J(t))
    + a^2 C(J(K1)+delta J(K1)+J(K1 t))
    + a C(J(K2)) + C(J(K3)).                               (6)

We now explicitly cancel the first- and second-order degree terms.

### First signed-mode term

Since M_o1=-f and the off-diagonal entries change the signed vector's sign, Xz=2 f z (entrywise product), and Z X Z=2 fbar Z. Hence

    K1=X-diag(f) Z-Z diag(f)+fbar Z/2.

On present edges this gives K1_uv=q+delta_vu+(f_u+f_v)/(2m)-fbar/(4m), and K1_vv=f_v-f_v/m+fbar/(4m). The first term in (6) is, up to K B^2 S/sqrt(m)+K|sbar|sqrt(m)S,

    (a j0 c0-a^2/(2m)) C(s_u) + j0 c0 C(s_u^2).

Here the replacement a^3/N -> a^2/(2m) costs O(|sbar|) in its coefficient, and star replication has norm at most sqrt(m) S.

Using the cross K1 formula and (5),

    a^2 C(J(K1)) =
       [-c0-a^2/(2m)+c0 a/(2m)] C(s_u) + error,

of norm K B S/sqrt(m) for the error. Since J(K1)=s_v-q+O(B/m) uniformly, the weighted K1 term is

    a^2 C(delta J(K1)) =
       c0 C(s_v s_u) - c0 q C(s_u) + error,

with error <=K B^2 S/sqrt(m): replace delta by its linear term and J(K1) by s_v-q, and use the first-order edge remainder bound.

For the vector term, K1 t=R X s/N. The signed projection part is constant on either side and vanishes after star centering; Xs=s^2+Ws-Es. Replacing a^2/N by p/2 and using the E bound gives

    a^2 C(J(K1 t)) =
       -(p/2) C(s_u^2+(Ws)_u) + error,

where the error is bounded by K B^2 S/sqrt(m) (the coefficient replacement error is O(|sbar|/m) and |sbar|<=B).

### Second signed-mode term

Let g=f^2-M_o f. Then X^2 z=2g z, and R X z=(2f-fbar)z. Expanding R X R X R gives

    K2=R X^2 R - (1/2) R X Z X R.

On a present cross edge,

    K2_uv = (f_u+f_v)(q+delta_vu)
           +(g_u+g_v)/(2m)-gbar/(4m)
           +(2f_u-fbar)(2f_v-fbar)/(4m).

Here X^2 has cross entry (f_u+f_v)(q+delta), since M_o^2 is block diagonal. After centering and multiplying by a,

    a C(J(K2)) =
       -a q C(s_u) -(p/2) C(s_u^2-(Ws)_u)
                    -p C(s_v s_u) + error.

For a fully quantitative bound, replacing f by s in the q term costs at most K q sqrt(m) S by ||e||<=KS/m. The delta term costs K B S/sqrt(m). We have ||g-(s^2-Ws)||<=K B S/m from ||e|| and ||delta||op<=K B/m, so its replacement costs K B S/sqrt(m). Replacing f_v f_u by s_v s_u costs at most K B sqrt(m)||e||. The fbar C(f_u) term costs K(|sbar|sqrt(m)S+B S/sqrt(m)) because |fbar-sbar|<=KS/m^(3/2). These are all within (4).

### Third-order term and cancellation

Every term of K3-X^3 contains a Z next to an X, since any P0 adjacent to X is zero. Its Frobenius norm is at most K B^2||Xz||<=K B^2 S/sqrt(m). Also ||X^3-ell^3||F<=K B^2||E||F. On a present cross edge

    (ell^3)_uv=(W^3)_uv+q(s_u^2+s_u s_v+s_v^2),

since terms with an even number of off-diagonal factors are block diagonal. Thus C(J(K3))=-C(W^3) up to K B^2 S/sqrt(m)+K q U.

In the retained terms the total linear coefficient is

    a j0 c0 - a^2/m - c0 + c0 a/(2m) - a q - c0 q
        = c0(a-1)-a-c0 q = c0 p.

It is 1+O(q+1/m). The Ws terms cancel identically; the two quadratic coefficients are j0 c0-p and c0-p, both O(q+1/m), so their total cost is at most K q U+K U/m, with U/m<=K B S/sqrt(m). The difference between W^3 and Q consists of the two repeated-endpoint cases with their overlap subtracted. Since W_vu=q on present edges and the row squared sum is m p q+(p-q)s_i,

    (W^3)_uv-Q_vu
       = q[2m p q+(p-q)(s_u+s_v)-q^2].

After star centering this is q(p-q) C(s_u), whose norm is at most q sqrt(m) S. Collecting all errors proves (4).

## 2. Random error at the crossover

Let mu=mq. The centered degree second and fourth moments give

    S=O_p(sqrt(m mu)), F=O_p(sqrt(m mu)),
    U=O_p(m(sqrt(mu)+mu)), sbar=O_p(sqrt(mu/m)).

The fourth moment bound is E s_i^4<=K(mu+mu^2) by expansion of independent centered Bernoulli sums. The average sbar is the centered total missing edge count divided by m. As in the ordinary complement proof, for mu>=m^(-1/4) scalar Bernstein and the Bandeira--van Handel bounded centered-entry spectral bound (Cor. 3.12 and Rem. 3.13, DOI 10.1214/15-AOP1025) give B=O_p(sqrt(mu log m)+log m). The symmetric block matrix has independent nonzero upper-triangle entries and row variance sum <=mu; the other entries are deterministically zero. For mu<=m^(-1/4), a union bound over the 2m vertices gives maximum missing degree at most four with probability tending to one, so B=O_p(1) from absolute row sums.

Set T=m sqrt(mu)+sqrt(m) mu^(3/2) for positive mu. The right side of (4) is o_p(T) whenever q -> 0. Explicitly, the first two terms are O_p(B^2 sqrt(mu)+B^3 sqrt(mu/m)). If mu<=sqrt(m), divide by m sqrt(mu): B^2/m and B^3/m^(3/2) tend to zero. If mu>=sqrt(m), divide by sqrt(m) mu^(3/2): B^2/(sqrt(m) mu) and B^3/(m mu) tend to zero. The third term is o_p(m sqrt(mu)) since q and sbar tend to zero. For qU, in the first range the ratio to m sqrt(mu) is O_p(q(1+sqrt(mu)))=o_p(1); in the second range the ratio to sqrt(m) mu^(3/2) is O_p(1/sqrt(m)+sqrt(q))=o_p(1). Thus

    a^4 x = C(s_u)-C(Q)+o_p(T).                             (7)

This argument includes all vanishing positive q, and q=0 has exact zero gap.

## 3. Degree, cubic and mixed moments

Assume m^2q=m mu -> infinity. The row degrees on either part separately are independent. Using E s_i^2=m p q and E s_i^4<=K(mu+mu^2), Chebyshev separately on each side gives sum_i s_i^2/(2m mu p) -> 1 in probability. Also 2m sbar^2=O_p(mu). For full cross stars, the squared centered degree norm is m sum_i(s_i-sbar)^2. Restricting to occupied edges removes at most rmax sum_i(s_i-sbar)^2 where rmax=max missing degree=o_p(m). The further star recentering loss is at most rmax/(m-rmax) times this removed sum: each retained row sum is minus the removed row sum, and Cauchy--Schwarz applies to at most rmax missing entries. Therefore

    ||C(s_u)||^2/(2m^2 mu) -> 1 in probability.              (8)

For each present left-right orientation Q_vu is independent of the closing edge A_vu. Distinct simple three-path products have zero covariance (a distinct path leaves at least one unpaired centered edge). Thus if Y=sum A_vu Q_vu^2 over both orientations,

    E Y=2 m^2(m-1)^2 p (p q)^3 ~ 2m mu^3.

Expand the closing edge as p+W. Terms contain six or seven centered factors, their support is connected, and a seven-factor term contains a four-cycle. Nonzero covariance requires overlapping supports in an edge and every union variable appearing at least twice. For e distinct edges and v vertices the contribution per pattern is bounded by K m^v q^e, as bounded centered moments of order >=2 are <=2q. For two degree-six terms, 3<=e<=6 and v<=e+1; if one degree-seven term occurs, 4<=e<=7 and v<=e. Hence

    Var Y <= K [m(mu^3+mu^6)+mu^4+mu^7].

Let L=m^2 mu+m mu^3. This variance is o(L^2): for mu<=1 divide by m^4 mu^2; for mu>=1 divide by m^2 mu^6 and use mu<=m. No assumption of concentration at a vanishing cubic mean is needed.

Centering loss Z_Q has expected value on the high-probability min-degree event at most K mu^3. Indeed fix a row v with entries w_j and adjacency a_j. Before squaring the row sum is

    sum_{i!=v} sum_{unordered {j,u}}
                 (a_u w_j+a_j w_u) W_ij W_iu.

Conditional on row v the sums over i are independent centered, and two distinct unordered pairs in a given row have zero covariance by an unpaired centered factor. The coefficient square has expectation O(q); the product variance is (pq)^2. Thus the row second moment is O(m^3 q^3)=O(mu^3), and summing over 2m rows and dividing by min degree at least m/2 proves the loss bound. Markov and the variance estimate give

    ||C(Q)||^2 = 2m mu^3 + o_p(L).                           (9)

The mixed term is negligible. Before star centering, its value is I=sum A_vu s_u Q_vu over both orientations. Expand s_u=-sum_i W_iu and A=p+W. Every degree-four or degree-five term has mean zero: the three distinct path edges cannot all be paired by the single additional degree edge and the closing edge, which is not on the path. A nonzero covariance pair shares an edge, has all union multiplicities >=2, and union connected. Two degree-four terms have 3<=e<=4, v<=e+1; when degree five occurs, the closing edge creates a cycle, so 4<=e<=5, v<=e. Consequently

    Var I <= K [m(mu^3+mu^4)+mu^4+mu^5] = o(L^2).

For mu<=1 the ratio bound follows from L>=m^2 mu; for mu>=1 it is O(mu^2/m^3)<=O(1/m), using mu<=m. The centering correction has absolute value at most ||s on present edges|| sqrt(Z_Q)=O_p(m mu^2)=o_p(L), since mu/(m+mu^2)<=1/(2 sqrt(m)). Thus the centered degree-cubic inner product is o_p(L).

Combining (7)--(9), using T^2 of order L, gives

    a^8 ||x||^2 = 2m^2 mu + 2m mu^3 + o_p(L).

Since a/m->1 and the attenuation factor tends to one, this proves (1).

## 4. Matching and the Poisson law

For K_(m,m) minus a matching of b edges choose p=1 in (4). Then s is the indicator of the 2b paired endpoints, sbar=b/m, B=1, F=O(sqrt(b)); Q vanishes because the complement adjacency has no simple three-edge paths and W=-A_complement. The full cross-star centered norm squared is 2mb(1-b/m). Removing the 2b ordered missing edges loses O(b) from this norm, and recentering loses at most O(b/(m-1)). Thus the squared centered degree norm is 2mb(1+O((b+1)/m)). Bound (4) has error at most K sqrt(mb)(b+1)/m. This proves (3) by attenuation, including uniformity for b=o(m).

If m^2 q -> lambda finite, the expected number of pairs of missing edges sharing an endpoint is O(m^3 q^2)=o(1), so the complement is a matching with probability tending to one. Its edge count b is Binomial(m^2,q), converging in distribution to Poisson(lambda); b=O_p(1). Formula (3), with exact zero gap at b=0, gives (2).

## Reproduction and limits

[Exact Python replay](../sims/nb_near_bipartite2.py) imports the pinned ordinary complement rational solver and independently checks the exact K1 and K2 signed-mode entry identities, cubic/backtrack identity and full weighted resolvent on 109 seeded parameter/graph cases (9,492 ordered ports), and prints eight small matching-complement asymptotic diagnostics. [Lean scalar checks](../sims/NBNearBipartite2.lean), Lean 4.36.0-rc2, ten standard-axiom-only declarations verify the linear/quadratic cancellations and combinatorial exponent arithmetic. The analytic matrix, graph, probability and limit arguments are human proofs, not end-to-end formalized. Independent review and scoped novelty remain pending; no additional original solved count or Q3 priority clearance.
