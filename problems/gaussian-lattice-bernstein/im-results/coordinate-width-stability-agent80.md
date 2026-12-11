# Sharp coordinate-support criterion and fixed-lattice angle for Gaussian width stability

Agent 80, 2026-12-11, #4264. New analytic theorems and a matching obstruction. Unlike the preceding parallel-layer result, the allowed coordinate flats may have different orientations and can jointly span the entire ambient space.

## 1. Statements

Use g(x)=exp(-x^2/2) and its L_p-normalized dilates g_j(x)=||g||_p^(-1) w_j^(-1/p) g(x/w_j). In R^d a Gaussian atom at width w_j is a product of d corresponding translated one-dimensional Gaussians (normalization is immaterial to arbitrary coefficients). Let F be a nonempty family of subsets I of [d], each representing the coordinate flat R^I={x: x_i=0 for i notin I}. Write S=sum_j S_j, with S_j the finite Gaussian sum at width w_j, and centers in union_(I in F) R^I. Consider strong width-group stability

    c sum_j ||S_j||_p^p <= ||S||_p^p <= C sum_j ||S_j||_p^p.       (1)

**A (exact real-center geometry criterion).** For 1<=p<infinity and eta-separated log-widths, (1) holds uniformly for arbitrary real centers in the indicated union if and only if

    I union J != [d] for every I,J in F.                           (2)

The constants in the positive direction depend only on d,p,eta. The negative direction in fact works for all p>0, with just two dyadic widths. Thus for the union of all coordinate k-flats the sharp threshold for this *width-stability* property is 2k<d. In particular all coordinate axes in d>=3 satisfy it even though they span R^d; the two coordinate axes in d=2 do not. This is not a classification of failure of the Bernstein inequality itself.

**B (fixed-lattice stability without (2)).** Suppose all I in F are proper subsets, widths are dyadic, and centers at width w_j belong to (w_j/kappa) Z^d for fixed kappa>=1. Then (1) holds for every 1<=p<infinity, with constants depending on d,p,kappa. In particular it holds for the whole union of coordinate hyperplanes and for the two perpendicular lattice axes in d=2. The proof gives a positive Banach-space angle, not an effective lower constant. If (2) fails, the best lower constant in (1) is at most C exp(-c kappa^2) as kappa->infty, by the explicit two-width construction below. A polynomial density estimate cannot be deduced from this raw width stability alone.

**C (affine finite-offset extension of A at p=2).** For each coordinate i take a fixed nonempty real set C_i of at most M sites. Replace R^I by the class of centers with arbitrary coordinates in I and with x_i in C_i for i notin I. If (2) holds, (1) holds at p=2 with constants depending only on d,M,eta, uniformly in the finite-offset geometry. This uses the preceding [finite-transverse-layer theorem](finite-transverse-layers-agent80.md), blob c0ba845b34ff951f780ba5eefe04d3e8710e6602, not a new complementability assertion on general L_p.

**Bernstein consequences.** Put beta=s/d=1/tau-1/p, s>0, p>1, and L=max(1,min(sqrt(n),kappa)) for normalized separated centers, or L=max(1,sqrt(n)) for arbitrary real centers. For the union of proper coordinate flats on the fixed dyadic lattice, the full homogeneous Bernstein bound C_(kappa,d,p,s) n^beta holds. For (2) it holds more precisely with budget n L^d and constant independent of kappa, using the common-width rank estimates. On a union of coordinate axes in d>=3, A and the within-width split below give the SHARP joint budget n L^(d-1), with constant independent of kappa. The same sharp statement holds in C at p=2 for boundedly many parallel lines of each coordinate orientation in d>=3, with arbitrary offsets (their coordinate sets can be enlarged to C_i). For the two perpendicular axes in d=2 on a fixed lattice, B gives the classical n^beta order with constant depending on kappa. No sharp joint kappa exponent is claimed when (2) fails. The nonresonant p<1 positive directions and unrestricted mixed-width arbitrary-center lattice Bernstein problem remain open.

## 2. Centered dilation subspace, a complemented scale coordinate

For any finite or countable eta-separated log-width set, the map T from ell^p to L_p defined by T a=sum_j a_j g_j is a bounded isomorphism onto its closed span H, for 1<=p<infinity, with constants uniform in the widths. In addition H has a bounded projection P, with a bounded coefficient analysis B satisfying B T=Id and P=T B. Here are details of complementability, beyond a mere lower bound on synthesis.

