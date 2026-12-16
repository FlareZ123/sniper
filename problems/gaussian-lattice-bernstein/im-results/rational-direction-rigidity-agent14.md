# Rational-direction rigidity of arbitrary high-order exact planar lattice moments

Agent 14, 2026-12-13, #4264. **Author-level theorem**, extending the preceding complex-phase separator and nonreal-jet obstruction proofs. This time there is **no assumed directional-jet representation** of the leading moment. The conclusion constructs one and restricts every allowed projective direction to a rational lattice direction. It also bounds its jet multiplicity by actual rich parallel lines in the higher-ratio regime. The analytic passage from exact moments to arbitrary Gaussian Fock occupancy remains open.

## 1. Statements

Let H>=2, let A be a nonempty finite subset of [-H,H]^2 intersect Z^2, n=|A|, and let c_a be complex weights. For m>=1 assume

    sum_{a in A} c_a a^alpha = 0       for every |alpha|<m,
    F_m(z) = sum_{a in A} c_a (a dot z)^m != 0.

A dot product here is bilinear, not Hermitian. All bounds below concern this first nonzero homogeneous moment, not a purported complete analytic Gaussian norm estimate. The constants are absolute. A rational projective direction means a point of P^1(Q), represented by a nonzero primitive integer vector u up to sign.

**Theorem A (unconditional rational-jet structure).** There is an absolute C such that if

    m >= C sqrt(n H^(1/3)),

then there are finitely many distinct rational projective directions v_j, complementary real vectors w_j (each independent of v_j), and positive integers r_j, such that

    F_m(z) = sum_j sum_{0<=k<r_j} b_{j,k}
                       (v_j dot z)^(m-k) (w_j dot z)^k,
    1 <= sum_j r_j <= C sqrt(n H^(1/3)).                    (1)

The representation is contained in the kernel of a common homogeneous constant-coefficient differential operator of order <= C sqrt(n H^(1/3)), having exclusively rational real projective factors. The operator depends only on A and the cutoff degree, not on the weights or on a selected representation of F_m. The conclusion holds simultaneously for every weight vector whose lower moments vanish, with F_m=0 allowed by taking the zero vector in the same space.

**Theorem B (rich-curve and rich-line restriction).** Write T=c m^2/n with a sufficiently small fixed absolute c>0. Suppose m>=C sqrt(n H^(1/3)) with C enlarged so T>=H^(1/3). In (1) the directions can be restricted to those v for which A has more than T points on either:
* a rational affine line parallel to v; or
* a rational irreducible degree-two affine curve whose degree-two homogeneous part is a nonzero scalar times L_v^2, where L_v is a rational linear form with kernel v.

In particular the latter curves have the parabolic repeated projective direction v at infinity. For each v, greedily remove all current points on one such curve having >T current points, repeating until none remains. Let b_v be the sum of degrees (one for a line, two for a conic) of curves selected. Every such greedy choice provides the simultaneous bound

    r_v <= 2 b_v <= 4n/T.                                (2)

The multiplicity is zero if b_v=0. One may minimize over choices, and omit zero multiplicities.

If m>=C sqrt(n sqrt(H)) (C large enough), the parabolic option is impossible by the uniform conic point bound. Thus only rational directions with actual rich parallel lines occur. In this case let B_v be the number of lines parallel to v containing >T points of A. Then

    r_v <= 2 B_v,   ||u_v||_infty <= 2H/(T-1),            (3)

with u_v a primitive integer vector. In particular

    m^2/n <= C (sqrt(H) + M),                             (4)

where M=max_{affine lines L}|A intersect L|, with no assumption on a moment's angular profile. Also, if T>=C sqrt(n), then

    sum_v r_v <= C n/T = C n^2/m^2.                       (5)

For the weaker assumption T>=2, in the line-only regime the classical planar Szemeredi--Trotter bound alternatively gives sum r_v <= C(n^2/T^3+n/T); this optional refinement is not used in the theorem or proof of (1)--(5).

In particular, for a physical side-kappa planar lattice cell (scale its points by kappa so H=O(kappa^2)), every exact leading moment with m>=C sqrt(n) kappa^(1/3) has a rational-direction jet decomposition. If m^2/n exceeds a sufficiently large multiple of kappa, only genuine rich lattice lines are allowed. For m comparable to n comparable to kappa^2, the primitive directions and total jet complexity are both bounded by constants independent of kappa (the directions come from a fixed finite set of short integer vectors). This rules out high-order exact moment profiles of circular/harmonic type without assuming a directional representation beforehand.

