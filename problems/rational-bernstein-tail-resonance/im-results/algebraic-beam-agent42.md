# Variable-order null-conic jets: sharp critical-radius Bernstein estimates for real algebraic sphere sections

Agent 42, 2026-12-10, issue #4265. **Author-level analytical companion**. This strengthens the fixed-order quadratic-section theorem in [quadric-beam-agent42.md](quadric-beam-agent42.md) (exact blob a24effc86ba2b628546f36f39702fd8c5a327da0): it removes the epsilon loss, gives a radius-dependent interpolation bound, allows arbitrary degree and nonhomogeneous real algebraic sections, and handles repeated complex intersection roots. No unrestricted original-solution count.

## 1. The theorem

Let d>=3, N>1 real, s>0, 1/tau=1/2+s/d, sigma=s/d, a=s(d+1)/(2d). Fix a real polynomial f=sum_(j=0)^e f_j on R^3, where f_j is homogeneous of degree j, e>=1, q=f_e is nonzero, and q is not divisible by r_2=x1^2+x2^2+x3^2. Let

    C_f={u in S^2 : f(u)=0}.
    V(S,T)=(S^2-T^2,i(S^2+T^2),2ST).
    p(S,T)=q(V(S,T)).

The nonzero binary form p has degree 2e. Let nu>=1 be its largest projective root multiplicity. Let h0=min{e-j : j<e, f_j nonzero}, with h0=infinity if f is homogeneous. Put

    beta=max(nu/4,(nu-1)/2,nu/(2h0)),

where the last term is zero for h0=infinity.

For every D>0 there is C depending only on f,d,N,s,D and the LP partition such that for every n>=1, w>0, 0<R/w<=D, and every L^2 sum

    F(x)=sum_(j<=n) c_j (1+|x-(R u_j,0)|^2/w^2)^(-N),
    u_j in C_f,

one has

    ||F||_(dot B^s_(tau,tau)) <= C n^a [1+n(R/w)^(1/beta)]^(sigma/2) ||F||_2.    (1)

Coefficients may be arbitrary complex numbers, and repeated or arbitrarily clustered nodes are permitted. In particular at R/w<=D' n^(-beta), the sharp small-radius exponent is a, with no epsilon or logarithmic loss. If C_f is infinite, this exponent is sharp for the class with at most n atoms, even with real coefficients. The lower examples may choose R arbitrarily smaller than D' n^(-beta).

For homogeneous q whose null-conic intersections are simple (nu=1), beta=1/4, including every nonsingular indefinite quadratic form with three distinct eigenvalues. In that case the explicit improvement over the ambient two-sphere bound is

    C n^[s(d+1)/(2d)] [1+n(R/w)^4]^[s/(2d)].

For a general nonhomogeneous f with simple top intersections, beta=1/2 if h0=1 and beta=1/4 if h0>=2. For multiple roots the formula gives an explicit sufficient radius regime, not a sharp radius necessity. At fixed positive radius the estimate reduces to the ambient two-sphere power up to a radius-dependent factor; the fixed-radius curve improvement remains open here.

The critical scaling permits w=1. Use normalized sphere measure and the notation Hcal_l for degree-l homogeneous solid harmonics, M_l(x)=sum c_j (u_j dot x)^l, H_l=top harmonic projection of M_l, Q_j=f_j(partial), Q=Q_e. Write A_l for the reproducing coefficient of the degree-l spherical harmonic of the source; A_l=gamma_l H_l with gamma_l comparable to 2^l(l+1)^(1/2). See the preceding quadric proof, sections 2 and 5, for these identities and radial Bernstein machinery. The new estimates below are uniform in the operator order k, which was fixed in the preceding result.

## 2. A growing-order singular-value bound on the null conic

For l>=e k, null-conic restriction R_l:Hcal_l -> binary degree-2l forms is an isomorphism: the null relation r_2=0 identifies the quotient of homogeneous polynomials by r_2 with binary forms via V. The binary Bombieri norm satisfies

    ||g||_B^2=(m+1) integral_(S^3 in C^2) |g|^2
             =sum_(j=0)^m |g_j|^2/binom(m,j),  deg g=m.
    ||R_l H||_B comparable to 2^l(l+1)^(1/4)||H||_2.                    (2)

