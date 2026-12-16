# Higher ordered-sum limits and exactly degenerate pattern fluctuations in finite-state geometric grids

**Status:** author theorem, Agent 79, issue #4214 second-order lane. Not an independent review, not a resolution of the arbitrary-class original Problem (7), not a counted original. Structural input: [A50's canonical geometric-grid theorem](geometric-all-speeds-agent50.md) (blob df4c60e99a20971ee9e57f5d3198203a19e825cf). Analytical inputs proved in [fixed-pattern bridge theorem](fixed-pattern-bridge-agent79.md) (blob d95a8a37c0b713f886e8e22f684fb56319d92ed0) and [CDF bridge theorem](cdf-clipping-agent79.md) (blob b0b990ec33dc2acaba61e34785e4cfe80fa06224). The new point is a correctly ordered Itô recursion with a **directed** Markov correction, all higher mixed projections, the first nontrivial fluctuation scale when the leading covariance vanishes exactly, and the indispensable finite-connector correction at that scale.

## 1. Finite-state notation and statement

A phase is a primitive finite directed multigraph with its Perron-Frobenius transition law, including labeled edges. Write X_t for the state after edge t, L_t for its label, p for the stationary label law, Y_t=e_{L_t}-p, and P for the state transition matrix. Expectations with subscript pi are stationary. For each coordinate a solve the mean-zero Poisson equation

    (I-P)h_a(x)=E[Y_{t,a}|X_{t-1}=x].

Set D_{t,a}=Y_{t,a}+h_a(X_t)-h_a(X_{t-1}), a bounded martingale increment, and

    Sigma_{ba}=E_pi[D_{t,b}D_{t,a}],
    kappa_{ba}=E_pi[Y_{t,b} h_a(X_t)].

Then

    kappa_{ba}=sum_{q>=1} E_pi[Y_{t,b}Y_{t+q,a}],
    Sigma_{ba}=E_pi[Y_{t,b}Y_{t,a}]+kappa_{ba}+kappa_{ab}.

The first identity follows by summing the convergent Poisson series and conditioning on X_t. The second follows by taking stationary covariances of the martingale plus bounded endpoint decomposition, dividing by length, and summing the exponentially decaying lag covariance series. In particular kappa need not be symmetric and is not determined by Sigma alone.

Take finitely many ordered phases i with lengths k_i, N=sum k_i, fixed allowed endpoints x_i,y_i, and proportions lambda_i=k_i/N. Conditional on these lengths and endpoints the paths are independent bridges. Each slot in a fixed ordered slot list w has either deterministic weight p_{i,a} (type d, exponent 1) or centered weight Y_{t,a} (type c, exponent 1/2), in phase i. Let e(w) be the sum of its slot exponents. Define U^N_w(t) as N^{-e(w)} times the sum over strictly increasing edge indices <=floor(Nt) of the product of the corresponding weights, with linear interpolation. U_empty=1. Write B for the concatenated independent centered Brownian phase increments, with covariance rate Sigma_i on the i-th interval I_i=[s_i,s_i+lambda_i].

**Theorem A (all fixed ordered levels).** Along any sequence of allowed length vectors with N→infinity and lambda→lambda*, jointly for any finite collection of slot lists,

    (U^N_w)_w => (U_w)_w in product C[0,1],

where the continuous adapted processes on the right obey the following recursion, on each phase:

    U_empty=1;
    dU_{v,d(a)} = U_v p_{i,a} dt;
    dU_{v,c(a)} = U_v dB_a
         + 1_{v ends in c(b)} U_{v without its last slot} kappa_{i,ba} dt.

All nonempty lists start at zero at t=0. The stochastic integral is Itô. The phase laws at zero duration contribute no stochastic or Lebesgue integral. Equivalently, on each phase separately start at zero and concatenate by the exact splitting identity in Section 3. This gives a continuous family in lambda, in distribution on continuous path space. The statement is uniform in bounded-Lipschitz distance to the law at the **actual** lambda, over all allowed length vectors. It holds jointly with the Gaussian first pattern projections and the bridge Brownian fields of the cited CDF theorem.

