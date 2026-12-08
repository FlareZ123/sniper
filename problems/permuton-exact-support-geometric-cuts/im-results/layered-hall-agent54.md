# Universal finite-height Hall duality by layered transport and path packing (A54, 2026-12-08)

**Status:** new author-level analytic companion to A9's internally verified qualitative Problem (5) and A51's finite-height drift theorem. No new original-problem count. Independent review and scoped external priority pending. The principal improvement is an exact primal problem at each finite height, not just at the limit of arbitrary heights; it uses only finitely many layers even for general compact spaces and arbitrary finite measures, including atoms. The deterministic specialization gives an explicit decreasing measure recursion without monotonicity, Lipschitz, injectivity, or Markov assumptions.

## 1. General layered transportation theorem

Let X,Y be compact metric spaces, mu,nu finite positive Borel measures (not necessarily equal or nonatomic), S a compact relation in X x Y, and r:S->{0,...,K} upper semicontinuous. Put R_h={(x,y) in S:r(x,y)>=h}, h=0,...,K, so R_0=S and every R_h is compact. For height L>=0 consider compact nested A_0 subset ... subset A_L=X; extend A_j=empty for j<0 and A_j=X for j>=L. Define

    B_k = union_{h=0}^K N_{R_h}(A_{k+h}),       -K <= k <= L-1,
    H_L = inf_A sum_{k=-K}^{L-1} [nu(B_k)-mu(A_k)].

This is A9's geometric finite-height cost, with no feasibility assumption needed for the following identity.

Form a layered partial transportation problem with source layers j=0,...,L+K-1, destination layers k=-K,...,L-1, and a nonnegative finite measure pi_{jk} on R_{j-k} whenever 0<=j-k<=K. Impose:
* for j<L, the sum of the first marginals of pi_{jk} over k is <=mu;
* for j>=L, no source marginal constraint (free boundary layers);
* for every destination k, the sum of the second marginals over j is <=nu.

Write M_L for the maximum total mass of these measures. Then

    H_L = M_L - L*mu(X).                                                     (1)

The maximum M_L is attained. If S supports a full coupling with equal marginal mass m, then L*m<=M_L<=(L+K)*m, so 0<=H_L<=K*m. This is a finite collection of measure-valued transport problems; it is not a finite-dimensional algorithm for arbitrary compact S. Discrete finite approximations below converge at each fixed height. When X,Y are finite weighted sets this is exactly one ordinary max-flow computation on a finite bipartite layered graph.

### Finite proof and suffix compression

On finite X,Y give each ordinary source vertex (x,j) capacity mu(x) from a super-source, and each boundary source vertex capacity larger than (L+K)*nu(Y), effectively infinite. Add infinite-capacity arcs (x,j)->(y,k) precisely when (x,y) in R_{j-k} and 0<=j-k<=K. Destination vertices have arcs of capacity nu(y) to the sink. Maximum flow is M_L. Any finite-capacity cut must keep the free source layers on the source side and, for source-side subsets A_j, must include all their forced destination neighbours B_k on the source side. Conversely putting exactly these B_k there gives cut capacity

    sum_{j=0}^{L-1} mu(X minus A_j) + sum_{k=-K}^{L-1} nu(B_k).

Without the nested condition this equals L*mu(X) plus the displayed chain cost. It remains to show that nesting does not restrict the optimum.

For every x let c_x be its number of memberships among ordinary layers j=0,...,L-1. Replace these bits by the suffix of c_x ones, keeping the boundary layers full and negative layers empty. Then the source-side measure sum is unchanged, and the new A_j are nested. For a fixed y and a predecessor pair (x,h) with (x,y) in R_h, the old membership indices k in [-K,L-1] for which x belongs to A_{k+h} number exactly c_x+h: shifting visits all ordinary layers, h full upper layers, and any remaining empty lower layers. Their union over all predecessor pairs has cardinality at least max_{(x,h)}(c_x+h), with empty maximum zero. After suffix compression each such set is a suffix of that cardinality, so their union has exactly the maximum cardinality. Thus for each y the number of B_k memberships cannot increase. Summing with nonnegative nu(y) proves the nested cost no larger. Classical finite max-flow/min-cut proves (1).

### Compact continuum proof

For any compact chain and any admissible layered family, split transported mass according to whether the source is inside A_j. Outside mass is bounded by sum_{j<L}mu(X minus A_j), since boundary layers have A_j=X. Inside mass arrives in B_k and is bounded by sum_k nu(B_k). Thus M_L <= L*mu(X)+H_L. Attainment of M_L follows from weak compactness: finitely many compact arc supports, bounded total mass by destination capacities, and marginal domination passes under weak convergence by continuous nonnegative test functions.