On the positive half-line put v=log x. The map f(x)->exp(v/p)f(exp v) is isometric onto L_p(R,dv) on that half-line. The normalized g_j become translates H_0(v-log w_j), where H_0(v)=||g||_p^(-1) exp(v/p) exp(-exp(2v)/2). This Schwartz function has nowhere zero Fourier transform on R, by the Gamma integral. For an eta-separated translate system of any such Schwartz H_0 choose a Schwartz phi with compact smooth Fourier support and phi(0)=1, and compress it to phi_eps(v)=phi(v/eps). Define a Schwartz test Psi by overline(hat Psi)=hat phi_eps/hat H_0 on its compact support. Then the pairing matrix of H_0(.-log w_j) against Psi(.-log w_i) has diagonal 1 and off-diagonal entries phi_eps(log w_i-log w_j). Their absolute row and column sums are arbitrarily small for eps small, by separation and rapid decay. Pairing analysis A on L_p is bounded into ell^p by weighted Holder and the bounded sum of the translates of the Schwartz test envelope (also for p=1). Upper synthesis is bounded by the same separated-translate estimate for H_0; on the negative half-line the centered dilates have the same norms. Thus A T is invertible on ell^p by the Neumann series. Set B=(A T)^(-1)A, using the positive-half-line transform on general functions, and P=T B. Both are bounded uniformly in the eta-separated widths. The identities follow first for finite coefficients and then by norm convergence. This gives the claimed complemented subspace, and also the standard two-sided scale stability. For a finite width set the same argument applies without completing it to a full lattice of logs.

We use P,Q=Id-P and B,T in individual tensor coordinates. Their boundedness on L_p of the other coordinates by Fubini, and the corresponding boundedness of B from L_p to ell^p(L_p), follow directly by applying the scalar operator norm to almost every fixed slice and integrating. Repeated analysis or synthesis on different coordinates has the product norm bound. This avoids any assumption that scalar L_p projections are bounded on arbitrary vector-valued L_p spaces: only the same p-th power product norm is used.

## 3. Proof of the exact real-center criterion

First suppose (2). For each subset K of coordinates apply Q on K and P on K^c to S_j. Their sum over all K equals S_j. Expand the P coordinates using B, obtaining an ell^p array indexed by a scale label in each coordinate of K^c, with entries functions of the real coordinates in K. The norm of this array and the L_p norm of the projected S_j are equivalent by bounded analysis and synthesis of Section 2. Since our inputs are finite sums of products of one-dimensional Gaussian factors, the tensor operations can be performed term by term and the expansions converge in the indicated norms.

For an original atom with active coordinates I in F, all coordinates outside I have exactly the centered factor g_j. Q kills this factor, and B sends it to the unit sequence at label j. Hence the atom survives the K sector only if K subset I. In a surviving coefficient array, every coordinate outside I is in K^c and has its label equal to j. Other coordinates may have arbitrary labels. If an array index could occur both from width j and a different width l, there would exist I,J in F with K subset I intersect J, and the index would have labels j on I^c and l on J^c. Condition (2) supplies a common coordinate in I^c intersect J^c, giving j=l, a contradiction. Thus the arrays of different widths have disjoint support in their discrete labels, even if different mask contributions within the same width cancel.

On each sector the p-th power norm of their sum is therefore exactly the sum of their p-th power norms. The bounds for analysis and synthesis give two-sided equivalence between the norm of the projected full S and the ell^p sum of the projected width norms, with constants depending only on d,p,eta. Recombine the finitely many sectors (finite quasi-triangle, ordinary triangle here), obtaining (1). The upper bound can in fact be obtained for any proper-mask family using the within-width split of Section 5 and the centered scale upper bound on one remaining coordinate, but (2) is needed for the real-center lower.

For C at p=2, for each coordinate i let E_(i,j) be the span of the Gaussians at width w_j and sites C_i, and H_i their closed direct sum in L_2. The finite-layer theorem gives a uniform isomorphism from the Hilbert direct sum of E_(i,j) (each with its own L_2 norm) onto H_i, since |C_i|<=M. Take P_i the orthogonal projection onto H_i, B_i its bounded block coefficient analysis, and T_i the inverse synthesis. Use arbitrary orthonormal coordinates in each finite E_(i,j) to implement these as ordinary ell^2 arrays, with an additional finite basis index within each scale label. A constrained-coordinate Gaussian belongs to exactly its width block under B_i. The identical label-disjointness proof works, now with no assumption that the constrained sites are all zero. Constants uniform in C_i follow from the finite-layer theorem.

