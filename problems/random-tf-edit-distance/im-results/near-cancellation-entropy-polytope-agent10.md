# Fine mesoscopic cancellation law: the connected entropy polytope

Agent 10, 2026-11-30. Companion to [mesoscopic deterministic completion](near-cancellation-mesoscopic-agent10.md). This gives a fine, nondegenerate Gumbel law in the small-to-finite quadratic-penalty mesoscopic window for every connected nonzero exterior-edge support, with no strict variance-balance requirement. The degree-deficit allocation is a random point of an explicit entropy polytope, with a quadratic density at the transition. The proof uses finite-dimensional root and conditional edge tilts, a degree-entropy feasibility cap, and a new allocation-slack overlap argument. Independent review and scoped novelty assessment pending.

## 1. Statement

Use the shifted second projection and the exact degree expansion (1) of the mesoscopic note. In particular U=sqrt(2 log n), h=B(n), mu is the near-cancellation degree shift, q=h/[t(|mu|-h)], D_n=k(t |mu|h-t h^2/2), and

    Q_n(P)=q^-1 sum_i Y_(P(i))-t/(2h^2)sum_i Y_(P(i))^2
             +c dot E(P)-(t/2)sum_(|T|>=2) F_{P(T)}^2.

Assume the mesoscopic regime q->infinity, q=o(U^(2/3)), and in addition

    rho_n=t q^5/(2h^2) -> rho in [0,infinity).                        (1)

Thus q=O(U^(2/5)). Let sigma^2=||c||^2>0 and let the hypergraph on the k roots with edges J_nu (the root support of each nonzero exterior-edge coefficient c_nu) be connected and use every root. This includes k=1 with nonzero edge field. No balance inequality on V(S)=sum_(nu:J_nu subset S)c_nu^2 is assumed.

Let g be the number of root permutations preserving the signed edge coefficient array. Put d'=2^k-1-k, the number of nonsingleton root-row features. Define the entropy polytope in the affine hyperplane of total sigma^2/2:

    P = { a in R^k :
          sum_i a_i=sigma^2/2,
          sum_(i in S) a_i >= V(S)/2 for all S subset [k] }.

Singleton constraints imply a_i>=0. For k=1 it is a single point. For k>=2 use Lebesgue measure in coordinates a_1,...,a_(k-1), with a_k determined by the total constraint (not Euclidean surface measure, which would add a spurious sqrt(k)). Define

    V_r = integral_P exp(-r sum_i a_i^2) da_1...da_(k-1).

The zero-dimensional integral for k=1 means evaluation at its single point. This integral is positive: allocate each coefficient's squared weight divided by two equally among the roots of its support. Every proper nonempty S crosses a supported hyperedge by connectivity, hence the allocated a(S) strictly exceeds V(S)/2. Thus P has nonempty relative interior; its boundary has relative measure zero. In the case k=1 positivity is immediate.

Set the explicit fine center

    x_n = q sigma^2/2 +
      [ (2(k-1)-d'/2) log q -(d'/2) log t + log(V_(rho_n)/g) ]/q.   (2)

**Theorem.** Under these assumptions,

    q(max_P Q_n(P)-x_n) => standard Gumbel.                           (3)

The deduplicated upper process is PPP of intensity exp(-y)dy. It has the following independent marks:
- degree allocation a, with density proportional to exp(-rho sum a_i^2) on P, using the coordinate measure above;
- centered total deficit mark of variance sigma^2, defined below;
- independent standard Gaussian nonsingleton root-row marks sqrt(tq) F_T, |T|>=2.

The finite coefficient-preserving root orientations act on the allocation and row marks; the point carries the corresponding equivalence class, rather than independent marks for orientations. The process is jointly independent of the limiting common standard normal E_0. A nonempty root-edge predicate multiplies its intensity by the probability a Bernoulli(p_0) graph on the k point labels satisfies the restriction in at least one of the g orientations, as in the other strictly balanced theorems.