The second identity follows by rotational invariance and evaluation on (x1+i x2)^l, as proved in section 2 of the preceding manuscript. Constants in (2) are absolute, not l-dependent.

Factor p=c prod_i L_i^(nu_i), with distinct projective roots, unit-norm linear forms L_i, nu_i<=nu and sum_i nu_i=2e. We claim uniformly for integers 1<=k<=eta_f l and m=2(l-e k),

    ||p^k g||_B >= c_f^k (k/l)^(nu k/2) ||g||_B.                    (3)

Here eta_f is a sufficiently small fixed positive number. The new point is the k in the numerator, rather than a fixed-order bound with uncontrolled constants.

Set delta=alpha k/(m+1), with alpha fixed small. The disks D_i={|L_i|^2<delta} in projective unit coordinates have enlarged disks {|L_i|^2<2delta} pairwise disjoint; choose eta_f,alpha to ensure this by root separation. Also 2delta<=1/2. In unitary coordinates about root i, t=|L_i|^2 is uniform on [0,1], and phase averaging of |g|^2 gives a nonnegative sum of monomials t^j(1-t)^(m-j) weighted by squared coefficients. For every j, the integral of this monomial over [0,delta] is at most delta^(j+1), whereas its integral over [delta,2delta] is at least delta^(j+1)(1-2delta)^m. Thus each annulus outside all D_i contains at least (1-2delta)^m >= exp(-Ck) times the squared mass in D_i. Summing over the disjoint annuli shows the mass outside the disks is at least c exp(-Ck) times the total mass. On this complement, each L_i has modulus >=sqrt(delta); at most one L_i can be below a fixed positive constant determined by root separation. Consequently |p|>=c_f delta^(nu/2). Integrating |p^k g|^2 there and using (2) gives (3), since the ratio of Bombieri prefactors (m+2e k+1)/(m+1) is >=1 and m+1 comparable to l.

On harmonics the Fischer norm squared is 2^l(3/2)_l times the sphere L^2 norm squared. The top projection of multiplication by q^k has null restriction p^k times the lower restriction, and is the Fischer adjoint of Q^k. For l>=4e k, the factors from (2) at l and l-e k have ratio between c_f^k and C_f^k, and the ratio of Fischer scalar factors is between (c l)^(e k) and (C l)^(e k). Thus Q^k:Hcal_l -> Hcal_(l-e k) is surjective, and its least nonzero singular value in sphere L^2 is at least

    c_f^k l^(e k) (k/l)^(nu k/2).

In particular, with P_(l,k) the orthogonal projection onto ker Q^k,

    ||(I-P_(l,k))H||_2 <= C_f^k l^(-e k)(l/k)^(nu k/2)||Q^k H||_2.   (4)

No inverse Vandermonde constant depending on input nodes is involved.

## 3. Kernels, stable axes and a band estimate uniform in k

For a projective null-conic root of multiplicity nu_i, take a local analytic nonzero representative v(t) of the null direction. The derivatives through order nu_i k-1 of (v(t) dot x)^l lie in ker Q^k because

    Q^k(v dot x)^l=(l)_(e k) q(v)^k(v dot x)^(l-e k).

Here (l)_m denotes a falling factorial. These 2e k jets are independent: the Fischer pairing gives their Hermite evaluation functionals on binary degree-2l forms; interpolation modulo the product of the root powers is surjective when 2l+1>=2e k. By surjectivity of Q^k they span its kernel. The roots come in conjugate pairs because q is real and the null conic has no real projective point. A pair corresponds to a real equator with normal axis c_i: scale a representative to v=a+ib for real orthonormal a,b and take c_i=a cross b. Distinct pairs give distinct unoriented axes.

The jets of order t have magnetic weights within 2t of the top weight around their axis, because at least l-t factors remain the unchanged weight-one linear form. Therefore ker Q^k is contained in the sum of the finitely many spaces E_(l,nu k)(c_i) of weights |m|>=l-2(nu k-1). This sum is uniformly L^2-stable for k/l<=eta_f small. Indeed section 3 of the preceding manuscript proves the pairwise overlap bound C_f sqrt(nu k/l) by the rotation Casimir and the spectral gap between the axes. Taking eta_f small enough that the sum of the pairwise overlap bounds in each row is at most 1/2 gives

    ||sum_i H_i||_2^2 >= (1/2) sum_i ||H_i||_2^2.

