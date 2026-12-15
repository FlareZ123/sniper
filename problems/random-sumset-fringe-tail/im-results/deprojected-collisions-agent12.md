# Intrinsic sparse collision noise after exact location deprojection

Agent 12, 2026-12-15. Author-level analytic theorem; independent mathematical review and scoped external priority remain open. No original-problem count change. This strengthens the leading and secondary fluctuation theorems rather than replacing their unprojected statements.

## 1. Statements

Let A be a uniform m-subset of I_n={0,...,n-1}, m^2/n -> 0. For m>=1 define S=m(m+1)/2-|A+A|, D=m(m-1)+1-|A-A|, and C=D-4S. For any statistic F(A), let

    f_F(x) = E[F | x in A] - EF,
    P_F(A) = (n-1)/(n-m) sum_(x in A) f_F(x),
    F^o = F-EF-P_F(A).                                      (1)

Here m<n, as holds eventually. This is the exact orthogonal projection onto centered additive location statistics, not an asymptotic or fitted correction.

**Theorem 1 (intrinsic primary noise).** If m^4/n -> infinity then

    S^o / sqrt(m^4/(12n)) -> N(0,1),

with variance convergence. Thus the isolated-collision Gaussian remains accessible even when the much larger location projection dominates uncorrected S.

**Theorem 2 (two independent intrinsic scales).** If m^3/n -> infinity, then

    ( S^o / sqrt(m^4/(12n)), C^o / sqrt(m^6/(3n^2)) )

converges jointly to two independent standard normals, with the full covariance matrix converging to the identity. This covers the entire m=o(sqrt(n)) range above m^3/n -> infinity, including m^5/n^2 -> infinity where the uncorrected pair is perfectly anticorrelated in the limit. No upper separation from sqrt(n) is required.

**Theorem 3 (rare-event windows, joint with locations).** If m^3/n -> lambda in (0,infinity), then S^o/sqrt(m^4/(12n)) and C converge jointly to independent variables, the first standard normal and the second

    -2 P_A + 4 P_S - 2 P_D,

where P_A,P_S,P_D are independent Poisson of means lambda/4, lambda^2/96, lambda^2/24. In this window P_C -> 0 in L^2, so C^o converges to the centered version of this compound Poisson variable. All joint second moments converge. If m^3/n -> 0 then C -> 0 in L^2. At the Sidon threshold m^4/n -> ell in (0,infinity), S and D converge jointly to (P,4P), P Poisson(ell/12), with second moment convergence and P_S(A),P_D(A) -> 0 in L^2 (here the notation P_F denotes the projection in (1), not the rare-event Poisson variables).

In all the preceding nondegenerate regimes, the claimed intrinsic Gaussian and rare-event limits are jointly independent of any fixed finite vector of normalized location sums

    m^(-1/2) sum_(x in A) (h_j,n(x) - n^(-1) sum_y h_j,n(y)),

where the functions h_j,n are uniformly bounded and their centered population covariance matrices converge. The location vector converges to the corresponding centered Gaussian (possibly degenerate). This assertion includes joint covariance convergence.

The proof below supplies the new projection and residual arguments. It uses the elementary representation decompositions and rank geometry of [the primary theorem](subcritical-collisions-agent12.md), frozen blob f41dfa81ea644a5253e0a8f5593c8b3521540f4a, and [the secondary theorem](secondary-collisions-agent12.md), frozen blob 6aa409ea14580f275726dd59b83e262e810638ce; the necessary ingredients are restated and proved here. The earlier uncorrected variance crossover conclusions remain unchanged.

## 2. Raw collision kernels and row geometry

Work initially with iid uniform U_1,...,U_m on I_n. Write E for the event all values are distinct; Pr(E^c)<=m(m-1)/(2n)=o(1). On E the set of values is the desired sample.

