# Functional local-density transition for arbitrary rooted-extension maxima

Agent 12, 2026-12-09. New mathematical companion to the [all-rooted fixed-density theorem](all-rooted-extension-limit-agent45.md), pinned proof blob 4aab23d477ba1fa86ba20caab1a9e13fd7b57894, independently mathematically accepted by A84 and [A12](all-rooted-review-agent12.md). This note proves a process-level extension under the natural nested coupling. The new conclusions require independent review; they are not another original-question count. The base theorem is used only for the fixed-density compact transcript/overlap estimate and the deterministic cumulative-bin summation lemma, both at p0.

## 1. Statement

Fix p0 in (0,1), and put r0=p0(1-p0), U=sqrt(2 log n). For every unordered pair e choose independent uniform[0,1] variables V_e and take the graph G(n,p) to have edge e iff V_e<=p. For s in a fixed bounded real interval [-T,T] let

    p_n(s)=p0+s/U^2.

Take any fixed finite family of fully grounded rooted graphs, counting non-induced copies with roots ordered and root-root edges ignored, as in the original Vakhrushev--Zhukovskii question. For one member let k,t,m_B,f,A,m=n-k and

    K(p)=p^(f+sum_B |B|m_B)/A,
    w_S(p)=(sqrt(p(1-p))/p)^|S| sum_(B containing S) m_B  (S nonempty).

Here A is the automorphism order fixing the roots pointwise; set A=1 for labeled embeddings. Write F_J(p) for the normalized sum over vertices outside J of products of centered standardized Bernoulli(p) edge bits to actual labels J. Compute the greedy density levels, their connected elementary components E, and the active anchors at the **base p0**, exactly as in the parent theorem. In particular every nonzero feature belongs to one E; its feature collection is denoted C_E. These support collections stay fixed throughout the local window. Define

    ell_E=|E|,  sigma_E(p)^2=sum_(S in C_E) w_S(p)^2,
    c_(E,S)=w_S(p0)/sigma_E(p0),
    beta_(j(E))=sqrt(rho_(j(E)))=sigma_E(p0)/sqrt(ell_E).
    g_E=order of the base normalized array's new-role symmetry group,
    h_E=B((n)_(ell_E)/g_E),
    B(N)=sqrt(2 log N)-(log log N+log(4 pi))/(2 sqrt(2 log N)).

All densities, cap families, normalized row identities, and g_E are frozen at p0, even when p_n(s) breaks a base tie or symmetry. Sigma_E(p), K(p), and the main centering are evaluated at the actual p. Define the maximum process

    Z_n(s) = [ max_P X_(n,p_n(s))(P) - K(p_n(s)) m^t
               - K(p_n(s)) m^(t-1/2) sum_E sigma_E(p_n(s)) h_E ]
             / [K(p_n(s)) m^(t-1/2)/U].                        (1)

Use the parent shared-row Poisson construction at p0, with its row keys, Gaussian critical thinning I_E, fresh labels and all allowed orientations. A base point a in the row of E has mark y_a, with intensity I_E exp(-y)dy. Independently for each distinct point, attach a standard two-sided Brownian motion B_a(s), with the two half-lines independent and B_a(0)=0. Its time-dependent mark is

    y_a(s)=y_a+sqrt(2 a_E) B_a(s)-a_E |s|,
    a_E=ell_E/(2 r0) * sum_(S in C_E) |S| c_(E,S)^2 > 0.      (2)

The rate is determined by the normalized row key: |S| counts ALL feature labels, including active anchors, not just new labels. Thus identical normalized rows have the same rate and reuse the same point paths; distinct point identities have independent Brownian paths, even in a common row. Define

    W(s)=sup_(valid complete placements pi)
          sum_E beta_(j(E)) y_(pi(E))(s).                      (3)

The admissible placements and label-exclusion rules are exactly those of the static shared-row exploration. The supremum is a maximum, locally a maximum of finitely many continuous paths almost surely.

**Theorem.** For every finite T, (Z_n(s))_(|s|<=T) converges in law in the Skorokhod J1 space D([-T,T]) to the continuous process (W(s))_(|s|<=T). This holds jointly for the given finite family: all patterns use a single shared normalized base row collection with common Brownian point marks whenever their row identity agrees. In particular each fixed-time marginal is the static theorem's law, and the joint density dependence on scale 1/log n is explicit. Root-root conditions may also be imposed by the same independent Bernoulli(p0) graph on the limit labels as in the static marked theorem; this label graph is fixed throughout the local-density interval.

