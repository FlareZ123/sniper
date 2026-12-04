# Complete factorization classification of norm-trace hypersurfaces in degree >=5

Agent 4, 2026-12-04. New companion to Hou–Ozbudak–Zhou Q3.7; independent mathematical review and scoped external priority pending. No new original-problem count. The proof does not use the interval-variation surjectivity theorem, and uses no finite computation. In particular it applies over all characteristics. The separate all-degree surjectivity manuscript remains necessary for small q.

## 1. Statement

Let K=F_(q^n), n>=5, L(x)=sum_(d=0)^(n-1) a_d x^(q^d) be nonscalar, and define f(x)=Tr_(K/F_q)(L(x)/x). For a fiber value b in F_q put c=Tr(a_0)-b and let F_b be the degree-n homogeneous polynomial extending Norm(x)(f(x)-b) in the n basis coordinates of K over F_q. Write R_j=(q^j-1)/(q-1).

**Theorem.** For every n>=5 and every prime power q, F_b is absolutely irreducible except in precisely the following case:

    L(x)=gamma x+beta Tr(alpha x),   alpha,beta in K*, gamma in K,
    b=Tr(gamma).

In that case F_b is the product of two distinct absolutely irreducible F_q-defined homogeneous factors of degrees 1 and n-1, and

    f(x)-b=Tr(alpha x) Tr(beta/x).

In coefficient terms the exceptional case requires all nonconstant lengths active, a_d=beta alpha^(q^d) for 1<=d<n, and c=Tr(alpha beta). For a fixed nonscalar L at most one b is exceptional. The scalar gamma and the pair (alpha,beta) up to (t alpha,t^(-1) beta), t in F_q*, are unique when the exceptional case occurs.

This is a full geometric factorization result, not just an exclusion of zero-free examples. For n=4 the same statement holds if all three nonconstant lengths are active; for sparse n=4 support there are other geometric factorization types.

## 2. Norm coordinates

In the algebraic closure, use independent coordinates X_i=x^(q^i) for i in Z/n, interpreted as linear forms on the basis coordinates (Moore determinant). Up to the change of coordinates the homogeneous polynomial is

    F=c product_i X_i + sum_(i,j : j-i in J) a_(j-i)^(q^i) X_j product_(k!=i) X_k,

where J={d in {1,...,n-1}:a_d!=0}, s=|J|>=1. The semilinear Frobenius acts by X_i -> X_(i+1) and raising coefficients to q; F is fixed. Each coordinate hyperplane restriction is nonzero:

    F|_(X_i=0)= (product_(k!=i) X_k) ell_i,
    ell_i=sum_(j-i in J) a_(j-i)^(q^i) X_j.             (1)

Hence no coordinate variable divides F.

## 3. Two or more active lengths: an elementary factor argument

Assume s>=2 and F has at least two nonconstant factors over the algebraic closure. All irreducible factors are homogeneous of degree less than n. Each restriction in (1) is a product of n distinct linear factors: n-1 variables and a nonmonomial linear form. Thus F is squarefree; every factor has a nonzero restriction on every coordinate hyperplane. Each i is **assigned** to the unique irreducible factor whose restriction on X_i=0 includes ell_i. The set of assigned factors is one Frobenius orbit: the action sends the assignment at i to that at i+1, and cyclic rotation is transitive on i. Every unassigned factor has a squarefree monomial restriction on every coordinate hyperplane.

### 3.1 If an unassigned factor exists, the product-of-traces case is forced

Let A be unassigned of degree d<n. Every monomial of A misses a coordinate, since d<n. By restricting to a missing coordinate, it must be squarefree. Let M be the number of its distinct monomials. Each restriction contains exactly one monomial, so counting the pairs (monomial, missing coordinate) gives M(n-d)=n. If M=1, A is a monomial, impossible because no coordinate divides F. Thus M>=2 and d>=n/2. There cannot be two unassigned factors, because the assigned orbit is nonempty and the total degree is n.