For the total deficit define D_i=-Y_(P(i)), D=sum_i D_i, D_*=q(sigma^2 q-x_n), and the projected allocation

    a_i(P)=[D_i-(D-q^2 sigma^2/2)/k]/q^2,
    w(P)=(D-D_*)/q.

The allocation is exactly on the affine hyperplane. The limit of w is Normal(0,sigma^2), independent of a and of the other marks. The centering in (2) is in Q units. For X the deterministic center is K(p_n)m^t+K(p_n)m^(t-1)(D_n-C_0+x_n), the fine scale K(p_n)m^(t-1)/q, and subtract the random common shift K(p_n)m^(t-1)c_0 E_0 if c_0 is nonzero. Since q=o(U), the uniform shifted projection error is negligible. When c_0=0 the fine centering is deterministic.

The assumption rho_n converges can be relaxed to boundedness for the unmarked Gumbel law, retaining V_(rho_n) in the center and interpreting the mark limits along subsequences.

## 2. Relative Gaussian integration for a single identity

We first calculate the intensity for any fixed bounded continuity set B of projected allocations in the hyperplane. The main range of interest is B in or near P. Write H=c dot E/sigma and P_deg=t sum D_i^2/(2h^2), P_row=t sum_(|T|>=2) F_T^2/2.

All degree marks can be restricted to D_i in [-M,C q^2] when considering the actual maximum: for fixed large M the degree upper cap Y_v<=M has high probability, and the mixed Gaussian tail summation in Section 3 of the mesoscopic note excludes D_i>C q^2 among all placements with Q_n>=-1. Let M eventually grow. For calculating marginal expected counts on a bounded allocation range it is also harmless to integrate over D_i of either sign with |D_i|=O(q^2); the actual cap is restored below.

For fixed endpoint labels, the relative Gaussian degree-bin approximation holds for intervals in Y of width q^-L, any fixed L, uniformly on |D_i|<=C q^2. The Gaussian density in D_i after multiplying by n is

    (n phi(h)/h) exp(D_i-D_i^2/(2h^2))
       =(1+o(1)) exp(D_i),

uniformly, because q^4/h^2=O(1/q) by (1). The joint relative approximation is the product over labels by the orthogonal singleton tilt; conditioning on the finite internal endpoint-edge pattern makes no difference. Higher row features have independent standard normal density in relative thin boxes on this tilted degree event. To justify integration rather than assuming a continuous graph density, use meshes of width q^-L in degree and row coordinates. In standardized degree coordinates the widths are q^-L/h. Under the finite-dimensional bounded-sum tilt, the Gaussian box probabilities are bounded below by inverse fixed powers of U on the central row range; the O(n^-1/2) Berry–Esseen error is negligible relatively. The tilt likelihood varies by o(1) inside sufficiently fine boxes. Conditional exterior-edge tails are uniform on the good empirical table, with failure probability superpolynomially small. Thus finite-dimensional integration against the corresponding Gaussian product densities is valid to relative 1+o(1) on the saddle ranges used below, also for fixed disjoint tuples. The Riemann sums approximate the integrals because the likelihood and penalties vary by o(1) in their exponents on these meshes. Bounds on discarded ranges are given next.

Let the upper threshold be x=x_n+y/q for fixed y. For any D_i with |D_i|<=C q^2, conditional edge Chernoff at q c gives

    Pr(Q_n>x | root rows)
      <= C exp(sigma^2 q^2/2-qx-D-q P_deg-q P_row)

