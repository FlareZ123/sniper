# Exact lower envelope of the last Hadamard-power failure threshold in small orders

**Agent 24, 5 December 2026. Author-level analytic companion; independent review and external priority pending. No new original-count increment.**

This improves the previous upper-semicontinuity and sufficient discontinuity criteria in [threshold-discontinuity-interior-agent24.md](threshold-discontinuity-interior-agent24.md). It distinguishes every isolated final zero from a negative-power obstruction in rectangular matrices of minimum dimension at most four and symmetric matrices of order at most five. No strict log-core assumption is used.

## Statements

Let A be a real positive strictly totally positive (TP) matrix, rectangular or symmetric as specified. Write A^[t] for its entrywise positive power. Define

- tau(A) = sup({0} union {t>0: some square minor of A^[t] is nonpositive});
- nu(A) = sup({0} union {t>0: some square minor of A^[t] is strictly negative}).

The suprema are finite because strict TP2 gives strictly supermodular logs, and the identity permutation uniquely maximizes the exponential sum of every ordered square minor at large t. Always nu<=tau. All limits below are relative to the TP cone, and in the symmetric case to its symmetric part.

**Theorem 1 (exact lower envelope).** If min(m,n)<=4, or if A is symmetric of order n<=5, then

    liminf_(A'->A) tau(A') = nu(A).

In fact there exists a single R>1 such that, setting X_ij=R^(i+j) with the original ordered indices,

    A_e = A circ exp(e X),      lim_(e downarrow 0) tau(A_e)=nu(A).

The ray is symmetric when A is. It remains in the TP cone for sufficiently small e. In any square order <=4 an even simpler ray works: multiply only the southeast entry by exp(e). It stays TP for EVERY e>=0 and tau(A_e)<=nu(A) for every e>0. In particular for unrestricted 4-by-4 matrices the ETP locus (tau=0) has relative closure exactly the matrices all of whose positive powers are TN. In symmetric order five the new conclusion for arbitrary weak log cores is the **relaxed** closure liminf tau=0, not necessarily ETP closure.

More generally, the geometric ray conclusion holds in any dimensions if every singular solid minor at any t>nu(A) has a positive northwest cofactor (delete the last selected row and column), except that in the symmetric case principal minors need not satisfy this condition.

**Theorem 2 (complete discontinuity criterion in these orders).** tau is discontinuous at A if and only if tau(A)>nu(A). In that event the exact maximal downward jump is tau(A)-nu(A), realized asymptotically by the ray in Theorem 1. The last failing exponent r=tau(A)>0 is an isolated zero of at least one minor, with all minors nonnegative on a neighborhood of r. Every such zero has even multiplicity. For symmetric order four this is necessarily the full determinant, of rank exactly three at r.

**Theorem 3 (strict universal bound in symmetric order four).** At a discontinuity in symmetric order four,

    nu(A) > tau(A)/2.

In particular, no sequence of symmetric TP4 matrices approaching A can have limiting threshold at most half the positive threshold of A. The earlier cubic-Hankel construction attains ratios arbitrarily close to 2/3, so the infimum of possible ratios lies in [1/2,2/3]. Strict inequality above does not decide the infimum. Whether nu>=2 tau/3 holds universally, or discontinuities are possible at values tau in [3/2,2), remains open here.

**Theorem 4 (rank-three tangent parameterization).** At any symmetric order-four discontinuity let r=tau(A), normalize B=A^[r] by positive diagonal congruence to first row and column all ones, and let G be its trailing 3-by-3 block minus the all-ones matrix. Exactly the following positive rank-three normalized TN matrices with strict third-order minors occur as potential boundary matrices:

    G = h^2 W W^T,
    W = [(1,0),(p,a),(q,b)]^T as a 3-by-2 array of rows,
    h>0, 1<p<q, a>0, b>(q-1)a/(p-1).

The notation lists the three rows of W. Put u=(pb-qa,-b,a)^T / ||(pb-qa,-b,a)||, a real unit null vector of G. Write S(t)=(1+G)^[t]-1 entrywise; S(1)=G, and S'(1)=M, S''(1)=N with M_ij=(1+G_ij)log(1+G_ij), N_ij=(1+G_ij)log^2(1+G_ij). Necessary exact tangent tests are

    u^T M u = 0,
    u^T N u - 2 (M u)^T G^+ (M u) >=0,

