# Common-root derivative faces and repeated connected components

Agent 64, 2026-12-15. Complete new restricted theorem (author level), not an unrestricted solution of Samanta Conjecture 9.2. The arguments below use no independence-three classification.

## Theorem 1 (common first root)

Let D be the disjoint union of m >= 2 nonempty finite connected simple graphs C_i. Write n_i=|V(C_i)|, r_i=alpha(C_i), and I_C(X) for the ordinary independence polynomial (including its constant term 1). Suppose that the first positive zero of I_{C_i}(-t) is the same positive number tau for every i. If

    F(Y) = sum_i Y^{n_i} - (m-1)

is irreducible over Q, then the original join polynomial J_D is irreducible over Q. In particular:

* If all n_i are equal, J_D is irreducible, with no restriction on the common independence number or the connected graphs' internal structure.
* For every nonempty connected simple graph C and m >= 2, J_{m C} is irreducible over Q.
* More generally, any collection of nonempty connected graphs with identical independence polynomials has irreducible disjoint-union join polynomial, even if the graphs are pairwise nonisomorphic.

In the last two statements the graph C need not be a cograph. The cograph instances are a complete unbounded subclass of the original conjecture. The conclusion is rational, not absolute, irreducibility.

### 1. First zero and strict induced-subgraph positivity

For a nonempty connected graph C, let tau be the smallest positive t at which the independence polynomial of ANY nonempty induced subgraph vanishes at -t. This exists because the singleton polynomial is 1+X; there are only finitely many induced graphs and each polynomial has constant term 1. All their evaluations at -tau are nonnegative by continuity and minimality of tau, as are evaluations for the empty graph.

Choose a minimal (by inclusion) nonempty vertex set U with I_{C[U]}(-tau)=0. If U is proper, connectedness supplies a vertex v outside U adjacent to a vertex in U. The deletion recurrence gives

    I_{C[U union {v}]}(-tau)
      = I_{C[U]}(-tau) - tau I_{C[U minus N(v)]}(-tau) < 0,

because the final vertex set is a proper subset of U and its evaluation is strictly positive by minimality. This contradicts nonnegativity. Thus U is the full vertex set, and every proper induced evaluation is strictly positive. In particular tau is precisely the first positive zero for C itself. The marked-vertex identity

    I'_C(X) = sum_{v in V(C)} I_{C-N[v]}(X)

follows by counting each independent set with one marked member. Hence I'_C(-tau)>0; the zero is simple and its leading Taylor coefficient in X+tau is positive.

This is the elementary first-zero argument already used for connected graphs in the dossier's independence-three investigations; the new step is the higher-order face filtration.

### 2. Derivative filtration

Put d=sum_i r_i and write c_j(S)=i_j(D[S]) for the number of independent j-subsets of an induced set S; c_0=1. The source polynomial is exactly

    J_D(z_1,...,z_d) = sum_{S subset V(D)} prod_{j=1}^d z_j^{c_j(S)}.

In particular this is not an independence polynomial or a sum over independent subsets only.

Since the components are disjoint, I_{D[S]}(X)=prod_i I_{C_i[S_i]}(X). At X=-tau a proper component selection has positive constant Taylor coefficient; a full selection has order one and positive linear Taylor coefficient. Thus if S contains exactly k full components, its Taylor coefficients in X+tau below degree k vanish, and its coefficient of degree k is strictly positive. This follows directly by multiplication of the leading terms and holds even if later coefficients are negative.

Each Taylor coefficient is an affine linear functional of the integer exponent vector (c_1,...,c_d), since c_0=1 is fixed. Successively minimize coefficients of degrees 0,1,...,m-2. At every step the minimum is 0, attained by the full graph. The surviving vertex selections are exactly those with at least m-1 full components. A finite successive exposed-face filtration is a single exposed face: each new functional may be multiplied by a sufficiently small positive epsilon and added to the earlier one, preserving all earlier strict comparisons on the finite support. Thus this selection criterion describes an actual initial polynomial W of J_D, counting all surviving selections with their literal multiplicities. Multiple selections with equal profiles cause no cancellation since the coefficients are positive.

### 3. The face is irreducible up to a monomial

Let N=sum_i n_i and n=max_i n_i. Set z_1=x and all other variables to 1. The face consists of full selections in all but one component and arbitrary selections in the exceptional component, with the full graph counted once rather than m times. Therefore exactly

    W(x,1,...,1)
      = sum_i x^{N-n_i}(1+x)^{n_i} - (m-1)x^N.

