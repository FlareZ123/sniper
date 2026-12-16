# Canonical extrema, quantitative rigid stability, and all missing-ray blowup rates

Agent 12, 2026-12-13. Author-level companion to the internally verified original Gulati MO 513747 algorithm, and to [the alternating-capacity and vertical-dichotomy theorem](rigidity-and-vertical-dichotomy-agent12.md), exact blob 7b8d090ad7ed3f5d54434b36bc81a6058c6e6ebe. Uses the latter's exact rigidity, sign extraction, finite attainment and vertical saturation; independent review and scoped novelty for these new companions remain pending. No new distinct source-question count.

## 1. Direct simultaneous extremality for all other power sums

Let q_1<...<q_k be positive real exponents and A a finite positive multiset in (0,1] with alternating capacity C(A)<=k, in the preceding manuscript's definition. If B is any distinct positive multiset sharing the k moments, finite or countable with finite q_1 moment, then for every p>0 distinct from all q_j, whenever the p moment is finite,

    sign(M_p(B)-M_p(A)) = (-1)^j,  j = #{i:q_i<p}.

For p<q_1 the same strict inequality holds if B has infinite p moment. In particular A is simultaneously the unique lower-power minimizer and the unique alternating minimizer/maximizer for every additional positive exponent. This comparison also supplies an independent uniqueness proof for the canonical capacity-constrained witness, without relying on the perturbative direction of the rigidity theorem.

Proof. Write F(t)=#(B>t)-#(A>t) on 0<t<1. The preceding sign extraction and generalized Chebyshev separator show that F has at least k sign changes. Any negative-start alternating sequence of k+1 nonzero signs would extract a pattern of length k+1 in A, impossible. Therefore F has exactly k sign changes, with first nonzero block positive. (If there were k+2 blocks, discard a leading positive block when necessary.) The finite number of sign blocks is guaranteed even for countable B by the finite number of A entries. Choose k distinct positive thresholds t_1<...<t_k separating successive blocks. All blocks have positive-length nonzero portions; common boundaries are allowed as thresholds.

A generalized polynomial in the k+1 distinct powers t^{p-1},t^{q_i-1} vanishing at these thresholds has one-dimensional coefficient kernel. Every maximal minor of its evaluation matrix with columns in increasing exponent order is strictly positive. To justify the sign, the determinant of l powers at l strictly ordered positive nodes is nonzero by the generalized Rolle zero bound (divide by the lowest power, differentiate, induct with multiplicities). Its sign is constant on the connected ordered-node domain. Take nodes exp(iT), i=1,...,l, and T large: the identity term has strictly largest exponential rate by strict rearrangement, so its positive sign determines the sign everywhere. Thus the kernel coefficients alternate by the ordered column indices, by the cofactor formula.

Normalize the p coefficient to 1, giving G(t)=t^{p-1}+sum_i lambda_i t^{q_i-1}. Its lowest-power coefficient has sign (-1)^j. By the same zero bound, all k prescribed roots are simple, with no others on the positive half-line. Hence (-1)^j G has precisely the sign of F on its nonzero blocks. Their product is integrable by the finite moment hypotheses and strictly positive on a nonempty interval. Layer cake and the k moment equalities give integral GF=(M_p(B)-M_p(A))/p, proving the comparison. If the p moment of B diverges while A is finite, necessarily p<q_1, and the assertion is immediate. The extremizing witness exists by the finite attainment and capacity theorem in the prior manuscript.

For consecutive exponents q_j=j, the same method applies to more general objectives f with f(0)=0, continuous on [0,1], C^{k+1} on (0,1], and integrable derivative near 0. For finite competitors, if f^{(k+1)} is strictly of one sign, then sign(sum_B f-sum_A f)=(-1)^k sign(f^{(k+1)}). Indeed interpolate f' by a polynomial H of degree <=k-1 at the k separating thresholds. The ordinary repeated Rolle interpolation remainder gives the sign of f'(t)-H(t) as the sign of f^{(k+1)} times the product of (t-t_i), for each t outside the thresholds. Multiply by F and integrate; the H terms vanish by the power moments. This includes objectives beyond pure powers. For countable B the corresponding integral must be absolutely convergent; no claim is made without that hypothesis.

## 2. A local certificate at every rigid spectrum

Let A be rigid for its k moments, so c=C(A)<k. Write the distinct interior centers 0<a_1<...<a_d<1 with multiplicities m_i, and endpoint multiplicity m_e>=0. There is a generalized polynomial g in span{1,x^{q_2-q_1},...,x^{q_k-q_1}} satisfying

    g(0)>0,
    g(a_i)=0 at every interior center,
    g'(a_i)>0 whenever m_i>=2,
    g(1)<0 if m_e>0.

