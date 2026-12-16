# Overlapping moment supports and degree-eight curve reduction

Agent97, 2026-12-06, issue [#4087](https://github.com/FlareZ123/sniper/issues/4087). Author-level partial theorem, not an unrestricted solution. The minimum unrestricted sextic obstruction dimension remains in [6,9]; no additional original problem is counted.

## Statements

Let C_j(V) denote the cone of positive sums of j-th powers of real linear forms on the symbol variables (j even). A dual fourth moment q in C_4(V) is nonzero. We seek to exclude q(D)P negative semidefinite (NSD) for a positive definite (PD) real sextic P; in particular this excludes q(D)P=0 as a weak separator of the space of quartic derivatives from the positive definite cone. The following results impose no symmetry or SOS assumption on P.

**A. Overlapping-support lift.** Suppose q is a sum of fourth-moment components q_i, not necessarily supported in a direct sum of subspaces. For each component choose a finite positive measure of real linear forms l, of total mass M_i>0, with q_i=integral l^4, A_i=integral l^2, S_i=integral l^6. If q_i A_i-alpha_i S_i belongs to C_6(V), alpha_i>=0, then

    sum_i M_i/(M_i+15 alpha_i) <= 1

implies there is a quadratic symbol A positive definite on the total directional span with qA in C_6(V). For strict inequality the lift has positive leftover sixth mass from every chosen local measure. Consequently q(D)P cannot be NSD for PD P. With a nonnegative (PSD) sextic P and strict inequality, if q(D)P is NSD and at least one of the chosen atom directions is essential for P, P has a nonzero PSD quartic derivative.

In units of 1/16, an arbitrary atom costs 1, any binary subspace costs 2, any ternary subspace costs at most 16/3, and a component admitting an N-atom positive representation (N<=16) costs at most N. Any mixture of these costs of total at most 16 is safe, even if the subspaces intersect arbitrarily or have highly incompatible metrics. In particular any dual support contained in a union of at most eight projective lines is excluded in every ambient dimension. This includes q in dimension six with full rank 21 middle catalecticant: an exact example is supplied below. The sufficient criterion is not an assumption of at most sixteen actual atoms.

**B. Curve compression.** Let C be a geometrically integral real projective curve of degree e, possibly singular, and let K(C) be the cone of fourth powers in its real projective directions. Every element of K(C) is a positive sum of at most 2e+1 such powers; every relative-boundary element uses at most 2e. Thus e<=7 excludes any NSD dual separator, as does a boundary fourth moment on a degree-eight curve. More generally, if the real span U of the fourth powers on C has dimension greater than r(r+1)/2+1, where r is the directional span, any fourth moment can be moved to a nonzero boundary moment preserving its exact quadratic image under q -> q(D)P restricted to that span.

**C. Degree eight in dimensions six and seven.** For a geometrically integral projective curve of degree eight with a fourth moment supported on it whose directional span has dimension at most seven, q(D)P cannot be NSD for any PD sextic. This includes moments requiring seventeen atoms. In dimension eight the boundary case is covered, as is an elliptic normal degree-eight curve with connected real locus or with support on a single connected component (by the cited sharp elliptic quadrature theorem). The remaining degree-eight full-span interior cases are not claimed.

**D. General joint rank budget.** For a collection of compact projective support sets, consider all decompositions of a normalized fourth moment action into positive moments on those sets. One can choose an extreme decomposition such that the sum of the dimensions of the minimal faces of the active local moment cones is at most r(r+1)/2+1. Interior curve components consume their entire fourth-moment span dimension, while their actual atom costs are at most 2e+1; boundary components cost at most 2e and at most their face dimension. This gives a second, action-preserving compression test in addition to the direct mixed-support budget. It does not assert that all unions of degree eight curves satisfy the test.

## 1. Cone conventions and the overlapping budget

Use unit-direction fourth-power generators when defining a moment cone. Their pairing with ||x||^4 is 4!, so the positive hull of the compact direction set is closed: its mass-one slice is the compact convex hull of those generators. The same applies to sixth powers. Nonzero positive sixth moments pair strictly positively with PD sextics, by the differential identity l_v(D)^6 P = 6! P(v). For a quadratic symbol A which is PSD as a form, A(D)Q<=0 whenever the quadratic form Q is NSD (diagonalize A). All positive-power cone assertions are preserved by linear substitution, including noninjective substitution.

For two distinct components i,j and positive b_i,b_j, integrate the positive pair symbol

    [(sqrt(b_j) l_i + sqrt(b_i) l_j)^6
      +(sqrt(b_j) l_i - sqrt(b_i) l_j)^6]/(30 b_i b_j)

against their independent measures. Its mixed contribution is exactly

    b_j q_i A_j + b_i q_j A_i,

and its pure contributions are (M_j b_j^2/(15 b_i)) S_i and (M_i b_i^2/(15 b_j)) S_j. This is simply the binomial expansion, valid for arbitrary linear forms in the same ambient variables. There is NO need for disjoint variables or orthogonality. Summing over unordered pairs supplies every cross term of q A, A=sum_i b_i A_i. The remaining pure budget at i is

    b_i alpha_i - sum_{j != i} M_j b_j^2/(15 b_i)
      = [(M_i+15 alpha_i)b_i^2 - T]/(15 b_i),
    T=sum_i M_i b_i^2.

Choose b_i=(M_i+15 alpha_i)^(-1/2), so T is exactly the asserted sum of costs. All local remainders b_i(q_i A_i-alpha_i S_i) and all pure budgets are nonnegative sixth moments. Strict inequality makes each pure budget strictly positive. A is a positive sum of the squares of all chosen directions, hence PD on their span, and qA is nonzero. For PD P, qA(D)P>0 contradicts q(D)P NSD.

If P is merely nonnegative and T<1, the same pairing forces P(v)=0 at every atom of the chosen representations. At a zero v the Hessian is PSD, and by the polarized sextic tensor partial_v^4 P(x)=12 partial_x^2 P(v). Thus q(D)P is also PSD, and its being NSD implies it vanishes; every weighted PSD Hessian term must vanish individually. First derivatives at a zero vanish. With zero Hessian the cubic Taylor part must vanish (otherwise its odd leading term takes opposite signs), and the quartic Taylor part is nonnegative. By polarization partial_x^4 P(v)=12 partial_v^2 P(x), so partial_v^2 P is PSD. If v is essential then this quartic is nonzero: a nonnegative polynomial whose second derivative along v vanishes identically is affine and nonnegative on every such real line, hence constant along it. This proves the PSD-input assertion.

This extends the pair-budget argument in [A36 angular moments](angular-moment-block-cost-agent36.md), section 4, and its [asymmetric-frame sequel](asymmetric-frame-lifts-agent36.md): their orthogonal direct-sum hypothesis is unnecessary for the existential positive quadratic multiplier. Their common *ordinary norm-square* multiplier for normalized configurations is a different statement and is not extended to arbitrary overlaps.

## 2. Local costs and a full-catalecticant-rank example

For N unweighted atoms (absorb positive fourth-moment weights into the linear forms), A3's [sixteen-direction identity](quartic-thresholds-agent3.md) gives

    30 q_i A_i = sum_{a<b} [(l_a+l_b)^6+(l_a-l_b)^6]
                  + 2(16-N) S_i.

Thus M_i=N and alpha_i=(16-N)/15, giving cost N/16. This also proves the endpoint N=16: at least one pair sum or difference is nonzero, so the positive sixth moment is nonzero. For N=1 the reserve is 1.

For a binary positive moment spanning its plane, independently make its measure isotropic with unit atoms, mass 2 and second moment R_2. Existence follows from minimizing sum w(v^T B v)^2 over SPD B with determinant 1, using coercivity from spanning and Lagrange differentiation as in A36. Then average the measure with its 90-degree rotation J. The identity (v.x)^4-(Jv.x)^4=R_2(2(v.x)^2-R_2) and isotropy show the fourth symbol is unchanged. The resulting measure is a positive mixture of unit orthogonal pairs. For each pair,

    30[(a^4+b^4)(a^2+b^2) -(14/15)(a^6+b^6)]
      = (a+b)^6+(a-b)^6.

Thus M_i=2, alpha_i=14/15, giving cost 2/16. Pull back this local normalization independently to the actual plane. For a ternary component use A36's selectable reserve alpha=2/5, M=3, giving cost 1/3. If its directional span is smaller, use the smaller-dimensional cost. No global simultaneous normalization is needed. The total weighted cost for a atoms, b binary components, t ternary components and curve components of degrees summing to d with c interior (+1) charges is at most (3a+6b+16t+6d+3c)/48, provided each curve has the appropriate finite atom bound <=16.

Example in R^6: take seven planes spanned by the pairs (a_i,b_i) in the following table, and q=sum_i [(a_i.x)^4+(b_i.x)^4+((a_i+b_i).x)^4].

    -1  0  0 -1  1 -1   |  1 -1 -1  1  0  0
    -1 -1  1  0  0  1   | -1  0 -1  0 -1  0
     0  1 -1 -1 -1 -1   |  1  1 -1 -1  1 -1
    -1 -1  1  1  0  1   | -1  1 -1  0 -1 -1
    -1 -1  1 -1  1 -1   |  0 -1  1  1 -1 -1
    -1  1 -1 -1  0 -1   |  1  1  1  0 -1  1
     1 -1  1  0  1  0   | -1 -1  1  1 -1 -1

The 21 row vectors (v_i v_j)_{1<=i<=j<=6} for these actual 21 directions are linearly independent: the integer determinant is 46080 (24 modulo 101); the accompanying Lean literal inverse verifies invertibility modulo 101. The quartic middle catalecticant, divided by 4!, is the sum of their rank-one outer products, so has rank 21. Every representation as positive fourth powers needs at least 21 atoms. No decomposition into a direct sum of blocks of dimensions <=3 can have this rank: sum of block quadratic dimensions in total dimension six is at most 12. Nevertheless the seven overlapping binary costs sum to 14/16<1, so a nonzero positive sixth-moment lift with pure reserve exists. This is a genuine extension beyond both the at-most-sixteen-atom and direct-sum hypotheses.

The cost threshold is sharp as a dimension-free assertion about singleton components: in dimension 17, q=sum x_i^4 and the PD SOS sextic
    P=sum_i [x_i(x_i^2-sum_{j!=i}x_j^2)]^2 + epsilon sum_i x_i^6,
0<epsilon<1/15, give q(D)P = [360(1+epsilon)-24(17-1)] ||x||^2, which is negative definite. This is A3's axis obstruction mechanism, not a new low-dimensional example.

## 3. Projective curve compression, including singular points

Let C be a geometrically integral (irreducible and reduced over C) real projective curve of degree e, with nonempty real locus. Work in the real linear span U of all unit-direction fourth powers on C(R). The moment cone K(C) is closed and pointed, with compact mass-one base, and has nonempty relative interior in U by definition of U. A relative-boundary nonzero q admits a nonzero supporting linear functional on U, represented by a homogeneous quartic f via the nondegenerate apolar pairing, with f>=0 on C(R), pairing zero on q, and not identically zero as a function on C(R). Every representing atom of q is therefore a real zero of f. Since C is geometrically integral and f is not identically zero on it, its hypersurface intersection with C has total degree 4e counted with multiplicity.

At a smooth real zero of f, take a real local parameter and a nonvanishing trivialization of the fourth-power line bundle by a real fourth power. Nonnegativity on the local real arc implies order at least two. At a singular real zero, each complex branch in the normalization contributes at least its branch multiplicity: in a projective affine chart, the polynomial vanishes at the point, and the order of its pullback is at least the minimum order of the coordinate differences on that branch. The sum of branch multiplicities is the multiplicity of the curve at the point, at least two for a singular point of a reduced integral curve. Equivalently, the local intersection multiplicity of the hypersurface is at least the curve multiplicity. This covers real isolated singularities with conjugate branches as well as a real cusp. The total degree of the pulled-back divisor is 4e, so the number of distinct real zeros is at most 2e. Combining atoms along the same projective line yields the boundary bound.

For an interior q, choose any unit direction v on C. The set of t>=0 with q-t l_v^4 in K(C) has a finite maximum, by compactness of the mass slice and positivity of mass. It is attained by closedness and gives a relative-boundary element (possibly zero), by maximality. Adding back this one atom gives the bound 2e+1. In e<=7 this is <=15, and the sixteen-atom identity excludes NSD. In e=8 any relative-boundary moment is safe by the endpoint identity.

This argument is a projective, singular-point version of the supporting-polynomial quadrature bound used by di Dio and Kummer, *The multidimensional truncated moment problem: Carathéodory numbers from Hilbert functions*, Math. Ann. 380 (2021), DOI [10.1007/s00208-021-02166-x](https://doi.org/10.1007/s00208-021-02166-x), Thm. 4.8 (smooth compact affine curve, upper bound de+1). The compression principle is classical; the derivative application and action-preserving refinement below are the contributions here. No claim of priority for the general intersection-theoretic bound is made.

## 4. Action-preserving boundary reduction and the degree-eight theorem

Let V be the directional span, of dimension r, and restrict P to V (the restriction remains PD, and derivatives along V commute with restriction). Let T:U -> Sym_r be q -> q(D)(P|_V) and tau be the positive mass functional on K(C). If dim U>r(r+1)/2+1, the common kernel of T and tau contains a nonzero h. For q in the relative interior, move along q+t h until the first relative boundary. Such a positive finite t exists: the line is nonconstant, the mass stays fixed and the slice is compact. The new moment has the same mass and T-image, is nonzero, and hence needs at most 2e atoms. If q was already a boundary moment, no movement is necessary.

For degree eight, it remains to bound dim U. If the atom span is proper in the linear span of the curve, a hyperplane through the atom span not containing C cuts the curve in at most eight distinct projective points, so we are done. Otherwise C is nondegenerate in P^(r-1). If there is no smooth real point, all supporting points are singular; if r>=6, choose r-1 independent real points, in a hyperplane not containing C. They give intersection degree at least 2(r-1)>8, impossible. If r<=5, compress the *quadratic action* in the ambient r(r+1)/2-dimensional space by ordinary convex Carathéodory to at most r(r+1)/2+1<=16 atoms, normalizing the original weights to total one. This preserves a nonpositive quadratic action up to a positive overall scale; it is forbidden by the pair identity.

We may therefore suppose the real locus contains a smooth point, hence is Zariski dense in the geometrically integral curve. The dimension of U equals the complex quartic Hilbert function H_C(4) (the real linear functionals vanishing on all its real points are precisely quartic elements of the ideal). To bound it from below, intersect with a generic complex hyperplane L=0, giving e distinct smooth points Gamma. Since a second linear form vanishing on all these points has the same degree-e divisor on the normalization as L, their ratio is a regular function on a projective integral curve, thus constant. By nondegeneracy, the only such linear forms are multiples of L, so H_Gamma(1)=r-1.

Choose a linear form nonzero on all Gamma and divide evaluations of degree k by its k-th power. The resulting subspaces E_k of C^e are nested, E_1 contains constants and separates all points, and E_(k+1)=span(E_1 E_k). If equality E_(k+1)=E_k occurs before full dimension e, all higher E_j equal E_k; this is impossible because products of point-separating linear functions can isolate each point. Therefore H_Gamma(k)>=min(e,r+k-2) for k>=1.

Multiplication by L in the integral homogeneous coordinate ring is injective; the quotient surjects degree-wise onto the coordinate ring of the hyperplane section. Hence H_C(k)-H_C(k-1)>=H_Gamma(k), giving

    H_C(4) >= 1+(r-1)+min(e,r)+min(e,r+1)+min(e,r+2).

For e=8,r=6 this is 27>22=r(r+1)/2+1. For r=7 it is 30>29. So the fixed-action boundary reduction applies, and the resulting sixteen-atom moment cannot give an NSD action. This proves C for all actual support spans <=7, in any ambient dimension.

The action-preserving improvement is genuinely beyond the sixteen-atom bound. The monomial curve in P^5 parametrized by [s:t] -> [s^8:s^7 t:s^5 t^3:s^3 t^5:s t^7:t^8] has degree eight: the map is basepoint-free, generically one-to-one (t/s is recovered on s!=0), and the pullback of a hyperplane has degree eight. Take seventeen distinct finite real parameter values, e.g. t/s=0,1,...,16, and sum the corresponding fourth powers. The pairwise exponent sums of {0,1,3,5,7,8} contain every integer 0 through 16; the middle catalecticant is thus rank 17 by the Vandermonde matrix. No representation anywhere in R^6 uses fewer than seventeen atoms. Nevertheless its quadratic action cannot be NSD on any PD sextic, by the theorem. The new boundary moment preserving an action need not be the same quartic symbol.

For r=8 the displayed lower bound is only 32 versus 37, so the same dimension argument does not imply the conclusion. If C is a totally real elliptic normal curve of degree eight, Baldi, Blekherman and Sinn, *Nonnegative Polynomials and Moment Problems on Algebraic Curves*, [arXiv:2407.06017v2](https://arxiv.org/abs/2407.06017v2), Cor. 6.1.5 and Prop. 6.1.3 applied after the quadratic Veronese reembedding, give the sharp sixteen-node bound for connected real locus or a single connected component. The disconnected full-locus bound is seventeen, and cannot be substituted into the sixteen-atom argument. No claim is made for all eight-dimensional degree-eight curve moments.

## 5. Joint rank budget for overlapping components

For compact projective sets X_i, write K_i for their fourth-moment cones in their spans, with mass tau_i and common quadratic action T (restricting P to the total span). Given any sum q=sum_i q_i of moments with NSD action, normalize total mass to one. The set of tuples

    q_i in K_i, sum_i tau_i(q_i)=1, sum_i T(q_i)=T(q)

is nonempty, compact and convex (zero components allowed). Choose an extreme point. For every active q_i, let F_i be its minimal face in K_i and f_i its linear-span dimension. The point q_i is in the relative interior of its minimal face. If sum_i f_i>r(r+1)/2+1, a nonzero direction in the direct sum of those face spans solves the homogeneous mass and action constraints. Small positive and negative moves stay inside the faces, contradicting extremality. Thus sum_i f_i<=r(r+1)/2+1.

Every moment atom of a representation of q_i lies in its minimal face by the face property. Conic Carathéodory in that face span bounds its representation length by f_i. For a curve component, the bound is also 2e_i for a boundary point or 2e_i+1 for an interior point. For an interior point f_i=dim K_i, which may be much bigger than its quadrature length. As a result, for a union of curves the number of actual atoms of an extreme feasible tuple is bounded both by the sum of the individual geometric bounds and by r(r+1)/2+1 minus the sum of the positive savings dim K_i-(2e_i+1) over interior components. For binary or ternary blocks use the smaller of the face's atom bound and the corresponding effective cost in Section 2; the overlap theorem permits mixing these different representations even when their supports intersect. This proves D and provides a rigorous test for chosen support collections. Do not treat it as a blanket degree-eight union theorem (e.g. the naive cost of one interior conic and six lines is seventeen).

## 6. Exact evidence and scope

[Lean core](../sims/SupportCompression97.lean) (Lean 4.36.0-rc2, import Std) locally PASS 13 named declarations: the two scaled binomial identities, exact budget and strict residual, cost algebra, Hilbert-function dimension comparisons and singular span bound, and the literal 21x21 inverse modulo 101. The finite inverse is checked by decide +kernel, no native_decide; axiom reports contain only propext, Classical.choice, Quot.sound or subsets, three numerical declarations are axiom-free. The real cone duality, real local-parameter and algebraic intersection arguments, Hilbert function, extreme-face geometry, and rank interpretation are written proof, not an end-to-end Lean formalization. No numerical optimization is needed.

This is a dual-support restriction, not a solution of all sextics in dimensions 6,7,8. It improves the prior direct-sum and sparse-atom sufficient conditions and removes all degree-eight irreducible curve-supported separators through dimension seven. It does not change the unrestricted interval [6,9] or the two original verified Solomadin counts. External priority of the derivative application and independent review remain pending. A next target is the genuinely nonsparse case of 17--21 generic projective directions in dimension six, and the full-span 17-node degree-eight curve case in dimension eight.
