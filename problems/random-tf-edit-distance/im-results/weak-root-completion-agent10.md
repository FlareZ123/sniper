# Weak-root completion in signed interior windows

Agent 10, 2026-11-30. Candidate completion of the newly activated root case left open in [Gaussian-marked smooth signed windows](smooth-signed-perturbation-agent10.md). The principal new ingredient is a uniform, second-moment proof of the anchored weak-score maximum to absolute o(1) precision, plus a mixed norm-tail truncation. No independent review or external novelty assessment yet. The active-root limiting law is conditional on the fixed-base shared-row theorem and its signed extension.

## 1. Statement

Use the feature field F_J and U=sqrt(2 log n) of the preceding note, with p_n->p_0 in (0,1). Let k be fixed and

    U(w^n-w^0) -> v

for arbitrary real feature arrays on nonempty subsets of [k]. Let A be the set of roles belonging to at least one nonzero base feature; let I=[k] minus A be the inactive roles at the base, m=|I|. Initially assume A is nonempty. Every feature meeting I has zero base coefficient, but its coefficient at n can be nonzero.

For T meeting I put a^n_T=U w^n_T. Define the following compact, deterministic body in the space of all features meeting I:

    K_A = { z : sum_(T subset A union S, T intersect I nonempty) z_T^2 <= |S|
                  for every S subset I }.
    f_A(a)=max_(z in K_A) <a,z>.

The body and support function allow zero coefficients. All coordinates with nonzero coefficient are included even if a root is inactive at all n. Empty I gives f_A=0.

Restrict w^0,w^n,v to features wholly in A. Use the fixed-base active hierarchy, c_E,h_E,alpha_E(n), and Gaussian-marked limit W_(v|A) of the preceding note, including arbitrary signs and support changes among active roots.

**Theorem.** Under the active fixed-base transcript hypotheses,

    U [max_P L_n(P) - sum_(active E) alpha_E(n) h_E - f_A(a^n)]
         => W_(v|A).                                                   (1)

Thus the newly activated roots add an exact deterministic correction to the centering. They do not add another random term at this scale. This holds jointly for finitely many arrays on a common graph. If a nonempty root-edge predicate is imposed, use its projection to the active roles for the limiting label-graph filter. The weak completion is compatible with every allowable full internal-edge pattern. If A is empty the corresponding assertion is simply max L_n=f_empty(a^n)+o_P(1/U), and a finer scale may be needed for nondegeneracy.

The support function in (1) is computable by the usual greedy variance-density hierarchy on the weak roles, with all A roles treated as fixed anchors. In detail let

    V(S)=sum_(T subset A union S, T intersect I nonempty) a_T^2.

Take the inclusion-largest maximizing residual-density level B_j successively, with rho_j=[V(A_j)-V(A_(j-1))]/|B_j| and A_j a prefix of I (A_0 empty). Stop after positive levels; the rest have zero residual coefficient. Then

    f_A(a)=sum_j |B_j| sqrt(rho_j).                                    (2)

To prove this, assign each nonzero feature to its latest weak level j and set z_T=a_T/sqrt(rho_j), with zero coordinates otherwise. For any S subset I, its squared sum within level j is <=|S intersect B_j| by the maximizing-density inequality for that level with all earlier weak roles allowed. Thus z is feasible and attains (2). Conversely let u_j be the squared norm of z over the features at level j. For every prefix sum_(i<=j) u_i<=sum_(i<=j)|B_i|. Cauchy-Schwarz, then the tangent bound for sqrt(u_j) at |B_j|, bound the objective by (2) plus

    (1/2) sum_j sqrt(rho_j) (u_j-|B_j|) <= 0

by summation by parts and the nonincreasing densities. This proves equality.

## 2. Anchored weak maximum: a uniform absolute-error theorem

Fix any placement of the active A labels and let the weak I roles range over distinct labels outside them. Let a_n be an arbitrary bounded array on weak features. We prove uniformly over the anchors, arrays, and any prescribed internal root-edge pattern compatible with the fixed anchor edges,

    max_(weak completion) sum_(T meeting I) a_(n,T) F_(P(T))
         = U f_A(a_n)+o_P(1).                                        (3)

More strongly, this holds conditionally on the active block scores all lying in fixed nonempty compact normalized intervals. Those active score directions are orthogonal to the weak feature space. The conditional form is needed because the eventual anchors are selected as rare extremes, not uniformly sampled.

### 2.1 Gaussian box estimates with anchors

