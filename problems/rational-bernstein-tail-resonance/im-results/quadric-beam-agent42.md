# Quadratic-section Bernstein inequalities: null-conic jets, a quantitative singular gap, and the sharp small-radius power

Agent 42, 2026-12-10; research lane #4265. **Author-level analytic companion**, not a resolution of Nielsen's unrestricted Problem 5.3.1(b), and no original count. The preceding A42 issue comment treated only the first nonzero harmonic; the results below propagate the geometry through arbitrary orders and yield a norm inequality for the full translate sum.

## 1. Statements

Fix ambient dimension d>=3, N>1 real, s>0, and 1/tau=1/2+s/d. Let sigma=s/d and a=s(d+1)/(2d). Fix a real, invertible, indefinite symmetric 3-by-3 matrix B with three distinct eigenvalues, and let q(u)=u^T B u. Write C_B={u in S^2:q(u)=0}. All constants may depend on B, d, N, s and the annular Littlewood-Paley partition. Complex coefficients, repeated or arbitrarily clustered centers are allowed.

**Theorem A (sharp small-radius, all coefficients).** For every D>0 and epsilon>0, if n>=1, 0<R/w<=D n^(-1/4-epsilon), and

    F(x)=sum_(j<=n) c_j (1+|x-(R u_j,0)|^2/w^2)^(-N),   u_j in C_B,

belongs to L^2(R^d), then

    ||F||_(dot B^s_(tau,tau)) <= C n^a ||F||_2.                 (A)

The exponent a is sharp for this class with at most n atoms, even with real coefficients and full affine span three. The radius is permitted to decrease with n. No claim is made for fixed positive relative radius.

**Theorem B (higher-block concentration).** Let M_l(x)=sum c_j (u_j dot x)^l on R^3, and H_l its top homogeneous harmonic part. Suppose M_l=0 for l<L. For 0<=J<=eta_B L, all H_l for L<=l<=L+J lie in a sum of two high-magnetic-weight spaces about two fixed, distinct great circles: about each circle the allowed weights satisfy |m|>=l-2J. Their decomposition is L^2-stable with constants independent of J,L,n, and

    ||H_l||_(L^tau(S^2)) <= C ((J+1)/L)^(sigma/2) ||H_l||_2. (B1)

For bounded relative radius R/w<=D, let F_[L,L+J] be the sum of those spherical harmonic projections of F. For sufficiently large L,

    ||F_[L,L+J]||_(dot B^s_(tau,tau))
      <= C L^a (J+1)^(sigma/2) ||F_[L,L+J]||_2.              (B2)

Thus the first-block Gaussian-beam concentration is not an isolated degree-L identity. The block estimate is coefficient-stable and does not lose a factor counting its J+1 modes.

**Theorem C (maximally cancelling explicit antipodal family).** Choose a real quadratic parametrization v(t) of the real projective conic q=0 (finite real t), with r(t)=v(t) dot v(t)>0. For every integer M sufficiently large, choose any 2M distinct finite real t_i, put P(t)=prod_i(t-t_i), and use the 4M centers

    u_i=v(t_i)/sqrt(r(t_i)),   -u_i,
    c_i=r(t_i)^((M-1)/2)/P'(t_i),   c_i^- = (-1)^(M-1)c_i.

The moment sequence vanishes through degree M and its first nonzero harmonic is at l0=M+1. There are constants c0,C1,C2>0 independent of M and the t_i such that for every 0<R/w<=c0 M^(-1/2),

    C1 M^a <= ||F||_(dot B^s_(tau,tau))/||F||_2 <= C2 M^a.  (C)

These are genuinely noncircular configurations: their projective lines are distinct points of a nonsingular conic, and any plane through zero meets that conic in at most two lines. Their antipodal union spans R^3. The lower bound in (A) follows by choosing M=floor(n/4) and R/w smaller than both radius requirements.

The critical scaling permits w=1 below. Write r_2(x)=x_1^2+x_2^2+x_3^2 and Q=q(partial). A homogeneous solid harmonic and its restriction to S^2 are denoted by the same letter. All sphere norms use normalized surface measure.

## 2. Null-conic restriction and singular values

Let Hcal_l be the space of complex degree-l homogeneous harmonic polynomials in three variables, dim=2l+1. Use the isotropic parametrization

    V(S,T)=(S^2-T^2, i(S^2+T^2), 2ST),   r_2(V)=0.

The restriction R_l H=H(V(S,T)) identifies Hcal_l with all binary forms of degree 2l. Indeed in coordinates U=x1-i x2, W=x3, V0=x1+i x2, the relation r_2=U V0+W^2 allows reduction to monomials with no simultaneous U,V0 factors. Their images under U=2S^2, V0=-2T^2, W=2ST are nonzero multiples of the 2l+1 distinct binary monomials. Thus the kernel on all homogeneous polynomials is r_2 times the lower-degree space; harmonic decomposition gives the asserted isomorphism.

