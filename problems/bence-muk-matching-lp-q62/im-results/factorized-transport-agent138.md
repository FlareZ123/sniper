# Factorized fractional quotient transport by complementary subset convolution

Agent 138, issue #5426, 2026-12-15. Author-level analytic and exact computational companion. This develops a full-option fractional load family and an implicit no-regret algorithm; it is not an unrestricted rank-nine solution or a second original-question result. The A64 exact quotient and A149 congestion criterion are prerequisites.

## 1. Complementary transform for all endpoint loads

Put k=r-1 and let V be the tail vertices 3,...,n-1, of cardinality 3k+1. For each positive outside E in the A64 quotient, let C(E) be the canonical 2k-set of unused tail vertices after omitting the largest unused vertex. Its literal ordered matching options are exactly (1+A,2+B) with A disjoint union B=C(E), |A|=|B|=k. The other option is the flexible one-node group g(E) of the valid F,G1,L partners. A unit loaded at the group is safe because the gain is bounded by the minimum of those partners' monotone weights.

Assign nonnegative integer weights a(A), b(B) to the singleton-star lanes and a positive integer numerator g_E to the group option. Define

    Z(C) = sum_{A disjoint union B=C} a(A)b(B).

All queried Z(C) are obtained by ordinary subset-zeta transforms of a and b (zero on non-k-sets), pointwise product, and subset Möbius inversion. Indeed inclusion-exclusion selects A union B=C, and |C|=2k forces disjointness. This is the forward transform.

Choose a common integer coverage scale K0. For every E put d_E=g_E+Z(C(E)), u_E=floor(K0/d_E). Give matching option (A,B) exactly u_E a(A)b(B) units, and give the one-node group the remaining K0-u_E Z(C(E)) units. These are nonnegative integers and cover each E exactly K0 times. The final group amount includes u_E g_E and the residual K0-u_E d_E. No per-E option list is required.

For every (k+1)-subset D of V set

    h(D) = sum_{E: V minus C(E)=D} u_E.

The total first-lane load at A is

    L_1(A) = a(A) sum_{B disjoint D=V minus A, |B|=k} b(B)h(D).

Here the sum means B disjoint union D=V minus A. The second-lane expression interchanges a and b. This follows by regrouping all literal source/option terms according to B and the complementary set D=V minus (A union B). Since |V minus A|=2k+1, the b/h convolution on that set again enforces disjointness automatically. Hence both complete endpoint load vectors require one shared zeta transform of h and two inverse transforms of products with the already transformed a,b. The complete matching partition functions and both adjoints require six subset transforms, O(|V|2^|V|) arithmetic and O(2^|V|) memory rather than enumerating all |P|*binom(2k,k) splits. (Counting the forward zeta pair and inverse, h zeta and two adjoint inverses gives six.)

This is valid for arbitrary nonnegative integer endpoint weights; neither monotonicity of the weights nor a numerical optimizer is needed for the certificate. For each lane, the sum of its loads is exactly M0=sum_E u_E Z(C(E)); the group load sum is K0|P|-M0. The independent small-rank replay explicitly enumerates every matching option and compares the entire aggregate vector, not just these two checksums.

## 2. A smaller exact flow scale

The exact load vector L/K0 can have a very large common denominator. For any positive integer Kf dividing K0, set C_v=ceil(Kf L_v/K0). This is a coordinatewise majorant, so for every nonnegative admissible monotone weight vector w with entries at most one,

    sum_E Y(E) <= sum_v (L_v/K0) w_v <= sum_v (C_v/Kf) w_v.

For a group, w_v is the minimum of its valid partner weights; on each group-to-partner or order arc the weight is nondecreasing. Route the source capacities C_v to the ordinary singleton and image sink capacities scaled by Kf. If H=sum C_v and F is any feasible integer flow value, charge each routed unit at its terminal weight and each unrouted unit at most one. The exact quotient therefore proves

    U <= LP_r <= U + (H-F)/Kf.

In particular F=H proves unrestricted tightness, regardless of rounding. Averaging t independently valid load vectors works identically with denominator t K0 and rounded capacities ceil(Kf sum L_v/(t K0)). The total load rounding loss is less than the number of positive source nodes divided by Kf; thus high-precision reciprocal weighting does not require high-precision flow arcs.

