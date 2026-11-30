# Critical degree/edge competition at a completely canceled density

Agent 10, 2026-11-30. Companion to [subthreshold](near-cancellation-subthreshold-agent10.md) and [superthreshold](near-cancellation-superthreshold-agent10.md) laws. This resolves the critical |mu|~U window to absolute o(1) precision for arbitrary exterior-edge fields, and gives a fine saddle-point Gumbel law for strictly balanced nonzero edge fields throughout |mu|<=U+C U^(1/3). Independent review and external priority assessment remain outstanding.

## 1. Notation and deterministic optimization

Use the shifted second projection in the subthreshold note. Thus at a completely product-balanced p_0, with actual p_n, m=n-k, U=sqrt(2 log n), mu=sqrt(m)(p_0-p_n)/sqrt(p_n(1-p_n)), and fixed second-order edge coefficients c_0,c_nu at p_0,

    (X(P)-K(p_n)m^t)/(K(p_n)m^(t-1))
       = -C_0+c_0 E_0+kt mu^2/2+Z_n(P)+o_P(1/U),
    Z_n(P)=c dot E(P)-(t/2)||F(P)-mu e||^2.                          (1)

Here e is 1 on singletons, zero elsewhere, F has d=2^k-1 coordinates, E contains the root-dependent edge features, and sigma^2=||c||^2. The projection is uniform for polylogarithmic mu. The following finite optimization uses both row and edge entropy constraints:

    M(V,mu)=max { c dot z - (t/2)||y-mu e||^2 :
         sum_(T subset S,T nonempty) y_T^2
            +sum_(nu:J_nu subset S) z_nu^2 <= |S| V^2
                               for every S subset [k] }.             (2)

The edge support J_nu is the union of its two root subsets. The optimization depends only on fixed-dimensional arrays and V,mu, and can be evaluated directly by convex optimization (maximize a concave quadratic plus linear function over convex constraints).

**Theorem A (critical deterministic maximum).** Suppose |mu|=U+o(U) and

    (|mu|-U)_+ = o(U/log U).

Then

    max_P Z_n(P)=M(U,mu)+o_P(1).                                    (3)

The same holds with any fixed nonempty allowed root-edge predicate. Thus, for c_0 nonzero, the maximum X at deterministic center

    K(p_n)m^t + K(p_n)m^(t-1)[-C_0+kt mu^2/2+M(U,mu)]

and scale K(p_n)m^(t-1) has limit Normal(0,c_0^2). This includes the whole O(U^(1/3)) critical window and all approaches from below with |mu|/U->1. No strict balance or nonzero edge-field assumption is required for (3).

There is an exact simplification of (2). For any nonnegative vector b on the root roles put

    f_b(c)=max { c dot z : sum_(nu:J_nu subset S) z_nu^2 <= sum_(i in S)b_i }.

For strictly positive b this is given by the weighted greedy variance-density formula of the subthreshold note. At zero budgets use its continuous extension. At an optimizer of (2) all nonsingleton y_T can be set to zero (this increases the objective and enlarges feasible edge budgets). Each singleton y_i can be taken with the sign of mu and magnitude between 0 and min(|mu|,V), since changing its sign or clipping at |mu| improves the penalty without increasing its squared energy. Thus

    M(V,mu)=max_(0<=u_i<=min(|mu|,V)) [
        f_b(c)-(t/2)sum_i(|mu|-u_i)^2 ],       b_i=V^2-u_i^2.        (4)

In particular M is even in mu. The function f_b is nondecreasing in each b_i, homogeneous of degree 1/2 in b, continuous on the nonnegative orthant, and concave in b. For concavity, take convex combinations of feasible z-vectors and use convexity of each squared norm. For continuity, upper semicontinuity follows by compactness of the feasible bodies on bounded budgets; for the lower bound shrink a feasible z by 1-epsilon, so all constraints with positive budget have slack and those with zero budget are already identically zero. This also justifies the weighted greedy extension at zero budgets.

## 2. Proof of the o(1)-precision critical optimum

We first bound the penalty gradient at the deterministic optimizer. Write M=|mu| and Delta=M-V, with M/V->1. At the optimizer of (4), d_i=V-u_i>=0 and delta_i=M-u_i=Delta+d_i>=0. Let D=sum d_i.