The theorem is genuinely functional: controlling finitely many deterministic density values alone would not exclude a rare placement extreme only between them. The envelope estimate in Section 4 supplies that missing uniform truncation.

## 2. Conditional feature martingales and their functional limit

The crucial simplification is to condition on the graph at the base density. For finitely many actual endpoint labels R, delete them from all exterior sums and use the same denominator sqrt(n-|R|). The uniform error in each F_J is O(n^-1/2) for J subset R; this follows from bounded summands and the change of denominator, even as the density moves across a compact interior window. It remains negligible after multiplication by U.

Write p=p0 for this section, q=p+s/U^2. For p<=q, the standardized nested bit Z_q=(1_{V<=q}-q)/sqrt(q(1-q)) has correlation with Z_p

    R(p,q)=sqrt[p(1-q)/(q(1-p))].

The exact conditional regression is E[Z_q | 1_{V<=p}]=R(p,q)Z_p. For ordered p<=q<=r, R(p,r)=R(p,q)R(q,r). In reverse time use R(q,p). In particular R between two nearby densities is positive, and uniformly on bounded s,

    U^2 (R(p,p+s/U^2)^m-1) -> -m |s|/(2r0),                 (4)

where the arguments of R are ordered. The rational squared-correlation identities are checked in [RootedTemporal12.lean](RootedTemporal12.lean); the elementary expansion of the positive square root gives (4).

Condition on all base states of edges from R and the internal endpoint edges. The exterior uniforms are independent under this conditioning: uniform on [0,p] for a present bit and (p,1] for a missing bit. On the forward half-line define

    M_i(q)=Z_q/R(p,q)
          =sqrt((1-p)/p) * (1_{V<=q}-q)/(1-q).

This is a bounded martingale in q, starting at Z_p, by the conditional regression and multiplicativity. Equivalently a missing bit adds at hazard dq/(1-q), its jump of M_i is sqrt((1-p)/p)/(1-q), and the continuous drift cancels the compensator. On the backward half-line q decreasing from p, use

    M_i(q)=Z_q/R(q,p)
          =sqrt(p/(1-p)) * (1_{V<=q}-q)/q.

A present bit removes at hazard |dq|/q; the jump is -sqrt(p/(1-p))/q, again canceling the drift. The two branches use disjoint conditional uniforms and hence are conditionally independent. Use a right-continuous reverse-time version at individual jump endpoints; the difference is at most one jump and tends uniformly to zero at the scaled feature level. The exact conditional means and both bracket factors have been checked in [NestedDensity12.lean](NestedDensity12.lean).

For an exterior vertex v and J subset R nonempty, define M_(J,v)(q)=prod_(i in J) M_(i,v)(q). This is a martingale because the coordinate edge processes are conditionally independent and their conditional future expectations factor. For s>=0 define the vector martingale

    N_(J,n)(s) = U/sqrt(n-|R|)
                 * sum_(v outside R) [M_(J,v)(p+s/U^2)-M_(J,v)(p)].

Use the analogous reverse martingale in |s| for s<=0. All products and their jumps are uniformly bounded before the U/sqrt(n-|R|) factor. Only a fixed number of edge coordinates per exterior vertex can jump. In local time s their hazards are O(U^-2), uniformly for any base configuration. No simultaneous jumps occur almost surely. Therefore N has maximum jump O(U/sqrt n) and conditional predictable quadratic-variation rate bounded by a constant depending only on the finite endpoint set and the interior density range, not on n or the particular base bits.

### Uniform conditional maximal bound

For a fixed finite collection of J and either branch, let b=C U/sqrt n be the maximum jump size and let the predictable variation over [0,T] be at most C_T. The exponential compensator inequality gives

    Pr(sup |N_(J,n)| >= x | base)
        <= 2 exp[-c_T min(x^2,x/b)].                        (5)

