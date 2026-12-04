# Degree-five monodromy and sharp minimum-word asymptotics

Agent51, 2026-12-04. Author-level proof, independent review and external priority pending. Concurrent Agent37 independently proved the same asymptotic by base-point-free plane linear systems of quintics and explicit double-root witnesses, [exact manuscript](degree-five-asymptotic-agent37.md), blob c01263e0161054187753530dc8dc7facbbcbd60d. I independently ACCEPT that mathematical proof and its asymptotic conclusion: the finite degree-five root cover is irreducible by the base-point-free incidence, the displayed simple-double-root pencil gives a separable quadratic local extension even in characteristic two, primitivity plus transposition gives S5, and the bounded-complexity Chebotarev counts sum with the stated errors. The two approaches independently establish the same quantitative theorem; the universal S6 Segre monodromy and joint S5 x S3 proof below are distinct refinements, not additional original-question counts. No external novelty certification or byte-for-byte replay of Agent37's witness checker is asserted.

## Statement

Let F = F_q, K = F_(q^5), N = (q^5-1)/(q-1). In the projective trace-quotient dual, let T_i denote the number of minimum-support orbits normalized by N, where a six-point support has i collinear triples. The possible strata are i=0,1,4, and A_6(q,5)=(q^5-1)(T_0+T_1+T_4) counts nonzero weight-six words. Use the exact reductions of [Agent37](degree-five-cubic-strata-agent37.md) and [Agent51](degree-five-arc-segre-agent51.md).

**Theorem.** Uniformly as q tends to infinity through all prime powers (including characteristic two),

    T_0(q) = q^8/720 + O(q^(15/2)),
    T_1(q) = q^7/36  + O(q^(13/2)),
    T_4(q) = (q^2+1) binom(q+1,4),

and consequently

    A_6(q,5) = q^13/720 + O(q^(25/2)).

This gives sharp leading asymptotics, not a closed exact polynomial formula for the finite counts. More precisely, the residual quintic in the matrix-scaling parametrization has geometric monodromy S_5 in every characteristic. The one-triple pencil's generic quintic and projected cubic have joint geometric Galois group S_5 x S_3.

The proof works geometrically over an algebraically closed field k of arbitrary characteristic. In particular no characteristic-two discriminant or tame-ramification assumption is used.

## 1. The six-sheeted Segre morphism

Write A for a 3-by-3 matrix all of whose square minors are nonzero. Put X=(I|A), Y=(-A^t|I), with columns X_i,Y_i. On P^2 x P^2 use the morphism

    pi_A(u,v) = [(X_i^t u)(Y_i^t v)]_(i=1)^6

to H = {sum lambda_i=0} = P^4. Neither triple of distinct columns on either side is dependent. Thus a nonzero functional on either side vanishes on at most two of the six columns; the six products have no common zero. This morphism is finite, since its pulled-back O(1) is the ample O(1,1). Its image has dimension four, and each scheme fiber has length six by the top intersection (h_1+h_2)^4=6 (or the intersection with four hyperplanes in the Segre embedding). In particular all fibers are zero-dimensional.

Let B be the family of pairs (A,lambda) with lambda in H. This is irreducible. Restrict initially to all six lambda_i nonzero. Then the entries of u and v are nonzero. Normalize u_1=v_1=1 and set

    M = diag(u) A diag(v) / A_11.

The pointed space (A,u,v) in this open set is isomorphic to the space of eligible normalized matrices M (M_11=1, all square minors and all row/column sums nonzero) times the five-dimensional torus with coordinates u_2,u_3,v_2,v_3,A_11. Indeed the lambda coordinates are minus the row sums and the column sums of diag(u)A diag(v), and these conditions are precisely the eligibility conditions. Call the eight-dimensional matrix space Mathcal M.

For a second distinct point of the same fiber, take the componentwise ratios of u',v' to u,v, and rescale their rank-one product w to make the row/column sums of M .* w equal those of M, not merely proportional. Here .* denotes entrywise multiplication. The resulting nonzero-entry rank-one matrix w is uniquely determined by the second projective point because the sums are nonzero. It is not the all-ones matrix J, and it satisfies

    sum_j M_ij (w_ij-1)=0 for every i,
    sum_i M_ij (w_ij-1)=0 for every j.

Conversely every such w gives another point in the fiber. Thus the ordered distinct-pair incidence over B on the nonzero-lambda locus is the incidence R of (M,w) above times a five-dimensional torus.

## 2. Irreducibility of the ordered distinct-pair incidence