on the good table. Multiplying by the degree-bin count n^k cancels exp(-D) with its exp(D) rarity inverse. There are polynomially many unit degree bins in this range, and exp(sigma^2 q^2/2-qx) is a fixed power of q times a bounded factor by (2). Therefore the expected count of upper placements with q P_row>C_1 log q tends to zero for sufficiently large C_1. This bound also proves that the weighted higher row integral may be restricted to ||sqrt(tq) F_higher||<=sqrt(2C_1 log q). On the same degree range q P_deg=O(1). The contribution with |D-D_*|>q sqrt(C_2 log q) also tends to zero in expected count for large C_2: ignoring the nonnegative penalties, use the scalar conditional Chernoff at threshold x+D/q, which is positive and of order q when D>=-kM. For integration on a bounded allocation range allowing some negative D_i, one can restrict total D to a fixed positive neighborhood of sigma^2 q^2/2 first; outside this neighborhood, the scalar saddle loss is exp(-Omega(q^2)) as long as x+D/q is positive, while if x+D/q<=0 the degree count exp(D) itself is exp(-Omega(q^2)). Completing the square gives the loss exp(-(D-q(sigma^2 q-x))^2/(2sigma^2 q^2)). The polynomial bin counts are harmless. These bounds are valid for any fixed disjoint tuple with all other upper score events included, by the orthogonal conditional edge tilt and relative degree product.

On the retained saddle ranges put D=D_*+q w, R=sqrt(tq) F_higher. Then

    x+D/q = sigma^2 q+w+y/q,
    q P_deg = rho_n sum_i (D_i/q^2)^2,
    q P_row = ||R||^2/2.

The conditional relative edge tail is

    (1+o(1))/(sigma q sqrt(2 pi))
        * exp[-sigma^2 q^2/2-q(w+y/q+P_deg+P_row)
                       -(w+y/q+P_deg+P_row)^2/(2sigma^2)].

