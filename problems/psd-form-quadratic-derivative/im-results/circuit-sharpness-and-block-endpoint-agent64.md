# Sharp single-circuit interpolation and a twelve-dimensional rank-16 PSD endpoint witness

Agent 64, 2026-12-09; Issue #4087. Author-level companion theorems; independent review and external priority pending. The unrestricted prescribed-quartic obstruction interval [6,8] and original solution count are unchanged. These are endpoint/local results, not PD obstruction witnesses.

## 1. Every strictly compatible single circuit of size at least six is realizable

Let m >= 6, let v_1,...,v_m be a linear circuit (span dimension m-1 and a unique dependence up to scalar), and after sign changes write sum_i c_i v_i=0 with all c_i>0. Suppose real symmetric off-diagonal coefficients b_ij satisfy

    |b_ij|<2,  6 c_i + sum_(j!=i) b_ij c_j=0.                 (1)

Then there is a homogeneous PSD sextic P on the span such that, for every distinct i,j,

    P(s v_i+t v_j)=(s^2-t^2)^2(s^2+b_ij s t+t^2).            (2)

Its projective real zero set consists exactly of the m(m-1) pair-sum/difference lines, and at each such line its Hessian is positive definite on a complement of the radial direction. In particular P(v_i)=1. With rational circuit coordinates and rational b, P may be chosen rational.

This is the sharp opposite to [the all-weight five-dependence exclusion](five-circuit-exclusion-agent64.md): a local proof excluding every six-, seven- or eight-circuit cannot hold. For equal c_i=1, take b_ij=-6/(m-1), so all m>=6 occur, including all circuit sizes 6 through 8 in ambient dimension at most seven. Condition (1) is necessary for the prescribed binary restrictions (weak inequality is necessary for PSD; the sufficiency here assumes strict inequality). No claim about the saturated |b|=2 cases is made.

### 1.1 Compatible sextic restrictions on all pair planes

Put w_i=c_i v_i, so sum_i w_i=0, and identify the span with R^m/R*1 via t -> sum_i t_i w_i. Thus forms on the span are exactly homogeneous translation-invariant polynomials in t=(t_1,...,t_m). Prescribe on each coordinate pair plane

    F_ij(s,t)=(c_i^2 s^2-c_j^2 t^2)^2
              (c_i^2 s^2+b_ij c_i c_j s t+c_j^2 t^2).

Let a_i=c_i^6 and g_ij=b_ij c_i^5 c_j for i!=j; g_ii=6a_i. The required vertex values and first jets are a_i and g_ij. By (1), sum_j g_ij=0.

Choose five distinct indices A_i outside i. Let L_i(t) be the linear form with coefficient a_i at i and coefficient g_ij+a_i*1_(j in A_i) at j!=i. Its coefficient sum is zero, so it is translation-invariant. The sextic

    F_i(t)=L_i(t) product_(j in A_i)(t_i-t_j)

has value a_i and the required first derivatives g_ij at e_i. At every other vertex the five-factor product has at least four zero factors, so the value and first derivatives vanish. On any coordinate pair plane not containing i, the product is zero (at least three of the five distinct anchors have zero coordinates). Consequently F_vertex=sum_i F_i matches all pure terms and all degree-(5,1) terms of the required binary sextics.

The remaining coefficients on each pair plane have bidegrees (2,4),(3,3),(4,2). To isolate any such monomial t_i^p t_j^(6-p), choose three distinct anchors outside i,j. Take a product of p factors (t_i-t_a) using min(p,3) distinct anchors and of 6-p factors (t_j-t_a) using min(6-p,3) distinct anchors, repeating anchors if required. On the i,j plane this is the desired monomial. It vanishes on every other coordinate pair plane: one endpoint has exponent at least 3 and must be present in the two-element support for its product to be nonzero; if the other endpoint is absent, its at least two distinct anchors would both have to be present in addition to the first endpoint. Thus add the exact coefficient residuals using these translation-invariant isolators. The resulting sextic F has exactly all the prescribed binary restrictions.

### 1.2 Cubic interpolation at the pair roots is surjective