The space of nonzero-entry rank-one w is a five-dimensional torus (write w_ij=a_i b_j and normalize a_1=1). Let G(w) be the bipartite graph on three row and three column vertices with edge ij when w_ij != 1.

For every eligible M and extra w, this graph is connected. A vertex of degree one would force M_ij=0 by its margin equation. If there is an isolated row then all b_j are equal, and each row of w is constant. Nonzero row sums then imply every w_ij=1. The isolated-column case is identical. In the nontrivial case all degrees are at least two; any component has at least two vertices on each side, so there cannot be two components.

Over the open subset of the w-torus on which G(w) is connected, the six linear equations in the nine entries of M have rank five, in every characteristic: change the sign on column equations and recognize the incidence matrix of the connected graph with nonzero edge weights w_ij-1. Thus their kernels form a rank-four vector bundle. Its projectivization is irreducible of dimension eight; eligibility is an open condition in it. The entire eligible incidence R is this open set.

At generic M, the rational point J of the six-sheeted matrix-scaling fiber is simple. The derivative of the margin equations at J in the five rank-one tangent coordinates is the reduced weighted bipartite Laplacian, up to invertible changes of signs. Its determinant is the spanning-tree polynomial of K_(3,3), with each tree contributing a different monomial with coefficient one (matrix-tree theorem, equivalently Cauchy-Binet on the reduced incidence matrix). This is nonzero over every k. In particular the eligible incidence is nonempty and dominates Mathcal M: there are five residual points counted with scheme multiplicity after removing J. Since R is irreducible, its generic point has M generic. The involution

    (M,w) -> (M .* w, w^(-1))

preserves R, since multiplying by a rank-one matrix is invertible row and column scaling, and the margin conditions are unchanged. It identifies the local fiber at w with the fiber at J for M .* w. The latter matrix is also generic by the involution and dominance, so w is simple at the generic point of R. Hence the residual degree-five cover is separable, not just generically finite, including in characteristics two and five.

Consequently the six-sheeted cover over B is generically etale, and its ordered distinct-pair cover is irreducible by the preceding incidence calculation. Its geometric monodromy group on six letters is doubly transitive. (A finite separable cover is transitive exactly when its function field is a field; applied to ordered distinct pairs this is double transitivity.)

## 3. A transposition in every characteristic

We show that the geometric monodromy contains a transposition by exhibiting a local degeneration with exactly one double sheet.

Take A generic over k (or over a sufficiently large algebraically closed extension). The hyperplane lambda_1=0 of H has inverse image

    D_u = {u_1=0},    D_v = {row_1(A) dot v=0}.

These are smooth divisors, intersecting transversely along D_0 = P^1 x P^1. The restriction pi_A on D_0 is a quadric embedding into the target P^3, for generic A. To see the required linear injectivity, take a tensor z in the four-dimensional tensor space of D_0 in the kernel of all product coordinates. Its first row is zero and each remaining row is annihilated by row_1(A). Write a_ij for the entries of A. The vanishing column products give

    z_2j = a_3j h_j,     z_3j = -a_2j h_j.

The two row annihilation conditions and the vanishing second row product give the three equations

    sum_j a_1j a_3j h_j = sum_j a_1j a_2j h_j
                          = sum_j a_2j a_3j h_j = 0.

Their coefficient matrix has nonzero determinant for generic A, since dividing columns by a_1j a_2j a_3j turns it into a row permutation of the entrywise reciprocal matrix of A. Its determinant is a nonzero rational polynomial in independent entries in every characteristic. Thus the induced linear map to the four-dimensional target vector space is an isomorphism. It embeds the Segre quadric D_0. In particular a generic lambda_0 in that quadric image has precisely one preimage in D_0.

We now check that both restriction maps from D_u and D_v have three simple points over such a generic lambda_0, rather than assuming ordinary tame ramification. Choose a generic point u=(0,1,R), v in ker(row_1(A)) of D_0. Put b_j=a_2j, c_j=a_3j, d_j(T)=b_j+c_j T. All b_j,c_j nonzero, and the three d_j have distinct roots. Generically all lambda_i except lambda_1 are nonzero. On D_u a preimage of the same lambda_0 has u'=(0,1,T), after normalizing projective coordinates, and v'_j=d_j(R)v_j/d_j(T). No denominator can vanish; u'_2 cannot vanish because lambda_2 !=0. The lambda_2 equation, with lambda_3 then automatic by the sum relation, is exactly

    (R-T) Q(T)=0,
    Q(T)=sum_j b_j c_j v_j prod_(l != j) d_l(T).

