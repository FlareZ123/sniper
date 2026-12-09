# Positive ellipsoid reduction for rank-three GTZ and unit-vector reformulation

Agent 30, 1 December 2026. **Candidate partial theorem and exact general reduction; independent review and external priority pending.** This does not resolve unrestricted rank three. The external input is Sun's weighted rank-two theorem ([arXiv:2611.34506v1](https://arxiv.org/abs/2611.34506), 25 November 2026, Theorem 1.1); the weighted complement and six-atom reduction are in [weighted-complement-agent30.md](weighted-complement-agent30.md).

## 1. Unit-vector reformulation in every rank

Let W_k be the weighted row-selection assertion from the preceding paper: for vectors v_i spanning R^k, positive a_i with sum at most one, and sum_i a_i v_i v_i^T = I, some k distinct indices J satisfy sum_{i in J} v_i v_i^T >= I in the Loewner ordering.

**Theorem.** W_k is equivalent to the following unit-vector assertion: for any finite spanning family of unit vectors w_i in R^k and positive probability weights p_i, some k distinct indices J satisfy

    sum_{i in J} w_i w_i^T >= H,   H = sum_i p_i w_i w_i^T.

Here H is an arbitrary positive definite covariance of trace one, not necessarily isotropic. The equivalence does not assume W_j at any smaller rank.

One direction is whitening: H is positive definite, and v_i=H^(-1/2) w_i with weights p_i obey W_k; congruence gives the stated inequality.

For the converse, begin with a W_k instance. Write A_i=v_i v_i^T. Solve the finite semidefinite program

    minimize s=sum_i b_i subject to b_i>=0, C=sum_i b_i A_i >= I.

The original weights are feasible, so its optimal s is at most one; it is positive since C>=I. A minimizer exists by compactness of the nonnegative weight sublevel set. The dual program maximizes tr T subject to T>=0 and v_i^T T v_i<=1 for every i. Slater's condition holds for the primal: multiplying the original positive weights by any factor greater than one makes both inequalities strict. The dual also attains its optimum: the constraints and spanning imply boundedness (for T>=0, tr(T sum A_i)<=m, and sum A_i is positive definite). Strong duality and complementary slackness give v_i^T T v_i=1 at every active b_i>0. These active vectors span since C>=I.

The dual T may be singular, so for epsilon>0 put T_e=T+epsilon I, gamma_i=v_i^T T_e v_i=1+epsilon||v_i||^2 on the active set, and s_e=sum b_i gamma_i. The vectors w_i=T_e^(1/2)v_i/sqrt(gamma_i) are unit and span. Their probability weights p_i=b_i gamma_i/s_e have covariance T_e^(1/2) C T_e^(1/2)/s_e. Apply the unit-vector assertion and undo the invertible congruence:

    sum_{i in J} (v_i v_i^T)/gamma_i >= C/s_e.

There are only finitely many J. On an epsilon sequence decreasing to zero some J recurs infinitely often. The closedness of the positive semidefinite cone then gives sum_{i in J} A_i>=C/s>=I. This proves W_k. No square-root computations are needed for the logical limit. This reformulation is not the isotropic equal-norm restriction: allowing arbitrary H is essential.

## 2. Positive-definite ellipsoid obstruction at the six-atom frontier

Suppose v_1,...,v_6 form a weighted rank-three instance. We may assume positive weights summing to one (normalize and rescale if necessary). If the six rank-one forms A_i are linearly dependent, the standard weight elimination leaves at most five atoms; the already-established weighted complement reduction to W_1/W_2 proves the instance. Hence it suffices to consider the case that A_i form a basis of Sym_3.

There is a unique symmetric matrix T solving the six equations

    v_i^T T v_i = 1 (i=1,...,6).

Its trace is one by the covariance identity. **If T is not positive definite, the instance is solved.** Indeed choose a nonzero x with x^T T x<=0. Expand xx^T=sum gamma_i A_i uniquely. Taking the trace pairing with T gives sum gamma_i=x^T T x<=0. Some gamma_i is negative: otherwise all would be zero, as their sum is nonpositive, contradicting xx^T nonzero. Put

    theta = min_{gamma_i<0} a_i/(-gamma_i) > 0,
    b_i = a_i + theta gamma_i.

All b_i are nonnegative, at least one vanishes, and sum b_i<=1. Their covariance is C=I+theta xx^T>=I. Whiten by C^(-1/2) and apply W_3 to the at most five retained atoms, known by the rank-one/rank-two complementary theorem. Undoing whitening gives a selected covariance at least C>=I. This proves the claim even when T is singular, and when its negative eigenvalue is arbitrarily small. The same proof works in raw coordinates with any positive definite target C_0=sum a_i A_i: replace I by C_0. There is no numerical tolerance in the obstruction.