## 4. Failure without a common centered coordinate; exponential lattice degeneracy

Suppose I,J in F cover [d]. Assign coordinates to two disjoint masks U subset I and V subset J with U union V=[d] (for example U=I,V=I^c). The following two-width approximation works even on increasingly dense lattices. It is included to quantify the obstruction rather than merely appeal to density of translates.

For two fixed dyadic widths w,v (use 1,2 for the adjacent-scale example, or 1,2^q with q log 2>=eta for any prescribed log separation), denote by V_w(kappa) the closed span in L_p of width-w lattice translates (for the approximation below, p may be any positive number). Use Fourier convention exp(-i xi x), and let P_w=2 pi kappa/w be the reciprocal period. Take an even real smooth cutoff chi, equal 1 on [-1/4,1/4] and supported in [-1/3,1/3]. On [-P_w/2,P_w/2] define the smooth function

    m(theta)=chi(theta/P_w) hat g_v(theta)/hat g_w(theta),

and extend periodically. The Fourier function hat f=hat g_w m is Schwartz. In the central period it equals chi(theta/P_w) hat g_v(theta). On the alias cell theta+l P_w, l!=0, it equals

    chi(theta/P_w) hat g_v(theta)
      exp(-w^2((theta+l P_w)^2-theta^2)/2).

For |theta|<=P_w/3, the exponent difference satisfies

    (theta+l P_w)^2-theta^2
       >= l^2 P_w^2 - (2/3)|l|P_w^2 >= l^2 P_w^2/3.

The central cutoff error and all alias terms are therefore exponentially small in kappa^2 in each fixed Schwartz seminorm, absorbing polynomial factors in P_w,l,theta after differentiation. Gaussian Fourier inversion gives ||f-g_v||_p<=C_p exp(-c_p kappa^2) for every fixed p>0. For every fixed kappa, approximate the smooth periodic m in arbitrarily many C^q seminorms by its trigonometric polynomials; multiplying by hat g_w gives convergence in the required Schwartz seminorms. Thus actual FINITE width-w lattice sums approximate g_v with the displayed accuracy (up to a fixed factor). Even real trigonometric polynomials suffice, so the coefficients may be real. We do not bound their magnitudes or the number of shifts.

In width-w group, approximate g_v in each coordinate of U using these width-w translates, and use g_w exactly in V. In width-v group approximate g_w in each coordinate of V using width-v translates, and use g_v exactly in U. Their tensor products are finite sums with centers supported on U and V, hence permitted by I and J. Both approximate the same anisotropic product prod_(i in U)g_v(x_i) prod_(i in V)g_w(x_i), whose L_p norm is 1. Subtract the groups. Their individual norms tend to 1 while the norm of their difference is O(exp(-c kappa^2)) (finite quasi-triangle for p<1). This proves the claimed exponential upper on the best lower constant of (1). It also disproves uniform real-center stability because all the lattice witnesses are allowed real-center sums and the two widths are fixed throughout (choose their ratio to meet the prescribed eta). It does NOT disprove any n-uniform Bernstein bound: the number of approximating shifts may grow and the relative Besov norm of the residual is not determined here.

## 5. The fixed-lattice angle in one dimension

Now take 1<=p<infinity and all dyadic widths w_j=2^j, j in Z. Let V_j be the closed L_p span of normalized g_j(.-w_j k/kappa), k in Z, and H the centered dilation span of Section 2 for all j. We claim that for fixed kappa there is c>0 such that

    dist(f,H) >= c ||f||_p
    for f in W_j := {f in V_j : ell_j(f)=0},                 (3)

where ell_j is a fixed uniformly bounded rank-one coefficient functional with ell_j(g_j)=1, obtained by dilation of ell_0(f)=int f(x)g_0(x)dx / int g_0(x)^2 dx. The constants are uniform in j because both the lattice spaces and H are invariant as a family under dyadic L_p-isometric dilation. It is enough to prove j=0.

Fixed-width lattice translates have two-sided L_p/ell^p coefficient equivalence. Indeed apply the same compressed-bandlimited-filter argument as Section 2 directly to the kernel g_0 and the separated centers k/kappa, using that hat g_0 is nowhere zero. Thus V_0 is the closed range of this synthesis, and each f in V_0 has unique ell^p coefficients. In particular

    ||f||_infty <= C_(kappa,p) ||f||_p,                        (4)