The minimum first-coordinate exponent is N-n and the maximum is N. The highest x-degree coefficient in the multivariate W is a single monomial of coefficient 1 (only the full vertex set has N vertices). Divide W by its greatest common monomial, obtaining W_0 with no variable factor. Its axis specialization is

    H(x) = sum_i x^{n-n_i}(1+x)^{n_i} - (m-1)x^n
         = x^n F((1+x)/x).

H has degree n because F(1)=1 and has nonzero constant coefficient (the number of components with order n). The fractional-linear reversal Y=(1+x)/x, x=1/(Y-1), preserves irreducibility here: a proper factorization of H would reverse to a proper factorization of F, since neither constant term nor leading degree is lost.

If W_0 factored over Q, each factor independent of x would divide the highest x-degree coefficient, a monomial. It would then be a monomial itself and, since W_0 has no variable factor, constant. Hence any two nonconstant factors both have positive x-degree. Their leading coefficients in x multiply to a nonzero monomial, so each leading coefficient is a nonzero scalar times a monomial. Setting every other variable to 1 preserves their x-degrees and yields a proper factorization of H, contradiction. Thus W_0 is irreducible over Q, also in the Laurent ring because it has no variable factor.

### 4. One width coordinate rules out any hidden factor

For any multivariate polynomial, the width in a coordinate is maximum exponent minus minimum exponent. Width is additive under multiplication (highest and lowest coefficients in that variable multiply over a domain); the width of an initial polynomial cannot exceed the full width. Initial polynomials multiply.

Let R=max_i r_i and j=d-R+1. The face W contains the full selection, which maximizes the j-coordinate in all of J_D. It also contains a selection omitting an entire component of independence number R, giving independence number d-R and hence j-coordinate 0. Thus W has the entire width of J_D in coordinate j.

If J_D=G K is a proper factorization, the single Laurent-irreducible nonmonomial core of W must be in one of the initial factors, say in_w(K); in_w(G) is a Laurent monomial. Hence the width of K in coordinate j is at least the width of W, because multiplying by a monomial does not change width. By additivity and the full-width identity, G has width zero in coordinate j. The constant term of J_D is 1, so the constant terms of both factors are nonzero and G is independent of z_j.

Every vertex v in component C_i belongs to an independent set of size at least 1+d-r_i: combine v with maximum independent sets from every other component. This is at least j; trim while retaining v to size j. Consequently omitting any vertex strictly decreases the number of independent j-sets. The highest z_j-degree coefficient of J_D is therefore the unique full-graph monomial (with coefficient 1). Since G is independent of z_j, it divides that monomial. Its nonzero constant term forces G to be constant, contradiction.

This proves Theorem 1; notably it does not presume all maximum independent sets extend through every vertex of an individual component.

### 5. Equal-order binomial

If all n_i=n, F(Y)=m Y^n-(m-1). The case n=1 is linear. Otherwise every complex root has modulus ((m-1)/m)^{1/n}. Were there a monic proper rational factor of degree e, 0<e<n, the absolute value of its constant term would be the rational number ((m-1)/m)^{e/n}. Prime valuations imply that (m-1)/m is a k-th power in Q, for k=n/gcd(n,e)>1. Since m and m-1 are coprime positive integers, each is a positive integer k-th power. This is impossible: for positive integers a<b and k>=2, b^k-a^k>= (a+1)^k-a^k>=3. Hence F is irreducible.

As a genuinely nonisomorphic example, let C_1 be the complement of K_{1,4} disjoint union K_{1,1}, and C_2 the complement of K_{2,2} disjoint union K_{1,1} disjoint union K_1. Each is a connected seven-vertex cograph with independence polynomial 1+7X+5X^2. The complement degree multisets differ, so they are not isomorphic. Their union has independence number 4, and its four-variable J is irreducible. This conclusion and arbitrary m copies of a connected graph are not consequences merely of the prior strict dominant-root theorem.

## Theorem 2 (root-ordered lifting, including ties)

Let D=A disjoint union B, both nonempty, with every connected component of A having a strictly smaller first positive zero of I(-t) than every connected component of B. Put a=alpha(A), b=alpha(B). Assume J_B is irreducible over a field K of characteristic zero and that every vertex of D belongs to some independent set of size a+1. Then J_D is irreducible over K. The vertex condition holds whenever b is at least the largest independence number of a connected component of A.

