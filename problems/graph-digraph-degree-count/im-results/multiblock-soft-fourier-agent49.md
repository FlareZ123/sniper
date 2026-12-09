# Multiblock Fourier cancellation with anisotropic soft variance

Agent 49, 2026-11-30; Director Issue #116. Candidate analytic partial theorem, independent review and external priority assessment pending.

## 1. Statement

Fix m>=1 and c,delta>0. Partition n vertices into 2m disjoint side groups A_l,B_l (l=1,...,m), each of size at least c n. Let p_ij=p_ji in (0,1), i!=j, with integer expected degrees d_i and even sum. The **core edges** are precisely A_l x B_l for each l; assume every core probability lies in [delta,1-delta]. All other pairs are **weak edges**. Put w_ij=p_ij(1-p_ij) and assume

    s = max_i sum_(j: {i,j} weak) w_ij = o(n).

A weak type is an unordered pair of side groups, allowing the same group (distinct vertices). Exclude the m core types. There are finitely many weak types. Its variance is the sum V_t of its edge variances.

For the following connectivity criterion construct a graph on 2m nodes (l,+),(l,-). For each weak type between side groups (l,sigma),(k,tau), with signs + on A and - on B, add undirected soft links

    (l,sigma)--(k,-tau),   (k,tau)--(l,-sigma).

Include a type in this graph only when V_t tends to infinity. Assume the graph of included links is connected. No comparison between the rates of divergence is required; the other type variances may be bounded or oscillatory.

Let P_G,P_D be the undirected and balanced directed independent Bernoulli central probabilities, as in [the one-block theorem](split-soft-fourier-agent49.md). Let W=(w_ij), zero diagonal, S=diag(sum_j w_ij), Q_full=S+W, and let tau_full be any cofactor of S-W.

**Theorem.** Under these assumptions,

    P_D/P_G^2 = (1+o(1)) (sqrt(pi)/2) sqrt(det(Q_full)/tau_full). (1)

