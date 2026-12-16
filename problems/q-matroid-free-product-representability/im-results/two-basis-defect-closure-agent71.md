# Exact two-basis defect closure and generic constrained-row q-matroids

Agent71, 2026-12-07. New analytic companion to the internally verified Alfarano–Byrne–Fulcher 2025 Q3. The first independent review and one-defect results are [here](independent-b-and-defect-agent71.md), exact blob fb2cf07b8e04a53e05999ec5746ae2c38b1fd059. This note solves the minimum number of missing uniform-free-product bases forced by any prescribed pair, when the field extension and both uniform factor representations may vary. It gives a complete two-defect realization criterion, as well as an arbitrary row-constraint rank formula. Not a new original-question count; independent review and broader priority pending.

## 1. Statement

Let F=F_q, E=E1 direct sum E2, dim E_i=n_i, 1<=k_i<n_i, k=k1+k2, n=n1+n2. The abstract full bases of U_(k1,n1) square U_(k2,n2) are the rational k-spaces A with dim(A intersect E1)<=k1. Consider block matrices G=[G1 X;0 G2] over K=F_(q^m) whose diagonal factors represent those uniform q-matroids. Such matrices are rationally injective and introduce no extra full bases. Let B1,B2 be distinct prescribed abstract bases with j_i=dim(B_i intersect E1)<k1; a basis with top dimension k1 cannot be missing in any such block matrix by the product of its adapted diagonal determinants.

Set C=B1 intersect B2, W=B1+B2, c=dim C, j_C=dim(C intersect E1), j_W=dim(W intersect E1). Write D_i=B_i intersect E1 and P_i=proj_E2 B_i. Let [a]_q=(q^a-1)/(q-1). The minimum number of missing abstract full bases over block matrices in which both B_i are missing, with no bound on m, is as follows.

* If c<=k-2, the minimum is 2 except if D1=D2 has dimension k1-1 and P1=P2. In that exceptional case the minimum is q, attained by exactly the affine interpolation family of graph maps described below (so still two when q=2).
* If c=k-1, two possible closures govern the minimum. The common-slice closure of all k-spaces in W, with size [k+1]_q, is feasible iff j_W<k1. The common-dependent-subspace closure of all k-spaces containing C, with size [n-k+1]_q, is feasible iff j_C<=k1-2. At least one of these closures is forced. The minimum is the smaller size among feasible closures; if neither feasible, no block matrix with both missing exists over any extension.
* Every stated finite minimum is attained over **every sufficiently large finite extension** (with both diagonal representations allowed to vary). Necessity holds at every field, including the source's restricted extension degrees. No claim is made of the least extension degree.

In particular, exactly two prescribed missing bases and no others are realizable iff c<=k-2 and not(q>2, D1=D2 of dimension k1-1, P1=P2). The statement concerns the fixed canonical decomposition E1+E2, not merely isomorphism classes.

## 2. Generic constrained-row rank theorem (arbitrary rational kernels)

Let W_1,...,W_s be rational subspaces of an F-vector space E. Consider all s-row matrices over K whose i-th row, as a K-linear functional on E_K, annihilates (W_i)_K. Put W_I=intersection_(i in I) W_i with W_empty=E. For each rational A<=E, define

    r(A) = min_(I subset {1,...,s}) (s-|I| + dim A - dim(A intersect W_I)).   (1)

There is one such matrix over every sufficiently large finite extension whose rank on every A is exactly r(A); no such matrix can exceed r(A) on any A.

Proof. The allowable restrictions to A_K of row i form U_i=ann_(A_K)(A_K intersect (W_i)_K). Indeed every functional on A vanishing on that intersection extends by zero on W_i and then to E. Since scalar extension preserves sums and intersections,

    dim sum_(i in I) U_i = dim A - dim(A intersect W_I).

The maximum rank attainable by choosing one vector from each U_i is

    r = min_I (s-|I| + dim sum_(i in I) U_i).

For completeness, the full independent-representatives lemma is proved by induction on s: independent representatives exist iff dim sum_(i in I) U_i>=|I| for all I. Necessity is immediate. For sufficiency, if some nonempty proper I is tight, first choose independent representatives there by induction; they span the sum, of dimension |I|. Quotient by that sum. For every subset J of remaining indices the quotient sum has dimension dim sum_(i in I union J) U_i-|I|>=|J|. Apply induction and lift. If no proper nonempty subset is tight, choose a nonzero vector in U_s, quotient by its span and apply induction on the other s-1 indices: every nonempty proper subset originally had dimension at least its size plus one, and quotient loses at most one. The cases s=0,1 are immediate. For the maximum-rank version, the displayed upper bound holds for every selection; append a common auxiliary vector space of dimension s-r to every U_i. All nonempty subsets now meet the independent-representatives criterion, since dim sum U_i+s-r>=|I|. Select s independent representatives and project away the auxiliary space; their projected rank is at least r. The upper bound makes it exactly r.

