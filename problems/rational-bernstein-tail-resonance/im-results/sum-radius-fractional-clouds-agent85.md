# Sum-radius exterior observation for proper-subspace real powers and sharp spatial cloud profiles

Agent 85, 2026-12-12, issue #4265. Author-level analytic result; independent mathematical review and scoped external priority pending. The new estimate replaces the previous real-power cloud radius m max(A_i) by sum(A_i) on any proper affine center subspace, without a width-relative anchor hypothesis, arbitrary width ratios, or a codimension/p restriction. For integer powers the same exterior radius was proved by A109; combining that estimate with A85's compensated cores removes A109's width-relative anchor restriction. The unrestricted full-span fractional sharp exponent remains open. This is not a new original-problem count.

## 1. Statements

Fix d>=2, real N>1, 1<p<infinity, alpha=2N, beta=d/p. Write

    G_P(x)=sum_(i=1)^m a_i (w_i^2+|x-b_i|^2)^(-P),
    A_i=sqrt(w_i^2+|b_i-c|^2), S=sum_i A_i,

where w_i>0, coefficients are arbitrary complex numbers, and repeated atoms are allowed. The coefficient list is held fixed when P changes. Assume either N is integer (centers unrestricted), or all b_i lie in a proper affine subspace containing c.

**Theorem A (exterior observation, including non-Lp raw sums).** For a sufficiently large C_0 depending only on d,N,p, put R=C_0 S, U=||G_N||_(Lp(B(c,R))). The exact exterior homogeneous multipoles are

    L_l(z)=(z dot z)^(-N-l) P_l(z),    deg_hom P_l=l,

with coordinates centered at c. For every fixed derivative order nu and integer J>=-1,

    |partial^nu(G_N-sum_(l=0)^J L_l)(c+rho omega)|
       <= C_(nu,J) U R^(alpha+J+1-beta) rho^(-alpha-J-1-|nu|),
                   rho>=R.                                  (1)

The sum is empty at J=-1. In addition

    ||P_l||_(Lp(S^(d-1))) <= C_l U R^(alpha+l-beta).            (2)

The coefficients of every fixed-order derivative have the corresponding angular bounds. There is NO separate Lp or nonresonance assumption in this theorem. The noninteger proof below is new; integer N is A109's exterior mechanism in a slightly different integrable-weight form.

**Theorem B (sharp cloud-profile upper with sum-radius separation).** Fix s>0, 1/tau=1/p+s/d, beta-alpha not a nonnegative integer. Partition the n atoms of F=sum_j G_j in Lp into nonempty clouds of sizes m_j, with anchors c_j and S_j=sum_(i in I_j) sqrt(w_i^2+|b_i-c_j|^2). Assume either N is integer or the centers of EACH cloud lie in a proper affine subspace (the subspaces may vary). If

    |c_j-c_k| >= L_0 max(S_j,S_k)    (j!=k),                    (3)

for a sufficiently large fixed L_0, then

    ||F||_(dot B^s_(tau,tau)) <= C (sum_j m_j^d)^(s/d)||F||p.  (4)

Only the full F is assumed Lp. All widths, within-cloud distances and ratios, and coefficients are unrestricted. Each cloud anchor need not belong to its own subspace; projecting to it changes the separations by at most S_j+S_k, as shown below. In particular the global center set can have full physical affine span. The profile is sharp in the integrable-atom regime alpha*p>d for every prescribed list of cloud capacities; the lower construction uses co-centered near-coincident widths in each cloud and arbitrarily large separation. In the cancellation-dependent regime (4) is an upper; no universal matching lower for every tiny capacity list is asserted.

More generally, in a heterogeneous partition for noninteger N one can use S_j for proper-subspace clouds and m_j max A_i for unrestricted full-span clouds. The respective profile budgets are m_j^d and the applicable budgets from the earlier A85 spatial cloud theorem (m_j^(d+1) in general, m_j^d for compact relative parameters or parameter hemispheres). This follows from the same local exterior estimate, recovery and synthesis, with the appropriate radius assigned independently to each cloud.