Let Q* count index four-sets whose distinct values a<b<c<d satisfy a+d=b+c. Its symmetric four-variable kernel K_Q is the sum of the three pair-partition indicators (at most one can hold). Let T* count index triples of distinct values in arithmetic progression. For an index six-set let K_S,K_D count triples of same-label disjoint nonloop representations, respectively for sums and positive differences. Distinctness of all six values is required. There are 15 pair matchings; each sum matching has one equal-sums system, and each difference matching has four relative orientation systems (global reversal identified). Define K_Y=4K_S-2K_D, and let Z_S*,Z_D* and Y*=4Z_S*-2Z_D* be their sums over six-sets. Pattern multiplicity is retained; no six-set is counted only once if it supports several patterns.

A Q pattern has one rank-one row of full support four. A disjoint triple pattern has a rank-two row space of full support six: its three pair forms have disjoint support, and equalizing them gives the coefficient hyperplane sum alpha_i=0. Every nonzero vector in that space uses at least four coordinates. Two distinct disjoint-triple patterns on the same six coordinates have different row spaces: the proportionality classes of the six coordinate functionals on the row space recover the three pairs, with sign + for sums and - for differences within each pair. The coefficient hyperplane fixes the relative signs between difference pairs up to global reversal (a diagonal sign change preserves sum alpha_i=0 exactly if all signs agree). Thus their combined rank is at least three. AP patterns have one row of full support three, and different AP midpoint choices give different rows.

A fixed rank-s row system over a finite set of iid indices has probability <=n^-s by pivot-variable counting, after dropping inequalities. All these systems have coordinate sum zero. Fixing one coordinate adds an independent equation because all rows annihilate the all-ones vector; hence the same n^-s bound holds conditionally on a fixed single value. All bounds below involve only a finite number of patterns for each fixed moment order.

For a matching of four indices, the equal-sums probability before distinctness is n^-4 sum_s L_s^2, where L_s=n-|s-(n-1)|; it is 2/(3n)+O(n^-2). Repeated coordinates cost O(n^-2), since a coordinate-equality row of support two is independent of the full support-four row. The three partitions are disjoint on distinct values. Consequently

    EK_Q^2=EK_Q=2/n+O(n^-2).

For a matching of six indices, equal-sums probability is n^-6 sum_s L_s^3=1/(2n^2)+O(n^-3). Equal positive absolute-difference probability is n^-6 sum_(d=1)^(n-1) [2(n-d)]^3=2/n^2+O(n^-3). Coordinate collisions cost O(n^-3) by the minimum support-four property. Distinct patterns on the same index six-set have joint probability O(n^-3). Therefore

    EK_Y^2 = (16*15/2 + 4*30)/n^2 + O(n^-3)
            = 240/n^2+O(n^-3).                              (2)

The conditional means of K_Q and K_Y given one coordinate are uniformly O(n^-1) and O(n^-2), respectively, by the rank bound.

For any symmetric kernel K on d iid coordinates put

    g_K = K-EK - sum_(i=1)^d (E[K|U_i]-EK).

It has mean zero and conditional mean zero given any one coordinate. Summing g_K over d-index sets gives exactly the centered total kernel count minus its iid additive location projection. Denote the sums for Q,Y,T,Z_S by Q_0,Y_0,T_0,Z_S,0 (the last notation means the deprojected Z_S count). Centering and subtracting the first projection changes a kernel's diagonal second moment by O(n^-2) for Q and O(n^-4) for Y.

Two residual kernels sharing zero or one coordinate have covariance zero. Distinct Q four-sets have combined raw rank two, giving off-diagonal covariance O(n^-2). For Y pairs sharing two or three coordinates, the intersection of row spaces is zero, giving O(n^-4); for four or five common coordinates the combined rank is at least three, giving O(n^-3). Projection terms obey the same or smaller bounds. Counting pairs and using m^2/n -> 0 gives

    Var Q_0 ~ m^4/(12n),
    Var Y_0 ~ m^6/(3n^2),                                  (3)

when m -> infinity. Indeed the Q off-diagonal sum is O(m^6/n^2+m^5/n^2) and the Y off-diagonal sum is O(m^10/n^4+m^9/n^4+m^8/n^3+m^7/n^3). For Q,Y mixed pairs with common support size 2 or 3 the rank is three (the Q row has support four); with size 4 it is at least two. Thus

    |Cov(Q_0,Y_0)| <= C (m^8/n^3+m^7/n^3+m^6/n^2)
                      = o(m^5/n^(3/2)).                    (4)

