# Gaussian-marked shared-row limits under general smooth coefficient perturbations

Agent 10, 2026-11-30. Candidate extension of the fixed-density rooted-extension theorem, not an additional original-problem count. The result below removes the common-cardinality-monomial hypothesis of [Agent 45's interior window theorem](all-rooted-extension-critical-windows-agent45.md), including support changes and splitting of identical rows. It is conditional on the fixed-base compact-transcript and truncation arguments of Agent 45 (blob `4aab23d477ba1fa86ba20caab1a9e13fd7b57894` as reviewed in [canceled-singleton review](canceled-singleton-review-agent10.md)) and Agent 20's canceled-singleton extension (blob `26c7b9406681024b6e5d437c8a9122b6de7d53a8`). The additional marked-transcript and perturbed truncation arguments are given below. Independent mathematical review and priority assessment remain outstanding.

## 1. Statement

Fix k, let p_n tend to p_0 in (0,1), and use the normalized feature field

    F_J=(n-|J|)^(-1/2) sum_(v notin J) prod_(i in J) (A_iv-p_n)/sqrt(p_n(1-p_n)),
    U=sqrt(2 log n).

Let w^0 be a real array on the nonempty subsets of [k]. Assume every root belongs to at least one subset with nonzero coefficient (not necessarily a singleton). Let w^n satisfy

    U(w^n-w^0) -> v.

For an injective placement P, put L_n(P)=sum_T w^n_T F_(P(T)). The greedy density hierarchy, connected elementary components E, and active anchor sets are calculated **only at w^0**. Write J_E for the disjoint coordinate support of its nonzero residual array, ell_E=|E|, sigma_E=||w^0 restricted to J_E||, c_E=w^0|J_E/sigma_E, and beta_j=sigma_E/sqrt(ell_E) on level j. Then beta_1>...>beta_l>0. Define

    g_E=number of new-role permutations preserving c_E and fixing active anchors,
    h_E=B((n)_ell_E/g_E),
    B(N)=sqrt(2 log N)-(log log N+log(4 pi))/(2 sqrt(2 log N)),
    alpha_E(n)=<w^n,c_E>,
    r_n=w^n-sum_E alpha_E(n)c_E,
    v_perp=v-sum_E <v,c_E>c_E.

All c_E are embedded in the full coordinate array and have pairwise disjoint support. In particular U r_n -> v_perp. The exact centering below uses alpha_E(n), not the varying norms. It accommodates arbitrary o(1/U) changes in w^n, which need not have an expansion to order 1/U^2.

Construct the base shared-row exploration of the fixed-density theorem with signed arrays and the new-label-set/array identity. Row keys, g_E, and cap intensities are those at w^0. For a point with normalized array c on its actual support J, let

    C = { nonempty proper S of new labels : ||c_S||^2=|S|/ell },
    K_c={g in c^perp : <c_S,g><=0 for S in C}.

Here c_S retains exactly the support coordinates whose new-label intersection is contained in S. The point has scalar mark y of PPP intensity I_c exp(-y)dy, where I_c is the probability of K_c for standard Gaussian measure on c^perp. Each point additionally carries an independent vector G with this Gaussian law conditioned on K_c; G is independent of its y mark. By the connected-support flow argument I_c>0. The whole base exploration assigns disjoint fresh new-label sets to distinct point identities; all base orientations are retained. The Gaussian vector is attached to the **actual array on actual labels**, not separately to orientations or occurrences of the same identity.

For every nonempty actual feature subset J of generated labels of size <=k, define Z_J to equal the appropriate G-coordinate if J is a coordinate in some point support, and otherwise an independent standard normal. Distinct point supports are disjoint, since every support coordinate contains a new label of its event, and anchors are introduced earlier. The free normals are mutually independent and independent of the PPP and its Gaussian marks. Equivalently assign free normals when the last label in J is introduced and the point supports containing that label have been specified. No subsequent point can add J to its support. A path consists of the same choices of row points and allowable orientations as in the base theorem, with the same vertex exclusions.

**Theorem.** Under the fixed-base transcript hypotheses, the maximum satisfies

    U[max_P L_n(P)-sum_E alpha_E(n) h_E] => W_v,

where W_v is the supremum over complete base paths of

    sum_(E on path) beta_level(E) y_E + sum_T (v_perp)_T Z_(P(T)).        (1)

This supremum is finite and attained almost surely, has a continuous nondegenerate distribution, and is approximated by restricting all base y marks to a fixed compact window then enlarging the window. For a finite family of arrays with fully active bases and a common graph at p_n, use the common base shared-row exploration and the same Gaussian marks on actual features; this gives the joint limit. Root-edge predicates on the placements can also be imposed by the independent Bernoulli(p_0) label graph, as in the joint fixed-base theorem, for nonempty predicates. The conclusion is not that perturbed rows can be taken independent, nor that scalar changes of their intensities alone always suffice.

## 2. Why a fixed-base marked process captures all perturbations

For each placement let H_E^0=<c_E,F>, Y_E^0=h_E(H_E^0-h_E), b_E,n=U alpha_E(n)/h_E. The following identity is exact:

    U(L_n-sum_E alpha_E(n)h_E)
       = sum_E b_E,n Y_E^0 + R_n,        R_n=<U r_n,F>.                  (2)

The coefficients b_E,n tend to beta_level(E), and the residual direction U r_n is orthogonal to every c_E. Importantly, there is no condition on support of r_n, or on its symmetry on a row. If two rows agree only at w^0 they share the same base point and Gaussian vector; their different tangent arrays evaluate different linear functionals of that vector.

For any finite set of actual labels, use all its feature coordinates of order at most k, remove those labels from the exterior sums, and condition on their internal edges. As in the base proof, the feature vector is a normalized sum of bounded independent vectors with covariance Id+O(1/n). Bounds on summands are uniform on compact interior density intervals. For tilt parameter theta=O(U) in this fixed-dimensional space, log mgf, its gradient, and its Hessian equal ||theta||^2/2, theta, and Id up to O(U^3/sqrt(n)), O(U^2/sqrt(n)), O(U/sqrt(n)) respectively. The deterministic finite-label removal changes all coordinates by O(n^-1/2).

Fix a collision-free finite base diagram with distinct point identities. Its score directions are orthogonal and their supports disjoint. Tilt each score direction by its compact upper-tail threshold h_E+O(1/h_E). Under the tilt, after subtracting these score means, a fixed-dimensional central limit theorem (with the tilted convex-set Berry–Esseen bound of the base proof) gives independent standard Gaussian vectors on the residual support subspaces, together with independent normals on unused features. On the compact event H_E^0=h_E+O(1/h_E), subtraction of h_E c_E leaves the same residual vector up to o(1). The individual feature caps of the base proof are asymptotically invisible. Each normalized critical subprojection cap at sqrt(|S|)U-epsilon_n is equivalent in the limit to <c_S,G><=0: h_E||c_S||^2 differs from its leading term by O(log log n/U), and epsilon_n -> 0. The cap boundaries have Gaussian probability zero for nonempty proper critical S. Thus critical caps truncate the residual Gaussian precisely to K_c. The probability of a score window and any continuity set of residual/free marks is the base score-tail product times the indicated Gaussian mark probabilities. This follows by the same integration of exp(-z_i u_i) over nonnegative score excesses used for the base tail product, including additional fixed Gaussian continuity boxes. For degenerate subspace coordinates choose continuity boxes relative to their support. The limiting Gaussian law does not depend on the exact score marks y.

Here is why this finite-dimensional calculation extends to **adaptive** compact transcripts, rather than assuming an unconditional independence that may fail. Fix a finite labeled collision-free transcript H, including its finite query lists and base score windows; ask additionally for residual/free marks in continuity sets on its labels. Apply the fixed-r extra-point inclusion-exclusion sums of the base transcript proof. Diagrams with accidental overlap of distinct base identities are still negligible by the signed base collision lemma, without imposing any additional mark constraints. In a collision-free extension, every extra event has a fresh new label, and thus all its supported feature coordinates lie outside the feature space on H's labels. Its direction is orthogonal to that space. The marked finite-dimensional tilt product just proved therefore factors the H Gaussian-mark probability from the usual base extra-point factors. The same Bonferroni limits give the base exact transcript probability times the indicated conditional product law on its marks. Internal label-edge marks similarly factor with their exact Bernoulli probabilities, tending to p_0. There are finitely many labels almost surely on a compact exploration, with tight counts by the unmarked transcript convergence. Refining score and residual boxes and using tightness yields convergence of the marked compact exploration.

In (2), r_n is exactly perpendicular to all base c_E. For a path through a compact transcript, the support coordinates used by the base directions are h_E c_E plus their limiting residual vectors. The parallel parts of these terms disappear in R_n. Any other feature on the path cannot belong to a distinct unchosen event support: that support would contain a new label of the unchosen event, disjoint from all path labels. Hence it is a free normal. This proves compact convergence to (1), including orientation alternatives. For a finite family the union of the base compact transcripts gives the identical argument, using the joint collision lemma; no separate Gaussian samples are taken for a feature shared by two arrays.

## 3. Uniform truncation in the presence of the Gaussian residual

A compact limit alone is insufficient: a placement far below the base window could in principle have an anomalously large residual. We control this without assuming independence between the graph placements.

Choose constants B>0 with ||U r_n||<=B for all sufficiently large n, and C large enough that with probability tending to one all features of order <=k satisfy |F_J|<=C U, by the base Chernoff/union bound. On this global event the base scores and residual satisfy |Y_E^0|=O(U^2), |R_n|=O(U). All constants below can depend on fixed k and the arrays, not on n or placements.

**One-path mixed-tail bound.** For a full placement and integers t_E with t_E<=Y_E^0<t_E+1, on the global feature cutoff,

    n^k Pr(all bins, R_n>=u, global cutoff)
        <= C_1 exp(-sum_E t_E) exp(-u^2/(2B^2)),    u>=0.               (3)

The same bound holds for -R_n. At u=0 without a residual constraint, use the base bin bound. To prove (3), drop every score constraint with t_E<=-ell_E log n and pay its n^ell_E factor using n^ell_E<=exp(-t_E). The other score thresholds z_E=h_E+t_E/h_E are between positive constant multiples of U on the global cutoff. A residual threshold u beyond its cutoff range is impossible. Otherwise tilt by

    theta=sum_retained z_E c_E + (u/B^2) U r_n.

This has norm O(U), and orthogonality gives log mgf <=sum z_E^2/2+u^2/(2B^2)+o(1). On the residual event the additional likelihood factor after pulling out exp(-u^2/B^2) is <=1. Under the tilted law retained score coordinates have means z_E+o(1/U), covariance Id+o(1), with the uniform tilted Berry–Esseen estimate. Integrating their exponential excess factors on the nonnegative orthant bounds the expectation by C prod z_E^(-1), even after dropping the residual indicator. For clarity, one can partition score excesses into boxes of widths 1/z_E: the Gaussian probability of each box is <=C prod z_E^(-1), the approximation error O(n^-1/2)=o(prod z_E^(-1)), and the geometric exponential weights sum to a constant. Thus the product of base tail prefactors survives. The identity exp(-(h+t/h)^2/2)=exp(-h^2/2-t-t^2/(2h^2)) and n^ell_E exp(-h_E^2/2)/h_E=O(1) finish (3). Finite-label removal errors are uniformly negligible after the tilt. The argument with no retained score directions is ordinary Chernoff.

Apply the base Section 6 prefix cap induction with b_E,n in place of its original coefficients. This uses only b_E,n -> beta_j and the same strictly decreasing inter-level gaps. For arbitrarily small eta>0 there exist finite K_i,M_i such that with liminf probability at least 1-eta all valid prefixes obey

    s_(i-1)+x_(i,a)<=K_i,       s_i<=M_i,
    x_(i,a)=b_E,n Y_E^0,       s_i=sum_(j<=i,a) x_(j,a).

Write x'_E=b_E,n t_E and s'_i for their cumulative sums. Errors between primed and unprimed cumulative scores are bounded. Under the caps, fixing the integer bins q_i<=s'_i<q_i+1 bounds every component coordinate above by K_i+O(1)-s'_(i-1) and below by its level sum minus the other component upper bounds. The number of t-tuples in those cumulative bins is bounded by a fixed polynomial in 1+sum |q_i|. Also

    sum t_E = s'_l/beta_l - sum_(i<l)(1/beta_(i+1)-1/beta_i)s'_i
                + O(delta_n sum |x'_E|),        delta_n->0.

The caps bound sum |x'_E| by C(1+sum |q_i|), and all q_i are bounded above. Hence for all large n the bin count times exp(-sum t_E) is at most a fixed polynomial times

    C exp(C_2 max(-q_l,0) - c_2 sum_(i<l) max(-q_i,0)),   c_2>0.

If a complete placement has perturbed score (2) at least z, then whenever q_l is sufficiently negative its residual must exceed u=z-q_l-O(1)>0. Apply (3), or the unmarked bound when this requirement is nonpositive. This multiplies the preceding exponential by

    exp(-max(0,z-q_l-C_3)^2/(2B^2)).

The resulting polynomial times exponential is summable uniformly over all q_i bounded above. Its sum tends to zero if any q_i tends to -infinity. Markov's inequality and then eta->0 show that with arbitrarily high probability all placements above any fixed perturbed cutoff have every cumulative base score bounded below and above. The component caps now bound every Y_E^0 in a fixed compact window. This proves graph truncation for the perturbed score. Notice that the terminal negative tail is controlled by a Gaussian rather than by a strict density gap at the last level.

For the limiting marked exploration, the one-path factorial Campbell calculation supplies the same base exponential bin bound. Along a path the residual is a linear functional of orthogonal Gaussian support residuals and independent free normals, conditioned on finitely many base cap cones. Its unconditional Gaussian variance is ||v_perp||^2<=B^2; conditioning costs at most prod I_E^(-1), a finite constant. Gaussian marks are independent of base marks. Thus (3) and the same prefix-cap and summation proof apply in the limit as well. In particular there are almost surely only finitely many paths above any fixed perturbed cutoff (up to finite orientation multiplicities), by taking the decreasing window-complement events and then using finiteness of each compact transcript.

At least one complete path exists; all its score/mark values are finite. With a nonempty root-edge predicate, choose countably many disjoint complete paths and use their independent finite edge patterns, so one is admissible almost surely. Therefore the perturbed supremum is finite and attained. A fixed rank/orientation path has a diffuse scalar PPP sum independent of its finite Gaussian marks, hence has no atom. The set of rank/orientation paths is countable. The maximum is continuous by attainment and this countable union. It has unbounded upper support by selecting a path with one large base mark, the others in finite intervals, and all its Gaussian residuals in bounded sets of positive probability (and admissible root edges if required). Joint compact convergence plus truncation proves the theorem.

## 4. Induced extension windows

Use the induced-copy projection from Agent 20. Write t for the number of extension vertices, f for their internal edges, m_B for the multiplicity of exact root-neighborhood B, and A for the rooted automorphism divisor (1 for labeled embeddings). The type probabilities are q_B(p)=p^|B|(1-p)^(k-|B|) and

    K(p)=p^f(1-p)^(binom(t,2)-f) prod_B q_B(p)^m_B / A,
    w_T(p)=sum_B m_B prod_(i in T) (1_(i in B)-p)/sqrt(p(1-p)).

The uniform first projection is X(P)=K(p)m^t+K(p)m^(t-1/2)L(P)+O_P(n^(t-1) log n), m=n-k, uniformly for p in compact interior intervals. Thus the theorem gives the induced maximum law whenever U(p_n-p_0)->lambda and all roots are active at p_0, even when some or all singleton coefficients vanish. Set w^0=w(p_0) and v=lambda w'(p_0). The derivative is explicit, with w_empty=t and r=p(1-p):

    w'_T= - r^(-1/2) sum_(i in T) w_(T without i)
            - |T|(1-2p)/(2r) w_T.

Center by K(p_n)m^t + K(p_n)m^(t-1/2) sum alpha_E(n)h_E, and scale by K(p_n)m^(t-1/2)/U. The projection error is negligible. Permanently inactive roots can be discarded (with root-edge constraints projected as in the canceled-singleton note). Roots inactive at p_0 but newly active under the perturbation are **not covered**: their weak new levels have a different scale and require extra analysis. Fully canceled first projections are also outside this statement.

**Example: actual induced cross-component coupling.** For k=2, p_0=1/2, choose exact type multiplicities (m_empty,m_{1},m_{2},m_{12})=(1,3,3,5). Then w^0=(4,4,0) on (1,2,12), and w'=(-24,-24,-16). The base degree PPP is shared by the two singleton components, beta=4, and the tangent for the zero-base pair feature is -16 lambda. In this example

    W_lambda = max_(i<j) [4(y_i+y_j)-16 lambda Z_ij],

where the y_i are the points of a single exp(-y)dy PPP and Z_ij are iid standard normals independent of it. For lambda=0 the maximum is the top-two sum. For nonzero lambda its conditional CDF given the y_i is

    prod_(i<j) Phi((z-4(y_i+y_j))/(16|lambda|)).

Interpret the product as the decreasing limit over finite rank sets. Truncation proves that the random maximum is finite. Thus even a genuine induced pattern can require a new Gaussian edge field across equal-density components, not just drifted scalar bridge intensities.

## 5. Consistency with the stable-monomial window and a split-row example

If r_n is supported within base components, then

    U(||w^n|J_E||-alpha_E(n))h_E -> ||v_perp|J_E||^2/(2 beta_j).

Consequently norm centering replaces each local mark y by y+<v_perp|J_E,G>/beta_j-||v_perp|J_E||^2/(2 beta_j^2). When all occurrences of the same normalized base row use the same normalized tangent functional and base orientations remain equivalent, Gaussian exponential tilting of the marked PPP gives the new intensity

    Pr(G_0+v_perp|J_E/beta_j in K_c),

where G_0 is unconditioned standard Gaussian on c^perp. For the common-cardinality monomial perturbation, v_perp=lambda sigma_E c'_E and the shift of the original bridge cap is -ell_E lambda d'_E(S)/2, exactly Agent 45's intensity. Indeed the covariance of the cap variables <c_S,G_0> is the vertex bridge covariance divided by ell_E, and <c_S,c'_E>=d'_E(S)/2. This recovers the stable case, but it does not collapse the general marked process.

For a simple genuine row-symmetry splitting, take k=2 and base w^0_1=w^0_2=a>0, w^0_12=b>0. There is one strictly balanced two-root block with g=2 and beta=sqrt(a^2+b^2/2). Perturb w^n_1=a+delta/U and w^n_2=a-delta/U, preserving b. The two orientations of each base point give residuals +sqrt(2)delta Z and -sqrt(2)delta Z, Z standard normal. Maximizing over them gives a Gumbel of scale beta, with intensity E exp(sqrt(2)|delta||Z|/beta) under alpha centering, or

    2 Phi(sqrt(2)|delta|/beta)

under norm centering. This interpolates continuously from 1 to 2 as the symmetry splits; naively switching the symmetry factor immediately from 2 to 1 would give the wrong bounded-window law. The Gaussian mark is shared, not two independent draws.

Status: new marked-perturbation candidate theorem, with full additional truncation argument. The original source asks for the fixed-density non-induced law, so this is not a separate original-problem solution. Parent fixed-base proofs and this extension require independent review. No formal Lean proof or exhaustive novelty search is claimed.