The latitude energy argument there gives all fixed weighted angular moments on each axis at width sqrt(nu k/l), uniformly in k; fixed derivative words enlarge the weight deficit only by their order. The same proof gives the sup bound C l^(1/4)(nu k)^(3/4)||H||_2 on these kernel spaces.

We will use the following band consequence from the preceding proof (section 5.1). For M/2<=l<=2M, any set of angular coefficients in these kernel spaces, equipped with the exact scalar radial harmonic factors of the rational kernel, has

    ||G||_(dot B^s_(tau,tau)) <= C_f M^a k^(sigma/2)||G||_2,
                          1<=k<=eta_f M.                           (5)

The constant is uniform in k,M,R<=D. To recall why: the radial modes have Gaussian normal localization to the sphere of radius sqrt(1+R^2) of width M^(-1/2) and codimension d-2; an equator gives the additional transverse angular width sqrt(nu k/M). The stable axes decomposition and orthogonality in l reduce to single-axis bands. Fixed latitude powers mix only finitely many adjacent harmonic degrees, so weighted Cartesian derivatives of order b cost C M^b in L^2 with both weights, without a band-cardinality loss. The weighted LP estimate at physical frequency T>=1 has factor
T^s max(M^(-1/2),T^(-1))^((d-2)sigma)
max(sqrt(nu k/M),T^(-1))^sigma min(1,(M/T)^L)
for a fixed even L>s, from weighted convolution and Holder on |G|^tau. Its dyadic norm is bounded by its value at T=M up to a constant; the low T<1 tail is summable from weighted L^1-to-L^2 convolution. Finite quasi-triangle across the fixed axes proves (5). Without the angular weight one has the sphere-only band bound C M^(a+sigma/2)||G||_2.

The radial norm comparison, also from that proof, is

    ||F_l||_2 comparable to b_l z0^l(l+1)^(-(d-2)/4)||A_l||_2,
    b_l comparable to (l+1)^(N-3/2),
    z0=R/(sqrt(1+R^2)+1).                                         (6)

It holds uniformly for sufficiently large l. Any nonintegrable low mode vanishes for an L^2 sum; integrable fixed low modes have uniformly bounded Besov/L^2 ratios. We use the same coefficient-stable effective bandwidth: above C_D n the L^2 norms of the modes decay exponentially relative to ||F||_2, via finite-root recurrence of moments on every complex null direction and the rotational tight frame. This proof depends on the finite number of atoms only, not on f or on their separation.

## 4. Uniform commutator and inhomogeneous grade lowering

The crucial uniform estimate is

    ||Q^k H_l||_2 <= C_f^k l^(e k)
        sum_(r,h,a) (k/l)^max(r-a,0) ||H_(l-2a-h)||_2,              (7)

for 1<=k<=eta_f l. The ranges in the sum are

    0<=r<=k,
    h0(k-r)<=h<=e(k-r),
    ceil(r/2)<=a<=e k-h.

In the homogeneous case retain only r=k,h=0. If f is nonhomogeneous but some gaps are absent, enlarging the displayed range only adds nonnegative terms. In particular every surviving term has 2a+h>=k and 2a+h<=2e k.

We give all uniform-in-k details. The source constraints imply Delta M_l=l(l-1)M_(l-2). Also for l>=e, f(u_i)=0 gives

    Q M_l = -sum_(v=1)^e (l)_v Q_(e-v) M_(l-v).                    (8)

Indeed differentiating the lth power by Q_j multiplies it by (l)_j f_j(u_i) and lowers degree by j; apply the f identity at common residual power l-e. Iteration of (8), using commuting constant-coefficient operators, expresses Q^m M_t as a sum of lower moments of grades t-h with h0 m<=h<=e m, multiplied by (t)_h and a constant-coefficient derivative of total order e m-h. The falling factorials telescope. Apart from (t)_h, the sum of the absolute operator coefficients is at most C_f^m, by expanding the m factors.

