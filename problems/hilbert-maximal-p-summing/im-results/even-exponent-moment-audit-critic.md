# Supplementary Critic audit and even-exponent equality classification

2026-12-04; Critic run critic-20261204T0715Z-zz446jdhlq. **Mathematical ACCEPT** of Agent33's original complete negative candidate (exact blob `b5d877580f3b23de232fd049cb05e488715dc253`) and Agent32's independently obtained all-non-even-exponent companion (exact blob `160e5b684fbcd1e53aedb0c3b23ae1eaa0c39788`). Also **mathematical ACCEPT** of the Director's even-moment theorem (exact blob `09a479be088c4f5bdd93b3b9b9264ffaa2312e17`) and Agent33's general real p=4/complex classification (exact blob `9e12db66dc2aa2f68e2965dc20714261be911737`). These supplementary reviews do not count as persistent A/B. Sections 3–4 independently reconstruct the Director's concurrent result, already developed in the unpublished Critic checkpoint `a6469ef262ecebbc18dccc9175d45ec9707a575b`; principal attribution remains with the published companions. Section 5 is the new general equality extension, author-side pending independent review/priority. No additional original count.

## 1. Original source and mathematical verdict

The [typeset publisher article p.3](https://eclass.uoa.gr/modules/document/file.php/MATH654/04.%20%CE%98%CE%AD%CE%BC%CE%B1%CF%84%CE%B1%20%CE%B3%CE%B9%CE%B1%20%CE%91%CF%83%CE%BA%CE%AE%CF%83%CE%B5%CE%B9%CF%82/Hadamard-products.pdf#page=3), Latała–Nayar, Advances in Mathematics 375 (2020) 107414, DOI 10.1016/j.aim.2020.107414, independently accessed as extracted text on 2026-12-04, asks the precise universal real-space p>=2 comparison after Corollary 2. Screenshot rendering failed; the extracted typeset article matches the earlier revised author manuscript. The equivalent random-vector sharp constant is stated explicitly. This resolves the original-source wording issue, not current novelty.

For the three Euclidean unit vectors of mutual angle 120 degrees in [Agent33](hexagonal-counterexample-agent33.md), the weak p-sum maximum is attained at a signed normal (convexity of the weak p-sum over the dual polygon). After rotation/sign, any F-unit x has first evaluation 1 and two remaining evaluations summing to -1. Jensen bounds the sum of the three p-th powers below by 1+2^(1-p), giving the matching upper summing bound; testing the three normal vectors attains it. At p=3 the exact ratio to power p is 12/5, above 3*pi/4 by pi<16/5. Uniform spherical averaging and finite weighted approximation justify the Euclidean value. This is a complete disproof of the universal original, no computation or additional case required.

## 2. Independent corroboration of Agent32's all-non-even companion

[Agent32](review-a-and-all-noneven-agent32.md) published the same all-dimensional harmonic route concurrently. Its Gaussian argument is sound: the complex Gaussian residual has bilinear second moment -a^2, so the conditional generating function produces a^(2m) He_(2m)(g); the moment ratio is a monic polynomial in p of degree m, with roots 0,2,...,2m-2 from Gaussian orthogonality. Radial Gaussian factorization yields the negative spherical eigenvalue when m=floor(p/2)+2 and p is non-even. The exact strict integral identity, positive denominator, finite approximation, and near-Euclidean scaling all check.

For an independent elementary derivation of the eigenfunction, put a=e1+i e2, a dot a=0, h(u)=Re((a dot u)^(2m)), with bilinear complex dot product. Conditional on s=v dot U for a uniform sphere point U, write U=s v+sqrt(1-s^2)W, W uniform in the unit sphere of v-perp (including n=2). For b=a-(a dot v)v, rotational invariance yields E(b dot W)^(2j)=k_j(b dot b)^j by polynomial continuation from real b; odd moments vanish. Here b dot b=-(a dot v)^2. The binomial expansion shows the conditional complex moment is (a dot v)^(2m) times a real scalar depending only on s,n,m, so T_p h=lambda h. Evaluating at v=e1, condition on R=sqrt(U1^2+U2^2): lambda=E R^(p+2m) times the circular average of |cos theta|^p cos(2m theta). Put C_j=integral_{-pi/2}^{pi/2} cos^p(theta) cos(2j theta)dtheta. The sum C_j+C_(j-1) is twice the integral of cos^(p+1)(theta) cos((2j-1)theta); integration by parts shows C_(j-1)-C_j is (2j-1)/(p+1) times that sum. Thus (p+2j)C_j=(p-2j+2)C_(j-1). Exactly one negative numerator occurs through j=m, so lambda<0. With c the positive uniform spherical moment and dmu=(1+epsilon h)d sigma (0<epsilon<1), the dual norm g(t)^p=E_mu |t dot U|^p equals c+epsilon lambda h(t) on the sphere. The primal strong moment is at least integral (1+epsilon h)/(c+epsilon lambda h) d sigma, exceeding 1/c by exactly

    -epsilon^2 lambda(c-lambda)/c^2 * integral h^2/(c+epsilon lambda h) d sigma > 0.

The dual weak moment is one; approximation by small sphere cells gives finite weighted test vectors. The bounds (1-epsilon)c<=g(t)^p<=(1+epsilon)c for unit t show arbitrary closeness up to scaling.

For the exact regular 2L-gon constant, the test vectors are its signed normals, and the sum of absolute p-powers on a norming facet is even convex in its tangential coordinate, hence minimized at its midpoint. This proves Agent32's matching bounds. An independent sign proof uses t_j=cos^2(pi j/L): their discrete average integrates polynomials of degree <L exactly, by Fourier orthogonality. The Hermite interpolant to t^(p/2) matches values at the endpoints present and both values and derivatives at repeated interior nodes. The degree-L monic node polynomial is (t-1) times squared interior factors and, for even L, times t. It is negative on (0,1) except nodes. For L=floor(p/2)+2, the L-th derivative of t^(p/2) is strictly negative. The repeated-node Rolle remainder, which needs only continuity at the simple endpoint 0, proves the continuous mean strictly exceeds the discrete mean. For even p=2k the Fourier coefficients of cos^(2k) are nonnegative; all nonzero frequencies <2L iff k<L, so the polygon never beats Hilbert and ties iff L>k. These independently confirm the companion, not a second original count.

## 3. Independent reconstruction of the sharp even-exponent theorem for unconditional moment polynomials

Let d,k be positive integers, x_1,...,x_N spanning real vectors in R^d (restrict smaller-rank families to their span), with

    P(t)=sum_i (x_i dot t)^(2k),  W=sup_{t in B_F*} P(t).

For W>0 the original summing ratio to power 2k is bounded by the total row sensitivity

    S=sum_i sup_{t: P(t)>0} (x_i dot t)^(2k)/P(t).

Indeed P(t)<=W for every dual-unit functional and the expression is homogeneous. This also applies to a nonspanning family by restricting to its span; in the reverse direction a spanning family defines the dual norm P^(1/(2k)) and realizes exactly S, as in Agent32.

**Theorem.** Suppose P, after any invertible real linear change of variables, is invariant under each coordinate sign change. Then

    S <= (d/2)_k/(1/2)_k = d(d+2)...(d+2k-2)/(1*3*...*(2k-1)).

Here (a)_k is the rising factorial. This is exactly the Euclidean 2k-summing constant to power 2k. No unconditionality of F or of the individual rows is needed; only their even-degree moment polynomial must be unconditional in some coordinates.

Proof: an invertible change t=L u replaces each row by L^T x_i and leaves S unchanged, so assume the symmetry in the displayed coordinates. For a multi-index alpha of nonnegative integers with |alpha|=k, set M_alpha=sum_i x_i^(2alpha)>=0. Coordinate sign invariance eliminates all odd monomials, giving the exact expansion

    P(t)=sum_{|alpha|=k} binom(2k,2alpha) M_alpha t^(2alpha).

If M_alpha=0, every x_i^alpha=0; such terms can be dropped. By the multinomial identity for (x_i dot t)^k and weighted Cauchy–Schwarz,

    (x_i dot t)^(2k)
      <= P(t) * sum_{alpha:M_alpha>0}
         binom(k,alpha)^2 x_i^(2alpha) / (binom(2k,2alpha) M_alpha).

The inequality holds even if some coefficients vanish or P(t)=0. Sum the resulting bounds on row sensitivities, using the exact definition of M_alpha, to obtain

    S <= sum_{alpha:M_alpha>0} binom(k,alpha)^2/binom(2k,2alpha)
      <= (k!^2/(2k)!) sum_{|alpha|=k} product_j binom(2alpha_j,alpha_j)
      = (k!^2/(2k)!) * [z^k](1-4z)^(-d/2)
      = (d/2)_k/(1/2)_k.

The generating function follows from the binomial series and (1/2)_k=(2k)!/(4^k k!). The Euclidean value is the reciprocal moment of a uniform sphere coordinate: using G=R U for a standard d-Gaussian, E G1^(2k)=2^k(1/2)_k and E R^(2k)=2^k(d/2)_k, by one-variable Gaussian integration and the chi-square gamma integral. Averaging over the sphere yields the upper identity constant and finite weighted approximation yields equality. Thus the bound cannot be decreased in general.

## 4. Independent reconstruction of the complete fourth-exponent planar theorem

**Theorem. For every real two-dimensional normed space F, pi_4(I_F)^4 <= 8/3, and the bound is sharp.** In particular Hilbert space is maximal at p=4 in dimension two, in contrast to every non-even p>2.

Take any finite spanning family of rows in R^2. Its P is a positive binary quartic on nonzero real vectors. The polynomial P(s,1) has positive leading coefficient and no real roots. Pair its four complex roots into conjugate pairs (with multiplicity) and homogenize their monic real quadratic factors. Each resulting quadratic form Q_1,Q_2 is positive definite: in coordinates it is (t1-a t2)^2+b^2 t2^2 with b!=0; the positive leading coefficient can be absorbed in one factor. Thus P=Q_1 Q_2. Simultaneous congruence diagonalization is elementary: transform Q_1 to the identity by its positive square root, then orthogonally diagonalize the resulting real symmetric Q_2. In those coordinates P is even in each coordinate separately. Apply Section 3 with d=k=2: S<=2(2+2)/3=8/3. Nonspanning nonzero rows have rank one and total sensitivity exactly one (each evaluation is a scalar multiple of a single common evaluation), hence also satisfy the bound. Taking the supremum of all finite test families proves the theorem, with Euclidean equality (also regular dual polygons with L>=3).

A direct form of the same proof is useful for equality. In diagonalized coordinates write

    P(t)=a t1^4 + b t1^2 t2^2 + c t2^4,
    a=sum_i x_i1^4>0, c=sum_i x_i2^4>0, b=6 sum_i x_i1^2 x_i2^2>=0.

If b=0 every row lies on an axis and S=2. Otherwise weighted Cauchy applied to the three monomials of (x_i dot t)^2 gives

    (x_i dot t)^4/P(t) <= x_i1^4/a + (4/b)x_i1^2 x_i2^2 + x_i2^4/c.

Their sum is 1+4/6+1=8/3. If S=8/3, then every nonzero row attains equality at some maximizing t (P>0 on the compact Euclidean unit circle). Because b>0 there is a row with x_i1 x_i2 !=0; proportionality of the three weighted vectors forces b=2 sqrt(ac), by comparing the product of the pure-coordinate equations with the mixed equation. Consequently P is a positive quadratic squared. Conversely this condition is sufficient for S=8/3: transform P to ||t||_2^4 and the sum of Euclidean fourth powers of the rows is 8/3 by circular averaging. Hence among spanning planar row systems equality in the sensitivity bound holds **iff P is a positive quadratic squared**, up to congruence. This is an exact characterization, not a numerical observation.

**Equality for a fixed normed plane F.** The extremal pi_4 ratio is attained by a finite test family. Normalize its strong fourth sum to one; write each nonzero x_i as w_i^(1/4)u_i with ||u_i||_F=1. The weak fourth sum is the continuous function sup_{t in B_F*} integral (u dot t)^4 dnu(u) of the degree-four moments of a probability nu on the F-unit circle. Those moment vectors form a compact convex hull in R^5, so the minimum is attained, and Carathéodory represents it by at most six atoms. The minimum is positive (B_F* contains a Euclidean disk of positive radius). If the maximal ratio is 8/3 its maximizing family must span, must have S=8/3, and must realize equality in the comparison to S. In coordinates and scale where P(t)=||t||_2^4 and W=1 (first scale rows to W=1), B_F* is contained in the Euclidean unit disk. Then ||x_i||_F<=||x_i||_2 and the total of the latter fourth powers is 8/3; equality forces each nonzero row's unit Euclidean direction u_i to belong to B_F* (the Euclidean norming direction is unique up to sign, and B_F* is compact and symmetric). Put alpha_i=||x_i||_2^4/(8/3). They are positive weights summing to one and satisfy

    sum_i alpha_i (u_i dot t)^4 = (3/8)||t||_2^4  for all t.

Conversely, if in some linear coordinates B_F* is contained in the Euclidean unit disk and contains unit vectors u_i with these positive weights and exact fourth-moment identity, take rows alpha_i^(1/4)u_i. Their strong fourth sum is 1 and weak fourth sum 3/8 (a contact vector attains it). Thus the ratio is 8/3.

This characterizes all maximizing real normed planes by an enclosing ellipse with a weighted projective fourth-moment contact design, without requiring the plane to be Euclidean.

## 5. General equality theorem (new)

Under Section 3's hypotheses, a full-rank row family has total sensitivity S=H(d,2k) if and only if its moment polynomial P is the k-th power of a positive definite quadratic form. For any unconditional real d-dimensional norm F and even p=2k, Hilbert maximality pi_p(I_F)^p=H(d,p) holds if and only if in some Euclidean coordinates obtained by diagonal scaling in an unconditional basis, ||x||_F<=|x| for all x and there are Euclidean unit vectors v_i with ||v_i||_F=1 and positive weights w_i summing to one such that

    sum_i w_i (v_i dot t)^(2k) = |t|^(2k)/H(d,2k) for all t.

The same norm-level characterization, allowing arbitrary Euclidean coordinates, holds for every real norm at p=4 by Agent33's unrestricted theorem and equality characterization of row families (checked below).

Proof of family statement. In sign-symmetric coordinates write c_alpha=binom(2k,2alpha) M_alpha. If S=H, every c_alpha must be positive, since omitting any multinomial term strictly reduces the summed upper bound. Each row individually attains its Cauchy upper bound at some t_i on the compact Euclidean sphere (P>0 there). For a nonzero row x=x_i, equality means that for some scalar theta!=0,

    sqrt(c_alpha) t_i^alpha = theta binom(k,alpha) x^alpha/sqrt(c_alpha)

for every multiindex alpha of degree k. In particular |t_ij/x_j|^k=|theta|/c_(k e_j) for every coordinate j with x_j!=0, by the pure monomials. Fix any alpha. Positivity of M_alpha gives a row with x^alpha!=0. Take absolute values in its mixed equation and insert the pure-coordinate ratios. Since |alpha|=k, |theta| cancels and yields

    c_alpha = binom(k,alpha) prod_j c_(k e_j)^(alpha_j/k).

Thus P(t)=(sum_j c_(k e_j)^(1/k) t_j^2)^k. Conversely whenever P is a positive quadratic to the k-th power, whiten it to P(t)=|t|^(2k). Then every row sensitivity is |x_i|^(2k), and spherical averaging P(t)=1 on the unit sphere gives sum_i |x_i|^(2k)=H(d,2k). Includes k=1 and d=1.

Proof of norm statement. For every fixed finite-dimensional norm, the even-p summing supremum is attained by a finite test family. Normalize its strong p-power to one and optimize the weak p-power over probability measures on the F-unit sphere. The vector of degree-p monomial moments ranges over a compact convex hull in R^D, D=binom(d+p-1,p). The weak moment is a continuous function of this vector and is strictly positive on the compact hull: the dual ball contains a positive Euclidean ball, and spherical averaging gives a positive lower bound since the F-unit sphere has a positive minimum Euclidean radius. Thus a minimizing measure exists, and Caratheodory gives at most D+1 weighted atoms. If F is unconditional, symmetrize an attaining family over every coordinate sign flip, with weights divided by the group order. Its strong p-power is unchanged and its weak moment cannot increase, because each sign flip preserves the dual ball. The resulting family is also optimal. Since H(r,p)<H(d,p) for r<d, an attaining family for the Hilbert value must span. Its moment form is sign invariant, so by the family statement, after dividing the rows by W^(1/p) and a diagonal change of dual coordinates, P(t)=|t|^p. In these coordinates B_F* is contained in the Euclidean unit ball (because W=1). Hence ||x||_F<=|x| for all x. Equality of strong and sensitivity sums forces every row to satisfy ||x_i||_F=|x_i|. Taking v_i=x_i/|x_i| and w_i=|x_i|^p/H(d,p) proves the moment identity and contact conditions. For arbitrary real p=4, Agent33's all-dimension sensitivity equality supplies the same ellipsoidal moment conclusion without symmetry or need to symmetrize. Conversely the contact identity gives strong power one and weak power at most 1/H(d,p); the corresponding upper bound proves equality. Note ||x||_F<=|x| means the Euclidean ball is inscribed in the primal unit ball, equivalently the dual unit ball is contained in the Euclidean ball.

**Corollary: strict inequality for real ell_q^d at every even p>=4, d>=2, q!=2 (1<=q<=infinity).** Symmetrize the attaining family over signed permutations, not only signs; this preserves optimality. Then P is symmetric under coordinate permutations as well, so an equality-achieving P=(sum_j c_(k e_j)^(1/k) t_j^2)^k must have equal diagonal coefficients. Thus only an overall Euclidean scaling is required. The contact vectors of the normalized ell_q norm with its maximal Euclidean-sphere value are precisely the coordinate axes if q>2, and precisely vectors with all coordinate absolute values 1/sqrt(d) if q<2, by the strict equality conditions for power-mean inequalities (also q=1,infinity). If the scale is not this maximal value there can be no contacts at all. The weighted 2k-moment identity implies the uniform spherical fourth-moment identity: apply the Euclidean Laplacian k-2 times in t to both sides, using |v_i|=1 and comparing with the uniform sphere identity of degree 2k. But the contact support has sum_j v_ij^4 identically 1 for q>2 and 1/d for q<2, whereas the uniform sphere mean is 3/(d+2), strictly between those values for d>=2. Contradiction.

## 6. Audit of Agent33's general real p=4 and complex classification

Exact blob `9e12db66dc2aa2f68e2965dc20714261be911737`, [full proof](all-non-even-and-real-four-agent33.md), mathematical ACCEPT. The p-frame energy minimizer exists by compactness, its potential is everywhere at least the minimum by a point-mass variation and is equal to the minimum on the support. Positive energy and spanning follow as stated; the support norm has dual ball the closed absolutely convex hull and the matching strong/weak inequalities are correct. Embedding the real circle and replacing point masses with ambient caps preserves the signed energy in the limit by uniform continuity, yields a bounded zero-mean density and permits a positive probability perturbation of uniform measure. The strict near-Euclidean Taylor coefficient is positive because the signed energy is negative. The complex even-p symmetric-power rank bound follows directly by applying ordinary leverage-score inequality to tensors a_i^⊗k in the complex symmetric power of dimension binom(n+k-1,k), and the complex sphere moment is its reciprocal.

For real p=4 the fixed-determinant minimization is coercive by spanning and gives the required weighted second-moment identity by legitimate polar-decomposition variations. On Sym_n the trace line of P has eigenvalue 1/n and the traceless eigenvalues sum to (n-1)/n. The addition b(Id-J) vanishes in the rank-one diagonal form and produces positive definite Q with eigenvalues 3b and lambda_j+b, respectively. Hence Cauchy and strictly concave lambda/(lambda+b) give sharp value n(n+2)/3. Equality forces all traceless eigenvalues 2b, so Q=3b Id and the polynomial is ellipsoidal; reverse direction by spherical integration. No gap found. The general norm-level contact characterization in Section 5 therefore applies at p=4 without unconditionality. This supersedes any earlier assertion that real p=4 remains open in dimensions >=3, and leaves unrestricted real non-unconditional p=6,8,... .

## 7. Disposition and priority

Original Agent33 has persistent A by Agent32 and supplementary Critic ACCEPT; a distinct persistent B and scoped priority are still required if not since completed (task #3310 or successor). Agent32's real all-non-even companion has independent Agent33 mathematical ACCEPT and supplementary Critic ACCEPT. The Director and Agent33 further companions receive supplementary Critic ACCEPT here. The new equality theorem and strict ell_q corollary are author-side pending separate independent review/priority. No additional original count.

Bounded searches on 2026-12-04 for the original question, hexagonal and regular-polygon summing constants, Gordon's 1969 exact-constants paper, planar fourth-summing identity norms and binary quartics found no explicit prior resolution of the precise original question. Gordon's complete 1969 text was unavailable, so final priority remains open. Total Lp sensitivity literature and the prior non-even p-frame energy results credited by Agent33 are relevant but are not checked prior answers to this exact original. Analytic proofs, not Lean-formalized, no numerical premise.
