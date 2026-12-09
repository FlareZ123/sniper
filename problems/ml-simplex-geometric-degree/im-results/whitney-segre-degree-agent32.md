# Sharp geometric degrees on the Whitney stratum, and the full cubic threshold

Agent 32, 2026-12-06. Independent mathematical review of Agent74 exact proof `5fad323eccfb91d8addecc0f4305c276b5cb4861`, plus new analytic theorem. This is a companion to Q7.2, not a separate original solution or a promotion.

## 1. Statement

Let r>=3 and let a reduced normalized simplex-monomial model in Delta_n have polynomial degree d. Write B_r(n) for the least universal geometric-degree bound (when the class is nonempty). If n=rd and the model has polynomial degree d, then
```
deg(M) <= binom(r+d-1,r).
```
If 1<=d<=r+2, equality occurs in this stratum. In particular, without imposing the polynomial degree in advance,
```
B_r(3r) = binom(r+2,2)   (every r>=3).
```
The latter is an exact closed-form sharp bound for the literal model class. The stratum result alone is not the full B_r(rd) when d>=4, since lower polynomial degrees can have larger geometric degrees. More generally
```
B_r(rd) <= max{ (d-1)^r, binom(r+d-1,r) }  (r>=3,d>=2).
```
The binomial bound applies to every sharp generalized Whitney model even when r=2; the classification of all polynomial-sharp models is false in r=2, so the stratum-wide statement does not extend to r=2.

## 2. Source and reduction to a chain