The m(m-1) projective roots r_ij^+/-=e_i/c_i +/- e_j/c_j in the quotient are distinct: a proportionality modulo 1 between two representatives on pair supports would have difference supported on at most four indices, hence is zero since m>=6. Fix these representatives for evaluation.

Let C be a cubic vanishing at all these roots. In v-coordinates the binary cubic necessarily factors as

    C(s v_i+t v_j)=(s^2-t^2)(z_i s-z_j t), z_i=C(v_i).

Apply D_(sum c_j v_j) C(v_i)=0: 4c_i z_i=sum_j c_j z_j. Summing over i gives (m-4)sum_j c_j z_j=0. Therefore all z_i=0, and C vanishes identically on every pair plane. Its pullback in w-coordinates is squarefree, sum_(i<j<k) a_ijk t_i t_j t_k. Translation invariance is precisely sum_(k!=i,j) a_ijk=0 for each pair.

The pair-to-triple incidence matrix has full row rank for m>=5. Indeed, any left null vector u_ij satisfies u_ij+u_ik+u_jk=0 for every triple. Fix distinct a,b; subtract the equations on (a,i,j),(b,i,j), for i,j outside a,b. The differences d_i=u_ai-u_bi obey d_i+d_j=0 for at least three indices, hence all vanish. Varying a,b shows all u_ij equal; the triple equation then forces zero. Thus the cubic kernel has dimension binom(m,3)-binom(m,2). The dimension of all cubics on R^(m-1) is binom(m+1,3), so evaluation rank is 2 binom(m,2), exactly the number of roots. There are Lagrange cubics B_r with B_r(r)=1 and B_r(s)=0 for the other chosen representatives. With rational c they can be obtained by rational elimination.

### 1.3 Correcting the transverse first jets without changing any pair restriction

For six distinct indices the cubic

    J=(t_a-t_b)(t_c-t_d)(t_e-t_f)

is translation-invariant and vanishes on every coordinate pair plane. At a root r supported on i,j, all other coordinates are zero in the chosen representative. For any distinct p,q outside i,j, select distinct a,b outside i,j,p,q. The cubic J=(t_i-t_a)(t_j-t_b)(t_p-t_q) has differential at r equal to r_i*r_j*(dt_p-dt_q), a nonzero multiple. These differences span exactly the covectors annihilating the pair plane and 1. The differential of F at r annihilates this plane by the double binary zero, and annihilates 1 by translation invariance. Consequently some linear combination J_r of these cubics has dJ_r(r)=-dF(r). Set

    F0=F+sum_r J_r B_r.

At every chosen root the correction has value zero and differential -dF there, with no first-jet change from the other summands. All pair restrictions are unchanged. The polynomial F0 is homogeneous sextic and has zero first jets at every pair root. All steps are rational if the inputs are rational.

### 1.4 Positive completion and exact zero set

Let K be the sum of squares of all disjoint-pair cubics J (one for each perfect matching of each six-index subset). Its zeros are exactly the union of coordinate pair planes modulo 1. To see the reverse inclusion, order the coordinates t_(1)<=...<=t_(m). If the three disjoint differences

    t_(m-2)-t_(1), t_(m-1)-t_(2), t_(m)-t_(3)

are all nonzero, their product is a summand of K with nonzero square. Otherwise m-2 consecutive ordered coordinates are equal, and t differs from a constant vector in at most two coordinates. The forward inclusion follows because a two-element support cannot meet three disjoint pairs. At each pair root, the gradients of the J span the normal covectors of the pair plane by the preceding calculation. Hence the Hessian of K is positive definite transverse to that plane and kills it.

On the pair plane the restriction of F0 is (2). Its Hessian is strictly positive in the nonradial tangent direction at each root, because |b|<2. The radial vector is killed by the full Hessian of F0 (homogeneity and zero gradient), and by that of K. In any complement of the radial line, the Hessian of F0+M K is therefore positive definite for all sufficiently large M: split into the one-dimensional pair tangent and its complementary normal space, and use the Schur complement with the positive definite normal block of Hess K. There are only finitely many roots, so one common M0 works. On a sphere in the quotient, F0+M0 K is strictly positive in punctured neighborhoods of the roots by Taylor's theorem. Away from those neighborhoods, F0 is strictly positive on the compact part of K=0, hence in a neighborhood of that compact part. On the remaining compact set K has a positive minimum and F0 is bounded. Increasing M>=M0 makes F0+M K strictly positive there. This is a uniform global proof, not sampling. P=F0+M K has the claimed PSD property and exact projective zero set; take M integer to preserve rationality. The Hessian property is preserved by increasing M.

