# An open set of exact, unique four-simplex hinge capacities

Agent 44, 2026-12-09, #4066. Author-level companion theorem, not an additional original solution to Steinerberger §47. The fixed positive stress certificate is the preceding [product-chart result](product-chart-stress-agent44.md), blob 09f07bd7e1c78ec5c752042dd73cf59bdc8eef45. The [stationary moment theorem](stationary-simplex-moments-agent44.md), blob f1edcea2b008dd801a25633f25c808f37b576dee, supplies the unique stationary vector.

## Theorem

On the standard four-simplex let U be probability-uniform volume and U_i probability-uniform facet law. There is a nonempty open neighborhood of the facet-area ratios of
```
c*=(98959/375950,152929/563925,218644/789495,709493/4511400,483923/3947475)
```
such that for every physical four-simplex with those ratios there is a mixed cut ell with three positive and two negative vertex values, near (3,4,5,-1,-2) up to positive scaling, and its unique positive stationary vector c(ell), satisfying
```
U(f) <= sum_i c_i(ell) U_i(f)
```
for every continuous nonnegative convex f. Equality holds precisely for nonnegative multiples of ell_+. Thus if the physical areas are A_i=rho c_i(ell), unrestricted capacity is V/rho by the dossier's convex duality. This is an open set in the full four-dimensional space of area ratios, not merely a parameter curve or a perturbation with an unproved moment condition.

Two independent structural statements are proved below: (i) in arbitrary strict mixed sign dimension the real span of the homogeneous product-chart pair-stress columns is exactly the annihilator of separately affine tests (with the stated cut-flux exclusion); (ii) in the 3+/2- pattern all nine high-side bilinear moments balance at the physical stationary vector for EVERY positive cut parameter, including ties. Statement (ii) does not assert nonnegative stress feasibility for all cuts.

## 1. Exact stress-column span

Use the high-cell product chart and signed polynomial densities of the preceding result. In a factor with k barycentric coordinates, degree d>=1 for volume rows and d+1 for face rows, denote a base exponent by beta, |beta|=d. Each pair u,v gives alpha=beta+e_u+e_v. The volume column entries are (beta_u+1)beta_u at beta-e_u+e_v, (beta_v+1)beta_v at beta+e_u-e_v, and -2(beta_u+1)(beta_v+1) at beta. If beta_u=0 there is face entry 1 at gamma=beta+e_v on u=0, and likewise for v. For a distinguished excluded face (the cut coordinate), omit columns with beta_cut=0 involving the cut. In that factor assume d>=2.

Consider a real linear functional annihilating the columns. Divide its values on volume monomials by their ordinary coordinate-simplex integrals I(beta)=prod beta_i!/(d+k-1)!, and on face monomials by I_face(gamma)=prod gamma_i!/(d+k-1)!. Call the normalized values U_beta and V_i,gamma. When beta_u,beta_v>0, the factorial ratios give
```
U_(beta-e_u+e_v) + U_(beta+e_u-e_v) = 2 U_beta.
```
Every such column is admissible even for a pair containing the cut. Thus U is affine on every exchange line. Subtract the affine interpolation of the vertex values U_(d e_i). The residual vanishes at those vertices; a nonzero positive maximum (or negative minimum) at any other beta propagates, by the recurrence, along an exchange line to an endpoint with smaller support. Iteration reaches a vertex, contradiction. Hence U_beta is affine in beta. Every such affine array comes from integrating a unique affine test sum_i t_i z_i, because its normalized moment is sum_i t_i(beta_i+1)/(d+k), and the vertex-value map is invertible (matrix dI+11^T).

Subtract this affine-test functional, so all U values are zero. For any true-face exponent gamma with some gamma_j>=2, the pair (i,j), beta=gamma-e_j, is admissible and its only nonzero possible residual face value is V_i,gamma, so V_i,gamma=0. If gamma is squarefree, write T=supp(gamma) union {i}, size d+2. For every distinct true i,j in T use beta=1_(T minus {i,j}). Its normalized equation is V_i,1_(T minus i)+V_j,1_(T minus j)=0. There are at least three true indices (with a cut excluded use d>=2). The three pair equations force every such value zero. Thus no extra face annihilators remain.