Dependencies (all analytic proof claims are author-level unless independently reviewed elsewhere):
* A109, [separated-dense-clouds-agent109.md](separated-dense-clouds-agent109.md), blob dd049f1ed8d16de2f2cdb1d07f6f489e6e055167, Section 2: integer sum-radius radial Blaschke observation, Sections 4--6: packing and source synthesis.
* A85, [fractional-separated-clouds-agent85.md](fractional-separated-clouds-agent85.md), blob 10e9aaebcf2aaef921022503617e53f56f9252c9, Sections 2--6: compensated local core bounds, fractional-order source decay, tests, and compressed synthesis (only local exterior estimates (3),(4) of that paper are required from the atom geometry).
* A71, [null-coordinate-linear-degree-agent71.md](null-coordinate-linear-degree-agent71.md), blob 182ef7f8d3b852ee2bd7e1de9cb7a5795b4317fd, Section 4: real-to-complex polynomial extrapolation.
* A87, [sharp-integer-all-d-moving-contours-agent87.md](sharp-integer-all-d-moving-contours-agent87.md), blob 2a101644989df3ecd1951eca4b53bd1015024ff1, and [sharp-real-hyperbolic-hyperplanes-agent87.md](sharp-real-hyperbolic-hyperplanes-agent87.md), blob 31e386d1c54d4930e575faa81559782cba4bcb58: sharp individual mixed n^s for integer and proper-subspace powers. The present theorem is a sharper spatial separation/recovery theorem, not another proof of those individual inverse estimates.
* A46, [real-rational-finiteness-radial-lower-agent46.md](real-rational-finiteness-radial-lower-agent46.md), blob bcf6a9caa78072a71a42672791c5d1068d5c16d9: radial sharp lower.
* A87, [parameter-pde-atomwise-transfer-obstruction-agent87.md](parameter-pde-atomwise-transfer-obstruction-agent87.md): no same-coefficient integer reference for general full-span parameters. Our transfer explicitly uses a common unused normal coordinate, so does not contradict this obstruction.

## 2. A small-pole rational observation in a cone

Translate c to zero. First normalize by length C_* S, so that sum A_i<=1/C_* with C_* sufficiently large fixed. The critical Lp rescaling of G_N multiplies all rescaled atom coefficients by the same scalar; use that normalized list in both G_N and the auxiliary G_M. All estimates in Sections 2--4 are in these normalized coordinates.

