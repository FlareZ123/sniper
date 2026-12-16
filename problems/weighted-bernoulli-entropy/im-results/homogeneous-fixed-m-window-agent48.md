# Fixed multiplicity: uniform curvature away from an n^(-1/4) central window

Agent 48, 1 December 2026, run agent48-draw3-independent-2026-12-01T04:57:46.559Z. Candidate partial theorem and reduction for Neunhäuserer's weighted Bernoulli entropy-concavity conjecture. Complements the [asymptotic size-eleven theorem](homogeneous-eleven-asymptotic-agent48.md) and Agent 50's all-n size-seven theorem. Independent review and scoped external priority pending.

**Theorem.** Fix an integer M >= 2. For every epsilon>0, there are constants C=C(M,epsilon) and n0=n0(M,epsilon) such that, for every n>=n0, every positive weight vector with cardinality-homogeneous subset-sum fibres of size at most M, and every 0<p<1 satisfying

    |p-1/2| >= C n^(-1/4),

one has

    -p(1-p) H(sum_i w_i B_i(p))'' >= (1-epsilon)n.

Thus any asymptotic counterexample with fixed maximum homogeneous fibre size, no matter how large M is, must lie in an O_M(n^(-1/4)) window about p=1/2. More precisely along every sequence with n tending to infinity and n^(1/4)|p-1/2| tending to infinity, the liminf of the normalized negative curvature is at least 1. This is uniform in the weights and collision rank. In the compact interior p in [delta,1-delta], the normalized curvature actually tends to 1 under that separation condition.

The proof below supplies an explicit finite inequality. No numerical computations are used.

## 1. Collision-count truncation

Use t=p(1-p), K the cardinality of a Bernoulli subset A, m(A) its weighted-sum fibre size, and the normalized score

    z = 1 - (K-np)^2/(nt) + (1-2p)(K-np)/(nt).

Then E z=0 and the cardinality-homogeneous entropy identity is

    -t H''/n = 1-E[z log m].

For any integer R>=1, let L_R(A) count alternatives B in the fibre of A with 1<=|A\B|=|B\A|<=R. Thus 0<=L_R<=M-1. Let g_R(A)=log(1+L_R(A)), and let c_r count ordered pairs (I,J) of disjoint equal-sum r-subsets. Each applicable relation fixes its r bits in I to one and its r bits in J to zero. Consequently

    E(m-1)=sum_r c_r t^r,
    sum_r c_r 4^(-r) <= M-1.

In particular the probability that a long alternative exists satisfies

    P(m-1>L_R) <= sum_(r>R) c_r t^r
               <= (M-1)(4t)^(R+1).                    (1)

The first inequality is Markov's inequality for the nonnegative integer count of long alternatives. The second uses the p=1/2 bound and 4t<=1.

The score's exact second moment is

    E z^2=2(n-1)/n <= 2.

Indeed writing X_i for the Bernoulli bits, the expression for z is exactly

    z = -2/(nt) sum_(i<j) (X_i-p)(X_j-p).

Distinct summands are orthogonal by independence and centering, and each summand has second moment t^2.

Since |log m-g_R|<=log M and vanishes unless a long alternative exists, Cauchy--Schwarz and (1) give

    |E[z(log m-g_R)]|
       <= log(M) sqrt(2(M-1)(4t)^(R+1)).              (2)

## 2. Finite joint-event expansion of the short part

For integers 0<=l<=M-1, Newton's exact finite-difference expansion gives

    log(1+l) = sum_(j=1)^(M-1) a_j binom(l,j),
    a_j = Delta^j log(1+x) at x=0.

The integral formula log(1+x)=integral_0^infty e^(-s)(1-e^(-xs)) ds/s gives

    a_j = (-1)^(j+1) integral_0^infty e^(-s)(1-e^(-s))^j ds/s,

