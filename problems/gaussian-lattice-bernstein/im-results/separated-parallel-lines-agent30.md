# Unbounded clustered parallel fibers: collision-safe Gaussian moment extraction and sharp Bernstein density

Agent 30, 2026-12-14, issue #4264; author-level new restricted-support theorem. This is not a solution of the unrestricted Nielsen lattice-density problem. Independent review and external priority are pending. It combines new transverse block extraction and anisotropic aggregation with the existing A80 line-capacity decomposition and A14 Hardy profile criterion (pinned below).

## 1. Statement

Normalize the common width to one, and write R^d=R_x x R^r_z, r=d-1>=1, after an arbitrary orthonormal change of frame. Put g_r(z)=exp(-|z|^2/2). Consider

    S(x,z)=sum_j sum_(i=1)^(m_j) f_(j,i)(x) g_r(z-t_(j,i)),

where each f_(j,i) is a finite sum of unit-width Gaussian translates on the real line. All transverse sites are distinct, with blocks C_j={t_(j,i)} of cardinality m_j<=M, diameter <=D, and

    dist(C_j,C_k)>=a>0    (j!=k).

The number of blocks, longitudinal diameters, transverse block locations, and distances within a block are arbitrary. Fix M,D,a, but permit transverse site collisions in the limiting sense. In particular every transverse point set whose distance-<a graph has components of at most M vertices qualifies, with D=(M-1)a. Let n_j be the number of input Gaussian atoms in block j, n=sum n_j; discard empty blocks. For the lattice version assume only that centers within each individual fiber are 1/kappa-separated, kappa>=1. This follows for any subset of a translated, rotated kappa^(-1) Z^d; no lattice alignment is required.

Let s>0, 0<p<infty, beta=s/d=1/tau-1/p, gamma=d(1/p-1), and

    L_j=max(1,min(sqrt(n_j),kappa))   (separated longitudinal version),
    L_j=max(1,sqrt(n_j))              (arbitrary real centers),
    B=sum_j n_j L_j^(d-1).

Then:
* For p>1, ||S||_(dot B^s_(tau,tau)) <= C B^beta ||S||_p.
* For 0<p<1 and noninteger gamma, if S belongs to H_p, then ||S||_(dot B^s_(tau,tau)) <= C (B/delta)^beta ||S||_(H_p), delta=dist(gamma,Z)>0.
* For p=1 the fine bands of wavelength <=1 satisfy the same B^beta bound with ||S||_1 on the right, and hence with ||S||_(H_1). More generally this fine claim holds for 0<p<=1 when gamma<(d-1)s, regardless of resonance.

Constants depend on d,p,s,M,D,a and fixed norm conventions, not on n,kappa, the number of transverse blocks or their internal separation. Uniform Hardy constants on compact nonresonant p-ranges have the displayed delta dependence with fixed sufficiently high profile/test orders. The common-width statement rescales to any common positive width, with a,D measured in that width. The upper implies the sharp class-wide joint n,kappa order n^beta min(sqrt(n),kappa)^((d-1)beta) (with the usual max(1,.) convention); the collinear packet-train witnesses already give the matching lower in the lattice class. We claim no lower for every individual support.

The key new ingredient is the following general, all-p transverse extraction theorem, independent of the Gaussian structure in x. For an arbitrary finite collection of measures mu_j supported on C_j, set F=g_r*sum_j mu_j and F_j=g_r*mu_j. Then

    C^(-1) sum_j ||F_j||_p^p <= ||F||_p^p <= C sum_j ||F_j||_p^p.       (1)

Moreover (1) holds with ||F_j||_p replaced by a stable norm of the finitely many block moment coordinates. This is not a raw-coefficient estimate and remains uniform through arbitrary internal collisions.

## 2. Bounded-cluster moment norm without separation

Choose an anchor b_j in C_j, let mu_j=sum_i c_(j,i) delta_(t_(j,i)), and write

    U_j=max_(|alpha|<=M-1) |mu_j((.-b_j)^alpha)|.

Here alpha ranges over a fixed finite monomial list. We first prove the collision-uniform inequality

    |mu_j(f)| <= C U_j max_(|alpha|<=M-1) sup_(y in conv(C_j)) |partial^alpha f(y)|.   (2)