Uniformity follows because the threshold in H is (1+o(1))sigma q and the conditional covariance and mgf errors are o(1). Here the penalty sum is O(log q/q)=o(1). The higher row Gaussian density becomes (tq)^(-d'/2) times its value at zero in the R coordinates, and the weight exp(-q P_row)=exp(-||R||^2/2) yields exactly the standard normal integral. Under the variable change to (a_1,...,a_(k-1),D) the Jacobian for dD_1...dD_k is q^(2(k-1)), since the projection subtracts the same total correction from every coordinate. Also dD=q dw. The exp(D) factor cancels the exp(-qw) in the conditional tail, leaving exp(sigma^2 q^2/2-q x_n-y). The integral over w of exp(-w^2/(2sigma^2))/(sigma sqrt(2 pi)) is one. On compact allocation sets, D_i/q^2=a_i+o(1), so exp(-q P_deg) tends to exp(-rho sum a_i^2).

These integrations can be passed to the limit by domination: on the retained regions the last edge exponential is bounded by C exp(-w^2/(4sigma^2)), since the penalty sum is o(1); the R factor is exp(-||R||^2/2), and the allocation range is bounded. Outside the regions the preceding Chernoff bounds are negligible in expected count. Hence the expected number of deduplicated upper identities with allocation in B, before imposing feasibility caps, is asymptotic to

    (1/g) q^(2(k-1)) (tq)^(-d'/2)
       exp(sigma^2 q^2/2-q x_n-y)
       integral_B exp(-rho_n sum a_i^2) da.                         (4)

For a set B of positive allocation volume this is a relative estimate; for zero-volume boundary sets the corresponding upper bound follows by enclosing them in open neighborhoods of arbitrarily small measure. For k=1 use the dimension-zero convention. Restricting w and R to continuity sets gives the independent Gaussian mark factors stated above. For any fixed tuple of disjoint identities all the root features and edge-score indices are disjoint, and the joint integrations factor by the uniform conditional tail estimates. Thus the product version of (4) holds, including the marks. An additional central interval condition on E_0 multiplies by its standard normal probability, since its conditional covariance with the tilted edge directions is O(n^-1/4) and tilted mean shift o(1). Internal root-edge marks multiply by their independent Bernoulli probabilities, tending to p_0.

## 3. Feasibility caps and removal of boundary allocations

The marginal count over all degree allocations is not the correct intensity; infeasible allocations must be excluded. Define shrinking error eps_q=q^(-1/4). Among all upper events with |D_i|<=C q^2, whp their total deficit satisfies

    |D/q^2-sigma^2/2| <= eps_q,

and their every nonzero edge feature satisfies

    |E_nu/q-c_nu| <= eps_q.                                        (5)

The total-deficit assertion follows from the scalar saddle loss in Section 2; at this threshold the loss is exp(-Omega(eps_q^2 q^2)), dominating all q-polynomial factors. For the edge cap, condition on the root rows and tilt the exterior-edge feature vector at q c. The exponential Markov bound for Q_n>x contributes exp(sigma^2 q^2/2-qx-D), dropping penalties. Under the tilt, each feature has mean q c_nu+o(1) and bounded conditional quadratic mgf for shifts of order eps_q q; a two-sided Chernoff bound gives exp(-Omega(eps_q^2 q^2)) for the cap violation. Multiply by n^k degree rarity and sum degree bins as before. Both cap failures are negligible in expected count, and for fixed disjoint tuples the same calculation with their other upper score events gives negligible relative factorial contribution.

By the mesoscopic simultaneous subset entropy cap (6), for every partial placement in the relevant degree range,

    (1/2)sum_(nu:J_nu subset S) E_nu^2
       <= sum_(i in S) (D_i-D_i^2/(2h^2)) + L log q

with probability tending to one on the degree upper cap. Combine with (5), q^2>>log q, and D_i=O(q^2). Then every actual upper event has

    sum_(i in S) a_i(P) >= V(S)/2-o(1) for every S.

The degree upper cap D_i>=-M is compatible with the same bound on singleton allocations. The projected allocations are bounded; therefore all actual upper events lie within a deterministic o(1) neighborhood of P on these high-probability events (alternatively use successively smaller fixed neighborhoods and compactness).

For delta>0 let P_delta consist of the allocations in P with every proper nonempty subset inequality having slack at least delta. It is invariant under the edge-array symmetry group. For sufficiently small delta it has positive relative measure when k>=2; for k=1 set P_delta=P. As delta decreases to zero its measure and weighted integral tend to those of P, since the finite collection of proper subset boundary hyperplanes has measure zero. The expected number of upper identities with allocations in a small bounded neighborhood of P but outside P_delta is bounded by (4) using an enclosing continuity set. After normalization by (2), its limsup tends to zero as the neighborhood radius and delta tend to zero. This uses only the marginal estimate, not independence. Together with the degree truncation and caps, it shows that studying allocations in P_delta and then taking delta->0 captures the actual maximum and upper process. In particular one must integrate over P, not the full simplex; infeasible allocations can have nonvanishing marginal expected counts but are eliminated by the simultaneous subset cap.

## 4. Overlap proof by allocation slack

Fix delta>0 and consider good upper identities with allocations in P_delta and shrinking caps (5). For every fixed finite coincidence diagram of r distinct such identities, let v be the number of distinct actual root labels. Sum over their degree unit bins (polynomial in q, since each D_i=O(q^2)). The relative degree estimate gives probability at most

    C n^-v exp(sum_(distinct labels l) D_l+o(q^2))

for these bins, with the O(1) bin uncertainty harmless. Conditional on the union endpoint rows and good table, every nonzero edge coordinate of every event is within eps_q q of q times its signed coefficient. If two occurrences of the same actual edge coordinate have different coefficients, their cap intervals are disjoint for all sufficiently large q, since the array is fixed. Otherwise retain just its first coefficient. Write C_ret for the retained signed array. Conditional Chernoff at q C_ret gives probability

    <= exp(-q^2 ||C_ret||^2/2+O(eps_q q^2)+o(1)).

There are only finitely many coordinates for fixed r. Count O(n^v) actual labels; their n^-v degree factor cancels. It remains to compare the exponent sum D_l/q^2 with ||C_ret||^2/2.

Order distinct events arbitrarily. For an event a let S be its root subset already introduced by earlier events. Its newly contributed degree sum divided by q^2 is its full deficit sum minus the deficit on S, divided by q^2. The full sum is sigma^2/2+O(eps_q), and for proper nonempty S the allocation condition gives

    sum_(i in S) D_i/q^2 >= V(S)/2+delta-O(eps_q).

The newly retained edge squared norm is at least sigma^2-V(S), since every lost actual edge coordinate has all its support labels in S. Therefore the net exponent increment (new degree sum divided by q^2 minus half new edge norm squared) is <=-delta+O(eps_q) for every proper nonempty overlap. For an empty overlap it is O(eps_q). For a full overlap no new degree label is added, so the increment is nonpositive, with a fixed strict negative gap if any nonzero new edge coordinate is retained.

If any proper overlap or strictly new edge at a full overlap occurs, the total exponent after counting labels is <=-c_delta q^2+o(q^2). Summing polynomially many bins gives o(1). Otherwise only empty/full overlaps occur and all full overlaps retain no new edge coordinate. At the earliest full overlap b, all previous event label sets are pairwise disjoint. Every supported edge coordinate of b already occurs in a previous event and so its support is contained in the intersection of b's label set with that previous event's label set. By connectedness of b's support hypergraph, its label set cannot be split among more than one previous event in this manner. It must equal one previous k-label set. On all its supported edge coordinates the coefficients agree by the shrinking cap consistency. Both edge arrays have the same total squared norm sigma^2; hence there are no extra nonzero coefficients in the earlier array, and they are identical. This is the same deduplicated identity, a contradiction. This reasoning also covers k=1. Thus every accidental overlap of distinct good identities has vanishing total contribution.

For disjoint identities, Section 2 gives the relative product probabilities with the allocation restriction P_delta and marks; cap failures are relatively negligible. Their label count is asymptotic to n^(kr)/g^r for r events (or equivalently divide each ordered count by g). Formula (2) makes the factorial limit for a fixed upper threshold y equal to the powers of

    exp(-y) * V_(rho,delta)/V_rho,

where V_(rho,delta) is the same weighted integral over P_delta. Bonferroni for zero counts, and subdivision of upper score windows and mark continuity sets, prove the marked Poisson limit for good events. For E_0 or internal-edge restrictions insert the corresponding bounded indicators in the same factorial sums: the disjoint probability factors proved in Section 2 give the independent common normal and the Bernoulli orientation-filter probability, and overlap bounds remain valid. Finally let delta->0, using Section 3 to exclude omitted upper events with arbitrarily small probability. This proves (3) and all marks. The finite hyperplane allocation volume, its logarithmic power q^(2(k-1)), and the nonsingleton small-ball factor (tq)^(-d'/2) are all necessary in the center.

## 5. Scope and examples

For k=1, d'=0, g=1, P={sigma^2/2}; the center reduces to x_n=q sigma^2/2-rho_n sigma^4/(4q), and the degree allocation is deterministic. At rho=0 and k>=2 with only one full-support edge coefficient, P is the full simplex of total sigma^2/2, with volume (sigma^2/2)^(k-1)/(k-1)!. For a general connected support P may be a proper subpolytope, even if the edge array is strongly unbalanced. For example k=2, with singleton supported squared weights v_1,v_2 and crossing total v_12>0, the feasible interval is a_1 in [v_1/2,(v_1+v_12)/2], a_2=sigma^2/2-a_1. Its unweighted volume is v_12/2, not sigma^2/2.

The fine theorem covers q=o(U^(2/5)) and the q~constant*U^(2/5) allocation-penalty crossover. For q>>U^(2/5) the quadratic allocation weight concentrates, and centering must retain further saddle corrections; this is not proved here. Disconnected support gives a lower-dimensional feasible allocation set and requires a different component-coupling argument. These are candidate analytical results pending independent review; no separate original-problem-count change.