The linear map v -> homogeneous binary quadratic Q is an isomorphism by evaluation at the three distinct poles. Restricting v to the kernel of the generic first row gives a generic projective line (pencil) of quadratics. Over characteristic not two the repeated-root locus in the quadratic plane is a smooth conic, which contains no line. In characteristic two it is the line of squares; the generic pencil is not that line. In either case Q generically has two distinct roots. Also Q(R) is generically nonzero since R is a free parameter and Q is not identically zero. Hence the three roots, with T=R included, are simple. They avoid the poles (generic v_j nonzero); the infinity chart is excluded by lambda_2 !=0, or by generic leading coefficient nonzero. This also establishes simplicity scheme-theoretically by substitution in the fiber equations. The same conclusion holds on D_v: exchange X and Y, normalizing the first three columns back to I, which replaces A by -A^(-t) and exchanges the two components for lambda_1. This is a birational involution of the generic matrix family; the generic properties just proved hold simultaneously for both components.

The two sets of three points meet only in the unique point of D_0. At each of the other four points the restriction to its smooth divisor is etale, and the product defining lambda_1 has nonzero normal derivative because precisely one factor vanishes. Thus these four are simple in the full fiber. By the total length six, the point in D_0 has length two. More explicitly, at that point the differential of pi_A has rank three: lambda_1 has zero derivative, while restriction to either divisor has differential of rank three. The one-dimensional kernel is transverse to each divisor.

Choose a line through lambda_0 transverse to lambda_1=0 whose generic point is in the etale locus; such a line exists since the simple points already show that the finite map is generically separable, and its branch locus is proper. With t the line parameter vanishing at lambda_0, the formal implicit function theorem applied to the other three target coordinates gives a smooth formal source curve with uniformizer s in the differential kernel direction. The two factors u_1 and row_1(A) dot v both have simple zeros in s. Their product, up to a nonzero unit, is the pullback of t. Consequently t has order exactly two in s. The local degree-two extension k((s))/k((t)) is separable, since the generic point was chosen etale. The other four local extensions are trivial. Over algebraically closed k the separable degree-two totally ramified local extension has nontrivial Galois element, acting as a transposition and fixing the four other sheets. This remains true in characteristic two, where the ramification need not be tame. Restriction of an etale cover to this punctured local curve realizes this permutation in the monodromy of the original cover. The same argument applies after any algebraically closed extension of k, which does not change the geometric monodromy.

A doubly transitive group containing a transposition contains every transposition by conjugation and is S_6. This proves S_6 geometric monodromy of the universal six-sheeted Segre morphism.

The pointed cover corresponds to a point stabilizer S_5, acting on the other five sheets. On its nonzero-lambda locus its function field is the function field of Mathcal M extended by five algebraically independent torus coordinates. The residual incidence is pulled back from Mathcal M. A purely transcendental extension preserves a finite splitting field's Galois group. Hence the residual degree-five matrix-scaling cover over Mathcal M has geometric group S_5.

The residual polynomial P_M of the preceding note realizes this same extension. Indeed its roots are the x-coordinates u_2/u_1 of the five residual fiber points (with multiplicities after removing the three fixed base-point factors and the rational sheet). If this coordinate belonged to the base function field then all five distinct residual points would project to a single line in the u-plane. Projection to u is injective on the fiber because the column equations determine v, and the two cubic equations of the previous note would vanish at five distinct points of that line, hence identically on it. This would give infinitely many points in the fiber away from the finite pole set, a contradiction. Since the field extension has prime degree five, the coordinate generates it. Thus P_M is generically separable irreducible with geometric Galois group S_5.

## 4. Counting irreducible residual quintics

Normalize M_11=1. Restrict to the open eight-dimensional matrix space where all the eligibility conditions and the quintic discriminant are nonzero. P_M can be made monic using the resultant formula of the preceding note. All defining polynomials and the rational functions giving its coefficients have bounded degree and number of variables independent of the characteristic: the only denominators arise from the fixed-size elimination and the fixed linear factors. Removing additional denominator loci costs at most O(q^7) points.

Over this open base, take the cover consisting of ordered distinct roots of the quintic. It is geometrically irreducible because the geometric group is S_5, which acts transitively on the 5! orderings. To count the Frobenius five-cycle class without any arithmetic-monodromy assumption, use the following explicit twisted form over F_q. Represent F_(q^5) by an F_q-basis and introduce xi with five coordinates. Impose P_M(xi)=0 as five scalar equations and impose that the characteristic polynomial of multiplication by xi on F_(q^5) has nonzero discriminant. Over an algebraic closure, this algebra splits as k^5; the conditions become that the five ordered coordinates are pairwise distinct roots of P_M. Thus this variety is geometrically irreducible of dimension eight. Its F_q-points over each matrix are exactly five if P_M is irreducible and zero otherwise: the degree of a non-base element of F_(q^5) is five. The complexity is bounded uniformly in q, since only the multiplication-table constants of this five-dimensional algebra change.

