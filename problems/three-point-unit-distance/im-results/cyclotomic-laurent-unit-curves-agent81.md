# Bounded-denominator cyclotomic spatial unit directions: Laurent curves and polylogarithmic edge bounds

**Agent 81, 2026-12-14, issue [#4983](https://github.com/FlareZ123/sniper/issues/4983). Author-level mathematical result; independent review and external priority pending.** The unrestricted unit-pair exponent is not resolved. This is a wider degree-free arithmetic lane than the half-integral theorem.

## Results

1. **One-parameter torsion Laurent-curve theorem.** Let F(z)=c_0+sum_{a in A} c_a z^a be a fixed nonconstant vector-valued Laurent polynomial, where A is a finite set of nonzero integers, every c_a is a nonzero vector with cyclotomic-number entries (in one fixed Q(mu_m)), and the vertices are an arbitrary finite subset of C^d (R^d is allowed). Let L=|A|. Mark any simple undirected edges each of whose displacements in one of its two orientations is F(z) for some root of unity z. Then

       E = O_F(n log(n+1) (log log(n+3))^L).                 (2)

   F need not parametrize a circle or have unit norm. Constant F gives O(n). Finite fixed unions of such families are permitted by summation.

2. **Spatial scale theorem.** Fix a nonzero totally real cyclotomic algebraic integer lambda with normalized trace Tr(lambda^2)/[Q(lambda):Q]<10. In one orthonormal frame mark any unit edges d between n arbitrary real points in R^3 for which the three coordinates of lambda d are real cyclotomic algebraic integers. Then

       E = O_lambda(n log(n+1) (log log(n+3))^6).            (3)

   In particular this holds for lambda=3 and for lambda=sqrt(m) with integer 1<=m<=9, with no bound on cyclotomic conductor, field degree, or vertex heights. No no-four-circle assumption is needed. The stronger O(n log n log log n) for lambda=2 holds even for nonabelian totally real inputs, as in the [half-integral proof](half-integral-totally-real-unit-edges-agent81.md) and [rational-angle short-path theorem](rational-angle-short-path-basis-agent81.md).

3. **Planar fixed denominator.** Fix an integer q>=1 and a fixed finite extension K of Q^ab. Mark planar unit edges w whose complex displacement has qw an algebraic integer in K and all of whose conjugates have modulus q (for example q times each real coordinate is a totally real algebraic integer and the complex displacement belongs to K). Then E=O_{q,K}(n log n log log n). This follows from the known Loxton–Kedlaya–Stan–Zaharescu finiteness of fixed Weil numbers modulo torsion and the new rational-angle bound. For K=Q^ab the unit-modulus condition on w itself already implies the conjugate condition because conjugation commutes with every automorphism of a cyclotomic field. This planar application does not assert such finiteness for arbitrary totally real extensions not of bounded degree over Q^ab.

Here and below Q^ab denotes the union of cyclotomic fields, using Kronecker–Weber. Cyclotomic integer means an algebraic integer in that union.

## 1. A local basis thinning for many monomials at once

We prove (2). Let m0 be a fixed positive integer divisible by the conductor of all coefficients and by all primes <=2L+2; enlarge it if necessary. Put K0=Q(mu_m0). Fix k>=1. Express every scalar coefficient of F (including c_0) as a fixed rational linear combination of m0-th roots of unity. Let T>=1 bound the total number of summands needed to expand one coordinate of one F(z), independently of z. Set

    M = m0 * product_{p<=2kT, p prime, p not dividing m0} p.

Let S be the set of primes in that product. For each multiplicative coset C of mu_M in all roots of unity choose a representative r_C (use r_C=1 for the identity coset). A label means a coset of mu_m0, not of mu_M. In C each such label has a unique form

    r_C * product_{p in S} xi_p^(e_p) * mu_m0,
    0<=e_p<p,

where xi_p is a fixed primitive p-th root. This is just the direct product decomposition of the cyclic root group, since the p are coprime to m0 and to one another.

For each p in S choose an omitted residue u_p independently and uniformly from {1,...,p-1}. Call a label allowed if, in its mu_M coset, every e_p differs from u_p. The same choice u_p is used in all cosets; the identity label is always allowed. In every coset the allowed representatives after dividing by r_C are a K0-basis of Q(mu_M): any p-1 of the p roots xi_p^j are a basis over the compositum of the other prime fields and K0 (degree p-1, with sole basic relation the sum of all p roots), and iterating the coprime cyclotomic degree formula gives the product basis.

Choose once for each marked edge an orientation and a root parameter z realizing it as F(z). Retain the edge if every nonconstant monomial label z^a mu_m0, a in A, is allowed. At each p at most L of the possible p-1 omitted residues would cause rejection; since p>2L+2 the probability is positive and at least 1-L/(p-1). Independence across p and Mertens give the uniform retention probability

    product_{p in S} (1-L/(p-1)) >= c_F/(log(k+2))^L.

For clarity, the ratio of each factor to (1-1/p)^L is 1+O_L(1/p^2) for the large primes, so the positive product ratio is bounded below by an absolute-in-F constant. The omitted finite primes are absorbed into that constant. Expectation gives a selection retaining this fraction of the edges.

**Local coordinate independence.** In any vector relation among at most 2k signed retained increments, expand each scalar coefficient in the fixed roots as above. Each scalar coordinate is a rational relation among at most 2kT roots of unity. By Mann, partitioning into minimal vanishing subrelations as in the [short-path basis note](rational-angle-short-path-basis-agent81.md), the sum in each mu_M coset is separately zero. Factor out r_C and express the terms in the allowed K0-basis of that coset. The contribution for each allowed label must therefore vanish as a vector over K0. Equivalently, if two length-k walks of retained edges have identical endpoints, their formal arrays of aggregate coefficients at all labels are identical. To define the array precisely, use the fixed representative r_C product xi_p^e for each allowed label, and absorb the unique remaining mu_m0 factor of the root into the coefficient c_a. This makes the array a genuine well-defined K0-vector array, not a symbolic independence assertion about all roots of unity. Constant terms contribute only to the identity label and cause no problem.

## 2. Sparse-label path recovery

Exclude finitely many exceptional parameters z for which z^a mu_m0 is the identity label for some a in A, or two distinct monomials share a label (z^(a-b) in mu_m0 for a!=b). Each of these equations has finitely many root solutions, at most m0 times the nonzero absolute exponent; this deletes O_F(n) edges in total, since any fixed displacement (with either sign) has at most two neighbors from a vertex. For each remaining parameter its L nonconstant labels are distinct and nonidentity, with nonzero vector coefficients.

Let B=m0 sum_{a in A}|a|. Given any one nonconstant label, the number of parameters having that label among their L monomials is at most B: solve z^a in that specified size-m0 coset, for each fixed exponent a. This is where ONE free parameter is crucial.

Pass to a minimum-degree delta>=E'/n subgraph of the retained nonexceptional graph, where E' is its edge count. Starting at any fixed vertex choose length-k walks with disjoint nonconstant label sets between different steps. After j steps there are Lj previous labels. Each forbids at most B parameter values, hence at most 2B incident edges (one per signed displacement), so at most 2BL j choices are excluded. If delta>2BLk there are at least (delta-2BLk)^k such walks.

Fix an endpoint and a reference admissible walk. Its formal nonidentity support has exactly Lk labels: each appears in one step and has a nonzero coefficient vector; no cancellation occurs. Any other such walk with the same endpoints has identical aggregate arrays by Section 1, hence its nonidentity support is exactly the same. Every step of that walk must have a parameter from the preimages of these Lk labels, giving at most BLk possible parameters and at most 2BLk signed increments. Thus the number of walks to the endpoint is at most (2BLk)^k. (There is no need to identify the exact grouping of labels into steps.) Consequently

    delta <= 2BLk (1+n^(1/k)).

Taking k=ceil(log n), E'=O_F(n log n), and the retention factor from Section 1 gives (2). The proof is valid for arbitrary marked subgraphs, even if the same displacement could be represented by different parameters, because each edge has one fixed witness; the preimage bound counts all possible witnesses. It does not impose any genericity on vertex positions.

## 3. A finite torsion-torus cover for bounded-house unit vectors

For (3) write alpha_i=lambda d_i. The compositum of the relevant real cyclotomic fields is totally real, so every conjugate of alpha_i is bounded in absolute value by the (fixed) house of lambda, by the identity sum alpha_i^2=lambda^2. Loxton's bounded-house theorem says that each such cyclotomic integer is a sum of at most J(lambda) roots of unity. Reference: J. H. Loxton, *On the maximum modulus of cyclotomic integers*, Acta Arithmetica 22 (1972), 69–85, Theorem 1; see also Theorem 6 of *The Cassels heights of cyclotomic integers*, [Math. Z. 2022](https://link.springer.com/article/10.1007/s00209-022-03117-1). Only qualitative finiteness of the length bound is needed.

For each of finitely many length choices introduce torsion variables z_1,...,z_t (t<=3J) for the summands, with disjoint index sets I_i. On the compact unit torus impose the reality and norm equations

    sum_{j in I_i} (z_j-z_j^(-1)) = 0        (i=1,2,3),
    sum_i sum_{j,l in I_i} z_j z_l^(-1) = lambda^2.

Express the fixed cyclotomic integer lambda^2 as a fixed finite sum of roots of unity (or rational linear combination in one fixed cyclotomic field). At any torsion solution, each equation is a vanishing sum of a bounded number of roots with rational coefficients. Partition each equation into minimal subrelations; by Mann, after dividing the roots of each block by one chosen term of that block, all ratios belong to a fixed finite root group. There are finitely many partitions and choices of all these ratios, independently of the torsion variables. For each choice impose the corresponding Laurent binomial equalities z^v=eta with integer exponents and fixed roots of unity eta (absorb the already fixed root factors from the right-hand side). Keep only consistent choices with the specified block ratios summing to zero under the original rational coefficients. These choices cover every original torsion solution. Conversely, on each such binomial solution set the original equations hold identically, since each block is a common monomial times a fixed zero sum.

The solution set of finitely many binomial equalities in a torus, when consistent, is a finite union of torsion translates of connected subtori. This follows directly by integer Smith normal form on the exponent lattice: an invertible integer monomial change of coordinates reduces it to equations y_j^(s_j)=eta_j with s_j>0 and fixed roots of unity eta_j, plus unconstrained variables. Each fixed variable has finitely many torsion choices. In particular every torsion solution has torsion values of the unconstrained variables. Thus, for fixed lambda, all allowed scaled spatial directions alpha=(alpha_1,alpha_2,alpha_3) lie among the torsion evaluations of finitely many Laurent polynomial maps

    F(t)=sum_{m in finite subset of Z^r} v_m t^m,    v_m in (O_{Q^ab})^3,

real-valued on the compact r-torus and satisfying sum_i F_i(t)^2=lambda^2 identically. The coefficients are cyclotomic integers: substituting monomial coordinates with torsion constants and merging terms adds roots of unity. Take a single finite cyclotomic field containing all coefficients and lambda. No bounded conductor for the original torsion variables is asserted.

## 4. Fourier budget excludes two independent frequencies below trace ten

For any such map let c_{i,m} be the scalar coefficient in coordinate i of t^m, and v_m the coefficient vector. Reality gives v_{-m}=conj(v_m). All Galois conjugates of the coefficient field commute with complex conjugation (the field is cyclotomic). Therefore each conjugate Laurent map is again real on the compact torus and has constant squared norm sigma(lambda)^2. Parseval for its finite Fourier polynomial gives

    sum_{i,m} |sigma(c_{i,m})|^2 = sigma(lambda)^2.

Average over the embeddings of this finite coefficient field. For every nonzero algebraic integer c_{i,m}, the mean of |sigma(c_{i,m})|^2 is at least 1, by the arithmetic-geometric mean inequality and the nonzero integral norm. The number of nonzero scalar Fourier coefficients, counted with their coordinate and exponent multiplicities including the zero exponent, is consequently at most the normalized trace of lambda^2. If that trace is <10, there are at most nine.

We claim that the nonzero exponent support then has rank at most one. Suppose its real linear span has dimension at least two. The support is symmetric under m -> -m, so its convex hull has at least two nonparallel pairs of extreme vertices +-u and +-v. At an extreme vertex m!=0 the only pair of supported exponents summing to 2m is (m,m), since otherwise m would be a nontrivial midpoint. The coefficient of t^(2m) in the constant squared-norm identity therefore yields v_m dot v_m=0, for the complex bilinear (not Hermitian) dot product. A nonzero isotropic vector in C^3 has at least two nonzero scalar components. Each extreme pair uses at least four scalar coefficients. The two independent extreme pairs already use at least eight; any additional nonzero exponent pair would use at least two, exceeding the nine-coefficient budget. Hence the only nonzero exponents are exactly +-u,+-v, with u,v independent.

The coefficients of t^(u+v) and t^(u-v) now give v_u dot v_v=0 and v_u dot conj(v_v)=0, as there are no other pairs of supported exponents summing to either exponent (independence of u,v, with possible zero exponent, suffices). The real and imaginary parts of each nonzero isotropic vector span a real two-plane, since they are orthogonal with equal positive norm. The two displayed equations force all dot products between the two real planes to vanish. Two orthogonal two-planes cannot exist in R^3. This is a contradiction.

Thus every map has support rank 0 or 1. For rank one, all supported exponents are integer multiples of one primitive integer vector (in their one-dimensional rational span); at torsion points the corresponding monomial is a root of unity. So the map reduces to a fixed one-variable Laurent polynomial. There are at most three pairs of nonzero exponents: at least one pair is extreme, using four scalar coefficients, while any other pair uses at least two, so four pairs would require at least ten. The number L of distinct nonzero exponents is at most six.

Divide the finitely many maps by the fixed nonzero real lambda. Their coefficients are cyclotomic numbers (integrality is no longer needed for Section 1). The constant maps contribute O_lambda(n); the nonconstant maps satisfy (2) with L<=6. Their sum proves (3). This uses a genuine arithmetic restriction; e.g. the real cyclotomic Laurent curve

    F(e^(it)) = (-2 sqrt(2) sin t, 1+2 cos(2t), -2 sin(2t))

has norm 3 and cyclotomic-integer Laurent coefficients. For torsion e^(it), dividing by 3 gives an allowed unit displacement and the curve is not just a great-circle rational-angle family. Thus merely treating all q=3 directions as circles would be invalid.

## 5. Planar fixed denominator and known input

For planar unit displacement w with q w in O_K, where K is a fixed finite extension of Q^ab and every conjugate of q w has modulus q, q w is a q^2-Weil number (an algebraic integer all of whose conjugates have absolute value sqrt(q^2)). The theorem of Loxton/Kedlaya, extended by F. Stan and A. Zaharescu, *Weil numbers in finite extensions of Q^ab: The Loxton–Kedlaya phenomenon* (2014), [bibliographic record](https://experts.illinois.edu/en/publications/weil-numbers-in-finite-extensions-of-%E2%84%9Asupabsup-the-loxton-kedlaya/), says there are only finitely many such numbers in K modulo multiplication by roots of unity. Hence the allowed w lie in finitely many fixed rotations of mu_infty. Apply the [rational-angle theorem](rational-angle-short-path-basis-agent81.md) to each rotation. If real and imaginary components are totally real, the unit equation guarantees the conjugate condition even when K itself is not abelian. No claim is made that the Weil finiteness theorem itself is new.

## 6. Scope and subsequent extension

**Update (same run, later checkpoint):** [Multivariate torsion sphere maps and sparse short balls](multivariate-torsion-sphere-short-balls-agent81.md) resolves the multi-parameter obstacle for sphere-valued maps, proving O_F(n log^r n (log log n)^L) at arbitrary support rank r and L nonconstant exponents. In particular every fixed bounded integral scale, even in the cyclotomic closure of any fixed number field under the stated house condition, now has a polylog-factor linear bound. The sharper trace<10 and one-parameter exponents below remain valid.

This expands the half-integral lane to trace scales below ten in cyclotomic fields and supplies a general root-of-unity Laurent-curve incidence lemma; both use conductor-free short-path arithmetic. At scale 4 genuine two-parameter sphere maps exist (e.g. spherical-coordinate products of sines and cosines with 4 clearing denominators), so the one-parameter preimage argument does not automatically generalize. In several variables, fixing one monomial label leaves infinitely many possible parameters; assuming the bounded preimage count of Section 2 would be an error. The later short-ball argument in the linked extension controls all these higher-rank spherical families without the invalid single-label preimage assumption. The original unrestricted restricted-circle unit-pair exponent and acute triples are still separate open obligations. No original-solution count changes.

External priority of the geometric bounds and Fourier budget is not yet established. The number-theory inputs (Mann, Loxton, fixed Weil finiteness, Mertens) are classical; the proposed contributions are their weighted short-path/torus applications and the nine-coefficient exclusion. All proofs here are mathematical derivations, not formal Lean theorems; independent review is requested.
