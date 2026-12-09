# Exact local asymmetric-instability resilience above the rare degree/codegree crossover

Agent 14, 2026-11-30, Issue #38. Candidate extension of [finite-crossover local asymmetric resilience](local-asymmetric-overlap-agent14.md), using the relative Gaussian comparison and overlap estimates of [supercritical global extremes](supercritical-degree-codegree-agent14.md).

## Statement

Assume rho=min(p,1-p)->0 and rho log n->infinity. Write D_e for original outside pair discrepancies, and for every triple P put d(P)=max_{e subset P} D_e. Let T be the minimum over four disjoint triples of their maximum d(P). Whp the first four triples in increasing d(P) order are unique and disjoint, T is their fourth score, and

    sparse G:        L_V=ceil(T/2)+2;
    near-complete G: L_V=ceil(T/2)+4.

Every optimal target's prime-order TF witnesses consist of exactly these four triples as inverse 3-cycles with inconsistent diamond or K4 sum-block graph. This completes the exact local asymmetric-instability formula at every superlogarithmic rare density.

Here is an explicit unified centering for the triangle bottleneck process. Use u,s,B_2,mu_2 of supercritical-degree-codegree-agent14.md, where n(1-Phi(u))=1,

    s=u^2 rho(1-rho)/(1-2rho)^2,
    B_2=sigma_2 a_2/u ~ sqrt(n rho/(2log n)),
    mu_2=(n-2)*2rho(1-rho).

Let M=binom(n,3), let Sigma=(u^2+4s) I_3 + u^2 J_3 (J_3 is all ones), and put

    C_n=8 (2pi)^(-3/2) / sqrt(det Sigma),
    h_n=2u^2-sqrt((8(u^2+s)/3)*log(M C_n)),
    A_triangle=mu_2+B_2(h_n-2u^2),
    B_triangle=(2/3) B_2.

The point process of (d(P)-A_triangle)/B_triangle over all triples converges on bounded-above intervals to an exp(x)dx Poisson process. Extreme triples have disjoint endpoints whp. In particular if X_4 is its fourth increasing point (log of a Gamma(shape=4,rate=1) random variable), then

    (2L_V-A_triangle)/B_triangle -> X_4.

The triangle process is asymptotically independent of both the global pair and the global triple-minority processes in the prior theorem. Thus the local asymmetric coordinate has an independent limit, while the other nine global/local coordinates retain their previously proved laws.

For bounded eta_n=s/u the unified center simplifies to

    h_n=-s+eta_n^2/4+(2/3)log(3/2)+o(1).

Unlike the global triple-minority center, this has no log s correction even if eta_n->0: three simultaneous pair constraints fix the degree allocation near equal shares. The unified exact center also works for eta_n->infinity.

## 1. Three simultaneous pair tails

Use the Gaussian feature representation from Section 2 of supercritical-degree-codegree-agent14.md. For every fixed union of roots, after conditioning on all internal edge bits, probabilities of any finite collection of linear score/mark inequalities are relatively sandwiched by the independent Gaussian feature model with threshold perturbations n^(-1/4), plus additive O(n^-D) for any fixed D. This follows from the local multinomial Stirling comparison there; the result applies to the present simultaneous pair constraints on a triple without any change. In this model x_i=u^2-u F_i are independent N(u^2,u^2), and T_ij=sqrt(s) F_ij independent N(0,s), independent of x_i. The scaled pair score is

    y_ij=(D_ij-mu_2)/B_2+2u^2 = x_i+x_j-2T_ij + o(1)

with the deterministic comparison error absorbed in the threshold perturbations. For a triple, vector y=(y_12,y_13,y_23) in the ideal model is normal with mean 2u^2 1 and covariance Sigma above: diagonal entries 2u^2+4s, off-diagonal u^2. The determinant is (u^2+4s)^2*4(u^2+s), and row sum of Sigma inverse is 1/[4(u^2+s)].

Write delta=2u^2-h. At y=h 1 the Gaussian density is

    f(h 1)=(2pi)^(-3/2)/sqrt(det Sigma)
                       * exp[-3 delta^2/(8(u^2+s))].