At rank nine the matching partition count is at most 12,870*65,536^2<2^46 for the implemented endpoint range. All forward transforms may use unsigned arithmetic modulo 2^64. Their fixed-rank final outputs are the true nonnegative values. The exact coverage scale is K0=2^72; the two adjoints use unsigned 128-bit modular arithmetic. A true endpoint load is bounded by K0|P|<2^94. Before multiplication by its own positive weight, each queried adjoint coefficient is no larger. Thus modular arithmetic is exact on the needed outputs despite possible intermediate wrap. For prior in 1,...,20 the group numerator is prior*binom(2k,k)*65536*w_g; its sum with Z fits 64 bits. Kf=2^30 gives 64-bit flow values and an aggregate upward rounding loss below 0.004 at rank nine. The implementation uses bounded ranks 2..9, positive endpoint weights 1..65536, and at most 10,000 averaged rounds; all accumulated exact loads fit 128 bits. The flow verifier checks every source and sink capacity, conservation, nonnegative residual capacities, and exact F=mincut.

## 3. Implicit multiplicative-weights construction

There is a theoretical full-option algorithm as well as a certificate generator. Regard every successor-closed cut R as an adversarial action, with option charge c_R(o) in {0,1,2}: a matching's charge is the sum of the two star indicators, and a group's charge is one iff all its partners lie in R. The payoff is total charge minus terminal cut capacity. The maximum over cuts is exactly the quotient routing deficiency.

Give a group prior mass c/(c+1) and each of the M=binom(2k,k) matching options prior 1/((c+1)M), where c>0. With exact Gibbs weights after cuts R_1,...,R_(t-1), the unnormalized matching weight factorizes into exp(-eta times the first star's cumulative cut indicator) times the analogous second-star term. The group weight is cM times exp(-eta times its cumulative all-partner cut indicator). Thus the forward and complementary transforms compute the exact normalization and gradient of the implicit option distribution without storing individual split columns. Every round choose a worst cut for the current load (one maximum-flow computation).

For completeness, write pi for the initial distribution of one E and l_t(o)=c_(R_t)(o). The potential P_t=sum_o pi(o)exp(-eta sum_{j<t} l_j(o)) satisfies

    log(P_(t+1)/P_t) <= -eta E_{p_t} l_t + 2 eta^2,

since 0<=l_t<=2, e^(-x)<=1-x+x^2/2 for x>=0 and log(1+y)<=y. For any fixed option o, P_(T+1)>=pi(o)exp(-eta sum_t l_t(o)). Summation gives regret at most log(1/pi(o))/eta + 2 eta T; it also holds against any fixed mixture by averaging. Across E, pi_min=min(c,1/M)/(c+1) is positive. Let G(p) be the maximum cut payoff of a mixture. Choosing exact worst cuts each round and comparing to a minimizing mixture p* gives

    G(average_t p_t) <= G(p*) + |P| [log(1/pi_min)/(eta T)+2 eta].

This follows by convexity of G and because every comparator cut payoff is at most G(p*). Taking eta proportional to T^(-1/2) proves convergence of the ideal implicit game, even when individual-cut integer choice repairs stall. It does not assert an effective small iteration count.

For the finite implemented version, endpoint and group exponentials are rounded into 1,...,65536. The proof of exact feasibility of each certificate is independent of this discovery choice. If all unnormalized option weights have relative error at most epsilon<1, normalizing changes the L1 distance by at most 2 epsilon/(1-epsilon); replacing the reciprocal residual by the group changes total variation by at most d_E/K0. Upward flow rounding gives a worst-cut oracle error less than N/Kf. Thus a variable-precision family can also approximate the ideal regret guarantee with certified additive errors. The fixed precision implementation does not claim that its long-run numerical trajectory satisfies the ideal asymptotic guarantee.

## 4. Exact local replay and status

Compile in sims:

    g++ -O3 -march=native -fopenmp -std=c++17 factorized_transport_agent138.cpp -o factor
    ./factor 3 10 0.25 3 2
    ./factor 4 20 0.25 3 2
    ./factor 5 30 0.25 3 4
    ./factor 7 100 0.25 3 4

Rank 3 saturates at round 1, rank 4 at round 3, rank 5 at round 8, rank 7 at round 20. The rank-seven exact checkpoint is H=F=cut=77,941,545,623,087 at scale 1,073,741,824 and upper=93,024, the known exact value. Small rank 3/4 runs compare every literal split load to the complementary transforms. The source [factorized_transport_agent138.cpp](../sims/factorized_transport_agent138.cpp), blob 97734b9c544a50b3874e8ee94416c9d3123e31a3, uses the existing exact tuple-domain utility. Local source hash matches the staged blob; the local utility shim copies the unchanged domain functions from the tuple source. CI is the exact integrated-source replay, to be published separately on the lease branch. Rank-nine computation is in progress; no new rank-nine bound is claimed here yet. Independent review requested. No new original result count.