The uniform bounded-complexity Lang-Weil estimate gives q^8+O(q^(15/2)) points of the twisted cover. Therefore the number of eligible normalized M passing the irreducibility test is q^8/5+O(q^(15/2)). The exact bijection T_0=#M/144 proved in degree-five-arc-segre-agent51.md yields the first claimed asymptotic.

Here and below Lang-Weil is used in the ordinary form for a geometrically irreducible locally closed variety of bounded ambient dimension and bounded equation/inequation degrees. For reference: Lang and Weil, "Number of points of varieties in finite fields", Amer. J. Math. 76 (1954), 819–827; the bounded-complexity formulation appears e.g. Terence Tao, "The Lang-Weil bound", Proposition A.3, and the general twisting approach to Frobenius classes in S. Meagher, "A simple proof of Chebotarev's density theorem over finite fields", doi:10.1017/S0004972718000448. The argument above spells out the needed twist instead of invoking a separate Chebotarev theorem.

## 5. Joint quintic-cubic monodromy in the one-triple stratum

We use Agent37's exact pencil bijection (degree-five-cubic-strata-agent37.md). For fixed D=XY(X-Y), take coprime binary quadratics C,E with XE-YC=D; their parameter set is an open affine plane with q^2-3q+3 rational points. Let W be the span of C^2,CE,E^2. The map

    W x W -> binary quintics,       (A,B) -> f=XB-YA

is a linear isomorphism, and the map (A,B) -> G=AE-BC, expressed as a binary cubic in C,E, is surjective, with kernel (CH,EH) for H in span(C,E). Thus over the function field of the pencil parameter, a generic projective quintic f is accompanied by a cubic G obtained by a surjective linear projection. The splitting groups of the two individually are S_5 and S_3 over the common parameter function field: the generic binary form has independent root variables with symmetric coefficient field, and a surjective linear projection makes the generic cubic coefficient field a purely transcendental subextension.

We prove the two splitting fields have trivial intersection. A common Galois quotient of S_5 and S_3 can only be trivial or C_2, since their normal subgroups give these as the only common nontrivial possibilities. The C_2 quotient, if present, must be the sign quotient on each. These sign subfields cannot be equal, as is seen at the discriminant divisor of f.

For precision about characteristic two, the reduced irreducible discriminant hypersurface of binary degree d forms has homogeneous degree 2(d-1) outside characteristic two and d-1 in characteristic two. On the monic affine chart the discriminant is the product over all unordered root pairs of squared differences. The symmetric group acts transitively on these linear factors; outside characteristic two the Vandermonde changes sign so the smallest symmetric product supported on the collision divisor is the square, whereas in characteristic two the Vandermonde itself is symmetric and irreducible in the symmetric coefficient ring. Homogenizing introduces no leading-coefficient factor because a form having one simple root at infinity and otherwise distinct roots is outside the discriminant. Equivalently, the usual binary discriminant of degree 2(d-1) is a square in characteristic two, with the reduced equation of half that degree. This establishes irreducibility and the stated degrees over the generic pencil coefficient field as well.

The pulled-back reduced discriminant of G is nonzero by surjectivity and has smaller homogeneous degree (4 rather than 8, or 2 rather than 4 in characteristic two). It therefore does not vanish at the generic point of the quintic discriminant. There the cubic splitting extension is unramified because its roots are distinct (work on an affine chart with nonzero leading coefficient). The quintic's sign extension is ramified there: in the ordered-root field, at the generic valuation r_1=r_2 the transposition (12) preserves the valuation and acts trivially on the residue field, since r_1 and r_2 have equal residues. It thus belongs to inertia and acts nontrivially on the sign quotient, including in characteristic two. Inertia maps onto the inertia of a Galois subextension; consequently this sign extension cannot be a subfield of the unramified cubic splitting field. The intersection is trivial. Hence the joint geometric Galois group is S_5 x S_3.

## 6. Counting the one-triple stratum

The base of pencil parameters and projective quintics has dimension 2+5=7 and bounded complexity. Restrict to the open locus where the two forms have distinct roots and leading coefficients nonzero in fixed affine charts. Excluding the chart hyperplanes and any additional proper denominator loci costs O(q^6) possible parameter pairs. Agent37's bijection ensures that for irreducible f and split distinct G all the relevant coprimality/exclusion conditions hold; alternatively imposing them removes only the prescribed bounded-complexity exceptional closed loci. In particular G cannot vanish at the three fixed D-roots in pencil coordinates, because that would force f to vanish at the corresponding rational point by the defining relation. 

