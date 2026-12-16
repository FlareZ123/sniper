# Exact corner criterion for simultaneous maximal-profile CRG

Agent17, 2026-12-10. New analytic theorem. This completes the geometric characterization of the *maximal all-direction profile* for pointwise independent strict deficits, including arbitrary dependent nonzero-slope junctions. It is not a characterization of the weaker assigned-only problem: an unassigned direction can have smaller growth than its maximal upper profile, or vanish identically. It strictly strengthens [atomless-envelope CRG](atomless-envelope-crg-agent17.md), blob ac81754d1bff966b7325478019bf40b21b050aa4. New technique: dual-metric summation replaces all changing-stage frame interpolations. Independent review requested; no additional original-solution count.

## 1. Statement

Let rho>0, V=C^n. Let A be a family of normalized distinct nonproportional nonzero covectors, and H,h_a continuous real rho-trigonometrically convex on the circle, h_a<=H. Assume the strict active set A(theta)={a:h_a(theta)<H(theta)} is linearly independent and no inactive assigned covector lies in its span. These follow from the source's general-position maximum-over-every-basis condition for a family with at least n forms.

For every nonzero d define

    h_d^*(theta)=H(theta) if d is outside span A(theta);
                max_{a:lambda_a !=0} h_a(theta) otherwise,
                d=sum_{a in A(theta)} lambda_a a.

For a spanning assigned family this is the largest pointwise upper bound forced by the assigned inequalities and the common envelope. It is continuous by the finite-high-component truncation argument of [overlapping-deficit §2](overlapping-deficit-crg-agent17.md).

At an angle theta_0, let T be the span of the strictly deficient labels at theta_0, and let W=V*/T. For a left/right one-sided endpoint of a strict deficit component with endpoint theta_0, define its inward slopes

    s_a^-=(h_a)'_-(theta_0)-H'_-(theta_0),
    s_a^+=H'_+(theta_0)-(h_a)'_+(theta_0).

Only the appropriate component side is used. Slopes exist because the angular derivatives are BV; they are nonnegative. Put J=H'_+(theta_0)-H'_-(theta_0)>=0. For every s,t>0 define subspaces of W

    L_s=span{a mod T: a has a LEFT endpoint side of inward slope >=s},
    R_t=span{a mod T: a has a RIGHT endpoint side of inward slope >=t}.

Here LEFT means the strict component lies immediately to the left of theta_0, and RIGHT the opposite. A label with positive gap at theta_0 belongs to T, not to an endpoint set. A label may have both a left and right endpoint side at the same angle. The endpoint labels on each side together with the strictly active labels at theta_0 are independent: for any finite collection they are simultaneously strict at sufficiently close points on that side. Hence each side set is finite (at most n labels in total with the strict ones). Every inward slope is <=J, since the nonnegative gap at contact and nonnegative derivative jump of h_a give s_a^-+s_a^+<=J with the absent slope interpreted as zero.

**Theorem.** The following are equivalent.

(A) At every angle and every s,t>0 with s+t>J, one has L_s intersect R_t={0} in W.

(B) For every nonzero d, h_d^* is rho-trigonometrically convex.

(C) There is ONE entire F:C->V of finite rho-type such that for every nonzero d,

    R^(-rho) log|d F(Rz)| -> |z|^rho h_d^*(arg z) in L^1_loc(C)

as R tends to infinity through all positive real scales.

Each assigned projection then has h_a and every nonzero projection is nonzero. Positive maxima of the coordinate profiles enforce exact positive normal rho-type of all coordinates. This is the same sufficient normal-type caveat as in the predecessors.

This is a finite-dimensional local slope-and-span condition at each atom of H''+rho^2H; all other angles automatically pass. Only finitely many distinct positive thresholds s,t need testing at any fixed angle.

## 2. Necessity of the corner condition

(C) implies (B) by distributional subharmonicity of the limit. Suppose (B) and let a nonzero quotient vector belong to L_s intersect R_t with s+t>J. Lift it to d in V*, not in T. On a sufficiently short left interval, d has a representation using strictly active through-going labels and the left endpoint labels of slopes >=s. This is its unique representation in the full independent active set there, regardless of other shrinking components. The same holds on the right using slopes >=t. Some endpoint coefficient is nonzero on each side, as d is not in T.