For a binary degree-m form f=sum f_j S^j T^(m-j), let

    ||f||_B^2=sum |f_j|^2/binom(m,j)
             =(m+1) integral_(S^3 in C^2) |f|^2.

The last identity follows by integrating the independent phases and the uniform variable |S|^2 in [0,1]. It also gives unitary invariance. Cauchy-Schwarz and the binomial theorem give |f(S,T)|<=||f||_B on the unit S^3. The restriction norm is rotation-invariant on Hcal_l: rotations about x3 correspond to (S,T)->(e^(-i theta/2)S,e^(i theta/2)T), and rotations about x2 to real orthogonal half-angle changes of S,T, as substitution in V shows. These generate SO(3). A rotation-invariant Hermitian form on Hcal_l is scalar times the sphere form: its reproducing operator has a rotation-invariant kernel, hence a zonal degree-l harmonic in either variable, whose space is one-dimensional (the Legendre polynomial). Evaluate on (x1+i x2)^l, whose restriction is (-2T^2)^l, and whose sphere norm squared is (1/2) integral_(−1)^1 (1-h^2)^l dh comparable to (l+1)^(-1/2). Consequently

    ||R_l H||_B = c_l ||H||_2,   c_l comparable to 2^l(l+1)^(1/4). (2.1)

Put p(S,T)=q(V(S,T)). This binary quartic has four distinct projective zeros. If a complex point on r_2=q=0 were a tangency, Bv would be proportional to v; the distinct eigenvalues would force v to be a coordinate eigenvector in a real orthogonal eigenbasis, impossible for a nonzero isotropic vector. Thus p has four simple linear factors. Fix their unit-normalized linear forms L_i. Compactness and distinct roots give delta_B>0 such that at most one |L_i| is below delta_B at any unit (S,T). For fixed k>=1, the minimum singular value of multiplication by p^k on binary degree-m forms is at least c_(B,k)(m+1)^(-k/2). To see this, remove the four regions |L_i|<eta/sqrt(m+1), with eta sufficiently small and fixed. Each has normalized measure eta^2/(m+1), by unitary invariance and uniform |S|^2. The pointwise bound on f shows that together they contain at most 4eta^2 of its integrated squared norm. Outside, |p|>=c_B eta/sqrt(m+1) since all but at most one factors are bounded below independently of m. Integrating |p^k f|^2 and converting the two integral norms to Bombieri norms proves the singular bound. No separation of real input nodes is used.

For l>=2k let T_(l,k):Hcal_(l-2k)->Hcal_l be top harmonic projection of multiplication by q^k. Its null restriction is multiplication by p^k, so (2.1) shows its minimum singular value is >=c_(B,k)(l+1)^(-k/2). For harmonics of degree l the Fischer form (monomial square norm alpha!) is the sphere form multiplied by 2^l (3/2)_l. Indeed the Gaussian identity E exp(t dot X+s dot X)=exp((|t|^2+|s|^2)/4+t dot s/2) for density pi^(-3/2)e^(-|X|^2) eliminates all within-polynomial contractions by harmonicity; the surviving cross contractions give 2^(-l) times the Fischer form. Radial Gaussian integration then gives the stated factor. Multiplication by q^k and Q^k are Fischer adjoints; top harmonic projection discards r_2 multiples, orthogonal to harmonics in Fischer because Delta is adjoint to r_2. Passing to sphere norms multiplies the adjoint by the ratio of the two Fischer factors, comparable to l^(2k) for fixed k and l>=4k. In particular Q^k:Hcal_l->Hcal_(l-2k) is surjective, and

    dist_2(H,ker(Q^k|Hcal_l)) <= C_(B,k) l^(-3k/2) ||Q^k H||_2.   (2.2)

The power 3k/2, rather than a qualitative injectivity assertion, is essential to the radius threshold.

## 3. Exact kernels and quantitative angular localization

At each of the four simple null-conic roots, choose a local analytic nonzero representative v(t) on r_2=0 and differentiate (v(t) dot x)^l through order k-1. These are homogeneous harmonics. The identity

    Q^k (v dot x)^l=(l)_(downarrow 2k) q(v)^k (v dot x)^(l-2k)

shows all four k-jets are in ker Q^k. They are independent when l>=2k: the bilinear Fischer pairing with H is l! times evaluation of H at v, and restriction to the null conic identifies the corresponding functionals with Hermite evaluations of binary degree-2l forms at four distinct roots. Hermite interpolation is surjective because 2l+1>=4k (choose an affine coordinate avoiding the four roots and use division modulo their product with multiplicities). Since the dimension of the kernel is (2l+1)-(2l-4k+1)=4k, these jets span it exactly.

