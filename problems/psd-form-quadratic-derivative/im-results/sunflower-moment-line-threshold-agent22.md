# Sharp projected-moment-line threshold for sunflower sextics (A22)

**Status.** New proved companion theorem; independent review and external priority not yet assessed. It strengthens the two-bag separator obstruction and treats arbitrary nonnegative local sextics, not only SOS. The unrestricted minimum obstruction dimension [6,9] is unchanged.

## 1. Statement

Let the linear-variable subspaces U_1,...,U_b of X* have a common subspace S, with X* = sum U_i and the sum of U_i/S direct. Thus linear data on the bags which agree on S glue uniquely to data on X. A homogeneous sextic P on X is the sum of nonnegative sextics F_i on U_i*, evaluated by the restriction maps. Assume P is positive definite (PD); the F_i need not themselves be PD.

A positive fourth-moment differential symbol is Q = sum_a D_{v_a}^4 for finitely many v_a in X, with positive coefficients absorbed into v_a. Assume Q is nonzero. After projecting its atoms to U_i*, discard zero vectors and combine proportional vectors, yielding N_i nonzero projective lines. Let p be the number of nonzero projective lines of the projection of the SAME atom measure to S*. In particular p <= N_i for every bag when p>0; no assumption of independence of the projected directions is made.

**Theorem A (sharp exclusion).** If p=0 and every N_i<=16, or if 1<=p<=16 and

    p (N_i-p+1) <= 16   for every i,

then Q(D)P is not negative semidefinite (NSD). Consequently any positive fourth-moment separator obstructing a PD quartic output from PSD second-order covariance must violate this bound in every atom representation. In particular every representation with at most seven projected lines per bag is excluded, for every separator dimension. With two projected separator lines the sharp bound is nine projected lines per bag.

For every integer 2<=p<=16, the bound N_i <= p-1+floor(16/p) is sharp over sunflower systems having p projected separator lines: there is a PD sum of locally PD rational SOS sextics and a nonzero Q with max N_i=p+floor(16/p), p projected separator lines, and Q(D)P=0. The examples have separator dimension p. Thus the threshold concerns the number of projected lines, not merely the dimension of S. Moreover the same construction, using a sufficiently small rational perturbation of Q and corresponding local positive corrections, gives a strict fourth-moment annihilator, excluding every nonzero PSD or NSD quartic output even for arbitrary second-order operators. The perturbed moment need not retain the sparse line count.

In particular three local bags of dimensions 8,8,7 on a common three-dimensional separator give an explicit global PD rational SOS obstruction in dimension 17, improving the previous two-bag construction (18 global dimensions, local dimensions 10,10) in this direction. The separator dimension has changed, and there is no claimed improvement to the unrestricted non-SOS threshold.

## 2. A positive sixth-moment identity with unequal weights

Write l_i for the linear symbols of nonzero vectors v_i (not necessarily independent), and let a_i>0, K=sum_i a_i^2. The following is a polynomial identity, including in the presence of linear relations:

    (sum_i l_i^4)(sum_i a_i l_i^2)
      = sum_i [(16 a_i^2-K)/(15 a_i)] l_i^6
        + sum_{i<j} [(sqrt(a_j) l_i + sqrt(a_i) l_j)^6
                     +(sqrt(a_j) l_i - sqrt(a_i) l_j)^6]/(30 a_i a_j).

Indeed the pair term contributes a_j to l_i^4 l_j^2, a_i to l_i^2 l_j^4, and pure coefficients a_j^2/(15a_i) and a_i^2/(15a_j). Thus if K<=16 min_i a_i^2 the product lies in the cone of positive sixth moments C6. If the inequality is strict, each original line has a strictly positive pure sixth-power contribution. If there are no lines the symbol is zero. This argument proves positivity on ALL nonnegative sextics without a Gram/SOS assumption.

## 3. A common covariance from the projected atom measure

For p>0 fix unit representatives u_1,...,u_p of the shared projected lines. Let M_j>0 denote the total fourth mass on line j of the actual projection of Q to S*. These numbers are common to all bags, even if the polynomial Q restricted to S* has multiple different positive-moment representations. This common-measure condition is essential.

Fix one bag; abbreviate N=N_i. Combine its nonzero projectively equal atoms into vectors v_1,...,v_N such that Q_i=sum D_{v_l}^4. A local line either projects to zero, or projects as c_l u_j in group j. For group j set d_l=c_l^2/sqrt(M_j), so sum_{l in j} d_l^2=1. Let s_j=sum_{l in j}d_l, H=max_j s_j, h=1/H. Choose

    a_l = h+(1-h s_j)d_l   if l is in group j;
    a_l = h                if its projection is zero.

All a_l>=h>0, and sum_{l in j} a_l d_l=1. The covariance A_i=sum_l a_l D_{v_l}^2 therefore has shared restriction A_S=sum_j sqrt(M_j) D_{u_j}^2, independent of the bag. For each nonzero group of n_j lines, summing squares of a_l/h=1+(H-s_j)d_l gives n_j+H^2-s_j^2. Hence

    K/h^2 = N+p H^2-sum_j s_j^2
          <= N+(p-1)(H^2-1)
          <= N+(p-1)(N-p) = p(N-p+1).