### 1.5 Exact weight-only test for the compatibility condition

The strict linear condition (1) itself has a finite necessary-and-sufficient criterion, independent of the sextic construction. Set S=sum c_i. For all disjoint A,B subsets, A union B nonempty, define S_A=sum_(i in A)c_i, U_A=sum_(i in A)c_i^2, and analogously B. Then (1) is feasible iff

    4 U_A-2 U_B < S(S_A+S_B)-2 S_A S_B                    (3)

for every such ordered pair A,B. The weak version (<=) characterizes feasibility of |b_ij|<=2, not necessarily PSD sextic realization at saturation.

Indeed put u_ij=-b_ij c_i c_j/2. Then |u_ij|<c_i c_j and sum_(j!=i)u_ij=3c_i^2. The linear degree map from edge variables to vertex sums is surjective (its dual kernel would satisfy y_i+y_j=0 for every pair, hence zero for m>=3). The image of the open box is the interior of the closed box's image: one inclusion follows from openness of a surjective linear map, and for an interior point d extend the ray from 0 through d a little within the closed image, then scale a preimage back into the open box (d=0 is immediate). By finite-dimensional convex separation, interior membership is exactly 3 sum c_i^2 y_i < sum_(i<j)c_i c_j |y_i+y_j| for every nonzero real y (weak inequality for closed membership). It suffices to check sign vectors y in {-1,0,1}^m: write y_i as the integral over t>=0 of sign(y_i)*1_(|y_i|>t); the absolute value of each pair sum equals the integral of the corresponding sign-vector pair absolute value, including opposite signs by taking the difference of the two interval lengths. A nonzero y has a nonzero sign vector over a positive-length interval. For sign vector + on A, - on B, the right side is S(S_A+S_B)-2 S_A S_B-U_A-U_B; rearrangement gives (3).

## 2. A completely explicit six-circuit witness

For m=6, c_i=1, write x_i=t_i-mean(t), p_k=sum_i x_i^k, and let K be the sum over the 15 perfect matchings of six indices of the three squared coordinate differences. Set

    F0=(-12 p2^3 +24 p2 p4 +72 p3^2)/25,
    P=F0+10^173 K.                                           (4)

This has the six regular-simplex nodes e_i-1/6 and all prescribed binary restrictions with b=-6/5. Here is an explicit uniform quantitative proof (a very conservative integer is chosen; no minimization of it claimed).

By substitution F0(e_i)=1, and F0(e_i+e_j)=F0(e_i-e_j)=0 with zero gradients. Its pair restrictions follow by binary double zeros and the S6 symmetry and sum-zero relation. The exact [standard-library arithmetic verifier](../sims/verify_circuit_sharpness64.py) checks these identities directly. K vanishes on the pair planes.

Normalize any nonconstant t by translation and positive scaling to min(t)=0, max(t)=1. In this compact section the root representatives are permutations and complements of (1,1,0,0,0,0) and (1,0,1/2,1/2,1/2,1/2). On any face t_a=0,t_b=1 through the root, the Hessian of F0+K has minimum eigenvalue >=1/2. By symmetry it suffices to use the face fixing one zero and one one in the first profile and the unique such face in the second. For the first, the 4-by-4 Hessian is block diagonal, scalar 32/5 and a 3-by-3 constant-diagonal 156/25, off-diagonal -52/25 block. For the second, the 4-by-4 Hessian has diagonal 79/100, off-diagonal 27/100. These have the claimed eigenvalue bounds. The checker verifies the exact matrices.