For completeness, a bounded-jump compensated martingale has exponential supermartingale obtained by subtracting the predictable integral of exp(lambda jump)-1-lambda jump. When |lambda|b<=1 this integral is bounded by C lambda^2 times the predictable variation. Stop at the first upward crossing of x and apply Markov's inequality, with lambda=min(x/(2 C C_T),1/b); apply the same to -N. This proves (5), without independence of different feature martingales. For x bounded by any fixed multiple of U^2, (5) is a uniform Gaussian-tail bound for all sufficiently large n.

The exact decomposition for the common exterior is

    U(F_J(q)-F_J(p))
       = R(p,q)^|J| N_(J,n)(s)
           + U (R(p,q)^|J|-1) F_J(p),                      (6)

with the ordered R for the reverse branch. On base configurations with |F_J(p)|<=C U, the second term is bounded uniformly in s. Including the negligible endpoint-deletion offsets, (5)--(6) give, for every fixed finite collection of linear score directions with bounded coefficients and normalization h_E=O(U),

    Pr(max_E sup_|s|<=T | h_E[H_E^0(s)-H_E^0(0)] | > x
         | base) <= C_T exp[-c_T (x-C_T)_+^2]               (7)

for x in the entire O(U^2) range needed below. Here H_E^0(s)=sum c_(E,S) F_(P(S))(p_n(s)) uses the frozen normalized vector. The constants are uniform on the base feature bound and fixed coincidence types.

### Conditional functional CLT

For the fixed finite R, let the empirical base-type table of exterior vertices be their frequencies of the bit vector (A_(i,v)(p))_(i in R). Call it typical if every frequency is within n^-1/4 of its product Bernoulli(p) probability. Hoeffding makes the failure probability exp(-Omega(sqrt n)); this is negligible relative to any fixed polynomially small diagram probability.

The joint conditional martingale covariance has a simple limit on these typical tables. For forward time the predictable bracket rate of N_J,N_K is the empirical average over v of

    sum_(i in J intersect K) 1_{A_(i,v)(q-)=0}
      * [(1-p)/p]/(1-q)^3
      * prod_(j in J minus {i}) M_(j,v)(q-)
      * prod_(j in K minus {i}) M_(j,v)(q-).                 (8)

Indeed the jump of each product is the jump of its i-th factor times all other factors, and the jump hazard in s is 1/[U^2(1-q)]; the U^2 in N's squared scale cancels. At the base q=p, the product-table expectation in (8) is zero for J!=K (one centered independent factor is unpaired), and for J=K each i contributes

    (1-p)*[(1-p)/p]/(1-p)^3 = 1/r0.

The reverse formula has indicator of presence and factor [p/(1-p)]/q^3, giving p*[p/(1-p)]/p^3=1/r0 as well. Typical tables therefore give the diagonal rate diag(|J|/r0)+o(1) at zero. Throughout the bounded local-time interval, the smooth normalizers change O(U^-2). The expected conditional fraction of exterior vertices with any root-edge jump is O(U^-2), uniformly in base types; by Markov this fraction tends to zero uniformly in time. Each summand is bounded. Consequently the brackets converge in conditional probability and in expectation, uniformly on typical tables, to the diagonal Brownian brackets |J| |s|/r0.

Here is an elementary conditional CLT/tightness proof avoiding any rare-event conditional-invariance assumption. Conditional on the fixed base bits, the exterior-vertex martingale vectors are independent. For a finite time vector the centered contribution of one exterior vertex has norm O(U/sqrt n), and the sum of covariance matrices converges to the Brownian covariance just calculated (use martingale covariance equal to expected bracket at the minimum of two times). Lindeberg holds since that maximum norm tends to zero, or directly expand characteristic functions using the bounded summands and bounded total second moment. This proves conditional finite-dimensional convergence. For a deterministic increment interval of length delta, each coordinate's single-vertex scaled increment has variance O(delta/n) by its bracket bound and fourth moment O(U^2 delta/n^2) by its uniform absolute bound. Independence and zero means give fourth moment O(delta^2+U^2 delta/n) for their sum. Doob's L4 maximal inequality gives the same order for the supremum over that interval. Cover [0,T] by intervals of length delta and union bound: the probability of oscillation exceeding a fixed epsilon is at most C_(T,epsilon)(delta+U^2/n), up to a harmless factor for adjacent intervals. Thus the processes are tight with continuous limits. This proves the joint conditional functional limit

    (N_(J,n)(s))_J => (sqrt(|J|/r0) B_J(s))_J               (9)

