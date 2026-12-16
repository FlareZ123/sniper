# Exact nonflat multi-block bicones with unequal abundant surface shares

Agent 105, 8 December 2026. Author-level mathematical companion to Steinerberger §47. New labeled-face flow construction, not a separate original-problem count. Independent review and scoped external priority pending.

## 1. Statement

Use the normalized box model of [A105's sharp multiblock bicone theorem](multiblock-bicone-capacity-agent105.md) (pinned proof blob 3a3a071dc3b926945612375e2ec3af11fd6f264d). There are D=m+n transverse scalar coordinates and one axial coordinate. Write r=1-|x|/L, with all normalized transverse magnitudes at most r. The probability volume law is uniform in this box model, and the normalized surface law is a mixture of the D face laws with shares q_j. The first m (scarce) coordinates each have share p/m; the other n (abundant) coordinates have positive shares Q_1,...,Q_n summing to 1-p. Thus the physical scalar-box widths may all be different on the abundant side. Let 0<p<m/[D(D+2)] and n>=2. Let u be the maximum normalized scarce magnitude.

As before the projected volume and surface densities in u are

    g(u) = (D+1)m/(n+1) u^(m-1)(1-u^(n+1)),
    h(u) = D u^(m-1)[p u^n+(1-p)m/n (1-u^n)].

These depend only on p, not on the individual Q_j. Let G_i(t)=int_t^1 (u-t)^i g(u)du, H_i analogously. The previous one-turn lemma gives a unique interior t satisfying G_0/H_0=G_1/H_1, and C=G_0(t)/H_0(t)>1. Define d(u)=g(u)/h(u) below t, d(u)=C above t. This density is at most C. The normalized capacity is at least C by the convex gauge hinge (u-t)_+.

**Theorem.** Suppose the previous affine-allocation slope criterion L_k(t)<=L_n(t) holds for k=1,...,n-1 (in particular, for every m+n<=36). Then there is a relative open neighborhood of Q_j=(1-p)/n in the positive abundant-share simplex in which the full normalized capacity is exactly C. The attaining boundary law is d(u) times the given surface law, even with unequal abundant shares. For m=1, n=2 this includes open families of genuinely three-distinct-width four-dimensional rectangular bicones. The theorem is not just continuity of capacity: the same explicit scalar hinge is exactly sharp throughout the neighborhood. The proof gives a constructive finite list of affine endpoint inequalities and explicit low-side slack bounds, below.

The prior flatness result is used for smaller conditional high-coordinate bicones, and the prior slope criterion supplies strict affine slack at the uniform abundant-share point. Neither general slope inequality nor multiple unequal scarce shares is assumed solved. The sufficient conditions in Sections 4-5 can also be applied directly without the slope criterion.

## 2. Labeled types and face flows

Use unsigned transverse coordinates with independent fair signs and a fair axial sign, as in the pinned box model. Put A(u)=(D+1)m u^(m-1). For each subset S of the abundant labels [n], let k=|S|, l=n-k, and b_S=u^k(1-u)^l. S is the set of abundant magnitudes at most u. The source density of this *individual* type is

    g_S=A b_S (1-u)/(l+1).

Conditional on u,S the low abundant coordinates and the nonmaximal scarce coordinates are independent uniform magnitudes on [0,u], with a uniform scarce maximum label. The high abundant coordinates and r are the uniform ordered configuration of l+1 independent uniform [u,1] samples, with the maximum designated as r and the rest uniformly labeled. Equivalently, rescaling the high magnitudes to [0,1] and x to x/[L(1-u)] gives uniform volume in the standard signed l-coordinate bicone. The conditional geometry, including all actual coordinates, is affine in u when the normalized parameters and labels are fixed. These statements follow by constant joint volume density on 0<=all magnitudes<=r<=1, integrating (r-u)^l over r in [u,1].

Write alpha_j=d(u)D Q_j/(D+1), alpha=(1/n)sum_j alpha_j, gamma=d(u)D p/[(D+1)m]. For S proper, j not in S, the target density of type S and active abundant face j is

    eta_(S,j)=A b_S alpha_j/l.

Indeed fixing the active magnitude to r and integrating the other l-1 high magnitudes gives (1-u)^l/l. The target with active scarce face has S=[n] and density eta_full=A gamma u^n, with the scarce maximum label uniform since scarce shares are equal. The conditional low geometry is unchanged; the conditional abundant-face geometry has r the maximum of l independent [u,1] samples, active label j, the others uniformly labeled. Equivalently this is the normalized face-j law of the smaller signed l-coordinate bicone.

Let F_(S,j) be the mass density routed from source type S union {j} to target (S,j). This conversion is a pointwise mean-preserving chord expansion of low abundant coordinate j to +/-r; the original high magnitudes and r have exactly the l-sample target geometry. Let s_(S,j)=eta_(S,j)-F_(S,j) be the same-type contribution from source S. Required source-type arriving density (after any scalar transport in u) is

    theta_S = sum_(j notin S) s_(S,j) + sum_(j in S) F_(S minus {j},j),

for S proper, and theta_full=eta_full+sum_j F_([n] minus {j},j). The sums telescope: sum_S theta_S=sum_S,j eta_(S,j)+eta_full=d h. This is simply conservation in a labeled subset lattice. Nonnegative flows, plus a same-type map with face fractions proportional to s_(S,j), realize these densities.

## 3. Biased same-type map

For l>=1, suppose all fractions pi_j=s_(S,j)/sum_j s_(S,j) satisfy pi_j>=1/[l(l+2)]. (A zero same-type total can be skipped.) By Theorem A of the pinned prior proof, the standard signed l-coordinate bicone's probability volume is in convex order below its boundary mixture with these face probabilities. Theorem A is valid in normalized coordinates: the vertex mixture proof applies directly to the face laws, or realize the weights by positive widths. The l=1 case is automatic.

We explain why this supplies the required conditional map despite the high magnitudes being shifted by u. Hold the low and scarce coordinates fixed. Set X=x/[L(1-u)] and Z_j=epsilon_j (v_j-u)/(1-u) for each high magnitude v_j with sign epsilon_j. Apply the smaller-bicone martingale kernel (X,Z)->(X',Z'), symmetrized under independent high-coordinate sign flips. Its output face mixture has the desired geometry; the distribution of (X',|Z'|) conditional on the unsigned input high coordinates and X is independent of the original high signs. Define M'_j=u+(1-u)|Z'_j|. Conditional on the original input, E M'_j>=u+(1-u)|Z_j|=v_j by Jensen. Use independently randomized output signs, equal to epsilon_j with probability (1+v_j/E M'_j)/2 and opposite otherwise. This gives E[signed M'_j | input]=epsilon_j v_j, and preserves E[x'|input]=x by the linear axial scaling. Since the original independent fair signs are independent of (X',|Z'|) and of these sign probabilities by equivariance, the output high signs are again independent fair signs conditional on all unsigned output data, X', face and low/ scarce geometry. The output is exactly the required physical face law, not merely a distribution of radii. All outputs have r'=u+(1-u)(1-|X'|); except for surface-null ties they are on the true active abundant face. Measurability in variable u and fractions causes no selection gap: for fixed l use the finite vertex mixture from Theorem A, with coefficients (pi_j-1/[l(l+2)])/(1-l/[l(l+2)]), and fixed symmetrized kernels for its vertices. The input/output scaling and sign expectation are measurable. Thus any sufficiently small perturbation of uniform same-type face fractions can be implemented. Uniform fractions can also use the original explicit deletion map.

## 4. Low side: perturbation by pair swaps, with uniform slack down to u=0

Below t, alpha=G/(1-u^n+beta u^n) where G=(1-u^(n+1))/(n+1), beta=pn/[(1-p)m] in (0,1). The projected ratio has derivative proportional to n(1-beta)-(n+1)u+(1-beta)u^(n+1); it is decreasing and is negative at u=1-beta. The cutoff t lies on its increasing side by the previous one-turn lemma. Hence t<1-beta and alpha>=1/(n+1) on [0,t]. Put B_k=binom(n,k)u^k(1-u)^(n-k) (total unlabeled binomial type). At equal abundant shares the previous low-side flow has

    R_k = A[(alpha-1/(n+1)) sum_(i<=k) B_i + u B_k/(n+1)], k<n,
    F^0_(S,j)=R_k/[binom(n,k)(n-k)].

The formula follows by summing eta_i-g_i and the binomial identity sum_(i<=k) g_i/A=[sum_(i<k) B_i+(1-u)B_k]/(n+1). The pinned prior proof gives R_k<=g_(k+1), and the inequality is strict for 0<u<=t, since alpha=G/(1-u^n+beta u^n)<G/(1-u^n)=U_(n-1)<=U_k. Here g_i denotes total unlabeled type density and U_k is the prior upper-allocation bound. In particular

    F^0_(S,j) >= A b_(S union {j})(1-u)/[(n+1)(n-k)],
    s^0_(S,j) = [g_k-R_(k-1)]/[binom(n,k)(n-k)] > 0

(with R_-1=0). The normalized residual s^0/(A b_S) extends continuously to u=0 with value 1/[(n+1)(n-k)]: alpha-1/(n+1)=O(u^n), hence F^0/(A b_S)=O(u)+O(u^(n-k)) tends to zero. Consequently the following constants are strictly positive:

    B = max_[0,t] alpha(u),
    cF = (1-t)/[(n+1)n],
    cs = min_(proper S, j notin S, u in [0,t]) s^0_(S,j)/(A b_S),

using the indicated limit at zero. These are uniform relative margins, including arbitrarily small u, not just pointwise continuity.

Let e_j=n Q_j/(1-p)-1, sum_j e_j=0, so alpha_j=alpha(1+e_j). Write e as a nonnegative sum of pair transfers lambda_ij(E_i-E_j), E_i standard coordinate vectors, lambda_ij>=0, Lambda=sum lambda_ij=||e||_1/2. Such a decomposition is obtained by matching positive and negative coordinates. For each pair (i,j) and every S avoiding i,j, set k'=|S|+1, l'=n-k'>=1 and add to the corresponding two flows

    Delta F_(S,i) = + A b_(S union {i}) alpha lambda_ij/l',
    Delta F_(S,j) = - A b_(S union {j}) alpha lambda_ij/l'.

Add all these perturbations to F^0. For a type T containing i but not j, its target total eta_T decreases by A b_T alpha lambda_ij/(n-|T|), and its outgoing flow to T minus {i} increases by exactly that amount. This cancels in theta_T. For a type containing j but not i the opposite cancellation holds. For a type containing neither, the two incoming edge changes cancel; its target total is unchanged. For a type containing both (including full) there is no change. Thus theta_T=g_T remains true pointwise for *every labeled type*, not just its aggregate count. This directed pair-swap uses the common smaller type, avoiding the false blowup from routing through a larger type near u=0.

For each edge the magnitude of the perturbation is at most B Lambda A b_(S union {j}). The same-type residual perturbation is at most B Lambda A b_S/(1-t), since |e_j|<=Lambda and b_(S union {j})/b_S=u/(1-u)<=t/(1-t). Therefore if

    Lambda < min(cF/(2B), (1-t)cs/(2B)),

all flows remain nonnegative and each s lies between one half and three halves of its uniform value. The same-type face fractions are at least 1/(3l), hence at least 1/[l(l+2)] (l=1 trivial). Apply Section 3 and the conversion chords at unchanged u. This realizes the exact proposed low-side target. The formulas and bounds are also directly usable as a sufficient test for noninfinitesimal perturbations.

## 5. Saturated tail: labeled affine moment recursion

On [t,1], all alpha_j and gamma are constants; alpha=(sum alpha_j)/n=C D(1-p)/[(D+1)n]. For each proper type S choose an affine z_S(u) so that its same-type contributions are equal across the available high labels:

    s_(S,j)=A b_S z_S/l,
    F_(S,j)=A b_S (alpha_j-z_S)/l.

Define z_S recursively in increasing cardinality. The two equations

    int_t^1 u^i A b_S z_S du
      = int_t^1 u^i [g_S-sum_(j in S) F_(S minus {j},j)] du, i=0,1,

uniquely determine its intercept and slope because the Gram determinant of 1,u for positive weight A b_S on (t,1) is positive. Coefficients depend affinely on the alpha_j. For the empty type z_empty=(1-u)/(n+1), independent of the shares. For full type no z is needed: mass and first moment follow by telescoping the flow identities and the two total scalar moment equalities G_i=C H_i. Thus all theta_S have the two affine moments of g_S.

At the uniform point, uniqueness of the recursion gives z_S=alpha a_k for the previous affine allocation a_k=c(1-u)-delta ell_k, where c=1/[(n+1)alpha]<1, delta=1-c>0 and ell_k is the weighted affine regression of S_k=sum_(j<k)B_j/B_k. (This follows also by aggregating the labeled identities.) For k>=1 the function S_k is strictly convex, decreasing and nonnegative on (t,1], with S_k(1)=0. Its residual from its affine regression is strictly convex and has zero weighted mass and first moment, so it is positive at both endpoints: if the residual were nonpositive at either endpoint, the sign pattern would have at most one sign change, contradicting the two zero moments by multiplying by the affine function vanishing at that sign change. In particular ell_k(1)<0. Also ell_k(0)>=0 by its decreasing slope and nonnegative weighted mean. By the assumed slope criterion L_k<=L_n=1/kappa, kappa=(n+1)alpha-1, a_k is nonincreasing. It follows that

    0 < a_k(1) <= a_k(0) <= c < 1  (1<=k<n).

The empty type has z_empty(1)=0 and z_empty(0)=1/(n+1)<alpha, with no dependence on the perturbation. Finitely many affine coefficients depend continuously on the alpha_j, so in a relative open neighborhood of the uniform shares the following finite endpoint test holds:

    0<=z_S(0), z_S(1)<=min_(j notin S) alpha_j   (all proper S).

In particular all s and F are nonnegative. For proper S the arriving/source density ratio is

    theta_S/g_S = (l+1) z_S/(1-u) + sum_(j in S) (alpha_j-z_(S minus {j}))/u,

and for full S it is gamma/(1-u)+sum_j(alpha_j-z_([n] minus {j}))/u. The ratios are convex functions on (t,1): affine quotients reduce to a constant plus nonnegative multiples of 1/u and 1/(1-u), by the endpoint test. Hence theta_S-g_S is negative on at most one interval and nonnegative outside it. Subtract the affine secant of any convex test across that negative interval; the two matched moments give g_S<=_cx theta_S (if there is no negative interval the measures coincide). This argument uses a finite density measure; endpoint singularities of ratios are harmless.

Use a scalar martingale from g_S to theta_S on [t,1] independently of the conditional normalized geometry of source S. Because the full trajectories are affine in u, this is a vector martingale, with the exact source-S conditional geometry at the new u. Then allocate by the flows above: same-type uniform deletion or conversion of the specified low label. The same-type uniform map is Section 3 with uniform fractions, or the prior explicit map. This produces the entire saturated tail target, including the full scarce type. Combined with Section 4, it proves the upper bound C; the hinge supplies equality.

This is an attaining tagged martingale / convex-order proof in the existing capacity framework, not a claim of a bounded exact untagged stationary realization.

## 6. Explicit genuinely three-width example

Take m=1,n=2,D=3, t=1/2. Exact scalar moments M_i=(1-2^(-1-i))/(i+1) give

    alpha=577/1440, gamma=5/288, beta=25/577,
    p=25/1179, C=131/120.

The two equations (3 alpha-1)M_i+3(gamma-alpha)M_(2+i)+M_(3+i)=0 for i=0,1 are exact, and p<1/15. By the prior one-turn theorem t is the unique interior cutoff and C the hinge lower bound. Choose the abundant shares

    Q_minus=(577/1179)*(99/100), Q_plus=(577/1179)*(101/100).

They are positive, sum to 1-p, and all three shares differ. Thus alpha_minus=6347/16000 and alpha_plus=58277/144000 on the tail. On the low side B<=4/9, cF=1/12 and cs>=1/12. For the last bound, the normalized empty-type residual is (1-u)/6>=1/12; for a singleton it is (1-u)/3-(1-u)(alpha-1/3)/(2u), at least 1/6-u/[6(1+u)]>=1/9 because alpha-1/3<=u^2/[3(1-u^2)] for u<=1/2. The perturbation Lambda=1/100 satisfies both strict low-side bounds.

The singleton recursions give these exact affine endpoints (the subscript identifies the *low* abundant label, so its upper constraint is the other label's alpha):

    z_minus(0)=165161/608000,    z_minus(1)=3041/608000;
    z_plus(0)=1443751/5472000,   z_plus(1)=10277/1824000.

Both endpoints are strictly between 0 and the other label's alpha. Also z_empty(0)=1/3<min(alpha_minus,alpha_plus), z_empty(1)=0. The [Lean scalar certificate](../sims/UnequalBicone105.lean) checks both total moments, normalization, strict nonflatness, both singleton two-moment systems, endpoint feasibility and the low-side numerical slack: 13 declarations checked in Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. The analytic integrations, flow proof and martingale theorem are not end-to-end formalized.

Thus the exact capacity is (131/120) V/P for this genuinely anisotropic four-dimensional body. To realize the shares with actual widths, for axial half-length L=1 choose a common H>max_j 1/q_j and width A_j=1/sqrt((H q_j)^2-1). Then c_j=sqrt(A_j^(-2)+1)=H q_j, so the normalized face shares are exactly q_j. For example H=100 works. The three widths are all distinct. V/P is the geometric volume/surface ratio of the resulting body.

## 7. Transfer and unresolved frontier

For arbitrary centered tangential blocks, split each block surface fraction equally among its scalar-box proxy coordinates. The normalized independent cone directions have mean zero. The angular Jensen transfer in the pinned prior proof (Section 2) maps any scalar-box convex-order proof to the original body: average an ambient convex test over independent directions, obtaining a jointly convex separately nondecreasing function of the nonnegative block gauges, then compose with cube maxima. Thus the theorem applies whenever the scarce group has equal per-scalar shares and the remaining abundant per-scalar shares lie in the proved neighborhood. The sharp hinge is the maximum normalized gauge over the scarce blocks, so no geometric lower-bound loss occurs. This gives new nonflat multi-block families beyond two equal-share classes.

The proof also isolates an algorithmic sufficient test: use actual labeled low flows (including arbitrary pair decompositions) and the finite affine endpoint test on the tail. The all-dimensional two-block regression inequality and general unequal scarce shares are still open. In fact equality in a hinge of the maximum of several scarce coordinates constrains the martingale to preserve the uniquely active scarce label on its positive cell; unequal scarce surface weights need different tests or densities. No new original count, no general exact untagged finite-hitting claim, and the original §47 scope/priority gate remains unchanged. This extends, rather than independently verifies, the previous A105 Theorems A/B.