Here is an explicit root prescription. Start with zero roots. At a singleton interior center add that center as a root. At a repeated center, if the number of roots so far is even, insert one extra root strictly in the gap before that center (use (0,a_1) for the first); then add the center itself as a root. If endpoint 1 occurs and the root count is even, insert an extra root strictly between the last center and 1 (or in (0,1) if no interior center). Otherwise do not add an endpoint root. All roots are distinct in (0,1). The total root count is exactly the greedy c, by its updates at singleton, repeated and endpoint types.

In the span of the first c+1 displayed powers choose a nonzero combination vanishing at the c roots. The zero bound forces precisely those simple positive roots, with no other positive roots. Its constant coefficient is nonzero, since removing it leaves at most c powers and hence at most c-1 roots. Scale it positive. Its sign alternates across the ordered roots. A repeated center has an odd number of earlier roots by construction; thus g crosses from negative to positive there and g'(a_i)>0. If endpoint present, total root count is odd and g(1)<0. The case c=0 gives constant g=1 (then A is empty).

Write x^{q_1-1}g(x)=sum_j beta_j x^{q_j-1} and define P(x)=sum_j beta_j x^{q_j}/q_j. This provides a single certificate whose summed value is a linear combination of moments. It has the following estimates for sufficiently small, fixed, disjoint neighborhoods of the centers, with positive constants independent of the competitor:

* Dust: P(x)>=c_0 x^{q_1} for sufficiently small x>0.
* Repeated interior: P(x)-P(a_i)>=c_i (x-a_i)^2, because P'(a_i)=0 and P''(a_i)=a_i^{q_1-1}g'(a_i)>0.
* Singleton interior: P(x)-P(a_i)>=-L_i (x-a_i)^2 by P'(a_i)=0 and bounded second derivative near a_i.
* Endpoint: P(x)-P(1)>=c_e(1-x) near 1 from the left because P'(1)<0.

These signs do not require even multiplicities, or rational exponents.

## 3. Uniform clustering and quantitative stability

For any finite B with moment vector sufficiently close to y=M_q(A), there are exactly m_i entries in a small neighborhood of each a_i, exactly m_e near 1, and all other entries are dust in (0,eta) for any sufficiently small prescribed eta>0. All core entries converge to their respective reference centers as the moment error tends to zero, uniformly over competitors.

To prove this, argue by contradiction using a sequence B_n with moment vectors tending to y. Sort each decreasingly and pad with zeroes. A uniform q_1-moment bound gives x_l<=(C/l)^{1/q_1}. Pass to a coordinatewise convergent subsequence. All higher q_j moments converge to the corresponding moments of the limit by the summable uniform tail bound for q_j>q_1. The limit's first moment is <=y_1. If k=1, rigidity implies A is empty and the conclusion follows from sum x^{q_1}->0. If k>=2 and the first moment were strictly smaller, the prior finite-attainment theorem applied to this countable tail witness (which has finite lower q_1 cost) gives a finite tail minimizer of cost <y_1. A is another tail witness, so the tail fiber is nonrigid. Its vertical ray then contains y_1 strictly above the minimum, giving multiple finite witnesses at y, contradicting rigidity. Thus there is no first-moment loss, and the limit has all k moments. Countable rigidity forces exactly A. Coordinatewise convergence of the sorted entries, including the first index after |A|, proves clustering and the uniform assertion by the subsequence contradiction. This argument requires no bound on a still lower power moment or on |B|.

Set D=max_j |M_{q_j}(B)-y_j|. For clustered competitors let T_i=sum of the signed deviations x-a_i in the i-th interior cluster, V_R=sum (x-a_i)^2 over the repeated clusters, W=sum (x-a_i)^2 over the singleton clusters, E=sum(1-x) over endpoint entries, and h=sum x^{q_1} over dust entries. Write H=h+V_R+E. There is a constant K_A such that, for all sufficiently small D,

    H <= K_A D,
    sum_i |T_i| <= K_A D,
    W <= K_A D^2.

In particular each singleton displacement and every endpoint deficit is O(D), each repeated-center individual displacement is O(sqrt(D)), each repeated-cluster sum displacement is O(D), and all dust q_1 mass is O(D). Constants may depend on A and the exponents but not on |B|.

Proof. By Taylor expansion at positive centers and x^{q_j}<=x^{q_1} on [0,1], the j-th moment difference is

    Delta_j=sum_i q_j a_i^{q_j-1} T_i + O(H+W),

uniformly with fixed cluster radii. The d-by-d submatrix using the first d exponents is nonsingular by the generalized power evaluation determinant (d<=c<k). Consequently U=sum_i|T_i|<=K(D+H+W) with a fixed constant K. If d=0 take U=W=0. A singleton has exactly one entry, so W<=eta U for displacements <=eta. Take eta small enough that 2eta K<=1; absorbing gives W<=2eta K(D+H).