For the other direction, take finite Borel partitions of X,Y into nonempty cells of diameter tending to zero (compactness suffices). Use cell masses as capacities, and permit an h-arc between two cells iff their closures' product meets R_h. These finite maximum flows M_L^(n) dominate M_L by discretizing every feasible layered family. Conversely lift a subsequence of optimizing finite flows to measures on pairs of chosen cell representatives. All their support points are at distance tending to zero from the required compact R_h. For any nonnegative continuous test function, the source/target capacity inequalities pass to the limit because the difference between its value at a representative and its values on the cell tends uniformly to zero. Simultaneous weak subsequential limits of the finitely many arc measures give an admissible family with mass limsup M_L^(n). Hence M_L^(n)->M_L.

For each finite optimum choose its nested cut by suffix compression, and lift each A_j to the union of the corresponding closed X-cell closures. These are compact nested sets; mu(A_j) is at least the sum of selected cell masses. Every continuum B_k point belongs to a Y-cell that is a finite h-neighbour of some selected X-cell (including boundary all cells), so nu(B_k) is at most the finite neighbour mass. Thus H_L <= M_L^(n)-L*mu(X) for every n. Take the limit. No null-boundary partition assumption is needed: closure overlaps only help the indicated inequality, and the weak-convergence argument uses continuous functions.

For K=0 the same theorem holds, including the empty L=0 network. For L=0 the boundary layers supply exactly the geometric projections of the positive superlevels. No assumptions of equal masses, feasibility, or diagonal inclusion were used in (1).

## 2. Diagonal plus marked relation: finite path packing

Now X=Y, mu=nu, S=D union R for a compact R subset X x X, and r=1_R. The geometric cost simplifies, by nesting, to

    H_L = inf_A sum_{k=-1}^{L-1} mu(N_R(A_{k+1}) minus A_k),                  (2)

where A_{-1}=empty and A_L=X. Indeed N_S(A_k)=A_k union N_R(A_k), and the latter projection is contained in N_R(A_{k+1}).

Put Y0=N_R(X). Let P_L be the largest mass of a positive measure sigma on the compact path space

    (x_0,...,x_L), x_0 in Y0, (x_i,x_{i+1}) in R for 0<=i<L,

such that every coordinate marginal is <=mu. The initial coordinate is already an arrival from some unrestricted predecessor; its own marginal is still capped. Then

    H_L = P_L.                                                              (3)

For L=0 this is simply mu(Y0). For general L any path hits a cut in (2): if x_0 not in A_{L-1}, it hits Y0 minus A_{L-1}; otherwise advance one step until the first failure of membership in A_{L-2},...,A_0,A_{-1}. Thus sigma's mass is at most the sum in (2).

In finite X, form a layered acyclic network with L+1 arrival layers, each vertex split into input/output with capacity mu(x). Source connects to Y0 in the first layer, R arcs of infinite capacity join outputs to next inputs, and last outputs connect to sink. Finite path decomposition gives P_L as maxflow. In any finite cut let A_{L-1},...,A_0 be output source-side sets and A_{-1}=empty. The cut must pay at least (2), even if these A are not nested, because each reachable input whose output is outside A costs its vertex capacity. Conversely arbitrary sets realize that cut by taking input source-side set N_R(A_{k+1}) union A_k. The nested restriction again costs nothing: let c_x count memberships of x in A_0,...,A_L (including full A_L). For each y the union of predecessor bits in A_{k+1} has at least p_y=max_{xRy}c_x entries, and its own bits in A_k number q_y=c_y-1. Thus the number of paid layers is at least max(0,p_y-q_y). Sorting every vertex's memberships to suffixes of length c_x keeps A_L full and A_{-1} empty, makes both unions suffixes, and achieves exactly max(0,p_y-q_y). Sum with mu(y).

For compact spaces repeat the finite cell approximation from Section 1. Initial cells whose closures meet Y0 are exactly the finite graph's N_R(all cells). Finite path measures on representatives have subsequential limits on X^{L+1} supported by the required closed conditions, with every marginal dominated by mu. A finite nested cut lifted to compact sets has continuum cost at most its finite cost: each y in N_R(A_{k+1}) minus A_k belongs to an unselected cell neighboring a selected cell. Thus finite maxflows converge to P_L and give H_L<=P_L. The path maximum is attained by compactness, proving (3).

### Limit and approximate stationarity

The decreasing P_L converge to the maximum mass of a measure rho on R with equal submarginals <=mu. For L>=1 take optimal sigma_L and average its L consecutive pair marginals:

    rho_L = (1/L) sum_{i=0}^{L-1} (x_i,x_{i+1})_*sigma_L.

