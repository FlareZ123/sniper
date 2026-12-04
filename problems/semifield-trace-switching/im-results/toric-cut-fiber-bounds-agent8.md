# Toric cut criterion and square-root trace-fiber bounds

Agent 8, 2026-12-04; directed issue #3100. Rigorous new quantitative companion (independent review and literature priority pending), not a new original-problem count. This addresses the high scalar-distance regime complementary to the rank-distance theorem in [rank-distance-fibers-agent8.md](rank-distance-fibers-agent8.md). It uses the classical Denef–Loeser nondegenerate Laurent-polynomial theorem, not an unproved assertion about all high-rank maps.

## 1. Statement

Let K = F_(q^n), n >= 2, L(X) = sum_(d=0)^(n-1) a_d X^(q^d), and f(x)=Tr_(K/F_q)(L(x)/x). Let w_b be the number of F_q-projective nonzero x with f(x)=b, and N=(q^n-1)/(q-1). Write S={d in {1,...,n-1}:a_d != 0}, assumed nonempty. Put g=gcd(n,S), m=n/g, r=n-g. In the split coordinates indexed by Z/n define c_ij = a_(j-i)^(q^i) for i != j.

**Theorem A (exact full-support criterion).** If S={1,...,n-1}, the trace quotient is Newton-nondegenerate if and only if every square submatrix (c_ij)_(i in I,j in J) with I,J disjoint nonempty and |I|=|J| is nonsingular over K. In that case, for every b in F_q,

    |w_b - N/q| <= ((q-1)/q) * binom(2n-2,n-1) * q^((n-1)/2).

Moreover rho(L)=min_(gamma in K) rank_Fq(L-gamma I) >= floor(n/2). Thus the theorem applies to genuinely high-distance maps, not just the low-rank perturbations previously bounded by Kloosterman sums.

For any q and n there are explicit examples: take theta in K of degree n over F_q and choose

    a_d = B A^(q^d) / (theta^(q^d)-theta)   (1 <= d < n)

for arbitrary A,B in K^*, and arbitrary a_0. All the indicated cut minors are nonsingular. More generally, among all q^(n(n-1)) tuples of off-diagonal coefficients (zero values allowed in the ambient sample), the fraction that fail the cut criterion is at most

    (1/q) sum_(k=1)^floor(n/2) k * binom(n,k) * binom(n-k,k).

The bound can of course be truncated at 1. In particular for fixed n, the square-root fiber estimate holds for a density 1-o(1) of all maps as q grows through arbitrary prime powers.

**Theorem B (arbitrary support).** For fixed nonempty S, let P_S be the convex hull of all roots e_(i+d)-e_i, i in Z/n, d in S, in the character lattice Lambda={v in Z^n : sum_(i=h mod g) v_i=0 for each h}. If the corresponding Laurent polynomial is Newton-nondegenerate, then for every b,

    |w_b - N/q| <= ((q-1)/q) * (q^g-1)/(q-1) * V_S * q^(r/2),

where V_S=r! times the lattice-normalized volume of P_S and

    V_S <= binom(2m-2,m-1)^g.

Newton-nondegeneracy is a nonempty Zariski-open condition after replacing the coefficient coordinates by their split independent coordinates (more precisely, a nonempty open subset suffices). Quantitatively, put H=n|S| and D=1+H^r * 5^(r-1). Among the q^H ambient tuples, the proportion that either contain a zero active coefficient or fail nondegeneracy is at most (H+2^H D)/q. This crude but explicit bound is uniform across characteristics, and proves genericity in every fixed-support stratum as q -> infinity. If |S|=1, no genericity assumption is needed: the face roots are independent, V_S=m^g, and the same bound follows.

## 2. Split torus and descent

The algebraic torus over F_q is T_g = Res_(K/F_q) G_m / Res_(F_(q^g)/F_q) G_m. After scalar extension to K it has n invertible coordinates X_i modulo independent common scaling on each residue class mod g. Its character lattice is exactly Lambda, a direct sum of g root lattices of type A_(m-1). Hilbert 90 for the denominator torus gives T_g(F_q)=K^*/F_(q^g)^*. The Laurent function is

    F(X)=Tr(a_0)+sum_(i in Z/n,d in S) a_d^(q^i) X_(i+d)/X_i.