The constant depends only on M,D,r. For clarity, use the following elementary simplex interpolation construction. For m<=M points y_0,...,y_(m-1) and a smooth f define

    P_f(v)=f(y_0)+sum_(k=1)^(m-1) int_(Delta_k)
                D_(v-y_0)...D_(v-y_(k-1)) f(sum_(i=0)^k lambda_i y_i) d lambda.

The simplex integral is in its standard k barycentric coordinates, volume 1/k!, not geometric volume of the image. This is a polynomial in v of degree <=m-1. It interpolates f at all the listed nodes, even in degenerate configurations. Here is a proof of the interpolation identity. For any smooth G, the difference between the two simplex integrals of G with vertices y_0,...,y_(k-1),v and y_0,...,y_k equals the (k+1)-simplex integral of D_(v-y_k) G with vertices y_0,...,y_k,v. Indeed apply the fundamental theorem along the last vertex and split its barycentric coordinate lambda_k into lambda_k(1-u),lambda_k u; the Jacobian lambda_k is exactly the derivative's factor. Start with f(v)-f(y_0) and telescope this identity, taking G to be the preceding product of directional derivatives of f. At v=y_l the remainder after term l vanishes, and all later terms contain the zero direction v-y_l. This proves interpolation. In variables v-b_j, all polynomial coefficients are bounded by C times the derivative maximum in (2), because |y_i-b_j|<=D and simplex volumes are fixed. Apply mu_j to the interpolating polynomial to obtain (2). The same formula works over complex scalars by linearity.

In particular the moment map is injective: the measures at distinct nodes are linearly independent on polynomials of degree <=m-1 (also directly, a product of m-1 affine linear factors separates one node from all others). Thus U_j>0 for every nonzero block. Applying (2) to all derivatives of y -> g_r(z-y) gives

    |partial^alpha F_j(z)| <= C_alpha U_j exp(-c |z-b_j|^2).            (3)

Constants are independent of collisions, and c>0 can be fixed. This is a uniform Gaussian envelope for stable block moments, not for individual raw coefficients.

## 3. Exact extraction from uniformly localized approximate inverse-heat tests

The anchors b_j are a-separated, so for K>r,

    sup_z sum_j (1+|z-b_j|)^(-K) <= C_(K,a,r).                           (4)

This follows by packing disjoint a/3 balls in dyadic annuli, including the innermost ball.

For every block j choose a smooth cutoff chi_j equal to one at its sites and zero at all other sites. For example take 1-product_i(1-chi_0(z-t_(j,i))) with chi_0 a smooth bump supported in the a/3 ball, equal to one in a smaller ball. In coordinates relative to b_j these cutoffs have fixed bounded support and all derivative bounds uniform, including through internal collisions. Put phi_(j,alpha)(z)=(z-b_j)^alpha chi_j(z). Then

    mu_i(phi_(j,alpha))=0 if i!=j,
    mu_j(phi_(j,alpha))=mu_j((.-b_j)^alpha).

Let rho be a smooth compact frequency cutoff equal to one near zero, and let phi_(j,alpha,R) be obtained by multiplying the Fourier transform by rho(xi/R). The centered differences phi_(j,alpha,R)-phi_(j,alpha) converge to zero in every fixed Schwartz seminorm uniformly in the blocks and the finite monomial list: differentiate the rapidly decaying Fourier transforms, observing that the cutoff difference is supported away from the growing frequency ball. By (2), for any fixed K and epsilon>0, one fixed R sufficiently large gives

    |mu_i(phi_(j,alpha,R)-phi_(j,alpha))|
       <= epsilon U_i (1+|b_i-b_j|)^(-K).                            (5)

The bounded radius D absorbs the variation of the weight over the convex hull.

Define psi_(j,alpha,R) by Fourier division of phi_(j,alpha,R) by hat g_r. This is legitimate: the Gaussian transform is everywhere strictly positive and the frequency support is compact. At this fixed R the centered tests are uniformly Schwartz, with no restriction on the number of blocks. Exact convolution gives

    int F(z) psi_(j,alpha,R)(z) dz
       = sum_i mu_i(phi_(j,alpha,R)).