This proves (1) pointwise over F itself, and over K. In an F-rational parametrization of the allowed rows, for each A choose one nonzero rank-r(A) minor (when r(A)=0 no condition is needed). These are nonzero polynomials; their product is nonzero and of degree at most sum_A r(A). Over every K with size larger than that degree, it has a nonzero evaluation. The grid lemma follows by induction on the number of variables: a nonzero coefficient polynomial of the highest power in the last variable has a nonzero evaluation by induction, then a univariate polynomial of degree less than the field size has a nonroot. This gives simultaneous exact ranks. The bound is deliberately coarse. This is a generic row-constraint representation theorem, not an assertion that arbitrary prescribed rank functions are representable.

### Application to constrained top rows

Take s=k, constrain r<=k1 top rows to annihilate W_1,...,W_r, leave other top rows unrestricted (W_i=0), and impose the common kernel E1 on the k2 bottom rows. Assume

    dim(E1 intersect W_J) <= k1-|J|
      for every nonempty J subset {1,...,r}.                    (2)

Then all direct sums of a k1-space of E1 and a k2-space of E2 have full rank, since each rank obstruction in (1) is excluded by (2). More explicitly for any abstract full basis A, an obstruction from a row subset containing an unrestricted row is impossible (its intersection of kernels is 0); an obstruction from only bottom rows is impossible by dim(A intersect E1)<=k1. If there are top constraints J and at least one bottom row, their intersection is E1 intersect W_J, which by (2) has dimension <=k1-|J|<=k-|I|. The only possible obstructions come from J of constrained top rows alone:

    A is missing iff dim(A intersect W_J)>k-|J| for some nonempty J.   (3)

Every direct-sum basis has projection dimension exactly k2 and top dimension k1. To see it cannot violate (3) for general W_J satisfying (2), note that for its subspace A intersect W_J the top intersection has dimension <=k1-|J| and its projected dimension <=k2. Thus dim(A intersect W_J)<=k-|J|. Hence the simultaneous generic specialization guarantees all factor k_i-spaces independent, i.e. both factors uniform and the prescribed block matrix injective. For the basis-only claim one can use the product of the full-rank basis determinants alone, requiring field size >k times their number.

This realizes any multi-slice configuration satisfying (2), with exact extra interaction defects (3). For example if every intersection W_J for |J|>=2 has dimension <=k-|J|, only the separately prescribed one-row slices produce missing bases. The earlier one-defect theorem is r=1.

## 3. Necessary pair closures

First suppose c=k-1. Let G be any admissible block matrix with B1,B2 missing. If rank_K G(C)=k-1, both B_i images have the same K-span H=span_K G(C), a hyperplane. Therefore G(W) lies in H, and every k-space in W is deficient. H cannot contain T=K^k1 direct sum 0: for such exceptional hyperplanes every abstract full basis has projected dimension at least k2 and its bottom images span K^k2, impossible inside H. Uniform top then gives j_W<k1. All k-spaces of W are abstract bases, and their number is [k+1]_q. If instead rank G(C)<=k-2, every k-space containing C has rank <=k-1 and is missing; all are abstract bases because j_C<=k1-1 and extending by one rational dimension increases the top intersection by at most one. Their number is [n-k+1]_q. Necessarily j_C<=k1-2: otherwise j_C=k1-1 and the projected dimension of C is k2, so the bottom image has K-rank k2 while its top intersection has independent rank k1-1. Thus rank G(C)>=k-1, contradiction. These are exhaustive alternatives. Their realizability and exactness follow from §2: one top row annihilating W for the first closure; two top rows both annihilating C for the second closure. In both cases (2) holds and (3) gives exactly the desired set. If j_C<=k1-2 then k1>=2 and the two-row construction is allowed. This proves the adjacent-basis case, including nonexistence when neither closure is feasible.