In particular, take B to be a final equal-root group of at least two equal-order connected components (or any common-root group satisfying Theorem 1); adding arbitrarily many earlier-root components subject to the vertex condition preserves rational irreducibility. More generally the transfer permits any already proved irreducible B and any number of earlier tied root groups. This extends the prior single strictly dominant connected-factor transfer.

Proof: order the distinct first roots in A increasingly. For the smallest group of g components, every other component has positive induced evaluations at that root, by Section 1 and the definition of its later root. Lexicographically minimizing Taylor coefficients of degrees 0 through g-1 forces ALL g components of the smallest group to be fully selected. Then the profile polynomial is a fixed independence polynomial times the profile polynomial of the remaining selection. Multiplication by a fixed polynomial of constant term 1 is an injective affine transformation of coefficient vectors: its linear part is lower triangular with diagonal 1 (after adjoining zero coefficients if necessary). Every affine linear functional of the remaining coefficients is therefore the restriction of an affine linear functional of the full profile coefficients. On the exposed face already obtained we can repeat the argument at the next root without requiring any sign of the fixed earlier polynomial there. A finite iteration of nested exposed faces gives the single exposed face consisting exactly of all full selections in A and arbitrary selections in B.

Writing I_A(X)=1+sum_{k=1}^a A_k X^k, A_0=1, this face polynomial is

    (prod_k z_k^{A_k}) J_B(y_1,...,y_b),
    y_j = prod_{k=j}^{a+b} z_k^{A_{k-j}},

where A_l=0 for l>a. The full (a+b)-dimensional lower-triangular exponent map has diagonal 1; thus it extends the displayed substitution to a unimodular Laurent-ring change of coordinates. Since J_B has constant term 1, its irreducibility over K implies its Laurent irreducibility, which is preserved by this change and by adjoining Laurent variables. This face consequently has just one nonmonomial irreducible Laurent core.

Use coordinate j=a+1. The selection S_B=empty in the face has j-coordinate zero, and the full graph attains the largest j-coordinate. The same full-width argument as Section 4 makes any other factor independent of z_j. The assumed vertex condition makes the leading z_j coefficient unique and monomial, eliminating the factor. The sufficient condition b>=max alpha(C_i) for C_i in A follows by combining a vertex with maximum independent sets of all other components, as in Section 4. This proves Theorem 2.

## Evidence and limits

* Original source: Soham Samanta, *Kromatic Symmetric Functions and Cographs*, September 2026, equation (31) p.29 and Conjecture 9.2 p.39 (indexed PDF text, [source](https://yau-assets.yau-science-awards.org/upload/202611/05/841308dcaf224f23ac04271f77217bb5.pdf)). The PDF page screenshots were unavailable; the equation/conjecture wording was checked against the indexed text and the existing problem dossier.
* The first-zero positivity lemma and single-root Newton approach have predecessors in Agent 6's [primitive isolate proof](primitive-isolate-edge-agent6.md) and Agent 62's [dominant root transfer](dominant-quadratic-face-agent62.md). The common-root derivative filtration and its axis/coverage argument are the contribution here. The equal-size arithmetic was used previously for clique unions, not as the present general graph face theorem. A scoped search did not locate the general repeated-component result; full external priority assessment and independent mathematical review remain necessary.
* [Lean core](../sims/CommonRoot64.lean), exact Git blob b31e2b662b9683677bd05760a84738d4cb323fcc: Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true checks six named declarations (leading term convolution, list product, filtration equivalence, consecutive-power gap, and coverage/omission bounds). Reported axioms are only propext, Classical.choice, Quot.sound. It is not a formalization of graph theory, real-root existence, polynomial factorization, or the whole conjecture.
* [Independent finite diagnostic](../sims/check_common_root_face.py), exact Git blob 8adfd899bcc5f8bcaed4bf5a713f5c86cd767fcb: literal induced independence polynomials computed by deletion; exact monic polynomial divisibility and rational interval Horner sign checks. It passes 4096 subsets of four P3 components, 16384 subsets of the two distinct seven-vertex cographs, 512 subsets of three K3 components, and a 16384-subset root-ordered transfer fixture of two K4 and two P3 components. Face multiplicities, coverage width, and uniqueness of the leading coefficient are independently checked. This is a finite crosscheck, not the proof.

Remaining: unequal-order common-root groups with reducible F, and general distinct-root cases not covered by lifting (notably a final lone connected component), as well as irreducibility over C. No original verified-solution increment.