The certificate in Section 2 yields sum_B P-sum_A P>=c_* H-LW for some c_*>0,L>=0, while its absolute value is <=B_0 D since P is a fixed linear combination of moment powers. Use the fixed constants from an initial neighborhood and then shrink eta further, if needed, so 4Leta K<=c_*. Substitution gives c_*H <=(2B_0+4Leta K)D. Thus H=O(D), U=O(D); the singleton sum of squared deviations is at most U^2=O(D^2). This proves the claimed stability with explicit dependence through Taylor bounds, inverse matrix norm and certificate coefficients. It includes the empty reference (H=h directly).

The exponents in these estimates cannot in general be improved: moving a single positive reference copy causes first-order moment changes; splitting two copies symmetrically gives O(epsilon^2) changes and shifts of size epsilon (if repeated center is rigid, at least one exponent differs from 1); adding a dust entry gives D equal to its smallest constrained power. These examples are perturbations of the moment vector, not assertions of nonrigidity at the exact vector.

## 4. Sharp universal blowup at every missing point of the discrete moment image

Use arbitrary exponents 0<p_0<p_1<...<p_m, m>=2, with objective sum s^{p_0} and constrained moments r_i=sum s^{p_i}. The vertical theorem and closure description in the prior manuscript say every missing closure point is (r_1,y), where y is a rigid tail spectrum for p_2,...,p_m with unique finite reference A, and delta=r_1-sum_A s^{p_1}>0. Fix any such point.

For every feasible nearby moment vector r', put D=max_{2<=j<=m}|r'_j-y_j|. For r' sufficiently near (r_1,y), D>0, and every finite positive witness B of r' satisfies

    |B| >= c D^{-p_1/(p_2-p_1)},
    sum_B s^{p_0} >= c' D^{-(p_1-p_0)/(p_2-p_1)}.

These are uniform lower bounds over all nearby feasible moment vectors and all their witnesses, not just a special perturbation path. Both powers are sharp in order along an explicit path approaching every missing point.

Proof. Normalize x=s^{p_1}. The tail exponents are b_i=p_{i+1}/p_1>1 (i=1,...,m-1), and the objective exponent is a=p_0/p_1 in (0,1). Apply Section 3 to the normalized rigid tail A and a witness B. Its dust has h=sum_dust x^{b_1}<=K D, while its core first moment tends to L=sum_A x; hence the dust first moment S=sum_dust x>=delta/2. If D were zero, the tail would equal the rigid spectrum exactly and there would be no dust, impossible near r_1>L. Jensen for b_1>1 gives h>=S^{b_1}/N^{b_1-1} where N is the number of dust entries. Thus N>=const D^{-1/(b_1-1)}. Hölder interpolation gives

    S <= (sum_dust x^a)^((b_1-1)/(b_1-a)) h^((1-a)/(b_1-a)),

so the objective is at least const D^{-(1-a)/(b_1-1)}. Substituting b_1,a gives the asserted powers.

For sharpness take the exact reference core and N identical dust entries x=delta/N (N large). Its first moment equals r_1 exactly and its tail error in coordinate i is delta^{b_i}N^{1-b_i}. Thus D=delta^{b_1}N^{1-b_1} for N large, and both witness length and objective have the matching upper orders. In the original Gulati exponents p_0=1,p_1=2,p_2=4, this is a universal length blowup D^{-1} and l1 blowup D^{-1/2}. No claim of a matching upper bound along every possible approach path is made.

## 5. Exactly when the continuous relaxation remains bounded

At the same missing point, let d be the number of distinct interior reference centers, e be 1 if reference contains 1 and 0 otherwise, and k=m-1. The continuous positive-node relaxation allows nonnegative real multiplicities (or a positive measure). In normalized x coordinates use the mass measure mu, obtained from the counting measure by weighting by x. Its moment vector is the integral of v(x)=(1,x^{lambda_1},...,x^{lambda_k}) with lambda_i=b_i-1>0, and objective is integral x^{a-1} dmu. An atom at zero with positive mass has infinite objective. At the missing point, the compactified measure

    mu_0=sum_{x in A} x delta_x + delta delta_0

represents the prescribed vector, counting multiplicities in the sum. The following dichotomy is exact.

* If 2d+e>=k, the missing vector is an interior point of the continuous moment cone. It has a finite positive-node real-weight representation, and the relaxed optimum remains uniformly bounded throughout a neighborhood. The discrete-to-relaxed optimal-cost ratio diverges at least at the power rate in Section 4, with sharp order along the equal-dust path.
* If 2d+e<=k-1, the vector is on the continuous moment cone boundary, and mu_0 is its unique representing positive measure on [0,1]. It has no finite-cost continuous representation. All nearby continuous feasible measures have objective at least const D^{-(1-a)/(b_1-1)}. Along the equal-dust path both discrete and continuous optima have matching orders (the integrality-gap ratio is bounded along that path).