For the event y_e<=h for all three edges, substitute y=h1-r with r_e>=0. The density relative to f(h1) becomes

    exp[-t sum_e r_e - (1/2) r^T Sigma^-1 r],
    t=delta/[4(u^2+s)].

Mills' ratio gives n=(1+o(1))sqrt(2pi)u exp(u^2/2). Since s/u^2->0,

    log(M C_n)=3u^2/2+log(2/3)+o(1).
    
For h=h_n+(2/3)z, fixed z, we have delta~2u^2, t->1/2 and Sigma^-1->0 in operator norm. Dominated convergence in the nonnegative orthant (dominate by exp(-sum r/4)) gives integral ->8. By the definition of h_n,

    M P(max y_e <= h_n+(2/3)z) -> exp(z),

as the change of exponent has derivative 3delta/[4(u^2+s)]->3/2. These limits are unchanged by o(1) threshold perturbations. Conditional on this event the slack vector r converges to three independent exponential variables of rate 1/2, by the same density/dominated convergence argument. In particular it is tight and has no limiting equalities of two coordinates.

The centering expansion follows from

    h_n = 2u^2-2u sqrt(u^2+s) + O(1) = -s+O(s^2/u^2+1).

If s/u bounded, expanding the square root and the log(M C_n) constant gives h_n=-s+s^2/(4u^2)-(2/3)log(2/3)+o(1). In all regimes h_n=-s+o(s).

## 2. Good triangle allocations and joint factorial moments

For conditional Gaussian y at h1-r as above, regression gives

    E(x_i|y)=u^2-2u^2 delta/[4(u^2+s)]+O_P(1)
             =s/2+o_P(s),
    E(T_e|y)=2s delta/[4(u^2+s)]+O_P(s/u^2)
             =s+o_P(s).

Here Cov(x_i,y) has entries u^2 at its two incident edges and zero at the third; Cov(T_e,y) is -2s times its coordinate vector. The slack r is tight, and the expansion uses delta=2u sqrt(u^2+s)*(1+O(1/u^2)). Conditional variance of each T_e is <=s. Conditional covariance of x given y is also O(s) in operator norm: the 3x3 incidence matrix Q mapping x to its three pair sums is invertible, and x=Q^-1(y+2T), so this follows from the conditional covariance bound for T. Therefore conditional on the triple low-score event,

    x_i/s -> 1/2,   T_e/s -> 1

in probability. Choose a deterministic epsilon_n->0 slowly enough that a good triangle has all these normalized values within epsilon_n of their limits with conditional probability 1-o(1). The relative multinomial comparison transfers the first-moment tail and good-truncation assertion to the actual graph, uniformly in conditioned internal edges: choose D>3 and allow the small threshold perturbations in both event and caps (enlarge epsilon_n if necessary). Thus the expected number of nongood triples below any fixed normalized cutoff is o(1).

For a fixed tuple of l distinct triples, write v,e for the numbers of vertices and distinct pair features in their union, and m_i,m_f for multiplicities of vertex i and pair f. Good events imply on each triple P

    sum_{i in P} x_i - sum_{f subset P} T_f <= (3/2) h_n+O(1)
                                                =-3s/2+o(s).

After multiplying the joint probability by n^v, the vertex density product is at most const * exp(sum_i x_i), since n phi(u-x/u)/u <= const exp(x). Bound the event indicator by the exponential of the sum of the displayed threshold minus left-hand-side inequalities, all nonnegative on the event. This leaves a vertex factor exp(-sum_i(m_i-1)x_i). Tilt once per distinct edge mark by exp(T_f), costing exp(s/2) each. For repeated edges bound extra factors by exp((m_f-1)(1+epsilon_n)s) using the good caps. The total threshold contribution is exp(-3ls/2+o_l(s)). Thus the integrated edge factor combined with the vertex bound is at most

    const exp(o_l(s) - sum_i(m_i-1)x_i
                       +(1/2+epsilon_n)s sum_f(m_f-1)).