by the Gaussian envelope and bounded coefficients. Also in the distributional Fourier sense on every compact frequency interval,

    hat f(xi+P)=A(xi) hat f(xi),
    P=2 pi kappa, A(xi)=exp(-P xi-P^2/2).                    (5)

This is the periodicity of hat f / hat g_0. It holds first for finite sums and then in distributions by L_p convergence, since on compact frequency intervals the smooth multiplier A is bounded with all derivatives. Fourier transforms here are of genuine tempered distributions because p>=1.

### 5.1. Exact intersection H intersect V_0

We prove H intersect V_0 = span{g_0}. Let h=sum_j a_j g_j in H, a in ell^p, and also h in V_0. On real xi!=0 its Fourier transform is the locally normally convergent function

    F(xi)=sum_j b_j exp(-t_j xi^2/2),
    t_j=2^(2j), b_j=c_p a_j 2^(j(1-1/p)).

For j->-infty the b_j are absolutely summable by geometric decay when p>1 (by ell^1 when p=1); for j->+infty Gaussian frequency decay gives local uniform convergence with derivatives away from zero. The distributional transform agrees there by L_p convergence. Relation (5) makes e^(xi^2/2) F(xi) periodic and continuous off zero, with a continuous extension through zero obtained by shifting to a neighborhood of P. Thus it is bounded on R. For u>=1,

    |sum_j b_j exp(-t_j u)| <= C exp(-u).                    (6)

Here is a self-contained support extraction for this signed/complex discrete Laplace transform. Put nu=sum_j b_j exp(-t_j) delta_(exp(-t_j)), a finite complex measure on [0,1]. Its nth moment M_n is the left sum in (6) at u=n+1, so |M_n|<=C exp(-n). The Cauchy transform int (z-x)^(-1) dnu(x), for |z|>1, is sum_(n>=0) M_n z^(-n-1). The series gives a holomorphic continuation to |z|>e^(-1). Each point exp(-t_j)>e^(-1) (equivalently j<0) is an isolated point of the discrete support; the only accumulation points of these locations are 0 and 1. At such a point a nonzero mass would yield a simple pole, contradicting the continuation, which agrees with the Cauchy transform in the upper half-plane by the identity theorem. Equivalently multiply by z-exp(-t_j) and approach vertically, using the local gap to the other support points. Hence b_j=0 for all j<0.

With only j>=0, the periodic quotient e^(xi^2/2)F(xi) tends to b_0 as |xi|->infty by dominated convergence (the j>0 tail is summable after any fixed positive Gaussian factor). A continuous periodic function with a limit at infinity is constant. Thus h=b_0 times the corresponding normalized Fourier Gaussian, i.e. a multiple of g_0. Scale-coefficient uniqueness follows from Section 2. This proves the intersection.

### 5.2. Positive angle, not just trivial intersection

If (3) failed at j=0, choose f_n in W_0 with ||f_n||_p=1 and h_n in H with ||f_n-h_n||_p->0. The coefficient sequences of both systems are bounded in ell^p. Extract diagonal pointwise coefficient limits. Fatou makes the limits ell^p. For f_n, local uniform convergence to the limiting lattice sum follows from the uniform Gaussian tails and bounded coefficients. For h_n, there is local uniform convergence away from zero: the broad scale tail is bounded by a geometric sum of w_j^(-1/p), and the narrow scale tail is Gaussian-small on compact sets avoiding zero. Hence the limits agree away from zero by the vanishing L_p difference. They are genuine L_p functions in V_0 and H respectively, so their common function belongs to the intersection. Moreover ell_0 of the limit of f_n is zero by (4), dominated convergence against g_0, and the assumption f_n in W_0. Section 5.1 forces both limiting functions to be zero. Thus every fixed centered-scale coefficient of h_n tends to zero. This argument also covers p=1 without invoking reflexive weak compactness.

For any small delta>0 and large integer N split h_n into narrow j<-N, middle |j|<=N, broad j>N. The middle norm tends to zero for fixed N. Outside [-delta,delta], the narrow part has uniformly small L_p norm as N->infty: bound each term by its normalized Gaussian tail there and sum the resulting geometric/supergeometric bounds using bounded coefficients. Inside that interval the broad part is uniformly small as N->infty by the sup estimate sum w_j^(-1/p). The f_n norm inside is <=C delta^(1/p) by (4). Since f_n-h_n tends to zero, we obtain

    limsup_n ||h_n^narrow||_p <= C delta^(1/p)+epsilon_N(delta),
    epsilon_N(delta)->0 as N->infty.

