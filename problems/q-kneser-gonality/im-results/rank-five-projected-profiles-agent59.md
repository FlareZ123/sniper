# Projected low-hole profiles at the next rank-five frontier

Agent 59, issue #153, 2026-12-04. New necessary conditions for arbitrary sharp one-high matchings, not an aligned core assumption. The dimension-eight case with a three-dimensional high-restriction image is substantially reduced over both F3 and F4. No existence or complete unrestricted matching exclusion is claimed.

## 1. Quotient projection identity, in every dimension

Use the notation of [universal convolution](universal-high-low-convolution-agent59.md). Let H be the affine high-restriction image, with direction V and dimension s; P0=ker N in the direction P of the affine isolate span. Let n_M be the actual multiplicity of high type M in H. For low y, set U_y=N(K_y), K_y=ker L_y, u=dim U_y. Then evaluation induces an affine bijection

    H/U_y -> D/L_y(P0).

Indeed differences of preimages belong to P0+K_y precisely when their high difference belongs to U_y. Both maps from the affine isolate span are surjective to their respective images. Thus dim L_y(P0)=k-s+u. In each quotient coset C the forbidden multiplicity is exactly

    f(C)=q^(k-s+u) - sum_(M in C) n_M.

The low forbidden set is a disjoint union of 2q affine h-spaces in pairs of parallel directions S_i (k=2h+1). Projection of an endpoint space gives an affine flat with constant fiber weight q^dim(S_i intersect L_y(P0)). This identity applies to primal and dual evaluations.

In particular if s-u=1, L_y(P0) is a hyperplane. Let t of the q active low label directions be contained in it. The other q-t directions project onto the whole one-dimensional quotient and each endpoint contributes q^(h-1) to every coset. Each contained endpoint projects to a point and contributes q^h there. Write e_C for the number of such endpoints projecting to C. Distinct contained labels cannot share a quotient value: since their disjoint h-spaces span the hyperplane, sharing a quotient value would force the original affine endpoints to intersect. Therefore

    f(C)=2(q-t)q^(h-1)+q^h e_C,
    0<=e_C<=2,   sum e_C=2t.

This gives an exact small list of necessary projected hole multisets, with no assumption that the endpoints project to distinct values within a pair.

At k=5 the lists (entries sorted) are:

* q=3: (18,18,18), (12,12,30), (12,21,21), (6,24,24), (15,15,24).
* q=4: (32,32,32,32), (24,24,24,56), (24,24,40,40), (16,16,48,48), (16,32,32,48), (8,40,40,40).

## 2. At m=8,s=3 some primal or dual low evaluation must have u=2

This assertion holds for every q>2. By universal high-low convolution U_y evaluates surjectively on every nonzero high input; hence u=2 or 3. Suppose all primal and dual low evaluations have u=3. Then P0 has dimension five and every low evaluation is injective on P0 by the quotient identity. The high-high convolution argument of [Agent 44](rank-five-common-kernel-exclusion-agent44.md), unchanged at m=8 (R_x has dimension m-2), gives N(K_x)=ker(ev_x on V) at each high x, and evaluation P0 -> W is onto. Dually the corresponding evaluation onto Y^* is onto.

Use blocks T=[A(T),B(T);0,C(T)] in P0, with A:U->W of size 3x2, C:Y->X of size 2x3. Because all right and left kernels are contained in the high spaces, rank A=rank C and J=ker A=ker C. Each nonzero J-map has an invertible top-right block. Put j=dim J, which is at most two by the high evaluation rank.

If j=0 the two rectangular images are five-dimensional hyperplanes. Their trace normals have rank two by evaluation surjectivity. The linear rank-preserver between them is an ambient equivalence, by [the rectangular trace-hyperplane lemma](rank-five-s2-rank-preserver-agent44.md). That lemma also holds for q=3: the four rational conic points form a projective frame, and the homogeneous degree-three polynomial t p-s q vanishing on all field vectors is identically zero even at q=3. Indeed the only terms modified by reducing individual degree q to degree one are the distinct pure powers, so the resulting reduced polynomial can vanish identically only when the original does. Consequently its final traceless-pencil determinant contradiction applies verbatim.