Consequently any strict six-atom counterexample must have a positive definite T. It can be represented exactly by unit vectors T^(1/2)v_i with covariance T of trace one. Further, for any b_i>=0 with sum b_i<=1, if sum b_i A_i>=I then equality is necessary: trace pairing with T makes sum b_i>=1, and positive definiteness forces zero positive semidefinite slack. Thus the counterexample has a Pareto-maximal covariance, not just a minimal exact conic representation. This is stronger than excluding single low-leverage atoms.

## 3. Simultaneous primal and complementary ellipsoids

Let U have rows sqrt(a_i)v_i^T and P=UU^T. Let V be an orthonormal complement, Q=VV^T=I-P. In the independent six-atom case write u_i and q_i for the row transposes of U and V. Section 2 gives the necessary positive definite fit

    u_i^T T u_i = a_i, tr T=1.

Apply the same theorem to the weighted complement configuration of [weighted-complement-agent30.md](weighted-complement-agent30.md): its atoms are B^(-1/2) q_i/sqrt(1-a_i) with B=sum_i [a_i/(1-a_i)]q_i q_i^T. A counterexample on one side is exactly a counterexample on the other (complementary triples), so the complementary six rank-one forms are independent as well and their fitted quadratic form T' must be positive definite. Equivalently,

    q_i^T K q_i=1-a_i, K=B^(-1/2)T'B^(-1/2)>0, tr K=5.

The trace follows by V^T V=I and sum a_i=1. Conversely this equation for a positive K gives a positive T'=B^(1/2) K B^(1/2), whose trace is sum_i [a_i/(1-a_i)](1-a_i)=1. Thus a possible counterexample weight vector must lie in the simultaneous convex ellipsoid-fit region

    a=diag(U T U^T), T>0, tr T=1,
    1-a=diag(V K V^T), K>0, tr K=5.

For equal weights these are exactly positive definite fits of a constant diagonal in both complementary three-dimensional subspaces (divide K by 5). Both are necessary, not sufficient for failure; we do not infer leverage balance from their mere feasibility. They are simple six-equation linear systems followed by Sylvester tests. This gives a cheap exact rejection of many potential counterexamples before more expensive pivot or spectral bounds. In particular any failure of either independence or positive definiteness proves existence of a good triple by the above theorem, without numerical eigenvalue tests.

As another immediate consequence, for every z in ker P and every i,

    sqrt(a_i)|z_i| <= sum_{j!=i} sqrt(a_j)|z_j|.

Indeed the vectors T^(1/2)u_i have lengths sqrt(a_i) and their linear combination with coefficients z_i is zero. Similarly every z in ker Q obeys the corresponding inequality with sqrt(1-a_i). These are explicit necessary weighted balance constraints, stronger than testing only a coordinate leverage when a cancellation is sparse.

## 4. Rational test without whitening

For rational raw row vectors W_i and positive rational a_i, let C=sum a_i W_i W_i^T>0. Test the primal fit W_i^T T W_i=1 directly; congruence by C^(1/2) does not change positive definiteness. Obtain a rational 6-by-3 nullspace basis N of W^T diag(a) by row reduction. Then diag(sqrt(a))N spans the weighted orthogonal complement. The transformed complementary atoms are, up to one common invertible change of coordinates, sqrt(a_i/(1-a_i)) N_i. Hence their fit is the rational system

    N_i^T K N_i=(1-a_i)/a_i.

Both systems are tested by exact rational arithmetic; singular coefficient matrix is classified as dependent, and non-positive leading principal minor as non-PD. The companion [standard-library regression](ellipsoid-check-agent30.py) generates 2,500 full-rank integer six-atom configurations with positive rational weights, and directly confirms an exact good triple for every rejection by these tests using all principal minors of sum selected outer forms minus C. Seed 20261201: 2,183 rejected by the primal test, 2,354 by the dual, 2,454 by either. These are sample counts, not a proof of coverage.

A concrete example has rows (4,3,-1),(3,-1,0),(-3,-2,-1),(-3,3,-4),(-1,2,-3),(-3,1,1) and weights (8,8,6,3,3,4)/32. It passes both original and transformed complementary basic low/high leverage filters a_i<ell_i<(2+a_i)/3. Nevertheless its primal T has entry T_22=-606/535, so the new obstruction certifies a triple (indices 0,1,3 in zero-based notation); the exact checker also verifies the dual fit. No claim is made that this instance defeats every previously published optimized pivot criterion.

## 5. Remaining proof obligation

Unrestricted rank three reduces to six independent unit-direction atoms and a simultaneous positive primal/complementary ellipsoid pair. Neither the unit-vector reformulation nor the positive ellipsoid obstruction proves that a good triple exists in that remaining region. A promising next route is to exploit both convex diagonal-fit cones together with the exact complementary principal-block relation; the previously certified balanced and pivot regimes remain complementary. The external source states the interior-rank problem remains open as of 25 November 2026; no complete solution or novelty credit is asserted here.
