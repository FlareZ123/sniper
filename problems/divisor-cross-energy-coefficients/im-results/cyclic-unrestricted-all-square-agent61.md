# Sharp unrestricted all-square cap under cyclic symmetry, with global triple-root rigidity

## Statement

Let r>=1, let f(z)=sum_{0<=I_j<=2} c_I z^I have real coefficients, c_0=1, and let c=c_{(2,...,2)}. Suppose

    P(z)=f(z)+(prod_j z_j)^6 f(1/z)

has no zero in the open unit polydisc. If f is invariant under a cyclic permutation of all r coordinates, then

    c <= 3,

and equality holds if and only if

    f(z)=1+3(prod_j z_j)^2.

This is an unrestricted-support result (all intermediate exponent vectors are allowed) in the cyclically invariant class, and the proof does not require coefficient nonnegativity. The equality conclusion is actually stronger: for any real f of the stated degree bounds, if some unit-torus phase vector of product one gives the diagonal P(t zeta)=(1+t^(2r))^3, then the same identity for f follows, without any symmetry hypothesis.

Without cyclic symmetry, the sharp unrestricted upper bound 3 is not established by this argument. In particular we do not use or assume stability under averaging over coordinate permutations.

## 1. Degree-six complex slice cap

We need the following special case of the finite complex hull in [Agent 87's complex-prime-power hull](complex-prime-power-hull-agent87.md) (source blob 51ceac4cdda2e96a60d44f00e79bd4748c47f946). A self-contained proof follows.

Let Q be a degree-six conjugate-reciprocal polynomial with constant and leading coefficients one, central coefficient zero, and every root on the unit circle. Then

    Re [U^2]Q <= 3,

and equality implies Q=(1+U^2)^3.

Indeed the space of such conjugate-reciprocal coefficient arrays before the normalizations is real seven-dimensional. Under the invertible real-linear Cayley transformation

    H(X,Y)=(X-iY)^6 Q((X+iY)/(X-iY)),

the forms H are real and their projective roots are all real. The endpoint normalization is two real affine constraints, and the central zero one further real linear constraint. The feasible set is compact (parameterize by six unit roots), so is its convex hull. Every extreme point of this convex hull belongs to the feasible set: by a finite convex representation an extreme point cannot involve any distinct feasible point.

If an extreme form had k>=3 distinct projective roots, write H=FG, leaving one copy of each distinct linear factor in G. The space of real degree-k homogeneous forms R has dimension k+1>3, so there is nonzero R for which FR satisfies the three homogeneous constraints. For sufficiently small eps>0, G+eps R and G-eps R both have k distinct real projective roots: choose a projective chart avoiding the finitely many original roots, disjoint sign-change intervals, and perturb their endpoint values continuously. Consequently H would be the midpoint of two distinct feasible forms, contradiction.

Thus an extreme polynomial has at most two distinct unit roots and can be written (1+bU)^l(1+dU)^(6-l), |b|=|d|=1. The single-root case has nonzero central coefficient. Exchange b,d to consider l=3,4,5. For l=5 the central coefficient is 10b^2(b+d); for l=4 it is 4b(b^2+3bd+d^2); for l=3 it is (b+d)(b^2+8bd+d^2). The middle factors with 3 or 8 cannot vanish on unit ratios, since d/b+b/d lies in [-2,2]. Thus the roots are antipodal and multiplicities odd. The endpoint condition is b^6=-1. The second coefficient is 5b^2 for multiplicities 5+1 and -3b^2 for 3+3; b^2 is one of exp(i pi/3), -1, exp(-i pi/3). The largest real part is exactly 3, uniquely in the 3+3 case b^2=-1, giving (1+U^2)^3. Every maximum point of the compact convex hull belongs to its exposed maximum face, whose extreme points are extreme in the full hull. Since the maximizing extreme polynomial is unique, the face is that singleton. This proves the claimed bound and rigidity for Q.

## 2. Cyclic compression

Let omega=exp(2 pi i/r). Choose gamma with gamma^r=(-1)^(r-1), and zeta_j=gamma omega^j, 0<=j<r. Then prod zeta_j=1 and multiplication of all phases by omega is a cyclic permutation. By the assumed invariance, f(t zeta)=F(t^r), where F(U)=1+A U+c U^2. The reflected diagonal is

    P(t zeta)=Q(t^r),
    Q(U)=1+A U+c U^2+c U^4+conj(A) U^5+U^6.

Its roots are unit: the diagonal is zero-free for |t|<1, the map t->t^r is onto the disk, and Q is conjugate-reciprocal with nonzero constant and leading coefficients. The slice cap gives c<=3 and, at equality, Q=(1+U^2)^3. The displayed extremizer f is admissible since its reflection is (1+(prod z_j)^2)^3, whose zero set avoids the open polydisc.

We now show that equality of this compressed slice forces global equality.

## 3. A phase-locking lemma at the triple-root diagonal

This argument does not assume cyclic invariance. Suppose for any real f of the indicated degree bounds there is a vector zeta on the unit torus with prod zeta_j=1 and

    P(t zeta)=(1+t^(2r))^3.

In particular the full corner is 3. Fix an arbitrary real vector v with sum_j v_j=0, and let zeta_j(eps)=zeta_j exp(i eps v_j). For every real eps the diagonal P_eps(t)=P(t zeta(eps)) has constant and leading coefficients 1, degree 6r, and is conjugate-reciprocal; stability forces all its roots onto the circle. Its coefficients are real-analytic in eps. For real theta put

    H(theta,eps)=P_eps(exp(i theta))/(2 exp(3r i theta))
                =Re[exp(-3r i theta) f(exp(i theta) zeta(eps))].

At eps=0 this equals cos(3r theta)+3cos(r theta)=4cos^3(r theta). Its 2r distinct triple zeros modulo 2pi are theta_l=(pi/2+pi l)/r, l=0,...,2r-1. Let sigma_l=(-1)^l. The cubic coefficient of H(theta_l+s,0) at s=0 is a_l=-4r^3 sigma_l.

We claim H is constant in eps. Otherwise let k>=1 be the first order with a nonzero Taylor coefficient H_k(theta) in H=H_0+eps^k H_k+O(eps^(k+1)). This order exists because there are only finitely many Fourier coefficients, all analytic. The constant and full-corner terms do not vary (prod zeta(eps)=1). Thus H_k is a real trigonometric polynomial supported on frequencies plus/minus (3r-d) for 1<=d<=2r-1. Equivalently

    D_k(t)=2t^(3r)H_k(theta), t=exp(i theta),

is the coefficient of eps^k in P_eps, an ordinary polynomial with support in [1,2r-1] union [4r+1,6r-1].

For each triple zero theta_l, the three nearby roots of P_eps lie in a small complex neighborhood of exp(i theta_l). For small real eps they are unit roots, so in the local angle coordinate their displacements s_1,s_2,s_3 are real. Their elementary symmetric sums E_1,E_2,E_3 are analytic in eps and are O(eps^k): to see this without choosing analytic root branches, use contour integrals of powers of the analytic local logarithm against P'_eps/P_eps, where the contour encloses just the triple cluster. These power sums differ from their zero values by O(eps^k), and Newton identities give the claimed elementary sums. Factoring off the cluster in the angle variable gives a local analytic nonvanishing factor L(s,eps) with L(0,0)=a_l and

    H(theta_l+s,eps)=L(s,eps)(s^3-E_1 s^2+E_2 s-E_3).

For completeness this factorization can be obtained by the same contour construction of the monic cluster polynomial, dividing the remaining holomorphic function by it with removable root singularities (equivalently local Weierstrass preparation). The angle function is analytic as a complex function of s, since it is a finite trigonometric polynomial.

For real eps>0, sum s_j^2=E_1^2-2E_2=O(eps^k), so s_j=O(eps^(k/2)), E_3=O(eps^(3k/2))=o(eps^k), and E_2<=E_1^2/2=O(eps^(2k)). Comparing the value and the first angle derivative at s=0 now yields

    H_k(theta_l)=0,
    H_k'(theta_l)/a_l=lim_{eps->0+} E_2/eps^k <=0.

The sign is therefore sigma_l H_k'(theta_l)>=0 for every l.

The sum of these 2r signed derivatives is zero by Fourier orthogonality. Explicitly sigma_l=exp(i r theta_l)/i, and for each allowed frequency plus/minus (3r-d) the sum of exp(i (r +/- (3r-d)) theta_l) vanishes: the exponent is not divisible by 2r. Hence every signed derivative is zero. Consequently D_k has a double zero at each root of 1+t^(2r), so is divisible by (1+t^(2r))^2.

This is impossible for a nonzero polynomial with the displayed support. In fact write D_k=(1+2t^(2r)+t^(4r))J(t). The quotient has degree <=2r. For 1<=j<=2r-1 its coefficient [t^j]J must vanish because [t^(2r+j)]D_k=2[t^j]J=0. The constant and degree-6r coefficients of D_k force the remaining constant and degree-2r coefficients of J to be zero. Therefore D_k=0, contradiction.

We conclude that all phase directions v of sum zero preserve the full triple-root diagonal, first locally and then for all real eps by analyticity. For any total degree d strictly between 0 and 2r, the corresponding coefficient in f along these diagonals is

    sum_{|I|=d} c_I zeta^I exp(i eps v dot I)=0.

Choose v in the sum-zero hyperplane outside the finitely many hyperplanes v dot (I-J)=0 for different I,J of that total degree. Each excluded hyperplane is proper, since I-J is nonzero with sum zero. The exponentials have distinct frequencies, so differentiation at eps=0 gives an invertible Vandermonde system; all c_I zeta^I and thus c_I vanish. For r=1 there is only one possible intermediate index and the conclusion already follows from the original diagonal. This establishes the global rigidity lemma and the theorem.

## 4. Why the ordinary diagonal is not sufficient

The cyclic root-of-unity compression is essential to the proof of the bound. For example, a degree-twelve real univariate reciprocal stable polynomial with the relevant gap and nonnegative lower coefficients is

    R(t)=2 t^6 K((t+t^(-1))/2),
    K(x)=32(x+1)^4(x^2-(8/7)x+3/14)
        =T_6(x)+(40/7)T_5(x)+(88/7)T_4(x)+(88/7)T_3(x)+(33/7)T_2(x).

Here T_j are Chebyshev polynomials. All six roots of K are in [-1,1] (the two quadratic roots are (8 +/- sqrt(22))/14), so all roots of R are unit. The lower coefficients at degrees 0,1,2,3,4 are 1,40/7,88/7,88/7,33/7 and the degrees 5,6,7 vanish. Thus an ordinary diagonal with r=2 can have the correct reflection gap and a degree-four coefficient above 3. This is not a multivariate admissible witness, but shows why a proof using only the ordinary diagonal gap would fail.

## Status

Complete author-level proof of an exact unrestricted-support theorem under cyclic symmetry and a symmetry-free conditional equality lemma. Novelty and independent verification pending. The general nonsymmetric unrestricted full-corner maximum and the original MO518177-A priority HOLD are unchanged. No claim is made that a cyclic averaging operation preserves stability.