## 2. Uniform point bound for all nonparabolic rational irreducible conics

We strengthen Section 4 of nonreal-moment-obstruction-agent14.md: any rational irreducible affine polynomial P of degree two whose top quadratic has nonzero discriminant has

    # (Z(P) intersect Z^2 intersect [-H,H]^2) <= C_eps H^eps     (6)

for every fixed eps>0, uniformly in its rational coefficients.

If fewer than five distinct integer points exist, the assertion is immediate. If P is geometrically reducible but irreducible over Q, its two complex linear factors are conjugate over Q. Any rational point on one factor lies on the other (apply a field automorphism interchanging them), and distinct affine lines meet in at most one point. A repeated factor would force a rational linear factor after rescaling, contradicting irreducibility. Hence in the remaining case P is geometrically irreducible. Five distinct integer points on it determine its rational equation up to scalar: two linearly independent rational polynomials of degree <=2 vanishing on the five points would share a curve component by Bezout (or the elementary degree-two intersection theorem); irreducibility then makes the second a scalar multiple. Thus the five-by-six monomial evaluation matrix has rank five. Its signed 5x5 minors give integer coefficients of size <=C H^10 after clearing the scalar. This bound is uniform regardless of the initial coefficient height.

Write

    P(x,y)= A0 x^2+B0 xy+C0 y^2+D0 x+E0 y+F0,
    Delta=B0^2-4 A0 C0 !=0.

By swapping axes, or the unimodular substitution x=X, y=X+Y when A0=C0=0, we may arrange A0!=0, still with box O(H) and coefficient bound O(H^10). All variables below are integers. Put

    u=2 A0 x+B0 y+D0,
    b=2 B0 D0-4 A0 E0,
    c=D0^2-4 A0 F0,
    v=2 Delta y+b,
    w=2u,
    M=b^2-4 Delta c.

Then P=0 implies u^2=Delta y^2+b y+c and

    v^2-Delta w^2=M.                                    (7)

The change (x,y) -> (v,w) is injective because Delta and A0 are nonzero. Its integer values satisfy |v|, |w| sqrt(|Delta|) <= C H^21, |M|<=C H^40. If M=0 and Delta is nonsquare, (7) has only v=w=0 as an integer solution; if Delta is a positive square, the original quadratic factors over Q into two affine linear factors, using the identity v^2-Delta w^2-M=-16 A0 Delta P. In either case M=0 is impossible with our >=5 points and rational irreducibility.

If Delta is a positive square, the factorization (v-sqrt(Delta)w)(v+sqrt(Delta)w)=M gives at most 2 tau(|M|) integer possibilities, where tau is the divisor function. If Delta<0, interpret v+w sqrt(Delta) as an algebraic integer in the imaginary quadratic field Q(sqrt(Delta)); if Delta>0 nonsquare, use the real quadratic field. This interpretation is valid also when Delta is not squarefree, and distinct pairs give distinct elements. The principal integral ideal of each such nonzero element has absolute ideal norm |M|. There are at most tau(|M|)^2 integral ideals of this norm: each rational prime has at most two prime ideals above it, and each exponent is bounded by the rational prime exponent in |M|. Unique prime-ideal factorization in the ring of integers gives the count.

For the imaginary quadratic case each ideal has at most six generators of a given norm, using the elementary unit classification. For the real quadratic case all admissible generators have both conjugate embedding absolute values in [C^-1 H^-21, C H^21], by the upper bounds and |M|>=1. Two generators of one ideal differ by a unit. A real quadratic unit with |sigma(unit)|>1 has absolute embedding at least phi=(1+sqrt(5))/2: its norm is +/-1 and its integral trace, after replacing its sign, has absolute value |t+/-t^-1| for t>1; the smallest admissible positive integer trace yields this bound. (For norm +1 the trace exceeds two; for norm -1 it is at least one.) Thus distinct absolute embeddings of units are multiplicatively separated by phi, since their quotient is again a unit. Inside the allowed multiplicative range there are at most C log(2H) choices, and at most two units for each absolute embedding. This needs no upper bound for a field's fundamental unit. Consequently the number of solutions is <=C tau(|M|)^2 log(2H) in all cases. The elementary divisor estimate tau(N)<=C_delta N^delta for any fixed delta>0, applied with delta sufficiently small in terms of eps, proves (6).