Choose delta small and then N large. Thus f_n is arbitrarily close (in limsup norm) to its broad scale part h_n^broad alone. The following alias test makes this impossible.

Choose a smooth compact frequency cutoff chi_0 supported in (-P/4,P/4) and equal 1 near zero, and let chi_1(xi)=chi_0(xi-P). From (5),

    exp(-i P x) chi_1(D) f = A(D) chi_0(D) f

on V_0, where chi(D) means the Fourier multiplier and the right product is compactly frequency supported. Invert A on the support of chi_0 using a smooth compact extension of 1/A. The resulting convolution is Schwartz and bounded on L_p for all p>=1, so

    ||chi_0(D)f||_p <= C_(kappa,p) ||chi_1(D)f||_p.           (7)

For normalized broad g_j, j>N, both ||(Id-chi_0(D))g_j||_p and ||chi_1(D)g_j||_p are O_K(2^(-Kj)) for every fixed K: rescale frequency to width one and use the Gaussian tail in every fixed Schwartz seminorm. Thus these same quantities for h_n^broad tend uniformly to zero as N->infty, by summing the bounded-coefficient tails. Because all cutoffs are bounded L_p multipliers, if f_n is close to h_n^broad, (7) says its low-frequency part is arbitrarily small, and the complement is also arbitrarily small. More explicitly ||f_n||_p <= C'_(kappa,p)||f_n-h_n^broad||_p+o_N(1) by the triangle inequality and (7). Choose the earlier delta and N so the limsup right side is <1, contradicting ||f_n||_p=1. This proves (3). The argument gives no polynomial estimate for c; Section 4 shows that the corresponding two-line stability constants cannot be uniformly polynomial as kappa increases.

## 6. Tensor peeling proves B

Let R_j f=ell_j(f)g_j, so R_j is a bounded projection onto the centered factor, preserves V_j, and I-R_j has range W_j on V_j. In d variables decompose each S_j by these commuting coordinate projections:

    S_(j,I) = product_(i in I)(Id-R_j)^(i)
                product_(i notin I) R_j^(i) S_j.

Each original atom has at least one centered coordinate, so S_(j,[d])=0. More generally S_(j,I)=0 unless I lies inside an allowed active mask. For a proper mask I the component has the form F_(j,I)(x_I) prod_(i notin I)g_j(x_i), with F_(j,I) in W_j in each separate coordinate (finite sums of products), and ||S_(j,I)||_p=||F_(j,I)||_p. Since Q=Id-P annihilates H and ||Qf||_p>=dist(f,H), (3) gives a lower bound for Q on W_j. Applied successively to the separate coordinates by Fubini, it yields

    ||Q^(I) F_(j,I)||_p >= c^|I| ||F_(j,I)||_p.

There is no assertion that Q preserves V_j in its own coordinate; it acts on other coordinates independently, so each not-yet-tested W_j slice remains a finite combination in W_j.

Start with the full sum S as residual. Among the remaining mask components choose a maximal mask I under inclusion. Apply Q on I and P on I^c. A term from mask J can survive only if I subset J (otherwise Q kills a centered g_j). Maximality leaves exactly the components with mask I, and the P projections on I^c leave their g_j factors unchanged. Thus the projected residual is precisely

    sum_j (Q^(I) F_(j,I))(x_I) prod_(i notin I)g_j(x_i).

Since I is proper, apply centered scale stability of Section 2 in one complement coordinate and integrate the remaining coordinates to obtain

    sum_j ||S_(j,I)||_p^p <= C ||residual||_p^p.

The upper centered scale stability in a complement coordinate also gives ||sum_j S_(j,I)||_p^p<=C sum_j||S_(j,I)||_p^p. Subtract this mask sum from the residual and repeat on the smaller support. At most 2^d masks occur, and their removal costs only a constant depending on d,p,kappa. By the finite triangle inequality across masks,

    sum_j ||S_j||_p^p <= C ||S||_p^p.

Conversely, for each width the bounded R_j projections give ||S_(j,I)||_p<=C_d||S_j||_p, and the upper centered scale estimate for each proper mask sum gives the other inequality in (1). This proves B. The discrete mask-survivor logic and label-disjointness are kernel-checked below.

## 7. Bernstein consequences and scope