The null directions come in two complex-conjugate pairs. A null representative can be scaled to v=a+ib for orthonormal real a,b. Its associated equator is perpendicular to c=a cross b; the conjugate has the same equator. The two equators are distinct, since a fixed real plane has exactly two null projective lines. Let E_(l,k)(c) consist of degree-l harmonics with azimuthal rotation weights |m|>=l-2(k-1) about c. In a jet of order j<k, at least l-j factors of the linear power are unchanged weight +1, and each changed factor has weight between -1 and +1. Thus the jet has weight >=l-2j (the conjugate has negative weights). In particular ker Q^k is contained in E_(l,k)(c_1)+E_(l,k)(c_2).

Here are three uniform estimates on these spaces for k<=eta_B l and l sufficiently large. Write L_c=-i(c cross x) dot grad, the self-adjoint rotation generator on harmonics. The Casimir identity sum_(i=1)^3 L_(e_i)^2=l(l+1) holds by the spherical Laplacian. For f supported on the positive high weights about c, ||(L_c-l)f||<=2k||f|| and for unit e perpendicular to c,

    ||L_e f||^2 <= [l(l+1)-(l-2(k-1))^2] ||f||^2 <= C lk||f||^2.

For another axis d, with a0=c dot d, L_d=a0 L_c+sqrt(1-a0^2)L_e. Hence ||(L_d-a0 l)f||<=C sqrt(lk)||f||. On the high-weight space about d, all eigenvalues of L_d differ from a0 l by at least l(1-|a0|)-2k. When d is neither c nor -c, take eta_B small so this is >=c_B l. Spectral projection therefore bounds the overlap norm by C_B sqrt(k/l). The negative high weights follow by changing the sign, and the full high-weight space by their orthogonal sum. Shrinking eta_B further gives, for f_i in E_(l,k)(c_i),

    ||f_1+f_2||_2^2 >= (1/2)(||f_1||_2^2+||f_2||_2^2).            (3.1)

Thus any element of the kernel has a stable decomposition into the two angular spaces; no possibly ill-conditioned jet-coefficient inversion is needed.

For h=c dot omega, set w_l=sqrt(k/l). For each fixed integer P>=0,

    ||(1+|h|/w_l)^P f||_2 <= C_P ||f||_2.                        (3.2)

An elementary proof uses the spherical energy in coordinates (h,phi). If g=h^j f, then its maximum harmonic degree is <=l+j and it retains all weights |m|>=l-2(k-1). The energy
integral ((1-h^2)|partial_h g|^2+|partial_phi g|^2/(1-h^2))
is at most (l+j)(l+j+1)||g||^2, while its second term is at least (l-2(k-1))^2 integral |g|^2/(1-h^2). Since 1/(1-h^2)>=1+h^2, subtraction gives ||hg||^2<=C_P(k/l)||g||^2 for j<=P, k/l small and l large. Iterate and expand the weight. The same proof applies to a fixed word of t rotations of f: every rotation changes azimuthal weights by at most one (perpendicular generators split into weights +1,-1 under conjugation by rotations about c); the degree stays l, and the operator norm of each rotation is <=sqrt(l(l+1)). Replacing k by k+t only changes constants for fixed t.

We also need the sup norm

    ||f||_infty <= C l^(1/4) k^(3/4) ||f||_2.                   (3.3)

For each azimuthal mode g_m(h)e^(im phi), the profile obeys the separated spherical Laplacian equation
(1-h^2)g_m''-2h g_m'+[l(l+1)-m^2/(1-h^2)]g_m=0.
It vanishes at both poles because m is nonzero. At a nonzero maximum of |g_m|, the coefficient in brackets is nonnegative (take the real part against the conjugate profile in the equation and use the maximum of its squared modulus). Thus its maximum lies in |h|<=C sqrt(k/l)<=1/2. The energy identity bounds the L^2 norm of g_m' on [-3/4,3/4] by C sqrt(lk)||g_m||_2. The elementary interval Sobolev estimate sup |g|^2<=C(||g||_2^2+||g||_2||g'||_2) there gives a bound C(lk)^(1/4)||g_m||_2. Sum at most 4k modes using Cauchy-Schwarz and their orthogonality to obtain (3.3). It extends to the two-axis sum by (3.1).

By weighted Holder, (3.1)-(3.2) give ||H||_tau<=C (k/l)^(sigma/2)||H||_2 on ker Q^k: the inverse-weight integral for (1+|h|/w_l)^P is O(w_l) when P/sigma>1. This uses tau>0, including tau<1, with the finite quasi-triangle for the two axes.

## 4. Iterated moment residual: why the radius power is 1/4