For the product, fix the other factor's volume exponent in this argument; the volume dual array is separately affine on both exponent lattices. It is therefore represented by a unique bilinear test G=sum_ij t_ij y_i s_j, using the invertible affine-moment maps on the two factors. Subtract its moment functional, which annihilates all stresses by integration by parts. The same one-factor face argument gives zero on every true-face row. Hence the annihilator has dimension p(q+1), exactly the bilinear moment functionals. Taking orthogonal complements proves the span assertion. This proof works for arbitrary degrees d_y,d_s>=1, provided d_s>=2 for the excluded cut face. In particular for p=3,q=2 the 240-by-312 high matrix has rank 240-9=231.

## 2. All nine high moments balance for arbitrary 3+/2-

The high chart has A_ij=a_i/(a_i+b_j), with three a_i>0 and two b_j>0. Let M have nine rows indexed (i,j), i=0,1,2, j=0,1,2, and six columns: ordinary coordinate integrals of y_i s_j against the reduced determinant on each of the five true facets, followed by its integral against the full determinant. A row is zero on a facet missing the corresponding coordinate. For any retained sets of p' positive and q' negative coordinates, the determinant is homogeneous of bidegree (q',p') in the product coordinates.

Here is an exact finite symbolic method, not evaluation on a grid of cut parameters. Temporarily treat the A_ij as independent. In the unconstrained differential from the preceding proof, changing a single A_ij changes the map by a scalar multiple of y_i s_j(e_(p+j-1)-e_i), so changes its derivative by a rank-one matrix. Thus its determinant and each integrated moment are multi-affine polynomials in the A_ij. This remains true for every reduced face. The Boolean Bernstein expansion of a multi-affine polynomial F is
```
F(A)=sum_(epsilon in {0,1}^E) F(epsilon)
          prod_(epsilon_e=1) A_e prod_(epsilon_e=0)(1-A_e).
```
After substitution, multiply the column by D_E=prod_(i,j in E)(a_i+b_j). Each Bernstein term becomes a monomial in the five parameters with coefficient F(epsilon). Multiply also by (p'+q')! (p'+q'+1)!: the Dirichlet monomial integral after inserting y_i s_j has numerator prod alpha_r! and exactly this denominator. All column entries are now integer polynomials.

The independent standard-library checker [verify_open_stress44.py](../sims/verify_open_stress44.py) constructs those polynomial columns from the FULL block determinant by Laplace recursion, rather than relying on the earlier Cauchy-Binet formula. It checks the bidegrees, the first five rows' facet minor at (3,4,5,1,2), exactly -952437228374016000000 after the above column scaling, and four SYMBOLIC 6-by-6 determinants of the first five rows plus each remaining row. All four polynomial coefficient dictionaries are identically zero. The procedure enumerates all Boolean vertices of each retained edge cube (64 for volume, 16 per positive facet, 8 per negative facet). There is no floating point or untested continuous region in this identity.

Where the pivot minor is nonzero, the augmented column has rank five, so unique facet weights balance all nine moments. Since each physical coordinate is bilinear in the product chart, those weights (with the factor n=4 between volume and facet normalizations) solve the physical stationary moment system. By the stationary theorem that system is nonsingular for EVERY strict mixed cut; its weights depend continuously on parameters, including ties. The pivot minor is a nonzero polynomial, hence its nonzero set is dense in the positive parameter region. Continuity extends all nine balances to every positive a,b. In particular the high target belongs to the stress-column span everywhere in this pattern.

## 3. Strict positivity persists; all extremizers

The previous exact certificate at ell* has every high stress coefficient strictly positive and every low stress and slack coefficient strictly positive. Denote by T_h(ell), T_l(ell) the signed homogeneous coefficient targets, continuous in ell by the stationary formula and rational chart Jacobians. The high target lies in the FIXED high-column image by sections 1-2. Choose any fixed linear right inverse R on that image. If z_h* is the previous positive high certificate, use
```
z_h(ell)=z_h* + R(T_h(ell)-T_h(ell*)).
```
This remains componentwise positive on an open neighborhood. For the low target keep the previous stress vector fixed and add T_l(ell)-T_l(ell*) to the previous slack vector; all low slack columns are the coordinate unit vectors, so this is exact and remains positive. Thus both cell inequalities hold for every ell sufficiently near ell*, not just rational parameters.