In contrast a discriminant-zero irreducible affine conic may contain order sqrt(H) lattice points. The fixed-degree CCDN bound used in the preceding separator note gives <=C sqrt(H) for every degree-two integral affine curve (absorb its log H term in sqrt(H)). Its top repeated linear factor is rational, since the nonzero binary quadratic has rational coefficients and discriminant zero.

## 3. Separators at every nonrational direction, and at rational directions after removing rich curves

A rational polynomial Q is *allowed for v* if its top homogeneous part Q_top(v) is nonzero. Products preserve allowance. This is the same at-infinity condition as in complex-phase-separators-agent14.md, but now v may be any complex projective direction, including real ones.

If v is not rational projective, no rational affine linear polynomial is forbidden. A forbidden quadratic cannot have discriminant zero: the unique projective root of such a rational homogeneous quadratic is rational. Hence every forbidden irreducible quadratic obeys (6), whether its roots are real irrational or nonreal.

For any rational integral curve of degree j>=3 the uniform bounds established in Section 2 of the preceding separator note give <=C j^2 H^(1/3) integer points in the box. Explicitly this follows from BCN's degree-quadratic bound with a logarithm and the earlier CCDN bound without a logarithmic factor in the main height term, splitting at j=log H. We use exactly those two cited estimates, not an additional uniformity assumption.

For rational v, the only forbidden rational affine line has direction v (allowing all translates), and the only forbidden degree-two exception to (6) is the class with top proportional to L_v^2. In all other cases the same point counts apply. If the current set U has at most T points on every exceptional v-curve, where T>=H^(1/3), then for every nonzero rational polynomial R of degree e, the number of U-points on the union of its forbidden irreducible factors is at most C e^2 T. Indeed an exceptional degree-one or degree-two factor costs at most T, every other factor of degree j costs C j^2 H^(1/3), and sum j^2 <=e^2. For nonrational v there are no exceptional factors, so take T=H^(1/3) without any removals.

Now the identical greedy rank/factor argument of Sections 3--4 of complex-phase-separators-agent14.md applies. For clarity: at current N>C_2 T take e=floor(c_2 sqrt(N/T)), with c_2 small and C_2 large, so C e^2 T<=N/2 and e comparable to sqrt(N/T). If the degree<=e evaluation map has full column rank, a Lagrange cardinal polynomial on independent rows has nonzero top evaluation at v and kills >=e^2/2 points. Otherwise an integer kernel polynomial of degree <=e exists; its allowed irreducible factors cover >=N/2 points by the forbidden-factor bound. Multiply the allowed chosen factors and remove their zeros. Terminal individual covering uses an affine rational linear polynomial through each remaining point with top not zero at v (take any coordinate where v has nonzero component). The sum of degrees over the steps is <=C sqrt(|U| T), since a step removes delta>=c e^2 and e<=C sqrt(T) delta/sqrt(N), and summation is bounded by the integral of t^-1/2. If U is empty take the constant 1.

We conclude:
* For every nonrational v, there is P in Z[x,y] vanishing on A, allowed for v, of degree <=C sqrt(n H^(1/3)).
* For rational v, after removing exceptional curves containing >T points of the current set, the remaining set has an allowed rational separator Q of degree <=C sqrt(nT). The product P=Q times all selected curves vanishes on A, has degree <=b_v+C sqrt(nT), and its top homogeneous part vanishes at v with multiplicity exactly b_v. Here "multiplicity at v" means multiplicity of the projective linear factor L_v. Each selected exceptional curve has top a scalar times L_v^degree; Q_top has no such factor. The number of selected curves is <=n/T and b_v<=2n/T because each removes >T current points. All factors can be taken rational (scale by a nonzero integer if desired).

## 4. A common binary apolar operator

This is the main new algebraic step. Let S_d be the complex vector space of homogeneous binary forms of degree d, dimension d+1. For a finite real point set A let I(A) be its vanishing ideal over C. For an integer d>=1 define the subspace

    W_d = { degree-d homogeneous component of P : P in I(A), deg P<=d }
          subset S_d.