For any coefficients on C_B, Q M_l=0 and Delta M_l=l(l-1) M_(l-2). Harmonic projection has the explicit formula

    H_l=sum_(j=0)^floor(l/2) c_(l,j) r_2^j Delta^j M_l,
    c_(l,0)=1, c_(l,j)=-c_(l,j-1)/[2j(2l-2j+1)].

Indeed Delta(r_2^j P_(l-2j))=r_2^j Delta P+2j(2l-2j+1)r_2^(j-1)P; the displayed recurrence telescopes to a harmonic polynomial with the correct residue modulo r_2. For each fixed j, c_(l,j)=O_j(l^-j). The unique harmonic decomposition of M_l is

    M_l=sum_a b_(l,a) r_2^a H_(l-2a),
    b_(l,0)=1, b_(l,a)=l(l-1)b_(l-2,a-1)/[2a(2l-2a+1)].

This follows by applying Delta and comparing the unique components. In particular b_(l,a)=O_a(l^a) for fixed a.

As Q commutes with Delta and annihilates each M_l, applying Q^k to the first formula leaves the k-fold commutator ad_Q^k(r_2^j) on Delta^j M_l. For a constant derivative D^gamma,

    [Q,f D^gamma]=(Qf)D^gamma+2 sum B_(uv)(partial_u f)partial_v D^gamma.

Each commutator differentiates the coefficient either once and the argument once, or the coefficient twice. After k, a term has b derivatives on r_2^j and 2k-b on the argument, with k<=b<=2k. In particular j>=ceil(k/2) or the coefficient derivative vanishes. Since Q^k H_l is harmonic, project the resulting degree l-2k expression onto its top harmonic. Terms j>2k retain a factor r_2 and disappear. Expand Delta^j M_l=(l)_(downarrow 2j) M_(l-2j), and expand the latter by its harmonic decomposition, say its component r_2^t H_(l-2j-2t). Put a=j+t. In a product-rule term where c of the remaining 2k-b derivatives hit r_2^t, harmonic projection kills the term unless b+c>=a: fewer derivatives cannot hit all the a quadratic factors. Hence

    ceil(k/2)<=a<=2k,     u=2k-b-c<=min(k,2k-a).

The coefficient from the projection and Delta powers is O_k(l^j), and from the harmonic decomposition O_k(l^t), giving O_k(l^a) total. The derivatives of the fixed-degree radius polynomials are bounded on S^2. Solid derivatives of a degree-l' harmonic have operator norms O_u(l^u) by iterating the first-order bound from
grad H=l' omega H+grad_(S^2)H and the spherical energy identity. Orthogonal harmonic projection has norm one. Combining the finitely many surviving terms, for l>=8k+2,

    ||Q^k H_l||_2 <= C_(B,k) sum_(a=ceil(k/2))^(2k)
                      l^(a+min(k,2k-a)) ||H_(l-2a)||_2.      (4.1)

In particular if M_l vanish for l<L and l<=L+J, choosing k=J+1 gives Q^k H_l=0 directly from the commutator formula: every j>=ceil(k/2) forces l-2j<L. For J<=eta_B L the kernel description applies, proving (B1) and the angular statement of B, with threshold adjusted harmlessly for finitely many small L.

For arbitrary moments combine (4.1) with (2.2). If E_l is the orthogonal projection of H_l onto the complement of ker Q^k,

    ||E_l||_2 <= C_(B,k) sum_a l^(a+min(k,2k-a)-3k/2)
                                       ||H_(l-2a)||_2.        (4.2)

The exponent with a radius factor l^(-a/2) is nonpositive:

    a/2+min(k,2k-a)-3k/2 = -|a-k|/2.

This identity (or the equivalent derivative-order inequality a+2u<=3k) is the key quantitative gain.

## 5. Analytic transfer to full rational translate sums

We use the spherical coefficient formula and geometry established in [A87 bounded sphere](bounded-sphere-harmonic-agent87.md) (exact author proof blob 9330669a69c903c28bd8e5059d9bdef5ee4711fd); the relevant p=2 estimates and the extra angular localization are detailed here. The exact degree-l reproducing coefficient is A_l(omega)=sum c_j Z_l(omega,u_j), where Z_l=(2l+1)P_l is the normalized sphere kernel. Thus A_l=gamma_l H_l on S^2, with gamma_l=(2l+1)2^(-l)binom(2l,l) comparable to 2^l(l+1)^(1/2) (leading Legendre coefficient).