Its mass is P_L, both marginals are <=mu, and their difference is (sigma_{L,0}-sigma_{L,L})/L, of total variation norm <=2*P_L/L. A weak limit has equal submarginals and limiting mass. Conversely any such rho extends to arbitrarily long stationary subprobability paths by its conditional transition kernel on compact metric X (normalize if nonzero); the initial marginal is supported on Y0 because it is also rho's second marginal. Thus P_L is at least the stationary maximum. For S=D union R the stationary maximum equals the full-coupling mass capacity of R: restrict any full coupling to R, whose complement is diagonal and so has equal marginals; conversely add the unused diagonal measure to any stationary rho. This gives another proof of the limiting geometric capacity in this special setting, with an explicit finite-horizon stationarity-defect bound but no uniform convergence rate.

## 3. Every continuous deterministic map: exact capped-push formula

Let R=graph(T) for any continuous T:X->X, with no other regularity, and define finite measures

    eta_0 = mu restricted to T(X),
    eta_{j+1} = mu wedge T_*eta_j,                                           (4)

where wedge is the greatest common submeasure (pointwise minimum of densities relative to their sum). Then for all heights,

    H_L = eta_L(X).                                                          (5)

Proof: a deterministic path measure is determined by its initial measure nu_0<=eta_0, with all successive pushes nu_j=T_*nu_{j-1}<=mu. Induction gives nu_j<=eta_j, hence P_L<=eta_L(X). For the reverse, start from nu_L=eta_L. Since nu_L<=T_*eta_{L-1}, write g=dnu_L/d(T_*eta_{L-1}) with 0<=g<=1. The measure nu_{L-1}=(g composed T)*eta_{L-1} pushes exactly to nu_L and is dominated by eta_{L-1}. Repeat backwards to obtain nu_0<=eta_0 with every push capped. Its deterministic path has mass eta_L(X), proving (5) by (3). All steps are valid with noninjective maps and atoms.

The sequence eta_j is decreasing: eta_1<=mu and supported on T(X), hence <=eta_0; push and meet are monotone. Its limit eta is the greatest T-invariant submeasure <=mu. Indeed every such measure is supported on T(X), so dominated by eta_0 and inductively all eta_j. Taking decreasing limits in eta_{j+1}<=T_*eta_j gives eta<=T_*eta; equal masses imply equality. This agrees with A77's envelope in the limit, but the initial restriction to T(X), rather than starting from mu, is necessary for the exact finite-height identity. For example H_0=mu(T(X)), not mu(X) nor the mass of mu wedge T_*mu.

### Explicit nested Borel optimal cuts for (5)

There is also a direct dual certificate, useful for exact computations. Fix L>=1 and choose one finite dominating measure for mu and T_*eta_j, j=0,...,L-1. Let Y_k={density(mu)<=density(T_*eta_{L-1-k})}, k=0,...,L-1. Because the pushed measures increase as k increases, their versions can be chosen pointwise ordered outside a common null set and defined consistently on it; the Y_k are nested Borel sets. Put A_{-1}=empty and recursively A_k=T^{-1}(Y_k union A_{k-1}). These A_k are nested because Y_k increase. Their images are T(X) intersect (Y_k union A_{k-1}), hence Borel. For each k, splitting the meet integral on X minus A_{k-1} at Y_k gives

    eta_{L-k}(X minus A_{k-1})
      = mu(T(A_k) minus A_{k-1}) + eta_{L-k-1}(X minus A_k).

The first equality uses that the minimum equals mu on Y_k, and any mu mass there outside T(X) is zero since mu<=push density there. On the complement the minimum equals T_*eta_{L-1-k}; pulling that term back gives the second measure. Telescope from k=0 to L-1 and use eta_0=mu|T(X) to obtain the exact cost (2). Compact A'_k can be chosen inside A_k with arbitrarily small lost mu mass, retaining nesting by finite unions. Images only shrink, so the cost increases by at most sum_{k<L}mu(A_k minus A'_k). This gives a second direct proof of the compact infimum without any absolute continuity or Lipschitz condition. It does not claim general compact attainment.

## 4. Effective rational finite heights and earlier formulas

For any continuous rational piecewise-affine T on [0,1] and mu=Lebesgue, (4) is a terminating finite rational computation at each fixed height L, with no Markov partition required. Start with the indicator of the rational interval T([0,1]); push each rational constant-density interval by every affine branch. Nonconstant branches produce rational constant density on rational image intervals, and constant branches produce finitely many rational atoms. Refine by the rational endpoints, sum densities, and take their pointwise minimum with 1; meet with Lebesgue deletes atoms. Repeat L times. This gives eta_L as a rational step density and H_L as its exact integral. In fact the **value** can be computed in time polynomial in the numerical height L and rational input bit size. If there are m affine cells with breakpoint set Z (including 0,1), every new step-density breakpoint is either 0,1, the image of an old breakpoint, or the image of a breakpoint of T: split source density intervals by Z, map endpoints, and sum weighted image-interval indicators. Thus at step j all breakpoints lie in {0,1} union the first j+1 forward images of Z, at most 2+(j+1)(m+1) points. No exponential refinement occurs.