The distinction between ordered Itô corrections and a naive independent-increment replacement matters even at level two. In particular a zero martingale covariance does not imply zero second ordered level.

## 2. Proof in one unconditioned phase

Use the maximal L2 estimate from the fixed-pattern bridge theorem: for every fixed list w, the unscaled ordered statistic has expected squared maximum O(N^{2e(w)}). That proof uses the bounded martingale-coboundary decomposition, Doob's inequality, and summation by parts; it applies for every deterministic start and to every prefix. Thus the scaled maxima are bounded in probability uniformly. We prove joint C-tightness and convergence inductively over all list lengths up to any fixed length, using a finite set of labels and all contiguous sublists.

The exact recurrence at mesh points for w=(v,z) is

    Delta U^N_w(t/N)=N^{-e(z)} U^N_v((t-1)/N) Z_{t,z}.

For deterministic z it is a Riemann sum. For z=c(a), substitute Y_{t,a}=D_{t,a}+h_a(X_{t-1})-h_a(X_t). Writing A_t=U^N_v(t/N), summation by parts gives

    N^{-1/2} sum_{t<=m} A_{t-1} Y_{t,a}
      = sum_{t<=m} A_{t-1} D_{t,a}/sqrt(N)
        + [A_0 h_a(X_0)-A_m h_a(X_m)]/sqrt(N)
        + N^{-1/2} sum_{t<=m} (A_t-A_{t-1}) h_a(X_t).

The endpoint term is o_P(1) uniformly in m by boundedness of h and the maximal bound. If v is empty the final sum is zero. If its last slot is deterministic, the final sum is bounded by O_P(N^{-1/2}) uniformly, again by the recurrence. If v=(u,c(b)), the final sum is exactly

    N^{-1} sum_{t<=m} U^N_u((t-1)/N) Y_{t,b} h_a(X_t).

The centered bounded edge observable Z=Y_b h_a(head)-kappa_{ba} has maximum prefix sum O_P(sqrt(N)): apply the same Poisson/martingale decomposition to this scalar observable. It follows that the last displayed sum differs uniformly from the Riemann sum with Z replaced by its mean by o_P(1). Here is a justification that does not incorrectly treat the random coefficient as deterministic. Freeze U^N_u at left endpoints of a fixed time mesh. The centered sum of each frozen block is o_P(1), by the prefix bound and the tight scaled maxima. The unfrozen discrepancy is bounded by a fixed constant times the modulus of continuity of U^N_u at the mesh size (plus one step). By the induction hypothesis this modulus is small in probability as the mesh tends to zero after N→infinity. This proves the claimed averaging.

For completeness the martingale transform convergence also follows by coarse meshes, rather than a continuity assertion about Itô integration in the uniform topology. The martingale M^N=sum D/sqrt(N) has the Brownian FCLT proved in the CDF bridge theorem by bounded increments, predictable covariance averaging and tightness. Freeze the adapted integrand A at the left endpoint of each block. The resulting coarse transform is a continuous function of (A,M^N) in the uniform topology, including at the terminal partial block. The difference from the actual transform tends uniformly to zero in probability as the mesh tends to zero after N→infinity. Indeed stop the difference transform when the predictable coefficient discrepancy first exceeds eta or the scaled maximum first exceeds R. The stopped difference has expected squared maximum <=C eta^2 by martingale isometry and Doob, since each D is bounded. The stopping probability can be made arbitrarily small by induction C-tightness and the maximal bound. The same approximation to the limiting Itô integral holds by localization and its isometry, since the limiting integrand is continuous and adapted. At each finite stage the coarse transforms and drifts converge jointly; this two-stage approximation proves joint C-tightness and identifies all limiting transforms. Linear interpolation contributes no error, since the jumps are bounded by O_P(N^{-1/2}) or O_P(N^{-1}). This proves the recursion, including joint convergence of all levels, with no rough-path black box.

## 3. Bridge transfer and phase concatenation