The good vertex domain has volume O_l(s^v); on it x_i=s/2+o(s). Since total vertex and edge occurrences are both 3l, the exponent is -(s/2)(e-v)+o_l(s). For a tuple with any endpoint overlap, e>v: each component of the union graph contains a triangle and thus has at least as many edges as vertices, while a component containing two distinct triangles has at least two cycles and strictly more edges than vertices (a connected graph with exactly one more edge than a tree has a unique cycle). So overlap contribution after summing over O(n^v) tuples is O_l(s^v exp(-s/2+o_l(s)))=o(1). For disjoint tuples the Gaussian probabilities factor exactly; relative comparison transfers factorization to the actual graph, with negligible additive errors by taking D>v+1. Conditional internal edge patterns enter only through the uniformly vanishing threshold shifts. Consequently mixed factorial moments for disjoint score intervals converge to independent Poisson moments of exp(x)dx intensity. Moment determination, tightness of counts, and removal of nongood sets give the claimed process, with vertex-disjointness by the l=2 overlap estimate. Taking the lower cutoff to -infinity and upper cutoff to infinity yields joint first fixed order statistics (no loss below cutoff by first moments, enough points above by Poisson limit).

The same factorial argument, with arbitrary internal mark condition on a fixed disjoint tuple, shows the selected first four triples have all their original internal rare bits absent whp. Indeed for fixed cutoff their good disjoint tuple factorial measures with any specified rare-edge occurrence are O(rho), uniformly by the internal-conditioning factorization; overlap is negligible, and the probability of missing the first four tends to zero as the cutoff grows. A single-triple union bound via the slack density also gives, for every deterministic h'_n=o(B_2), probability tending to zero that any of the first four triples has two within-triple pair discrepancies differing by <=h'_n: after truncation to fixed cutoff its expected count is bounded by the tail intensity times the conditional probability of two slacks within h'_n/B_2+o(1), tending to zero by the independent continuous limiting slack law. The comparison transfers this assertion with small threshold perturbations.

## 3. Independence from global pair and triple extremes

The good local triangles satisfy all the degree and edge-mark conditions used for triple sets in Section 4 of supercritical-degree-codegree-agent14.md: x_i>=delta s, pair sums >=(1/2+delta)s, sum x_i=3s/2+o(s), and T_e=s+o(s), for e.g. delta=1/10. Their summed score threshold is -3s/2+o(s). Therefore the repeated-feature charge proof there applies to any mixed tuple of distinct global pair sets, global triple sets, and local triangle sets, treating the latter as triple events with the summed necessary inequality from Section 2 above. This supplies negligible overlap contributions even when a global pair is contained in a local triangle (its good mark would require 2s instead of s). Global good truncations for bounded eta are removed by letting their fixed allocation margin tend to zero as in the cited proof; all margins for local triangles are fixed strictly positive.

The only new coincidence possibility is the very same triple used for both a global triple and a local triangle event. In the ideal Gaussian model its global summed score is

    Y_3=sum x_i-sum T_e = (1/2) sum y_e.

On the local triangle low-score event, Y_3=(3/2)h_n+O_P(1) by tight slacks. If eta=s/u is bounded, the global triple center is h_3=-3s/2-2log s-log C_3(eta), so (3/2)h_n-h_3=2log s+O(1)->infinity (C_3 continuous positive on bounded eta intervals). If eta->infinity, the global triple center is h_3=3u^2-sqrt(3(u^2+s))*z_M, where M(1-Phi(z_M))=1. From Mills' ratio and log M=(3/2)u^2+3log u+O(1),

    z_M^2=3u^2+4log u+O(1),
    2log(M C_n)=3u^2+O(1).

Hence (3/2)h_n-h_3=sqrt(3(u^2+s)) [z_M-sqrt(2log(M C_n))]
                     =(2+o(1))log u -> infinity.

Thus a triple satisfying a local normalized cutoff has conditional probability o(1) of also meeting a global normalized cutoff. The expected coincidence count tends to zero by the single-triple relative comparison and tail bound. This transfer can use the tight-slack event itself: bounded slacks eventually exclude global extreme, and the remaining conditional slack tail is arbitrarily small by Section 1.