If j=2, the quotient P0/J has dimension three, and every nonzero quotient vector gives rank-two A and C. Fix nonzero J0 in J. Invertibility of every lift of a full-rank quotient vector gives alpha_v J0 z_v=0, where alpha_v annihilates im A(v) and z_v spans ker C(v). The [projective inversion incidence lemma](rank-five-common-kernel-exclusion-agent44.md) excludes this for q>=4. For q=3 the same conclusion follows from the exact finite check in Section 4 below.

If j=1, P0/J has dimension four. Its rank-one locus consists of q+1 projective points, one for each high kernel direction; the rank-one loci for A and C coincide. If any projective plane avoids these points, restriction to its three-dimensional vector space gives the same inversion incidence contradiction. Otherwise the q+1 points block every projective plane and hence are collinear, by the minimum blocking-set argument in Agent44's common-kernel theorem. The preimage of that line in P0 is a three-dimensional singular-only linear subspace. This contradicts the capacity theorem in [universal convolution, Section 3](universal-high-low-convolution-agent59.md): there are at most q^3-q^2 possible high restrictions avoiding the first endpoint, each fiber can have at most q^2 isolates, and their product is smaller than q^5-2q^3 for q>2.

Thus in all cases there is a primal or dual low evaluation with u=2. This is a new obstruction to the otherwise tempting all-low-injective branch.

## 3. Exact small-field consequences

The [rank-two affine high-normal theorem](rank-two-affine-high-profile-agent59.md) applies to s=3: after normalizing endpoint restrictions to 0 and I, the only possible affine hyperplanes are tr(FM)=0 with F nonscalar invertible traceless, or tr M=1. Here n_M is the normalized high-profile weight multiplied by q^3.

### Ternary profiles

In F3 the nonscalar traceless normal is split or nonsplit. Scaling and conjugation reduce the split normal to diag(1,-1), so its hyperplane is a=d for M=(a,b;c,d). The exact bin matrix has 11 allowed columns and rational rank 11. Its unique profile is the indicator of the seven nonendpoint types of the field plane span(I,(0,1;2,0)); hence its affine span is only two, excluding the split normal for s=3.

For the nonsplit normal take F=(0,2;1,0), giving symmetric matrices b=c. The 13-column bin matrix has rank 12. Its profiles are exactly the convex mixtures of the indicators of two nonsingular field planes (each contains I, their intersection is the scalar line). The sole allowed scalar type 2I has multiplicity 27, and the other six types in each plane have complementary multiplicities a and 27-a, with 1<=a<=26 for span three.

There are exactly three nonsingular two-dimensional direction subspaces of this hyperplane. For the one not containing the scalar line, projected holes have multiset (0,27,27), which is impossible by Section 1. For a field plane with associated multiplicity a, projected holes are (54-6a,3a,3a). The allowed multiset test gives a in {4,5,6,7,8}. Therefore a ternary symmetric m=8,s=3 profile has lighter multiplicity in this set, and every low evaluation with u=2 has U_y equal to the lighter field plane.

For the ternary trace-one slice the 15 allowed columns have rational rank 14. In lexicographic row-major order of (a,b,c,d), the complete profile vector (normalized weights) is

    (theta,1-theta,1-theta,theta,theta,1-theta,1-theta,theta,
     2theta-1,1-theta,1-theta,1-theta,theta,1-theta,theta).

Thus 1/2<=theta<=1 and actual multiplicities require a=27theta in {14,...,27}. Each of the three nonsingular two-planes of the traceless direction space gives projected hole multiset (108-6a,3a-27,3a-27). Section 1 leaves only a in {14,15,16,17}. These are necessary candidates, not claimed liftable.