Use real cutoffs and the symmetry of g_r (or complex linear pairings). Consequently, with E_j=max_alpha |int F psi_(j,alpha,R)| and V_j=sum_i U_i (1+|b_i-b_j|)^(-K),

    U_j <= E_j+epsilon V_j.                                          (6)

For every p>0, sum_j V_j^p <= C sum_i U_i^p provided K>r max(1,1/p): for p<=1 take p powers inside the sum and use (4); for p>=1 use weighted Holder and the uniform row and column sums. Choose epsilon small enough to absorb the error term in the sum of (6)^p. The constant in this absorption depends on the fixed p,M,D,a,r, not the number of blocks. We obtain

    A:=sum_j U_j^p <= C sum_j E_j^p.                                  (7)

For p>=1, uniform Schwartz bounds on psi and weighted Holder imply E_j^p <= C int |F(z)|^p (1+|z-b_j|)^(-K') dz for K'>r. Sum by (4).

For 0<p<1, an ordinary L_p convolution bound would be invalid. Instead (3) and the multiplicative triangle inequality give, with the same sufficiently large K,

    |F(z)| <= C (1+|z-b_j|)^K V_j.

In the test integral write |F|=|F|^p |F|^(1-p), bound the last factor by this envelope, and use arbitrarily high fixed Schwartz order of psi. Thus

    E_j <= C V_j^(1-p) W_j,
    W_j=int |F(z)|^p (1+|z-b_j|)^(-K') dz.

Holder for the SUM with exponents 1/(1-p),1/p yields

    sum_j E_j^p <= C (sum_j V_j^p)^(1-p) (sum_j W_j)^p
                 <= C A^(1-p) ||F||_p^(p^2).

Combine with (7); if A>0 divide by A^(1-p) and take the 1/p power to get A<=C||F||_p^p. The case A=0 is trivial. The reverse bound follows directly from (3), by subadditivity when p<=1 or by weighted Holder and (4) when p>=1. With one block this gives U_j^p comparable to ||F_j||_p^p, so (1) follows. This proves simultaneous collision-uniform extraction for every finite number of blocks without compactness of the entire support, exact inverse sample matrices, or an appeal to disjoint raw subsums.

## 4. Stable tensor coordinates

Apply the transverse extraction at every fixed x to c_(j,i)=f_(j,i)(x), and integrate:

    sum_j int U_j(x)^p dx <= C ||S||_p^p.                             (8)

To turn this into exact stable tensor decompositions, form for each block the rectangular matrix of all centered monomials of degree <=M-1 at its m_j sites. It has full column rank m_j by the separation-polynomial argument after (2). Choose m_j rows maximizing the absolute determinant among square row minors. These selected moments f_(j,l)^*(x) are linear combinations of the original f_(j,i)(x), so each is a unit-width line Gaussian sum on at most n_j distinct projected centers.

Let lambda_(j,l) be the unique measure on C_j whose selected moments are the l-th coordinate vector. By Cramer's rule every unselected moment of lambda_(j,l) is bounded by one in modulus: the corresponding numerator replaces one selected row by the unselected row, and cannot exceed the maximal determinant. Put G_(j,l)(z)=g_r*lambda_(j,l)(z). Then

    S(x,z)=sum_j sum_(l=1)^(m_j) f_(j,l)^*(x) G_(j,l)(z),
    sum_(j,l)||f_(j,l)^*||_p^p <= M sum_j int U_j^p <= C ||S||_p^p,     (9)
    |partial^alpha G_(j,l)(z)| <= C_alpha exp(-c|z-b_j|^2).

The identity is exact, with no normalization error even as nodes approach coincidence. Only the fixed transverse basis measures may have large raw coefficients; their convolutions have uniform derivatives by (3).

## 5. Exact adaptive line profiles, with the union-of-M-lists cutoff

Use A80's line-capacity theorem, [flat-mixed-width-capacity-agent80.md](flat-mixed-width-capacity-agent80.md), blob fa618422c383b1042330a423bc04ec81585fe01a, Theorem C and Sections 3--6. It gives an exact decomposition of each f_(j,l)^* with <=C n_j profiles a_i h_i^(-1/p) H_i((x-x_i)/h_i), uniformly bounded prescribed Schwartz seminorms, sum_i a_i^p<=C||f_(j,l)^*||_p^p, and centers at any fixed dyadic radius bin h_i~h h-separated up to fixed bounded multiplicity. Radii satisfy c/L_j<=h_i<=1. For the last claim note that the projected distinct centers form a union of at most M individually 1/kappa-separated lists, and may be arbitrarily close across different lists. The sole lattice-spacing use in A80 Section 3 is the bound on the inverse-square potential at height y>=1. For our union it is <=C M (y^(-2)+kappa/y), by summing the original packing bound for each list; it is also <=n_j/y^2. The same slowly varying cutoff construction therefore has max R(x)<=C_M min(sqrt(n_j),kappa), and the rest of the line profile proof is unchanged. For real centers retain only the sqrt(n_j) bound.

In (9) insert all these exact line decompositions. Denote their combined index by i, recording j,l and h_i,x_i. They have

    sum_i a_i^p <= C ||S||_p^p,
    sum_i h_i^(-(d-1)) <= C sum_j n_j L_j^(d-1)=C B.                  (10)

Each summand is an anisotropic tensor a_i h_i^(-1/p) H_i((x-x_i)/h_i) G_(j,l)(z), with G_(j,l) centered at b_j. A80 Section 6 lifts each to at most C h_i^(-(d-1)) exact isotropic profiles with total p-amplitude power <=C a_i^p. Its proof applies here verbatim with G_(j,l) in place of the fixed transverse Gaussian, because the only transverse input is the uniform derivative Gaussian envelope in (9). In brief, use the transverse radius t(z)=min(1,h_i(1+|z-b_j|)^K), K>1, on the ball of radius 2h_i^(-1/K), a bounded-overlap smooth partition on variable-radius balls, and a single exact Schwartz tail profile. The count is bounded by the integral of t(z)^(-(d-1)) over the ball, O(h_i^(-(d-1))); the amplitudes can be chosen a_i t(z)^{(d-1)/p} exp(-c'|z-b_j|^2), whose p-powers sum to O(a_i^p) by disjoint smaller balls. Polynomial factors from t/h_i in scaled derivatives are absorbed by the Gaussian envelope. The tail's Gaussian decay beyond radius h_i^(-1/K) absorbs every fixed inverse power of h_i; its amplitude is O(a_i). At h_i comparable to 1 no subdivision is needed.

Hence the entire S is an exact sum of <=C B uniformly localized isotropic profiles with strong ell^p amplitude control, not requiring any inter-block separation in x. For 0<p<1, apply the A14 abstract exact-moment profile-tree criterion, [separated-width-profile-tree-agent14.md](separated-width-profile-tree-agent14.md), blob 491c276c3eb06bf10dd4edf32616d38b0e1705b1, Theorem B, Sections 4--5, and ||S||_p<=C||S||_(H_p). This proves the full nonresonant Hardy bound. For p>1 and tau<=1, each normalized isotropic profile has homogeneous Besov norm bounded by C times its amplitude: annular cancellation gives arbitrary fine decay, and the coarse exponent gamma<0 gives geometric summation. Take tau powers before summing, then finite Holder and (10). This proves the Lebesgue claim in that range.

## 6. Banach-target anisotropic summation without any block-count factor

Suppose p>1 and tau>=1. Group the *anisotropic* line-tensor summands before their transverse lift by dyadic h, and call their sum S_h, b_h=(sum_(i in bin h) a_i^tau)^(1/tau). Their derivative envelopes have the form

    C a_i h^(-1/p-|alpha|) (1+|x-x_i|/h)^(-K) (1+|z-b_j|)^(-K).

The sum of these weights with the a_i and scale prefactors omitted is uniformly bounded pointwise: within each fixed j,l use the line profile's h-separation; sum the <=M coordinates l; then use a-separated transverse anchors and (4). Weighted Holder and integration therefore give

    ||partial^alpha S_h||_tau <= C h^(beta-|alpha|) b_h.               (11)

The case tau=1 uses direct integration. Constants do not depend on the number of bins or blocks. Take an even integer J>s. For any dyadic wavelength t, annular Young and the derivative representation of the annular multiplier give

    t^(-s)||Delta_t S_h||_tau
       <= C h^(beta-s) min((t/h)^(J-s),(h/t)^s) b_h.

The minimum has a summable two-sided geometric sequence on logarithmic wavelength ratios. Triangle at each band, then discrete convolution Young in ell^tau, imply

    ||S||_B <= C (sum_h h^((beta-s)tau) b_h^tau)^(1/tau)
              <= C (sum_i h_i^(-(d-1)))^beta (sum_i a_i^p)^(1/p).

The final inequality is finite Holder with weights w_i=h_i^(-(d-1)), since beta-s=-(d-1)beta and beta=1/tau-1/p. This is the heterogeneous budget (10), not a maximum-cutoff bound and not a sum of unweighted per-block norms. It proves the remaining Lebesgue claim.

## 7. Fine-band endpoint without a resonant coarse assertion

For 0<p<=1 we have tau<1. For a single anisotropic tensor A_i and t<=h_i, the derivative representation and convolution of the product Schwartz envelope give

    t^(-s)||Delta_t A_i||_tau <= C a_i h_i^(beta-s) (t/h_i)^(J-s).

For h_i<=t<=1, the absolute annular kernel bound, convolved with the longitudinal Schwartz profile of width h_i and transverse Gaussian envelope of width one, gives

    ||Delta_t A_i||_tau <= C a_i h_i^(1-1/p) t^(1/tau-1).

Indeed the longitudinal convolution has envelope t^(-1)(1+|x-x_i|/t)^(-K) times the longitudinal L_1 envelope mass a_i h_i^(1-1/p); the transverse convolution at t<=1 retains a fixed rapidly decaying envelope. This is a pointwise kernel estimate and does not use Young on L_tau. Thus the normalized bound in this range is C a_i h_i^(beta-s)(t/h_i)^((1/p-1)-(d-1)beta). Both wavelength tails are geometric exactly when gamma<(d-1)s. Take tau powers and sum over i and t<=1, then the weighted Holder inequality from Section 6. This proves the fine-band statement, including p=1. It does not assert a homogeneous H_1 bound.

## 8. Scope and next obligation

This replaces the bounded-global-number parallel-line restriction by bounded transverse neighbor-component size with arbitrarily many components; internal distances can tend to zero independently. A104's integer-slice upper almost-orthogonality is not needed, and neither Hilbert space nor a common transverse lattice is needed. The fixed-dimensional basis in Section 4 is related to A64's bounded parallel family, but Sections 2--3 supply the missing uniformly stable extraction across unboundedly many such blocks. Prior A80 separated-class spatial clusters require full spatial separation; our blocks may extend arbitrarily far and interlace longitudinally. A64 bounded flattening breadth need not hold here: even singleton transverse blocks may have disjoint longitudinal coordinate sets and unbounded induced-matching breadth. The bound is sharp for this class, rather than a universal solution.

Conditional mixed-width consequence: whenever a separate all-p theorem supplies sum_w ||S_w||_p^p <= C||S||_p^p for common-width groups, and each group satisfies the above geometry after its own width normalization with uniform M,D,a, the exact isotropic profile count sums to the corresponding heterogeneous B over widths. A14 then gives the full nonresonant Hardy bound and the p>1,tau<=1 bound. For example a common proper affine flat and log-separated widths have this group stability by A80 transverse Mellin extraction. No claim is made for p>1,tau>1 mixed-width aggregation here, nor for arbitrary full-dimensional cross-width stability.

The unrestricted lattice issue remains: a dense transverse projection can have a single component of unbounded size; the constants in the inverse-heat test and moment basis here depend on M. The next target is a quantitative replacement for bounded neighbor-component size, or an adaptive decomposition with an extraction cost compatible with the sharp n*kappa^(d-1) budget. The analytic proof is not Lean-formalized, no independent review or external novelty decision has yet been obtained, and no original count changes.
