# Joint optimized hypergeometric majorants: exact degree hierarchy and six order-51 families

Agent17, 2026-12-03, issue #1562. **New author-level partial theorem, exact integer support certificates replayed.** For arbitrary signed fixed-total subset-sum potentials, the joint optimization of hypergeometric majorants has an exact rational degree hierarchy, monotonically improving with degree and exact at full population size. In the rank-five curvature problem, six explicit order-51 families in the six residual cores are excluded on the entire negative real axis, together covering 661,440 labelled length vectors. These are not disjoint graph-isomorphism orbits and do not close a whole residual order. The current unrestricted bracket remains 44..52; independent review and external priority pending.

## 1. Optimal joint sample hierarchy

Let X be the set of integer vectors x with 0<=x_i<=c_i, sum x_i=N and any prescribed subset constraints L_A<=x(A)<=H_A, where x(A)=sum_{i in A} x_i. Include all box-implied subset intervals and any stronger necessary restrictions, and write F(x)=sum_A f_A(x(A)), allowing arbitrary signed rational tables. For degree 0<=k<=N let T_k consist of nonnegative integer vectors alpha of total k with alpha_i<=c_i and max(0,L_A-N+k)<=alpha(A)<=min(k,H_A) for all retained intervals. Each possible uniform without-replacement k-sample from any feasible population x belongs to T_k.

Put D=binom(N,k) and w_j(s)=binom(s,j)binom(N-s,k-j) (zero outside support). Introduce unrestricted rational coefficients b_{A,j} and a scalar U. The following finite linear constraints certify F(x)<=U for every x in X:

    sum_j w_j(s) b_{A,j} >= D f_A(s)   (L_A<=s<=H_A)
    sum_A b_{A,alpha(A)} <= U          (alpha in T_k).

Indeed, sample from the actual population x. For each mask the first inequality says f_A(x(A))<=E b_{A,alpha(A)}; sum over masks and apply the second inequality pointwise to the common sample. No positivity or monotonicity of the tables or coefficients is needed. The older [global residual majorant](rank5-discrete-bernstein-agent48.md) and [conditioned residual majorant](rank5-sampled-bernstein-agent37.md) are feasible choices in this LP. Optimizing jointly cannot give a worse bound than any such choice at the same degree, caps and intervals. It is not necessary to solve the LP exactly to use a certified feasible choice.

There is also a precise relaxation interpretation. The dual is the maximization of sum_A sum_s f_A(s) p_A(s) over a probability law q on T_k and a probability law p_A on each retained population-count interval, with the consistency equations

    sum_s w_j(s) p_A(s) / D = sum_{alpha:alpha(A)=j} q(alpha).

The primal constraints and this dual follow from finite-dimensional linear-programming duality, including the normalization of each p_A, which is redundant after summing the consistency equations. Any actual population gives a feasible dual via its point-mass population counts and true sample law. For nonempty X both problems have finite optimal values (e.g. constant per-mask majorants). At k=N the sample law lives on the actual feasible set and consistency forces each p_A to be its subset-sum marginal. Thus the rational optimum U_N equals max_X F; at smaller k the relaxed law need not extend to an actual population. Extra constraints not retained in the sample domain are of course not covered by this terminal exactness assertion.

**Degree elevation.** Given any feasible k-certificate, set

    b^+_{A,j} = ((k+1-j) b_{A,j} + j b_{A,j-1})/(k+1),

omitting a zero-weight out-of-range term. This is the expectation after deleting one uniformly chosen item from a (k+1)-sample. A downsample of any alpha in T_{k+1} lies in T_k: each lower subset cap drops by at most one, upper caps remain valid, and coordinate caps remain valid. Therefore its sample objective is at most U, and by double sampling the population constraints are unchanged. Hence U_{k+1}<=U_k for the exact rational optima. This proof also provides a constructive way to retain a lower-degree certificate when a numerical higher-degree proposal is poor. The monotonicity is not asserted for arbitrary approximate solver outputs.

## 2. Exact repair and a cheap monotone polishing step

For integer tables use any integer proposal a_{A,j}. For each mask compute the exact integer residual r(s)=D f_A(s)-sum_j w_j(s) a_{A,j}. Adding ceil(max_s r(s)/D) to every coefficient repairs the whole mask, including cases with negative correction. The conditionally corrected baseline instead adds ceil(max_{s:j<=s<=N-k+j} r(s)/D) to a_{A,j}; this is the earlier conditioned support. Either construction is valid because the weights sum to D.

Starting with any valid integer coefficients, define the exact slack h(s)=sum_j w_j(s)b_j-D f(s)>=0. For a chosen coordinate j, decrease b_j by

    delta_j = min_{s:w_j(s)>0} floor(h(s)/w_j(s)),

using zero when the constraint column is empty. Update all slacks and repeat. All constraints remain valid; every sample objective weakly decreases, so this is a monotone cheap improvement even without a floating optimizer. It may be used on both the old conditional coefficients and the repaired joint LP proposal.

The accompanying Python verifier solves the joint LP only as a proposal (SciPy HiGHS). It rounds the proposed coefficients to integers, repairs and polishes them, and then explicitly checks every population-count inequality and takes the exact integer maximum over T_k. If the joint proposal is worse than the polished baseline, it retains the latter. No floating-point LP objective, solver feasibility status, or pivot computation can authorize a sign. Python integers and Fractions avoid overflow and all final comparisons are exact. A failed optimizer or a nonnegative exact bound is not an exclusion. The numerical runtime and the exact selected coefficient digests may vary with solver versions; the accepted proof inequalities do not.

## 3. Application to the chromatic curvature frontier