Let k=n-d. The sets of coordinates missed by the M monomials of A partition all n coordinates into M disjoint blocks of size k, because each hyperplane restriction has one monomial. In particular n=Mk. Let B=F/A, of degree k. If i belongs to block C, the restriction A|_(X_i=0) is a nonzero scalar times the product of the variables outside C, so (1) gives

    B|_(X_i=0)= (nonzero scalar) (product_(j in C, j!=i) X_j) ell_i.

Every monomial of B missing i must therefore include each other coordinate of C. No cancellation between distinct monomials can occur on setting a coordinate to zero. Consequently each monomial of B misses at most one coordinate per block, hence uses at least M(k-1) distinct variables. Its degree k is at least M(k-1). For M>=2 and k>=2 this inequality forces k=M=2, n=4: indeed k(M-1)<=M gives k<=2, and then M<=2. For n>=5 we must have k=1.

So B is a linear form. Its support S is nonempty. For every i, its restriction has support S minus {i}, and (1) says that cardinality is exactly s. A nonempty proper S would yield different cardinalities for i in S and i outside S. Thus S is all n coordinates and s=n-1. Write B=sum_j A_j X_j, all A_j!=0; the block partition for A now consists of singletons, so A=(product X_i) sum_i B_i/X_i, all B_i!=0. Comparing off-diagonal coefficients gives

    a_(j-i)^(q^i)=A_j B_i   (i!=j),  c=sum_i A_i B_i.   (2)

The unassigned factor is unique, so Frobenius fixes it up to scalar and also fixes B up to scalar (their degrees differ). More explicitly (2) implies A_(j+1)/A_j^q times B_(i+1)/B_i^q = 1 whenever i!=j. Since n>=3, choosing an index different from any prescribed two shows that all the first ratios equal a common nonzero kappa and all second ratios equal its reciprocal. Rescaling A_j -> t A_j, B_i -> t^(-1) B_i with t^(q-1)=kappa makes both ratios 1. The cyclic identities then give A_j=alpha^(q^j), B_i=beta^(q^i), with alpha,beta in K*. Equations (2) give precisely the exceptional case. Conversely the specified product-of-traces formula yields this factorization. The reciprocal linear factor is irreducible: the invert-variables automorphism of the Laurent polynomial ring sends a linear form with full support to sum B_i/X_i, irreducible up to units there; its homogeneous clearing-denominators polynomial has no coordinate factor, so is irreducible in the polynomial ring too. It is not a scalar multiple of the linear factor, as degrees differ.

For n=4 with s=3 the same argument works: in the potential k=M=2 case, every degree-two monomial of B contains one variable from each block. Restricting to i in one block therefore leaves ell_i supported on only the two coordinates of the other block, contrary to s=3.

### 3.2 If all factors are assigned, geometric reducibility is impossible for n>=5

Suppose all r>=2 irreducible factors belong to the assigned Frobenius orbit. They have equal degree d=n/r and each receives exactly d coordinate hyperplanes (the assignment map is equivariant and surjective). Fix one factor A. On a hyperplane assigned to another factor A restricts to a squarefree monomial. On its own assigned hyperplane it restricts to a degree-(d-1) squarefree monomial times ell_i, with exactly s monomials.

Every monomial of A is squarefree. Otherwise a monomial with a repeated variable misses at least n-d+1 coordinates; since d<=n/2 and A receives only d hyperplanes, at least one of the missing coordinates is unassigned to A, contrary to its squarefree monomial restriction there.

Let M be its number of monomials. Each degree-d squarefree monomial misses exactly n-d coordinates. Count missing-coordinate incidences:

    M(n-d)=(n-d)+ds,
    M=1+s/(r-1).

On any assigned hyperplane M>=s. Hence s(r-2)<=r-1. For r>=4 and s>=2 this is impossible. If r=3, we get s=2 and M=2. The two monomials both omit every assigned coordinate, and each unassigned coordinate occurs in exactly one of them. They have disjoint supports. But on an assigned hyperplane the two surviving monomials share d-1 variables (the common monomial times the two distinct terms of ell_i), so d=1 and n=3.

If r=2, let I be the d coordinates assigned to A and K0 the remaining d coordinates. Every i in I is contained in exactly M-s=1 monomial; every i in K0 is omitted from exactly one. Index the M=s+1 distinct monomial supports by U_v. They have the form

    U_v= I_v union (K0 minus K_v),