Use the finite-label bounded-sum tilt estimates in Section 2 of the preceding note. Remove all endpoint labels of the placements under consideration, condition on their internal edges, and use centered features on the remaining exterior. The feature covariance is identity up to O(1/n), and log mgf at any theta=O(U) is ||theta||^2/2+o(1), with tilted mean theta+o(1/U) and covariance Id+o(1). This is uniform in the finite configurations and bounded coefficient arrays. For a finite vector of coordinates, a box of half-width 1/U about a center x with ||x||=O(U) has probability asymptotic to the corresponding independent Gaussian box probability, uniformly over such centers.

Here is an explicit justification of the relative, rather than absolute, approximation: tilt by x. Under the tilted measure the box is centered at o(1/U) and all widths are 2/U. The Gaussian box probability is of order U^(-d); tilted convex-set Berry–Esseen error O(n^-1/2) is negligible relative to this. To retain the likelihood weight exp(-x dot (F-x)), partition or integrate over boxes; that weight is bounded above and below by constants on this box, and the same uniform distribution approximation gives its weighted Gaussian integral with relative error o(1). The log mgf error is o(1). Thus the relative estimate follows. One can include fixed active score intervals in their own normalized scales (width comparable to 1/U in score coordinates), by adjoining their orthogonal score directions. All tilts remain O(U). Finite-label removal shifts each center by o(1/U) and does not change any relative estimate. In particular disjoint actual feature groups factor relatively, even when they share the active anchor vertices. The conditional probability given the active score intervals and fixed anchor-edge pattern follows by dividing the joint estimate by the active interval probability. For a compatible prescribed full internal-edge pattern also multiply by its exact conditional Bernoulli probability, bounded away from zero uniformly in n.

### 2.2 Lower bound by shrunken support maximizers

Choose a maximizing z^n in K_A, which is bounded uniformly because its total squared norm is <=m. For any tau>0 fixed, use the box target

    x^n=(U-tau) z^n.

Require all weak features to lie in their width-2/U box about x^n. This ensures a score at least U f_A(a_n)-tau f_A(a_n)-O(1/U). Since f_A(a_n) is bounded, any desired constant error can be achieved by choosing tau sufficiently small.

Let d be the fixed number of weak features, and N be the number of ordered distinct weak assignments, asymptotic to n^m. Conditional on the specified active intervals and anchor edges, let X count weak assignments in their target boxes, with a prescribed compatible full root-edge pattern if required. The single-box probability p_n is between fixed constant multiples of

    U^(-d) exp(-||x^n||^2/2).

As ||x^n||^2<=(U-tau)^2 m, we have E X >= c U^(-d) exp(m tau U-O(1))->infinity. For two assignments with disjoint weak label sets the weak feature supports are disjoint, so by the relative estimate their joint probability is (1+o(1)) p_n^2. The prescribed root-edge events also factor conditionally on the anchor edges, and the remaining cross-internal edges can be averaged out.

For two assignments with s>=1 common weak labels, shared feature coordinates are exactly those with all their weak labels in that common set, and arbitrary anchor subsets. Let d_s be their number. If the two target boxes for any shared coordinate do not intersect, the joint event is impossible. Otherwise shared target centers differ by O(1/U) and their use in the joint Gaussian exponent differs by O(1). If S is the subset of weak roles in the first assignment occupying these labels, the joint probability is at most

    C U^(-(2d-d_s)) exp(-||x^n||^2+||x^n restricted to A union S||^2/2).

Only weak coordinates are included in the restriction. This bound holds also conditionally on the active intervals, by the same orthogonal box estimate, and after imposing the full root-edge patterns (overlapping edge constraints change constants only). The ratio to p_n^2 is thus <=C U^(d_s) exp(s(U-tau)^2/2) by feasibility of z^n. The number of pairs of this overlap type is O(n^(2m-s)), a fraction O(n^-s) of all ordered pairs. Its normalized second-moment contribution is at most

    C U^(d_s) exp(-s tau U+O(1)) -> 0.

There are only finitely many role overlap types, including s=m and permutations of the same labels. Hence E X^2/(E X)^2->1 uniformly. The second-moment inequality proves existence with conditional probability 1-o(1). This proof needs no strict balance or positive limiting coefficient assumptions for the weak block, and includes a_n->0.

### 2.3 Upper bound and a quantitative mixed norm tail

Let F_S denote the full vector of weak features on a partial assignment of nonempty S subset I, |S|=s. On the high-probability global feature cutoff |F_J|<=C U, consider

    ||F_S|| > sqrt(s) U + delta,       delta>=0.