The same argument without signed weights gives Var Z_S,0=O(m^6/n^2). AP residual variance is O(m^3/n+m^4/n^2) by diagonal and two-index overlap terms. Every centered additive iid location sum is exactly orthogonal to these residuals.

## 3. Connected cumulants with first-order degeneracy

We prove all normalized higher mixed cumulants vanish for Q_0 in the primary Gaussian window, and for Q_0,Y_0 jointly in the secondary Gaussian window, allowing bounded location factors. Write a,b,l for the numbers of Q,Y and singleton location factors in a fixed joint cumulant, r=a+b>=1, R=a+2b. The cumulant order r+l is at least three. Center the bounded location functions in the iid model. Expand into ordered tuples of kernels (repetitions permitted) and singleton indices. A disconnected overlap tuple has zero joint cumulant by independence. Singletons cannot connect two disjoint kernel components; for a connected tuple every singleton index lies in the kernel union and the original r kernel supports have a connected overlap graph.

There is an additional cancellation: if a residual kernel shares at most one distinct index with all other factors, every term in the moment-partition formula is zero by conditioning on that shared coordinate (or on none). Thus in a potentially nonzero tuple each residual kernel has at least two positions either shared with another kernel or marked by a singleton factor.

For a surviving tuple let v be the number of distinct sample indices. In each moment-partition term expand every g_K as the raw kernel plus its bounded single-coordinate or constant terms. A projected/constant term costs O(n^-1) for Q or O(n^-2) for Y. Raw pattern terms have probabilities bounded by n^-rank in each block. Let s be the sum of the raw block-system ranks plus these projected-term costs in units of rank. Then 1<=s<=R, and s>=2 if b>0.

Here is the key strengthened vertex budget. Order the original kernel supports connectedly. For a raw kernel let its rank increment be its row-space dimension modulo the span of earlier raw kernels. For a projected/constant term give it a virtual increment of its full raw rank (1 or 2), independent of the actual span. Let s_0 be the sum of these increments, so s_0<=s. Let c be the number of kernels making a full increment, including the first kernel. The first kernel has 2*rank+2 vertices. Thereafter a full increment d adds at most 2d+1 new vertices; a Y increment of one adds at most two vertices, since the nonzero row-space intersection uses at least four shared coordinates. A zero increment adds none by full support. These bounds also hold for the virtual increments because original supports intersect. Hence

    v <= 2s_0+c+1 <= 2s+c+1,
    c<=r, c<=s, 2c<=s+a.                                   (5)

If s<R then c<=r-1. If c=r-1 then s>=R-2 (and s>=R-1 when b=0), since only one kernel failed to make a full increment. For s=R we use degeneracy instead: the total support-incidence count is 4a+6b. At least 2r incidences are shared or marked; at most l such incidences can be marked indices of multiplicity one. An index of multiplicity d>=2 costs d-1 lost vertices, at least d/2. It follows that

    v <= 4a+6b-r+l/2 = 2R+r+l/2.                           (6)

For each fixed incidence and pattern type the joint-moment term is bounded by O(n^-s); its number of assignments is O(m^v). There are boundedly many types. Set t=m^2/n. After normalizing Q by m^2/sqrt(n), Y by m^3/n and singletons' sum by sqrt(m), the bound for a type is

    O(m^(v-2s-r-l/2) t^(s-R/2)).                            (7)

If s>R/2 this tends to zero by (5) with c<=r-1 when s<R, or (6) at s=R, since t->0. At s=R/2, (5) gives a strictly negative m-exponent unless l=0 and c=r-1. In that case R<=4. With r>=3 and R even, the only possible failure of strictness is a=2,b=1,s=2,c=2: the pure-Q possibility R=4 would need s>=R-1. In the exceptional mixed case, both Q kernels made full increments and the Y kernel made zero increment. All three are raw: a projected Q would consume one virtual rank in addition to the actual Y rank two, and a projected Y would make a full increment. The combined raw row space therefore equals the rank-two Y space, and the full supports of both Q rows are contained in its six vertices. Thus v<=6<2s+r=7, restoring strictness. This argument also handles repeated kernel items and different moment blocks; s_0<=s forces actual combined rank two.