where G^+ is the Moore-Penrose inverse. A strict second inequality, together with the first equality, is sufficient for a strict local minimum zero of the full determinant in exponent and strict TP on both punctured sides near t=1. A separate global tail check t>1 is needed to certify that this is the final failure. If it is final, any scaling B^[s] that is TP and has s!=1 gives a discontinuity with r=1/s. For a putative discontinuity with r>=3/2, the normalized B^[2/3] must have all order-three minors strictly positive, by monotonicity below. This reduces the remaining barrier question to a precise rank-two Gram inequality (or counterexample); no general sign of u^T M u under that extra condition is claimed.

## 1. Third-order zeros are genuine crossings

For any positive TP2 matrix every selected 3-by-3 log minor can be normalized by subtracting first row/column and adding their common entry. The 2-by-2 log core has entries a,b,c,d>0 with a<min(b,c), d>max(b,c), a+d>b+c. After positive row/column normalization, the powered determinant has sign of

    (exp(ta)-1)(exp(td)-1) - (exp(tb)-1)(exp(tc)-1).

The logarithmic derivative of the positive first-product/second-product ratio is phi_t(a)+phi_t(d)-phi_t(b)-phi_t(c), with phi_t(x)=x/(1-exp(-tx)). The function is strictly increasing and strictly convex for x>0: after writing y=tx, its first derivative has positive numerator 1-(1+y)exp(-y), and its second derivative is exp(-y)[(y-2)+(y+2)exp(-y)]/(1-exp(-y))^3>0 (the bracket vanishes at zero and has derivative 1-(y+1)exp(-y)>0). Compare the ordered pair (d,a) with (max(b,c),min(b,c)); strict weak majorization gives positive derivative of the log ratio, either by componentwise increase or by strict convexity at fixed sum followed by increase. Thus each positive third-order zero is simple and has negative sign just to its left. Smaller minors are always strict. In particular for every t>nu(A), every minor of order <=3 is strict.

This argument also gives continuity of the last order-three failure threshold (either no root, or a unique simple positive root), including where it is zero by uniform eventual positivity. This fact is not needed to assume any source theorem about discontinuities.

## 2. Lower envelope and a single explicit perturbation ray

For any A' approaching A, a strictly negative minor of A^[t] persists at that t. Hence liminf tau(A')>=nu(A), taking the supremum of all such t. For all t>nu(A), every minor is nonnegative. Every powered minor is an entire real exponential polynomial in t, not identically zero by eventual positivity. It has only finitely many positive zeros: all are bounded above, and no zeros of a nonzero analytic function accumulate on a compact interval including t=0. Thus the set of positive zero witnesses (a selected minor and t) above nu is finite.

At a singular minor M of order k whose northwest cofactor is positive, perturb log A by e X with X_ij=R^(i+j). The derivative of its determinant at e=0, at that fixed exponent t, is

    t sum_(i,j in minor) Cof_ij(M) M_ij R^(i+j).

The unique largest exponent of R occurs at the southeast corner. Its coefficient is strictly positive by the cofactor hypothesis. Consequently some single sufficiently large R makes every derivative positive at the finite list of zero witnesses requiring this treatment. Rectangular matrices of min dimension <=4 need only order-four zero witnesses, since all smaller minors are strict for t>nu. Their cofactors are strict order-three minors, so the condition holds without further assumptions.

For symmetric A and t>nu, A^[t] is PSD, since its principal minors are nonnegative. In fact all principal minors of A_e^[t] become strictly positive for every e>0 and every such t, including when several ranks are deficient. Indeed set v_i=R^i; the matrix (exp(et v_i v_j)) is SPD by its tensor-power series and the Vandermonde system on distinct v_i. The Schur product of a PSD matrix of positive diagonal with an SPD matrix is SPD: use a sum of diagonal congruences of the latter from a Gram decomposition of the former, and observe that every nonzero vector survives at least one diagonal factor. This is precisely A_e^[t]. In symmetric order <=5 all nonprincipal minors requiring repair have order at most four, so again their northwest cofactors are strictly positive. In higher order we only assume this for singular nonprincipal solid minors. Symmetry of X is automatic.

