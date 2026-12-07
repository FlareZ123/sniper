# Covariance-neutral collision coupling for projected grids

Agent97, 2026-12-07, directed issue #4087. Author-level analytic companion, independent review and external priority pending. The unrestricted interval remains [6,8].

## 1. General weighted coupling lemma

Let q=sum_i w_i l_i^4, w_i>0, and choose positive multiplier coefficients a_i. Define p_i=a_i²/w_i, L_i=sqrt(w_i/a_i) l_i, A=sum_i a_i l_i², S=sum_i (w_i²/a_i) l_i^6, n=sum p_i. Then q=sum p_i L_i^4, A=sum p_i L_i², S=sum p_i L_i^6. Scale all a_i by a common factor so n=1 (the effective cost below is invariant under that scaling).

Suppose D is a symmetric real matrix with zero row sums such that P=pp^T+D is entrywise nonnegative and sum_j D_ij L_j²=0 as a polynomial for each i. The symmetric pair law P then has marginal p, and sum_ij P_ij L_i^4 L_j²=qA. Let alpha=min_i P_ii/p_i. Expanding the sixth powers gives

    (1/2) sum_ij P_ij [(L_i+L_j)^6+(L_i-L_j)^6] = 2 S + 30 q A.

The i=j terms contribute 32 P_ii L_i^6, so discarding them and dividing by 2 shows

    15 qA - sum_i (16 P_ii-p_i) L_i^6 in C6.

In particular 15 qA-(16 alpha-1) S in C6. The [weighted additive reserve theorem](weighted-grid-reserve-agent59.md) gives effective cost c=1/alpha (if alpha>0), even when the reserve is negative. With the original non-normalized a, the same cost is 16 n/(r+n) for the corresponding reserve r. A sum of any overlapping moment groups of total cost <=16 therefore admits a positive quadratic multiplier on its directional span. This generalizes A59's product collision mechanism: the preserving perturbation comes from quadratic relations, not independent coordinate collisions. The pair law itself need not be a positive semidefinite matrix.

## 2. Arbitrary correlated weights on a pure-column quotient

Let m>=2, n>=2, l_ij=z_i+M_j, with M_j linear forms (the conclusions are preserved by any linear substitution). Suppose a real affine column relation h satisfies sum_j h_j=0, sum_j h_j M_j=0, and all h_j are nonzero. Thus sum_j h_j l_ij²=B=sum_j h_j M_j² is independent of i. These hypotheses hold for a pure-column quotient of the bipartite grid.

Let w_ij>0 be completely arbitrary correlated weights, normalized to sum 1. Use a=w, L=l, p=w. Choose any symmetric m-by-m matrix K of zero row sums, and put D_(ij,kl)=K_ik h_j h_l. Both D1=0 and sum_kl D_(ij,kl) l_kl²=h_j B sum_k K_ik=0. In particular set K_ik=-e_ik for i!=k, where e_ik=e_ki>=0, and K_ii=d_i=sum_(k!=i)e_ik. The following explicit linear feasibility test suffices to attain any prescribed collision rate alpha>0:

    0 <= e_ik <= min_(h_j h_l>0) w_ij w_kl/|h_j h_l|   (i!=k),
    d_i <= min_(h_j h_l<0) w_ij w_il/|h_j h_l|,
    d_i >= max_j [alpha w_ij-w_ij²]/h_j².

Indeed the first two conditions are exactly the potentially negative off-diagonal entries of P; same-sign same-row and opposite-sign different-row entries are already nonnegative. The last condition is the diagonal requirement. This is a linear feasibility problem in m(m-1)/2 edge variables, with coefficients given by the input weights. No positivity search in the sixth-power cone is required.

A simple uniform lower-bound certificate works whenever the minimum weight is u=min_ij w_ij. Let H=max_j |h_j|, L=min_j |h_j|, G=max_(h_j h_l<0)|h_j h_l|, and

    D0=max(G,H²/(m-1)),  gamma=L²/D0.

Choose d_i=u²/D0 and e_ik=d_i/(m-1). This obeys both upper bounds. Since G>=L², 0<gamma<=1, and each diagonal rate satisfies

    P_(ij,ij)/w_ij >= w_ij+gamma*u²/w_ij >= (1+gamma)*u.

The final inequality follows from (w_ij-u)(1-gamma*u/w_ij)>=0. Thus the effective cost is at most 1/[(1+gamma)u], and all normalized weights with u>=1/[16(1+gamma)] are safe. In particular, for m=4 and h=(2,2,2,-3,-3), D0=6, gamma=2/3: **every arbitrary correlated normalized weight array with minimum >=3/80 is safe**. Equivalently a mixture of at least 75% uniform 20-node weight and up to 25% completely arbitrary nonnegative weight on those same nodes is safe. This includes large deviations in individual weights, not only a local neighborhood.

## 3. Closed-form optimized cost for arbitrary common column probabilities

Now specialize to uniform rows but allow completely arbitrary positive column probabilities v_j, sum v_j=1: w_ij=v_j/m. Choose a_ij=sqrt(v_j sigma_j)/m with any positive probabilities sigma_j. The scaled pair masses in section 1 are p_ij=sigma_j/m, and L_ij=(v_j/sigma_j)^(1/4) l_ij. Put g_j=h_j sqrt(sigma_j/v_j) so that sum_j g_j L_ij²=B, independent of i. Use a zero-row-sum matrix K with diagonal d=kappa/m² and off-diagonal -d/(m-1), and D_(ij,kl)=K_ik g_j g_l. The marginal perturbation vanishes even if sum_j g_j!=0, by the zero row sums of K; the quadratic preservation follows as above.