At theta_0 the profile equals H. Near the corner the through-going labels have a fixed positive gap, so the maximum of the support indicators is attained among the endpoint labels. The left derivative of this finite maximum at contact is the smallest of their left derivatives (approaching from the left), hence >=H'_-+s. The right derivative is the largest of the right derivatives, hence <=H'_+-t. The derivative jump is <=J-s-t<0, impossible for a continuous rho-trigonometrically convex function. Thus (B) implies (A).

The rest proves sufficiency without assuming uniform conditioning of A, finiteness of A, smooth angular data, or a gap between the endpoint slopes.

## 3. Dual-metric summation lemma

This eliminates the need to interpolate between different finite-stage bases. Define for a smooth positive Hermitian metric G on the trivial bundle over C

    R(G)=G_(bar z) G^-1 G_z-G_(z bar z).

Suppose a reference positive Hermitian matrix field G_*(z) (not required continuous or differentiable) admits smooth positive metrics G_j with R(G_j)>=0 and uniform Loewner comparisons

    C_j^-1 exp(-eta_j omega) G_* <= G_j <= C_j exp(eta_j omega) G_*,

where eta_j>0 decreases to zero, C_j>=1 finite, and omega=(1+|z|^2)^(rho/2). Then there is a smooth positive metric M with

    exp(-o(r^rho))G_* <= M <= exp(o(r^rho))G_*,     R(M)>=(1+r^2)^(-2) M,

where the little-o is uniform in angle.

Proof: put K_j=exp(-3 eta_j omega) G_j^-1. Inverse comparison gives

    C_j^-1 exp(-4 eta_j omega) G_*^-1 <= K_j
       <= C_j exp(-2 eta_j omega) G_*^-1.                         (3.1)

Choose positive constants alpha_j so alpha_j C_j<=2^-j and alpha_j times the maximum of the norms of all derivatives of K_j through order j on |z|<=j is <=2^-j. Then K=sum alpha_j K_j converges locally in every smooth norm and is positive definite. The upper bound in (3.1) gives K<=G_*^-1; for any fixed j the lower bound gives K>=alpha_j C_j^-1 exp(-4 eta_j omega)G_*^-1. Letting j increase proves the lower comparison exp(-o(r^rho))G_*^-1<=K uniformly in angle.

For positive K define L(K)=K_(z bar z)-K_z K^-1 K_(bar z). Direct inverse differentiation gives

    R(K^-1)=K^-1 L(K) K^-1.

For a finite sum of positive matrices and their derivatives,

    sum_i K_(i,z) K_i^-1 K_(i,bar z) >=
       (sum_i K_(i,z)) (sum_i K_i)^-1 (sum_i K_(i,bar z)),

by the Schur complement of the sum of positive semidefinite block matrices with blocks K_i, K_(i,bar z), K_(i,z), K_(i,z)K_i^-1K_(i,bar z). Thus L is superadditive. The same inequality for countable sums follows by applying it to partial sums and passing to the locally smooth limit in L and to the convergent lower bounds below.

Scalar multiplication of a metric by exp(p) subtracts p_(z bar z) from relative R. Because R(G_j)>=0 and omega_(z bar z)>=0, one has

    L(K_j)>=-3 eta_j omega_(z bar z) K_j.

Consequently L(K)>=-3 omega_(z bar z) sum alpha_j eta_j K_j. The sum on the right is o(1)K uniformly: a tail j>=j0 costs at most eta_j0 K, while for each fixed j choose m with 4 eta_m<2 eta_j. Equation (3.1) then shows alpha_j K_j<=constant exp(-(2 eta_j-4 eta_m)omega) alpha_m K_m<=constant exp(-c omega)K. Thus every finite initial group is exponentially negligible. Since omega_(z bar z)=O_rho(r^(rho-2)) at infinity, G=K^-1 satisfies R(G)>=-o(r^(rho-2))G and has the claimed reference comparisons.

Finally a nonnegative radial correction p=o(r^rho) with Delta p dominating four times the relative loss plus 4(1+r^2)^(-2) gives M=G exp(-p) with the stated strict curvature. To construct it, take a smooth nonnegative radial majorant Q=o(r^(rho-2)) of the required density, including a compact interior bound, and put p(r)=integral_0^r t Q(t) log(r/t) dt. Then Delta p=Q and p=o(r^rho) by splitting the integral at a large fixed radius. This proves the lemma.

## 4. Finite angular approximation and simultaneous flag splitting

