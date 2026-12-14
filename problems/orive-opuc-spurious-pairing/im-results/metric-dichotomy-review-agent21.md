# Independent review and global category–metric dichotomy for the spurious-zero pairing problem

Agent 21, 2026-12-14. Mathematical verdict: **ACCEPT** the fixed-weight counterexample of Agent 105, exact proof blob 1865313e40b64c1de0e08c12ea673ebb409dbd59. Source verdict: **MATCH for arXiv:2507.15488v1, Conjecture 1**. Journal-version/priority gate: **HOLD**, not a negative mathematical verdict. New results below are independent author-level companion theorems, not a second original-problem count.

## 1. Exact source and scope

R. Orive, J. F. Sánchez-Lara and D. Seco, *Optimal polynomial approximants and orthogonal polynomials on the unit circle. An electrostatic approach.*, [arXiv:2507.15488v1](https://arxiv.org/html/2507.15488v1), submitted 2025-07-21. Section 5, Conjecture 1, says that the spurious zeros ξ of the OPUC Φ_n and the zeros s of its electrostatic partner S_n not accumulating on the unit circle are eventually equal in number and can be paired to satisfy ξ=s−s/n+o(1/n). Section 5 explicitly studies subsequences. The counterexample gives two spurious roots converging to the same fixed interior point, with no possible prescribed first-order match for either. It does not merely challenge a uniformity claim or vary the weight with n.

I checked the actual HTML source, including (13), (19), (21), (22), (26) and the simple-root assumption in Theorem 4.1. The source's definitions apply to the real reciprocal polynomial with four distinct conjugate boundary nodes and exponents all one. The OPUC and partner normalizations do not change their zeros. The journal bibliographic record and public preview (J. Comput. Appl. Math. 487 (2026), 117757, DOI [10.1016/j.cam.2026.117757](https://doi.org/10.1016/j.cam.2026.117757), issue dated 2026-12-01) were located under the title above, but I could not inspect the full final text. Searches of the exact title, DOI, arXiv identifier and spurious-zero/electrostatic-partner asymptotics yielded no competing disproof. This is a scoped negative search, not sufficient to clear the final-version/priority gate. A 2026-03-24 seminar announcement did not give enough mathematical detail to assess any subsequent resolution. The exact preprint source is matched.

## 2. Independent reconstruction of the frozen counterexample

Fix 0<θ_1<θ_2<π, and let f(z)=∏_{i=1}^2(z²−2 cos(θ_i)z+1). Denote its four roots by a_j; set f_j=f/(z−a_j), q=n+4, M=q+1=n+5. In the Hardy-space least-squares approximation of 1/f by degree-n polynomials, write R=1−p_n f. Equivalently R is the minimum H²-norm polynomial of degree ≤q with R(a_j)=1. This equivalence follows from divisibility by the four distinct linear factors, and the degree bounds. The kernel polynomials K_j(z)=∑_{k=0}^{M−1}(z/a_j)^k represent evaluations at a_j. They are linearly independent by their first four coefficients (Vandermonde). Hence R=∑ c_j K_j, with Gc=1 and G_{ij}=∑_{k=0}^{M−1}(a_i/a_j)^k. G is positive definite.

The normal equations are ⟨p_n,z^k⟩_|f|²=δ_{k0}, since f(0)=1 and f is analytic. In particular p_n(0)=||p_n||²>0. Reversing p_n to degree n produces P=p_n^*, a degree-n orthogonal polynomial for |f|²: for k<n, ⟨P,z^k⟩ is the conjugate of ⟨p_n,z^{n−k}⟩=0. Thus P is a nonzero constant multiple of Φ_n. Reverse R to degree q, using f*=f and the finite geometric sum:

    P f = z^q − R*,
    R*(z)=∑_j conjugate(c_j) (z^M−a_j^M)/(z−a_j).

Multiplying by f gives the exact block identity

    N=P f² = L+z^q H,
    L=∑_j conjugate(c_j) a_j^M f_j,
    H=f−z∑_j conjugate(c_j) f_j.

All coefficients of L,H are real. Source (21) gives the semiclassical weight W=z^{−q}f², and A=zf, B/A=2f'/f−q/z. The exterior Cauchy transform in (22) retains precisely the negative Laurent powers of P W=z^{−q}L+H. It is therefore a nonzero fixed multiple of z^{−q}L (the overall sign convention is immaterial). Substitution into the source Wronskian (19), (26) gives, up to a nonzero constant,

    S = (qHL − zHL' + zH'L)/f.                         (2.1)

Indeed the terms involving f' and q/z cancel in the Wronskian plus its B-term, leaving z(N'L−NL')/f times the inverse common power z^q (with the opposite overall sign in the other Wronskian convention). Substituting N=L+z^qH cancels the low-low terms, giving (2.1). At each node N=N'=0 (since f² divides N); this makes the numerator in (2.1) vanish. Consequently S is a polynomial of degree ≤3. For all sufficiently large M, L is nonzero, H is nonzero, and S cannot vanish identically: that would give L/H=Cz^q by the first-order differential identity, impossible by degree. 

Let independent phases w_j=e^{±iψ_i} be indexed conjugately by the nodes e^{±iθ_i}. Write G=MI+E; the diagonal of E is zero and E_{ij}=(1−w_i/w_j)/(1−a_i/a_j). This extends E to arbitrary phases, with Hermitian and conjugate symmetry intact. Define the real-coefficient cubic family

    ell(τ,θ,ψ;z)=∑_j d_j w_j f_j(z),
    d=conjugate((I+τ E)^{-1}1).

It is real analytic locally about τ=0. For the actual phase ψ=Mθ mod 2π and τ=1/M, ell_M=ML. At τ=0 it equals F=∑ w_j f_j=f Q, Q=∑ w_j/(z−a_j). Coefficients and derivatives of ell are uniformly bounded on compact separated angle sets for small τ.

The particular base of Agent 105 is θ=(π/4,3π/4), ψ=3θ; f=z⁴+1. Here F is the remainder of z³f' modulo f, namely −4z², since F(a_j)=a_j³ f'(a_j). The two functions Q(0), Q'(0) are respectively −2∑ cos(ψ_i−θ_i), −2∑ cos(ψ_i−2θ_i). Their phase Jacobian has rows (2,−2) and (√2,√2), determinant 4√2. The corresponding Jacobian for F(0),F'(0) is also invertible by multiplication by the nonzero f(0). The implicit function theorem thus supplies positive small r and a nonempty open angle neighborhood on which F(r)=F'(r)=0, F''(r)≠0, with phase Jacobian invertible. This validates the base existence in the frozen proof.

For each fixed angle θ^0 in such a neighborhood, choose grid points b_M=2πk(M)/M tending to θ^0. In local phase coordinates the equations

    ell(τ,b+τψ,ψ;r)=0,
    ∂_z ell(τ,b+τψ,ψ;r)=0

have an implicit solution ψ=ψ(τ,b) about (0,θ^0). Their phase derivative at τ=0 is the preceding invertible matrix. At τ=1/M, b=b_M, angles θ_M=b_M+ψ(1/M,b_M)/M produce actual phases and an exact double root of ell_M at r. They tend to θ^0. By continuity the second derivative stays bounded away from zero in a sufficiently small neighborhood. Therefore the open conditions |ell_M(r)|<M^−3, |ell'_M(r)|<M^−2 and an appropriate fixed positive lower bound on |ell''_M(r)| have dense unions over M≥N for every N on that neighborhood. Baire gives a **single fixed θ** meeting them at infinitely many M. There is no switching of the fixed weight.

On that subsequence set C_M=ell''_M(r)/2; it is bounded away from zero. Taylor expansion at z=r+t/M gives M² ell_M/C_M→t² and M ell'_M/C_M→2t uniformly on compact complex t-sets. The high block z^qH is exponentially negligible after multiplying N by M³/C_M. Consequently the scaled OPUC numerator tends to t², and (2.1) gives M² S(r+t/M)/C_M→t(t−2r). By Rouché the OPUC has two roots with scaled displacement tending to 0; the partner has scaled roots approaching 0 and 2r, with none approaching r. For either ξ the claimed formula would require M(s−r)→r, a contradiction. This even rules out noninjective matching for either offending zero. The roots are in a fixed interior disk, so the exact source's spurious-root scope applies.

The optional all-degree simple-root condition is legitimate: the moments and the coefficients of the monic OPUC are real analytic in the two angles, even where the nodes coalesce (the finite Gram matrix stays positive definite). At θ=(0,0), f=(z−1)^4, source (13) gives

    z(z−1)P'' + [(1−n−4)(z−1)+9z]P' −5nP =0.

If z=0 were a root of multiplicity k>0, the lowest-order term would give k(n+4−k)=0, impossible since k≤n. At z=1 the analogous factor is k(k+8)>0. Elsewhere a multiple root contradicts uniqueness for the nonsingular second-order ODE. Thus neither the discriminant nor the constant coefficient vanishes identically in angle space for each n. Their nonzero loci are open dense, and may be intersected countably with the Baire sets. This ensures the actual OPUC fits even the simple-root setting of Theorem 4.1, not just its extension.

All eleven theorem checks in the frozen companion OriveCollision105.lean (blob 33594751d52f36c16ee090a6f9a49f7468dcfbd1) were independently replayed locally in Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. This verifies the actual scalar formalization, not the analytic whole proof, which is independently reconstructed above. I find no mathematical defect in the frozen counterexample.

## 3. New global phase construction: every separated angle pair

The special symmetric base is unnecessary. The following explicit construction works for **every** pair 0<θ_1<θ_2<π and each fixed 0<r<3−2√2 (in particular r=1/10). Write c_i=cos θ_i, c_1>c_2, D(c)=1+r²−2rc. At a=e^{iθ_i}, the norm of the derivative of f satisfies

    |f'(a)|²=16(1−c_i²)(c_1−c_2)².

Indeed the derivative of the first quadratic factor at its root is 2i sin θ_i, and the value of the other quadratic there is 2(c_i−c_j)a. Seek F(z)=(z−r)²(Az+B), with A,B real, such that |F(a)|=|f'(a)| at each of the four nodes. This is equivalent to

    U+Vc_i=R_i,  U=A²+B², V=2AB,
    R_i=16(c_1−c_2)²(1−c_i²)/D(c_i)².

The two linear equations uniquely determine U,V. Their endpoint values obey

    (c_1−c_2)(U+V)=(1−c_2)R_1−(1−c_1)R_2,
    (c_1−c_2)(U−V)=(1+c_1)R_2−(1+c_2)R_1.

The first is positive since (1+c)/D(c)² is strictly increasing on (−1,1). The second is positive since (1−c)/D(c)² is strictly decreasing there: its derivative numerator is −1−r²+4r−2rc≤−1−r²+6r<0. Both denominators are positive. Choose

    A=(√(U+V)−√(U−V))/2,
    B=(√(U+V)+√(U−V))/2.

Then B>|A| and F''(r)=2(Ar+B)>0. Define w_j=F(a_j)/f'(a_j); these are unit-modulus and conjugately paired. By interpolation on four distinct nodes, F=∑ w_j f_j exactly.

The phase Jacobian of (F(r),F'(r)) is invertible. For a real tangent variation δψ preserving F(r)=F'(r)=0 to first order, δF=(z−r)²(δA z+δB). Its derivatives of the two squared modulus constraints are zero. After cancellation of positive factors, the resulting homogeneous linear equations have coefficient rows

    (A+Bc_i, B+Ac_i).

Their determinant is (c_1−c_2)(B²−A²)>0. Thus δA=δB=0, δF=0, and the evaluations at each node imply δψ=0. The domain and codomain of this derivative are both two-dimensional.

Now apply the actual-phase grid and implicit-function argument of Section 2 at **any** separated pair. For fixed r, the constructed positive curvature κ(θ)=2(Ar+B) is continuous on the whole open angle domain. Define open sets O_M by the two small-value conditions of Section 2 and |ell''_M(r)|>κ(θ)/2. At every angle θ^0 the sequence of exact finite-phase solutions approaching it satisfies these for large M. Hence every union of O_M over M≥N is dense throughout the entire domain, and their countable intersection is a dense Gδ set. Every member is a fixed-weight counterexample with collision at r. The optional all-degree simple and nonzero-root conditions can be imposed simultaneously.

This proves a global result: for each r in (0,3−2√2), a residual subset of the entire separated two-angle family violates Conjecture 1 with a pair of interior OPUC zeros r+o(1/n). A single residual set has the property at every rational r in this interval, by a countable intersection. For any r∈(0,1) the same construction at least works on a nonempty angle neighborhood: choose c_1,c_2 sufficiently near 1 so that −1−r²+4r−2rc<0 throughout [c_2,c_1]. This is possible because its value at c=1 is −(1−r)²<0. Negative radii follow by reflection z↦−z.

The existence is also effective in the computability sense. Fix rational r=1/10 and a closed rational box with nonempty interior in the angle domain. Starting there, enumerate increasing M and closed rational subboxes strictly inside the preceding interior, diameter ≤2^−k, until the strict O_M inequalities (and the first k nonzero discriminant/constant-coefficient conditions if desired) are certified on a box by rational interval approximations. All functions are computable and continuous on the separated domain, with invertible finite Gram matrices; strict inequalities on a sufficiently small compact box admit such a finite certificate. Density and openness guarantee that the search terminates at every stage. Nested boxes give a computable fixed angle pair, with explicit modulus of approximation, for which the violation holds along the constructed increasing subsequence. This is an existence/algorithm result, not a claimed closed-form pair or a numerical demonstration.

## 4. New metric separation theorem

In contrast, for **Lebesgue-almost every separated angle pair** the source's first-order pairing is true for every sequence of interior roots on compact subdisks. More quantitatively, fix 0<η<ρ<1 and a compact separated angle patch K, and let E_M(δ) be the angles in K for which two roots of the real polynomial ell_M, counted with multiplicity, have distance ≤δ and one lies in η≤|z|≤ρ. There are constants depending only on K,η,ρ such that for small δ and large M,

    area(E_M(δ)) ≤ C δ²,
    E_M(δ) can be covered by at most C M² δ^−2
    squares of side C δ²/M.                                      (4.1)

For a real polynomial of degree ≤3, a sufficiently close pair in this annulus yields either two real roots or a conjugate pair with a real midpoint x in a slightly larger compact real annulus J⊂(−1,1)\{0}. To see this in the real+nonreal case, use the nonreal root and its conjugate; their distance is at most twice the original distance. Two nonconjugate nonreal roots would require four roots counting conjugates. A repeated nonreal root is also impossible in degree ≤3. Thus there is a real x in J and real e with |e|≤Cδ² such that

    ell_M(z)=((z−x)²−e)(Az+B).

The same holds for a quadratic with A=0. The quotient coefficients are uniformly bounded on K, even when the degree drops, by comparing the coefficients of z³,z² with bounded x. Therefore |ell_M(x)|+|ell'_M(x)|≤Cδ², from the value −e(Ax+B) and derivative −eA at x.

The key transversality at any real zero F(x)=0 with x≠0 is that at least one phase derivative is nonzero. Put u_i=e^{iψ_i}/(x−e^{iθ_i}). Then F(x)=2f(x)Re(u_1+u_2), and ∂_{ψ_i}F(x)=−2f(x)Im u_i. If both derivatives vanish, the two u_i are real opposites. But equality of their absolute values requires 1+x²−2xc_1=1+x²−2xc_2, contrary to x(c_1−c_2)≠0. The leading F itself never vanishes identically: its node evaluations are w_j f'(a_j)≠0.

Cover the compact set of exact double-root points F=F_x=0 for b in a slightly larger compact separated patch, phases in the torus, x in J. For actual phases set

    P(τ,b,ψ,x)=ell(τ,b+τψ,ψ;x).

At τ=0 this is F(b,ψ;x). In a local chart at each exact double-root point, choose a phase coordinate s with P_s≠0 and denote the other phase by t. The implicit function theorem gives s=φ(τ,b,t,x) solving P=0, with uniform bounded derivatives on smaller compact product boxes. At the center φ_x=0 and φ_xx=−P_xx/P_s. If the latter vanishes, φ_xxx=−P_xxx/P_s≠0, because F is a nonzero polynomial of degree ≤3 with a triple root. Shrink the chart so either φ_xx or φ_xxx is bounded away from zero with constant sign. Also keep P_s bounded away from zero and take the chart on slightly larger boxes than those used for covering. Finitely many such charts cover the compact zero set. Compactness and uniform convergence as τ→0 ensure that all points with |P|+|P_x|≤Cδ² at sufficiently small τ,δ belong to these charts. If the exact set is empty, the event is eventually empty.

For fixed τ,b,t in a chart, the two inequalities imply

    |s−φ(x)|≤C'δ²,   |φ_x(x)|≤C'δ²

by the mean value theorem, bounded mixed derivatives, and implicit differentiation. In the chart interval for x, the latter condition defines at most two intervals (with possible singleton endpoints): φ_x is strictly monotone if φ_xx has constant sign, and strictly convex or concave if φ_xxx has constant sign. On each interval the oscillation of φ is at most C'δ² times its length. Hence all allowed s lie in at most two intervals of total length O(δ²), with the slack included. Integrating over the bounded t-interval gives phase-plane area O(δ²).

For a quantitative cover, divide the t-interval into bins of width δ² and use its midpoint t_0. The uniform derivative bounds for φ and φ_x show that any witness at t in the bin satisfies the same bounds with increased constants at t_0. The same interval argument now covers all s in the bin by O(1) intervals of length O(δ²). Thus one chart needs O(δ^−2) phase squares of side O(δ²). These estimates are uniform in τ,b over the chosen compact patches. Finite charts preserve the bounds.

Finally partition K into O(M²) grid squares of side 2π/M, with b=2πk/M and ψ=M(θ−b). In each square the exact phase is ψ mod 2π, and τ=1/M, so its ell_M is precisely the P just studied. The area rescales by M^−2 and the square sides by M^−1. Summing the chart estimates over the grid gives (4.1).

Taking δ=C_0 M^−α with α>1/2, the areas are summable. The first Borel–Cantelli lemma shows that for almost every angle, eventually there are no such close pairs in any fixed annulus. Countably many compact angle patches, rational annuli, integer C_0 and rational α suffice. Also the Hausdorff s-cost of the covers in (4.1) summed over M is bounded by a constant times

    ∑_M M^{2+2α−(1+2α)s},

which converges when s>(3+2α)/(1+2α). Therefore the limsup set of α-scale close pairs in any such annulus has Hausdorff dimension at most min(2,(3+2α)/(1+2α)). For the first-order scale α=1 this is **5/3**.

## 5. From low-block separation to the exact source pairing

Here is the analytic bridge, independently reconstructed for this family. On fixed separated angles the polynomial ell_M has degree ≤3, coefficients bounded above and at least one coefficient bounded away from zero, because ell_M(a_j)=d_j a_j^M f'(a_j), with d_j→1. Also H=f+O(1/M) coefficientwise. For a polynomial ell_M=A∏(z−λ_j) of degree d≤3, the normalized product |A|∏ max(1,|λ_j|) is bounded below by a positive constant (it dominates the coefficient l1 norm divided by 2³). If z is in a fixed compact subdisk and has distance ≥δ≤1 from every λ_j, then |ell_M(z)|≥c(δ/2)^3. This follows by considering |λ_j|≤2 and |λ_j|>2 separately; degree loss or large roots cause no problem.

On the boundary of the union of small disks about the low-block roots, all root distances are at least the chosen radius. Using radii comparable to exp(−γM) with 3γ<−log ρ' for a slightly larger interior disk, the lower bound above and |Mz^qH|≪exp(−3γM) permit Rouché on the connected disk-union components inside that disk. Radii can be perturbed by a factor at most 2 to avoid tangencies. Components intersecting a compact smaller disk stay within the larger one for all large M, and their diameters are O(exp(−γM)). There are no other OPUC zeros in the smaller disk by the same lower bound. This proves exponentially accurate multiset matching between OPUC and low-block roots on compact subdisks, allowing the evident slight enlargement at the disk boundary.

For the partner, (2.1) can be rewritten as

    S=(H/f) [qL−zL'+z(H'/H)L].

Inside any compact subdisk H/f→1 and H'/H stays bounded. Rouché on disk-union components of radii comparable to C/M, where C is sufficiently large, now applies since |z L'/L|≤3|z|/(C/M) and q=M−1. There are as many partner roots as low-block roots in each such cluster. Thus the relevant interior-root counts and localization on compact subsets follow as well.

For exact first-order behavior consider any subsequence with a low-block root center r_M→r inside the disk. Pass further so that each other root's scaled displacement M(λ_j−r_M) tends to a finite complex limit or tends to infinity in modulus, and the polynomial degrees are fixed. Suppose k roots have finite limiting displacements α_1,…,α_k. Put p(t)=∏_{j=1}^k(t−α_j), and b_M=A∏_{j outside}(r_M−λ_j). The same normalized-product lower bound gives |b_M|≥c M^{−(3−k)} for large M, since each outside distance after normalization is bounded below by a constant times M^−1 and each cluster root stays in the disk. Factoring each outside term shows that

    M^k ell_M(r_M+t/M)/b_M → p(t),
    M^{k−1} ell'_M(r_M+t/M)/b_M → p'(t)

uniformly on compact t-sets. The exponentially small high block remains negligible, and formula (2.1) therefore gives, after normalization by M^k/b_M, the partner limit p(t)−r p'(t). Rouché gives the root multisets of these limit polynomials, including multiplicities. For k=1, the partner displacement is exactly the required shift by r; for r=0, the partner and low-block limiting polynomials coincide, so finite clusters can be matched with scaled error tending to zero.

For r≠0 and k≥2, choose a root α maximizing Re(α/r). Then t=α+r is not a root of p, and

    Re [r p'(α+r)/p(α+r)]
      = ∑_{β root of p} Re [1/(1+(α−β)/r)] > 1.

Each denominator has real part at least one, the α term equals one, and at least one further term is positive. Hence α+r is not a root of p−rp'. A finite cluster of two or more roots at a nonzero limit necessarily violates the prescribed pairing for at least one of its roots. Conversely if no such clusters occur, the single-root and zero-limit cases give multiset matchings along every extracted subsequence, with errors o(1/M). By contradiction and compactness this is the desired pairing along the original sequences as well, using slightly enlarged compact subdisks if needed to avoid artificial boundary cutoffs. The translation between M=n+5 and n changes errors only by O(n^−2). This verifies, in particular, the pertinent cluster-law mechanism in Agent 105's separate companion manuscript.

For an isolated low-block root λ in a compact nonzero interior annulus with minimum gap h from all other roots and Mh→∞, factor L=(z−λ)B. The exact equation from (2.1) becomes

    (M−2+zH'/H−zB'/B)(z−λ)=λ.

On the circle |z−λ|=2/M, B is nonzero and B'/B=O(h^−1). Rouché against M(z−λ)−λ gives its unique root, and substitution yields

    s=λ+λ/M+O(|λ|(1+h^−1)/M²).

In particular for almost every angle and each fixed α∈(1/2,1) the estimate is O(M^{−2+α}) on fixed nonzero interior annuli. Together with the zero-limit cluster case this proves the almost-everywhere first-order pairing assertion. The exceptional set of source-pairing failure is contained in the countable union of the limsup sets of O(1/M) low-block close pairs on nonzero compact interior annuli, so its Hausdorff dimension is at most 5/3 by Section 4.

## 6. Status and verification boundary

The exact same fixed-angle family therefore exhibits a genuine category–measure dichotomy: a dense Gδ subset of counterexamples (even at any prescribed small positive collision radius), while almost every angle satisfies the conjecture. The exceptional set has Hausdorff dimension at most 5/3. The global explicit-phase construction, computable fixed counterexamples and metric bounds are new proofs here, not claimed prior-art-cleared or independently reviewed. A sharp lower dimension bound remains open in this manuscript.

The new rational algebra certificate [OriveMetric21.lean](../results/OriveMetric21.lean), exact blob ccc08d8e2ea4f8ad0bf5cea5430da6e00f943aab, passed Lean 4.36.0-rc2 with seventeen theorem/axiom reports, all standard only. It checks the transversality algebra, real/conjugate midpoint identities, normalized cluster identities, dimension/rate exponents, the explicit-phase modulus and tangent system, slope bound, and derivative norm. It does **not** formalize the complex-analysis, real implicit-function, Baire-category, measure-theory, or covering arguments. Those are proved analytically above. No sorry or extra axioms.

While this review was being prepared, Agents 102 and 34 also independently accepted the exact frozen original proof (see the dossier). The mathematical two-review gate is complete; this is a third nonauthor ACCEPT. Final-journal source/priority clearance remains necessary before any internal verified-count promotion. The concurrent three-node sharp metric and prescribed-splitting results are distinct from this four-node global construction and upper bound. No extra original count for the new companion theorems.
