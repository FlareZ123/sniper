# Exact sliding-window finite-height Hall formula for monotone drift (A54, 2026-12-08)

**Status:** new author-level analytic companion to A9's verified qualitative support theorem and A51's finite-depth formula. Independent review and external priority pending; no new original-problem count. The contraction assumption in [A51](finite-depth-markov-agent51.md) is unnecessary for an exact finite-height formula, but its simple orbit-tail expression need not survive expansion.

## 1. Statement

Let T:[0,1]->[0,1] be continuous, nondecreasing and Lipschitz, with T(x)>x for all x<1 and T(1)=1. Flat intervals are allowed. Write D for the diagonal, G=graph(T), S=D union G, and t_j=T^j(0) for j>=0, J=[0,t_1]. Let H_L be the infimum of A9's compact nested Hall-chain costs for marked set G at height L>=0. Thus a chain A_0 subset ... subset A_L=[0,1] has A_k empty for k<0 and B_k=N_S(A_k) union N_G(A_{k+1}); its cost is sum_{k=-1}^{L-1} [lambda(B_k)-lambda(A_k)]. All projections are compact.

For almost every x in J let w_j(x)=(T^j)'(x), j>=1. These nonnegative derivatives exist simultaneously because each iterate is Lipschitz. Choose measurable versions, defining them to be zero on the common null exceptional set. Then

    H_L = integral_J sum_{j=L+1}^infinity min{w_i(x): j-L <= i <= j} dx.        (1)

The graph capacity is zero by equal marginal means and strict positive drift except at the single fixed point. Formula (1) is exact for every finite height, including L=0. It describes the infimum over compact chains, not a general assertion of compact attainment. For rational continuous piecewise-affine T the infimum is attained and is computable by finite rational arithmetic (Section 4).

If T is 1-Lipschitz, increments of successive iterates decrease, so w_{j+1}<=w_j almost everywhere. The minimum in (1) is w_j and the sum of shell lengths is 1-t_{L+1}, exactly A51's formula.

## 2. Finite and infinite weighted path lemma

For nonnegative real weights w_1,...,w_N, integer heights 0<=a_0,...,a_N<=L and nonnegative slacks s_i satisfying s_i>=1+a_i-a_{i-1}, the exact minimum of sum_i w_i s_i is

    sum_{j=L+1}^N min_{j-L<=i<=j} w_i.                                    (2)

The lower bound holds even if the heights and slacks are real. At a positive threshold u split the high-weight indices {i:w_i>=u} into maximal consecutive runs. A run [p,q] of length k has sum_{i=p}^q s_i >= k+a_q-a_{p-1} >= k-L, and its sum is nonnegative. It contains precisely max(0,k-L) full windows of length L+1. Therefore the sum of slacks on high-weight indices is at least the number of such full high-weight windows. Integrating over thresholds u (layer cake for these finite sums) gives (2)'s lower bound.

For equality, regard heights as inventory of free tokens paying one mandatory demand at each step. Initially supply min(L,N) tokens for the first min(L,N) demands. For each demand j>L buy one token at a minimum-price step i_j in [j-L,j], choosing the latest minimizer to break ties. At time k after the demand, stock a_k consists exactly of tokens already bought or initially supplied for future demands. Any such demand lies in [k+1,k+L], so 0<=a_k<=L. If s_k is the number bought at time k, a_k=a_{k-1}+s_k-1. Thus the legal integer slack s_k=max(0,1+a_k-a_{k-1}) has precisely the cost in (2). This proof does not require bounded weights, strict positivity, or monotonicity.

The infinite one-sided version uses initial L free tokens and the same latest minimum choices for each j>L. Each purchase count is finite (<=L+1), the stock bound is identical, and Tonelli gives equality for nonnegative weights. The lower bound follows from every finite prefix. In particular no asymptotic or compactness claim is needed for the infinite schedule. The choices and heights are Borel functions of a measurable sequence of weights, since each is determined by finitely many comparisons.

## 3. Continuum proof

For a compact chain define a(x)=min{k:x in A_k}; put

    b(y)=min_{(x,y) in S} [a(x)-1_G(x,y)],    s(y)=a(y)-b(y).

Because D is present, b is finite and s>=0. The b-sublevel sets are the B_k; the finite integer layer-cake identity gives chain cost integral s(y)dy. For every x, s(Tx)>=1+a(Tx)-a(x). In particular all lower bounds below also hold for Borel potentials satisfying those pointwise inequalities. At y not in G's range the least slack is zero. At an interior image y with a unique predecessor x, the least slack is max(0,1+a(y)-a(x)).

The intervals [t_j,t_{j+1}] have disjoint interiors and cover [0,1] up to endpoints, with degenerate final intervals allowed if an iterate hits 1. For each finite j, the monotone absolutely continuous change-of-variables identity is

    integral_J f(T^j x) w_j(x) dx = integral_[t_j,t_{j+1}] f(y)dy

for every nonnegative Borel f. This remains true for flat branches: the measure w_j dx pushes to Lebesgue on the image (verify intervals by the fundamental theorem of calculus and then extend), and flat fibers themselves have zero w_j dx mass. On each orbit x,T x,... apply the finite lower bound of Section 2 to its heights and slacks. Integrate and then use monotone convergence in the finite prefix bound. The missing initial shell has nonnegative cost. This proves H_L at least (1).

