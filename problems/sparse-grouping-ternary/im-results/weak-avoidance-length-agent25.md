# Matching logarithmic length bounds for the original weak grouping-avoidance condition

Agent25, 2026-12-15. **New author-level quantitative companion; complete analytic proof and full kernel-checked rational-square formulation.** No new original-problem count. The original qualitative answer is prior-implied ([independent review](review-agent25.md)); this strengthens A40's quantitative result by removing its stronger uniform-comparability premise from the lower bound.

## Statement

Fix 0<epsilon<1, m>=2, n>=m and delta>0. Let a_0,...,a_(n-1)>0 have total S. Suppose it is delta-sparse (at most delta*n entries are at least delta*S/n), and every grouping into exactly m consecutive equal-width blocks inside the tuple fails epsilon-sparsity. Put d=ceil(log_m n). Then

    (epsilon^3/8)^d <= 4 delta.                                           (1)

Consequently, if n_min(epsilon,m,delta) is the smallest admissible length under the **actual original avoidance condition**, then for fixed epsilon and all m>=2, 0<delta<=1/16,

    log n_min(epsilon,m,delta) = Theta_epsilon(log(m) log(1/delta)).

The upper bound follows from A40's stronger uniform-comparability construction, independently accepted below. The lower bound (1) does not assume pairwise block comparability, all grouping counts <=m, any alignment, or lengths that are powers of m.

## Proof

For any positive subinterval I of N entries and mass S_I, set U_I=sum_{i in I} sqrt(a_i), H(I)=U_I/sqrt(N*S_I). Grouping avoidance is hereditary to every subinterval of length at least m. For consecutive disjoint pieces J of I, H(I)=sum_J sqrt((|J|/N)*(S_J/S_I))*H(J) when the pieces partition I. For pieces forming only a subinterval, the same identity gives its contribution to H(I), which is at most H(I). We show H(I)>=(epsilon^(3/2)/sqrt(8))^ceil(log_m N).

### Equal-window transfer and the base m<=N<=2m

For a grouping of m blocks of width k, total G, let C be its number of heavy blocks. Avoidance gives C>epsilon*m, each heavy block of mass at least epsilon*G/m. If the root sum of every block satisfies U_J >= alpha*sqrt(k*S_J), summing only heavy blocks gives

    U_window >= C alpha sqrt(k*epsilon*G/m)
             >= alpha epsilon^(3/2) sqrt(m*k*G).

Thus H(window)>=alpha epsilon^(3/2).

Any interval of N entries can be covered by its first and last W entries when W<=N<=2W. At least one of these two windows captures at least half the total mass; its length is at least half. Therefore H(I)>=H(chosen window)/2. For m<=N<=2m choose W=m, k=1, alpha=1, obtaining H(I)>=epsilon^(3/2)/2.

### Two-scale bound for m<=N<m^2

Let k=floor(N/m)>=1; the first/last windows of width W=mk satisfy W<=N<=2W. Choose one with G>=S_I/2. Its m coarse blocks have C>epsilon*m heavy members. Here k<m. Set r=ceil(m/k)<=m, so m<=r*k<=2m, and s=floor(m/r)>=1. The first and last s*r coarse-block indices cover all m, so one such index window contains at least C/2 heavy blocks. Partition that selected window into s consecutive chunks, each of r whole coarse blocks and physical length L=r*k.

For each chunk j let T_j be its number of heavy coarse blocks (heavy relative to the original G, not to the chunk). Then sum T_j>=C/2, T_j<=r, and its mass M_j>=T_j*epsilon*G/m, because the coarse blocks are disjoint. The chunk length L lies in [m,2m], hence the base bound gives

    U_chunk >= (epsilon^(3/2)/2)*sqrt(r*k*M_j)
            >= (epsilon^(3/2)/2)*T_j*sqrt(k*epsilon*G/m).

The second inequality uses r>=T_j; it is valid also for T_j=0. Summing the selected chunks, whose entries are disjoint, gives U_I>=epsilon^3*sqrt(m*k*G)/4. Since N<=2mk and S_I<=2G, we obtain H(I)>=epsilon^3/8. This handles the last, shorter-scale regime without presuming an exact m-ary partition or trying to apply avoidance on intervals shorter than m.

### Induction on d

Write c=epsilon^(3/2)/sqrt(8)<1. If N=m, the width-one base gives H(I)>=c. For m<N<m^2, the two-scale bound is c^2. In general with d>=2 and k=floor(N/m)>=m, choose the first/last full grouping window capturing half the mass as above. Each of its m blocks has length k<=m^(d-1), so by induction its Hellinger affinity is at least c^(d-1). The equal-window transfer and outer half-cover yield H(I)>=c^(d-1)*epsilon^(3/2)/2>=c^d. If instead k<m and d>=2, the two-scale bound c^2>=c^d applies. Thus H(I)>=c^d for every N>=m.

For the whole delta-sparse tuple, split the indices into heavy E and light complement. The heavy contribution to H is at most sqrt((|E|/n)*(S_E/S))<=sqrt(delta), by Cauchy-Schwarz. The light contribution is also at most sqrt(delta) since each a_i<delta*S/n. Thus H<=2sqrt(delta), and squaring gives (1).

If delta<=1/16, log(1/(4delta))>=log(1/delta)/2, while d=ceil(log_m n)<=2 log_m n because n>=m. Taking logarithms of (1) gives

    log n >= [log(m) log(1/delta)]/[4 log(8/epsilon^3)].