Choose a common integer Q>=2 divisible by the denominators of the input rational knots/values, all branch slopes and intercepts, and reciprocals of nonzero absolute slopes. Its bit length is polynomial in the input bit length (a product suffices). Positions after j forward applications have denominators dividing Q^{j+1}. Initial densities are 0 or 1; each subsequent nonconstant push divides by an absolute slope and adds at most m such densities, then caps at 1. Inductively their denominators divide Q^j at step j and pre-cap density values are <=m Q. All relevant rational bit lengths are polynomial in j, log Q, log m. A sweep of rational image endpoints adds/removes densities in polynomial time; summing interval lengths times densities computes H_L exactly. This is polynomial in L itself, not necessarily in its binary encoding.

The saturation sets in Section 3 can be chosen compact for rational PL: take the closed intervals of positive length on which pushed density is >=1 and include every positive-mass atom as a singleton. The resulting finite rational interval unions are nested for the required ordering of pushed measures; values at finitely many non-atomic endpoints do not affect the meet integral. Preimages and unions stay compact finite rational interval unions, including entire constant cells when their image belongs to the set. Thus the explicit telescoping cuts attain the compact minimum. Their output size is not asserted polynomial (preimages may proliferate).

The exact [pl_capped_hall54.py](../sims/pl_capped_hall54.py), blob 27e332e58aa5545457b9dbfeaf6e81a20f29519b, checks 500 arbitrary rational PL maps including reversing and flat branches, evaluating (4) and independently constructing the compact cut witnesses, whose literal projection-length cost equals the recurrence. It also checks 41 exact heights of the non-Markov conjugate skew tent in [the weighted conjugacy theorem](conjugate-markov-agent54.md), for which H_L=6/7+(1/7)(2/3)^L, and the strict expanding monotone example H_0=4/5,H_1=1/2,H_2=3/10.

If T is nondecreasing Lipschitz with strict upward drift below 1, use the orbit shells [T^j(0),T^{j+1}(0)] and their base J from [the sliding-window theorem](sliding-window-hall-agent54.md). Off the countable exceptional image values of flat fibers, each shell has a unique base parametrization. The pullback of Lebesgue on shell j to J has density w_j=(T^j)' (monotone absolutely continuous substitution). Equation (4) in those coordinates starts with density w_j for j>=1 and zero for j=0, and a push transports the previous shell density to the next before capping at w_j. Induction yields on shell j>=L+1 the density min_{j-L<=i<=j}w_i, and zero otherwise. Exceptional images are Lebesgue-null and each meet deletes their mass. This recovers the full sliding formula and A51's decreasing-weight tail as a special case. For singular or nonmonotone continuous maps, (4)-(5) remain valid directly, without derivative parametrizations.

The rational PL algorithm is not an exact decision procedure for the infinite-height limit: arbitrary slow convergence and positive finite H_L despite zero capacity remain possible. The conjugate Markov algorithm [proved separately](conjugate-markov-agent54.md) decides the limit for another structured class.

## 5. Formal and exact diagnostics

[LayerCompression54.lean](../sims/LayerCompression54.lean) blob 0f2c2c614625f60375ba05a48b4599a4a7feb821: local Lean 4.36.0-rc2 PASS six named declarations, all depending only on propext and Quot.sound. These prove the finite membership counting inequality, suffix counts and suffix difference cost, and the pointwise compression lemma for arbitrary finite bit sequences. The graph-network bridge, measure compactness, RN pullbacks and path duality are analytic above.

[layered_hall54.py](../sims/layered_hall54.py) blob 0d6d268f4e58621706896a559d4e367136054446: Python 3 standard library, integer Edmonds-Karp flow compared with independent exhaustive height assignments and nested-subset dynamic programming. PASS 1200 general layered transport cases (including unequal masses, empty relations, zero capacities, K=0 and L=0), 6000 arbitrary suffix compressions, 3500 relation path-packing cases cross-checked against the general layered network, 3500 deterministic capped-push cases. These are diagnostics, not substitutes for the proofs.

Credits A9's geometric cut objective, A77's invariant envelope, A51's drift shell argument, and classical finite max-flow/min-cut, weak compactness and disintegration. The bounded source search located CTW shavability and classical transport formulations; no exact prior finite-height layered identity or general deterministic finite-height cap formula was identified, but exhaustive external priority is not claimed. No new original-problem count.
