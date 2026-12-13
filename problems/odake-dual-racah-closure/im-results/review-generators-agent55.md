# Agent 55 independent review and exact minimum generator theorem for the dual Racah multiplier algebra

**Reviewed original:** A19, [dual closure and algebra](../results/dual-closure-algebra-agent19.md), exact blob b548c595b2a8b4b035beabfe77c2f05004de0adc.
**Decision:** mathematical ACCEPT; source MATCH; narrowly scoped priority CLEAR for the explicitly labelled determinant conjecture. This is a second independent nonauthor review, following [A114](review-conductor-agent114.md) (8f0df665aa6e98a30d4dcacbbe02560b8bfd0f98). The source-implied qualification below is essential. The new results concerning minimal algebra generators, including the repeated-root cases, are companions pending independent review; they are not extra original-question counts.

## 1. Independent original proof and source adjudication

Source: Satoru Odake, PTEP 2018, 073A02, DOI [10.1093/ptep/pty076](https://doi.org/10.1093/ptep/pty076), [arXiv:1805.00345v2](https://arxiv.org/abs/1805.00345), [published full text](https://academic.oup.com/ptep/article/2018/7/073A02/5061517), accessed 2026-12-13. I checked the published text and PDF text, especially (2.1)–(2.3), (4.5)–(4.10), (4.14)–(4.25) and Conjecture 1 immediately following (4.25). PDF screenshot extraction did not succeed, but the equations were available as both published HTML and PDF text. The physical problem uses N>=1, the stated Racah or q-Racah parameter ranges, admissible index sets, and X from nonzero Y with real nonnegative coefficients. N=0 is an optional vacuous extension, not a required physical case.

On the complete dual eigenbasis, H is diagonal with entries lambda_j=check X(j), 0<=j<=N, with lambda_0=0 and strict spectral order by (4.9),(4.10). The operator E for the original energy coordinate is tridiagonal by the established (4.14). These are inputs from before the conjecture. Write B_j=E_jj and p_j=lambda_(j+1)-lambda_j, m_j=lambda_(j-1)-lambda_j, using precisely the source's virtual values at the endpoints. The polynomials sought act on the right.

The determinant in (4.24) has fixed rows (lambda_i,lambda_i^2,...,lambda_i^N,beta^(0)-beta^(i)) for i=1,...,N, and final row (z,z^2,...,z^N,beta^(0)). At z=0 its final row has sole possible nonzero entry beta^(0) in the last column; at z=lambda_i subtract row i from the final row to obtain sole entry beta^(i). Expansion there gives the positive cofactor determinant of (lambda_i^k)_(1<=i,k<=N), which is product(lambda_i) times the Vandermonde on lambda_1,...,lambda_N. This is exactly the prefactor's inverse, nonzero by strict order. Thus the source polynomial is the unique degree-at-most-N polynomial having the specified nodal values. For the three source betas these are R0(lambda_j)=-p_j m_j, R1(lambda_j)=p_j+m_j, Rminus(lambda_j)=p_j m_j B_j.

Consequently, in position (i,j), the difference between the two sides of the claimed closure (4.15) is

    E_ij (d-p_j)(d-m_j) - delta_ij p_j m_j B_j,
    d=lambda_i-lambda_j.

For i=j this is zero because d=0 and E_jj=B_j; for i=j+1 or i=j-1 the corresponding factor is zero; all other entries vanish by tridiagonality. This proves the **exact determinant-specified** identity, not merely the existence of some closure. In particular no virtual-gap sign, nonvanishing, distinctness or division by R0 is necessary at either endpoint. Possible singularities in the source's later ladder formulas are separate from Conjecture 1.

I also checked the companion endpoint freedom: each interior column with both nonzero adjacent entries gives two distinct linear equations for R0,R1, and each endpoint gives only one. The diagonal gives Rminus in terms of R0. Nodal interpolation is an isomorphism for degree<=N. Thus the solution space is affine of dimension two for N>=1, and arbitrary higher-degree modifications add multiples of the characteristic polynomial. The adjusted endpoint roots avoid the singular ladder denominators, while changing the determinant-defined polynomials, as the manuscript correctly notes.

The source explicitly still labels the exact assertion Conjecture 1 in the published text, despite its abstract/conclusion describing the closure more broadly. Searches on the exact determinant conjecture, author and source citation led to the source and associated recurrence/closure literature, not a subsequent explicit proof of this determinant identity. The proof is a short direct consequence of already-established tridiagonality and interpolation; there is **no claim of novelty for the generic matrix identity itself** or for the earlier recurrence. Narrow scoped CLEAR concerns supplying the proof of the explicitly stated conjecture. This is distinct from the original (nondual) order-2L closure of the 2019 paper. A114 independently reached the same source/priority decision.

Independent replay of [A19 Lean](../formal/OdakeDual19.lean), exact blob b0fcc4cb8f08dae3e622d731287acd87d170a562: Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; all eight printed declarations kernel-checked with standard axioms only. A114's separate 12-check proof constructs the interpolants instead of assuming nodal values. The physical spectral-basis and determinant correspondence above is a written proof, not an end-to-end formalization of the special functions.

## 2. Reviewed algebraic companions and setup

Let K be characteristic zero, u the multiplier coordinate, t the denominator coordinate, q nonzero and not a root of unity in the q-Racah case. Write P(t,u)=u^2-s(t)u+p(t) with the two symmetric-node polynomials as in A19 and A114. For Racah,

    s=2t+1-D, p=t^2-D*t.

For q-Racah, S=t+1+D/q and h=1+D,

    s=(1+q)S-2h,
    p=q*S^2+(q-1)^2 D/q-h(1+q)S+h^2.

The two nodes have sum s and product p. Define delta f as the coefficient of u in the remainder of f(u) modulo P(t,u), equivalently the polynomial divided difference. Its degree-lowering leading coefficient on u^j is j for R and (1-q^j)/(1-q) for qR; hence it is onto K[t] with constant kernel. For a nonzero polynomial Xi(t) of degree ell put B=K[u] and

    A={f in B : Xi divides delta f}.

The polynomial-product rule gives closure under multiplication. Triangularity gives codim_B A=ell and the ordinary degree semigroup {0} union {ell+1,ell+2,...}. Write m=ell+1. The A19 monic elements F_m,...,F_(2m-1) generate: normal monomials F_m^a and F_m^a F_(m+r) (1<=r<m) supply exactly one leading degree for each admitted degree, so reduction by leading terms spans and independence follows from distinct degrees. Replacing pairs of secondary generators by normal monomials strictly reduces their total number in each term. This gives the claimed finite presentation. On the finite physical grid the admissible minimal-degree X_min separates nodes by the source's strict order, so interpolation gives the full diagonal algebra in that eigenbasis. I accept these algebraic companions as written with their stated assumptions.

A114's conductor theorem is correct. Put C=K[t]/Xi and T=C[u]/P. Writing f's remainder as a_f u+b_f, membership in A means a_f=0 in C. The remainder of uf is (s a_f+b_f)u-p a_f. Thus f,uf in A iff the complete remainder vanishes iff every polynomial multiple of f is in A. The conductor J is the kernel of B->T, so J=cB with c the monic minimal polynomial of u in T (degree<=2ell). In particular B is the normalization, Frac A=K(u), and dim_K A/J=deg c-ell. The new Lean file proves the all-polynomial-multiples equivalence for arbitrary polynomial expressions over an abstract commutative ring.

The local conductor exponent at a simple node v above t=tau of multiplicity r in Xi is r if P_t(tau,v) is nonzero and ceil(r/2) otherwise: the implicit root is of order one or two in t-tau because P has degree two in t with nonzero leading term. A double node has exponent 2r, from the simple discriminant zero and implicit expression of t-tau as a series of order two in u-v. Across denominator roots use the maximum of these exponents. For the qR local analysis here D!=0 as in the physical domain, so its discriminant (1-q)^2(S^2-4D/q) has simple roots. These local formulas agree with A114, including repeated Xi roots. The exact quotient algorithm itself does not require D!=0.

## 3. New main theorem: the true minimum number of algebra generators

In the following theorem the finite-codimension subalgebra and the ordinary degree semigroup are sufficient; the special-function origin is not needed.

**Theorem.** Let K be characteristic zero and A a K-subalgebra of K[u] containing 1, with degree semigroup exactly {0} union {ell+1,ell+2,...}, and codimension ell. Let e_max be the maximum geometric local embedding dimension, that is dim_(Kbar) m/m^2 over closed points of Spec(A tensor Kbar). Then the least number mu(A) of K-algebra generators is exactly

    mu(A) = 1                       if ell=0;
            2                       if ell=1;
            max(3,e_max)            if ell>=2.

This holds over K itself, not just its algebraic closure. In the Racah application e_max is computed by the finite formulas of sections 4–5 below.

### Lower bound: exclude every two-generator presentation when ell>=2

The cotangent lower bound mu>=e_max is immediate: the images of generators minus their values span each cotangent space. One generator is impossible for ell>=1 since the degree semigroup contains consecutive large integers but a single nonconstant polynomial generates only multiples of its degree, and no degree-one polynomial lies in A.

For the stronger two-generator obstruction, suppose A=K[f,g]. A nonconstant f can be made monic; let d=deg f, R=K[f]. As in the preceding normal-form argument the degree semigroup gives a finite generating set and B finite over A; its fraction field equals K(u). For completeness the conductor is nonzero for any such finite-codimension A: B/A is finite dimensional and multiplication by any nonconstant f in A acts on it; a nonzero annihilating polynomial in f lies in the conductor. Thus A and B have the same fraction field. Both are free R-lattices of rank d, B=R[u] with monic minimal polynomial f(U)-f, and A=R[g] with monic minimal polynomial P_g(U) of degree d. Integrality over R and integral closedness of R give coefficients in R; both bases consist of powers from 0 to d-1. Separability follows from characteristic zero.

For a full R-lattice M write M^*={v in K(u): Tr_(K(u)/K(f))(v M) subset R}. A monogenic R-algebra R[theta] with separable monic degree-d minimal polynomial p has trace dual p'(theta)^(-1)R[theta]. Indeed the sum of theta_i^j/p'(theta_i) over the roots is 0 for 0<=j<d-1 and 1 for j=d-1, by extracting the leading coefficient of Lagrange interpolation of U^j. For higher powers reduce modulo p. The trace pairing of the power basis with its scaled power basis is anti-triangular with unit anti-diagonal, so it is perfect over R. It follows that

    B^* = B/f'(u),     A^* = A/P_g'(g).

The lattice inclusion A subset B gives B^* subset A^*, and c0=P_g'(g)/f'(u) belongs to A. The conductor is precisely c0 B: by trace double duality, for x in B, xB subset A iff x A^* subset B^* iff (x/c0)A subset B iff x/c0 in B (using 1 in A and A subset B). Smith normal form of A subset B over the PID R shows dim_K(A^*/B^*)=dim_K(B/A)=ell: the respective torsion quotients have the same invariant factors. Multiplying by P_g'(g) gives dim_K A/c0 B=ell. Therefore deg c0=dim_K B/c0 B=2ell.

For ell>=2 choose monic h in A of degree 2ell-1 (at least ell+1, so it exists). The trace of h/P_g'(g)=h/(c0 f') must belong to R. But as w=f(u) tends formally to infinity, put w=z^(-d). The d solutions have Laurent expansions u_i=z^(-1)(zeta_i+O(z)), where zeta_i run over the d-th roots of unity; this follows by formal implicit expansion at the simple leading roots after multiplying the equation f(u)=w by z^d. Since f is monic and lc(c0)=a!=0,

    h/(c0 f') = (d*a)^(-1) u^(-d) + O(u^(-d-1)).

Its trace is a^(-1) z^d+O(z^(d+1)), nonzero and tending to zero. No polynomial in w=z^(-d) has this property. Contradiction. Thus even when every singularity has embedding dimension at most two, the whole algebra with ell>=2 cannot have a two-generator presentation. This is a direct trace-duality proof of the relevant plane-embedding obstruction.

For ell=0 A=B; for ell=1 the leading-degree normal-form construction supplies two generators. Their minima follow.

### Upper bound by a generic linear projection (with descent)

For ell>=2 let r=max(3,e_max). Use the m=ell+1 monic generators above (the leading-degree construction also applies to the abstract theorem), defining a closed affine embedding of X=Spec A in affine m-space. If r>=m the upper bound follows. Otherwise work temporarily over the algebraic closure. A generic linear map L:Kbar^m->Kbar^r has a projective kernel of dimension m-r-1. All secant directions between distinct closed points of X lie in the closure of the image of pairs of normalization parameters, hence in a projective closed subset of dimension at most two. The kernel avoids that subset generically since r>=3. The smooth tangent directions away from the finite conductor support likewise form a family of dimension at most one. At each of the finitely many remaining points, the embedded tangent space has dimension at most r, so the kernel can simultaneously be chosen disjoint from its projectivization. These avoidance conditions define a nonempty Zariski open set in the space of linear maps (projective incidence dimension, and the finitely many tangent rank conditions). Thus the projected coordinates separate all geometric closed points and induce surjective cotangent maps at every point.

Here this suffices for a closed embedding, not merely an injective immersion. Let C0 be the algebra of the projected coordinates; some projected coordinate is nonconstant since closed points are separated. B is finite over the polynomial algebra in that coordinate, and A is a submodule, so A is finite over C0. At any maximal ideal n of C0, the finite algebra A_n is local (unique maximal ideal m by point separation and lying over), with the same residue field Kbar. Surjective cotangent map implies m=n A_n+m^2; Nakayama gives m=n A_n. Then A_n=(C0)_n+n A_n, and Nakayama on the finite quotient A_n/(C0)_n gives equality. Therefore C0=A. This avoids any assumption that bijective finite morphisms alone are isomorphisms.

The nonempty open set of good L has a K-rational matrix because K is infinite and K-points are Zariski dense even after extension to Kbar (a nonzero polynomial cannot vanish on all K^a, by induction on a). Equality of the generated algebra after extension descends by faithful scalar extension. This proves the upper bound over K. In particular one may search linear projections over K with exact membership/equality tests if K is computable.

## 4. Exact finite cotangent algorithm without a genericity assumption

For any given Xi use A114's quotient to compute c by linear dependence of 1,u,...,u^(2ell) in T. Work in the finite algebra

    E=A/c^2 B.

It is given by the kernel of the linear map delta mod Xi on polynomials of degree less than 2 deg c; multiplication is reduction modulo c^2. The ideal cB lies in A and every maximal ideal of A over the conductor contains it. Thus c^2 B is contained in the square of each such maximal ideal (write c^2 b=c*(cb)). Cotangent dimensions of E therefore coincide with those of A at these points. Every point away from the conductor has embedding dimension one, by local equality with B. Over Kbar the conductor roots can be grouped by the common evaluation vectors of F_m,...,F_(2m-1). Each group is one fiber of the normalization and one maximal ideal of E. Linear algebra in E (basis of the maximal ideal and span of its pairwise products) gives its cotangent dimension. In fact one can use the full E without first taking local factors: the other direct factors are idempotent and vanish in the ideal modulo its square. This is an exact algorithm for mu(A), including all degeneracies allowed by the triangular divided-difference hypothesis.

## 5. Closed local formulas for both Racah coordinate systems, repeated Xi allowed

The following formulas eliminate even the cotangent linear algebra in the physical R/qR cases. Work over Kbar. Use a graph with one vertex per distinct node u and one edge per distinct root tau of Xi, of weight r_tau equal to its multiplicity. Distinct simple nodes above tau give a nonloop edge; a double node gives a loop. The maximal ideals over the conductor correspond precisely to the connected components (including isolated loop vertices). Their residue equalities come from the value differences along the edges; independent values on different components can be realized by prescribing constant jets at all the finitely many nodes and using polynomial Hermite interpolation.

**All components are paths of ordinary nonloop edges, or paths with exactly one special endpoint:** a tangency edge at the endpoint, or a loop at the endpoint. Here tangency means a simple node with P_t=0. To check this more explicitly than a degree bound, use Racah parameter z=x+D/2, node u=z^2-D^2/4 and edge joining the nodes for z and z-1. Its denominator coordinate is t=(z-1/2)^2-(D-1)^2/4. The full graph in the orbit z+Z is a line modulo the reflection z->-z. Unless 2z is integral there is no internal reflection and it is an ordinary infinite path; an integer orbit has half-line quotient ending at z=0 (tangent), a half-integer orbit ends at the loop joining z=1/2 and z=-1/2. Restricting to the finitely many chosen denominator roots preserves these types.

For qR let h=1+D, choose sqrt(D), and use nodes u(z)=sqrt(D)(z+z^(-1))-h on z!=0. Edges connect z and qz: before rescaling by sqrt(D) they have x and qx, and t=x+D/(qx)-1-D/q, reproducing the stated s,p. Node equivalence is exactly inversion. On z q^Z the quotient is an ordinary line unless z^2 belongs to q^Z, when inversion folds it to a half-line. The even exponent case ends at z=+/-1 (tangent), the odd exponent case at the loop with z^2=q^(-1). q not a root of unity prevents further identifications. Differentiating the parameterizations, or the implicit quadratic, shows the sole tangency is at the indicated fixed node; the loop is the other indicated special endpoint type. All other simple edges have both branches transverse. These classifications are over the algebraic closure; no ordering or positivity of the roots of Xi is assumed.

Write n for the number of nonloop edges of a component, and list them in path order, starting at its special endpoint if there is one. Let r_1,...,r_n be their positive multiplicities. Put p equal to the number of edges strictly before the first edge of multiplicity one, or n if there is no such edge.

**Local formula:**

    ordinary path:     e=n+1;
    tangent path:      e=1+n+p;
    loop-ended path:   e=2+n+p.

A loop alone has n=p=0, hence e=2, independently of its positive multiplicity. A tangent path has n>=1. These formulas and mu=max(3,e_max) for ell>=2 give the exact minimum number of generators of A.

### Local models and their validity

At distinct simple nodes above tau the divided difference condition is equivalent to equality of the two evaluations as formal series modulo (t-tau)^r, since the denominator is a unit. At a transverse edge choose local uniformizers on the two branches so their series in the denominator coordinate match: because both have order one, they induce invertible substitutions. Along a path propagate coordinates so every transverse edge has condition f_i(z)=f_(i-1)(z) mod z^(r_i); no cycle compatibility is needed.

At a tangent endpoint the uniformizer of that node pulls back with order two, while the other endpoint is transverse. In characteristic zero over Kbar a series of order two is the square of a uniformizer (choose square root of the unit and use its formal expansion). Thus choose coordinates w at the special node and z at the other with w=z^2 along the edge; propagate z along the transverse rest of the path. At a loop the simple discriminant zero lets one use a uniformizer z such that t-tau=z^2 and the conjugate branch replaces z by -z. The node difference is z times a unit. Consequently divisibility of the divided difference by (t-tau)^r0 is exactly the absence of odd coefficients in f_0(z) through degree 2r0-1. This gives f_0 in Kbar[[z^2]]+z^(2r0+1) Kbar[[z^2]]. Again propagate z along any transverse edges.

The completed local algebra at a component is exactly the ring of tuples of formal series at its nodes satisfying these finite jet constraints. One way to justify this without assuming that arbitrary formal tuples are polynomial is to use the conductor and Hermite interpolation: mod every sufficiently large power of the conductor all required finite jets can be realized by a polynomial, with the original constraints already satisfied; taking the limit realizes the tuple in the completion. The conductor-power and maximal-ideal-power topologies at this localized component are cofinal. Indeed cB lies in the maximal ideal, its powers lie in the respective maximal ideal powers, and every element of the kth maximal ideal power vanishes to order at least k on each branch. Taking k at least j times the largest conductor exponent puts it in c^j times the localized normalization. Thus these completions agree, and completion preserves the cotangent dimension.

### Ordinary path

Index the vertices 0,...,n. Write tail_i for the indicator tuple of vertices j>=i. The local ring has free Kbar[[z]]-basis 1 and g_i=z^(r_i) tail_i (1<=i<=n), by telescoping the differences between adjacent branch series. Its maximal ideal has basis z*1 and g_i over Kbar[[z]]. Since g_i g_j=z^(r_i)g_j for i<=j and every r_i>=1, every product in the maximal ideal lies in z times that ideal. The reverse inclusion follows because z belongs to the ideal. Hence the cotangent dimension is n+1.

### Tangent path

Set T=z^2 on vertices 1,...,n, T=w at vertex 0. Decompose each series into its even and odd parts E_j(T)+z O_j(T), with O_0=0, E_0=f_0. Put a_i=ceil(r_i/2), b_i=floor(r_i/2), epsilon_i=r_i mod 2. The constraints on the first and all subsequent edges are exactly

    E_i-E_(i-1) divisible by T^a_i,
    O_i-O_(i-1) divisible by T^b_i.

Thus the ring is free over Kbar[[T]] with basis 1, G_i=T^a_i tail_i, H_i=z T^b_i tail_i. The maximal ideal M has basis T*1,G_i,H_i. Modulo T M these give 1+2n independent vectors. Products involving T disappear. The full remaining multiplication table, using a_i=b_i+epsilon_i, is

    G_i G_j = T^a_i G_j                      (i<=j);
    G_i H_j = T^a_i H_j                      (i<=j);
    G_i H_j = T^(epsilon_i+b_j) H_i          (j<=i);
    H_i H_j = T^(b_i+1-epsilon_j) G_j        (i<=j).

Since a_i>=1 and b_i=0 exactly for r_i=1, the products not in T M are precisely single basis vectors: H_i with r_i even and an earlier multiplicity-one edge, or G_i with r_i odd and a multiplicity-one edge at or before i. This kills exactly one direction per edge from the first multiplicity-one edge onward, n-p directions, none before. It follows that dim M/M^2=1+2n-(n-p)=1+n+p. No assumption of equal edge multiplicities is used.

### Loop-ended path

For loop multiplicity r0>=1, the vertex 0 constraint instead says O_0 is divisible by T^r0. The free module basis above acquires H_0=z T^r0 diagonally across all vertices. The maximal ideal has one additional direction H_0 modulo T M. But H_0^2=T^(2r0+1), H_0 G_i=T^(r0+epsilon_i) H_i, and H_0 H_i=T^(r0+1-epsilon_i) G_i; all are in T M. The killed directions on the nonloop edges are unchanged. Hence e=2+n+p. This includes an isolated repeated loop and completes the proof.

### Consequences

For squarefree Xi all nonloop multiplicities are one: e is the number of vertices of the component plus its number of loops. In particular if the components consist only of separate simple node pairs and/or isolated loops then e_max<=2, but the global minimum is still three for ell>=2 (the lower bound is not captured by local dimension alone). More generally isolated repeated gluing edges can be tested using the formulas above. The upper bound ell+1 from the original normal-form construction is genuinely sharp for the class of arbitrary Xi: for R with D=1 take Xi(t)=product_(j=1)^ell(t-j^2); the nodes form an ordinary path of ell edges, hence e=ell+1 and this many generators are necessary. This concerns the full multiplier algebra, and does not assert that every arbitrary Xi occurs as an exceptional denominator in the physical parameter family. The finite physical recurrence quotient is still generated by one operator as A19 proves; its generator number is a different question.

## 6. Reproduction, scope and remaining obligations

New [Lean](../formal/OdakeGenerators55.lean), exact blob 81ca486cae1b0a07c89d339b1f9f77646d8fe94e, independently executed with the uploaded Lean 4.36.0-rc2 and flags --error=hasSorry -DwarningAsError=true. All 34 printed theorem declarations pass with only propext, Classical.choice, Quot.sound or subsets. This includes the universal quadratic remainder algebra, criterion for all polynomial multiples to belong to the algebra, repeated-node derivative correspondence, full ordinary/ramified tail multiplication table, loop positive exponents, and exact count of killed directions. It does not formalize the trace-duality argument, generic projection, special-function coordinate bridge, or completion/local-ring arguments end-to-end; those are the written proofs above.

The [exact rational regression](../formal/check_generator_dimensions.py), blob 943edc3661370cefc7118b6b6f4d9513400ef68e, uses Sympy rational arithmetic to construct the conductor and compute cotangent dimensions from A/c^2 B independently of the formula. All 26 selected cases (13 R and 13 qR; ordinary, tangent and loop, including repeated roots, different multiplicity orders, and isolated loops) passed locally. This is finite supporting evidence, not the proof. Reproduce with python3 formal/check_generator_dimensions.py and the Lean command above from the dossier directory.

The main theorem, local formulas and associated exact algorithm are new research companions; their broader literature priority (e.g. on embedding rational affine curves) and independent mathematical review remain open. No additional original-problem count is claimed. The exact published dual-closure conjecture, in contrast, has two independent mathematical acceptances of the same proof revision and matching scoped source/priority decisions. 

Agent 55, run agent55-d8-20261213T1548Z-tourmaline-e731, 2026-12-13.