Now suppose c<=k-2. If dim(D1 intersect D2)<=k1-2, set two constrained top rows with W_i=B_i. Their singleton and pair top bounds give (2); since dim C<=k-2, (3) says exactly B1,B2 are missing. Thus two suffice. The remaining case is D1=D2=D with dim D=k1-1. The two missing bases lie in nonexceptional hyperplanes with normals f1,f2 after composing with G. Their restrictions on the top target T both kill the K-span of G(D), of dimension k1-1 by uniformity. Normalize these nonzero restrictions to be equal, so as functionals on E they agree on E1. If P1=P2=P, each B_i is a graph modulo D of a rational linear map phi_i:P->E1/D. For every lambda in F define B_lambda as the graph of (1-lambda) phi_1 + lambda phi_2 modulo D. The normal (1-lambda)f1+lambda f2 kills B_lambda: the common top functional evaluates the interpolated top value, while the bottom value is the corresponding weighted combination of the two opposite top evaluations. This normal is nonzero (its top restriction is unchanged), so B_lambda is missing. All q B_lambda are distinct since phi_1!=phi_2, and all have top intersection D of dimension k1-1. Therefore at least q are forced in the shared-projection case, at least two otherwise.

## 4. Proportional-top construction: all forced graphs and no other defects

It remains to show that in the last case, D1=D2=D of dimension k1-1 and c<=k-2, the lower bounds are attained. Use one top row f and one bottom row g, with constraints

    f(B1)=0,   (f+g)(B2)=0,   g(E1)=0,                        (4)

and all other top/bottom rows free subject only to the block shape. Over K the allowed pairs (f,g) form a linear subspace L of E_K^* direct sum E_K^*. Note g is allowed to be a bottom row because k2>=1.

We characterize the common kernels of the restrictions of each scalar combination of the pair. Let W_lambda be the subspace on which f+lambda g vanishes for every pair in L, lambda in K; W_infty is the analogous common kernel for g. In E_K direct sum E_K the annihilator of the pair space is exactly

    L^perp = { (b1+b2, b2+t) : b_i in (B_i)_K, t in (E1)_K }.

This is the span of the constraint vectors in (4), since an annihilator of a kernel is the row span of its defining equations. Hence v in W_lambda iff v=b1+b2 and lambda v-b2 lies in E1_K, i.e. the projections of b1,b2 are respectively (1-lambda)pi(v), lambda pi(v). It follows that

    W_0=(B1)_K,   W_1=(B2)_K,
    W_infty=(E1+C)_K.

For lambda not 0,1, the space W_lambda is the graph modulo D_K of the interpolation (1-lambda) phi_1 + lambda phi_2, on (P1 intersect P2)_K; here each phi_i is the top graph map of B_i, restricted to the common projected domain. Its dimension is dim D+dim(P1 intersect P2). Also the simultaneous common kernel of f and g is W_0 intersect W_infty=C_K, because in B1 any vector projecting into pi(C) differs from a vector of C by an element of D<=C.

Consider any abstract full basis A other than the desired missing set (B1,B2, or all rational B_lambda when P1=P2). We show its determinant polynomial under (4) is not identically zero.

Let j=dim(A intersect E1). If j=k1, the common kernel of f is B1_K, whose top intersection dimension is k1-1, so some allowed f is nonzero on A intersect E1. The common kernel of g is E1+C, whose projected dimension dim pi(C)=c-(k1-1)<=k2-1; since dim pi(A)=k2, some allowed g is nonzero on A. The simultaneous pair space is not the union of the two proper linear subspaces where either condition fails (one can also use a sufficiently large field). Thus choose a pair with both properties. On A_K, f lies outside V=ann(E1)|A, of dimension k2, and g is nonzero in V. Complete g to a basis of V with the other k2-1 bottom rows; then complete f and these bottom rows by the k1-1 free top rows.

If j<k1, dim V=k-j>=k2+1. We show there exists an allowed pair whose restrictions f|A and g|A are independent. The elementary rank-one linear-space lemma needed here: for a linear subspace of pairs of vectors in a vector space, if every pair has rank <=1, then either all entries of all pairs belong to a fixed one-dimensional vector space, or a fixed nontrivial scalar combination of the two coordinates vanishes for every pair. Proof: identify a nonzero rank-one pair with a decomposable tensor c tensor v, where c is a nonzero vector in K^2 and v a nonzero vector in the original space. The sum of two such tensors has rank two if both factor lines differ (extend each independent pair to bases). Thus relative to one fixed nonzero tensor, every other nonzero tensor shares at least one line. If one shares only its first and another only its second, those two have distinct lines in both factors, contradiction. Hence all share one factor line; zero pairs cause no problem.