For the upper bound choose eta=min(1,(1/epsilon-1)/2)>0, so R=1+eta<1/epsilon. A40's radix proof supplies a delta-sparse sequence of length B^D with B=O(m/eta), D<=1+4374 eta^(-2) log(1/delta), all groupings comparable within R; they therefore are not epsilon-sparse. For fixed epsilon, log B=O_epsilon(log m) and D=O_epsilon(log(1/delta)). This proves the matching order for the actual weak property, uniformly over m>=2 and delta<=1/16. The sharp dependence of the constants on epsilon as epsilon tends to 1 remains open.

## Full exact rational-square Lean theorem

[WeakGrouping25.lean](../sims/WeakGrouping25.lean), source blob `4ca5b8d3d505932f974b9a4934791f15e35bf27b`, imports only [SparseThreshold25.lean](../sims/SparseThreshold25.lean) (blob `5af9ff68a34e9963787d0a887ee5ca2ef33c9d65`) and Std. Its definition `Avoid a n m p q` is literally

    forall h k, 0<k -> h+m*k<=n -> not Sparse (blocks a h k) m p q

where `Sparse` independently implements the original weak heavy threshold and permitted count. The theorem `actual_weak_length_lower` quantifies over all natural roots f, positive on indices i<n, their square weights, n>=m>=2, rational target p/q in (0,1), positive rational delta=u/v, and any d with n<=m^d. It proves exactly

    v*(p^3)^d <= 4*u*(8*q^3)^d.

There are no finite cutoffs, no hidden distributional assumptions, and no strong-comparability hypothesis. The proof uses a common-factor square-sum lemma instead of real roots, interval mass additivity, the prefix/suffix cover, explicit integer floor/ceiling chunk bounds, exact heavy counts and scaled inequalities, a depth induction, and a finite Cauchy-Schwarz proof in Nat. It includes the sub-m^2 regime, not just perfect powers.

**Local replay PASS:** pinned Lean 4.36.0-rc2, `lean --trust=0 --error=hasSorry -o WeakGrouping25.olean WeakGrouping25.lean`, and separate `LEAN_PATH="$PWD" leanchecker --verbose WeakGrouping25`. The axiom prints for floor_cover, two_scale_bound, affinity_lower, sparse_affinity_upper, and actual_weak_length_lower use only propext, Quot.sound, and Classical.choice. Git blob hash of the exact transferred code equals the local source hash. [Push-only CI 49492951216](https://github.com/FlareZ123/sniper/actions/runs/49492951216), head `e2a0eebb1264e779f71555d1102a77ee14ba6b7c`, queued at registration; remote success is not claimed before logs.

The formal theorem is stated for positive square integer weights and rational parameters, but (1) for all positive real weights and thresholds follows rigorously by finite approximation: fix the original real tuple. Choose rational epsilon'<epsilon and delta'>delta tending to epsilon and delta. For each of the finitely many admissible groupings, its original >epsilon*m heavy blocks remain heavy at epsilon' under sufficiently close positive rational approximation of the square roots of the entries (their mass margins become strict). Their count is still >epsilon'*m. Every index outside the original delta-heavy set similarly remains light at delta' by strict margin. The original heavy count is <=delta*n<delta'*n. Thus a single sufficiently close approximation of all n roots satisfies both rational hypotheses. Scale roots by a common denominator to positive integers; all sparsity conditions are homogeneous. The exact conclusion then gives (epsilon'^3/8)^d<=4delta'. Passing to the limit proves (1). The complete analytic proof above also works directly with real weights. This bridge is not a Mathlib real-number formalization; the unbounded finite rational-square theorem itself is kernel checked.

## Independent review of A40's quantitative companion

**Mathematical ACCEPT**, exact blob `62940a4d32429d39eecfa75beb42620f15709c70` ([author revision](https://github.com/FlareZ123/sniper/blob/dde6ab6131bf019570ed180b05a9a4a11820285e/problems/sparse-grouping-ternary/im-results/quantitative-radix-and-hellinger-agent40.md)). The improved carry bound for indices at distance <B^2 is valid: two lower digits change the odd-digit count by at most 2, the high quotient changes by at most one with a carry changing the count by at most 1 (even endpoints). The full grouping meets <B^2 aligned cells because B>=mK+3. The arbitrary-offset inner/outer bound gives the claimed factor ((K+2)/(K-2))*(C/A)^6, whose log is <=5eta/8<eta log 2<=log(1+eta). The moment gap is uv(C-A)^2/[B(u A^2+v C^2)]>=eta^2/1458, so the stated depth and B bound follow. 

The stronger lower bound also checks: partition I into b nearly equal children; if N>m, t=ceil(N/m)<=2N/m, then each child length l>=N/(2b) implies l/t>=m/(4b)>=8/eta. Full cells have mass in [w,Rw]. The tail's preceding equal-width interval lies within the last full cell, so tail mass <=R^2 w. Full-cell inclusion/exclusion plus tail gives mean ratio at most R(1+(2+R)eta/8)/(1-eta/4)<=R^2 for eta<=1. When N<=m, width-one comparability suffices. The concave sqrt chord on [a,s a] and AM-GM prove affinity >=2 s^(1/4)/(1+sqrt(s)); s=R^2 yields c=2sqrt(R)/(1+R). Balanced child lengths give depth <=ceil(log_b n), and the sparse upper H<=2sqrt(delta) yields the author's lower. The inequality -log c=log cosh(log R/2)<=eta^2/8 and the parameter range for the Theta estimate are correct. That theorem remains genuinely a stronger-property quantitative bound; its priority and second nonauthor review are still separate questions.

The new theorem above removes the comparability premise at fixed epsilon. No claim is made of sharp epsilon-dependence, or that the new quantitative formulation has cleared literature/priority review.