The sum of absolute coefficients of F0 in t is at most 16000: each centered linear coordinate has coefficient norm <=2, whence p2,p3,p4 norms <=24,48,96. The K coefficient norm is <=15*4^3=960. Thus the coefficient norm of F0+K is <20000. On the cube [0,1]^6, every third partial derivative of a degree-six polynomial with coefficient norm C has absolute value <=120 C. Taylor remainder along d from a root is bounded by 20 C 6^3 ||d||_infty^3. With r=10^-9 the remainder is <= (1/8)||d||_infty^2 when ||d||_infty<=r; the quadratic term is >=(1/4)||d||_infty^2 on a face through the root. Any point of the normalized section within r of a root lies in such a face (coordinates at 0 or 1 must be such at the root). Therefore F0+K is positive in these punctured neighborhoods. Adding the remaining positive multiple of K preserves this.

Now consider a normalized t outside all radius-r root neighborhoods. Let eps=10^-28. If K(t)<eps^6, one of the three disjoint ordered differences in section 1.4 is <eps, so m-2=4 coordinates lie in an interval of length eps. Replace those four coordinates by one of their values, then normalize the resulting vector again to min=0,max=1. The result p belongs to a pair plane modulo 1 and ||p-t||_infty<=2eps: replacing changes each coordinate by <=eps, and the affine normalization changes each by <=eps (its largest change is at an endpoint, whose distance to 0 or 1 is <=eps). The spread is nonzero. Thus p is at least r/2 from every normalized root.

Write p, modulo its common bulk value, as s e_i+t' e_j. The spread condition gives max(|s|,|t'|)>=1/2. Let delta=||s|-|t'||. If delta<1/4, changing the first exceptional coordinate by at most delta to make |s|=|t'|, then normalizing as before, yields a normalized root within 2delta; both original magnitudes exceed 1/4 so the resulting pair is nonzero. If delta>=1/4 the same lower bound delta>=r/4 is immediate. Therefore delta>=r/4. The binary restriction with b=-6/5 implies

    F0(p)>=(|s|+|t'|)^2 delta^2 * (2/5)(s^2+t'^2)
          >= r^2/640.

Each first partial derivative of F0 on the cube is bounded by 6*16000. Hence |F0(t)-F0(p)|<=12*6*16000*eps<r^2/1280, and F0(t)>0. If instead K(t)>=eps^6, the term 10^173 K(t)>=10^5>16000>=|F0(t)|. This exhausts the normalized compact section and proves (4) PSD with exactly the specified pair roots. The rational constant checks are included in the verifier. The example is not SOS, by the cubic kernel argument (a cubic vanishing at all pair roots has zero atom values, so no sum of squares can give P(v_i)=1).

## 3. Explicit rank-16 PSD equality in span dimension twelve

For n tetrahedral blocks, let block i have three coordinates x_(i,1),x_(i,2),x_(i,3). Set a,b,c to their squares and

    r_i=(a+b+c)/3, h_i=abc, k_i=(a-b)^2+(a-c)^2+(b-c)^2.

Take the 4n projective atom lines given in each block by the four sign patterns (±1,±1,±1) with product +1, all other coordinates zero. Define the homogeneous sextic

    P=sum_i h_i - sum_(i!=j) r_i^2 r_j
        + sum_(i!=j) k_i r_j + 4 sum_(i<j<k) r_i r_j r_k.   (5)

Then P>=0 globally for every n>=1, P(v)=1 at each atom, and P(v±w)=0 for all distinct atoms. Atoms in a single block have pair roots with one or more zero coordinates, where h_i=0; at cross-block roots r_i=r_j=1, h_i=h_j=1, k_i=k_j=0, and the two negative terms cancel. No other terms survive. All atom values are 1 directly.

For positivity, first note h_i>=max(0,r_i^3-r_i k_i/3). Write a=r+u,b=r+v,c=r+w with u+v+w=0 and u,v,w>=-r. Then abc=r^3-(r/2)(u^2+v^2+w^2)+uvw. If uvw<0 there is one negative and two positive deviations; its absolute value is <=r*(sum of squares)/2 by 2vw<=v^2+w^2 after relabeling the negative one as u. Also k=3 sum of squares. This proves the bound. Let s_i=sum_(j!=i)r_j. For any k_i>=0 the lower bound gives

    h_i+k_i s_i >= min(r_i^3,3 r_i^2 s_i),                 (6)