If s<R/2 and b>0, write lambda_n=mt=m^3/n -> infinity. Expression (7) equals

    O(m^(v-3s-a/2-l/2) lambda_n^(s-R/2)).

By (5) its m-exponent is at most c+1-s-a/2-l/2 <=0: when a>=2 use c<=s, when a=0 or 1 use 2c<=s+a and s>=2. Thus it tends to zero. If b=0, use mu_n=m^2 t=m^4/n -> infinity instead; (7) equals O(m^(v-4s-l/2) mu_n^(s-r/2)), and v<=3s+1<=4s.

Pure singleton cumulants of order >=3 vanish under sqrt(m) normalization by independence and boundedness. Mixed second cumulants with a location sum vanish exactly by first-order projection. Mixed Q,Y covariance was handled in (4). The moment-cumulant identities now give joint Gaussian moments with the covariance in (3)-(4) and the limiting population covariance for location sums. Gaussian moments determine the law (including degenerate directions); tightness follows from the second moments, or apply the scalar method of moments to every linear combination. In particular the normalized Q_0,Y_0 fourth moments are bounded in their respective Gaussian regimes.

The six universal scalar inequalities used in (5)-(7), including the exact exceptional arithmetic case, are kernel-checked by [DeprojectedCollision12.lean](../sims/DeprojectedCollision12.lean). The support, rank, cumulant, and asymptotic arguments are analytic; the Lean file is not an end-to-end formalization.

## 4. Two-anchor estimate for nonlinear deficits

For a finite set of sites, let r_s count unordered sum representations (loops allowed), r_d count positive difference representations, and R(r)=binom(r,2)-(r-1)_+. Let R_F sum R(r) over labels in either family. Exact pair counting gives S=Q+T-R_S, D=4Q+2T-2R_D: for four distinct sorted vertices the equal-sum condition gives exactly two equal positive-difference pairings, while a three-term AP gives one same-sum loop/pair and one shared-vertex equal-difference pairing. For each family F, let Z_F count same-label triples with six distinct vertices, N_F the remaining triples with at most five vertices, and H_F=sum h(r), h(0)=0, h(r)=binom(r-1,3) for r>=1. The identity R(r)=binom(r,3)-h(r) holds for every r>=0. Hence exactly

    S=Q+T-Z_S-N_S+H_S,
    C=-2T+4Z_S-2Z_D+4N_S-2N_D-4H_S+2H_D.                  (8)

We require error estimates smaller than the *intrinsic* variances, not merely the full uncorrected variances.

For any square-integrable function F of iid samples let G_F be its centered residual after subtracting the sum of its first coordinate projections. For independent coordinate replacements, write Delta_i Delta_j F for the alternating four evaluations replacing i,j. The elementary Hoeffding orthogonal decomposition F=EF+sum_nonempty J F_J(U_J), with each F_J having conditional mean zero on every proper subset of J, gives

    E[(Delta_i Delta_j F)^2] = 4 sum_(J containing i,j) E F_J^2.
    Var(G_F) <= (1/4) sum_(i<j) E[(Delta_i Delta_j F)^2].    (9)

Indeed terms not involving both indices cancel; the four copies of each remaining component are pairwise orthogonal by conditional centering and independent replacements. Distinct components remain orthogonal for the same reason. Summation gives a factor binom(|J|,2)>=1 for each order>=2 component. This is the second-order form of Efron-Stein.

Use N_F,H_F as functions of the set of distinct values of the iid samples, including on E^c. For a base set B and x,y define the mixed insertion difference

    I_xy F(B)=F(B union {x,y})-F(B union {x})
              -F(B union {y})+F(B).