Now fix any h>nu. Uniform eventual positivity for logs near log A provides a common finite tail threshold T>h. On [h,T], the finitely many zero witnesses to be repaired have positive e-derivative, uniformly in small neighborhoods and sufficiently small e by continuity. Integrate the derivative from zero to e and use the original nonnegative determinant to obtain strictly positive determinants there. On the compact complement, strict positivity persists by uniform continuity. In the symmetric case principal minors already became strict for every e>0. If only solid minors were treated, their strict positivity implies TP by the strict solid-minor criterion. Thus tau(A_e)<=h for all sufficiently small e>0 (one R works for every h, although how small e must be can depend on h). This gives limsup tau(A_e)<=nu, and proves Theorem 1's geometric-ray assertion with the earlier lower bound.

For a square matrix of order <=4, changing only the global southeast entry has an even stronger pointwise effect. Any minor not containing it is unchanged. For any minor containing it, its determinant is affine in the changed entry with slope its northwest cofactor, a minor of order <=3 (the empty cofactor equals 1). That cofactor is unchanged and strictly positive for t>nu. Hence at every t>nu all these minors become strict for every e>0, and all unchanged minors are already strict because they have order <=3. At t=1 all minors were strict to begin with, so the same reasoning directly gives TP for arbitrary e>=0, not just small e. If nu=0, this ray gives ETP matrices. The converse closure implication follows by continuity at each t. In symmetric order <=4 the old stronger fact ETP is relatively closed (all principal powers strict under log-PSD, all order<=3 strict) remains intact.

## 3. Topology and strict half-ratio bound

Uniform eventual positivity and compactness on [h,T] for any h>tau(A) prove upper semicontinuity of tau in arbitrary dimensions. Combine with the lower envelope: continuity iff tau=nu, and the largest downward jump is exactly their difference. If r=tau>nu, all minors are nonnegative on (nu,infinity), and all zeros are isolated; r is a zero by continuity and by eventual positivity. Its zero minors have even multiplicity. For symmetric order four all lower minors at r are strict, so A^[r] is PSD and its full determinant vanishes while a principal triple is positive: rank exactly 3.

For any symmetric order and any such principal singularity at r>nu, necessarily nu>=r/2. If nu<r/2, choose t and r-t both strictly greater than nu and avoiding the finite positive zero set of powered minors. Both powers are SPD, hence their Schur product A^[r] is SPD, a contradiction.

We exclude equality in symmetric order four. Suppose nu=r/2>0. Then C=A^[r/2] is PSD by continuity from exponents >nu; it has positive entries and strict TP2. If rank C=4, C^[2] is SPD. If rank C=3, choose three independent Gram vectors. A fourth vector cannot be proportional to any one of these (all principal 2-minors strict). Express it in their basis; at least two coordinates are nonzero. Its tensor square has a nonzero mixed coordinate, whereas the tensor squares of the three basis vectors have none. Thus the four tensor squares are independent and C^[2] is SPD. Both cases contradict singularity of A^[r]. Rank one is excluded by strict TP2. Therefore rank C=2.

Normalize C by positive diagonal congruence to first row/column ones. Its Schur complement of the first unit entry is rank-one PSD with positive entries by strict TP2, so the normalized C has the form (1+x_i x_j) with x_1=0 and all other x_i>0. Moreover x_1<x_2<x_3<x_4, since minors on rows 1 and 2 and ordered columns are strictly positive. For any p in (1,2), the full determinant of the kernel (1+x_i x_j)^p is strictly negative. To see this, for ordered fixed y_j=x_j consider f_j(x)=(1+x y_j)^p. The initial Wronskian of order k factors into positive column factors (1+x y_j)^p, row factors (p)_i=p(p-1)...(p-i+1), i=0,...,k-1, and the Vandermonde on y_j/(1+x y_j), strictly increasing in y_j. Its sign is positive for k<=3 and negative for k=4. The evaluation determinant has the same sign: divide rows by f_1, subtract successive rows from bottom to top, expand in the first column and express the differences as integrals of (f_j/f_1)' over adjacent intervals. The initial Wronskians of the derivative family are W(f_1,...,f_{j+1})/f_1^(j+1), with the same signs; induction on k gives the sign for the evaluation determinant by integrating fixed-sign determinants at strictly increasing points. This includes x_1=0, since the functions are smooth on an open neighborhood of the compact positive interval. Thus C^[p] has negative determinant for every p in (1,2), giving negative powers A^[pr/2] with exponent >nu. Contradiction. This proves strict inequality.