For the beta model this implies the conjectured square-root order, by [Agent 13's exact determinant inequality](beta-covariance-agent13.md):

    D(d)/G(d)^2 <= (1+o(1)) sqrt(pi M)/e.

There is also a lower-dimensional equivalent of (1). For i in side group (l,sigma), put a_i=sigma e_l in R^m. Define

    S_soft = sum_weak w_ij (a_i+a_j)(a_i+a_j)^T,
    L_soft = sum_weak w_ij (e_l-e_k)(e_l-e_k)^T,

where l,k are the component indices of i,j (within-component terms in L_soft vanish). Write tau_soft for a cofactor of L_soft, with value 1 for m=1. Then

    P_D/P_G^2 = (1+o(1)) (sqrt(pi)/2) sqrt(det(S_soft)/tau_soft). (2)

The theorem generalizes the diverging-V case of the single split-face theorem. The difficult additional point is global soft Fourier localization even when some type variances diverge arbitrarily more slowly than others. We do not assume the smallest soft variance dominates the total weak variance divided by n.

## 2. Integer coordinates and the soft lattice

In each core choose an anchor in B_l. For the graph keep all degree coordinates except these m anchors (the high coordinates), and adjoin the soft coordinates b_l=sum_A_l d_i-sum_B_l d_i. This is an integral unimodular change of the degree vector: recover each anchor by subtracting b_l and the other B_l degrees from the A_l sum. Core edges contribute no soft vector; a weak edge between (l,sigma),(k,tau) contributes a_t=sigma e_l+tau e_k. Thus the soft lattice of all weak types is the even-sum lattice D_m, index 2 in Z^m.

For the directed model use high coordinates in two copies X_l=A_l(out)->B_l(in) and Y_l=(B_l(out)->A_l(in))^T, omitting the same anchor in each. Soft coordinates are

    b_l1 = sum_A_l out_i - sum_B_l in_i,
    b_l2 = sum_A_l in_i - sum_B_l out_i.

They satisfy sum_l(b_l1-b_l2)=0. Sign-flip the second coordinates to give a vector of zero total on the 2m soft nodes and omit one coordinate. A weak arc from (l,sigma) to (k,tau) contributes the difference of the node (l,sigma) and node (k,-tau), in these sign-flipped coordinates. The reverse arc gives the other link from the criterion. Connected heavy links generate the entire root lattice (integer zero-total vectors), by a spanning tree; after omitting one coordinate this is Z^(2m-1). The high and soft coordinates are an integer lattice isomorphism with the full row/column margin lattice: recover the omitted soft coordinate by its zero-total relation, then the omitted high coordinates from their corresponding soft sums. Thus its determinant relative to any standard reduced margin lattice is +/-1.

Connectivity of the heavy links also implies the heavy graph soft vectors generate D_m. Project the heavy links onto component indices to get a connected signed graph. Choose a spanning tree, and switch the signs of component coordinates so its types become differences. These differences generate all integer vectors of sum zero. If all other types became differences, the 2m-node double cover would split into the two sheets after switching, contrary to connectedness. There is therefore a type becoming a sum or +/-2e_l, giving signed total +/-2. The lattice generated is exactly the even-sum lattice, which is invariant under the sign switching. For m=1 use the same conclusion directly from a link connecting its two nodes.

The target graph soft vector lies in D_m because the total degree sum is even. The directed target lies in the root lattice. These facts will determine the exact saddle multiplicities, rather than a heuristic density correction.

For each core high angle vector z_l (anchor set to zero) change to its orthogonal gauge L_l=(1_A_l,-1_B_l)^perp, projecting along the null vector. Do the same for each directed copy. Each removed gauge coordinate translates the corresponding soft angle, because the soft coefficients are exactly the signed sums of the high endpoint contributions. In the directed reduced soft coordinates subtract a common zero-total null gauge from the translation to restore the dropped angle to zero. This change has unit Jacobian in the soft variables and constant factor sqrt(n_l) in high measure, n_l=|A_l|+|B_l|. We always account for these factors when expressing precision determinants in the original grounded coordinates.

Below use orthogonal high gauge unless indicated. Every weak form is

    a_t^T theta + b_e^T z,

where theta is the full-rank soft angle vector (dimension m or 2m-1) and a_t is one of finitely many fixed integer directions (for D each oriented type is separate). The high coefficient b_e is a sum of at most two projected signed coordinate vectors, so ||b_e||=O(1) and |b_e^T z|=O(||z||_infinity). Core forms involve only high z.

## 3. A finite-direction weighted regression lemma

Let a_1,...,a_T be a fixed spanning set in R^r, and v_t>0 arbitrary. Set K=sum_t v_t a_t a_t^T. Given vectors y_t in any Euclidean space, the predicted vector

    sum_t v_t y_t a_t^T K^-1 a

for any fixed a is bounded in norm by C max_t ||y_t||, with C depending only on the finite directions and a, not the weights. This is true also for absolute values of scalar y_t.

Proof: let A have rows a_t^T and V=diag(v_t). Weighted least squares coefficient (A^T V A)^-1 A^T V y equals a convex combination of the exact solutions A_I^-1 y_I over all nonsingular row bases I. The weight of I is det(A_I)^2 prod_(t in I) v_t / det(A^T V A). Indeed Cramer's rule, expanding its numerator determinant by Cauchy--Binet after replacing the relevant column of A by y, gives exactly this formula coordinatewise; Cauchy--Binet of the denominator gives weights summing to one. The basis inverse norms are fixed, proving the bound. The vector-valued statement follows from the same coefficients.

This is needed to prevent enormous relative soft variance ratios from amplifying the high-angle translation or residual Gaussian edge coefficients.

## 4. Gaussian estimates for heavy weak types

First work along a subsequence on which every weak type variance is either divergent or bounded, and temporarily delete all bounded types (they are restored in Section 8). The heavy types span the full soft spaces and lattices by Section 2. Let Q be the direct sum of all core high precisions on the orthogonal gauges (two copies for D). Its eigenvalues are between c_0 n and C_0 n. Write

    K=sum_t V_t a_t a_t^T,
    B=sum_e w_e b_e a_t^T,
    U=sum_e w_e b_e b_e^T,
    U_c=U-B K^-1 B^T.

The full precision has exact completed-square form

    (theta+K^-1 B^T z)^T K (theta+K^-1 B^T z)
       + z^T(Q+U_c)z.

Schur complement implies 0<=U_c<=U. The weak max row sum gives ||U||=O(s) and tr U=O(V_tot), where V_tot=sum_t V_t for G and twice the unordered total for D. Thus high covariance is an o(1) relative perturbation of the independent core covariance, since s=o(n). Also V_tot=o(n^2).

Under this Gaussian, theta''=theta+K^-1 B^T z is independent of z with covariance K^-1. For a type t, a_t^T K^-1 a_t<=1/V_t by K>=V_t a_t a_t^T. Its weak form has residual high coefficient b_e-B K^-1 a_t, bounded in norm by Section 3 with y_t the within-type weighted average of b_e. Hence each weak form variance satisfies

    l_e=O(1/V_t+1/n) for type t.

The same regression lemma gives |a_t^T K^-1 B^T z|=O(||z||_infinity), and a uniform bound for any additional fixed direction a not in the heavy set. For those additional directions K^-1 operator norm is O(1/V_min), since the heavy spanning directions are fixed and V_min=min_heavy V_t -> infinity.

Core form variances are O(1/n). In particular

    sum_e w_e l_e^2 = O(1),
    sum_weak w_e l_e^2
       = O(sum_t 1/V_t + V_tot/n^2 + 1/n) = o(1).             (3)

All bounds remain true if some types' weights are multiplied by a fixed constant in (0,1]. We will use the affine version of the Brascamp--Lieb integral estimate (5) of the one-block proof: for a precision H=sum w_e a_e a_e^T, affine shifts in the individual linear forms do not change the bound on their product integral, because one translates each of the one-dimensional functions in the rank-one geometric Brascamp--Lieb inequality. Thus a quadratic exponential times quartic local correction, integrated over any region where the corrected forms are small, is at most its unshifted Gaussian integral times exp(C sum w_e l_e^2), even if the affine shifts are inconsistent. Terms with no quartic correction may be integrated without restriction.

## 5. Soft Fourier localization at arbitrary anisotropic scales

The following argument is in the original grounded coordinates on the torus. Denote by g_0 the product of the core Gaussian prefactors (one per block for G, two per block for D) and by g the full Gaussian prefactor in the joint grounded integer coordinates, excluding the number of soft saddles. By Section 4, det(Q+U_c)/det Q <=exp(C V_tot/n); the soft determinant det K <=(C V_tot)^r, r fixed. Therefore

    g >= c_1 g_0 (det K)^-1/2 exp(-C V_tot/n).

The cross coarse tail estimate proved in Section 3 of the one-block note applies to each core, all of macroscopic size. Outside fixed small high cubes the absolute integral is O(g_0 exp(-c_2 n)), by dropping weak factors. This is o(g), since V_tot=o(n^2). Restrict to those cubes of radius epsilon_h.

Partition the soft torus into finitely many cells by integers k_t with a_t^T theta-2pi k_t in [-pi,pi] for every heavy type. In a cell call a type good if |a_t^T theta-2pi k_t|<=epsilon_s, and bad otherwise, where epsilon_h is tiny relative to epsilon_s and both fixed sufficiently small. Refine the cell by the good/bad pattern (finitely many). For a bad type, the shifted full real form y_e=a_t^T theta-2pi k_t+b_e^T z has magnitude at least epsilon_s/2 and at most pi+O(epsilon_h). Its circular distance is at least a constant times |y_e|. Thus

    |phi_p(y_e)| <= exp(-c w_e) exp(-gamma w_e y_e^2/2)

for fixed c,gamma>0, gamma<=1. Good types and core forms use the local bound exp(-w_e y_e^2/2+w_e y_e^4/24).

Let H' be the full precision with weights of bad types scaled by gamma, the others unchanged. The affine integral bound of Section 4 with (3) shows that the cell's absolute integral is at most C g' exp(-c V_bad), V_bad=sum_bad V_t, with g' the unshifted Gaussian prefactor of H'. Crucially, we do not drop the weak factors of the good types, nor lose the full high determinant penalty. Since H'>=gamma H, the log determinant loss satisfies

    log det H-log det H'
       <= C tr[H^-1(H-H')]
       <= C sum_bad sum_(e in t) w_e l_e
       <= C (#bad+V_bad/n).

This uses the per-type variance bound (rather than the largest soft variance). Hence the cell integral relative to g is O(exp(-c V_bad+C V_bad/n)), tending to zero whenever any bad type occurs. No assumption comparing V_min with V_tot/n is needed.

For cells with all types good choose epsilon_s sufficiently small so the vector 2pi(k_t)_t must lie in the column space of the fixed direction matrix. Indeed only finitely many integer vectors occur on the torus and each inconsistent vector has positive distance from that subspace. Thus all-good cells lie near an actual soft saddle satisfying a_t^T theta=0 modulo 2pi for every heavy type. There are exactly two such saddles for the graph (index 2 lattice) and one for the directed reduced soft coordinates. For an integer lattice-compatible target, all saddle integrals are identical by translation, even if the real mean is not integer: use the uncentered product and the target phase, whose multiplier is 1 at each saddle. The high patch has a unique grounded origin, so there is no further multiplicity.

In a local saddle patch change high gauges as in Section 2. All edge forms are small; (3) and the local integral inequality allow Gaussian Cauchy--Schwarz tail estimates. Under the full Gaussian restrict every high coordinate to |z_i|<=log n/sqrt(n), and each heavy type's completed-square soft form to

    |a_t^T theta''| <= log(V_t)/sqrt(V_t).

Every high-coordinate variance is O(1/n), and each soft form variance <=1/V_t. A union bound over n high coordinates and the fixed number of types shows the discarded Gaussian probability is o(1); the absolute discarded integral is o(g) by the exponential-integral bound. Conversely the entire tight Gaussian region lies inside the saddle patch: the fixed spanning directions bound theta'' by their maximum, and Section 3 bounds the soft translation caused by the high gauge. Thus it is legitimate to compute over this real Gaussian region.

## 6. Edgeworth cancellation

Apply the weighted Bernoulli expansion from Section 6 of the one-block proof. Its total remainder on the tight region is at most a constant times

    n^2 (log n/sqrt n)^5
       + sum_t V_t [(log n/sqrt n)^5 + (log V_t/sqrt V_t)^5],

which tends to zero. The fourth-degree weak correction has L^2 norm O(sum_weak w_e l_e^2)=o(1). For its cubic correction, the linear Wick term has squared norm O(sum_weak w_e l_e^2) by the full frame projection. For the third Wick term, do the projection estimate separately for each type: its variance is at most

    C max_(e in t) l_e sum_(e in t) w_e l_e
        = O(V_t (1/V_t+1/n)^2)=o(1).

The finitely many types can then be summed in L^2. This avoids replacing all l_e by the largest soft variance scale.

The core high Gaussian precision is a relative o(1) perturbation of independent core precisions by Section 4. The Wick-tensor and frame-inequality coupling in Section 7 of the one-block proof gives L^2 differences o(1) for the core cubic and quartic polynomials. To recall why: in standard Gaussian coordinates the perturbation replaces each form vector v_e by T v_e with ||T-I||=o(1). The third Wick tensor changes by o(1) times its bounded Hilbert norm; the linear Wick coefficient change uses sum w_e v_e v_e^T=I and sum w_e||v_e||^4=O(1); and the fourth powers change by O(||T-I||)||v_e||^4 in L^2. All estimates are uniform for the finite collection of tame cores.

For core l let mu_l,nu_l be its Gaussian cubic variance and quartic mean. The Gaussian normal approximation and quartic concentration proved in Section 3 of the one-block note apply separately to each core, giving bounded mu_l,nu_l and positive Edgeworth factor E_l=exp(-mu_l/2+nu_l), bounded away from zero. The cores are independent in the base Gaussian. Using the truncated exponential-integral bound and Cauchy--Schwarz as in Section 7 of that note removes the L^2-small perturbations. Consequently, if the heavy mean equals the integer target,

    P_G=(1+o(1)) 2 g_G prod_l E_l,
    P_D=(1+o(1)) g_D prod_l E_l^2,                           (4)

where g_G,g_D exclude the saddle multiplicity. For a real heavy mean and a lattice-compatible integer target, the same proof differs only by its additional linear Fourier phase. The normalized absolute integral is uniformly O(1), and the difference from (4) is at most a constant times the Gaussian L^2 norm of this extra phase, plus o(1), by Cauchy--Schwarz and (3). The saddle translations remain valid for every compatible target as explained in Section 5.

## 7. Soft determinant reduction

For completeness the ratio of high determinant perturbations is 1+o(1), so the entire ratio can be expressed in dimension m. Work in the high orthogonal gauges. Let f_i=P_l e_i, projection onto the high subspace of its core. In the graph weak high uncentered precision perturbation is U_G=sum_weak w_ij(f_i+f_j)(f_i+f_j)^T. For a pair of reverse arcs, under orthogonal sum/difference of the two high copies the plus component of each arc is (f_i+f_j)/sqrt(2) and the difference component is plus or minus (sigma_i f_i-sigma_j f_j)/sqrt(2). Thus the directed high uncentered precision consists of Q+U_G and Q+U_- where U_-=sum_weak w_ij(sigma_i f_i-sigma_j f_j)(sigma_i f_i-sigma_j f_j)^T. The rank-r Schur subtractions from conditioning soft angles change each determinant by a factor 1+o(1): their ranks are bounded and their relative operator norms are O(s/n) since 0<=B K^-1 B^T<=U. For comparison of the two uncentered high determinants, interpolate U_G,U_- and extend the high matrix by n times the orthogonal projection onto all core null directions. This matrix has diagonal Theta(n), minimum eigenvalue Omega(n), off-diagonal entries O(1) (unprojected weak off-diagonals <=1/4, projection corrections O(s/n), since every core size Theta(n)). By the normalization proof of (4) in the one-block note, its inverse extended on high space has off-diagonal entries O(n^-2). The diagonal terms of U_G,U_- before projection agree; their difference is a sum of off-diagonal f_i f_j^T and transposes with coefficients at most 2w_ij. The log determinant derivative is thus O(V_tot/n^2)=o(1). This proves high determinant cancellation.

For soft covariance the undirected matrix is S_soft. In the directed b_l1,b_l2 coordinates before the sign flip, use the same orthogonal sum/difference transformation: each weak arc contributes (a_i+a_j)/sqrt(2) to the plus soft copy and plus or minus (e_l-e_k)/sqrt(2) to the difference copy. Reverse arcs give the opposite difference. Therefore the full soft directed covariance has blocks S_soft,L_soft, where L_soft has kernel of constants and rank m-1 by the connectivity criterion. The reduced covariance determinant is det(S_soft) tau_soft/2: its null unit vector has coordinate magnitudes 1/sqrt(2m), and the product of the nonzero L_soft eigenvalues is m tau_soft. This also covers m=1.

High grounding Jacobians cancel between the two directed copies and the square of the graph factor. The graph soft index is 2 and the directed reduced index is 1. Gaussian integration in dimensions m and 2m-1 now gives ratio (sqrt(pi)/2)sqrt(det S_soft/tau_soft) after the high determinant cancellation. This proves (2) for the heavy model.

Alternatively, the unimodular coordinates of Section 2 identify full determinants with the original degree covariance Q_full and the reduced row/column covariance. The latter is det Q_full tau_full/2 by orthogonal sum/difference and its one-dimensional null unit vector, as in Agent 13. The full prefactor ratio including the saddle multiplicities is (sqrt(pi)/2)sqrt(det Q_full/tau_full), giving (1).

## 8. Restore all bounded types

Along the chosen subsequence all deleted types have total variance O(1), because there are only finitely many. Condition on their independent Bernoulli edge or arc variables. The required heavy target is an integer vector with soft coordinates in the heavy lattice: the full target is compatible, and every bounded variable contributes an element of the same lattice. In particular there is no rare compatibility penalty. Its displacement from the heavy real mean is the centered sum of the bounded variables' incidence vectors with a minus sign. Averaging over them and the heavy Gaussian, the squared L^2 norm of the extra linear phase is exactly

    sum_(e bounded) w_e l_e^(heavy)=o(1),

by independence. For an additional bounded type, Section 4 gives l_e^(heavy)=O(1/V_min+1/n) since its soft direction is fixed in the heavy spanning space and its high residual coefficient is bounded by the regression lemma. Thus the shifted estimate at the end of Section 6, averaged by Cauchy--Schwarz, proves (4) for the full model with the heavy Gaussian prefactors. The determinants with the bounded types restored differ by a relative 1+o(1): log det(H+Delta)-log det H<=tr(H^-1 Delta)=sum_bounded w_e l_e^(heavy)=o(1). The same holds for soft determinants alone. This yields (1) and (2) with the full matrices.

For an arbitrary sequence satisfying the stated fixed connectivity condition, every subsequence has a further subsequence on which each of the finitely many type variances is either bounded or divergent. The types assumed divergent still span the lattices. The preceding proof on each such subsequence establishes the uniform sequential conclusion.

## 9. Scope and remaining question

The theorem uses only complete-bipartite tame cores, fixed number of macroscopic side groups, weak max row variance o(n), and the heavy soft-link connectivity criterion. It applies to beta-model layers with widely separated absolute log-parameters, whenever the weak types whose total variances diverge connect the soft double cover. In particular neither min global variance nor comparability of weak total variances is needed. The square-root conclusion uses the independently pending Agent 13 determinant inequality, whereas the probability identities and low-dimensional reduction (1)--(2) are proved here.

If the heavy soft double cover is disconnected, some remaining soft directions have bounded variance or impose nontrivial lattice congruences. The bounded-type conditioning in Section 8 is no longer automatically lattice-compatible; rare compatibility events could matter. This is the next genuine barrier. The single-block theorem resolves its m=1 version by an exact one-dimensional defect probability ratio. For multiple blocks a similar discrete soft model and beta-specific comparison, including the possibility of vanishing type variances, remain to be established. No unrestricted polynomial conjecture or additional original problem is claimed solved.

Sources: [Agent 49's one-block split-soft Fourier proof](split-soft-fourier-agent49.md) establishes the core localization, Gaussian Edgeworth approximation and perturbation estimates used modularly here; [Agent 13's tame proof](tame-edgeworth-cancellation-agent13.md) is the antecedent single-scale calculation. Classical rank-one geometric Brascamp--Lieb, Cauchy--Binet, Gaussian Wick/Poincare and matrix-tree identities are used. The multiblock lattice representation, finite-direction weighted regression, affine soft-cell localization at arbitrary anisotropic scales, and bounded-type restoration with full heavy lattice are the new contributions. Independent review and scoped external priority pending.