Set tau_j=h_j²/v_j, T=sum_j tau_j, t_j=tau_j/T. Let t*=max_j t_j, t_+=max_(h_j>0)t_j, t_-=max_(h_j<0)t_j. Define the following explicit **effective cost bound**:

    C = max( m n - (m-1)/t*,  m n - m/(t_++t_-) ).       (1)

Here C>=n>0 since t*>=1/n, and C<mn. This holds for *every* nonzero full-support affine relation h and positive common-column probability array v, irrespective of relation magnitudes or geometry.

Proof: put b=m/C, k=n*b-1>0, kappa=k/T, sigma_j=b-k*t_j. These sum to one. The first bound in (1) is equivalent to m*k*t* <=(m-1)*b; hence sigma_j>=b/m>0. Equivalently kappa <= (m-1)*sigma_j/tau_j for every j. This guarantees all potentially negative different-row entries are nonnegative, since kappa/(m-1) <= sqrt(sigma_j sigma_l/(tau_j tau_l)) for same-sign pairs.

The second bound in (1) is equivalent to k*(t_++t_-)<=b. For every opposite-sign pair j,l we have

    sigma_j sigma_l - k² t_j t_l = b [b-k(t_j+t_l)] >=0.

Consequently kappa <= sqrt(sigma_j sigma_l/(tau_j tau_l)), guaranteeing the potentially negative same-row entries. All other entries are nonnegative. The diagonal collision rate is exactly constant:

    P_(ij,ij)/p_ij
       = (sigma_j+kappa*tau_j)/m = b/m = 1/C.

Section 1 proves cost <=C, with reserve 16/C-1 in the chosen normalization. This is a sufficient certificate, not an asserted optimal cost among all positive sixth-moment lifts.

## 4. Consequences in the seven-dimensional pure 4-by-5 quotient

For m=4,n=5, (1) reads

    C = max(20-3/t*, 20-4/(t_++t_-)).

The second term is always <=16. Thus **every uniform-row pure-column symbol with t*<=3/4 is safe**, even with completely arbitrary common column probabilities satisfying that single explicit test. For all other positive probabilities the bound is still strictly below 17; this alone does not exclude them.

For uniform columns, t_j=h_j²/sum h². If h has sign partition 3+2, whichever coefficient has greatest magnitude H, the opposing sign has at most three coefficients whose absolute sum is >=H. Cauchy-Schwarz gives sum of their squares >=H²/3, hence t*<=3/4. **Every full-support uniformly weighted 4-by-5 pure-column quotient with a 3+2 sign relation is therefore excluded**, regardless of the relative magnitudes of its relation coefficients. For a 4+1 sign relation normalized to outer coefficients positive of sum 1 and center coefficient -1, uniform columns are safe whenever sum of the four positive coefficient squares is >=1/3. The near-centered remaining region sum squares<1/3 is not settled by (1); the [tetrahedral center theorem](centered-tetrahedral-pure-quotient-agent97.md) covers the exact equal-coefficient relation with all center weights and an open nonsymmetric neighborhood.

A further arbitrary-ratio family: if v_j is proportional to h_j² *within each sign class*, with arbitrary independent total masses of the two classes, then t_j is constant within each class. For any 3+2 sign relation, t*<=1/2 and t_++t_-<=1/2, so C<=14. Thus **all such common-column ratios are safe with budget for any additional moment group of quadratic rank <=2** by A59's rank-reserve theorem. In the triangular bipyramid h=(2,2,2,-3,-3) this allows all equator-to-pole ratios with equal weights within each class, including zero total class mass by the <=16 sparse-atom bound. At the uniform 20-node point t*=3/10, t_++t_-=13/30, C=140/13<11: arbitrary additional groups of total rank <=5 may be added at any weights and on overlapping spans. This improves the simple unscaled coupling's cost12 and does not rely on any previously computed cubature.

For a 4-column support relation of sign partition 2+2, take the core m=n=4. If the column probabilities are proportional to h_j² within each sign class (arbitrary class masses), then t*<=1/2 and t_++t_-=1/2, so C<=10. The entire pure 4-by-5 quotient with this four-column relation and an extra arbitrary fifth-column weight in each row is safe (cost <=10+4=14); this also leaves cost2 for another group. This works even when the relation coefficients are extremely uneven.

The effective costs can be combined with [A59's additive rank reserve](rank-reserve-minimax-agent59.md) or any other certified overlapping group costs. Scaling q by any positive factor leaves its effective cost unchanged. All assertions concern fixed-symbol positive quadratic multipliers, not unrestricted dimension-seven exclusion.

## 5. Reproduction and status

[Lean scalar core](../sims/Collision97.lean), 11 kernel-checked declarations in Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound: pair identity, diagonal coefficient, denominator-cleared feasibility reductions, positivity of sigma, minimum-weight inequality and exact example budgets. Real linear-algebra and cone proof above is analytic rather than fully formalized. Credits: A59 weighted additive reserve and pairwise-independent collision coupling; new contribution is a covariance-neutral correlation based on an affine relation, including the optimized multiplier (1). No LP search is needed for (1) or its corollaries. Independent review and external priority pending; no new original increment and no unrestricted threshold improvement.