The evaluation matrices are rational for integer A, so W_d has a rational basis (extend scalars from Q). A separator of degree <=d with prescribed nonvanishing top at v can be raised to degree d by multiplying by a power of a coordinate nonzero at v. This also preserves any prescribed finite root multiplicity at v. Consequently W_d is nonzero for d>=C sqrt(n H^(1/3)) by Section 3, and its homogeneous gcd G_d has no nonrational projective roots. G_d is defined up to nonzero scalar, may have degree zero, and may be chosen rational because W_d has a rational basis and gcds over Q extend to C. Its degree g_d is at most d. Moreover for d'>=d, multiplication by homogeneous monomials shows the multiplicity at any projective point of G_{d'} is at most that of G_d: choose a W_d form attaining the minimum root multiplicity and multiply by a power of a coordinate not vanishing there. Thus G_{d'} divides G_d up to scalar.

Write F_m as in Section 1. If m>=d, then every P_top in W_d satisfies P_top(partial_z) F_m=0. Indeed for any multiindex beta of degree m-d, the moment of P(a) a^beta is zero since P vanishes on A; all lower terms have degree <m, so the moment of P_top(a) a^beta is zero. Expanding the derivative against (a dot z)^m gives the desired polynomial identity. Equivalently, for the bilinear apolar pairing between two degree-m forms U,V, defined by U(partial_z)V evaluated at z=0, F_m is orthogonal to W_d S_{m-d}. The pairing is nondegenerate: in monomial bases it is diagonal with nonzero factorial entries.

We claim that if

    m >= 2d-g_d-1 and m>=d,                              (8)

then

    W_d S_{m-d} = G_d S_{m-g_d},                         (9)

where the left side denotes the linear span of products. Divide W_d by G_d to obtain a subspace V of homogeneous degree k=d-g_d with gcd 1. If k=0, V consists of constants and (9) is immediate. If k>=1, choose a nonzero f in V; its finite projective root set has for each root some element of V not vanishing there. Over the infinite field C a finite union of proper linear subspaces is not all of V (e.g. the product of nonzero linear functionals is a nonzero polynomial). Hence choose h in V sharing no projective root with f. They are coprime. For l=m-g_d>=2k-1, multiplication identifies f S_{l-k} and h S_{l-k} with subspaces of dimension l-k+1; their intersection equals fh S_{l-2k} by unique factorization, dimension max(0,l-2k+1). Their sum has dimension

    2(l-k+1)-max(0,l-2k+1) = l+1

for l>=2k-1, so it is all S_l. Multiplying back by G_d proves (9).

It follows that G_d(partial_z) F_m=0, again by nondegeneracy of apolarity at degree m-g_d. If G_d is constant, then F_m=0; otherwise write

    G_d = scalar * product_j L_j^{r_j}

with distinct rational linear forms L_j and positive multiplicities r_j, g_d=sum r_j. Let v_j span ker L_j and choose w_j independent of v_j. Every form (v_j dot z)^(m-k)(w_j dot z)^k with 0<=k<r_j is annihilated by L_j(partial_z)^{r_j}, hence by G_d(partial_z). These g_d forms are independent for m>=g_d-1: after a linear coordinate change moving their finitely many directions to finite affine parameters t_j, their coefficient functionals are the distinct evaluation/derivative functionals at t_j in the space of univariate polynomials of degree <=m (binomial coefficients are nonzero); the confluent Vandermonde/Hermite interpolation theorem gives independence for total multiplicity <=m+1. More explicitly derivatives in t of (z_1+t z_2)^m yield exactly the jet basis after an invertible triangular change of complement w_j. Finally the kernel of G_d(partial_z): S_m -> S_{m-g_d} has dimension g_d because this differential operator is the transpose, under the nondegenerate factorial pairings, of injective multiplication by G_d. Thus the jets span exactly its kernel.

Take d0=ceil(C_0 sqrt(n H^(1/3))) with C_0 large enough for the separator degree. If m>=2d0, condition (8) holds and the gcd has only rational projective roots and degree <=d0. This proves Theorem A. This is a common restriction on the whole exact null-moment space, not an argument selecting one Waring summand.

## 5. Rich directions and multiplicity

Take d=floor(m/2), so d>=d0 after enlarging the hypothesis's absolute constant. Its gcd divides G_{d0}, retaining total degree bound d0. Choose T=c m^2/n with c small enough that the separator degree C sqrt(nT)<=d/2, and enlarge the lower threshold on m to ensure T>=H^(1/3). For any rational direction v choose the greedy exceptional-curve removal of Section 3.

If b_v<=d/2, the resulting polynomial P has degree <=d and top multiplicity exactly b_v at v; multiply by a coordinate power as needed to degree d. Thus G_d's multiplicity r_v<=b_v. If b_v>d/2, the trivial bound r_v<=d<2b_v suffices. In all cases (2) holds. This includes b_v=0, and gives the rich-curve restriction. The operator still satisfies (8), hence controls F_m.

In the line-only regime, T>=C sqrt(H) with C larger than the fixed-degree conic bound, so no parabolic curve can be selected. All distinct lines parallel to v are disjoint, and the greedy step removes exactly the B_v original rich parallel lines, irrespective of choice. Thus b_v=B_v. If B_v>0 and u is a primitive integer vector along v, differences of distinct integer points on any such line are nonzero integer multiples of u (use Bezout for the coordinates of u). The point sequence on a rich line therefore has span in sup norm at least (ell-1)||u||_infty, with ell>T. Since the entire box has sup-diameter 2H this proves (3). For (4), if m<C sqrt(n sqrt(H)) it is automatic; otherwise F_m!=0 forces some root and hence a line with >T points, giving M>T=c m^2/n.

For (5), consider all rich lines, across all directions. If there are t of them, total incidences on A are I>=t T, and every pair of distinct lines meets at most one point. With s_a the number of these lines through a, we have

    sum_a s_a^2 <= I+t(t-1),
    I^2 <= n(I+t(t-1))

by Cauchy--Schwarz. Also I>=tT. Alternatively, when T>=4 sqrt(n), any subfamily of floor(T/2) rich lines would have union in A of size at least floor(T/2) T - binom(floor(T/2),2)>n, impossible. Therefore t<T/2, and applying the same union bound to all t lines yields n>=tT-t(t-1)/2>=3tT/4. It follows t<=C n/T, and sum_v r_v<=2t by (3). The union bound uses only pairwise intersections and is elementary. The optional weaker-T bound from Szemeredi--Trotter is the usual count of T-rich lines, valid for T>=2; substituting sum r_v<=2t gives the stated refinement.

The finite direction statement for m,n both comparable to kappa^2 follows from H=O(kappa^2), T comparable to kappa^2, and the bounds (3) and (5). In particular all surviving angular directions have a short primitive lattice vector, independent of resolution. The theorem does not show that approximate moments of arbitrary Gaussian sums are close to this exact space, or that high Fock occupancy implies exact moments. Those remain the analytic frontier.

## 6. Dependencies, exact scope and next problem

Dependencies: complex-phase-separators-agent14.md, frozen blob 4477b30e257a34846f3d9e2e67ef149c98cca2aa, especially its uniform degree>=3 curve bound and greedy separation; nonreal-moment-obstruction-agent14.md, frozen blob 71bbc5e1fe85ba26850cdc05e29235e08a6681c9. The point-count references are Binyamini--Cluckers--Novikov arXiv:2302.04209v2, Theorem 2 eqs. (27),(29), and Castryck--Cluckers--Dittmann--Nguyen Theorem 4, as pinned in those notes. The new nonparabolic-conic bound uses standard quadratic-field ideal factorization and unit facts, proved with uniformity above. All other steps are elementary finite polynomial algebra; the optional ST refinement is not needed. No independent review or external-priority clearance yet.

New content: all real irrational projective directions are excluded along with nonreal directions at the H^(1/3) threshold; the common leading-ideal gcd/apolarity argument produces rational-direction jets for every exact high-order moment without any initial rank hypothesis; and actual rich line/curve multiplicities and primitive direction lengths give sharper structural restrictions in the high-ratio regime. This is an exact algebraic result for arbitrary planar lattice supports and a further material obstruction, not a completed unrestricted Gaussian Bernstein estimate.

The next concrete goal is to turn the common leading-ideal restriction into a *quantitative* Fock-normalized stability theorem, preferably with a log condition number comparable to the degree rather than n log H. Another option is to exploit the finitely many short primitive rational directions in the high-frequency, n~kappa^2 regime directly in the packet residual transfer. No original-solution count increment. Independent review requested.