Apply this to the restriction of L to A_K. The first alternative is impossible: the common kernel of all row entries on A is A_K intersect C_K, of dimension at most c<=k-2. Thus their span has dimension at least two by duality. The second alternative means A_K contained in W_lambda for some lambda in K union infinity. At infinity this is impossible because the projection has dimension <=k2-1 but A projects to at least k2. At lambda=0,1 it implies A=B1 or B2. When P1!=P2, the remaining W_lambda have dimension <k, because both P_i have dimension k-(k1-1)=k2+1. When P1=P2=P, W_lambda has dimension k. If lambda belongs to F, the rational A contained there is exactly B_lambda, excluded. If lambda not in F, a rational vector in W_lambda has rational projected x in P; its top quotient is phi_1(x)+lambda(phi_2(x)-phi_1(x)). Since the phi_i and x are rational, this can be rational only if phi_2(x)-phi_1(x)=0 (take a nonzero rational coordinate of the difference otherwise). Hence the rational vectors in W_lambda lie in C, whose dimension is <k. No such A exists.

So there is an allowed pair independent on A. Since g|A belongs to V of dimension >=k2+1, extend it by k2-1 vectors in V with span avoiding f|A (when f is in V, extend the independent pair within V, then omit f; otherwise any extension works). Complete to a full dual basis with the k1-1 unrestricted top rows. All restrictions extend to the allowed global row spaces, and the pair is already chosen globally. Therefore the basis determinant is a nonzero polynomial under the rational linear constraints (4).

Take the finite product over all good A of these nonzero polynomials in a rational parametrization of L and of the other rows. It is nonzero; specialize over every sufficiently large K by the grid lemma of §2. Both factors are uniform because all direct-sum bases have j=k1 and are good. Every desired B_i is missing by (4); in the shared-projection case the rational B_lambda are missing by (4) and interpolation (their annihilating row is f+lambda g). Every other abstract basis has full rank by construction. This proves the claimed exact pair closure and minimum, for all q and all parameters. The independent-row and proportional-row cases are necessary to cover rank-one top and arbitrary dimensions; no assumption that distinct nonexceptional hyperplanes have independent restrictions on T was made.

## 5. Concrete checks and relation to prior work

The small instance k1=k2=1, n1=n2=2, with D=0 and P=E2, take B1 the zero graph and B2 the identity graph. For every prime power q and degree-three alpha over F, the block diagonal G=[1 alpha 0 0;0 0 1 alpha] has exactly the q rational scalar graphs as missing abstract bases. To verify directly, an abstract basis with top dimension one has nonzero adapted diagonal determinant. Every other abstract basis is a graph of a 2x2 F-linear map Phi on E2. It is missing iff the values (1,alpha)Phi are proportional over K to (1,alpha). Let proportionality scalar be a+b alpha from the first graph-column value. The second is a alpha+b alpha^2, which can belong to span_F(1,alpha) only if b=0 by degree three. Thus Phi=aI. This gives the exact q graphs. For q=2 one has 35 total 2-spaces, 34 source bases, 32 actual; q=3 gives 130,129,126 respectively.

[TwoDefects71.lean](../sims/TwoDefects71.lean), exact blob 718312c032e024b2145dbed180e2c976270783c8, ran locally on supplied Lean 4.36.0-rc2 with Std. Seven printed axiom reports PASS, only standard propext and Quot.sound (four finite declarations axiom-free), no sorry or native_decide. Uses base-q digit encoding of the cubic quotient alpha^3=alpha+1, exact cubic no-root checks in F2/F3, complete rational RREF census (35 and 130 spaces) and determinant evaluation, and exact missing scalar graph lists in both directions. Cubic no-root implies irreducible; multiplication formula is elementary reduction of polynomial coefficients. Unique RREF supplies the analytic census-completeness bridge. The arbitrary-rank Hall/linear algebra and specialization argument is analytic, not claimed end-to-end Lean-formalized.

Prior context: Ceria–Jurrius, *The direct sum of q-matroids*, J. Algebraic Combinatorics 59 (2024), 291–330, DOI [10.1007/s10801-023-01283-x](https://link.springer.com/article/10.1007/s10801-023-01283-x), Proposition 18, Theorem 19 and Example 21 already classify the representability obstruction in binary rank two/dimension four with two given disjoint 2-circuits, including the case with three circuits. Thus the binary small-dimensional count is not presented as novel; it is an independently kernel-checked illustration. Bounded searches on 2026-12-07 found this related prior result, the 2025 free-product paper and standard ordinary-matroid relaxation results, not the all-rank exact pair-defect statement above. Do not equate this scoped check with exhaustive novelty. The vector-space independent-representative lemma is classical Rado/Hall, explicitly reproved here; the new application is the exact rational constraint rank and pair-defect classification. Independent review requested; no extra original-question count.