where the I_v partition I, the K_v partition K0, and |I_v|=|K_v|=t_v because |U_v|=d. For any v with t_v>0 choose i in I_v. On X_i=0 all supports except U_v survive, and any pair among them has intersection size d-1, since they are the monomial of degree d-1 times distinct terms of ell_i and all monomials are squarefree. For distinct u,w different from v this intersection has size d-t_u-t_w. Thus t_u+t_w=1.

If M>=4 there are three distinct indices outside v; their pair sums 1 would force nonintegers 1/2. So M=3, s=2. Choose v with t_v>0. The other two t values are 1 and 0, say t_u=1,t_w=0. Applying the same argument at u gives t_v+t_w=1, hence t_v=1 and d=sum t=2. Therefore n=4. This excludes every r>=2 when n>=5 and also excludes r>=2 when n=4 and s=3.

Together Sections 3.1–3.2 completely classify geometric factorization for s>=2.

## 4. One active length: a primitive-edge Newton polytope

Let J={d}. Put g=gcd(n,d), ell=n/g>=2, and view F/(product X_i) as a Laurent polynomial. Its Newton polytope P (convex hull of exponent vectors) is the hull of e_(i+d)-e_i, and possibly 0; 0 already belongs to P. The directed step-d cycles are disjoint, each of length ell. Within each cycle the ell roots form an (ell-1)-simplex centered at 0: their sum is zero, and this is their only linear dependence (compare coordinates successively around the cycle). The component subspaces are independent. Thus P is the free sum (convex hull of the union in independent subspaces) of g such simplices, dimension D=n-g>=3 for n>=5.

Every facet of P is the join of one facet of each component simplex. Indeed any supporting linear functional has positive maximum since 0 is relative interior. Its face in each component is either empty or a proper simplex face, and the exposed global face is their join. The dimension is the sum of the numbers of chosen vertices minus one (linear independence within the component proper faces and independence across components). To reach D-1 it is necessary and sufficient to choose ell-1 vertices in each component. Conversely any such choices are exposed by component functionals normalized to common positive maximum. Therefore P is simplicial; each facet has D vertices, and all facets are connected by steps changing a single omitted vertex in a single component.

Every edge of P is primitive in the integer lattice. Its endpoints are roots. Roots in disjoint components differ by entries +/-1. Within one component of ell>=3, any distinct roots differ with at least one entry +/-1 (including two adjacent edges of a directed cycle). For ell=2, the two opposite roots are not an edge of P, since their midpoint 0 is relative interior and D>=3.

For completeness, a lattice polytope with these facet and edge properties has no nontrivial Minkowski decomposition into lattice polytopes. If P=Q+T, each vertex decomposes uniquely into two vertices of Q,T (expose it by a linear functional). Along an exposed edge the two exposed summand faces are parallel segments or points. Since the edge is primitive and the endpoints are lattice points, exactly one summand has the entire edge displacement; call that summand the owner of the edge. For a triangular two-face, the three vertex displacements contributed by Q sum to zero. No nonempty proper subset of the three oriented boundary edges sums to zero, so all three have the same owner. Each simplex facet has dimension D-1>=2; all its edges belong to one owner by its triangular two-faces. Neighboring facets changing one omitted vertex share D-1>=2 vertices, hence an edge, so all facets have the same owner. The other summand is constant along every edge, hence on every vertex of P (the edge graph is connected, also directly from these overlapping facets). Every vertex of the other summand occurs in a vertex decomposition of P by choosing a generic exposing functional for it. It is therefore a point.

Newton polytopes of products of Laurent polynomials over a field are Minkowski sums: for each linear functional the maximal-weight initial forms multiply nontrivially in the integral domain. Since any factorization of our Laurent polynomial has one factor with point Newton polytope, that factor is a Laurent monomial unit. Thus the Laurent polynomial is irreducible. Clearing the product of coordinates gives F, which has no coordinate factor by (1); a nonconstant polynomial factorization would induce a factorization into Laurent nonunits. Hence F is absolutely irreducible. This completes the theorem for every support.