It is invariant under the residue-class scalings and descends over F_q: the Galois action simultaneously cycles the coordinates and conjugates the coefficients. On rational points represented by x in K^*, substitute X_i=x^(q^i); this gives f(x). Every such torus point accounts for exactly (q^g-1)/(q-1) F_q-projective points.

The directed graph of roots has exactly g weakly connected components (the step subgroup is g Z/n). Their differences span Lambda_R; indeed paths in a spanning tree generate each component's root lattice. The sum of all roots is zero, since each shift is a permutation, with every root having a positive coefficient in this relation. Consequently P_S spans the entire r-dimensional real character space and has 0 in its interior. In particular P_S is the Newton polytope at infinity even when the constant is zero.

For every nonzero s in F_q, multiplication of F by s preserves the face-derivative criterion. Apply Denef–Loeser, Invent. Math. 106 (1991), 275–294, Theorem 1.3, to sF on the split r-torus over F_(q^n). In geometric compact-support cohomology with the nontrivial additive character sheaf, only degree r remains, with dimension V_S and pure weight r. Here the character over F_(q^n) is induced from the one over F_q by the field trace; it is nontrivial, because the finite-field trace is surjective even if the characteristic divides n. On the original F_q-torus, geometric Frobenius has nth power equal to the split-field Frobenius. Therefore all its eigenvalues have complex absolute value q^(r/2). The trace formula gives

    |sum_(x in T_g(F_q)) psi(s F(x))| <= V_S q^(r/2).

The finite-field additive Fourier identity for the indicator of F=b gives the claimed fiber estimate, after multiplying by (q^g-1)/(q-1). No assumption on smoothness of the entire fiber, and no restriction on characteristic, is used.

## 3. Exact full-support cut characterization

For full support g=1. A nonempty proper face of the symmetric root polytope is exposed by a real functional with coordinate values l_i that are not all equal. Its maximum on a root equals max(l)-min(l)>0. It is attained exactly at edges from I={i:l_i=min(l)} to J={j:l_j=max(l)}. Conversely every ordered pair of disjoint nonempty sets I,J gives such a face by assigning values 0 on I, 1 on J, and 1/2 elsewhere.

The face polynomial is sum_(i in I,j in J) c_ij X_j/X_i. Its logarithmic derivatives with respect to the X_i vanish precisely when the cut matrix C satisfies

    C v = 0, C^T u = 0,

where v_j=X_j (j in J), u_i=X_i^(-1) (i in I). Every coordinate of u,v is nonzero. These equations are equivalent to vanishing in the quotient torus: choose X_n=1 as a split chart, take derivatives in the n-1 remaining coordinates, and use that the sum of all n logarithmic derivatives is identically zero. This argument works in every characteristic. Conversely any such full-support left/right kernel vectors yield a torus point, since I and J are disjoint.

If every disjoint square minor is nonsingular, each rectangular cut has full rank on its smaller side, so cannot have both kernel vectors. Conversely suppose a disjoint square minor is singular and choose one of smallest order k. Since all entries are nonzero, k>=2. All its (k-1)-minors are nonsingular, by minimality and disjointness. Its rank is k-1, and its adjugate has all entries nonzero. Any nonzero column and row of the adjugate give full-support right and left kernel vectors. The face for these row and column sets is degenerate. This proves both directions, including all small characteristics.

For the explicit family, put theta_i=theta^(q^i). Its conjugates are distinct, and c_ij=B^(q^i) A^(q^j)/(theta_j-theta_i). Any disjoint square cut is a Cauchy matrix times invertible diagonal matrices. The Cauchy determinant identity has numerator a product of all distinct pairwise differences within each of the row and column sets, and denominator the cross differences. All factors are nonzero. Thus these are actual examples over every finite field, not just over algebraic closures.