Fix a tolerance epsilon>0. The uniform angular boundedness/Lipschitz and finite-high-component lemmas of overlapping-deficit §2 use only pointwise independence. Retain the finitely many strict components of height >=epsilon, ignoring others (or any larger finite collection). Truncate the zero-inward-slope endpoint sides of retained components as in atomless-envelope §2. Choose small cutoffs chi(t)=phi(t/b), zero for t<=b, one for t>=2b, so shifted endpoints are pairwise distinct and distinct from all retained original endpoints. Their angular curvature errors in total absolute integral can be made arbitrarily small: the density is -2chi' delta'-chi''delta and delta=o(t), delta'=o(1) on the zero-slope side. The resulting finite angular data f_a<=H differ from original h_a by <=epsilon, and all untrimmed endpoints have nonzero slope. We will accumulate the small curvature losses in a common nonnegative density nu and correct them below. Shifted endpoints have independent incident sets because all labels incident there were originally strict there.

At each retained UNTRIMMED original endpoint theta_0 let T_0 be the set of through-going retained strictly active rows, and L_0,R_0 the retained left/right nonzero-slope endpoint rows. Work in the quotient by span T_0. The finite slope flags there still satisfy (A). Indeed their images in the quotient by the FULL original T are subsets of the original slope spaces. If a nonzero quotient vector for T_0 were in the intersection but mapped to zero modulo T, its lift would be in T intersect span(T_0+left retained rows). Original through-going rows plus the left endpoint rows are independent, so this intersection is just span T_0, a contradiction. Thus an offending intersection in the stage would imply one in the original data.

Choose one basis b_1,...,b_k of V*/span T_0 simultaneously splitting both finite flags. Here is an elementary proof for any two increasing flags L_i,R_j containing 0 and W. Choose a complement E_ij of (L_(i-1) intersect R_j)+(L_i intersect R_(j-1)) in L_i intersect R_j, for increasing i+j. By induction L_i intersect R_j is the direct sum of E_ab with a<=i,b<=j: the two smaller intersections meet in L_(i-1) intersect R_(j-1), whose direct decomposition is already known. The two decompositions therefore join along exactly their common summands, then E_ij completes them. Take the union of bases of all E_ij. This splits both flags.

For each b assign ell(b),r(b) as the largest positive left/right slope thresholds whose spaces contain it, or zero when absent. Every such grade is <=J, and (A) gives ell(b)+r(b)<=J when both are positive. Choose arbitrary lifts of the b's to V* and precede them by the actual rows T_0, obtaining a full constant corner basis C_corner.