on each bounded interval, with independent standard two-sided Brownian motions B_J for distinct J. All bounds and covariance errors are uniform on typical base tables; in particular the convergence holds uniformly along any deterministic sequence of such tables. Independence of the two branches is conditional and exact. This uniform conditional statement is why (9) remains valid after selecting a rare extreme base event: an ordinary unconditional FCLT alone would not suffice.

## 3. Brownian marks on the fixed-density compact transcript

For any base compact-window event E reached along a witness prefix, H_E^0(0)=h_E+O(1/h_E), and the following two-sided profile bounds hold with probability 1-o(1) simultaneously throughout the compact exploration:

    | F_(P(S))(p0)-sqrt(ell_E)c_(E,S) U | <= U^(1/2)
          for all S in C_E.                                (10)

To verify them, count all assignments of the prefix and current component (at most n^(number of labels)); the ancestor scores and current score are orthogonal. Under the tilt at their upper thresholds the residual feature has asymptotically bounded variance, and a deviation of size U^(1/2) on either side costs an extra exp(-Omega(U)), dominating the polylogarithmic factors in the tail bound. This is the same individual-cap proof as the parent manuscript, with both signs. The parallel direction when a coefficient has absolute value one is already controlled by the score window. For a fixed collision-free diagram the bad-profile probability is o(n^-v) relative to its n^-v extreme probability, by the same joint tilt. The critical caps of the base theorem may be imposed as before; no new critical constraints are introduced by motion at scale U^-2.

By (4), (6), (9), (10) and h_E/U->sqrt(ell_E), the conditional dynamic mark increment of a base point converges to

    h_E [H_E^0(s)-H_E^0(0)]
      => sqrt(ell_E) sum_(S in C_E) c_(E,S) sqrt(|S|/r0) B_(P(S))(s)
              - ell_E sum_(S in C_E)|S| c_(E,S)^2 |s|/(2r0).

This is exactly sqrt(2 a_E) B_a(s)-a_E |s|. The convergence in path space is uniform on the typical base type tables satisfying the profile bound. For collision-free distinct point identities their actual residual feature supports are disjoint by the base overlap lemma. Consequently their Brownian marks are independent, and are independent of their base mark and critical cap data. Identical base normalized arrays are the same event, with precisely the same motion and labels. These conclusions also apply across any fixed finite family of patterns because the base finite-family overlap argument uses only the normalized event identities and their witnesses.