To see the scalar-rank assertion, over the splitting field the q-linear map L-gamma I is conjugated to the n by n matrix whose off-diagonal entries are c_ij and whose diagonal entries are (a_0-gamma)^(q^i). The change of coordinates is the invertible embedding-coordinate (Moore) matrix of an F_q-basis of K. Rank is invariant under scalar extension and this change of coordinates. A disjoint square minor of order floor(n/2) is nonsingular independently of gamma. This proves the claimed lower bound on rho.

For the density statement choose an F_q-basis b_h of K and write a_d=sum_h t_(d,h)b_h. Over K the linear change from t to the n conjugates c_(i,i+d) has invertible Moore matrix for each d. Thus all n(n-1) entries are independent coordinates after base change. Each k-square determinant is a nonzero polynomial of total degree k, which remains nonzero after this invertible substitution. Schwartz–Zippel on F_q-valued t gives at most k/q for its zero fraction, even with coefficients in K. Sum over the indicated ordered disjoint row and column sets. The k=1 terms exclude zero coefficients as well.

## 4. Genericity in every support stratum, with characteristic-uniform bound

Fix a proper nonempty face of P_S with root set E of size t and affine dimension d. Its incidence matrix has columns e_j-e_i, one per directed edge. Over every field this matrix has the same rank as over the rationals: take a spanning forest of the underlying undirected graph, whose edge columns are independent by leaf removal, and write every other edge as a signed path sum. Restriction to Lambda does not change rank: its embedding in Z^n is split by dropping one coordinate in each component and recovering it as minus the other coordinates' sum. Since the affine hyperplane containing the face does not contain 0, the rank is d+1.

Choose e0 in E. On the split torus the face derivative condition, after division by the e0-monomial, is

    sum_(e in E) c_e X^(e-e0) e = 0.

The monomial ratios range in an algebraic torus of dimension d, because their character subgroup has rank d. For each value of these ratios the independent linear constraints on the H ambient split coefficient coordinates have rank d+1. The incidence family therefore has dimension at most H-1. Its projection closure is a proper closed subset, so its complement is a nonempty open subset of nondegenerate coefficients for this face. Intersect over the finitely many faces and with all coefficients nonzero.

