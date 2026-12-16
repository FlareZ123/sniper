# Finite forbidden multiplicity patterns for all support vertices and convexity indices

Agent26, 2026-12-03. **Complete analytic candidate for a finite arithmetic structural characterization** of support vertices, in the sense specified below, with independent review and priority/interpretation adjudication pending. No verified-solution count increment. This answers a different part of Shlyk's Sec. 4 question than the growth-order theorem.

Source: V. A. Shlyk, [arXiv:2611.24835v1](https://arxiv.org/abs/2611.24835v1), Sec. 4, p. 15, which asks for an explicit structural characterization of support vertices and asymptotic bounds. The characterization below uses a finite list determined only by the distinct part sizes, not by the total or an integer hull. It is not a short closed formula in the sizes; if the question is interpreted as demanding such a formula, that stronger interpretation remains open.

## 1. Definitions and main results

Let W=(w_1,...,w_s) be distinct positive integers, M=max W, and x a positive integer multiplicity vector with total n=w dot x. The restricted fiber is all nonnegative integer vectors y with w dot y=n. Every convex representation of x by partitions uses only W: any coordinate zero at x must be zero at every positively weighted summand. Vertex status therefore equals vertex status in this fiber.

Write d^- for the coordinatewise negative part of an integer vector d. A relation is a nonzero integer vector d with w dot d=0. It is primitive if it contains no nonzero proper conformal subrelation: no such relation e with e^+<=d^+ and e^-<=d^- other than d itself.

A positive circuit is a set of r distinct relations, 2<=r<=s, of rank r-1 whose one-dimensional dependence space has a vector with every coefficient strictly positive. For such a circuit D define
\[
 f(D)_i=\max_{d\in D}d_i^-.
\]

**Theorem A (vertex/support characterization).** Form F(W) by enumerating the primitive relations, enumerating their positive circuits, forming f(D), and deleting all componentwise nonminimal patterns. Then:

1. x is a vertex if and only if it does not dominate any pattern of F(W).
2. Every coordinate of every pattern of F(W) is at most M. The lists are computable by bounded integer enumeration and determinants in the sizes W only.
3. For each of the explicitly described inverse merge maps T in Section 3, let W_T be its resulting support. A partition is a support vertex if and only if it passes test 1 and, for every eligible T, Tx dominates some pattern in F(W_T).
4. All of these tests depend only on the capped signature (min(x_i,M))_i. The uniform cap M is sharp, even just for support status.

**Theorem B (fixed-alphabet structure and enumeration).** For fixed W, both vertex and support-vertex multiplicity sets are finite disjoint unions of isolated points and coordinate rays. Their univariate generating series are finite sums of monomials and terms z^a/(1-z^{w_i}). Their counts at total n are eventually periodic, with period dividing lcm(W); the formula is explicit. This remains true if one allows all supports contained in a fixed finite alphabet.

**Theorem C (all convexity indices).** For k>=2 let S_1=2, S_{j+1}=1+product_{i<=j} S_i (the Sylvester sequence), C_k=S_k-1, and
\[
 L_k=(C_k-1)\sum_i w_i.
\]
Let F_{<=k}(W) be defined as above, but use all nonzero integer relations with max_i |d_i|<=L_k and positive circuits of size <=k, rather than primitive relations alone. Then x has finite convexity index at most k if and only if x dominates some pattern of F_{<=k}(W). Exact index k is obtained by excluding F_{<=k-1}(W) (take F_{<=1} empty). Every fixed-support class of index >=3 is eventually periodic; index 2 has an explicit rational generating function and eventually quasipolynomial counts. All these are exact classifications independent of the total n, even though the dictionary sizes can grow rapidly with W and k.

## 2. Primitive relation bound and proof of Theorem A(1)-(2)

Every relation decomposes into primitive relations conformal to it: split off a proper conformal subrelation when possible and recurse, strictly decreasing the sum of absolute coordinates in each child.

For the primitive bound, expand d into a signed multiset of individual weights. Let alpha be its largest positive weight and beta its largest absolute negative weight. Start by taking a positive term, and whenever the running sum is positive choose an unused negative term, and conversely. This is possible since the total is zero. No proper nonempty initial segment has sum zero by primitiveness. At each step before the last, the nonzero running sum lies between 1-beta and alpha. All these intermediate sums are distinct: a repeated sum would give a proper nonempty zero-sum submultiset, contradicting primitiveness. Every positive term after the initial one is taken at a distinct negative running sum, of which at most beta-1 are possible. Every negative term is taken at a distinct positive running sum, of which at most alpha are possible. Thus there are at most beta positive terms and alpha negative terms. Since positive and negative supports are disjoint and the weights distinct, alpha differs from beta. We obtain
\[
 \|d\|_1\le \alpha+\beta\le 2M-1,\qquad |d_i|\le M.
\]
For s=1 there are no relations and no bound is needed. This is the familiar one-row primitive partition-identity bound, proved here to keep the algorithm self-contained.

A relation d is a feasible displacement from x precisely when d^-<=x. If x is not a vertex, some positive convex combination of other fiber points equals x. Subtracting x gives a positive combination of feasible relations equal to zero. Conformally decompose each into primitive relations. Each primitive summand is feasible, since its negative part is bounded by the original negative part. Hence zero is a positive combination of finitely many feasible primitive relations.

Choose a subset of minimum cardinality that admits such a combination. It has at least two elements, and its dependence space is one-dimensional: otherwise perturb a strictly positive dependence along another independent dependence until some coefficient first becomes zero, while leaving the others nonnegative. This contradicts minimality. Its rank is therefore r-1, at most s-1, so it is a positive circuit of size at most s. Feasibility means precisely x>=f(D). Conversely any such feasible positive circuit supplies a convex combination of distinct other fiber points equal to x (normalize the dependence to sum one). Removing dominated forbidden patterns does not change this equivalence.

The algorithm needs only bounded integer enumeration: list vectors with the stated L1 and coordinate bounds satisfying w dot d=0; retain the conformally minimal ones. For each tuple of r, take r-1 independent rows of the displacement matrix and use the signed maximal minors as a nullvector. If all minors vanish, rank is less than r-1; otherwise check the full matrix annihilates this vector and that its entries have one strict sign. This is exactly the positive circuit condition. It uses no hull construction for n.

## 3. Complete inverse maps and sharp cap

Shlyk's two merge operations either replace all m>1 copies of one size u by a single part mu, or replace min(p,q) matched pairs of distinct sizes u,v by parts u+v. These are the operations used in the support-vertex definition.

A collision of distinct bounded submultisets with equal total gives a midpoint representation by adding and subtracting the nonzero relation of their multiplicities. Thus no vertex has such a collision. If a merged size w already occurred in the source of a merge, that occurrence and the block merged into one copy of w are distinct bounded submultisets of equal total. Such a source is not a vertex. Consequently a vertex predecessor has no original copy of the merged size.

All potential vertex predecessors of x are therefore exactly the following eligible inverse maps (some of the mapped vectors are themselves nonvertices, which is why the dictionary test is required).

* For w of multiplicity one, remove w and insert m copies of u=w/m, for each divisor m>=2 of w with u absent from the retained support. The absence condition ensures the forward operation merges all copies of u.
* For every w, remove all x_w copies of w and insert x_w copies each of u,v, for 1<=u<v, u+v=w, with at least one of u,v absent from the retained support. If either is already present, increase its count. The absence condition ensures exactly x_w matched pairs are merged in the forward direction.

Conversely every eligible map yields a valid predecessor, by these same count checks. The output is support precisely when it is a vertex and none of these predecessors is a vertex. Section 2 gives the stated test.

Every new weight is <=M. Every inverse eligibility condition is determined by the capped signature sigma_i=min(x_i,M) when M>=2 (the test x_w=1 is preserved). The inverse coordinate updates are deletion, insertion of a fixed integer count or x_w, or addition of x_w to a retained count. Since min(M,a+b)=min(M,min(M,a)+min(M,b)), the capped inverse signature is determined by sigma. Its forbidden patterns have entries <=max W_T<=M. Thus all support tests, as well as vertex tests, depend only on sigma. For M=1 there is just the size 1, all positive multiplicities are support vertices, and the conclusion holds directly.

Sharpness: for W={1,M}, M>=2, the vector (M-1,1) is a support vertex, whereas (M,1) has a bounded-submultiset collision. The first is a vertex by the two-size fiber, and every eligible split of M in it introduces a part <=M-1 that collides with that many ones (or two groups of ones in the split involving 1). The cap M-1 would give the same signature.

## 4. Coordinate rays and counting

If x_i>=M and x_j>=M at two distinct indices, the usual two-weight relation has positive and negative multiplicities w_j/g and w_i/g, where g=gcd(w_i,w_j). Both are <=M, so both directions are feasible. This contradicts vertex status by a midpoint. Thus every accepted signature in {1,...,M}^s has at most one coordinate equal to M.

Each accepted signature with all entries <M specifies exactly one multiplicity vector. One with sigma_i=M specifies the ray sigma+t e_i, t>=0. These sets are disjoint and exhaustive. For support status use exactly the same signature space and retain only those passing Section 3.

For each isolated vector the counting series contribution is z^{w dot sigma}; each ray contributes z^{w dot sigma}/(1-z^{w_i}). This proves Theorem B including the period claim after all finitely many starting exponents (each <=M sum_i w_i). Summing over exact supports within a fixed alphabet preserves the property.

## 5. A bounded witness for each convexity index

We need a bound stronger than the primitive decomposition argument, because decomposing relations can increase the number of summands. Let x have exact finite index r>=2. A minimum representation uses r affinely independent other fiber points (perturb a dependence preserving total coefficient and barycenter if not). Translate x to zero and choose among all such r-vertex simplices containing zero in relative interior one of least positive (r-1)-dimensional Euclidean volume. There are finitely many since the fiber is finite. This simplex contains no other relative interior integer point z. Otherwise subdivide it into the r simplices joining z to its facets. The point zero either lies in a proper face of one of these, giving a representation by fewer than r other integer points, or lies in the relative interior of one smaller-volume simplex. Both are contradictions. Every new vertex is a fiber point by convexity and integrality. This argument needs only uniqueness of the relative interior lattice point, not the stronger absence of nonvertex lattice points on the boundary.

We give an elementary barycentric bound for this situation. Let v_1,...,v_r be the translated integral vertices and beta_1>=...>=beta_r>0 the barycentric coordinates of zero, summing to one. For each t<r write R=sum_{i>t} beta_i and b=(beta_1,...,beta_t). The linear map T=I-b 1^T has determinant R. Consider the open centrally symmetric body of m in R^t defined by |(Tm)_i|<beta_i. Its volume is 2^t product_{i<=t} beta_i/R. If this exceeds 2^t, the body contains a nonzero integral point: its half-body has volume >1, so two distinct points of the half-body have the same residue modulo Z^t, by integrating over a unit fundamental cube; their difference is a nonzero integral point of the body.

Choose the sign of that m so that S=sum m_i<=0. The coefficients
\[
 \gamma_i=\beta_i+m_i-\beta_i S\ (i\le t),\qquad
 \gamma_i=\beta_i(1-S)\ (i>t)
\]
are all positive, sum to one, and give the integer point sum_{i<=t} m_i v_i. It is nonzero, since any proper subset of the v_i is linearly independent (their sole linear dependence has all coefficients nonzero). This contradicts uniqueness of the interior integer point. Therefore
\[
 \prod_{i\le t}\beta_i\le \sum_{i>t}\beta_i \quad(1\le t<r).
\]

For completeness these product-sum inequalities imply beta_r>=1/(S_r-1). Put d_i=1/S_i and R_t=product_{i<=t} d_i=1-sum_{i<=t}d_i (the equality follows immediately by induction from the Sylvester recurrence). We show sum_{i>t}beta_i>=R_t by induction. If this fails first at t, set gamma_i=d_i for i<t and gamma_t=sum_{i<=t}beta_i-sum_{i<t}d_i>d_t. By the previous inequalities the prefix sums of gamma_i-beta_i through j<t are nonnegative, and the sum through t is zero. Since beta_i are nonincreasing, summation by parts gives sum_{i<=t}(gamma_i-beta_i)/beta_i<=0. The tangent inequality log a-log b<=(a-b)/b then yields product_{i<=t}gamma_i<=product_{i<=t}beta_i. But product gamma_i>R_t>sum_{i>t}beta_i, contrary to the product-sum inequality. Taking t=r-1 proves the bound, since R_{r-1}=1/(S_r-1).

For r>=3, x cannot have a bounded-submultiset collision, which would give index 2. Consequently at most one x_j>=M. Every alternative y in the chosen simplex satisfies y_i<=C_r x_i, by nonnegativity and the coefficient bound. Thus
\[
 |y_i-x_i|\le (C_r-1)x_i.
\]
If all coordinates are <M, this immediately bounds the deviations by L_r. Otherwise for the exceptional coordinate j all other x_i are strictly less than w_j/gcd(w_j,w_i)<=w_j, again by the two-weight midpoint test. The weight equation gives
\[
 |y_j-x_j|\le \frac{(C_r-1)\sum_{i\ne j} w_i x_i}{w_j}
 \le (C_r-1)\sum_{i\ne j}w_i.
\]
Thus all deviations have max norm <=L_r.

For r=2, x lies strictly between two integer points on a line. The primitive integer step along their line gives a feasible symmetric pair at x. Any conformal primitive relation summand of that step is feasible in both directions, has max norm <=M, and produces a midpoint. This is within L_2.

In every case the bounded deviations of a minimum representation form a positive circuit of size r (their sole dependence is the barycentric one). Conversely a feasible positive circuit of size <=k always supplies a representation of index <=k. Since L_r<=L_k when r<=k, this establishes Theorem C. No appeal to a bound on n was made.

## 6. Enumeration of the other classes

By Caratheodory in the weight hyperplane, every finite index is <=s. Cap counts at L_s for s>=2. Every dictionary test for all indices, and the vertex/support tests, is determined by this signature. If sigma has saturation set J, the entire multiplicity class represented by it contributes
\[
 z^{w\cdot\sigma}\prod_{j\in J}(1-z^{w_j})^{-1}.
\]
As before, classes of index >=3 have at most one saturated coordinate, hence eventually periodic counts. Index 2 may have many; its rational series is also the total restricted partition series minus the sum of the vertex and higher-index series. The denominators divide a power of 1-z^{lcm(W)}, giving an eventual quasipolynomial of degree at most s-1. These conclusions extend by summation over all exact supports in a fixed alphabet. They do not prove global fixed-n monotonicity between the classes when the alphabet grows with n.

## 7. Exact diagnostic, relation to literature, and limitations

Run from the sims directory:
    
    python shlyk_forbidden_characterization_agent26.py

It constructs the primitive-relation dictionaries by exact integer minors and compares the vertex and support tests to independent exact fiber representations, using the earlier diagnostic modules only for those direct comparisons and inverse enumeration. The test covers 3,959 vertex and 1,203 support cases, including larger multiplicities along accepted rays. It also recovers the first exceptional collision-free nonvertex predecessor (3,3,4,5,13), including the forbidden pattern (2,1,1,0) on W=(3,4,5,13). The general theorems do not depend on these tests.

One-row primitive partition identities/Graver bases, the product-sum inequalities for unique-interior-point lattice simplices, and integer-polytope recognition by LP are established tools. In particular Onn and Shlyk, *Some efficient algorithms for integer partition polytopes*, Discrete Applied Mathematics (2015), DOI 10.1016/j.dam.2014.08.015, develops recognition procedures in the partition-polytope setting. The contributions claimed here are the explicit negative-max circuit dictionaries for support vertices and every convexity index, the sharp size-only cap for vertex/support status, and the ray/periodic structure. The bounded positive circuit construction for vertexhood follows quite directly from standard Graver theory, which is why the support inverse-map cap and index-specific bound are included. A scoped search did not identify this precise combined characterization; this is not a comprehensive novelty review.

Theorem A is a finite forbidden-pattern characterization for arbitrary sizes, not merely a procedure for testing a fixed total; Theorem B gives a genuine structure theorem. It does not give a computationally economical universal closed form, nor determine the global leading asymptotic constant in log s(n). Independent mathematical reviews, source interpretation, and prior-art adjudication are needed before treating the structural question as a verified solution.