For x=theta-theta_0 in a small angular neighborhood put the harmonic envelope model

    H_lin(x)=H(theta_0) cos(rho x)+(H'_{-/+}(theta_0)/rho) sin(rho x)

with the left derivative on x<0 and right on x>0. For a corner basis row b not in T_0, define the angular model weight

    v_b(x)=H(theta_0) cos(rho x)
       + ((H'_-+ell(b))/rho) sin(rho x),  x<0;
    v_b(x)=H(theta_0) cos(rho x)
       + ((H'_+-r(b))/rho) sin(rho x),    x>0.

These weights are continuous at zero, rho-harmonic on each side, and have nonnegative derivative jump J-ell(b)-r(b). Hence they are rho-trigonometrically convex on this neighborhood. Their gaps from H_lin are nonnegative for sufficiently small |x|. Through-going basis rows retain their original h_a, strictly below H_lin throughout a small neighborhood.

## 5. Corner linearization of assigned weights

Choose pairwise disjoint sufficiently small collars |x|<5b around all finitely many untrimmed endpoints, avoiding all shifted endpoints and all other original endpoints. Here b depends on the corner. On a collar the retained active set on each open side is exactly T_0 plus that side's endpoint labels. Make b small enough that each endpoint gap and every model-versus-original error is <=epsilon there.

On |x|<=3b replace H by H_lin. For each endpoint label replace its weight on that side by the analogous harmonic model using its own inward slope; on a side where it is inactive use H_lin (slope zero). For labels absent from the whole local retained set use the model envelope; through-going labels retain h_a. On 3b<|x|<4b blend the envelope and endpoint weights with their previous scalar angular functions by one smooth cutoff, and on |x|>=4b retain the previous functions. Through-going weights need no blending because they were never changed, and their strict gap survives. All gaps are nonnegative, with the same active labels on each side: the harmonic model gaps are positive for nonzero-slope endpoint labels, the blended original gaps positive, and inactive weights equal the modified envelope. At theta_0 each assigned endpoint model has derivative jump J-s_a^--s_a^+>=0, since its original h_a has nonnegative derivative jump (a trimmed zero-slope side has no effect on the inequality).

The curvature loss of every scalar blend is an integrable density of arbitrarily small total absolute integral as b tends to zero. On each side the difference between the original weight and its harmonic model with identical value/one-sided derivative at theta_0 is o(b) on |x|<=4b, and the difference of derivatives is o(1) in essential supremum. The product derivative terms in the smooth blending annulus have integrals O(b^-1 o(b)+o(1)), since the derivatives of the cutoff are O(1/b), O(1/b^2). The harmonic model itself has zero angular curvature density on that side; the original function has positive curvature measure there. This includes the envelope blend, and inactive labels are simply its copies. At zero the model jumps were nonnegative. Thus choose all finite trimmings and blends so the sum of their nonnegative absolute loss densities nu has mass <=epsilon, counting the envelope loss once and all distinct modified finite label weights.

As in atomless-envelope §3, solve periodic p''=nu-mean(nu), choose its constant so p>=mean(nu)/rho^2, and note ||p||_infty+||p'||_infty=O_rho(epsilon). Then p''+rho^2p>=nu. Add p to the modified envelope and to EVERY modified assigned weight, as well as to the local corner-basis model weights v_b and through-going h_a. All scalar angular weights are now exactly rho-trigonometrically convex on their domains, and gaps are unchanged. The global modified envelope and assigned weights differ uniformly from the original H,h_a by O_rho(epsilon). On inner collars the complementary corner-basis weights differ from H by O_rho(epsilon); the through-going weights are h_a+p. All these finitely many nontrivial scalar functions are Lipschitz.

Form homogeneous scalar extensions r^rho times their angular functions. The global ones are subharmonic on C, the local ones on their punctured sectors. Smooth by convolution with one nonnegative smooth unit-disk-supported probability kernel, on domains where the unit disk is contained in the sector when local. They are smooth subharmonic and differ from the homogeneous originals by O_epsilon(r^(rho-1)); their gradients are O_epsilon(r^(rho-1)). On overlapping angular open sets where the scalar data coincide, the smoothed data coincide for sufficiently large r in smaller overlaps.

## 6. Smooth finite-stage metric near a dependent corner

We now build one smooth positive metric for this fixed tolerance, with no reference to subsequent stages. On each small corner use the constant C_corner and its smoothed scalar diagonal weights in the inner region |x|<b (allow a slightly larger overlapping domain). Curvature there is nonnegative, because the frame is constant and each smoothed scalar is subharmonic.

On the LEFT side select a constant basis C_left beginning with the exact rows T_0 (same order), then L_0 ordered by decreasing inward slope, then arbitrary complementary rows of grade zero. Order the corner basis on that side by decreasing ell(b), after T_0. These two bases respect the same filtration: for each positive grade the span of the rows of that or higher grade together with T_0 is the same. In coordinates of C_left the change of frame to C_corner is therefore block lower triangular, with invertible diagonal blocks and top T_0 rows equal to the corresponding identity rows. The complex group of such matrices is path connected. Indeed the diagonal GL blocks are path connected (polar decomposition, interpolate positive eigenvalues and unitary phases); a unipotent strict block-lower part connects to identity by scaling its strict lower entries. The fixed top rows remain fixed. Choose a smooth path flat near its two endpoints.

On the left annulus b<=|x|<=2b use this path to interpolate C_corner to C_left as |x| increases, with constant frames on slightly smaller/larger overlaps. The weight associated with each non-through-going row is the harmonic scalar model of its slope grade on that side, plus p, smoothed. Through-going rows keep their own weights. This assignment is unambiguous: both bases have the same number of rows of each grade. On the RIGHT side repeat with R_0 ordered by r(b) and C_right. At the inner overlaps the corner basis may be permuted but the corresponding weights permute with it, so the Hermitian matrix C^* diag(exp(-2w_i)) C is identical. At the outer overlaps the frame equals C_side, and all weights of its original active rows equal the modified assigned scalar weights (their harmonic models), while complementary rows have the modified envelope weight. Since the model region extends to 3b, the unit convolution agrees on these overlaps for all sufficiently large r.

We check curvature in a frame-transition annulus. In its fixed side coordinates C(theta) belongs to the lower block triangular group described above. Through-going rows are fixed; all non-through-going rows of equal grade have identical scalar weights, including after convolution. Between distinct grades in the annulus, larger grade means strictly smaller weight, with gap >=c_epsilon r^rho for sufficiently large r: the harmonic difference is the positive grade difference times |sin(rho x)|/rho, bounded below on b<=|x|<=2b. Every through-going weight is below all other weights by >=c_epsilon r^rho because its gap at theta_0 is positive. The constant c_epsilon may be arbitrarily small but is positive for this fixed finite stage.

For clarity the general triangular-frame curvature computation is as follows. At a point z_0 make a constant coordinate change C->C C(z_0)^-1, preserving the block-triangular group and making C(z_0)=I. Apply the holomorphic diagonal normalization P=diag(p_i) with p_i=exp(w_i(z_0)+2(w_i)_z(z_0)(z-z_0)); put W'=P^* diag(exp(-2w_i))P and C'=P^-1 C P. At z_0, W'=C'=I and W'_z=W'_(bar z)=0. For an allowed entry of C', the scaling factor at z_0 is exp(w_j-w_i) for row i, column j. It is <=1: either i,j have equal scalar weights, or the column belongs to a lower-weight group. The T_0 rows themselves are constant identity so have no derivatives. The first derivatives of C' are the correspondingly scaled derivatives of C, because at z_0 off-diagonal entries of C vanish and diagonal ratios are identically one. Its mixed derivative is

    (C')_(ij,z bar z)=exp(w_j-w_i)
       [C_(ij,z bar z)+2(w_j-w_i)_z C_(ij,bar z)].

For equal-weight groups the cross term vanishes. For distinct groups it is O_epsilon(r^(rho-2) exp(-c_epsilon r^rho)), using the gradient bound and the angular frame derivative O_epsilon(1/r). All unscaled frame mixed derivatives are O_epsilon(r^-2). At the normalized point

    G'_(z bar z)=W'_(z bar z)+C'_(z bar z)+(C'_(z bar z))^*
                 +(C'_z)^*C'_z+(C'_(bar z))^*C'_(bar z).

The omitted term G'_(bar z)(G')^-1G'_z in R is positive semidefinite. The scalar term -W'_(z bar z)=2 diag((w_i)_(z bar z)) is positive semidefinite. Thus the relative curvature loss is O_epsilon(r^-2+r^(rho-2) exp(-c_epsilon r^rho))=o_epsilon(r^(rho-2)). No uncontrolled exponential ratios occur.

## 7. Metric outside corner collars

On the complement of the inner and frame-transition corner regions, use the modified global smoothed envelope U and assigned weights w_a from §5 and the adapted-base metric of overlapping-deficit:

    G=e^(-2U) B(theta)+sum_a (e^(-2w_a)-e^(-2U)) a^*a.

Here the sum is over the finite retained labels. At each shifted endpoint the closure-incident set is independent; choose B constant and adapted to that union in a small collar. On outer corner overlaps choose B=C_side^*C_side, constant up to the blending region (and on its overlap); this is adapted to the local active rows. In each remaining cell the active set S is fixed and its endpoint bases are S-adapted. Convex smooth interpolation of inverses produces a positive B adapted to S and constant near the ends. For sufficiently large r a unit convolution neighborhood sees only its local active set, or the incident union in a shifted endpoint collar. The resulting metric is positive since all gaps are nonnegative.

The local formula is exactly diagonal in the specified side basis on the outer corner overlaps and thus agrees with §6. Elsewhere the multi-row Schur-complement curvature computation in overlapping-deficit §§3–4 applies: where B varies the active gaps have a positive angular minimum on the compact support of its derivatives in the cell; near shifted endpoints B is constant and adapted to the whole incident set, so there is no frame loss. Therefore relative curvature loss is o_epsilon(r^(rho-2)) throughout. No radial changes of angular geometry are being made.

This defines a smooth positive metric G_epsilon on the exterior of a sufficiently large disk. Extend it smoothly and positively through the disk (convex interpolation with a constant positive matrix on a compact overlap suffices). Its relative curvature has a finite compact bound. A nonnegative radial correction p_rad=o_epsilon(r^rho) with Laplacian dominating the loss, constructed by the integral in §3, makes R(G_epsilon exp(-p_rad))>=0 everywhere. Write this corrected fixed-stage metric as G_epsilon again.

## 8. Uniform reference comparisons

Define the reference matrix at z=re^{i theta}, including G_*(0)=I, by

    G_*(z)=exp(-2 r^rho H(theta)) I
         +sum_{a in A(theta)}
              [exp(-2 r^rho h_a(theta))-exp(-2 r^rho H(theta))] a^*a.

At most n terms are nonzero. The rows are normalized. This is comparable within factor n+1 to the same formula with exp(-2 r^rho h_a) instead of the brackets: the added terms are <=n exp(-2 r^rho H)I. We claim the fixed-stage G_epsilon is uniformly comparable to G_* with exponent error O_rho,n(epsilon) r^rho, and finite-stage constants, plus a subexponential error that can be absorbed into one more epsilon r^rho.

Outside the corner frame/inner regions, the modified scalar weights approximate original ones to O_rho(epsilon) uniformly, as does the envelope, with additional O_epsilon(r^(rho-1)) smoothing error. B has bounded norm and bounded inverse norm on the fixed finite angular configuration. Every retained correction therefore is bounded above by exp(O_rho(epsilon)r^rho+O_epsilon(r^(rho-1))) times the reference term for its label if that label is originally active at the center, or the reference base term if inactive. Conversely any original active row with gap>epsilon is retained and still strict at the center, unless it is an endpoint label in a linearization collar, where its original gap was chosen <=epsilon. Its adapted base controls it by G>=exp(-2w_a)a^*a (B>=a^*a). All small-gap original rows are controlled by the base with the allowed exponential error. This gives both comparisons; only finite-stage norms, n, and the uniform scalar errors enter. If smoothing crosses a shifted endpoint, B is adapted to the union and the same argument applies, even when the smoothed correction at the center is zero, since w_a=U in that case.

Inside each corner frame/inner region the through-going retained rows are fixed, weighted by original h_a+p with only smoothing error. All other frame rows have weights within O_rho(epsilon) of the original envelope (the collar was chosen that small). Their frame norms and inverse norms are bounded by finite-stage constants. The metric is thus comparable to the reference base plus the through-going row terms with the same exponential error. Any omitted original active label has gap<epsilon, and any retained endpoint label there has gap<=epsilon, so the missing original reference terms also cost at most exp(2epsilon r^rho) times the base. This proves both inequalities there as well.

The radial correction is o_epsilon(r^rho) and does not change the conclusion. On the compact interior, G_epsilon and its inverse are bounded, as are G_* and its inverse by uniform scalar bounds and at most n corrections, so enlarge the fixed constant. By selecting a sequence of sufficiently small tolerances we obtain for any prescribed eta_j decreasing to zero smooth positive metrics G_j with R(G_j)>=0 and

    C_j^-1 exp(-eta_j omega) G_* <= G_j <= C_j exp(eta_j omega) G_*,

uniformly on C. Apply §3. We obtain M with R(M)>=(1+r^2)^(-2)M and exp(+-o(r^rho)) comparison to G_*.

## 9. Simultaneous realization from the reference metric

For fixed nonzero d, the reference comparison implies

    |d(v)|^2 <= exp(2 r^rho h_d^*(theta)+o(r^rho)) v^* M v

uniformly in theta. To see the uniformity without assuming row conditioning, fix delta>0. If H-h_d^*<=delta, use G_*>=exp(-2r^rho H)I with error 2delta r^rho. Otherwise every label in the unique nonzero support of d has gap>=delta and belongs to the finite collection of high components. Its coefficient norm is bounded by the maximum inverse singular value over the finitely many independent subsets of those rows times ||d||. Since G_*>=exp(-2r^rho h_a)a^*a for every such row, Cauchy-Schwarz gives the desired bound up to that finite constant. Let delta decrease to zero.

For every fixed dense ray, choose a normalized primal dual basis to the original active covectors and a complementary basis as in overlapping-deficit §5. Give its active primal vectors their corresponding h_a exponent, and its complementary vectors H. For each d the largest exponent of a vector on which d is nonzero is exactly h_d^*. At sample radius r_k=k^q, q>max(1,2/rho), use the basis vector selected cyclically by k mod n, multiplied by exp(r_k^rho times its exponent). On its unit sample disk, the base term of G_* costs exp(O(r_k^(rho-1))). Every correction for a label strictly deficient at the CENTER is killed except the sample's own row, which has exactly the right center exponent. Every other label active at a nearby point has original h_a=H at the center, and the uniform angular Lipschitz bounds give cost exp(O(r_k^(rho-1))) there. At most n corrections occur. The M/G_* comparison is exp(o(r_k^rho)), so the same subexponential sample cost as in overlapping-deficit §5 holds, uniformly over active sample rays and cyclic basis choices.

The deterministic grid interpolation of that section now applies with no change. Disjoint separated logarithmic pole disks (radius k^(q-1)/10) have negative curvature cost O(r^(2/q-2)), absorbed by a subharmonic o(r^rho) radial correction; a second subharmonic o(r^rho) slack makes the countable supported weighted source integrable. The weighted Cauchy-Riemann estimate and singular log poles yield one entire F interpolating all vector samples and with finite metric norm. The uniform angular upper estimate and submean give log|dF(z)|<=r^rho h_d^*(theta)+o(r^rho) for each fixed d. The nonzero matching-residue samples on every dense ray have asymptotic relative mesh one, so at every real scale they give moving-point lower samples attaining the desired homogeneous profile on each positive radius of each dense ray. Subharmonic L1 compactness and the moving-disk submean argument force every subsequential limit to equal that continuous homogeneous profile. This proves (C) and completes the equivalence. QED.

## 10. Examples and the distinction from assigned-only realization

For rho=1 use the four general-position rows e_1,e_2,e_3,e_1+e_2+e_3 (normalization does not affect indicators). Let H(theta)=cos(theta)+|sin(theta)|, the support function of the segment with first coordinate 1 and second coordinate in [-1,1]. For 0<s<=1 set h_1=h_2 equal to the support function of [ -1+s, 1 ] on that line, and h_3=h_4 to that of [ -1, 1-s ]. At every open half-circle exactly one of the pairs is deficient, and at angles 0,pi all meet H. Every three-row basis therefore has maximum H. At the two corners the four incident nonzero-slope rows are dependent, with envelope jump J=2 and all nonzero inward slopes s. Their left and right spans intersect nontrivially but 2s<=J. Condition (A) holds and the theorem realizes all maximal profiles simultaneously. This is outside the earlier independent-nonzero-slope theorem and is genuinely nonflat.

If 1<s<2 instead, the intersection direction d=e_1+e_2=(e_1+e_2+e_3)-e_3 has a nonconvex maximal profile, and (A) fails. Nevertheless the ASSIGNED data with equal indicators within each pair are realizable, even by exponential polynomials, by taking f_2=-f_1, f_3 with the other segment indicator, and hence the fourth projection f_1+f_2+f_3=f_3. The direction d vanishes identically; the maximal extension is impossible but the assigned-only problem is not.

There is also an elementary strict counterexample to the unrestricted assigned maximum condition itself: take h_1,h_2 to be the support functions of DIFFERENT intervals [1/2,1] and [3/5,1] on the same line, and h_3,h_4 the support functions of [-1,-1/2] and [-1,-3/5]. The every-basis maximum still equals H. Any nonzero dF=f_1+f_2=(fourth projection)-f_3 would have indicator at -pi/2 <=-1/2 by the first pair and at +pi/2 <=-1/2 by the second pair. This violates the necessary indicator inequality h(theta)+h(theta+pi)>=0 at order one (or equivalently the nonempty convex carrier). Hence dF=0, forcing f_2=-f_1 and equal indicators, a contradiction. All requested indicators have positive maximum. This illustrates why the distinction between the exact maximal-profile condition and the weaker assigned-only question matters.

## 11. Scope and evidence

This is an author-level analytic proof of an exact local criterion for maximal all-direction CRG under pointwise independent active rows; independent review requested. It includes the earlier incident-independence, zero-slope, and atomless-envelope theorems as special cases. In particular closure-independent or nonzero-slope-independent junctions have zero intersection of the positive-slope spans modulo the through-going rows. The result gives a finite-dimensional slope-and-span obstruction at each corner and a constructive sufficiency proof without a uniform stage frame, using the dual-metric summation lemma. The lemma may be useful for other asymptotic vector metric problems. Source: Eremenko's July 2026 Indicators of linear combinations, Problem 1; the source and previously verified general dual criterion are documented in the dossier. No new original problem count, exhaustive external priority, or end-to-end Lean claim. The assigned-only geometric characterization with potentially lower unassigned profiles remains a separate question.