For x,y distinct and outside B, I_xy N_F counts exactly the non-disjoint triple patterns containing both anchors. For H_F, put q(r)=binom(r,4). The first and second discrete increments of h are nonnegative and at most those of q (h'(r)=binom(r-1,2) for r>=1, zero for r=0; h''(r)=r-1 for r>=1, zero for r=0; q'(r)=binom(r,3), q''(r)=binom(r,2)). At a label, let r be the old count and a,b,c the numbers of new representations using only x, only y, or both. Its mixed insertion is

    h(r+a+b+c)-h(r+a)-h(r+b)+h(r).

Split this into the increment from r+a+b to r+a+b+c plus the double sum of second differences over the a-by-b rectangle. Replacing h by q bounds it from above and proves nonnegativity. The q mixed insertion counts exactly same-label quadruples of representations using both anchors. If either anchor is already in B, the mixed insertion is zero. If x=y outside B it is minus the single insertion, bounded in absolute value by the count of appropriate triple or quadruple patterns using that anchor (first difference inequality for h).

For the replacement difference in (9), take B the values of the other m-2 indices. Delta_i Delta_j F is the alternating sum of four I_xy terms, using the original or replacement value at each coordinate; by Cauchy-Schwarz, its second moment is at most 16 times the bound for one iid anchor pair.

We detail the two-pattern support bounds. For k=3 or 4 distinct same-label representations, the equal-label row space has rank k-1 and full support. Sum pair forms are disjoint, with at most one loop. Positive equal-step difference edges are disjoint unions of directed paths, whose incidence forms are independent by leaf removal; equalizing the k edge forms gives the coefficient hyperplane sum alpha_i=0. Full support follows at leaves by balancing their coefficient against a second edge; at internal vertices choose one incident coefficient nonzero and the other zero, balancing with a third edge (k>=3). Every feasible row space annihilates both the all-ones vector and a feasible distinct-value vector; thus a d-dimensional subspace supported on h coordinates needs h>=d+2. In the disjoint nonloop case a d-dimensional subspace of the coefficient hyperplane needs at least d+1 active coefficients and hence at least 2(d+1) coordinate support.

Two nondisjoint triple patterns each use at most five vertices. For combined rank s=2,3,4, the union has at most v=5,7,8 vertices respectively when there are two distinct shared anchors: equal row spaces at rank two have equal support; at rank three their intersection has support at least three; at rank four two anchors are already shared. With only one shared anchor the last bound is nine. Two quadruple patterns have combined ranks s=3,4,5,6. The corresponding bounds are v<=8,10,12,14 with two anchors, and the final bound is 15 with one anchor. For rank four the intersection dimension is two, requiring six shared vertices if either quadruple is disjoint nonloop (else both use <=7 vertices and at least four shared suffice). For rank five the intersection dimension is one, requiring four shared vertices if either is disjoint nonloop, or three if neither is. Rank three means equal row spaces, and rank six needs only the given anchors.

Assign every distinct vertex to a sample index, with anchors fixed. Allowing all assignments overcounts a set pattern even if values repeat across iid indices. With two distinct anchors, a rank-s pair on v indices contributes O(m^(v-2)n^-s) to the squared anchored count. The probability of equal anchors is 1/n, conditional on which the common anchor is uniform independent of B; use instead the one-anchor O(m^(v-1)n^-s) count. Multiplying by O(m^2) from (9) yields

    Var G_N <= C [ m^5/n^2 + m^7/n^3 + m^8/n^4
                    +(m/n)(m^5/n^2+m^7/n^3+m^9/n^4) ],
    Var G_H <= C [ m^8/n^3+m^10/n^4+m^12/n^5+m^14/n^6
                    +(m/n)(m^8/n^3+m^10/n^4+m^12/n^5+m^15/n^6) ].
                                                                    (10)

Both are o(m^6/n^2) throughout m->infinity, m^2/n->0. For H the first four ratios to m^6/n^2 are the first four powers of m^2/n; the potentially largest duplicate-anchor ratio is its fifth power. For N the nonduplicate ratios are 1/m, m/n, m^2/n^2; duplicate ratios also vanish.