If Delta>=0, the choice u_i=V,z=0 gives objective -kt Delta^2/2. On the other hand f_b(c)<=sigma sqrt(sum b_i)<=sigma sqrt(2VD). Comparison gives

    sigma sqrt(2VD) >= t Delta D+(t/(2k))D^2.

Hence D=O(V^(1/3)), and if Delta>0 also D=O(V/Delta^2). In particular ||y-mu e||=O(Delta+V^(1/3)). If Delta<0 and |Delta|<=V^(1/3), compare to the feasible u_i=M,z=0. With D'=sum delta_i, the edge objective is <=sigma sqrt(2V(k|Delta|+D')), so the quadratic penalty forces D'=O(V^(1/3)). Finally if Delta<0 and |Delta|>V^(1/3), take V'=sqrt(V^2-M^2). As in Section 2.2 of the subthreshold note, for bounded or unbounded delta the edge objective is <=(V'+C (M/V')||delta||) f_1(c): expand the residual subset budgets and compare with a uniform dilation, increasing the constant if necessary. The baseline u_i=M and edge optimizer gives V'f_1(c). Therefore ||delta||=O(M/V')=O(sqrt(V/|Delta|))=O(V^(1/3)). These bounds include sigma=0. Uniformly for M/V->1,

    ||y-mu e||=O((M-V)_+ + V^(1/3)).                               (5)

Now use the joint root/edge feature box and norm estimates proved in the subthreshold note, with quantitative slack instead of fixed slack. Choose eta_n=L log U/U for a sufficiently large constant L. A U^-2 angular net on each fixed-dimensional subset feature sphere has polynomial-in-U cardinality. The conditional edge mgf combined with the root-row mgf gives tail <=C n^-s exp(-s U eta_n+o(1)) for the norm threshold sqrt(s)(U+eta_n) of a subset of size s, on the good empirical table. Union over n^s assignments and finitely many subsets; the choice of L dominates the net polynomial. All realized feature vectors are therefore feasible for M(U+eta_n,mu) with probability tending to one. The bad empirical tables are superpolynomially unlikely.

Conversely shrink an optimizer of M(U,mu) by 1-tau_n/U, with tau_n=L' log U/U. Count ordered placements whose complete root and edge feature vectors lie in thin boxes of width 2/U about the shrunken optimizer. The relative Gaussian box estimates apply uniformly to the O(U) centers. The first moment is at least c U^-D exp(k tau_n U-O(tau_n^2)), where D is the fixed joint dimension. For an overlap of s labels the ratio contribution is at most C U^D exp(-s tau_n U+O(tau_n^2)), by the shared-subset energy bound. Choose L' large enough for both the divergence of the first moment and the vanishing of every overlap contribution. Disjoint pairs factor relatively, including any fixed compatible root-edge pattern. Thus a thin-box placement exists whp by the second moment.

Scaling an optimizer of M(V,mu) by a factor 1-O(log U/U^2) changes the edge score by O(log U/U), and changes its row vector by O(log U/U). By (5) the corresponding change of quadratic penalty is

    O( [ (M-U)_+ + U^(1/3) ] log U/U + (log U/U)^2 ) = o(1)

under the theorem's assumption. The thin-box coordinate errors similarly cost o(1). Apply this comparison to shrink the optimizer of M(U,mu), and also to scale the optimizer of M(U+eta_n,mu) back into M(U,mu). The lower and upper stochastic bounds now prove (3). No asymptotic expansion of the optimal partition is needed, so (3) remains valid through all weighted density ties.

## 3. Critical leading coefficient and its unique optimizer

Suppose (|mu|-U)/U^(1/3)->delta in R. Then from (4) and (5),

    M(U,mu)/U^(2/3) -> m(delta),
    m(delta)=max_(a_i>=0) [
            f_(2a)(c)-(t/2)sum_i(delta+a_i)^2 ].                    (6)