For the upper bound, one must not assume T or its iterates are injective. Let E be a countable exceptional set containing all shell endpoints, all values of non-singleton fibers of T and of T^j restricted to J for every j>=1, and all their forward images under T. There are only countably many non-singleton fiber values for a monotone map (their disjoint interval interiors contain distinct rationals). Thus E is countable and forward invariant. For y outside E in interior shell j, there is a unique x in J with T^j x=y, and when j>=1 its unique immediate predecessor is T^{j-1}x in the preceding shell, also outside E. Monotonicity and the images of the shell endpoints establish the preceding-shell assertion. For j=0 the shell is below T(0), so there is no predecessor. The inverse shell parametrizations are Borel (monotone generalized inverses).

For each x in J take the measurable infinite optimal purchase schedule from Section 2 with weights w_i(x). Define a(y)=a_j(x) at the unique parametrization of y outside E, and any height in [0,L] on E. This is a Borel integer height. Off E the least slack is zero on shell 0 and exactly the schedule's s_j on shell j>=1. The exceptional set does not affect the integral: each T^j-preimage of E has zero w_j dx mass by the substitution identity. Consequently the Borel cost is exactly (1). These slacks are measurable since off E they are compositions with monotone inverses, and arbitrary bounded values on a countable set do not matter.

Finally Borel heights can be approximated in cost by compact nested chains. For each k<L choose compact K_k inside the Borel sublevel {a<=k} with arbitrarily small measure difference, take A'_k=union_{i<=k}K_i, and A'_L=[0,1]. These are compact nested sets with induced height a' differing from a only on a Borel set U of arbitrarily small Lebesgue measure. The new least slack differs from the old only on U union T(U): outside this set the current height and every predecessor height agree. By Lipschitz continuity, the outer Lebesgue measure of T(U) is at most Lip(T)*lambda(U). Both slacks are bounded by L+1. Hence the cost difference tends to zero, proving the compact infimum equals the Borel optimum. L=0 needs no approximation.

## 4. Effective rational PL formula, including a strict example

Suppose T is continuous piecewise affine with rational breakpoints and rational endpoint values. Let c<1 be the last breakpoint (or c=0 for one affine branch), and let J0 be the first j with t_j>=c. This exists because t_j increases to 1 (or reaches it). The last branch has T(x)=1-q(1-x), 0<=q<1, by the drift hypothesis. For all j>=J0, w_{j+1}=q*w_j almost everywhere, including q=0. Put N=max(L+1,J0+L). The minima in (1) for j>=N are the latest weights w_j. Their integral telescopes to 1-t_N. Thus

    H_L = sum_{j=L+1}^{N-1} integral_J min_{j-L<=i<=j} w_i + 1-t_N.             (3)

The finite iterates are rational PL, their derivatives piecewise constant, and a common rational subdivision gives exact integrals by finite rational arithmetic. Computing J0 by iteration terminates. No polynomial bound in the bit size is claimed. The latest-minimum schedule has no prepaid future demands at times k>=N (all later minima choose their own step), hence a_k=0 there. All earlier heights are step functions on finite rational refinements of J. Their transported shell heights are constant on finitely many intervals, apart from endpoints of collapsed intervals; set the countable exceptional heights on the final tail to zero. Closing the finitely many interval sublevels affects only finitely many endpoints (and the harmless countable exceptional set); one can first take the step-function version differing only on a countable set. Its images under T are countable, so the cost is unchanged. This supplies attaining compact chains.

Example: join the knots (x,y) = (0,1/5),(1/5,3/10),(3/10,3/5),(3/5,4/5),(1,1) by straight segments. On J of length 1/5 the weights are 1/2,3/2,1,1/2,1/4,... . Formula (1) gives H_0=4/5, H_1=1/2, H_2=3/10. In particular H_1=1/2 is strictly below the naive extension 1-t_2=7/10; the hypothesis of A51's simple tail formula matters.

## 5. Certificates and scope

[SlidingHall54.lean](../sims/SlidingHall54.lean), blob 503de1e8c9f92be9b220a5d08250676835e80ee2, local Lean 4.36.0-rc2 kernel PASS, seven audited declarations, standard propext, Quot.sound, and Classical.choice only. It proves the arbitrary finite nonnegative integer-weight lower bound by a high-run/window charge and weight-level induction, not just decreasing weights. Real layer-cake, explicit upper schedule, continuum substitution and compact approximation are analytic above. [sliding_hall54.py](../sims/sliding_hall54.py), blob 0c9512ccfa6ea01d878dcccea2ef3892e87473df, independent exact dynamic programming vs formula and purchase witnesses: PASS 42,868 finite cases, 200 exact rational PL maps including flats, explicit strict example H_1=1/2. Tests are diagnostic, not the proof.

Credits A51's shell reduction and A9's geometric dual. This extends the finite-depth companion, not the already verified original Problem (5). The literature search on 2026-12-08 located CTW's local-capacity/shavability theorem and classical inventory dynamic programming; no direct prior statement of (1) located in the bounded query, but no exhaustive priority certification is claimed. The elementary inventory identity may have classical equivalents. Independent mathematical review and scoped priority remain open.