Define iid symmetric extensions S~,C~ by the right sides of (8), using the index counts Q*,T*,Z_S*,Z_D* and set-of-values N,H. They agree exactly with S,C on E. Their iid residuals satisfy

    G_S~ = Q_0 + o_L2(m^2/sqrt(n)),
    G_C~ = Y_0 + o_L2(m^3/n)    when m^3/n->infinity.       (11)

For the first use T_0 variance O(m^3/n+m^4/n^2), Z_S,0 variance O(m^6/n^2), and (10). For the second use T_0 and (10); the AP ratio to m^6/n^2 is O(n/m^3+1/m^2). No first-order approximations to the correction terms are used.

## 5. Exact fixed-size projection and transfer

For a mean-zero site function g let L_g(A)=sum_(x in A)g(x). By the single and pair inclusion probabilities,

    Cov(L_g,L_h)= m(n-m)/(n-1) * (1/n) sum_x g(x)h(x).

Also sum_x f_F(x)=0 and Cov(F,L_h)=(m/n)sum_x f_F(x)h(x). Hence (1) is precisely the L^2 orthogonal projection of F-EF onto the linear subspace of additive location sums. On this subspace the conditional and iid L^2 norms have ratio squared (n-m)/(n-1), uniformly over all site functions; the conditional and iid means of centered location sums are both zero.

The first-order iid projection of a symmetric extension F~ is an additive centered site sum L, and its residual G is orthogonal to all iid additive sums. By (11), (3) and the cumulant proof, G has bounded normalized second moment and

    E[G^2 1_(E^c)] = o(scale^2),

where scale is the corresponding intrinsic standard deviation. Indeed its main residual count has bounded normalized fourth moment, and the error has o(scale) L^2 norm. For every centered site function h with E[L_h^2|E]=1, E L_h^2=(n-1)/(n-m)=O(1). Orthogonality therefore gives the uniform bound

    |E[G L_h | E]| = |E[G L_h 1_(E^c)]|/Pr(E)
                    <= ||G 1_(E^c)||_2 ||L_h||_2/Pr(E)
                    = o(scale).

The norm of the conditional orthogonal projection of G onto the additive site subspace is o(scale), by the variational characterization of projection norm. On E, F-EF = L+G-E[G|E], and its exact projection in (1) equals L plus this negligible residual projection. Thus F^o is the conditioned, recentered G up to o_L2(scale). Pr(E)->1 transfers distributional convergence, and the fourth-moment/vanishing-error argument transfers second moments and mixed covariances. Bounded normalized location sums also have bounded fourth moments in the iid model, so their joint covariance convergence transfers. This proves Theorems 1-2, including joint location independence and variance constants.

## 6. Rare-event independence and L^2 assertions

At m^3/n -> lambda in (0,infinity), the raw AP, disjoint-sum-triple and disjoint-difference-triple counts have limiting independent Poisson means lambda/4, lambda^2/96, lambda^2/24. For completeness, the AP count on I_n is n^2/4+O(n), yielding the first mean; the matching calculations in Section 2 yield the other two. Expand joint factorial moments into distinct pattern items. For a connected component starting with an AP or disjoint triple, v=3s for the initial rank s. Any later intersecting pattern of positive rank increment adds strictly fewer than three vertices per increment: AP increment one adds <=2; triple increment two adds <=5 and increment one adds <=2. Zero increment adds none. In a component of >=2 distinct pattern items the second item has positive increment: distinct AP spaces cannot agree, triple spaces distinguish patterns, and the AP row of support three cannot lie in the minimum-support-four triple space. Hence v<3s for a nonsingleton component. Its contribution O(m^v/n^s) vanishes; disconnected singleton components give the product of means. This proves all joint factorial moments, and ordinary moments, converge.