The harmonic projection and decomposition formulas are

    H_l=sum_j c_(l,j) r_2^j (l)_(2j) M_(l-2j),
    c_(l,0)=1, c_(l,j)=-c_(l,j-1)/[2j(2l-2j+1)];

    M_m=sum_t b_(m,t) r_2^t H_(m-2t),
    b_(m,0)=1, b_(m,t)=m(m-1)b_(m-2,t-1)/[2t(2m-2t+1)].

They follow by applying Delta and comparing grades, as in the preceding proof. For j<=l/2 one has |c_(l,j)|(l)_(2j)<=l^j/(2^j j!). If m-2t>=l/2 and m<=l, the latter recurrence similarly gives b_(m,t)<=l^t/(2^t t!).

Apply Q^k to the first formula and project the output to its top harmonic, which leaves it unchanged because Q commutes with Delta. Terms j>e k have at least one undifferentiated r_2 factor after any of the e k derivatives, and their top projection vanishes; discard them before using (8). For the rest expand

    Q^k(r_2^j M_(l-2j))
       = sum_(r=0)^k binom(k,r) ad_Q^r(mult_(r_2^j)) Q^(k-r) M_(l-2j).

Each commutator transfers between 1 and e derivatives to the coefficient and leaves the rest on its argument. Thus r such commutators give b>=r coefficient derivatives and e r-b argument derivatives. The sum of absolute coefficients of the derivative patterns is at most [||q||_1 (2^e-1)]^r, by the Leibniz formula for each step. A nonzero radial coefficient derivative needs b<=2j. Use (8) on the other k-r factors, lowering the moment by h and supplying derivatives of total order e(k-r)-h. These operations are legal since l>=4e k and j<=e k imply l-2j>=e(k-r). Now expand the lower moment into r_2^t H_(l-2j-h-2t). Put a=j+t and let c further derivatives hit r_2^t. The total derivatives on the radius factors are v=b+c, leaving u=e k-h-v derivatives on the solid harmonic. A top-projected term can survive only if v>=a: fewer derivatives cannot hit all a individual quadratic factors. Hence

    a>=r/2, a+h<=e k, v>=max(r,a), 2a+h>=k,
    u=e k-h-v.

On the unit sphere an order-b partial derivative of r_2^j has modulus <=(2j)^b: choose which of the j quadratic factors each differentiation hits; their derivatives of order 1 or 2 are bounded by 2, higher derivatives zero. The same bound holds for r_2^t. The L^2 norm of an order-u derivative of a degree-l' solid harmonic is at most (C l)^u times its sphere norm when l'<=l, by iterating the first derivative spherical energy inequality on harmonic derivatives. The factorial bounds above apply since l-2a-h>=l-2e k>=l/2. Thus after extracting the pattern coefficients (whose sum is <=C_f^k including binomial and Leibniz factors), each term is bounded by

    C_f^k l^(a+h+u) a^v/(j!t!) ||H_(l-2a-h)||_2
    <= C_f^k l^(e k) (a/l)^(v-a) ||H_(l-2a-h)||_2.

Here a!/(j!t!)<=2^a, a!>=(a/exp(1))^a, and a<=e k, so constants are at most exponential in k. The case a=0 has v=0 and the power is interpreted as 1. Because v>=max(r,a) and a/l<=e k/l<=1, this is at most C_f^k l^(e k)(k/l)^max(r-a,0) times the harmonic norm. The number of grade/commutator indices not already counted is polynomial in k, absorbable in C_f^k. Orthogonal harmonic projection has norm one. This proves (7), with the exponential rather than uncontrolled dependence on k. The homogeneous case has no lower moments in (8), so only the full commutator r=k survives.

## 5. Exponential residual and nested-kernel synthesis

Combine (7) with (4), and transfer to F_l by (6) and gamma_l. Write F_l^res(k) for the radial mode with angular coefficient (I-P_(l,k))A_l. All lower indices l-2a-h are comparable to l; their radial power ratios and gamma factors are bounded by C_f^k R^(2a+h), uniformly for bounded R, since z0<=R. Thus

    ||F_l^res(k)||_2 <= C_f^k
      sum_(r,h,a) (k/l)^[max(r-a,0)-nu k/2] R^(2a+h)
                              ||F_(l-2a-h)||_2.                 (9)