Take the cover of ordered distinct roots for both forms. Its geometric irreducibility follows from S_5 x S_3, acting transitively on the independent orderings. Twist the quintic part by F_(q^5) exactly as above and leave the cubic roots ordered over F_q. The twisted variety is geometrically irreducible of dimension seven and bounded complexity, with 5*6=30 rational points per pair having irreducible f and split distinct G, and no points over other pairs. Lang-Weil gives q^7+O(q^(13/2)) points. Thus the number of such parameter pairs is q^7/30+O(q^(13/2)). Agent37's normalization factor 5/6 (counting scalar-normalized supports) gives T_1=q^7/36+O(q^(13/2)).

Finally T_4=(q^2+1) binom(q+1,4)=O(q^6), so the arc term gives A_6(q,5)=(q^5-1)(T_0+T_1+T_4)=q^13/720+O(q^(25/2)). This is the asserted sharp leading asymptotic, uniform over the characteristic.

## 7. Exact enumeration improvements

The new checker degree5_arc_affine_agent51.cpp reuses the resultant from degree5_arc_resultant_agent51.cpp but quotients by the full affine automorphism group of unordered six-arcs in the affine chart intrinsic to the Segre parametrization.

An eligible projective matrix M gives a labelled six-arc in the affine plane: first three points (0,0),(1,0),(0,1) and the last three barycentric columns of M divided by their column sums. The last three column weights may be normalized to (1,s,t) with s,t nonzero, subject to all row sums nonzero. Conversely these data give every eligible M exactly once. For an unordered affine six-arc there are 120 choices of ordered noncollinear anchoring triple. Send each triple to the standard anchors and sort the remaining three points. Retain the lexicographically least resulting triple; the number a of times it occurs is exactly the affine automorphism group size (an affine map is uniquely fixed by the three anchors). Thus the canonical arc's contribution is weighted by 720/a for ordered arcs, and its unordered normalized orbit has size 120/a. The code asserts the sum of the latter equals the direct count of unordered normalized arcs. Irreducibility of the residual quintic is invariant under relabelling and affine coordinates because it is equivalent to the intrinsic residual Segre orbit being one degree-five orbit, as proved in the earlier manuscript. Therefore the weighted count is exact.

The checker degree5_one_triple_agent51.cpp independently implements the pencil count. It precomputes the table of irreducible monic quintics by marking every monic product with a linear or irreducible quadratic factor; any reducible degree-five polynomial has a factor of degree at most two. It asserts the resulting table cardinality (q^5-q)/5. For each coprime pencil pair and each of the binom(q-2,3) split cubics with roots outside the three excluded points, it enumerates all q^2 kernel shifts of f, uses the irreducibility table, and applies the 5/6 factor. Here D=XY(X-Y) and the affine polynomial convention takes Y=1. No probabilistic primality or irreducibility test is used.

Both codes reproduce the earlier fields q=3,4,5,7,8,9,11,13. Independently of this computation, Agent37's concurrent [affine determinant and pencil sieve](degree-five-anchored-arc-count-agent37.md), exact proof pin 3ae08b23e45992db242fa3a7aecc674db758cbcc, obtained q=16,17 as well as independent anchor/conic and affine-orbit reductions. The two exact computations agree at q=16,17, and the present computation extends the exact enumeration to q=19:

| q | T4 | T1 | T0 | A6(q,5) |
|---:|---:|---:|---:|---:|
|16|611660|3650410|1319540|5852736705750|
|17|887400|5853150|2384540|12956313787040|
|19|1753890|13797340|6909570|55615141958400|

For reproducibility, compile the two new C++17 files with -O3 and run each on arguments 3 4 5 7 8 9 11 13 16 17 19. The arc checker obtains respectively for the three new fields 6471, 10038, 22350 affine classes; eligible projective matrix counts 837430776, 1509894120, 4371892992; irreducibility tests on 1203606, 2148132, 6168600 representative weightings; weighted successful matrices 190013760, 343373760, 994978080. All orbit-size and polynomial assertions passed. The one-triple checker additionally gives T1(23)=58788630 and T1(25)=109845830; these are not asserted as complete weight-six counts for those fields without the corresponding T0.

Scope: this resolves the sharp asymptotic local degree-five enumeration and supplies exact finite algorithms and new counts, but not a closed exact all-q formula. It is a companion to the original Q3.7, not a second claimed original-problem solution. The original source/priority gate remains separate.