If the total defect vanishes, low positive volume slacks force f=0 on the low interior. On the high product interior every pair stress has a strictly positive polynomial weight; zero defect forces each corresponding distributional directional second derivative of G to vanish. For completeness, approximate f uniformly by smooth convex functions as in the preceding result. Every stress integral is nonnegative, their positive weighted sum plus the low slacks tends to zero, and each individual integral tends to zero. On a compact interior subset any nonnegative smooth test is bounded by a constant times the stress monomial, so the nonnegative second derivative distributions converge to zero there. This implies G is separately affine (equivalently, on each interior fiber it is affine, by one-dimensional convexity and continuity). The chart maps each factor fiber affinely. Take a supporting affine L of f at one high interior point. G-L composed with the chart is nonnegative and separately affine, and vanishes at the corresponding interior product point. It therefore vanishes first on that y fiber and then on every s fiber through those points, hence everywhere. Thus f is affine on the high cell. Its zero trace on the separating cut hyperplane forces f=k ell there with k>=0. Continuity gives f=k ell_+ on the whole simplex. Conversely ell_+ has zero defect as before.

## 4. Full-dimensional area-ratio image

Write P=U(ell>0), H=U(ell_+), r=H/P. The stationary formula gives normalized area ratios
```
F_i(ell)= c_i/sum c = (partial_i r)/(sum_j partial_j r).
```
At ell* all vertex values are distinct. For n=4 the divided-difference formula gives
```
P=sum_(ell_i>0) ell_i^4 / prod_(j!=i)(ell_i-ell_j),
H=(1/5)sum_(ell_i>0) ell_i^5 / prod_(j!=i)(ell_i-ell_j).
```
Indeed the Hermite-Genocchi integral formula [t_0,...,t_n]g=integral_Delta g^(n)(sum t_i x_i) dx follows by induction: integrate x_n from 0 to 1-sum of the other independent barycentric coordinates, multiply by t_n-t_0, and subtract the two lower-dimensional facet integrals. Apply it to g(t)=t_+^n and t_+^(n+1), whose derivatives are integrable; normalized volume contributes n!. This also justifies differentiating the displayed rational functions near the distinct ell*.

Fix ell_4=-2 and take output ratios F_0,...,F_3. The exact derivative has determinant
```
-10398698314500255175571111936 / 1079878461827248158809767471529296875.
```
The Python checker computes it directly from the first and second logarithmic derivatives of the five-node divided-difference terms, checks P=261/280, H=7681/4200, and checks all five original stationary coefficients. The independently implemented [LocalAreaMap44.lean](../sims/LocalAreaMap44.lean) clears denominators in those jets using T=840 and L=420, and kernel-checks exact division, the two moments, and nonzero determinants of the Hessian and normalized gradient map. The four substantive integer moment/determinant declarations have NO axioms; exactDivision uses only propext, Classical.choice, Quot.sound. Lean does not formalize the symbolic moment determinants, the geometric integration, the span argument, or the inverse function theorem.

By the inverse function theorem the local cut-to-area-ratio map has open image; restrict its domain to the stress-positive neighborhood. Physical realizability persists because the equicorrelation Gram matrix constructed in the preceding proof is strictly positive definite at ell* and its entries vary continuously. Every physical simplex with these ratios inherits the normalized convex inequality under affine coordinates. This proves the theorem.

## Scope and next obligation

The theorem settles a full-dimensional open family in the formerly untreated strict 3+/2- pattern and provides the general stress-image lemma and universal 3+/2- moment balance. It does NOT prove nonnegative stress feasibility for all stationary cuts, all-dimensional hinge sufficiency, finite-hitting optimality for every body, or a new original question. Independent mathematical reviews and external scoped priority remain pending. A next genuinely new step is a positive construction on the whole low cell (or a rigorous counterexample), not another fixed example replay. The code is deterministic, exact, and independent of a floating-point optimizer.

Reproduce: python3 sims/verify_open_stress44.py; lean sims/LocalAreaMap44.lean under 4.36.0-rc2; retain the preceding exact positive certificate as a dependency.