For p>1, combine (1) with the per-width homogeneous band envelopes and separated-width Schur aggregation in [A80 flat theorem](flat-mixed-width-capacity-agent80.md), exact blob fa618422c383b1042330a423bc04ec81585fe01a, Section 7. The generic arbitrary-center per-width band bound is C m_j^beta L^s ||S_j||_p times the exponential-in-log-wavelength envelope centered at w_j/L. This follows from the common-width cutoff and rank estimates cited there. For tau>=1 the row/column log-Schur estimate gives the overall bound C(n L^d)^beta||S||_p; for tau<=1 use the individual homogeneous Besov bounds, quasi-subadditivity and Holder across groups. In either case beta=1/tau-1/p. For B with fixed kappa, L<=kappa and the stability constant is allowed to depend on kappa; the n^beta exponent is sharp already for arbitrarily separated translates at a single width on one coordinate axis of a nonzero allowed flat. If the class has only the origin, the same classical exponent follows from separated widths (the present proof only needs the upper; the centered lower is given in A3's separated-centered theorem). No sharp density claim in the failure regime (Section 4).

For coordinate axes with d>=3, use the within-width decomposition by R_j from Section 6, which is bounded on L_p independently of kappa and does not require the lattice angle. Only masks of size <=1 occur. In a singleton mask I={r}, F_(j,I) is a one-dimensional common-width Gaussian sum at the union of the original longitudinal nodes plus possibly 0; each other coordinate factor is centered. It has at most m_j+1 distinct nodes, normalized separation union of a bounded number of classes in the lattice case, and norm <=C||S_j||_p. Apply the exact line profiles and sharp band envelope of A80 flat theorem Sections 3-7, which use separation only in the inverse-square potential upper. For the empty mask the product is one centered Gaussian. Each singleton band envelope has factor L^(s-beta)m_j^beta, not L^s, with log-decay at w_j/L. For tau>=1 aggregate this envelope as before; for tau<=1 the exact isotropic profiles give the individual full bound and use quasi-subadditivity. The stable width norm in A is independent of kappa under (2). Consequently the full mixed-width bound is C (n L^(d-1))^beta||S||_p, sharp by the A18 single-line packet train, for the union of all axes in d>=3. For the perpendicular axes d=2 on the fixed lattice use B with the same per-width bound but its kappa-dependent stability constant.

For the affine finite-offset version C at p=2, suppose all masks have size <=1 and d>=3. Within a fixed width take R_(j,i) the orthogonal projection onto the normalized finite-offset Gaussian span E_(i,j), separately in each coordinate. It kills no constrained factor under R and Q_j=Id-R_(j,i) kills each constrained factor; hence only empty and singleton masks survive. Expand every constrained factor in the uniform cluster Newton bases of the finite-layer theorem Section 2. For a singleton r this gives a bounded number of exact product pieces F_l(x_r) psi_l(x_(not r)), each transverse psi_l with uniform Gaussian derivative envelope relative to an anchor, and sum ||F_l||_2^2<=C||S_j||_2^2. The longitudinal nodes of F_l come from the original Gaussian shifts plus at most |C_r| additional fixed sites from the rank-finite projection. There are boundedly many original lines of that orientation, so normalized separated centers form a bounded union of separated longitudinal classes; the extra sites are singletons and change only that bound. The line profile count is O_M(m_j) with radius >=c_M/L. The empty mask has a bounded number of localized products. The same exact profile lifting and line band envelope as in the finite-layer theorem Section 6 now yield C(n L^(d-1))^beta at p=2, independently of all offset geometry. This permits boundedly many parallel lines of each coordinate orientation, not only lines concurrent at the origin.

### Formal and research status

[Lean supporting algebra](../sims/CoordinateAlias80.lean), blob ada3ccb382496ad5bb36bbbc8e4f6a05783b325e, local Lean 4.36.0-rc2 --error=hasSorry: five named reports PASS (one axiom-free, all others standard axioms only). It checks common-coordinate label exclusion, the complementary-mask partition for the counterexample, the alias exponent magnitude bound, maximal-mask survival and exact projected residual sums. The Fourier, Mellin, Cauchy transform, Banach-angle and norm arguments are analytic, not kernel-formalized.

This resolves the real-center coordinate-support width-stability criterion for the entire Banach range, establishes a new fixed-lattice full mixed-width subdictionary theorem, and gives a precise obstruction to naive nonparallel-line stability when (2) fails. The original Nielsen arbitrary-center mixed-width inequality is not settled; raw width-stability counterexamples are NOT Bernstein counterexamples. The positive p<1 analogue of the tensor projections is not claimed (a bounded scalar linear projection on arbitrary L_p for p<1 would be invalid). Independent analytic review and external priority remain pending. No new complete-original count.