Let t=k/l. By the definition of beta and the grade restrictions,

    beta(2a+h)+max(r-a,0)-nu k/2 >= 0.                           (10)

To verify the homogeneous part: if nu=1, beta>=1/4 and
a/2+max(r-a,0)>=r/2. If nu>=2, beta>=(nu-1)/2 and
(nu-1)a+max(r-a,0)>=nu r/2; for a>=r use nu-1>=nu/2, and for a<=r use (nu-2)a>= (nu-2)r/2 because a>=r/2. In the nonhomogeneous case beta h>=nu(k-r)/2 from h>=h0(k-r) and beta>=nu/(2h0). Add the two inequalities. In the homogeneous case r=k and h=0. Moreover 2a+h>=k, so if R<=(t/A)^beta with A>1, each coefficient in (9) excluding C_f^k is bounded by A^(-beta k). Choose A sufficiently large to absorb C_f^k and all the polynomially many grade indices and give exponential decay.

For a band I of degrees l in [M/2,2M], set P_k to act by P_(l,k) separately in each harmonic degree, preserving the radial factor. By l-orthogonality and the triangle inequality for the finite collection of shifts (each shift maps distinct degrees to distinct degrees), (9)-(10) imply

    ||(I-P_k)F_I||_2 <= 2^(-k)||F||_2
       whenever 2 A M R^(1/beta)<=k<=eta_f M.                    (11)

The constant A may be increased once, independently of k,M,R,n.

For small R<=R0 choose R0 so 2 A R0^(1/beta)<=eta_f/4. For large M let k0=max(1,ceil(2 A M R^(1/beta)))<=eta_f M/2. The kernels ker Q^k are nested. Take k_j=2^j k0 up to the largest k_J<=eta_f M; then k_J>=eta_f M/2. Decompose the band orthogonally into

    P_(k0)F_I,
    (P_(k_(j+1))-P_(k_j))F_I  (0<=j<J),
    (I-P_(k_J))F_I.

The first component lies in the initial kernel and has norm at most ||F||_2. The jth difference lies in the next kernel and has norm at most 2^(-k_j)||F||_2 by (11); the terminal residual has norm at most 2^(-k_J)||F||_2. Apply (5) to each kernel component and the sphere-only estimate to the terminal residual. Summing with quasi-triangle exponent min(1,tau)>0 yields

    ||F_I||_(dot B^s_(tau,tau))
       <= C_f M^a k0^(sigma/2)||F||_2
       <= C_f M^a [1+M R^(1/beta)]^(sigma/2)||F||_2.              (12)

The exponential decay in the *nested* layers avoids choosing a logarithmically growing cutoff to control a single residual, and is why (12) has no log loss at the critical radius. Fixed small M are controlled by the preceding finite-low-mode estimates. For R>=R0 the sphere-only estimate also implies (12) with a changed constant. Sum dyadic angular bands up to C_D n using a>0, and the exponential high-degree tail beyond C_D n. L^2 convergence and Fatou on each LP output justify passage from finite sums as in the preceding proof. The result is (1).

## 6. Sharpness for every infinite real section

Assume C_f infinite. We show the lower exponent a at R<=D' n^(-beta) without requiring an explicit rational parametrization or a well-conditioned evaluation matrix.

Let P_j denote the space of homogeneous polynomials of degree j in three variables, with P_j=0 for j<0. Since r_2 is irreducible over R and does not divide q, the dimension of

    P_j / (r_2 P_(j-2)+q P_(j-e))

is at most 2e: modulo r_2 it equals (2j+1)-(2(j-e)+1) for j>=e, and 2j+1 for j<e. More directly, multiplication by q is injective on the homogeneous quotient by r_2, by coprimality. On C_f the relation r_2=1 replaces a term r_2 P_(j-2) by lower degree; q=-sum_(h<e) f_h replaces a q P_(j-e) term by lower degree. Inductively every restricted polynomial of degree <=L is spanned by at most 2e(L+1) representatives of these homogeneous quotients. This works even if f is reducible, and requires no smoothness of its real locus.