Indeed substitute u_i=U-U^(1/3)a_i. The budgets divided by U^(4/3) equal 2a_i-U^(-2/3)a_i^2. The penalty divided by U^(2/3) is t sum(delta_n+a_i)^2/2. At the optimizer a_i are uniformly bounded by (5); feasible a_i must be >=max(0,-delta_n). In the limiting problem increasing any a_i<max(0,-delta) to that boundary cannot decrease the objective, because f_b is nondecreasing and the penalty decreases. Thus the restriction is implicit. Continuity of f_b on compact nonnegative budget sets gives (6) by compactness and by approximating any fixed feasible limiting optimizer. The objective is coercive (f_(2a)<=sigma sqrt(2 sum a_i)) and strictly concave, so the limiting a-vector is unique.

If the edge array is strictly balanced and sigma>0, the unweighted density is sigma^2/k with one level. At uniform positive budgets the derivative of f_b in each root budget is the same, by the weighted greedy derivative in the subthreshold note. Hence the stationary symmetric vector a_i=a>0, satisfying

    sigma sqrt(k/(2a)) = k t(delta+a),

is the unique maximizer (strict concavity). In terms of the positive solution Q of

    (sigma^2/2) Q^2 + k delta - k/(t Q)=0,                            (7)

one has a=sigma^2 Q^2/(2k), delta+a=1/(tQ), and

    m(delta)=sigma^2 Q-k/(2t Q^2).

Thus the critical edge entropy scale is U^(4/3), degree deficits are U^(1/3), and edge scores are U^(2/3). Formula (6) applies also to nonstrict and disconnected edge fields; (3), rather than just (6), supplies an absolute-error deterministic center.

## 4. Fine saddle theorem throughout the subcritical side of the critical window

Assume sigma>0 and strict balance

    sum_(nu:J_nu subset S)c_nu^2 < (|S|/k) sigma^2
                           for every nonempty proper S subset [k].

Let g be the edge-array root permutation symmetry order, N=(n)_k/g. The assumption for this theorem is

    |mu| <= U+C U^(1/3)                                             (8)

for any fixed C (including the entire subthreshold region). Define

    K_n(q)=sigma^2 q^2/2 -(d/2) log(1+tq)
                         -(k mu^2/2)tq/(1+tq),
    V_n(q)=K_n''(q)=sigma^2+d t^2/[2(1+tq)^2]+k mu^2 t^2/(1+tq)^3.

Let q_n be the unique sufficiently large positive solution of

    q_n K_n'(q_n)-K_n(q_n)+log(q_n sqrt(2 pi V_n(q_n)))=log N.        (9)

It exists and satisfies c U^(2/3)<=q_n<=C' U, with positive constants depending on (8). Indeed the exact identity

    qK_n'(q)-K_n(q)=sigma^2 q^2/2
        +(k/2)[mu tq/(1+tq)]^2
        +(d/2)[log(1+tq)-tq/(1+tq)]

shows that the left side of (9) is below log N at a sufficiently small fixed multiple of U^(2/3) under (8), and above it at a sufficiently large multiple of U. For the lower endpoint it suffices to check |mu|=U+C U^(1/3), since the expression is nondecreasing in mu^2. The order-U^(4/3) difference there has coefficient sigma^2 c^2/2+k C-k/(tc), negative for small c. The derivative of the left side is q V_n+1/q+V_n'/(2V_n); since V_n'/V_n>=-3t/(1+tq)>-3/q, it is strictly positive for all sufficiently large q. On the bracket V_n is bounded above and below by positive constants.

Put x_n=K_n'(q_n), m_F=mu tq_n/(1+tq_n), and A_n=t mu/(1+tq_n)^(3/2). We have the exact entropy relation

    k m_F^2+sigma^2 q_n^2=k U^2+O(log U).                          (10)

When (|mu|-U)/U^(1/3)->delta, q_n/U^(2/3)->Q given by (7), by the same saddle expansion. Then x_n/U^(2/3)->m(delta) from Section 3.

**Theorem B (fine critical law).**

    q_n(max_P Z_n(P)-x_n) => standard Gumbel.                        (11)

The deduplicated upper process is PPP of intensity exp(-y)dy. It is independent of the limiting common standard normal E_0, with the same Bernoulli root-edge filter as the subthreshold theorem. More precisely, along any subsequence on which A_n->A_*, the root-row marks

    R(P)=sqrt(1+tq_n)(F(P)-m_F e)