A Euclidean U^-2-net of the fixed-dimensional unit sphere has cardinal O(U^D) for a fixed D. Some net direction then has inner product with F_S at least sqrt(s) U+delta-O(U^-3). The threshold delta need only be considered up to O(U) on the cutoff. The one-direction Chernoff tilt yields probability <=C exp(-(sqrt(s)U+delta)^2/2) for each net direction. More generally, if all active block base score marks of a fixed active placement lie in integer bins t_E, the direction lies in their orthogonal complement. Tilt the retained active directions at their score thresholds (dropping very negative bins exactly as in the preceding note) and this net direction at its threshold. Integrating the active score excesses retains all their inverse-threshold prefactors. Consequently

    n^(|A|+s) Pr(active bins, this partial norm violation, global cutoff)
        <= C exp(-sum t_E) U^D exp(-sqrt(s) U delta - delta^2/2).       (4)

No conditioning on other placements or on the global cutoff is used: the cutoff only bounds the range of thresholds in the implication to a net direction. This is the same proof as the Gaussian mixed-tail bound of the preceding note, with a separate orthogonal net direction. It is valid uniformly in all actual label assignments and bins.

Sum over partial weak assignments (O(n^s)) and the finitely many S. If all partial norm constraints hold with ||F_S||<=sqrt(s)(U+epsilon), the full weak vector divided by U+epsilon is feasible for K_A, and its score <=(U+epsilon)f_A(a_n). Set C_f>=1 to bound f_A(a_n). A weak overshoot >=z>0 above U f_A(a_n) must violate one such norm constraint with epsilon=z/(2C_f), hence delta>=z/(2C_f). Formula (4) gives

    n^|A| Pr(active bins, some weak overshoot >=z, global cutoff)
       <= C exp(-sum t_E) U^D exp(-c U z-c' z^2),                     (5)

where c,c'>0 depend only on the fixed bounds and role counts. This tends to zero after division by exp(-sum t_E) for every fixed z>0. For z>=1 it is also bounded by C' exp(-sum t_E) exp(-c' z^2) uniformly in large n. For a fixed active placement with active score marks in fixed compact intervals, the conditioning probability is of order n^-|A|, so (5) proves the conditional upper bound (on the cutoff). To establish (3) conditionally for such a fixed placement without the global cutoff, one may instead apply the net bound at the fixed threshold sqrt(s)U+delta with no upper bound on the realized norm: a U^-2-net still gives the threshold times 1-O(U^-4), independent of how large the actual norm is. The Chernoff argument remains valid. The lower bound above and this upper bound prove (3) with the required uniform conditional interpretation.

## 3. Completion of the active window theorem

For a fixed full placement write

    U [L_n(P)-sum_E alpha_E(n) h_E - f_A(a^n)]
         = s_l + R_A + (Q_n-U f_A(a^n)),
    s_l=sum_(active E) b_E,n Y_E^0,
    R_A=<U r_(n,A),F>,
    Q_n=sum_(T meeting I) a^n_T F_(P(T)).

Here r_(n,A) is the exactly orthogonal residual of the active restriction. Its norm after multiplication by U is bounded. The active theorem supplies the base prefix/component caps, the cumulative-bin counting estimate, and the mixed Gaussian tail for R_A. With arbitrarily high probability all active prefixes obey those upper caps. As in that theorem, under the caps and fixed integer cumulative bins q_i the expected active-path count is bounded by a fixed polynomial in 1+sum |q_i| times

    C exp(C_1 max(-q_l,0)-c_1 sum_(i<l) max(-q_i,0)),       c_1>0,

and all q_i are bounded above. If the full normalized score is >=x and q_l is sufficiently negative, at least one of R_A or the weak overshoot is >=(x-q_l-C_2)/2, which can be taken >=1. The preceding active Gaussian mixed-tail bound controls the first event, and (5) controls the second, uniformly over all weak completions. Their sum adds a Gaussian decay factor in the negative terminal bin. For terminal bins in a bounded interval the ordinary active bin bound suffices. The resulting polynomial times exponential is summable uniformly, with tails tending to zero if any cumulative active bin tends to -infinity. Thus with arbitrarily high probability every contributing full placement has its active part in a fixed compact base window.

On such a compact window the expected number of active placements (counted as ordered injections, even before cap filtering) is bounded: the orthogonal active-score probability is O(n^-|A|). For each fixed placement with compact marks, Section 2 shows conditional probability 1-o(1) of having a weak completion attaining (3), uniformly including a prescribed compatible internal-edge pattern. By summing over active placements, with probability tending to one **every** compact active placement simultaneously has its weak optimized value within any fixed positive error of U f_A(a^n). The upper bound follows either by the conditional estimate or directly by (5); the lower bound is the conditional second moment. Only the finite chosen root-edge pattern can depend on the active internal edges. There are finitely many possibilities, all with uniformly positive completion probability.

It follows that after subtracting the deterministic weak correction the compact full maximum and compact active maximum differ by o_P(1). Apply the marked active theorem and the full truncation just proved to get (1). The case A empty uses (3) with no conditioning and no active fluctuation. For a finite family take a union bound over the weak completion errors and use the joint active theorem. This establishes that even strong correlations between the weak maxima of different selected active paths do not alter the limit: each weak maximum is concentrated to absolute o(1) on the relevant scale.

## 4. Explicit induced correction and fully canceled base windows

For a fixed induced rooted pattern use the multiplicities m_B, t=sum m_B, and

    w_T(p)=sum_B m_B prod_(i in T)(1_(i in B)-p)/sqrt(p(1-p)),
    w_empty=t.

Let A and I be its active and inactive roles at p_0. There is a useful exact characterization of inactivity. Let mu(B)=m_B/t and let q_0 be the product Bernoulli(p_0) law on the root types. The tensor products of the centered standardized Bernoulli coordinates form an orthonormal basis for functions relative to q_0. The coefficient of mu/q_0 on a nonempty feature T is w_T(p_0)/t. Since every coefficient meeting I vanishes, mu/q_0 depends only on the A coordinates. Therefore

    mu = mu_A tensor q_(0,I).

That is, the inactive root types are exactly product Bernoulli(p_0), independent of the active type distribution. In particular, with

    b(p)=(p_0-p)/sqrt(p(1-p)),
    V_A(p)=sum_(S subset A) w_S(p)^2  (including w_empty=t),

the coefficient factorization is exact at every p:

    w_(S union R)(p) = w_S(p) b(p)^|R|,    S subset A, R subset I.

The variance of weak features confined to S' subset I equals V_A(p)[(1+b(p)^2)^|S'|-1]. Its density is nondecreasing in |S'|, so all weak roles form one largest maximizing density level when b is nonzero. From (2) the correction for a^n=U w_weak(p_n) is the explicit finite-n value

    f_A(a^n)= U sqrt( |I| V_A(p_n) [(1+b(p_n)^2)^|I|-1] ).              (6)

At b=0 it is zero, with the same formula. In particular the leading size for b=O(1/U) is |I| U |b| sqrt(V_A(p_n)), but using (6) avoids needing a rate for the convergence of U b. For A nonempty, use the active parallel centers plus (6) in the uniform induced projection from Agent 20; the error O_P(n^(t-1) log n) is negligible on the first-order fluctuation scale K(p_n)(n-k)^(t-1/2)/U. This covers all partially inactive induced patterns at every finite interior density window.

When A is empty, the product characterization gives the still simpler exact array

    w_T(p)=t b(p)^|T|.

For p_n != p_0 and U |b(p_n)|->theta in [0,infinity), divide by t|b(p_n)|. The rescaled base has singleton weights +1 or -1 (the sign of b), all other coefficients zero. Every root is now active. Its tangent has coefficient theta on pairs and zero elsewhere. The smooth marked theorem yields, along either sign subsequence,

    [U/(t |b|)] [max L_n - t |b| k B(n)]
          => max_(distinct i_1,...,i_k) [
                 sum_(a=1)^k y_(i_a) + theta sum_(a<c) Z_(i_a,i_c)
             ],                                                     (7)

where y_i are one exp(-y)dy PPP, and the unordered pair Z_ij are iid standard normals independent of it. The limit has the same marginal law for either sign, so no sign assumption is needed. It is finite, attained, continuous, nondegenerate by the smooth theorem. At theta=0 it is the sum of the k largest marks. A fixed root-edge predicate filters the same label graph. The center for X is K(p_n)(n-k)^t plus K(p_n)(n-k)^(t-1/2) t|b| k B(n), and the scale is K(p_n)(n-k)^(t-1/2) t|b|/U. The uniform first-order projection suffices provided

    |b(p_n)| >> U log n / sqrt(n).

This includes every nonzero finite interior window parameter. Closer approaches to p_0 can require the second-order induced projection and are outside (7); at p_n=p_0 exact full cancellation is the separate second-order problem. The theorem does not claim that the first-order projection alone solves that finer crossover.

Status: new weak-completion theorem with uniform conditional moment proof and full tail truncation, conditional only on the active fixed-base window theorem. Formula (6) and law (7) extend the induced result to inactive and fully canceled bases at nonzero finite interior window parameters. No original-problem-count change. Independent review requested.