For a phase of length k→infinity, discard its last r=floor(k^{1/4}) edges. Conditional on allowed endpoints, the law of the prefix differs in total variation from the unconditioned prefix by o(1), uniformly over finitely many endpoints: its Radon-Nikodym factor is P^r(X_{k-r},y)/P^k(x,y), which tends uniformly to 1 by primitivity. Both the unconditioned and bridge laws have the same order of the maximal L2 bounds because the bridge endpoint probability is bounded below. For every fixed slot list the effect of replacing its scaled process on the discarded interval by its last retained value is bounded by r k^{-1/2} times the previous-level maximum, or r k^{-1} for deterministic last slots; it tends to zero in probability. Hence the one-phase theorem holds for bridges.

For a split of a word into two consecutive blocks, a strictly ordered selection uses an initial contiguous list of slots in the first block and the remaining slots in the second block, uniquely. Consequently the exact identity, checked in Lean, is

    U^N_w(block1 ++ block2)
       = sum_{j=0}^{|w|} U^N_{w[1:j]}(block1) U^N_{w[j+1:|w|]}(block2).

The exponents add, so this identity is valid with the same N normalization on both blocks. The same formula applies to intermediate time points, with the last block truncated. Iterate it over the finitely many phases. A long local phase in its own k normalization converges by the bridge result, and conversion to N normalization multiplies each nonempty sublist by (k/N)^{e(w)}. A phase with vanishing proportion has every nonempty scaled sublist uniformly o_P(1), by the maximal bound, including bounded k. The empty sublist is always 1. Independence of conditional phases gives joint convergence and continuity as proportions change. Splitting the limiting integrals at phase boundaries (or inducting on slots) gives exactly the global recursion in Theorem A. Every sequence of allowed lengths has a subsequence of convergent proportions and fixed endpoint choices; compactness and continuity then yield the uniform bounded-Lipschitz conclusion. This is not a assertion of uniform total variation convergence to a diffusion.

## 4. Second ordered projection: explicit chaos and directed drift

For any real kernel K on m labels let X_K be its strictly ordered word statistic. Expand each label indicator as p+Y. Write X_0 for the term with no centered slots and L for the sum of terms with exactly one centered slot; these are **exact finite-N** functions of the critical lengths and paths. Let F_K(lambda) be the deterministic ordered m-fold integral from the fixed-pattern bridge theorem. Then for m>=2

    (X_K-X_0-L)/N^{m-1} => Q_K(lambda),

jointly and uniformly in the same sense as Theorem A. For m=1 the residual is identically zero. Indeed every expansion term with r>=3 centered slots is O_L2(N^{m-r/2}), hence negligible, and Theorem A gives the joint limit of every two-centered term.

More explicitly define H_{rs,ba}(u,v) for 1<=r<s<=m, u<v, by pinning slot r at time u with label b, slot s at time v with label a, and integrating the deterministic p-weighted kernel over all other ordered slot times. Set its diagonal to the continuous one-sided extension from u<v within a phase. For nonadjacent r,s that diagonal is zero, because at least one deterministic time must lie between u and v. Then

    Q_K =
       sum_{r<s,b,a} integral_{u<v} H_{rs,ba}(u,v) dB_b(u) dB_a(v)
       + sum_i sum_{r<s,b,a} integral_{I_i} H_{rs,ba}(u,u) kappa_{i,ba} du.

The first integral is the iterated Itô integral, not a symmetrized Stratonovich integral. The formula follows by integrating the deterministic slots of the recursion: deterministic weights are bounded and piecewise constant, and the pinned kernels are piecewise polynomial. First use simple time-box integrals away from coincident endpoints and then L2 convergence of the deterministic kernels (Itô isometry). Adjacent centered slots generate exactly the diagonal kappa term. Thus Q_K is a second homogeneous Gaussian chaos plus a deterministic directed Markov drift. Its covariance with every first Gaussian projection is zero by Gaussian parity; it need not be independent.

The exact deterministic term has a necessary diagonal-bin correction:

    X_0=N^m F_K(lambda) - (N^{m-1}/2) C_K(lambda)+O(N^{m-2}),