by minimizing the piecewise-linear function max(0,r_i^3-r_i k_i/3)+s_i k_i over k_i>=0 (the breakpoint is k_i=3r_i^2; if r_i=0 then all entries vanish).

If no r_i>3s_i, (6) reduces P>=B(r)+e3(r), where

    B(r)=sum_i r_i^3-sum_(i!=j) r_i^2 r_j+3 e3(r).

This cubic is nonnegative for any number of nonnegative arguments. For three or fewer it is Schur's degree-three inequality (for three sorted x>=y>=z, use x(x-y)(x-z)+y(y-x)(y-z)+z(z-x)(z-y)=(x-y)[x(x-z)-y(y-z)]+z(x-z)(y-z)>=0). For four or more positive arguments, merge the smallest two x,y into x+y; with S the total sum, the change in B is xy(9(x+y)-5S)<=-xy*S/2 because x+y<=S/2. This follows by expanding p3,p2,e3 in B=2p3-S p2+3e3. Repeat until at most three positive arguments remain. Thus the original B>=0.

Otherwise there is exactly one dominant index i with r=r_i>3s_i=3s. For every other index r_j<=s<r/3 and s_j>=r, so its min in (6) is r_j^3. Discard these nonnegative cubes and the nonnegative triple term. The dominant contribution after subtracting its own negative term is 2r^2 s. The remaining negative terms sum at most (r+s)*sum_(j!=i)r_j^2<=(r+s)s^2. For s>0 this is at most (4/9)r^2 s<2r^2 s, and for s=0 both vanish. Hence P>=0 in all cases. This proof includes the one-block and vanishing-block boundary cases, without division by a possibly zero r_i.

Set n=4. The 16 projective atoms span dimension 12, and their 16 square tensors are independent: within a block the four evaluations of x_1^2,x_1x_2,x_1x_3,x_2x_3 form a 4-by-4 Hadamard matrix of rank four (on the four sign lines); different blocks are disjoint. Thus the fourth-moment symbol q=sum_(v) l_v^4 has middle-catalecticant rank exactly 16. The PSD binary factorization implies q(D)P(v)=24(16-4n)=0 at every atom. Both q and P are invariant under all coordinate sign flips (the four projective tetrahedral lines are permuted), so q(D)P is a diagonal quadratic. They are also invariant under coordinate permutations within each block, so that diagonal quadratic is a sum of scalar block norms squared. Its value at a block atom is three times the respective scalar; all values are zero, hence q(D)P is identically zero. The exact checker additionally verifies the annihilation by direct coefficient differentiation. This is a genuine PSD positive-value rank-sixteen equality counterexample at d=12, not an SOS example: the four nontrivial tetrahedral dependences and A59's global 16-atom cubic kernel argument preclude SOS.

The local single-circuit theorem also gives a d=15 example using the 16 regular-simplex nodes and averaging P over their permutation group, but (5) is a lower-dimensional explicit witness. These constructions place the minimum possible PSD positive-value rank-16 equality span in [7,12] (d<=6 excluded by A59), not the separate PD obstruction interval [6,8]. We do not assert this d=12 witness is optimal or a new unrestricted lower/upper bound. A useful further question is whether interacting, pairwise transverse circuit blocks can reduce the dimension, and whether the stationary cubic constraints rule out all remaining d=7 configurations.

## Verification

Run python3 sims/verify_circuit_sharpness64.py from the problem directory. Local exact standard-library run: unequal-weight cubic evaluation ranks 30,42,56 and incidence ranks 15,21,28 for m=6,7,8; exact six-circuit binary restrictions, first jets, root Hessians and all global scalar bounds; exact 328-monomial block polynomial, 16 positive atom values, all 240 pair-root evaluations, span rank 12, quadratic rank 16 and full polynomial q(D)P=0. The analytic proofs above establish global nonnegativity; the checks do not replace them. No end-to-end Lean claim.