The first bound uses s_j>=1 for the other p-1 groups. The second uses H^2<=max n_j<=N-p+1 by Cauchy-Schwarz, with each nonzero group nonempty. If p=0 simply set a_l=1; all A_i restrict to zero on S, and K=N.

The local covariances are PSD, possibly singular, and agree on S. They extend to a global PSD covariance A: realize each as a Gram map of U_i into a Euclidean space, identify the isometric image of S (including its common kernel), and put the orthogonal residual spaces for different bags in orthogonal direct-sum positions. Since the U_i/S sum directly, the resulting linear Gram map is well-defined on X*. Thus the restriction of A to U_i is exactly A_i.

Under the numerical bound in Theorem A, Q_i A_i is a positive sixth moment by Section 2. If Q(D)P were NSD, applying A would give

    0 >= A(D)Q(D)P = sum_i (Q_i A_i)(D) F_i >= 0.

Every summand is zero. The nonnegative F_i must therefore vanish on each vector appearing with strictly positive coefficient in the local sixth-moment identity. To finish the proof we rule out global PD in all equality cases.

## 4. Equality cases and global (not local) positive definiteness

If every nonzero local identity has K<16 h^2 (or N<16 for p=0), all original projected Q atoms are zeros of F_i. Hence P vanishes at every nonzero global atom, contradicting PD.

Otherwise at least one bag has equality. If p=0, any pair of distinct nonzero local lines yields a nonzero pair direction in the kernel of projection to S*. It can be glued to zero data on all other bags, producing a nonzero global zero of P. (Equality requires 16 nonzero lines, so such a pair exists.)

If p=1, all a_l=h in each bag. For a strict local identity there is a pure atom with nonzero separator projection on which F_i vanishes. For an equality identity (N=16), take a line with nonzero projection and another line, and choose one of the two pair signs to obtain nonzero separator projection. The local F_i vanishes there. Every bag has one such zero since p=1 is common. Rescale these local zeros to the same nonzero scalar along the shared line and glue them. Homogeneity and agreement on S give a nonzero global zero of P.

Suppose 2<=p<=16. Equality K/h^2=16 under the stated numerical bound forces equality throughout the two estimates in Section 3, in particular H^2=N-p+1. If p<N, some group has exactly N-p+1>=2 lines and equal d_l by equality in Cauchy-Schwarz. The corresponding a_l all equal h. Orient two distinct local line representatives so that their shared projections are the same vector (their |c_l| are equal). The pair difference v_l-v_m is nonzero, projects to zero on S, and occurs in the sixth-moment identity up to a nonzero scale. This is a local zero of F_i that glues to zero in all other bags, impossible for PD P.

The remaining equality case p=N requires p=N=16. Since p is common and the numerical bound holds in every bag, all bags have exactly one line for each of the 16 shared lines. In each bag choose their representatives with common projections M_j^(1/4) u_j. The weights a_l are all 1. Select the same pair of distinct separator lines in every bag and use the plus pair direction, which projects to the same nonzero vector in S*. Every local F_i vanishes at this pair direction. Glue to a nonzero global zero. These cases exhaust equality, proving Theorem A without requiring that individual F_i be PD.

## 5. Sharp sunflower obstruction, including a strict moment

Take p>=2 groups of independent real variables z_{i,a}, 1<=i<=p, 1<=a<=t_i, where all t_i>=1 and m=sum_i t_i>=17. Define s_i=sum_a z_{i,a}, S=span(s_1,...,s_p). Bag i consists of its t_i private coordinate forms together with all shared s_j, j!=i; its dimension is t_i+p-1. The complements modulo S are independent. In bag coordinates call the other shared forms y_j. The global axis symbol Q_0=sum_{i,a} D_{z_{i,a}}^4 has local projection

    q_i = sum_a D_{z_a}^4 + sum_{j!=i} t_j D_{y_j}^4.

Thus p shared lines and N_i=t_i+p-1 local lines occur. Choose rational delta>0 with delta<48 min_i t_i and (p-1)delta<24(m-16). Let D_i=48t_i-delta and C_i=sum_{j!=i} D_j=48(m-t_i)-(p-1)delta.

Start with the nonnegative sum of cubic squares

    F_i^0 = sum_a [z_a (z_a^2 - sum_{b!=a}z_b^2 - sum_{j!=i}y_j^2)]^2.

Direct differentiation gives

    q_i(D)F_i^0 = 24(16+m-2t_i) sum_a z_a^2 - 48 t_i sum_{j!=i} y_j^2.

Indeed the pure z_a^6, mixed z_a^4 z_b^2 and z_a^2 y_j^4 coefficients are respectively 1,-1,1, and the z_a^4 y_j^2 coefficient is -2. All other terms have each exponent <=2 and do not contribute to axis fourth derivatives. The target load is

    B_i = C_i s_i^2 - D_i sum_{j!=i} y_j^2.