For a mixed cumulant involving at least one of these rare-event patterns and at least one Q_0 kernel or bounded singleton mark, order the connected kernel supports starting with a rare-event pattern. The initial budget is v=3s_0. Later AP or triple increments cost at most three new vertices per rank; a Q increment one costs <=3 (including virtual rank for its projection terms), zero costs none. Thus v<=3s_0<=3s for every expanded moment-partition term. Its sum over assignments is O(m^v/n^s)=O(1) at bounded lambda. Each normalized Q_0 factor costs O(m^-1/2) since m^4/n~lambda m; each normalized location sum costs m^-1/2. Every such mixed cumulant vanishes. Pure normalized Q_0/location cumulants were already handled in Section 3. The joint moments identify the independent Gaussian/Poisson vector (the limiting product has a moment-generating function near zero). Bounded fourth moments transfer its covariances through E.

At bounded lambda, N_F,H_F vanish in L^2: the second moments of the all-pairs counts are bounded by O(m^5/n^2+m^7/n^3+m^10/n^4) for N and O(m^8/n^3+m^10/n^4+m^12/n^5+m^16/n^6) for the quadruple upper bound on H. These follow from the same rank/support cases as Section 4, with no shared-anchor requirement in the full-rank case. All terms vanish. First-order iid projection variance for the AP count is O(m^5/n^2), and for Z_F is O(m^11/n^4) by their uniform conditional probability bounds. These also vanish for bounded lambda. Formula (8) proves C converges with its first two moments, and its iid first projection tends to zero in L^2. The conditional projection norm tends to zero by the same uniform variational argument in Section 5, using bounded fourth moments for the raw rare counts and vanishing L^2 errors. Jointly the residual S follows (11) and Section 5, proving Theorem 3. For lambda->0 the raw rare counts' second moments tend to zero by the same rank-pair bounds (including disjoint pairs, with products of means tending to zero), as do N,H, proving C->0 in L^2.

At the Sidon threshold m^4/n -> ell>0 the raw Q count has factorial moments tending to Poisson(ell/12): a connected nonsingleton component of distinct Q supports has s>=2 and v<=3s+1<4s. Disjoint singleton components give the product of means. Its first projection variance O(m^7/n^2) vanishes. A connected mixed cumulant with location marks has v<=3s+1<=4s, so at bounded m^4/n the unnormalized bound is O(1), and the singleton normalizations make it vanish. T,Z,N,H vanish in L^2 by their rank-pair bounds, or by the preceding bounded-lambda case with lambda->0 for the raw rare counts. The projection transfer again applies to S,D. This establishes all claimed rare-event conclusions. The pure primary Gaussian theorem also covers the intermediate case m^4/n->infinity, m^3/n->0, in which C vanishes.

## 7. Scope and reproducibility

This result isolates the collision-count noise that is obscured by the first-order spatial variation, yielding asymptotic independence at two different intrinsic scales even when the observed unprojected statistics have limiting correlation -1. The exact influence subtraction applies to the actual nonlinear deficits. The central additional technique is a two-anchor Efron-Stein bound coupled to connected-cumulant vertex budgets after first-order degeneracy.

The classical random Sidon Poisson threshold is due to Godbole, Janson, Locantore and Rapoport (JNT 75 (1999), 7-22, doi:10.1006/jnth.1998.2325); Hegarty-Miller (arXiv:0707.3417) gives leading sparse image-size/concentration results; Rué-Wötzel (arXiv:2111.03526) treats binomial linear-system solution counts and Jeong-Miller (arXiv:2309.01801v3) multiplicity thresholds. A targeted Dec 15 2026 search for fixed-cardinality deprojected sumset/difference collision CLTs found related Sidon and sumset results, not this exact joint statement. This is only a provisional scope screen, not proof of external novelty. No new solution of JKMY's original fringe questions is claimed.

[Exact finite diagnostic](../sims/deprojected_collisions12.py) verifies the literal two-anchor increments on all subsets of small intervals, the scalar mixed difference inequalities, exact orthogonal projection and variance decomposition, and the connected-rank integer budgets. [Lean scalar checks](../sims/DeprojectedCollision12.lean) run under Lean 4.36.0-rc2 with --trust=0 --error=hasSorry. The manuscript's analytic probability argument remains subject to independent review.