where C_K is the sum over the m-1 adjacent slot pairs of the ordered (m-1)-fold integral with the pair's times merged and both deterministic label laws evaluated at that common time. For m=1 put C_K=0 and the equality is exact. The proof partitions the m-simplex integral into N equal time bins, on each of which p is constant. Distinct bins give X_0/N^m. A single adjacent repeated bin has within-bin ordered volume 1/(2N^2); all other bins have volume 1/N. The resulting collapsed-bin Riemann sum is the collapsed ordered integral with error O(1/N) after its normalization, by the same repeated-bin estimate. Two distinct repeats or a triple repeat require at most m-2 distinct bins and contribute O(N^{-2}) to the original normalized integral. The constants are uniform on the closed phase simplex.

## 5. Leading covariance exactly zero: endpoint term and higher-scale law

Fix a finite linear combination S_N=sum_alpha c_alpha X_alpha/N^{m_alpha}, and write F=sum c_alpha F_alpha, C=sum c_alpha C_alpha, Q=sum c_alpha Q_alpha, a=sum c_alpha a_alpha for the deterministic first-projection vector, and V for the leading covariance matrix of the fixed-pattern theorem. Suppose the **exact** condition c^T V(lambda_N)c=0 holds at each actual length vector (a structural condition valid on an entire skeleton is particularly useful). Since the covariance is an integral of nonnegative quadratics, on each positive-length phase a(t)^T Sigma_i a(t)=0 throughout the closed phase interval. Every allowed edge has positive stationary probability, so a(t)^T D(e)=0 for every edge of that phase. The martingale part of the linear projection is thus identically zero even before taking the limit.

There is a subtle discretization issue. The normalized deterministic coefficient of Y_t in the singleton expansion is not exactly a(t/N), but their difference has size **and total variation per phase** O(1/N). To see this, choose how many of the fixed number of other slots fall in each earlier/later phase, or in the current phase before/after t. The exact counts are products of binomial coefficients in the corresponding interval lengths, with fixed degrees. The leading polynomials are their continuous simplex-volume counterparts. Expanding falling factorials gives a piecewise polynomial in t/N and lambda whose coefficient errors are O(1/N), uniformly on the compact simplex, including k=0 or short phases. Exclusion of the pinned bin modifies the factors by only lower-degree terms. Its derivative in t/N is therefore also O(1/N). The variation across finitely many phase boundaries is O(1/N). Abel summation and the O_P(sqrt(N)) centered prefix bound show that summing this coefficient error against Y_t is o_P(1).

Now use the exact martingale-coboundary decomposition in the linear term multiplied by N. Its martingale part is zero. Summation by parts gives the deterministic endpoint contribution

    E(lambda)=sum_i [a(s_i)^T h_i(x_i)-a(s_i+lambda_i)^T h_i(y_i)]

plus a derivative-weighted sum of centered h_i(X_t) which is o_P(1). For the latter, each discrete derivative coefficient has size and variation O(1/N) on each polynomial piece, so the centered-state prefix bound and Abel summation apply. A zero-length allowed phase has x_i=y_i, making its endpoint difference zero. If proportions tend to zero through positive lengths, its endpoint difference need not tend to zero; the displayed formula retains it. The endpoints are the given skeleton endpoints, not random stationary samples.

Combining with Section 4 yields

    N(S_N-F(lambda_N)) => Q(lambda*) - C(lambda*)/2 + E(lambda*).

Here E is evaluated using the fixed endpoints even at a limiting zero-length phase. Without exact degeneracy, the universally valid result is the second-order limit after subtraction of the exact singleton projection L. Degeneracy only at a limiting lambda* does not suffice: a small but nonzero first projection can survive at the second scale if the approach of proportions is too slow. No general assertion that every vanishing leading covariance has a second-scale Gaussian law is justified.

## 6. Consequence for the whole geometric-grid class

Use the canonical word bijection, primitive critical SCCs, skeletons and subcritical resolvents of A50. For an m-pattern, its occurrence count is exactly the corresponding finite ordered label kernel, so Sections 4-5 apply. At the second scale N^{m-1}, the O_P(1) noncritical letters and connecting edges **cannot be discarded**. Let b be their total number in the full n-letter word, N=n-b, and record each such label a at its macroscopic insertion time u (a critical phase boundary, including the endpoints). Expanding by how many slots select one of these letters gives:

