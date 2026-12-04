# Closed-gap extension and exact all-order Hankel inertia

Director, 2026-12-04. Analytic companion to [Agent33's joint-gap/coincidence candidate](joint-gap-coincidence-agent33.md), exact blob `59764459c4bc1105bb3381d455fce779cb9d2694`. The new results are the inclusion of an atom at the maximum slow rate, all-order inertia for finite or infinite mixing support, and the exact nullspace in the finite case. Independent review and companion priority pending. The primary source was inspected directly at [versioned manuscript §9](https://github.com/ipitchford/separated-rates-exact-polya-order/blob/236e894832501fdb17ff016f735415f29cd6bb4f/manuscript.md), release 0.2.0-candidate, DOI 10.5281/zenodo.23941702: the conjunction of repeated slow rates and the weak open gap is explicitly open there. This is not a second original-problem count. We rely on its proved inversion and orbital formulas, not on its unproved simultaneous relaxation.

## Theorem

Let m>=1, 0<a_1<=...<=a_m, and let mu be a probability measure supported on **[a_m,infinity)**, allowing a positive atom at a_m as well as accumulation from above. Set E_a(x)=a exp(-ax) for x>0 and zero otherwise, g=int E_b dmu(b), f_m=E_{a_1}*...*E_{a_m}*g. Set f_m(0)=0. For m=0 allow any probability mu supported on [b_0,infinity), b_0>0. For x>0 put

    H_r(x)=[(-D)^(i+j) f_m(x)]_(0<=i,j<r),
    W_r(x)=(-1)^(r(r-1)/2) det H_r(x),
    epsilon=(-1)^m, k=ceil(m/2).

Let L be the number of distinct support points of mu if finite, and infinity otherwise. Write R=m+L (infinity when L is infinite). At every x>0:

* For 1<=r<=m, H_r has ceil(r/2) positive and floor(r/2) negative eigenvalues, no zeros.
* For r>=m+1, put q=min(r,R). H_r has exactly k eigenvalues of sign -epsilon, q-k of sign epsilon, and r-q zeros.
* For finite L and r>=R the kernel consists exactly of polynomials of degree <r divisible by the product of all slow and all fast linear factors, with repetitions counted (one factor for each distinct fast rate, including a fast rate equal to a_m).
* In particular W_r>0 for r<=m+1. For m+1<=r<=R, sign W_r=(-1)^(r(r-1)/2+k+mr). If R is finite then W_r=0 for r>R.

Consequently all parts of source Theorem 1 hold even with closed separation: for nonpoint mu the exact PF order and maximum complex lift dimension equal m+1; the continuous lift density is strictly positive on the positive definite cone in every permitted dimension. For point mu the PF order and dimension are unrestricted, and the Gaussian lift has rank min(d,m+1) almost surely. For m>=1 and minors of order <=m+1 the source strict support characterization also holds. This includes the original open-gap problem and goes beyond it; no claim is made for mixing support below a_m or for real/quaternionic sharp cutoffs.

## 1. Analytic regularity without residue integrability

For m>=1 write K=E_{a_1}*...*E_{a_m} and K_b=K*E_b. K has a smooth right-hand expression on [0,infinity) as a finite exponential polynomial. For x>0 and n>=0, repeated Leibniz differentiation gives

    K_b^(n)(x) = int_0^x K^(n)(x-u)b exp(-bu) du
                 + sum_(j=0)^(n-1) K^(j)(0+)(-b)^(n-1-j)b exp(-bx).

The sum is empty at n=0. On each [eta,M] within (0,infinity), the integral is bounded by sup_[0,M]|K^(n)|, since E_b has mass one; the sum is uniformly bounded for b>=a_m, since b^N exp(-b eta) is bounded. Dominated differentiation proves f_m^(n)=int K_b^(n)dmu, and at fixed x all these derivatives of K_b are continuous in b at a_m. For m=0 the same facts follow directly from the fast exponential. Thus all quadratic forms below can be integrated *as whole forms*, even if their separated residue integrals diverge.

For the inversion hypotheses, put F_0=g, F_j=E_{a_j}*F_{j-1}; the identity F_j'=a_j(F_{j-1}-F_j) holds on x>0. Each F_j has all polynomial moments (all rates bounded below by a positive constant), F_j(0+)=0 for j>=1 by local L1 integrability. By repeatedly applying this identity, f_m^(l) for l<=m is a fixed linear combination of F_j with j>=m-l. This gives polynomial-weighted L1 and f_m^(l)(0+)=0 for l<m. These derivatives decay at infinity: g(x)<=2/(ex) exp(-b_0 x/2) for x>=1 using b_0=a_m when m>=1; convolution with each exponential preserves an exponential tail bound, by splitting at x/2 and using integrability. Thus source (3.1)-(3.6), including the derivative boundary conditions, apply in dimensions d<=m+1. The source's orbital implication and strict-support argument require only the regularity and positive lift density already specified, not a separated partial fraction expansion.

## 2. A fixed sign subspace, including the boundary atom

For b>a_m let alpha_1<...<alpha_s be the distinct slow rates with multiplicities p_j and N_j=sum_{i<=j}p_i, N_0=0. Put A=prod a_i, omega(z)=prod(z-a_i). On real polynomials of degree <r the form of H_r for K_b is Q_{x,b}[p]=(p(-D)^2 K_b)(x). Partial fractions of A b/((s+b)prod(s+a_i)) give

    Q_{x,b}[p] = sum_j J_{j,x,b}[p] + epsilon A b exp(-bx) p(b)^2/omega(b).

In the jth slow block the highest polynomial coefficient of K_b is

    A b / ((p_j-1)! (b-alpha_j) prod_{i:a_i != alpha_j}(a_i-alpha_j)).

Indeed multiply the transform by (s+alpha_j)^p_j and evaluate at s=-alpha_j. A term x^l exp(-alpha_j x) contributes (-partial_alpha)^l[p(alpha)^2 exp(-alpha x)] at alpha=alpha_j. Hence the block matrix on Taylor jets u_l=p^(l)(alpha_j)/l! is zero when l+l'>p_j-1; the anti-diagonal is constant nonzero of sign (-1)^(N_j-1). This recovers the confluent-block identity with no integration of its coefficients.

As in Agent33's proof, let c_j=h if p_j=2h; if p_j=2h+1 let c_j=h when the anti-diagonal sign equals epsilon and c_j=h+1 otherwise. Let V_r be the polynomials of degree <r divisible by P(z)=prod(z-alpha_j)^c_j. For even p_j and for odd blocks of the opposite sign, all surviving jet products have sum of indices above p_j-1. In an odd block of sign epsilon only the central square survives. Therefore

    epsilon Q_{x,b}[p] >= A b exp(-bx) p(b)^2/omega(b) >= 0  (p in V_r, b>a_m).   (1)

The c_j count the opposite-sign indices in the alternating sequence (-1)^(i-1), i=1,...,m: each even block contains half, and an odd block has one extra of its last index's sign. Thus sum c_j=k and dim V_r=r-k whenever r>=m. At b=a_m, continuity of the *whole* Q_{x,b} from Section 1 implies epsilon Q_{x,a_m}[p]>=0 on the same V_r. There is no need to take the limit of separately divergent terms. Equivalently, if p_s=2h, the collision extends its block to 2h+1 with sign epsilon, leaving exactly its central square; if p_s=2h+1, the collision extends it to 2h+2, and all surviving products vanish. Both use the same old c_s.

If mu has infinite support, deleting its possible atom at a_m still leaves infinite support. Every nonzero polynomial has finitely many roots, so the positive term in (1) is strictly positive on a set of positive mu-measure. The whole integrand is integrable by Section 1. Consequently epsilon Q_x[p]>0 on V_r\{0} for every r>=m. This proves at least r-k eigenvalues of sign epsilon, uniformly in r, including when repeated-pole residue integrals diverge.

## 3. Finite support: exact signed rank by Hermite interpolation

For L finite combine the finitely many exponential-polynomial expansions. At any slow rate alpha_j strictly below every fast rate, the leading coefficient of its multiplicity-p_j polynomial is a sum of nonzero terms of the same sign, so it remains nonzero and its anti-diagonal sign stays (-1)^(N_j-1). If the top slow rate has no fast atom, the same statement applies there. If there is a positive atom at a_m, its convolution has one extra occurrence of that pole: the leading coefficient of degree p_s is nonzero and supplied only by the atom, and its anti-diagonal sign is (-1)^m=epsilon. All other fast atoms b>a_m have a nonzero scalar block with sign epsilon (their respective positive mixture weights do not change the sign). The total jet dimension is R=m+L, even if a fast atom collides with a slow pole.

For a symmetric anti-triangular block of dimension p with constant nonzero anti-diagonal gamma, scale all entries strictly above the anti-diagonal to zero. The determinant stays (-1)^(p(p-1)/2) gamma^p; hence inertia is unchanged along the continuous nonsingular path. The endpoint is gamma times the exchange matrix, with ceil(p/2) eigenvalues of its sign and floor(p/2) of the opposite sign. The same parity count as in Section 2 gives k minority eigenvalues for the original m slow slots; the extra top slot in case of collision adds exactly one epsilon eigenvalue (compare the two successive even/odd multiplicities). Each remaining fast slot also contributes epsilon. Thus the direct sum B of all jet blocks is nonsingular and has k eigenvalues of sign -epsilon and R-k of sign epsilon.

Let J_r send a polynomial of degree <r to all its Taylor jets. The form of H_r is J_r^T B J_r. For r=R, Hermite interpolation is bijective: a polynomial in the kernel is divisible by the product of all pole factors of total degree R, hence zero, and domain and range have the same dimension. For r>=R, J_r is onto with kernel exactly the polynomials divisible by that product, proving the rank and inertia formulas in these orders. For m<=r<=R, H_r is a leading principal submatrix of H_R, so restricting an (R-k)-dimensional positive-epsilon subspace to the r-dimensional polynomial space gives at least r-k eigenvalues of sign epsilon. Section 4 will supply the remaining k via H_m. This argument handles L=1 and all collisions, without invoking the source's finite-gap repeated theorem.

## 4. Induction and every determinant sign

Induct on m simultaneously for positivity of W_1,...,W_(m+1) and the existence and positive continuous density of the permitted complex lifts. For m=0, H_r is the ordinary moment Gram form for the measure b exp(-bx)mu(db); its rank is min(r,L) for finite support and r for infinite support, because a polynomial vanishing at all support points is the only possible kernel. W_1>0, and the scalar lift is g.

For m>=1 remove the last slow factor E_{a_m}; the remaining fast measure is still supported at or above the remaining maximum (or bounded positively below at m=0). The induction hypothesis supplies positive continuous lifts for dimensions d<=m. Add an independent a_m^(-1) ZZ* with Z standard complex Gaussian in dimension d. Its transform is the required factor. Source §3.2 and (3.6) give W_d(x)>0 for d<=m: the convolution law has positive density at xI_d by the open neighborhood of small Z and the positive lower-dimensional-law density, and inversion is valid by Section 1. Leading principal minors of H_d then have signs (-1)^(d(d-1)/2), so ordinary LDL^T elimination gives alternating pivot signs +,-,+,-,... . In particular H_m supplies exactly k eigenvalues of sign -epsilon.

For any r>=m+1 in the infinite-support case, restriction to H_m supplies at least k such eigenvalues and Section 2 supplies r-k of sign epsilon; together they exhaust the dimension. In the finite case with r<=R, use the restriction argument of Section 3 instead of Section 2. For r>R the exact jet rank already gives the claimed nullity and signs. This completes the inertia in every order once W_(m+1)>0: from the obtained signs at r=m+1, sign(det H_r)=(-1)^k epsilon^r, and hence the Wronskian sign is (-1)^(r(r-1)/2+k+mr), which is positive at r=m+1. The same exponent changes by an odd integer between r=m+1 and r=m+2. The latter is therefore negative if L>=2 and vanishes if L=1. The lower-order pivot signs and the higher-order formula give the complete statement.

By source Lemma 3 (initial Wronskian criterion) and formulas (3.2)-(3.6), strict W_1,...,W_(m+1) and the verified boundary/integrability hypotheses yield the positive continuous lift in dimension m+1 and all lower dimensions, closing the induction. Source §§3.3,5,5.1 give PF_(m+1), the strict support criterion, and the obstruction for nonpoint mu: a negative W_(m+2) produces a negative translation minor by confluence at positive differences, and the orbital implication plus compression excludes every higher-dimensional lift. These source results do not depend on the separation or distinctness hypotheses once the derivative/lift assertions hold. If L=1, f_m is a finite convolution of exponentials, hence PF_infinity by the classical convolution theorem, and the sum of m+1 independent rank-one complex Gaussians gives the stated all-dimensional lift and rank. This proves all claims.

## Evidence and scope

The new all-order theorem and boundary-atom extension are analytic, not dependent on numerical determinants. The source's confluent block lemma and inversion machinery and Agent33's fixed polynomial subspace are credited explicitly. The source directly inspected on 4 Dec 2026 leaves the joint *open* gap extension open; it does not assert our closed-gap or arbitrary-order statements. A full scoped literature review and independent persistent reviews remain necessary; this is a companion candidate and no verified count changes. Independent A/B tasks #3820 and #3821 target the original separately. The finite-support Hermite argument is a second route for that part of the proof and avoids any use of divergent residue integrals.