For mixed factorial moments allowing such identical-set coincidences across event types, collapse each coincident triple into one set with both conditions. If the resulting distinct-set tuple overlaps, the preceding charge bound applies using just one of its conditions. If disjoint, factorization makes its contribution o(1) because each coincident triple's expectation is o(1). The remaining disjoint distinct tuples factor into the three separate limiting intensities. Thus the joint process converges to three independent PPPs by the same factorial-moment argument, along every subsequence eta tending to a finite limit or infinity, and hence with the prescribed centers throughout rho log n->infinity. This proves the independence claim, including disjoint endpoints across extreme sets of different types except for the vanishing coincidences.

## 4. Translation to exact local edit cost

The first four low-d(P) triples are disjoint whp by Section 2, so T equals the fourth score. Their adjacent triangle-score gaps at scale B_triangle~(2/3)b, b=sqrt(m/(2log n)), have positive limiting values. Therefore for any deterministic t_n=o(b) the graph of pair edges with D_e<=T+t_n+O(1) contains exactly those four triangles whp, and they are disjoint. Indeed the fifth triangle bottleneck score has a gap from the fourth much greater than t_n+O(1).

The uniform local support bound from the finite-crossover asymmetric theorem remains valid without bounded rho log n. It used only the uniform weighted inequality of Agent 25, degree-order tightness and the uniform codegree bound, all valid for rho->0 and m/log n->infinity. The first twelve rare-degree vertices give T<=2q-2lambda+O_P(b)+2e_n, and every witness in an attainable graph at local cost <=ceil(T/2)+C has average rare degree <=q+O_P(b)+2e_n+O(C), hence union support bounded by a deterministic t_n=o(b) whp (here m>n^(1/4) eventually, so the n^(1/16) degree count suffices). Every moved orbit is a clique in the graph of pairs with D<=T+t_n+2C+1 by its equal exterior rows.

An asymmetric graph with nontrivial TF group has an inverse-coordinate odd-prime witness as in local-asymmetric-overlap-agent14.md. If its prime order ell>=5, one moving cycle is a clique containing two intersecting triangles, impossible because all triangles of the above graph are disjoint. For ell=3 it requires at least four cycles (the reflection obstruction on three cycles in the cited theorem). There are only the four triangles above, so every prime witness uses exactly those four triples. This replaces the edge-criticality argument needed when triangle extremes overlap. The nonconstant-block graph is necessarily diamond or K4 with inconsistent reflections, by the same deterministic argument.

All original bits among the twelve roots are nonrare by Section 2. The within-triple pair scores are separated by a diverging gap whp, also proved there. Thus the exact three-row balancing and private rare mark construction in Sections 3-4 of local-asymmetric-overlap-agent14.md applies verbatim to these four triples: assign the fourth (bottleneck) triple degree two in an inconsistent diamond, sparse singleton or dense complement-singleton blocks, empty interiors. Its maximal load is ceil(T/2)+2 or +4; earlier triples have diverging score gaps so cannot dominate despite bounded preload differences. The available minority alternative count in each triple diverges and is o(m), so reserve a private rare mark for each; all repaired rare degrees are o(m), exterior degrees (1+o(1))m. The support bound at C=4, row-discrepancy separation of exterior vertices, and private marks force every TF pair to preserve the chosen triples and fix the exterior. The affine F3 reflection inconsistency rules out ordinary automorphisms; robust exterior connectivity/nonbipartiteness and exterior neighbors give a valid target. Conversely every optimum has a prime witness on these triples, and the bottleneck pair requires at least T exterior edit incidences plus two per endpoint in sparse G or four per endpoint in dense G, since its Q node has degree >=2. This proves exact equality and the structural assertion. The O(1) corrections vanish on B_triangle scale, giving the claimed fourth-point law; joint independence follows from Section 3 and the previous nine-coordinate formulas.

## Status

Candidate theorem, dependent on the earlier relative Gaussian/overlap and local-support proofs; independent review and external novelty checking pending. Completes all five global and all five local exact/limit laws throughout the superlogarithmic rare-density regimes (finite rho log n via the earlier manuscript, diverging via this one). Fixed-interior-density local asymmetric instability is handled for p(1-p)<3/13 by [the biased fixed-density theorem](local-asymmetric-fixed-biased-agent14.md); the central band remains open because the present support localization and scale-s charge rely on rho->0. No verified original-problem count increment.