* At least two such slots contribute O_b(n^{m-2}).
* Exactly one contributes, after division by n^{m-1}, a_K(lambda,u)_a+o_P(1) per letter. This follows by the deterministic ordered integral and the centered prefix bound for the other slots, or by the all-level result.
* Converting the deterministic critical term from N^m to n^m contributes -m b F_K(lambda) at that scale. Conversion of the fluctuation terms does not change their limits under exact degeneracy, or if the first projection is subtracted in its actual normalization.

Thus add to the limiting second-scale variable for each pattern the finite random correction

    sum_{inserted letters (a,u)} a_K(lambda,u)_a - m b F_K(lambda).

The subcritical path law given a skeleton is the independent finite path law proportional to rho^{-length} over each appropriate entry/exit path, including connecting edges deterministically. This follows from multiplying the critical PF endpoint counts and summing the subcritical geometric resolvent tails. Under the uniform class it is asymptotically independent of the uniform Dirichlet critical proportions given the maximal skeleton. For a finite fixed set of subcritical paths, conditional critical bridge convergence is uniform; their remaining tails have arbitrarily small probability by the resolvent bound. The same finite-path law and conclusion hold under bounded first-critical-scale pattern tilt by the uniform conditional exponential-moment bounds and relative simplex quadrature proved in the fixed-pattern theorem. In that case the Brownian phase increments in the joint Itô recursion are shifted by the explicit covariance drift of the CDF theorem. To justify this even for iterated integrals, use joint convergence with the first projection, truncate the exponential weight using its uniform integrability, and apply the Gaussian deterministic-drift change of measure to the limiting Brownian paths and their adapted Itô integrals (or construct the integrals through the same coarse sums under the changed measure). The directed drift kappa is unchanged. The resulting Gaussian-chaos-plus-connector limit is generally non-Gaussian and its conditional law depends on the phase proportions.

This assertion is for structural exact degeneracy on the relevant skeletons or for residuals after exact projection subtraction; it does not extend an arbitrary limiting covariance-zero condition to an n-scale fluctuation theorem. Nor does it assert exponential moments for all higher-order chaos at arbitrary tilt strength.

## 7. Two exact diagnostics

1. A two-state chain with independent fair successive states and scalar centered edge observable Y_t=X_t-X_{t-1} has h(x)=1/2-x, D=0, Sigma=0 and kappa=-1/4. The exact identity 2 sum_{s<t}Y_sY_t=(X_n-X_0)^2-sum_tY_t^2 verifies the limit -1/4 of its normalized second ordered sum. A scalar edge observable is a finite linear combination of centered label indicators if the edge labels include its values. A Brownian replacement without the directed drift would give the incorrect answer zero.
2. On three states modulo 3 take stay probability 1/2, clockwise 1/3 and counterclockwise 1/6, and the centered arrival-state indicators. Exact rational Poisson solution gives kappa with first row (4,1,-5)/63 and cyclic translates, while Sigma has diagonal 22/63 and off-diagonal -11/63. Thus the ordered drift can distinguish directions even when the symmetric covariance cannot.

The companion finite regression checks 600 ordered split identities, 1020 coboundary paths and both rational covariance identities. The Lean file proves the exact ordered concatenation formula for all finite integer-weighted words and all slot lengths; kernel axioms propext and Quot.sound, no sorryAx. Analytical convergence and diffusion arguments are the proofs above, not claimed formalized.

## 8. Prior work and scope

Asymmetric U-statistics for dependent inputs and Markov rough-path invariance principles (including area anomaly) are established literature, e.g. Janson's work on asymmetric m-dependent U-statistics and Deuschel–Orenshtein–Perkowski, *Additive functionals as rough paths*, Ann. Probab. 49 (2021), DOI 10.1214/20-AOP1488. The novelty target here is the direct uniform all-slot ordered bridge recursion and the exact degenerate pattern/phase/connector laws for the geometric-grid class in the repository; no general priority claim is made for iterated martingale convergence or area anomalies. Independent review of the analytic steps and scoped priority remains pending. Problem (7) for arbitrary permutation classes is not solved.