Its diagonal coefficient margins over the base load are 24(m-16)-(p-1)delta for each z_a^2 and delta for each y_j^2, all strictly positive. For each distinct pair z_a,z_b choose a third bag coordinate x_c distinct from them; it exists whenever a pair occurs, since p>=2. Denote the local axis weight on x_c by w_c (1 or t_j). Add the square

    (alpha x_c^3 + beta x_c z_a z_b)^2,   beta=C_i/(24 w_c alpha),

with rational alpha>0 sufficiently small. Its derivative under q_i is 360 w_c alpha^2 x_c^2 + 2 C_i z_a z_b; every other exponent is less than four. The sum of the additional pure diagonal costs can be made smaller than every positive margin. Finally add strictly positive multiples of all pure sextic powers, determined by dividing the remaining diagonal margins by 360 times the corresponding local axis weight. The resulting rational SOS F_i is locally PD (the pure powers suffice), and q_i(D)F_i=B_i exactly.

The global P=sum_i F_i(z_i,(s_j)_{j!=i}) is PD. Summing B_i gives zero because C_i=sum_{j!=i}D_j. Thus Q_0(D)P=0. Since Q_0 is a nonzero positive fourth moment it annihilates every second-order quartic derivative of P and excludes PD quartic derivatives even if the operator is unrestricted.

For each fixed p=2,...,16 let T=floor(16/p)+1. Choose all t_i<=T with m>=17 and max t_i=T (e.g. all t_i=T). This is possible since pT>16. Then max N_i=p-1+T=p+floor(16/p), exactly one beyond the theorem. To keep global dimension 17, use balanced positive group sizes summing to 17. When p>=9 one may instead take all t_i=2 to give every bag a nontrivial complement to S. In particular (t_1,t_2,t_3)=(6,6,5) gives local dimensions 8,8,7, global dimension 17.

To obtain an obstruction even to nonzero PSD output, replace the global symbol by

    Q_epsilon = Q_0 + epsilon Delta^2,  epsilon>0 rational,

where Delta is the ordinary Laplacian in the independent global coordinates. The local symbol is q_i + epsilon (sum_a D_{z_a}^2 + sum_{j!=i} t_j D_{y_j}^2)^2. The derivative of the even base F_i^0 stays diagonal. For each extra pair square, the only offdiagonal term in its differentiated quadratic is now 48 (w_c+epsilon w_c^2) alpha beta z_a z_b. The square of the triple product contributes only diagonal terms under the mixed fourth derivatives. Set beta=C_i/(24 (w_c+epsilon w_c^2) alpha). The pure correction divisor becomes 360(w+epsilon w^2). All positive correction coefficients are continuous at epsilon=0; they stay strictly positive for sufficiently small rational epsilon. The same exact B_i are therefore obtained. Since Delta^2 R is a positive multiple of the Gaussian integral of R for any quartic R, it is strictly positive on nonzero nonnegative quartics. Hence Q_epsilon is a strict moment functional. Commuting differential operators with Q_epsilon(D)P=0 excludes every nonzero PSD/NSD quartic derivative, even for indefinite operators.

## 6. Exact dimension-17 certificate

For group sizes (6,6,5) take delta=6, alpha=1/100, and epsilon=0 or 10^(-12). The loads (C_i,D_i) are (516,282),(516,282),(564,234); all pure diagonal margins before pair corrections are 12 or 6. Choose the first distinct private coordinate as pivot for each pair. The companion [exact Fraction checker](../sims/verify_sunflower_moment_lines22.py) directly expands/differentiates all local polynomials, checks each pair contribution and every positive pure correction, and verifies global load cancellation via the exact integer coefficient sums. For both sparse and strict versions the total number of nonzero local monomials is 358; no floating-point tolerance or PSD solver is involved. The chain rule yielding the local projection symbols and the Gram gluing, finite moment identity, and equality arguments are the written proof; the [rational scalar core in Lean](../sims/SunflowerMomentLines22.lean) checks the identities, count thresholds and correction margins, not the entire real-algebraic proof. PASS 16 printed axioms declarations (only standard propext, Classical.choice, Quot.sound or axiom-free).

## 7. Scope and attribution

This gives a sharp threshold for a separator-moment class and a family of sparse-bag counterexamples; it does not assert that every positive quartic moment has a representation with seven or fewer lines per bag. In particular the previously open multi-dimensional-separator question for arbitrary nonnegative <=5-variable blocks with dense moment projections is still open. The positive sixth-power identity is the unequal-weight form of the elementary binary-pair lift; prior related repository work includes A3's 16-direction identity, A36's angular moment/block-cost and asymmetric-frame lifts, and A22's scalar separator and two-bag obstruction. The new points are the common projected-measure covariance, the p(N-p+1) budget, the global PD equality argument, and its matching sunflower obstruction. No increment to the count of verified original open problems is claimed.