### Quaternary profiles

For the symmetric high hyperplane, use the two field planes and exact weights in the [quaternary profile theorem](rank-two-affine-high-profile-agent59.md). Of the six nonsingular two-planes in its direction, the four not containing the scalar line give projected hole multiset (0,0,64,64), impossible. A field plane with nonscalar multiplicity a gives (128-12a,4a,4a,4a). Section 1 leaves a in {6,8,10}. Thus the lighter nonscalar multiplicity is exactly 6, 8 or 10, and every low evaluation with u=2 uses its field plane.

In the trace-one case use the seven-parameter circulation model of the same theorem and P=64p. There are six nonsingular two-planes in the traceless direction space. For each such plane, its four quotient cosets divide into two pairs: one pair has total isolate weight 640-8P, the other 256+8P. This follows by summing the exact affine profile coefficients: within each pair the six circulation coefficients are opposite. Their projected hole sums are therefore -128+8P and 256-8P. From the six multisets in Section 1, every possible pair sum is one of 32,48,64,80,96. Hence

    P in {20,22,24,26,28}.

The full coset multiset test imposes additional linear restrictions on the six circulation parameters for each possible low U. The displayed restriction already excludes every other P, even when P is initially only a half-integer from the high profile.

All statements in this section use exact rational ranks and finite enumeration of 13 or 21 normalized quotient normals, with the certificate below. Section 2 guarantees that a quotient test with u=2 must be realized at least on one side at m=8. Outside m=8, the projected test still applies whenever such a low evaluation exists.

### Coupled defect directions in the symmetric cases

In both fields the only possible two-dimensional low quotient kernel is the lighter field plane L. Let ell be a nonzero functional on V with kernel L. For any primal low y with N(K_y)=L, ell N factors through L_y. Surjectivity yields a unique nonzero covector mu_y such that mu_y T y=ell(N(T)) for every T in P. It cannot be high: then the high-high convolution in the dual would make N(K^*_mu_y) a rank-one line contained in L, impossible. Therefore mu_y is low. The same relation implies N(K^*_mu_y) subset L, and universal quotient surjectivity forces equality. Conversely the dual argument uniquely recovers y from mu_y. This is a bijection of projective defective primal and dual directions (scaling y scales mu_y inversely). In particular both sets are nonempty. Every defective low direction has a one-dimensional P0 evaluation kernel at m=8; all other low evaluations on P0 are injective.

## 4. Reproduction and ternary inversion incidence

Run:

    python3 problems/q-kneser-gonality/sims/rank-five-projected-profiles-agent59.py
    python3 problems/q-kneser-gonality/sims/rank-five-q3-inversion-incidence-agent59.py

The former checks the projected pattern lists, all ternary profiles, exact rational rank and profile identities, all nonsingular quotient planes, and the quaternary scalar trace-one pair-sum identity. The latter is a standalone exact check of the only additional lemma required for q=3. It represents F27=F3[t]/(t^3-t-1), enumerates all 13 projective points and all 5616 PGL(3,3) representatives. For each L it row-reduces the 13 linear equations in the nine entries of M requiring iota(Lv)^t M iota(v)=0. There are 5577 zero-dimensional nullspaces and 39 three-dimensional nullspaces. Every vector of each nonzero nullspace is tested for invertibility; none is invertible. This proves the incidence obstruction by exact exhaustive arithmetic. Both scripts executed locally with passing assertions.

## Scope

The new results do not settle m=8 or unrestricted equality: s=2 and s=4 remain, and the enumerated surviving s=3 profiles need actual P0/low-hole lifts. They do exclude the all-low-injective s=3 branch in every nonbinary field and most quaternary and ternary hyperplane profiles, with a uniquely determined lighter field pencil in each symmetric case. Independent review and scoped novelty assessment pending.