Choose n distinct u_i in C_f for n sufficiently large. With L=floor(n/(4e)), 2e(L+1)<n, so there is a nonzero real vector c annihilating the evaluations of all polynomials of degree <=L. Some moment is nonzero by degree n-1: for any index i with c_i nonzero the polynomial prod_(j!=i)(1-u_j dot u) is zero at all other nodes and strictly positive at u_i. Thus the first nonzero homogeneous moment degree l0 lies in [L+1,n-1]. It is harmonic by the Delta recurrence, and Q M_l0=0 by (8) and the earlier moment zeros. Hence H_l0 lies in the fixed-order kernel spaces of section 3, with sup <=C_f l0^(1/4)||H_l0||_2.

For these fixed nodes and c, let R approach zero. All lower modes vanish; (6) gives a nonzero leading L^2 norm comparable to z0^l0 times a positive constant depending on the selected data. The sum of the L^2 norms and sup norms of higher modes is O(z0^(l0+1)), with constants allowed to depend on the fixed data: use ||A_l||_infty <= (2l+1) sum|c_i| and the positive radial coefficient/tube bounds. Thus choose R sufficiently small, still R<=D' n^(-beta), to make the higher modes an arbitrarily small fraction of the leading L^2 norm, and their sup sum <=||F_l0||_2. The resulting sum is L^2 because l0 is large enough that 2N+l0>d/2. The leading mode satisfies

    ||F_l0||_infty <= C_f l0^((d-1)/4)||F_l0||_2,

by (6), the radial sup bound and the angular sup estimate. As in section 6 of the preceding manuscript, the weighted radial derivative bound gives ||x F_l0||_2<=C||F_l0||_2 and ||grad F_l0||_2<=C l0||F_l0||_2. A low-pass Fourier cutoff at T<<l0 commutes with the rotations of the first three coordinates; the angular Casimir and the bound of its rotation derivatives by C(T+1)||F_l0||_2 exclude most low Fourier mass. The gradient estimate excludes most Fourier mass above a large multiple of l0. Hence some dyadic T comparable to l0 has ||Delta_T F_l0||_2>=c||F_l0||_2. This lower estimate persists for F by the chosen small tail. The LP kernel L^1 bound and the sup estimate then imply, since tau<2,

    T^s ||Delta_T F||_tau >= c l0^[s-(d-1)sigma/2]||F_l0||_2
                          >= c_f n^a ||F||_2.

This proves sharpness of the small-radius exponent, not optimality of the radius-interpolation factor in (1). Unlike the preceding explicit antipodal family, this existence argument permits R to depend arbitrarily strongly on the node configuration and n.

## 7. Exact diagnostics and scope

- [Lean core](../sims/AlgebraicBeam42.lean), exact blob 0623ca03f363fc94265946f06cd9407aaab86d54. Lean 4.36.0-rc2, warningAsError=true, eight declarations PASS: pattern_bounds, gap_bounds, derivative_conservation, surviving_grade, simple_homogeneous_exponent, multiple_homogeneous_exponent, combine_exponents, attenuation. The last is axiom-free; the others use only subsets of propext, Classical.choice, Quot.sound. These check the arbitrary-order derivative/grade conservation and exponent inequalities, not the analytic norm argument.
- [Exact rational diagnostics](../sims/algebraic_beam42.py), blob 86987315753a7b56baef9221660bbb5b5380dda8, imports the polynomial primitives from [quadric_beam42.py](../sims/quadric_beam42.py). Run python3 with SymPy. PASS 14 exact projected operator identities involving 1,440 projected terms (degrees 1 through 5, homogeneous/affine and repeated factors), direct lower-grade recurrence and moment harmonic-decomposition checks, and 269,064 exact rational exponent cases. Finite tests are diagnostics, not a proof of (1).

The genuine gain over the earlier result is the uniform k^(nu k/2) singular factor, the factorial-controlled grade estimate with only C_f^k loss, and nested-kernel synthesis. The theorem is restricted to p=2, fixed algebraic sections of a two-sphere and bounded relative radius; fixed positive radius curve-specific exponents and the unrestricted Nielsen problem are not resolved. Independent review and external priority remain open.