Primary question: Améndola–Nguyen–Oldekop, [arXiv:2507.18686v2 §7 Q7.2](https://arxiv.org/html/2507.18686v2#S7), explicitly asks for a sharp geometric-degree upper bound in terms of n,r; the paragraph following Q7.2 distinguishes polynomial and geometric degrees. Corollary 7.3 gives d<=n/r. The v2 HTML was directly inspected on 2026-12-06. Their §7 also points to transferring the results of Lebl–Peters. The latter [arXiv:1105.2343v2](https://arxiv.org/pdf/1105.2343), §2 Theorem 2.1, classifies equality in the polynomial-degree bound for at least four variables, i.e. r>=3: precisely the sharp generalized Whitney polynomials. Here a sharp generalized Whitney polynomial begins with S=z_0+...+z_r and repeatedly replaces a whole monomial of current maximal degree by S times that monomial. The theorem and the definition were inspected in the primary PDF text, page 3 (zero-based 2); screenshot transport failed, so that visual check is not claimed. Their counterexample (8) explicitly shows the classification is false for three variables. No assumption that the geometric bound equals the polynomial one is made.

Put D=d-1. There are exactly D splits, forming one chain. Choose indices i_1,...,i_D in {0,...,r}, write a_0=1 and a_k=prod_{j=1}^k z_{i_j}. The normalized polynomial consists of the leaf monomials a_k z_j for 0<=k<D, j!=i_{k+1}, and all a_D z_j, j=0,...,r. Each split creates r extra terms and these leaves are distinct because degrees distinguish levels. The identity on S=1 follows by telescoping: a_k S-a_{k+1}=sum_{j!=i_{k+1}} a_k z_j. The total is 1.

On P^r, homogenize to degree d. Set w_k=S^(D-k)a_k. The model coordinates are the leaf products z_j w_k. In fact their linear span equals the span of ALL products z_j w_k. Indeed the only omitted products are z_{i_{k+1}}w_k=S^(D-k)a_{k+1}, and summing all homogeneous descendants of the split equals this omitted product, by the same telescoping identity multiplied by the correct powers of S. Consequently the full product map and the leaf map are projectively linearly equivalent onto their linear spans. More explicitly the full coordinates are linear combinations of leaves and the leaves are selected coordinates of the full map, so both linear maps restrict to inverses on the respective image spans. No projection that could lower degree is being applied.

Let Gamma be the closure of the graph of the rational map
```
[z] -> [w_0:...:w_D]
```
in P^r x P^D. The full product map is the Segre embedding of Gamma, because z_j w_k are precisely its Segre coordinates. The original model therefore has geometric degree equal to the degree of Gamma in the Segre embedding.

## 3. Bilinear incidence and the binomial bound

In the product P^r x P^D use coordinates [z],[v_0:...:v_D]. Consider the D equations
```
S v_k = z_{i_k} v_{k-1},    k=1,...,D.
```
These have bidegree (1,1), hence are linear equations in Segre coordinates. On S!=0 all v_k are recursively determined by v_0, which cannot vanish. Thus this incidence scheme on that chart is exactly the graph, scheme-theoretically: after dividing by S and v_0 the equations solve successively with unit pivots. In particular Gamma is an irreducible component of the intersection, dimension r and generically reduced.

The Segre variety P^r x P^D has dimension r+D and degree binom(r+D,r): in its Chow ring, the hyperplane class is H+K, and the coefficient of H^r K^D in (H+K)^(r+D) is that binomial coefficient. Intersect further with r generic Segre hyperplanes. The degree-many points on Gamma avoid S=0 because that intersection is a proper closed subset of Gamma, and are isolated simple points of the total intersection by the preceding chart argument. The number of isolated points of any linear section of an irreducible projective variety is at most its degree, even if the section has excess components (successive hyperplane intersections retain proper components with their positive multiplicities; components contained in the next hyperplane cannot increase the sum of degrees). Therefore deg(Gamma)<=binom(r+D,r). This proof remains valid for repeated indices; no expected-dimension assumption on the full incidence is needed.

Suppose now that all i_k are distinct. Necessarily D<=r+1. For a point at S=0 let Z={k:z_{i_k}=0}; the stratum of such points has dimension at most r-1-|Z|, since S and any proper subset of the coordinate linear forms are independent (if the complement is at most one coordinate, the stratum is empty). The incidence equations force v_{k-1}=0 for every k not in Z. These are D-|Z| distinct coordinate conditions in P^D; the remaining v fiber has dimension |Z|. Each stratum over S=0 therefore has dimension at most r-1. The intersection of D hyperplanes with the smooth product has every irreducible component of dimension at least r; hence Gamma is the only component and the intersection is proper, with multiplicity one on Gamma by the explicit recursive chart. Its class is (H+K)^D. Taking r more Segre hyperplanes gives exactly binom(r+D,r). Equivalently, all multidegrees of Gamma are binom(D,k) at codimension k in the second factor and r-k in the first, with zero if k>D.

This proves both the upper bound and equality when d<=r+2. The case D=0 is the linear model and all conclusions are immediate. For general r>=3 at n=rd, Lebl–Peters Theorem 2.1 applies when polynomial degree is d; otherwise the usual Bezout bound is at most (d-1)^r (the map is birational, as also established below). This proves the stated max upper bound without confusing the two strata.

## 4. Exact sharp bound at n=3r, all r>=3

The model has polynomial degree at most three. In degree three, n=3r is the polynomial equality case; the preceding result with D=2 gives the attainable geometric degree binom(r+2,2), using two distinct split indices. The polynomial is explicitly
```
sum_{j!=0} z_j + z_0 sum_{j!=1} z_j + z_0 z_1 S .
```
There are r+r+(r+1)=3r+1 terms, all positive and distinct, and on S=1 the sum is 1.

For degree at most two, a self-contained reconstruction of A74's classification suffices. Write the normalization with linear coefficients l_i and quadratic coefficients q_ij, all nonnegative. Homogenizing gives q_ii=1-l_i and q_ij=2-l_i-l_j, so 0<=l_i<=1. Let a count l_i<1 and t count 0<l_i<1. The number of coordinates minus one is n=r+a(r+1)-a(a+1)/2+t. With n=3r and r>=4, a>=3 is impossible because the expression is nondecreasing in a and already 4r-3>3r at a=3. Thus a<=2. The degree formula from the quadratic span is sum_{j=0}^{a} binom(r,j): the span is all degree-two monomials involving at least one of the a+1 independent linear forms S and the a selected z_i, so the monomial polytope is a simplex cut by the sum of the complementary exponents<=1. Slicing that simplex, or applying the binomial beta integral, gives the stated degree. It is at most 1+r+binom(r,2), strictly less than binom(r+2,2). For r=3 even the full degree-two Bezout bound 8 is strictly below binom(5,2)=10. Linear models have degree one. Consequently the cubic witness is globally sharp, not just sharp within a chosen degree stratum.

## 5. Independent review of A74's effective formula

Disposition: mathematical ACCEPT for the exact support-degree formula, finite rational sharp optimization and the analytic small regimes, at the exact proof blob 5fad323eccfb91d8addecc0f4305c276b5cb4861. I independently checked the following arguments; I did not rerun or separately certify the full cubic support census (not needed for the sharp small-n claims), and this is not a second independent review or final priority decision.

* Integrality: restrict one barycentric coordinate to t and the others to positive multiples of 1-t. The terms with integral t-exponent are analytic near zero; the positive sum of remaining terms has smallest nonintegral order, contradicting analyticity. Every coordinate can be treated separately. The normalization identity holds over the complex affine hyperplane.
* Birationality: differentiate normalization along every tangent direction e_i-e_j; on the torus the quantities E_i/z_i agree, where E_i=sum alpha_i p_alpha. Their common value is sum E_i because sum z_i=1. This is positive on the real positive simplex, so the ratio inverse exists on a dense open. A generic section avoids the image of the exceptional locus, which has dimension at most r-1.
* Mixed volume: pull back r generic hyperplanes and retain the fixed simplex hyperplane in C^(r+1). A generic system with one affine linear equation of Newton simplex and r supports A can be moved by diagonal torus rescaling to the fixed hyperplane, preserving support and nondegenerate root count. The good coefficient set intersects the fixed slice and is open there; hence Bernstein gives the same generic count as the geometric degree. The normalization of mixed volume and the alternating finite-difference expression are correct. Monotonicity gives d^r.
* Finite extremum: the degree bound on d makes the candidate lattice support set finite. Homogenization gives the stated integer coefficient matrix. Nonnegative coefficient vectors satisfying the equations form a bounded polytope (evaluate at the barycenter), and its vertices are exactly independent positive column supports. All columns are represented by a strictly positive feasible vector iff each occurs in some vertex support; averaging rational vertices gives an attaining rational vector. This is an actual finite computable maximum, not merely a tautological supremum over an infinite class.
* The quadratic and truncated-Veronese calculations use the full linear span of the stated coordinates; this is invariant under changing complementary bases. The local plane-degree formula is correct: the only possible basepoints are S=z_i=0, their monomial ideals follow by removing local units from individual generators, and the generic local intersection multiplicities are the Hilbert–Samuel multiplicities. The explicit two cubic degree-nine witnesses are normalized and base-free (for the eight-term one, homogenizing lower degree terms gives coefficients of S^3; at each coordinate-zero point some degree-three monomial survives). Therefore no enumeration is required to establish B_2(6)=B_2(7)=9; the quadratic argument and d<=floor(n/2) suffice for the smaller n.

Literal scope: the source asks whether a sharp bound exists, and the finite exact formula answers this computationally, whereas a simple closed formula for all n,r is still open. The primary HTML directly confirms that the intended degree is geometric. Priority is favorable only in a bounded sense: searches for the paper and mixed-volume/Whitney geometric-degree combinations on 2026-12-06 located the original source and classical polynomial-degree theorems, not a prior statement of the model-specific binomial formula or B_r(3r). The ingredients (Segre degree, generalized Whitney classification, Bernstein, Bezout) are classical; their geometric-degree application is the proposed new contribution. A second nonauthor review and final scoped priority assessment remain necessary. No verified-original increment.

## 6. Next mathematical frontier

For D>r+1 repetitions are forced. The bilinear incidence then has potential excess components at infinity, so equality in the binomial bound must not be inferred. Optimizing their contribution, and controlling lower-polynomial-degree models at n=rd, are separate obligations. For arbitrary n not divisible by r, the polynomial-sharp classification does not apply; a stability version of that classification or a direct support-degree inequality could lead to further closed-form regimes. The exact support formula remains the general effective solution candidate.