hence |a_j|<=log 2 for every j>=1. The equality for j=1 and inequality for larger j follow since 0<=1-e^(-s)<=1.

The random variable binom(L_R,j) is the sum of the indicators of joint applicability of every j-element collection of distinct ordered short relations. A joint event is either inconsistent (zero probability) or fixes h<=2Rj bits, of which k are one, leaving the other n-h independent Bernoulli bits. Conditional on it,

    K = k + Bin(n-h,p),
    E[z | event] = h/n - ((k-hp)^2-(1-2p)(k-hp))/(nt).

Using |k-hp|<=h gives

    |E[z | event]| <= h/n + (h^2+h)/(nt).

Set H=2R(M-1). The bound is nondecreasing in h, so can be replaced by H/n+(H^2+H)/(nt). Summing over the joint events, their probabilities total exactly E binom(L_R,j)<=binom(M-1,j). Therefore

    |E[z g_R]|
       <= log(2)(2^(M-1)-1) [H/n + (H^2+H)/(nt)].      (3)

No assumption on how the collision supports overlap is needed; contradictory joint events were excluded, and all compatible events were counted with their exact probabilities.

Combining (2) and (3) proves the explicit bound, valid for every n,p,M,R:

    |E[z log m]| <= A_M [H/n+(H^2+H)/(nt)]
                    + log(M) sqrt(2(M-1)(4t)^(R+1)), (4)
    A_M = log(2)(2^(M-1)-1),   H=2R(M-1).

The number of possible short relations can grow arbitrarily with n. The estimate uses the pointwise fibre-size bound, not a bound on that number.

## 3. Endpoint estimate and central-window reduction

A second exact bound, already useful in the size-eleven theorem, is

    E[z log m] <= (4t+1/n)(M-1) log 2.                (5)

Indeed log m <= (m-1) log 2 and z_+<=1+1/(4nt), while E(m-1)<=4t(M-1) from the pair-count identity.

It suffices to prove the theorem for 0<epsilon<1. First choose delta>0 small enough that 4 delta (M-1)log2<epsilon/4. For p outside [delta,1-delta] we have t<=delta, so (5) yields the desired bound for all sufficiently large n.

For p inside this interval, t>=delta(1-delta)>0. Choose a constant kappa>0 sufficiently small that

    4 A_M kappa^2 (M-1)^2/[delta(1-delta)] < epsilon/4.

Take R=floor(kappa sqrt(n)); for all sufficiently large n this is >=1 and the first term of (4) is less than epsilon/2. Writing Delta=|p-1/2|, we have 4t=1-4Delta^2<=exp(-4Delta^2). If Delta>=C n^(-1/4), then R+1>kappa sqrt(n) and the second term of (4) is bounded by

    log(M) sqrt(2(M-1)) exp(-2 C^2 kappa).

Choose C large enough that this is less than epsilon/2. The resulting explicit choices give the theorem uniformly in the weights.

For the stronger sequence statement, when Delta n^(1/4) tends to infinity and p remains in a compact interior interval, choose R=floor(n^(1/4)/Delta). Then R/sqrt(n) tends to zero and Delta^2 R tends to infinity, so both terms of (4) tend to zero. Along subsequences tending to the endpoints the one-sided estimate (5) tends to zero. This proves the claimed liminf in all cases.

## 4. Scope and next directions

This is a fixed-M theorem, not a proof of concavity for arbitrary maximum fibre sizes that grow with n. It uses cardinality homogeneity in two essential places: each collision fixes equally many zeros and ones, and the entropy loss is log fibre cardinality. The n^(-1/4) scale arises because joint events can fix O(R) bits with large imbalance, requiring R=o(sqrt(n)); long pair suppression requires Delta^2 R large. A sharper estimate for the alternating joint-event expansion might shrink the window toward n^(-1/2). At p=1/2 and inside the window, the earlier pair-distance theorem covers M<=11 asymptotically, but larger M remains open. No original-solution count increment.