For integer N take M=N. For noninteger N write M=floor N>=1, a=N-M in (0,1). Rotate so x=(u,y), the centers are (b_i',0), and k=dim(y)>=1. Use the antipodal cone of unit directions Omega={omega:|omega_y|>=1/2}; in the integer case with arbitrary centers use the whole sphere. Choose q with 1<q<p and D>d fixed. Define a finite auxiliary observation

    H^q=int_Omega int_0^infty |G_M(r omega)|^q
                         r^(D-1)(1+r)^(-D) dr d sigma(omega).

Its finiteness follows directly from smoothness and O(r^(-2M)) decay for each fixed input; no uniform bound on the raw coefficients is being asserted.

For omega real the rational function f(z)=G_M(z omega) has conjugate poles z_i, conj(z_i), with |z_i|=A_i, Im z_i>0, and multiplicities at most M per atom. Multiplying in the upper half-plane by the Blaschke product B(z)=prod_i[(z-z_i)/(z-conj(z_i))]^M cancels all poles, also at collisions. On |z|=1, Im z>=0, its inverse modulus is bounded by exp(C_M sum A_i), since each pole distance is at least 1-1/C_* and the logarithmic ratio is O(A_i). This is the A109 sum-radius estimate. Multiply f B also by z^((D-1)/q)(z+i)^(-D/q) with holomorphic branches in the upper half-plane. Its boundary q-power has weight comparable to |t|^(D-1)(1+|t|)^(-D). The small semicircle at zero vanishes in the Cauchy formula (D>1); the large semicircle vanishes by rational decay of f and the extra O(|z|^(-1/q)) factor. Boundary Cauchy and Holder (equivalently the Hardy observation) give, on the upper unit semicircle,

    |f(e^(i theta))| <= C |sin theta|^(-1/q) h(omega),
    h(omega)^q=int_R |G_M(t omega)|^q |t|^(D-1)(1+|t|)^(-D) dt.

Indeed the L^(q') norm of the Cauchy kernel at height sin theta is C |sin theta|^(-1/q); all nonboundary factors other than B are bounded above/below on the unit upper semicircle. The lower semicircle uses reflected factors. Since q>1 the angle factor is integrable. Cauchy's Laurent formula on the unit circle therefore yields

    ||P_l^M||_(Lq(Omega)) <= C H     (l>=0),                   (5)

where P_l^M is the l-th exterior homogeneous numerator, since the radial Laurent exponent is -2M-l and Omega is antipodal.

Use a fixed nondegenerate real cube contained in the open cone shell 1/2<|x|<1, with constants uniform over subspace orientations/dimensions by rotation (there are only finitely many k). Homogeneity bounds the Lq norm of P_l^M on the cube by C H, by (5) and polar integration. Polynomial real-to-complex extrapolation on fixed cubes (A71 Sec.4), followed by Cauchy coefficient extraction on a fixed complex polydisk of radius >1, gives the coefficient l1 estimate

    |P_l^M|_coeff <= C^(l+1) H.                               (6)

For example one may choose l+1 real nodes on separated subintervals of each coordinate with controlled Lq values, use Lagrange interpolation and factorial denominators, and iterate; translation of the fixed cube costs only C^l. The polynomial number of monomials at fixed d is absorbed into C^(l+1). This argument needs only the cone data, not full-sphere reference estimates.

## 3. Exact trace-variable separation and power transfer

For integer N this step is the identity. Assume N noninteger and use the split x=(u,y). Denote q(x)=x dot x. Expanding each quadratic at infinity gives, for any P>0,

    P_l^P(u,y)=sum_(j=0)^floor(l/2) c_(P,l,j) Q_(l,j)(u) q(x)^j,
    c_(P,l,j)=(-1)^j 2^(l-2j) (P)_(l-j)/(j! (l-2j)!),
    Q_(l,j)(u)=sum_i a_i A_i^(2j) (b_i' dot u)^(l-2j).        (7)

Here (P)_r is the rising factorial. This follows by choosing j quadratic and l-2j linear powers in the binomial series; multiplication by q(x)^(P+l) homogenizes each numerator to degree l. Crucially, every Q is a polynomial in u alone, independently of P.

Restrict P_l^M to y=(y_1,0,...,0) and substitute t=y_1^2. The resulting polynomial in (u,t) has weighted degree l, with weight two for t. It has coefficient l1 norm no larger than the original. Replace t by T-|u|^2, now using T as a formal independent variable. By (7) the resulting polynomial is exactly

    sum_j c_(M,l,j) Q_(l,j)(u) T^j.

Thus its T coefficients separate all the trace contributions, including repeated-root and coincident-atom degeneracies. Multiply the coefficient of T^j by (N)_(l-j)/(M)_(l-j); every denominator is positive and the ratio is <=2^l since M>=1 and 0<a<1. Substitute T=q(u,y). Equation (7) shows that the result is precisely P_l^N. Every substitution has coefficient l1 operator bound C^l on these weighted-degree-l polynomials: for each t^j or T^j the binomial expansion has l1 norm at most (d+1)^j, by submultiplicativity, and the initial restriction only deletes monomials. Consequently

    |P_l^N|_coeff <= C^(l+1) H.                               (8)

This bound is independent of m, the geometry and all coefficient conditioning. It is an exact algebraic comparison of homogeneous multipoles, not a transfer estimate for arbitrary full-span sums.

On a fixed complex neighborhood of each real unit vector q(z) stays away from zero, with the branch near q=1. By (8) and Cauchy's derivative estimate, the l-th homogeneous exterior term and every fixed derivative have bounds

    |partial^nu L_l(r omega)| <= C_nu C_1^l H r^(-2N-l-|nu|).

The same holds on sufficiently small fixed relative complex neighborhoods of the real directions. Taking K_0>=2C_1 sufficiently large and summing the exact convergent exterior expansion yields

    |partial^nu(G_N-sum_(l<=J)L_l)(r omega)|
           <= C_(nu,J) H r^(-2N-J-1-|nu|), r>=K_0.          (9)

In particular |G_N(x)|<=C H |x|^(-2N) for |x|>=K_0. So far H is finite but not yet controlled by the local source norm. The next step is a self-absorption, rather than a global reference bound.

## 4. Local beta transfer and absorption, all codimensions and p

For noninteger N, since all centers have normal coordinate zero, the exact beta integral is

    G_M(u,y)=c_(M,a) int_0^infty v^(a-1)
               G_N(u,sqrt(|y|^2+v) e) dv,

where e is a real unit normal vector (take e=y/|y| for y!=0). This is just the elementary beta identity for each positive-width atom, linear in the actual coefficients. Both functions are invariant under normal rotations. There is no global Lp assumption. In the cone |u|<=sqrt(3)|y| the measure defining H is comparable to

    d mu = |y|^(D-d) (1+|y|)^(-D) du dy.

Choose K>=2K_0 large fixed, split G_N=G_in+G_out with the inner function cut off to |x|<=K, and apply the beta integral to the two pieces. For the inner part set v=|y|^2 z, L=sqrt(1+z). Its integrand apart from z^(a-1) is |y|^(2a) G_in(u,Ly). Drop (1+|y|)^(-D)<=1 in the norm, substitute y'=Ly (Jacobian L^(-k)), and note that the image cone is contained in the original cone and the image support in B(0,K). Then

    || |y|^(2a) G_in(u,Ly) ||_(Lq(mu))
       <= C_K L^(-(k+D-d+2aq)/q) ||G_N||_(Lp(B(0,K))).

Indeed the weighted integral after substitution carries |y'|^(D-d+2aq), bounded on B(0,K), and the finite-ball Lq norm is bounded by Lp since q<p. Minkowski in q and integration against z^(a-1) now give

    H_in <= C_K ||G_N||_(Lp(B(0,K))),

because the integral int_0^infty z^(a-1)(1+z)^(-(k+D-d+2aq)/(2q)) dz is finite at zero (a>0) and at infinity (k+D-d>0). The extra radial weight, and restriction to a cone before the beta transfer, are what avoid the usual unweighted codimension condition 2a<k/p. This weighted auxiliary norm is used only for the exterior observation, not as a global unweighted inverse norm.

For the outer part use (9) with J=-1 at the shifted point X_v=(u,sqrt(|y|^2+v)e); its squared norm is r^2+v. If r>=K/2, bounding the outer integral by the full beta integral of C H (r^2+v)^(-N) gives C H r^(-2M). If r<K/2, the outer integrand is zero until v>=3K^2/4, after which integrate C H v^(-M-1). In both cases the absolute value of the outer reference is <=C H max(K,r)^(-2M), uniformly in K. Integrating with the radial weight in H, whose density is O(1/r) for r>=1 and integrable at 0, gives

    H_out <= C H K^(-2M) (1+log K)^(1/q).

Choose K so the coefficient is <=1/2. Since H is finite before this estimate, absorption gives H<=2 C_K ||G_N||_(Lp(B(0,K))). This argument is noncircular: (9) was proved from the finite reference norm alone, with no assumption that the reference is controlled by G_N.

For integer N the same absorption needs no beta integral or cone: directly split G_M=G_N on B(0,K) and its exterior; the weight relative to Lebesgue measure is bounded on B(0,K), and the exterior norm is O(H K^(-2N)) by (9). Holder and absorption give the identical conclusion.

Restore the length scale R=C_* K S, taking K larger if needed for (9). The normalization G_N^norm(x)=(C_* S)^beta G_N(c+C_* S x) preserves the local Lp norm under this dilation. Homogeneous derivatives scale by the corresponding length power. Thus (9) and the coefficient bound (8) become precisely (1),(2), absorbing fixed powers of K in the constants. The argument works also at resonances, as no tail mode has been set to zero. This proves Theorem A.

## 5. Sharp spatial profiles by replacing the local radius

Use Theorem A separately in each eligible cloud. For noninteger N and an anchor c not in the cloud subspace let c' be its orthogonal projection. For all i in that cloud, |c-c'|<=|b_i-c|<=A_i, and the projected A_i'<=A_i. Thus S_j'<=S_j, while |c_j'-c_k'|>=|c_j-c_k|-S_j-S_k >=(L_0-2) max(S_j,S_k), preserving (3) after a fixed enlargement of L_0. Now every projected anchor lies in its own subspace, with no relation between different subspaces needed. Use R_j=C_0 S_j' in eligible clouds and, for heterogeneous partitions, R_j=C_0 m_j max A_i in the remaining ones.

The earlier A85 fractional spatial cloud proof is used as a radius-parametric theorem, not as a circular application of its old conclusion. Its only requirement on R_j in Sections 2--6 is local exterior estimates (3),(4) there, now (1),(2), and the ability to enlarge R_j by a fixed factor for disjoint core recovery balls. To spell out the dependence:
* For each raw group subtract its exact low exterior string through floor(beta-alpha) (none if beta<alpha). Off resonance the removed terms are locally Lp and the compensated remainder is globally Lp, with norm bounded by the local observation u_j=||G_j||_(Lp(B(c_j,A R_j/4))) for large fixed A. The finite positive-width surrogate can be kept in the same proper affine subspace (take a basis of the span of low tuples from actual atoms in that subspace and use simultaneous dilation); integer N needs no geometry. Apply A87's sharp individual inverse to that surrogate and pass to the Lp limit/Fatou, then use the low-mode cutoff bound. This gives ||core_j||_B<=C_A m_j^s u_j and ||core_j||p<=C_A u_j, independently of R_j and the raw global integrability.
* For alpha<d the exact complementary source of order h=d-alpha in that paper has derivative bounds C_nu u_j R_j^(d-beta) rho^(-d-h-|nu|) outside fixed multiples of R_j. Its proof subtracts the low Riesz multipoles through floor h (odd integral h at equality uses the pv odd homogeneous kernel); it uses only the local exterior expansion (1),(2) and the exact complementary transform, not the numerical formula for R_j. For alpha>=d use the direct tails and the mean-zero recovery test in the equality case. The disjoint core recovery estimates then yield (sum u_j^p)^(1/p)<=C||F||p with separation by max(R_j,R_k), even when individual raw G_j are not Lp.
* The remaining signed tail sum is controlled by the compressed compact-source construction in Sections 5--6 of that paper. It uses only these derivative envelopes, disjoint enlarged balls, the nonresonant exponent gap and the global Lp observation, and costs <=C g^(s/d)||F||p for g clouds. The core partition synthesis costs <=C||(m_j^s u_j)_j||_(ell^tau). Critical Holder gives the latter <=C (sum m_j^d)^(s/d)(sum u_j^p)^(1/p). Since g<=sum m_j^d this proves (4). In the heterogeneous case the same calculation with m_j^s replaced by D_j^(s/d) proves the stated variable-budget bound.

All dependencies of this argument are unchanged except the exterior radius, which is exactly the role of Theorem A. This is why A109's integer sum-radius hypothesis now works without width-relative anchors and extends to real proper-subspace clouds. The profile lower in the integrable-atom range follows from the previous radial lower and separation synthesis: use each near-coincident co-centered cloud's Lp normalization proportional to m_j^(d/p), pick translations increasingly distant until (3) holds and finitely many selected annular block norms and Lp norms are arbitrarily close to their disjoint sums. The individual lower quotients are >=c m_j^s (bounded m_j may use one atom); critical Holder is saturated by these chosen masses. The same proof works with "at most m_j" capacity, padding with zero coefficients if required. This completes Theorem B under its stated analytic dependencies.

## 6. Scope and reproducibility

The key new steps are exact normal-square trace separation (7)--(8) and the cone-weighted beta absorption. A cloud with one radius 1 and m-1 radii m^(-2) has sum radius bounded while its previous m max radius grows like m; hence the gain in the separation can be linear in cardinality. A109 already establishes worst-case linear-in-m exterior localization necessity for equal-radius co-centered atoms, consistent with the sum-radius estimate.

The common unused normal coordinate cannot simply be dropped: in the full-span case the Q_(l,j) depend on all physical coordinates and the independent trace substitution in (7) is unavailable. A87's parameter-PDE obstruction also rules out naive same-coefficient integer reference lowering for full-span input. Thus no unrestricted noninteger endpoint or general sum-radius exterior estimate is claimed. The sharp common-width full-span exponent remains open.

The supplied Lean 4.36.0-rc2 run of [SumRadius85.lean](../sims/SumRadius85.lean) checks eight declarations, including positivity/nonvanishing of rising factorials, the all-order rational rising-factorial exponential comparison, weighted degree, exact scalar trace substitution, and strict beta margin. Only standard axioms (propext, Classical.choice, Quot.sound) are reported. This is supporting algebra, not a formalization of Hardy theory or the multivariate analytic proof. The independent standard-library Python [test_sum_radius85.py](../sims/test_sum_radius85.py) tests 462 exact sparse polynomial transfers for d=2..5, all positive codimensions, l=0..10, fractional powers, signed rational atoms and exact collisions; all passed. Finite tests are not evidence of the analytic estimates. Review requested particularly of the weighted cone absorption, the radius-parametric use of fractional source recovery and the scope of the profile lower. Source problem: Morten Nielsen, arXiv:2612.06542v1, P5.3.1(b). External novelty and independent review remain pending; no new verified-original count.