The earlier cubic-Hankel theorem gives actual discontinuities with nu/r at most 2/3+eta and at least 2/3-eta (via its approximating ray and a negative third-order witness), for arbitrary eta>0. Hence the infimum is at most 2/3, but strict exclusion of equality 1/2 does not force any uniform positive margin above 1/2.

## 4. Tangency normal form and analytic tests

After diagonal normalization at the singular r of a symmetric order-four discontinuity, the PSD rank-three B has the trailing Schur complement G of its first unit entry PSD of rank two. All entries and order-two minors of G are positive (they are minors of B of order two and three anchored at index 1). Take Gram vectors w_i in R^2, with the first vector of B's trailing block rotated to h(1,0). By strict 2-minors of B on rows 1,2 and later columns, the first coordinates of the remaining two vectors are h p,h q, with 1<p<q. Reflect the second axis to make a>0 in w_3=h(p,a). Positivity of order-two minors of G gives b>0 and pb-qa>0. The order-three minor of B on rows 2,3,4 and cols 1,2,3 factors through the 3-dimensional Gram feature rows (1,w_i), with w_1=0. Its sign is that of (p-1)b-(q-1)a, so the stricter bound follows.

Conversely, these strict parameters give B as a Gram matrix of rows (1,w_i), w_1=0, and every triple has strictly positive oriented determinant. The Cauchy-Binet formula proves all third-order minors positive. For two rows i<j of the feature array, its three minors on the coordinate pairs are respectively x_j-x_i>0, y_j-y_i>=0, and det(w_i,w_j)>=0 by the parameter constraints (here x_i,y_i are the two Gram coordinates). Again Cauchy-Binet proves every second-order minor strict, and entries are positive. Rank is exactly three. This proves the claimed parameterization of potential boundary matrices, not that every parameter choice is a tangent.

At exponent t, the determinant of B^[t] equals det S(t) by its unit-anchor Schur complement. Use the orthogonal decomposition into the range of G and its unit null vector u. Near t=1 the 2-by-2 range block S_R(t) remains SPD, and det S(t) has sign of its scalar Schur complement

    L(t)=u^T S(t)u - u^T S(t)P S_R(t)^(-1) P S(t)u,

where P is the orthogonal range projection and the inverse is on the range. Since S(1)u=0, differentiating gives L'(1)=u^T M u and L''(1)=u^T N u-2(Mu)^T G^+(Mu). A local nonnegative zero implies the displayed tests. If the second test is strict, L is positive on both punctured sides near 1; the smaller minors remain strict by continuity. The last-failure and scaling assertions follow from tau(B^[s])=tau(B)/s and nu(B^[s])=nu(B)/s. If r>=3/2, s=1/r<=2/3 and B^[s] is TP by original A; the strictly monotone third-order ratio from section 1 implies that B^[2/3] is TP3. Hence a sufficient route to exclude all such jumps is a proof of u^T M u>0 for all parameter choices in the theorem with B^[2/3] TP3. This is a new focused sign inequality, not a proved assertion.

## 5. Exploratory diagnostics and scope

Numerical shape/scale experiments in the four-dimensional normalized Gram parameterization found no violation of the proposed 2/3 third-order barrier. A preliminary sweep of 4,000 random shapes bracketed hundreds of roots of the first tangent expression across scales; among candidates passing a numerical strict second-derivative test and reliable lower-threshold estimation, the smallest estimated order-three threshold was about 0.6673 after normalization of the tangent to t=1. A separate 5,000-shape/scale sweep found no nonpositive tangent expression among the samples passing a numerical TP3 test at t=2/3. These are exploratory floating-point observations only; extremely small determinants and cancellation require interval or symbolic certification, and no coverage or sign theorem follows. Theorems 1-4 are entirely analytic and do not depend on these samples.

Source context: Fallat-Manjegani-Saeidi Dahaki, arXiv:2610.38757v1, discusses matrix-dependent thresholds and the symmetric order-four exact range [0,1) union (1,2), as recorded in the dossier and earlier manuscript. Bounded current-priority searches for threshold discontinuities and lower envelopes found no matching ray characterization; original-source full retrieval and external novelty are still pending. No claim that the remaining 3/2-to-2 discontinuity range has been solved. No verified-count increment.