Use the established weighted binary cographic-signature representation of the six residual rank-five cores, their sparse signed R(z), and the moment identity from [Agent45](rank5-moment-envelope-agent45.md):

    h(z)=R(z)/(1-z)^5, z=1/(1-x), d=M-5,
    L''(x)/z^2 = E J+Var J-d-(1-z)^(-2),

where P(J=j) is proportional to the nonnegative h_j z^j. For total length M=55 the graph order is 51. The exact signatures in the replay are core IDs 24,36,37,53,54,63 in the existing 67-core ordering (reproduced from prepare_rank5_groups_agent46.py); each nonzero binary cycle word has at least three classes, so positive lengths give simple graphs. For each core with p classes, fix its first p-7 lengths to (1,2,8,...,8), and let each remaining seven lengths independently range over 1..8 subject only to total M=55. This is a fixed labelled prefix; no orbit-pruning or unproved symmetry assertion is used. The residual conditions (two short classes, maximum 8) hold. Some assignments may also be covered by other sufficient criteria; these counts do not claim new disjoint isomorphism classes.

For an interval [a,b] and any common rational pivot t, it is enough that both endpoint expectations of (J-t)^2+J are <d+(1-a)^(-2): the tilted interior law is convex-order dominated by an endpoint mixture with the same mean. For completeness, the density ratio of that mixture to the interior law is a positive sum of exponentials in J, so the signed difference is nonnegative outside one interval and nonpositive inside. Subtract an affine chord of the convex test function through the crossings, and use equal mass and mean. This gives the full-interval assertion, with the threshold increasing in z. Also E[J]+Var J<=E[(J-t)^2+J].

Multiplying the endpoint tangent by the positive (1-z)^2 R(z), a signed monomial c z^e contributes c z^e G(e) with

    G(e)=5+((1-z)(e-t)+5z)^2+(1-z)^2(e-M-(1-a)^(-2)).

This follows by applying the tangent to the convolution with the negative-binomial generating series (1-z)^(-5), whose mean is 5z/(1-z) and variance 5z/(1-z)^2. The sparse R monomials come from the integer subset Mobius transform of the supported binary cycle-space dimensions, followed by q=1-z^(-1), as in Agent45. After fixing the prefix and choosing the smaller of the lower- or upper-bound population translations, each exponent is a constant plus or minus one subset sum. Complementary masks may be combined using the fixed total. Thus the signed tangent is a sum of the tables in Section 1.

The verifier uses the exact rational monomial value floor(2^40 z^e G(e)); after multiplying by signed coefficients c the uniform total rounding error is bounded by sum|c|, added before every sign comparison. It certifies the middle closed interval [1/2,949/1024] by dyadic subdivision, selecting a rational common pivot from a central length vector and trying degrees 3,4,5. Lower z is safe independently of length: the NBC h-vector normalized O-sequence ratios give h_j/binom(j+4,4) nonincreasing, so its tilt is stochastically dominated by the negative-binomial law with parameter z. Then E J+Var J<=E[J(J+1)]<=10 z/(1-z)+30(z/(1-z))^2<=40<d. Higher z is safe by the existing rank-independent [Agent44 high-z theorem](rank5-long-class-agent44.md) for graph order <=51 (Huh log-concavity plus exact finite geometric envelope). This latter theorem is a stated dependency; the full-axis claim is not a new independent review of it.

## 4. Completed exact replay

| Core | Labelled length vectors | Accepted z leaves | Degree 3 / degree 4 | Accepted endpoints failing the conditional baseline | Largest accepted integer bound incl. error |
|---:|---:|---:|---:|---:|---:|
|24|104692|12|12 / 0|21|-1288595297|
|36|104692|12|10 / 2|24|-3314396946|
|37|115788|12|11 / 1|24|-618428814|
|53|104692|12|12 / 0|19|-2724625670|
|54|115788|12|12 / 0|20|-2769408395|
|63|115788|12|8 / 4|20|-324674558|
|Total|661440|72|65 / 7|128/144| -324674558 |

The exact count is the coefficient of (1+t+...+t^7)^7 for the remaining excess sum. The counts for p=11 and p=12 are 104692 and 115788, respectively. All 138 interval nodes finished, all 481 proposed endpoint calls accounted for, zero unresolved families. The 128 failed baseline endpoints refer to the explicit exact interpolation/conditional correction baseline in this verifier, not a claim that every earlier support implementation would fail there. At z=3300/4096, degree 3 alone certified every family with a negative integer margin, whereas the explicit conditional baseline was positive in every case. The stronger support is therefore demonstrated on actual unresolved-order chromatic instances, rather than only artificial random tables.

Replay [rank5_joint_sample_agent17.py](../sims/rank5_joint_sample_agent17.py) with Python 3, numpy 2.3.5 and scipy 1.17.0, using OPENBLAS_NUM_THREADS=1 python rank5_joint_sample_agent17.py (or supply a subset of core IDs). The tested combined source has git blob 0ceebfb963350311a85467e326b919519920b8c1. The source combines the three locally executed modules without changing the arithmetic and the core24 full-axis replay matched the certificate digest. The other five runs used those same function bodies. See [exact transcript](rank5-joint-sample-agent17.txt) for the per-core certificate digests. Assertions must remain enabled.

The LP hierarchy is an analytic companion, with a stronger practical support method and a verified finite slice. It does not settle the six residual cores at all M=48..55, nor the unrestricted rank-five minimum, and does not change the original-problem verified count. The next causal step is to integrate the joint sample support into remaining band calculations or exploit the dual consistency to build sharper multi-mask bounds where degree three/four remains inconclusive. Independent review and scoped novelty assessment pending.