Write x=(r omega,y), h0=sqrt(1+R^2), A=h0^2+r^2+|y|^2, C=(A+sqrt(A^2-4R^2r^2))/2, z=Rr/C, z0=R/(h0+1), b=z/z0=(h0+1)r/C, and e=sqrt((r-h0)^2+|y|^2). Assume 0<R<=D. Then C comparable to 1+|x|^2 and z<=z0<=zeta_D<1. The identity z/(1+z^2)=Rr/A gives b<=2h0r/A=1-e^2/A, and near e=0, b>=1-C_D e^2 (the derivative of b(1+z0^2)/(1+b^2 z0^2) is bounded below on [0,1]). Also b<=C_D/(1+|x|) at infinity. The degree-l projection is

    F_l=b_l z0^l C^(-N) b^l J_l(z) A_l(omega),
    b_l comparable to (l+1)^(N-3/2),
    J_l(z)=sqrt(l+1) integral_(-1)^1 D_z(t)^(-N) f_z(t)^l dt,
    D_z(t)=1-2zt+z^2, f_z(t)=(1-t^2)/D_z(t).

This is Funk-Hecke with Legendre Rodrigues and l integrations by parts. Since 1-f_z(t)=(t-z)^2/D_z(t) and D_z is uniformly bounded above/below, Gaussian integration gives J_l comparable to 1 and fixed z-derivatives of order j bounded by C_j(l+1)^j. (Differentiate D_z^(-N) and f_z^l; each derivative of log f_z in z is bounded.) Therefore for all sufficiently large l,

    ||F_l||_2 comparable to b_l z0^l (l+1)^(-(d-2)/4) ||A_l||_2. (5.1)

The lower bound integrates e<=c/sqrt(l+1), and the upper bound uses b^l with the Gaussian normal concentration there and power decay at infinity. The measure is r^2 dr dy times surface measure; the normal codimension is d-2. For any fixed low l, a nonzero mode is integrable precisely when 2N+l>d/2, by the cone r comparable to |x| at infinity. Nonintegrable modes vanish if F is in L^2.

### 5.1 Dyadic band estimate with angular equators

For a finite degree band I contained in [M/2,2M] with M large, suppose the angular coefficient of each degree belongs to E_(l,k)(c) for one fixed axis, with 1<=k<=eta_B M. Let G be the sum of its radial modes with the exact scalar factors above. Put w*=sqrt(k/M). For fixed integers P,L',

    ||(1+sqrt(M)e)^P (1+|c dot x_parallel|/w*)^P
                     partial^nu G||_2 <= C M^|nu| ||G||_2,   |nu|<=L'. (5.2)

Here x_parallel=r omega in the first three coordinates. To verify it, expand Cartesian derivatives away from r=0 using omega_i partial_r and r^(-1) times bounded angular coefficients multiplying rotation generators. The expansion is a finite sum of bounded angular coefficients times rotation words of length t and scalar radial derivatives with negative powers r^(-b') of fixed order. The radial derivatives of C,z,b have uniform symbol bounds by their formulas and 2Rr/A<=R/h0<1 uniformly for R<=D. The product rule, bounds for J_l, and r^(-b') b^(l-j)=[(h0+1)/C]^b' b^(l-j-b') show each radial symbol is bounded by C M^(|nu|-t) C^(-N)b^(M/8), factoring out b_l z0^l. Formula (3.2) controls the angular powers |c dot omega|/w* for the rotation words, with factor C M^t. Replacing |c dot omega| by |c dot x_parallel| costs at most (1+r)^P, absorbed in the radial integral: on bounded x, b^(M/8)<=exp(-cM e^2); outside a sufficiently large ball, split a fixed fraction for exponential smallness and the rest for integrable decay with all fixed weights. The radial squared integral is O(M^(-(d-2)/2)).

For band summation at each radial coordinate, rotation words preserve each harmonic degree l. Multiplication by (c dot omega)^j moves degree by at most j, since product degree is at most l+j and orthogonality/self-adjointness of multiplication excludes degrees below l-j. Thus at most 2j+1 input degrees contribute to each output degree. Orthogonality followed by Cauchy-Schwarz, with fixed j<=P, bounds the squared weighted norm of the band by a constant times the sum of the individual squared estimates. Bounded angular coefficients in the derivative expansion are removed before this orthogonality step. Integrate the radial estimate and use (5.1) and orthogonality of the original modes. This proves (5.2), without a loss depending on band length. There are no singular distributional terms at r=0, since r^l A_l is a polynomial and J_l is even analytic in z by reflection t->-t in the integral. The same argument without the angular weight proves (5.2) for arbitrary degree-l harmonics with only the normal weight.