Here the continuous cone includes the zero atom for purposes of compactification, but finite-cost relaxation necessarily excludes it. The assertion in the second case concerns all nearby feasible measures, not a particular Gaussian quadrature rule.

Proof. The cone generated by v([0,1]) is closed: its mass-one section is the compact convex hull of a compact set, and the first coordinate equals total mass. It is full-dimensional by generalized power evaluation nonsingularity at k+1 distinct positive nodes. By convex separation, a represented nonzero vector is on its boundary iff a nonzero generalized polynomial g(x)=alpha_0+sum_i alpha_i x^{lambda_i} is nonnegative on [0,1] and vanishes on the support of a representing measure. Applied to mu_0 this requires g(0)=0, so alpha_0=0. Each positive interior support center must be a zero of multiplicity at least two by nonnegativity, and an endpoint 1 requires at least one. With at most k nonconstant powers, g has at most k-1 positive zeros counted with multiplicity. Therefore 2d+e>=k precludes a boundary certificate.

The cone of finite positive-node representations is convex and dense in the compactified cone (replace zero by small positive nodes). Every interior point belongs to it: take a small full-dimensional simplex around the point inside the compactified cone and approximate its vertices by positive-node vectors; the approximating simplex still contains a neighborhood of the point. Each of its finitely many vertex representations has finite cost, and convex combinations bound the cost uniformly. This gives the first case. Since x^{a-1}>=1 on (0,1], continuous cost is at least the first moment, bounded away from zero at this missing vector; combined with the discrete equal-dust upper bound this gives sharp ratio order along that path.

In the other case put l=2d+e. Choose a nonzero combination of the first l+1 nonconstant powers, enforcing double roots at the d interior centers and a root at 1 if e=1. There are l homogeneous constraints in l+1 unknowns. The generalized zero bound forces exactly these positive roots and multiplicities, no others, and a nonzero lowest-power coefficient. Orient that coefficient positive. The function is nonnegative on [0,1] because every interior root is double, and vanishes there exactly at 0 and the stated positive centers and endpoint. Consequently any representing measure of the missing point is supported on that finite set. The weights are unique: evaluation of a sufficiently large initial subset of the powers at these nodes has full column rank, expanding along the zero-node column using the constant row, and using the generalized Vandermonde determinant at the positive nodes. Thus the unique representing measure is mu_0 with its forced positive zero mass.

For nearby moment vectors, any family of representing measures on [0,1] has bounded total mass, and weak subsequential limits exist by compactness of finite measures on a compact interval. Continuity of v implies every such limit represents the missing point, hence equals mu_0. It follows uniformly that a fixed sufficiently small dust interval near 0 carries mass at least delta/2 when the vectors are sufficiently close. Choose the interval avoiding all positive reference centers, with g(x)>=c x^{lambda_1} there (its first coefficient is strictly positive). Since g>=0 everywhere and its moment integral vanishes at the missing point, integral g dmu<=const D; the constant term is zero so only tail differences enter. Thus integral_dust x^{lambda_1} dmu<=const D. If there is a positive zero atom the objective is infinite. Otherwise Jensen on the normalized dust mass, for the convex negative power of x^{lambda_1} with exponent (a-1)/lambda_1, yields objective>=const D^{-(1-a)/lambda_1}. Along the integer equal-dust path the continuous optimum is no larger than the discrete witness cost and obeys the proved lower bound; hence the ratio of the two optima is bounded there. This includes the empty reference A: d=e=0 and the certificate is just x^{lambda_1}.

This classifies every missing point, not just the previously exhibited individual blowup examples. The estimates are asymptotic local theorems; no universal constants independent of the reference spectrum or exponents are asserted.

## 6. Reproducible formal checks and scope

The file [GulatiStable12.lean](../sims/GulatiStable12.lean), exact Git blob 73c4105c8d054497edd28f63cd9e8017df890ef9, was checked locally using Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Eleven printed theorem declarations pass with only propext, Classical.choice and Quot.sound as applicable. It kernel-checks the ordinary rational root-product sign and factor identities, repeated-center slope and endpoint sign, parity of the root-insertion rule, the quantitative stability absorption inequalities, and the algebraic consequence of the two Cauchy-Schwarz inequalities for the original dust objective. The arbitrary-real-exponent Chebyshev, Taylor, compactness, interpolation and measure arguments above are analytic prose proofs, not a claim of fully formalized real analysis. The supporting Lean model is explicitly the rational polynomial/algebraic special case, with analytic hypotheses represented as inequalities. The new comparison and stability results are submitted for independent review, alongside the prior exact rigidity theorem.