at the upper points are independent centered Gaussian vectors with covariance

    [Id+(A_*^2/sigma^2)e e^T]^-1.                                  (12)

The finite root orientations permute this same vector. The marks are independent of the point scores. When A_n->0 (in particular every fixed fractional subthreshold gap), the marks are standard normals and (9) differs from the previous saddle only by o(1) in its logarithmic prefactor. At a finite critical delta the magnitude of A_* is 1/(sqrt(t) Q^(3/2)), so the singleton-sum direction is visibly contracted. If the sign of mu varies, the covariance depends only on A_*^2.

For X, insert the center -C_0+kt mu^2/2+x_n in (1), and use the scale K(p_n)m^(t-1)/q_n, subtracting the random common shift c_0 E_0 if c_0 is nonzero. When c_0=0 this is a deterministic-centered nondegenerate fine law, including the entire critical window and its subthreshold side.

## 5. Proof of the fine saddle

### 5.1 Noncentral integral and the critical prefactor

Write q=q_n and x=x_n, H=L_e/sigma, P(F)=t||F-mu e||^2/2. The conditional edge threshold for Z_n>x+y/q is sigma q+D(F)/sigma, where

    D(F)=x+y/q+P(F)-sigma^2 q
        = -A_n e dot R + t/(2(1+tq))(||R||^2-d)+y/q.

The weighted root integral in (8) of the subthreshold note remains relatively valid for q in the new bracket and |mu|=O(U). Its proof uses linear tilt at m_F e (norm O(U)), completion of the square, and tilted Berry–Esseen integration over balls of radius of order q^-1/2. The approximation error is o(q^-d/2). Under this weighted root measure R converges to standard normal in fixed dimension. The same holds for any fixed disjoint tuple of identities, with product weighting and product limit. The weighted probability of ||R||>sqrt(C_1 log U) is smaller than any prescribed inverse power of U by taking C_1 large, by factoring half the Gaussian radial kernel as in the preceding note.

On that weighted region D(F)=O(sqrt(log U)) because A_n is bounded, so the conditional relative edge tail estimate is

    (1+o(1))/(sigma q sqrt(2 pi))
        * exp(-sigma^2 q^2/2-q D(F)-D(F)^2/(2sigma^2)).

This is uniform on the good empirical table. The weighted complement is negligible by conditional Chernoff at sigma q and the arbitrarily high inverse-polynomial bound, compensating for the missing inverse-q prefactor. The bad tables are superpolynomially unlikely. Therefore, after the root integral, the new factor relative to the subthreshold prefactor is the weighted expectation of exp(-D(F)^2/(2sigma^2)). By boundedness of A_n and convergence of R under the weighted law, this is

    sigma/sqrt(sigma^2+k A_n^2)+o(1) = sigma/sqrt(V_n(q))+o(1),

uniformly (take convergent subsequences of A_n). The relative error is o(1) since the factor is bounded away from zero. Restricting R to Gaussian continuity sets gives the reweighted Gaussian density proportional to exp(-||R||^2/2-A_*^2(e dot R)^2/(2sigma^2)), exactly (12). The resulting single-event asymptotic is

    Pr(Z_n>x+y/q)
       ~(q sqrt(2 pi V_n(q)))^-1 exp(K_n(q)-qx-y)
       = N^-1 exp(-y)                                             (13)

by (9). This corrects the prefactor in the critical window; using sigma alone would miss a finite factor. For disjoint tuples the conditional edge directions are orthogonal up to negligible covariance error and the weighted root integrals factor. Thus (13) and mark probabilities multiply. As in the preceding note, including a central interval of E_0 multiplies by its standard normal probability, and internal edge marks multiply by their exact Bernoulli probabilities, tending to p_0.

### 5.2 Local good events and overlap

Require each upper identity to satisfy

    ||F-m_F e||<=1,                                                (14)
    sign(c_nu) E_nu <= q |c_nu|+q^(9/10) for every nonzero c_nu.      (15)