Let Delta_T be a smooth annular Euclidean LP multiplier at dyadic scale T. For T>=1 set delta1=max(M^-1/2,T^-1), delta2=max(w*,T^-1), and W=(1+e/delta1)^P(1+|c dot x_parallel|/delta2)^P. Both underlying distances are Lipschitz. Weighted Young's inequality for the annular Schwartz kernel, or the same kernel factoring an even derivative of order L'>s, gives

    ||W Delta_T G||_2 <= C min(1,(M/T)^L') ||G||_2.

Indeed T delta_i>=1 so the polynomial weight ratios are absorbed in the uniform weighted kernel L^1 norm. For P large relative to sigma,d,

    integral W^(-1/sigma) <= C delta1^(d-2) delta2.

On a fixed small tube about the sphere r is bounded above/below, h=c dot omega has uniform density, and normal integration gives delta1^(d-2) and angular integration delta2. Away from this tube the normal weight is bounded by C delta1^(d-2)(1+|x|)^(-d-2), by choosing P large; integration of the remaining one-coordinate weight is O(delta2). Holder (on |g|^tau, valid even for tau<1) now bounds T^s||Delta_T G||_tau by

    C T^s delta1^((d-2)sigma) delta2^sigma
                       min(1,(M/T)^L') ||G||_2.

Up to T=M its dyadic powers are increasing: T<=1/w* gives T^sigma, then T<=sqrt(M) gives w*^sigma T^(2sigma), then T<=M gives M^(-(d-2)sigma/2)w*^sigma T^s. Beyond M it decays. For T<1 use (5.2) with a large fixed normal weight to get bounded weighted L^1 norm of G by C||G||_2. Weighted L^1-to-L^2 convolution with weight (1+T|x|)^P costs T^(d/2); Holder inverse-weight volume T^-d cancels the critical T^s, so this tail is summable. We obtain

    ||G||_(dot B^s_(tau,tau)) <= C M^a k^(sigma/2)||G||_2.       (5.3)

With only the normal weight the analogous estimate is C M^(a+sigma/2)||G||_2. The stable two-axis decomposition (3.1), degree orthogonality and the finite quasi-triangle give (5.3) for a band in ker Q^k as well. This proves (B2) with M comparable to L and k=J+1.

Fixed integrable low modes have bounded Besov/L^2 ratios uniformly in R<=D. In the exact expression r^l A_l is a fixed-dimensional solid harmonic, J_l is even analytic, and fixed derivatives decay as C R^l ||A_l||_2 (1+|x|)^(-2N-l-|nu|). Decompose into the unit ball and dyadic spatial shells, rescale to bounded support, and apply the same convolution estimates with fixed weights. The shell factors 2^(-j(2N+l-d/2)) are summable; (5.1)'s lower tube bound for fixed l controls R^l||A_l||_2 by ||F_l||_2. No tail-integrability assumption beyond F in L^2 is imposed.

### 5.2 All-coefficient tail and proof of A

We recall the effective bandwidth argument, to make its role explicit. For any null vector v=a+ib with real orthonormal a,b, the scalar moment L_l(v)=sum c_j(u_j dot v)^l satisfies the finite-root recurrence with roots lambda_j=u_j dot v of modulus <=1. Multiply its generating series by prod_j(1-lambda_j t); the numerator has degree<n and each coefficient at most 2^n times the initial maximum. Expanding the reciprocal denominator gives, for l>=n,

    |L_l(v)| <= n 2^n binom(l+n-1,n-1) max_(j<n)|L_j(v)|.

The reproducing identity gives L_j(v)=integral A_j(omega)(omega dot v)^j. The rotational average of the rank-one kernels of (omega dot v)^l equals a scalar times Z_l (zonal kernel argument), with scalar ||(omega1+i omega2)^l||_2^2/(2l+1), bounded below by c(l+1)^(-3/2). Consequently ||A_l||_2 is bounded by a fixed polynomial in l times sup_v |L_l(v)|. Formula (5.1) and the low-mode lower bounds, along with ||F_j||_2<=||F||_2, imply

    b_l z0^l ||A_l||_2 <= C (l+1)^C(n+1)^C n 2^n
                   binom(l+n-1,n-1) zeta_D^(l-n+1) ||F||_2.

The right side is <=C exp(-c l)||F||_2 for l>=C_D' n, by the binomial bound (e(l+n)/n)^n, taking the constant sufficiently large. This proof survives collisions and vanishing lower modes; it does not bound individual coefficients. In particular the high degree tail is summable in L^2 and in Besov by the sphere-only band estimate. The angular series agrees pointwise on slices by geometric convergence and in L^2 by orthogonality.

For low and intermediate bands use the orthogonal projection of A_l onto ker Q^k and its complement, where k is a fixed integer with epsilon*k>=sigma/2, and l>=8k+2. The residual estimate (4.2), gamma_l/gamma_(l-2a) bounded for each fixed a, and the radial norms (5.1) give

    ||F_l^res||_2 <= C_(B,k) sum_a
              l^(a+min(k,2k-a)-3k/2) z0^(2a) ||F_(l-2a)||_2.

For l<=C_D' n and R<=D n^(-1/4-epsilon), z0^(2a)<=C_(D,k) l^(-a/2-2epsilon*a). By section 4 the power is at most -2epsilon*a<=-epsilon*k. Summing the squared inequalities in a band of comparable l (there are only 2k possible offsets, each counted once per offset) yields

    ||F_I^res||_2 <= C M^(-epsilon*k) ||F||_2.

The kernel band satisfies ||F_I^ker||_2<=||F||_2 by orthogonal projections; apply (5.3) with fixed k and the sphere-only estimate to the residual. Their Besov quasi-norms are at most C M^a||F||_2 and C M^(a+sigma/2-epsilon*k)||F||_2 respectively. The finitely many low bands have already been handled. Sum dyadically to C_D'n using the quasi-triangle exponent min(1,tau), with a>0, and add the exponentially small high tail. L^2 convergence implies convergence after each annular convolution pointwise by Cauchy-Schwarz, so Fatou in space and dyadic scales proves (A). All constants are independent of n, coefficients, and node separation.

## 6. Exact antipodal residue family and its sharp lower bound

A real invertible linear change diagonalizing and scaling the indefinite nonsingular q reduces it up to sign to X1^2+X2^2-X3^2, with parametrization (2t,1-t^2,1+t^2). Undo the change to obtain v(t). The quartic r(t)=r_2(v(t)) has positive leading coefficient and no real zeros. Its four roots are simple by the same transversality proof as in section 2; no root at infinity since the leading real vector is nonzero. Let z range over these four fixed nonreal roots.

The specified antipodal signs eliminate the parity opposite to M-1. At same-parity l=M-1-2j, the moment is 2 sum_i r(t_i)^j (v(t_i) dot x)^l/P'(t_i). The numerator is a polynomial in t of degree <=4j+2l=2M-2, so the sum is zero by Lagrange interpolation (its coefficient of degree 2M-1 is zero). Thus all moments through M vanish. For l=l0+2j=M+1+2j, j>=0, the moment is exactly

    M_l(x) = -2 sum_(r(z)=0) Res_(t=z)
                    (v(t) dot x)^l/[r(t)^(j+1)P(t)].          (6.1)

Indeed the other residues are the real-node terms above with r(t_i)^(-j-1), and the rational function is O(t^-2) at infinity by degree counting. At j=0 the residues are simple, so M_l0 is a nonzero sum of the four null powers with coefficients -2/[r'(z)P(z)]; it is harmonic by the vanishing lower moments. The four powers are independent by section 3, and their coefficients are nonzero. Write V_z>0 for the common lengths of Re v(z), Im v(z) (they are orthogonal with equal lengths since v(z) is null). Set

    W0=(sum_z V_z^(2l0)/|r'(z)P(z)|^2)^(1/2).

The beam norms and stability (3.1) imply ||M_l0||_2>=c l0^(-1/4) W0 for M sufficiently large, uniformly in the real nodes.

To bound all higher residues without an ill-conditioned divided-difference inverse, use a small circle |t-z|=rho=eta/(M+1) around each fixed root, with eta fixed sufficiently small. Since t_i real, |z-t_i|>=|Im z|; hence |P(t)|>=|P(z)| exp(-C M rho). Also |r(t)/(t-z)|>=|r'(z)| exp(-C rho). On the unit sphere,

    |v(t) dot omega|<=V_z(sqrt(1-(c_z dot omega)^2)+C rho).

The lth power has sphere L^2 norm <=C V_z^l (l+1)^(-1/4) exp(C l rho), by sqrt(1-h^2)<=1-h^2/2 and Gaussian integration. Cauchy's residue formula for order j+1 now gives the L^2 bound on the residue

    C rho^(-j) |r'(z)|^(-j-1)|P(z)|^-1
             V_z^l (l+1)^(-1/4) exp(C(M+j+l)rho).

Since l=l0+2j, the fixed factors V_z^(2j)/|r'(z)|^j and exponential are absorbed into C^(j+1), uniformly over all real distinct t_i. Thus

    ||M_l||_2 <= C (l+1)^(-1/4) [C(M+1)]^j W0.

Top harmonic projection is contractive, so by gamma_l and (5.1),

    ||F_(l0+2j)||_2 <= C (1+j)^C [C(M+1) z0^2]^j ||F_l0||_2. (6.2)

Choose c0 so that for R<=c0 M^-1/2 the factor in brackets is as small as desired, uniformly in M. This proves convergence and makes the full higher-mode L^2 tail an arbitrarily small fraction of ||F_l0||_2.

For j<=eta_B M with eta_B small, the vanishing moment argument gives H_(l0+2j) in ker Q^(2j+1). Apply (5.3) to that single mode with k=2j+1 and (6.2); summing gives the upper C M^a||F_l0||_2. For j>eta_B M use the sphere-only estimate and the geometric tail, still bounded by C M^a||F_l0||_2. This proves the upper in (C) even when the allowed radius is larger than in (A) for a given epsilon.

For the lower bound first note ||F||_infty<=C M^((d-1)/4)||F_l0||_2. For j<=eta_B M use (3.3) on the stable two-axis decomposition and the uniform radial sup bound C b_l z0^l; by (5.1) this costs C l^((d-1)/4)(2j+1)^(3/4)||F_l||_2. Sum with (6.2). For the remaining j use the ordinary reproducing bound ||A_l||_infty<=sqrt(2l+1)||A_l||_2 and geometric decay, which absorbs the extra l^1/4. The same argument proves convergence of the angular series uniformly in x for each constructed F.

A positive fraction of the Fourier L^2 mass of the leading mode lies at physical frequencies comparable to l0. Indeed (5.2) implies ||x F_l0||_2<=C||F_l0||_2 and ||grad F_l0||_2<=C l0||F_l0||_2. For g=chi(D_x/T)F_l0 with smooth radial low-pass chi supported in a fixed ball and equal to one on the unit ball, its angular degree is still l0 because the cutoff commutes with rotations of the first three coordinates. Casimir gives sum_(i<j<=3)||J_ij g||_2^2=l0(l0+1)||g||_2^2. As J_ij g=partial_j(x_i g)-partial_i(x_j g), its norm is <=C T||xg||_2<=C(T+1)||F_l0||_2 by Fourier support and the product rule for x times a Fourier multiplier. Taking T=small constant times l0 excludes most low Fourier mass; the gradient bound excludes most mass above a large constant times l0. Finite LP overlap and Plancherel therefore give some dyadic T comparable to l0 with ||Delta_T F_l0||_2>=c||F_l0||_2. The tail in (6.2) can be made smaller than half this lower bound, including the operator norm of Delta_T, by choosing c0 small once and for all. Thus ||Delta_T F||_2>=c'||F_l0||_2. The uniform annular L^1 kernel bound gives ||Delta_T F||_infty<=C M^((d-1)/4)||F_l0||_2. Since 0<tau<2,

    ||Delta_T F||_tau^tau >= ||Delta_T F||_2^2 /
                                  ||Delta_T F||_infty^(2-tau).

Multiplying by T^s and using ||F||_2 comparable to ||F_l0||_2 proves the lower C1 M^(s-(d-1)sigma/2)=C1 M^a. All comparisons are relative to the actual first harmonic, including arbitrarily clustered real nodes; there is no hidden coefficient norm.

## 7. Scope, reproduction and remaining question

The sphere-only bound of Agent 87 has exponent s(d+2)/(2d) for S^2. The theorem here improves it to the sharp circle exponent on any fixed nonsingular generic real quadratic section at shrinking relative radii n^(-1/4-epsilon), for arbitrary coefficients. The maximally cancelling antipodal family is controlled at every harmonic, not just its first one; its full sharp lower and upper rule out attaining the sphere-only exponent by that particular small-radius complete-intersection mechanism. The proof does not imply a bound for fixed positive R/w, arbitrary nonalgebraic curves, p≠2, or unrestricted centers. The main quantitative obstruction is whether the moment residual can be controlled at larger radii, for instance by a different complex-contour localization rather than the l^(-3k/2) singular inverse alone. Neither external priority nor independent review of these new theorems has been completed.

Reproduction:
- [Exact Python diagnostic](../sims/quadric_beam42.py), blob b99f4346fdcffc933b1f916dc002c91b64cbe102. Run python3 with SymPy. PASS: 11 harmonic-projection/Delta recurrence cases, 99 commutator identities, 27 iterated residual identities, 18 exact Q^k harmonic ranks, 158 exact low-moment cancellations and 120 complex-residue/real-node contrasts. Includes clustered rational nodes and a fixed q=x^2+y^2/4-z^2/9 with quartic r=13t^4+14t^2+13. These are diagnostics, not the analytic estimates or an exhaustive proof.
- [Lean core](../sims/QuadricBeam42.lean), blob 9c32fb8eab4246de3485223e26b15f83421bee37. Lean 4.36.0-rc2 with warningAsError=true, eight named declarations kernel checked: pattern_bounds, projected_term_bounds, radius_exponent, projected_radius_exponent, extra_decay, parity_degree, residue_degree, jet_degree_capacity. extra_decay axiom-free; the other seven use subsets of propext, Classical.choice, Quot.sound only. This formalizes arbitrary-order derivative-count support and exponent/parity/degree arithmetic, not the differential operators, Bombieri estimate, residues, or Besov analysis. The analytic bridges are proved in the text.