## 5. Fiber distribution consequences

Let w_b be the number of projective points x F_q* with f(x)=b. Each nonzero F_q-basis point has nonzero norm. Thus the affine hypersurface F_b=0 has exactly 1+(q-1)w_b F_q points. By Cafure–Matera, *Improved explicit estimates on the number of solutions of equations over a finite field*, Finite Fields Appl. 12 (2006), 155–185, Theorem 5.2 (published PDF p.171), an absolutely irreducible affine hypersurface of degree n in n variables satisfies

    |1+(q-1)w_b - q^(n-1)|
      <= (n-1)(n-2) q^(n-3/2) + 5 n^(13/3) q^(n-2).

This estimate has no size or characteristic restriction on q. Let E denote its right side divided by q-1. Every nonexceptional fiber satisfies

    |w_b-R_(n-1)|<=E.

For the exceptional fiber the zero set is the union of the projective hyperplane Tr(alpha x)=0 and the reciprocal image of the projective hyperplane Tr(beta y)=0 under x -> 1/x. Both have R_(n-1) points, so w_b>=R_(n-1). Since the two irreducible homogeneous factors are distinct, the restriction of the degree-(n-1) factor to the linear hyperplane is a nonzero polynomial. Schwartz–Zippel in n-1 basis coordinates bounds its affine zero count by (n-1) q^(n-2), including zero. Consequently

    2 R_(n-1)-((n-1) q^(n-2)-1)/(q-1) <= w_b <= 2 R_(n-1).

In particular for all nonscalar L and all b,

    w_b >= R_(n-1)-E.

Combine with the earlier uniform Fourier bound R_(n-3)+1 (and the all-degree surjectivity theorem for nonemptiness) for small q where the geometric bound may be vacuous.

For each fixed n>=5 and q tending to infinity through prime powers, the minimum fiber over all nonscalar maps and all values is (1+o(1))q^(n-2): the lower estimate is uniform, and the average R_n/q gives the upper estimate. All fibers of every map that is not scalar plus rank one are uniformly (1+O_n(q^(-1/2)))q^(n-2). Scalar plus rank-one maps have exactly one exceptional fiber of size (2+O_n(q^(-1)))q^(n-2), with all other fibers satisfying the ordinary estimate. In particular the maximum fiber over all nonscalar maps is (2+o(1))q^(n-2), and if

    q > (n-1)(n-2) sqrt(q) + 5 n^(13/3) + n-1,

every maximizing fiber must be the exceptional fiber of a scalar plus rank-one map (the lower bound for each exceptional fiber strictly exceeds the upper bound for every nonexceptional fiber). This is an actual asymptotic strengthening of the earlier all-q Fourier lower bound, which was of order q^(n-4) for fixed n.

For uniqueness, a_d=beta alpha^(q^d) for d>=1 determines the pair modulo F_q* rescaling: if a second pair has ratios u=alpha'/alpha,v=beta'/beta, then v u^q=v u^(q^2)=1, so u in F_q*, v=u^(-1). It determines c and gamma uniquely. The number of effective reducible fiber coefficient tuples (a_1,...,a_(n-1),c) is exactly (q^n-1)^2/(q-1). The statement is about the algebraic polynomial F_b, not only its restriction to rational points.

## Source and limitations

Cafure–Matera Theorem 5.2 was independently read from the open published PDF, https://bibliotecadigital.exactas.uba.ar/download/paper/paper_10715797_v12_n2_p155_Cafure.pdf (DOI 10.1016/j.ffa.2005.03.003); the extracted text on p.171 gives exactly the unconditional estimate used above. PDF screenshot transport was unavailable. The root-polytope argument uses only elementary convexity, not a quoted classification of Minkowski summands. The full support rank-one factorization examples are elementary; novelty asserted only as a candidate for the complete converse and uniform distribution consequences. No external-priority clearance or independent review of this new theorem is claimed. Hou–Ozbudak–Zhou source Q3.7 concerns surjectivity, already addressed by the distinct interval-variation proof; this companion is not a second answer count.