Condition (14) removes no upper identities whp and costs no single or disjoint-event asymptotic: the weighted root integral outside this radius is exp(-Omega(q)) relative by factoring half the radial kernel, and conditional Chernoff loses only the prefactor q sqrt(V_n), bounded by O(U). Count O(n^k) identities using (13). For a disjoint r-tuple use the analogous product argument.

Under (14), an upper event requires H>=sigma q-C_2(1+|mu|/q). The loss relative to sigma q in the Chernoff exponent is O(q+|mu|)=O(U). Conditional two-direction quadratic Chernoff for this H and a cap violation (15) gives

    exp(-sigma^2 q^2/2+O(U)-Omega(q^(9/5))).

For correlation less than one this follows by the bivariate Gaussian quadratic bound, since q^(9/10) dominates the threshold shift O(1+U/q); for correlation one the feature cap alone suffices. The root constraint (14), just on the singleton coordinates, costs at most exp(-k m_F^2/2+O(U)), by the joint singleton-row Chernoff estimate. Combining (10), and q^(9/5)>=c U^(6/5), proves that the total cap-removal probability over all identities tends to zero. For fixed disjoint tuples the same calculation with their remaining edge constraints and root singleton constraints gives relative negligibility. Hence good upper events have the disjoint factorial asymptotics (13).

Now let a fixed finite diagram of distinct good upper identities have v distinct actual labels. All its singleton rows are within 1 of m_F, so their joint probability is <=exp(-v m_F^2/2+O(U)). Condition on all incident endpoint rows and good table; the edge features are asymptotically orthogonal for distinct actual indices, with uniform quadratic Chernoff estimates. Set U_e=sigma q/sqrt(k). Each event's edge direction scaled to norm sqrt(k) has score >=k U_e-o(U_e), because U/q=O(U^(1/3))=o(q). The individual caps give coefficientwise upper bounds at leading mean plus o(U_e).

Apply the strict-balance overlap argument from the subthreshold note: order the distinct identities and retain the first occurrence of each actual edge-feature coordinate. Lost squared norm at an event overlapping s earlier labels is at most s, with a fixed strict inequality for any proper nonempty overlap. In case of any strict loss the retained vector has norm squared >v by a fixed gap and its score lower bound is its norm squared times U_e minus o(U_e); Chernoff yields a strict improvement beyond -v U_e^2/2 in the exponent. If all losses are equalities, only empty/full overlaps occur. At the earliest full overlap the earlier new sets are disjoint; multiple contributing sets give strict balance on each proper intersection, or one contributing set with the same labels has distinct normalized edge array. Either case gives a fixed strict covariance gap with the retained direction. Tilting at U_e(R+epsilon D_b) gives the same strict improvement. Thus the conditional edge probability for every accidental diagram is

    exp(-v U_e^2/2-Omega(q^2)+o(q^2)).

Since q^2>=c U^(4/3), combining the root rarity and (10) gives o(n^-v); the O(U) root error and O(log U) entropy correction are negligible. Bad tables are superpolynomially rare. There are finitely many role coincidence patterns of every fixed diagram order, so all overlap contributions vanish after counting O(n^v) assignments. Disjoint identities have the product factorial limits (13). Bonferroni for zero counts and refinement of upper windows and mark boxes give the asserted marked PPP, with the independent E_0 and Bernoulli filters as before. This proves (11).

## 6. Scope and remaining regime

The shifted projection, deterministic o(1) critical optimization and strict-balanced fine law are analytic candidate theorems, not separate verified original problems. In the critical window the correct saddle prefactor is sqrt(K_n''), and the root mark covariance (12) is not in general the identity. Formula (3) also covers nonstrict edge fields and zero edge coefficients at the deterministic scale. The case |mu|-U much larger than U^(1/3) but o(U) still has a further mesoscopic crossover; the deterministic o(1) estimate here applies until (|mu|-U)_+=o(U/log U), but the fine saddle overlap argument above is asserted only under (8). The fixed fractional superthreshold regime is handled in the preceding companion. A nonzero common edge coefficient gives the normal law wherever the deterministic o(1) estimate holds. Non-strict fine laws and full simultaneous edge cancellation at finer scales require further work. Independent review requested.