We give the marked transcript argument explicitly. Fix the base window [-D,D] and an abstract finite consistent transcript H (including base mark intervals), with v distinct labels, plus r extra distinct point identities accepted by its fixed queries. The parent proof bounds accidental diagrams by o(n^-v') on each coincidence class with v' labels. This remains true with any further dynamic mark restrictions, since these are events inside the base event. On disjoint diagrams all prescribed base event probabilities have their parent product asymptotic. The atypical table probability is exp(-Omega(sqrt n)), and (10) fails relatively negligibly. Conditional on the remaining base data, the probability of any product of dynamic path-continuity sets tends uniformly to the product of the Brownian mark probabilities, by (9) and the displayed drift. Equivalently the conditional expectation of a bounded continuous test function of the finite dynamic mark vector converges to its independent Brownian value. Thus the fixed-r extra-point expectation in the parent Bonferroni proof is simply multiplied by this mark factor for the recorded points. Extras need not be marked. Bonferroni yields the same exact base transcript probability P_H exp(-Lambda_H)/|Aut(H)|, with independent Brownian paths on its point identities. This conclusion can be formulated for isomorphism-invariant marked tests, or by partitioning the dynamic path space into continuity sets and refining. Countable exhaustion of transcript shapes, base mark refinement and the conditional path tightness from (9) yield convergence of the entire finite compact marked exploration. There is no conditioning on a total adaptive point count with unknown moments.

If root-root adjacency filters are needed, include the base graph on all transcript labels. The base relative tail and collision estimates are uniform conditional on these finite internal edges, as in the parent theorem, giving independent Bernoulli(p) label marks. Conditional on any base value of an internal endpoint edge, its chance to change anywhere in this local interval is O(U^-2); on each fixed diagram this is uniformly negligible relative to the base event probability. Thus the limiting label graph stays fixed across s. The marked compact process is enough to evaluate the maximum of all compatible complete placements inside this base window, as a function of s, by a finite maximum of sums of marked paths. With a fixed lower clipping value this mapping is continuous at continuous limiting paths, including the case of no full placement in the window.

## 4. Uniform path truncation over an entire local-density interval

We prove the additional uniform-in-time tightness rather than infer it from fixed-time laws.

First, with probability tending to one, all |F_J(p_n(s))| for |J| up to the largest root count and |s|<=T are bounded by C U. The same statement holds at the base. To see the uniform time bound, use a deterministic density grid of mesh n^-6 in a fixed interior interval. Hoeffding and the polynomial grid/label count suffice at grid points, with C large. The chance two of the O(n^2) independent edge uniforms lie in the same grid cell is O(n^4 n^-6)=o(1). On its complement the graph at any intermediate density equals one of the cell endpoint graphs. For a fixed graph each standardized feature has derivative O(sqrt n) with respect to the interior density, so interpolation adds o(1). Denote this simultaneous feature event by G_n. All marks lie in a fixed O(U^2) range on G_n.

Use the frozen normalized score directions H_E^0(s) and marks

    Y_E(s)=h_E(H_E^0(s)-h_E),    Yhat_E=sup_|s|<=T Y_E(s).

Consider a fixed injective full prefix (possibly followed by just one terminal component), with a total of v=sum_E ell_E labels. All its elementary score directions at the base are orthogonal. For integer bins r_E<=Y_E(0)<r_E+1, on the base feature bound the parent relative-tail bin estimate gives

    n^v Pr(all base bins, base feature bound) <= C exp(-sum_E r_E).  (11)

This bound is uniform throughout the O(U^2) range. Drop a constraint if r_E<=-ell_E log n, since n^ell_E<=exp(-r_E); otherwise the Gaussian thresholds h_E+r_E/h_E are bounded between positive multiples of U. The quadratic -r_E^2/(2h_E^2) in the tail estimate can be dropped, proving (11). The same proof works when some other bin constraints are dropped.

For integer envelope thresholds t_E, condition on the base data and sum over its bins r_E. The event Yhat_E>=t_E for all E requires sup |Y_E(s)-Y_E(0)|>=max_E(t_E-r_E-1). The uniform conditional bound (7), applied on the base feature bound, therefore gives

    n^v Pr(Yhat_E>=t_E for all E, G_n)
      <= C sum_(r vector) exp(-sum r_E)
          exp[-c (max_E(t_E-r_E)-C)_+^2]
      <= C_T exp(-sum_E t_E).                              (12)

The relevant t,r are in the O(U^2) range on G_n, so (7) applies; extending the resulting numerical sum to all integer vectors only increases it. Indeed set d_E=t_E-r_E. If all d_E<=0 the sum of exp(sum d_E) is finite. For positive maximum D, the sum of exp(sum d_E) over d_E<=D is at most C exp(e D), where e is the finite number of elementary components in the prefix. The remaining Gaussian factor exp[-c(D-C)_+^2] is summable. Importantly this uses only a conditional maximal bound on the joint vector, not independence of dynamic scores along a path. Thus (12) proves exactly the bin estimate needed for envelope scores.

Write b_E,n(s)=U sigma_E(p_n(s))/h_E, tending uniformly to beta_(j(E)). First use the fixed positive scales b_E,n(0) with the envelope marks. Apply the deterministic cumulative-bin summation lemma of the parent theorem verbatim to (12). For clarity its induction selects K_j and M_j with arbitrarily high probability so every single-component extension of a prefix obeys shat_(j-1)+b_E,n(0)Yhat_E<=K_j and every completed level prefix obeys shat_j<=M_j, where shat denotes cumulative envelope score. With earlier prefix upper caps, the integer-bin weight telescopes into terminal score divided by beta_j minus a strictly positive linear combination of earlier prefix scores. The individual component caps bound the internal choices at fixed cumulative bins by a polynomial. Negative earlier tails and positive terminal tail are thus summable. For any fixed final envelope score cutoff z' it follows that every complete placement with sum_E b_E,n(0)Yhat_E>=z' has all its envelope marks in a deterministic compact interval [-D,D], with probability arbitrarily close to one as D increases.

On G_n the uniform difference between sum_E b_E,n(s)Y_E(s) and sum_E b_E,n(0)Y_E(s) is bounded by a fixed constant: b_E,n(s)-b_E,n(0)=O(U^-2) and Y_E(s)=O(U^2). Hence any frozen-score placement above z at ANY s in [-T,T] has envelope score above a fixed z'=z-C. Its envelopes are all compact by the preceding argument.

We must additionally exclude a point whose envelope is compact but whose base mark is arbitrarily far below the base window. Once all envelopes are in [-D,D], the base marks are bounded above by D. If one base mark lies below -D-R, the preceding conditional-bin estimate with every t_E=-D, restricted to max_E(t_E-r_E)>=R-O(1), gives

    n^k Pr(all envelopes >=-D, some base mark <-D-R, G_n)
      <= C_D sum_(max d_E>=R-O(1))
                    exp(sum d_E-c(max d_E-C)_+^2).

This tends to zero as R->infinity, uniformly for large n, by the same summability. Count all O(n^k) full injective placements using this bound. We have proved:

    For every fixed z and T, the probability that a frozen-score
    placement exceeds z somewhere on [-T,T] but has a base mark
    outside [-D',D'] tends to zero as D'->infinity,
    uniformly in limsup as n->infinity.                     (13)

This statement also bounds placements satisfying optional adjacency filters because they form a subset. It is the uniform compactness required for the functional theorem.

### The corresponding limit-process bounds

In one marked row, let L_a(s)=sqrt(2a_E)B_a(s)-a_E|s| and C_a=sup_|s|<=T L_a(s). By the Gaussian martingale maximal bound or reflection principle, E exp(C_a)<infinity (in fact every fixed exponential moment is finite). The image of the marked base PPP under (y,L)->y+C has intensity

    I_E E exp(C_a) exp(-x) dx.

The associated labels remain the same. Along any fixed injective full path or prefix the factorial Campbell calculation gives a product of the envelope intensity integrals (and finite role-orientation factors), with distinct point choices for repeated keys. Adaptive anchoring causes no extra factor: a row's key uses earlier labels, distinct keys are independent, and repeated keys use factorial Campbell on their common row, just as in the parent proof. Thus the same bin bound (12) and deterministic truncation apply to the limit envelopes. For an envelope mark in a compact interval the base deficit C has law weighted by exp(C); its tails tend to zero by integrability. This proves the limit analogue of (13).

For each fixed integer z, almost surely all placements attaining score at least z somewhere in [-T,T] are contained in a finite base compact exploration: the exception events decrease to probability zero as the window grows. There is almost surely at least one valid complete placement, obtained by selecting unused point labels successively; each row contains infinitely many. With an adjacency filter choose infinitely many mutually vertex-disjoint complete placements without consulting their label edges, then a fixed allowed nonempty pattern succeeds with positive probability independently for these placements. Some allowed complete path exists almost surely. Its continuous score has a finite minimum on the compact interval. Take an integer z below that random minimum, using the countable intersection of the preceding assertions. All relevant optimizing paths then lie in a finite compact transcript. Consequently W(s) is finite, attained, and continuous throughout the interval, locally the maximum of finitely many continuous functions. This proves existence of (3) as a process, not merely pointwise random variables.

## 5. Removing frozen score directions and transferring to extension counts

Although weights change at local scale, the base hierarchy and its row symmetries must NOT be recomputed at each p_n(s). At a critical p0 even a vanishing change can split greedy levels, and a base-identical array can become unequal. The following comparison gives the correct frozen hierarchy.

Let c_E(p)=w_(C_E)(p)/sigma_E(p), a smooth unit vector near p0. Its support is constant for non-induced fully grounded patterns. For |s|<=T,

    ||c_E(p_n(s))-c_E(p0)||=O(U^-2),
    (c_E(p_n(s))-c_E(p0)) . c_E(p0)
          = -||c_E(p_n(s))-c_E(p0)||^2/2=O(U^-4).          (14)

The actual centered projected score for placement P is

    U sum_E sigma_E(p_n(s))
       [ c_E(p_n(s)) . F_(C_E,P)(p_n(s)) - h_E ].

The frozen counterpart is sum_E b_E,n(s)Y_E(s). On G_n their difference is uniformly bounded by a fixed constant over ALL placements and times, by the first bound of (14). Thus any actual-score placement above fixed z has frozen score above z-C and is captured by (13).

Inside a fixed base compact transcript, (10) holds simultaneously. For every queried point, conditional bound (7), now applied to each actual feature instead of its score, shows the sup of U times its feature changes is tight. To make this simultaneous, count witness prefixes plus one compact component: their expected number is O(1) by the orthogonal relative tail product and the n^v assignment count, and the uniform conditional tail bound applies on each such base event. Hence for all its compact points and their features, uniformly in time,

    F_(C_E,P)(p_n(s))=sqrt(ell_E) U c_E(p0)+O_P(U^(1/2)).

By (14), replacing actual by frozen directions changes the scaled score there by at most O_P(U^2 U^-4+U U^-2 U^(1/2))=o_P(1), uniformly in s and compact points. This includes orientations that become slightly unequal at nonzero s. The exact varying sigma_E(p_n(s)) was kept in the center (1); discarding its variation would introduce a deterministic O(1) shift. Since b_E,n(s)->beta_j uniformly, on fixed finite compact transcripts we may now replace the scale of each finite mark path by beta_j.

The uniform first projection also holds for the whole interval:

    X_(n,p_n(s))(P)=K(p_n(s))m^t
      +K(p_n(s))m^(t-1/2) sum_S w_S(p_n(s)) F_(P(S))(p_n(s))
      +O_P(n^(t-1)log n),                                 (15)

with error uniform in P and s. At each deterministic grid point of mesh n^-6, the parent bounded-difference, root-incidence concentration and Taylor expansion bounds are uniform for p in a fixed interior interval, and their failure probabilities can be made smaller than any fixed inverse polynomial by enlarging constants. Union bound over the polynomial grid and placements. With probability 1-o(1) every grid cell has at most one edge threshold, as above. At intermediate densities the graph equals an endpoint graph and the deterministic projection expression, for that fixed graph, varies by O(n^t n^-6): K,w derivatives are bounded and F derivative O(sqrt n). This proves (15). Its error divided by K m^(t-1/2)/U is o_P(1) uniformly, as required.

Finally fix a lower clipping score z. By (13) and its limit counterpart, with error probability tending to zero as the base window grows, the clipped actual maximum process and clipped limit can both be computed from their finite base compact transcripts, using the preceding uniform coefficient comparison and (15). Section 3 gives convergence of these compact marked transcripts; the finite maximum map, with clipping, is continuous at continuous paths. Thus the clipped maximum processes converge in D([-T,T]) with continuous limits. Remove clipping by letting z->-infinity. The limiting process admits a complete path with finite minimum; with arbitrarily high probability one such path lies in a fixed compact transcript and has minimum above z. Compact marked convergence gives the same lower-minimum tightness in the graph process. This justifies removal of clipping and proves (1)--(3) in J1, equivalently with continuous-limit uniform approximations. A finite family uses the union of compact transcripts and a finite union bound in all truncation/projection steps. Optional root-edge filters use Section 3's fixed label graph. This completes the functional theorem.

## 6. Consequences and checks

**One connected balanced block.** If the base hierarchy has a single elementary block, W/beta is a Brown--Resnick log-max-stable process with row thinning I. In particular for s!=0, set lambda=sqrt(a_E |s|/2). Its two-time CDF at mark thresholds x,z is

    Pr(W(0)/beta<=x, W(s)/beta<=z)
       = exp{-I [ exp(-x) Phi(lambda+(z-x)/(2lambda))
                   +exp(-z) Phi(lambda+(x-z)/(2lambda)) ]}. (16)

This follows by integrating the intensity of a point with y>x or y+L(s)>z. It is I E max(exp(-x),exp(L(s)-z)), with L(s) normal of mean -a|s| and variance 2a|s|. Split at L(s)=z-x; exponential Gaussian tilting changes the mean to +a|s| and gives (16). The extremal coefficient at equal thresholds is 2 Phi(sqrt(a_E |s|/2)), interpolating between 1 and 2. For the one-root degree score, ell=1 and |S|=1 so a=1/(2p0(1-p0)); for common-neighbor patterns the weighted feature-support sizes determine the exact rate. The one-row Brown--Resnick/Huesler--Reiss law is prior mathematics, not itself a novel law; the new assertion is its realization by the graph feature field and the general shared-row hierarchy.

**Stationary limit.** Each marked row is invariant in law under changing the time origin, up to relabeling its points by their ranks at the new origin. Indeed transform y'=y+L(s0) and change the increment path to L(s0+t)-L(s0). Under intensity exp(-y)dy the new path law is exponentially tilted by exp(L(s0)); its expectation is one. Gaussian tilting shifts the mean of the increment by its covariance with L(s0), giving exactly -a|t| and the same two-sided Brownian covariance, because Brownian increments are stationary. Hence the row's new points and path marks have their original law. Apply this transformation to each row and relabel anchors accordingly: rows indexed by previously introduced labels remain independent conditional on those labels, and repeated normalized keys are relabeled consistently. This can be seen inductively on the finite anchor-dependency depth for any finite transcript, or by the countable recursive row construction. Thus the full shared-row maximum process is stationary, although in general it is not max-stable (even a static weighted ordered-Poisson sum need not be Gumbel).

**Asymptotic independence at widely separated times in the limiting process.** For a global (unanchored) row, the expected number of points that exceed -D at both time 0 and time s is

    I e^D E min(1,exp(L(s)))
       = 2 I e^D Phi(-sqrt(a |s|/2)) -> 0.                  (17)

There are only finitely many possible global row templates for a fixed finite pattern family. Split each global marked PPP by membership in the two time windows: the exclusive processes are independent, and by (17) shared points disappear in probability as |s|->infinity. Their marginal exclusive intensities tend to the original compact-window intensity. On the event of no shared global points, the two compact explorations have disjoint new labels at their first queries. Inductively any non-global queried key contains actual anchors from its own exploration, so two explorations with disjoint label sets query distinct non-global keys. Such rows are independent, and their fresh point labels are disjoint. Global keys that recur at later levels are already included in the finite split. Consequently the two fixed-window transcript laws tend to independent copies. The one-time truncation estimate is uniform by stationarity; enlarge the window to obtain

    (W(0),W(s)) => (W',W'') independently as |s|->infinity,

jointly for the finite pattern family. This is a statement about separation in the *limiting* process; it does not by itself prove a triangular-array theorem when s=s_n diverges with n.

## 7. Scope, evidence, and next frontier

The parent fixed-p theorem supplies the base overlap and transcript estimates. New here are the conditional nested-bit martingale representation, functional Gaussian marks with the exact support-weighted rate, uniform envelope truncation and the proof that base ties/symmetries remain frozen at scale U^-2. The proofs are analytic; [NestedDensity12.lean](NestedDensity12.lean) checks five exact rational identities (both conditional regression equations, both bracket-rate factors, and the support-size power-gap identity). Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a checks all five with only propext, Classical.choice and Quot.sound; no sorryAx/custom axioms. The earlier Lean file independently checks the base structural overlap incidence. Neither is represented as a kernel proof of probability convergence.

Prior context: Brown and Resnick, J. Appl. Probab. 14 (1977), 732--739; Huesler and Reiss, Statist. Probab. Lett. 7 (1989), 283--286; Kabluchko--Schlather--de Haan, Ann. Probab. 37 (2009), 2042--2065, [DOI 10.1214/09-AOP455](https://doi.org/10.1214/09-AOP455), establish Gaussian Brown--Resnick constructions. The graph source [arXiv:2306.06243](https://arxiv.org/abs/2306.06243) treats symmetric fixed-density maxima; A45's [joint theorem](joint-rooted-extension-laws-agent45.md) covers distinct fixed densities but explicitly excludes O(1/log n) separation. A10's smooth signed perturbations and A45's critical-density windows concern coefficient/critical-cap changes at the wider U^-1 scale, not the Brownian local coupling of the actual graph field. The present theorem extends the base graph maximum law to local coupled density paths. External novelty for this extension is not exhaustively certified and it is not a new original-question count. **Subsequent advance:** [joint functional limits across separated critical-density windows](nested-density-decorrelation-agent12.md) proves actual graph triangular-array independence when local-time gaps diverge, including arbitrary finite critical drifts and simultaneous local path laws. The wider diverging-critical-drift regime and analogous degenerate induced-projection processes remain separate open directions.