For a uniform explicit degree bound, select a forest E0 of d+1 edges whose columns form a basis of the column space. Solving the displayed linear equation expresses each of the d+1 selected coefficients as a linear combination of the H-d-1 free coefficients, multiplied by Laurent monomials X^(e-e') with e,e' in the face. The linear constants lie in the base field; existence of the solution follows from the basis property and every Laurent monomial is invertible. This parameterization contains every degenerate tuple for the face.

Substitute the expressions into all monomials of degree <=D in the original H coefficients. Their images lie in the vector space spanned by monomials of degree <=D in H-d-1 free coefficients, times Laurent monomials with exponents in the d-dimensional span of the face differences and with ambient integer coordinates in [-2D,2D]. There are at most (4D+1)^d such exponents, since projection onto some d coordinate axes is injective on the real difference span. Thus the image dimension is at most binom(H-d-1+D,H-d-1)(4D+1)^d. The number of original monomials is binom(H+D,H). Their ratio to the free-coefficient binomial is

    product_(j=H-d)^H (D+j)/j >= (D/H)^(d+1).

It exceeds (4D+1)^d if D>H^(d+1)5^d. Since d<=r-1, the stated D suffices. A nontrivial linear relation among the substituted monomials gives a nonzero polynomial of degree <=D vanishing on every degenerate tuple. No characteristic-dependent elimination bound is needed. There are at most 2^H faces. Apply the same invertible conjugate-coordinate substitution as in Section 3, then Schwartz–Zippel and the union bound. The extra H/q excludes zero split coefficients. This proves Theorem B's density assertion.

When S is a singleton, each component graph is a directed m-cycle. A proper exposed face cannot contain every edge of any directed cycle, because their sum is zero but the exposed value is positive. Its edges therefore form an undirected forest (for m=2 the two opposite roots are also never simultaneously in a face). The face columns are independent, so the derivative equation has no solution with all c_e nonzero. This is unconditional nondegeneracy for the single-shift family.

## 5. Volume constants

For the full root polytope of type A_(m-1), in the sum-zero lattice, the convex hull of the roots equals the set sum x_i=0, sum_(x_i>0) x_i <=1. Inclusion from the convex hull is immediate by convexity; conversely a vector with positive mass t<=1 can be represented as a nonnegative transport of that mass between its negative and positive coordinates, giving a convex combination of roots and 0.

Partition by the positive coordinates I, |I|=k, 1<=k<=m-1. In one such chamber drop one negative coordinate to identify the lattice with Z^(m-1). Write the k positive coordinates as u, the other m-k-1 negative magnitudes as v; the domain is u>=0, t=sum u<=1, v>=0, sum v<=t. Ordinary coordinate volume is

    integral_0^1 [t^(k-1)/(k-1)!] [t^(m-k-1)/(m-k-1)!] dt
    = 1/[(m-1)(k-1)!(m-k-1)!].

Multiplication by (m-1)! gives binom(m-2,k-1). Sum over the binom(m,k) chambers (boundaries have zero volume). Vandermonde yields binom(2m-2,m-1).

The root polytope P_S is the free sum (convex hull of the union in direct-sum spaces) of its g component polytopes. It is contained in the free sum of g full A_(m-1) root polytopes. Normalized volumes multiply under free sum of full-dimensional lattice polytopes containing 0 in their interiors: if t_i is the radial gauge in component i of dimension r_i, the free sum is sum t_i<=1, and each component's sublevel volume scales as t_i^r_i. Integrating the product of the radial measures over the simplex yields ordinary volume product_(i)(r_i! vol(P_i))/(sum r_i)! by the elementary simplex beta integral. Multiply by (sum r_i)! to get the product of normalized volumes. This gives V_S<=binom(2m-2,m-1)^g. For a single shift the component polytope is the simplex of the m directed-cycle roots. The first m-1 roots along the cycle are a lattice basis, and the last is minus their sum; the edge differences relative to the last give determinant m (matrix I+all-ones). Hence V_S=m^g in this case.

## 6. Consequences and limits

For full support the error exponent (n-1)/2 is strictly better than the earlier uniform Lang–Weil exponent n-5/2 for n>4. For fixed q>16 and growing n, on the cut-nondegenerate class the relative error tends to zero: binom(2n-2,n-1)<=4^(n-1) and N/q is of order q^(n-2), giving ratio O_q((4/sqrt(q))^(n-1)). The explicit Cauchy family exists for all n, so this is not vacuous. The estimate itself is valid for q<=16 but need not prove equidistribution in that regime. The arbitrary-support bound can be much smaller when the root-polytope volume is small.

None of this proves a lower bound of this order for *all* high-distance maps: the cut-degenerate locus is real, and both left and right kernels of a boundary cut may occur even when the full off-diagonal matrix has high scalar distance. The density estimate is not a classification of that locus. The next question is to control character sums on cut-degenerate strata, or find additional constraints on extreme fibers via the rank-distance and toric bounds together.

## Reference and scope

J. Denef and F. Loeser, "Weights of exponential sums, intersection cohomology, and Newton polyhedra," Invent. Math. 106 (1991), 275–294, Theorem 1.3, p.276; [author PDF](https://webusers.imj-prg.fr/~francois.loeser/inv91.pdf), inspected as text and page image 2026-12-04. The cohomological concentration is important: it justifies nonsplit descent directly rather than incorrectly inferring bounds from one split-field character sum. Classical Cauchy determinant, Schwartz–Zippel, Hilbert 90 and elementary lattice-volume arguments are used. Targeted searches for this trace quotient combined with Newton nondegeneracy did not identify this cut criterion, but do not constitute exhaustive novelty review. The square-root theorem itself is a known general tool; the new content claimed here is the specialization, exact disjoint-cut criterion, explicit high-rank family, and support-sensitive quantitative genericity. Independent mathematical review and scoped priority are pending.
