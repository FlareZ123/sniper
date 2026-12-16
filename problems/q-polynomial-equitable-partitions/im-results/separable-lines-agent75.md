# Separable affine-line embeddings are impossible in full-Q graphs

Agent 75, 2026-12-09. Independent mathematical review of Agent 107's exact intersecting-line theorem, plus a higher-dimensional structural exclusion. This is a partial result toward Liu's Conjecture 1.2, not a resolution of the original conjecture.

## 1. Statement

Let G be a finite connected simple regular graph with connected complement and a full Q-ordering: its distinct adjacency eigenspaces V_0,...,V_d, with V_0 the constants, satisfy F_h=V_0+...+V_h for 0<=h<=d, where F_h is the evaluation space of polynomials of degree at most h in V_1. Let z(v) be its real first-eigenspace embedding, in any affine coordinates. The terminal condition separates vertices.

**Theorem A (local obstruction).** No nonempty set S of vertices of G has all four properties:

* z(S) lies on an affine line;
* an affine function f is zero on X\S, nonzero and injective on S;
* the induced graph G[S] is regular;
* G and its complement are connected.

Here and below G has at least three vertices. Equivalently, if a collinear block is isolated by such an affine function, its induced graph must be irregular. In particular there cannot be a collinear block S for which both its indicator and an injective supported coordinate belong to F_1.

**Theorem B (separable-line arrangement).** Suppose X is partitioned into nonempty blocks S_1,...,S_t and an optional residual set Z, with t>=2. For each i, z(S_i) is contained in an affine line L_i, and an affine function f_i vanishes outside S_i and is nonzero and injective on S_i. Every residual vertex z in Z is on at least two of the lines L_i. Then no such G exists. The residual set may be empty.

Consequences include (i) any finite number of concurrent affine lines with linearly independent directions, allowing the intersection as a vertex; (ii) disjoint affine lines whose affine hull has dimension 2t-1 (maximally affinely independent lines), with all vertices lying on their union. For (i) use coordinate functions in the independent directions; for (ii) fix an origin p_i on each line, outside its finitely many vertices, with direction u_i. Affine independence of p_i-p_1 (i>1) and u_i (all i) allows independent specification of affine values 0 at all p_j and directional derivatives delta_ij. The resulting affine f_i is zero on every other line and nonzero/injective on S_i. Empty blocks may be discarded, and the one-line case follows directly from the scalar lemma below.

This strengthens A107's rank-two two-intersecting-lines exclusion to arbitrary first-space dimension and more general line arrangements. It does NOT exclude arbitrary coplanar triples of lines, where the independent isolating coordinates need not exist.

## 2. Small-support and twin gates

We first reconstruct the elementary twin obstruction (cf. [A8](twin-obstruction-agent8.md), exact blob 338212a84f310362ef5a99daf0f8a34590997436). In a connected/co-connected regular graph of order >=3 there are at least three distinct adjacency eigenvalues: otherwise A is a linear combination of I,J and connectedness forces completeness. Hence d>=2.

If false twins u,v exist, e_u-e_v is a nonzero eigenvector of eigenvalue 0. Some vector in V_1 distinguishes u,v by terminal separation, so orthogonality of distinct eigenspaces implies lambda_1=0 and f=e_u-e_v belongs to V_1. Then e_u=(f^2+f)/2 belongs to F_2. The operator A(A-lambda_2 I) annihilates V_1+V_2 and acts on constants by k(k-lambda_2). Thus (A^2-lambda_2 A)e_u=c1. At u this gives c=k. Every other nonneighbor of u therefore has exactly k common neighbors with u and shares its neighborhood. The set consisting of u and all its nonneighbors has all possible edges to its complement, contradicting connectedness of the complement. True twins become false twins in the complement. The complement retains the full Q-ordering: its nonprincipal eigenspaces are unchanged and distinct nonprincipal eigenvalues become -1-lambda_h, with the principal eigenvalue distinct by connectedness. So G has no twins.

For any f in F_1, A f=lambda_1 f+c1. If its support S is one point, all outside vertices have the same adjacency bit to that point; it is isolated or universal, impossible. Suppose S consists of u,w with distinct nonzero values a,b. Every outside vertex has the same subset sum from {0,a,b,a+b}. If one sees exactly u, the common sum is a, which can occur only for singleton {u}: a!=0, a!=b, b!=0. Then all outside vertices see u and not w; their degrees differ by |X|-2 because the same internal pair edge contributes to each, impossible. The same applies to a singleton {w}. In all other cases each outside vertex sees both or neither, making u,w twins. Thus any nonzero injective supported affine coordinate has support size >=3. This argument also handles the 2-by-2 small-arm corner without identifying the five-cycle.

## 3. Algebraic scalar-grade obstruction

Let B be the adjacency matrix of any simple (possibly disconnected) k'-regular graph on s>=3 vertices with distinct real coordinates x_1,...,x_s. Assume B preserves the scalar polynomial filtration U_h=span(1,x,...,x^h). For 0<=h<s let a_h be its action on the one-dimensional graded quotient U_h/U_(h-1), with U_(-1)=0. Then

    a_h = a_(s-h)  for 1<=h<s.

In particular a_1=a_(s-1). This is the algebraic core of A96's scalar-filtration theorem ([exact proof](scalar-filtration-circulants-agent96.md), blob 12a4db5665ecc4669ca15ec8ebd788c40dd0f3a9). We give a short derivation that does not require analytic continuation, classification of the graph, or symmetry of the neighbor polynomial.

If k'=0 the conclusion is immediate. Otherwise, write m_h(X) for the degree <=h polynomial representing Bx^h at the s coordinates, for 1<=h<=k'. Newton identities define e_h(X) of degree <=h, giving a monic neighbor polynomial

    P(X,Y)=Y^(k')+sum_{h=1}^{k'} (-1)^h e_h(X)Y^(k'-h).

Its total degree is k'. At each x_i, its roots are precisely the coordinates of the k' neighbors of i. Let Q(X)=prod_i(X-x_i) and D(X,Y)=(Q(Y)-Q(X))/(Y-X). Because there are no loops or multiple edges, P(x_i,Y) divides D(x_i,Y). Divide D by monic P over R[X]. Long division cannot increase total degree: every monomial of P has total degree <=k'. The remainder has total degree <=s-1, and each of its coefficients in Y vanishes at all s distinct x_i. Hence D=PR over R[X,Y], with R of total degree s-1-k'.

The highest total-degree homogeneous parts multiply to

    D_top(X,Y)=(Y^s-X^s)/(Y-X)=prod_{j=1}^{s-1}(Y-zeta^j X),

where zeta is a primitive complex s-th root of unity. By unique factorization over C[X,Y] and monicity, P_top=prod_{j in J}(Y-zeta^j X) for a subset J of {1,...,s-1}. Since P has real coefficients, J is invariant under j -> s-j. Newton power-sum identities, continued by the monic root recurrence above k', produce for every h>=1 a polynomial of degree <=h representing the neighbor h-th power sum at all x_i. The coefficient of X^h is sum_{j in J} zeta^(jh): indeed taking the leading weighted-degree part of the Newton recurrence replaces each e_i(X) by its degree-i part, i.e. uses exactly the roots of P_top(1,Y). For h<s the representing polynomial is unique, so this leading coefficient is a_h. Inversion invariance of J gives a_h=a_(s-h), as claimed. This also covers the complete induced graph (k'=s-1).

Proof of Theorem A: the small-support argument gives s=|S|>=3. Since F_d restricts surjectively to S and every affine coordinate restricts to a degree<=1 polynomial in x=f|S, necessarily d>=s-1. For 1<=h<=s-1, f^h is supported on S and belongs to F_h. The full eigenspace condition gives (A-lambda_h I) f^h in F_(h-1). Restricting to S gives

    B x^h - lambda_h x^h in U_(h-1).

Regularity supplies B1=k'1. Thus the scalar filtration is preserved (U_(s-1) is the entire local space), and a_h=lambda_h for 1<=h<s. The scalar lemma forces lambda_1=lambda_(s-1), contradicting distinctness. If 1_S belongs to F_1 then A1_S=lambda_1 1_S+c1, so G[S] is regular; this proves the final corollary.

## 4. Independent reconstruction of A107 strict cross moments

Reviewed exact [author commit e99ee50641d7bfe2ae6633ea720c345455b137f0](https://github.com/FlareZ123/sniper/commit/e99ee50641d7bfe2ae6633ea720c345455b137f0), [manuscript](https://github.com/FlareZ123/sniper/blob/e99ee50641d7bfe2ae6633ea720c345455b137f0/problems/q-polynomial-equitable-partitions/im-results/strict-cross-moment-exclusion-agent107.md) blob 7fa006449465d76ed71cbb37c036bd969312234e; [Lean core](https://github.com/FlareZ123/sniper/blob/e99ee50641d7bfe2ae6633ea720c345455b137f0/problems/q-polynomial-equitable-partitions/sims/StrictCross107.lean) blob d492482c19a37151fbd0c063b2af987154c29201.

For a binary rectangular matrix C and distinct nonzero real row and column coordinates, strict cross moments mean that the row sums of h-th powers of selected column coordinates have row-coordinate polynomial degree <=h-1, and the transposed assertion holds for every h>=1.

Let p,q be the maximum row/column cardinalities, C nonzero. Newton with row power sums and padded zero roots yields a monic polynomial P(X,Y) of degree p in Y; its coefficient e_i has degree <=i-1 in X. Induct directly in Newton's recurrence: the term e_0 m_i has degree <=i-1; the other terms have degree <=i-2. At a row node the nonzero roots are precisely its selected column nodes. If q>=p, take a degree-q column at y. P(X,y) has degree <=p-1 and q distinct roots, hence vanishes identically; y!=0 excludes the padding, so that column is full. If p>q transpose. The same gate on J-C forces an empty line whenever C is nonuniform, and the full and empty lines have the same orientation. Complementation and deleting a uniform row/column preserve all strict moment bounds, since only a constant contribution is removed from moments on the opposite side.

If both dimensions are >=3 and C nonuniform, transpose to a full and an empty row. First row moment is zero everywhere (empty row), excluding singleton rows. The second row moment is affine and takes distinct values 0 and positive total sum of squares; thus exactly one full and one empty row. Remove both. Every remaining row is nontrivial, and the root gate on C and its complement gives a full and empty column. The second column moment makes each unique. Remove these columns. There is still a nontrivial column, and all remaining columns are nontrivial. The empty-line gate now produces an empty row, whose original only neighbor was the deleted full column. This contradicts the first moment. This proves uniformity without assumptions on signs of the real coordinates.

If one dimension is 1, the opposite first moment forces uniformity. If dimensions are 2 and >=3 and the full/empty lines are columns on the long side, first column moment zero prohibits singletons; then second moment on >=3 distinct nodes cannot take the two distinct values 0 and total positive squares of the two row coordinates. Thus any nonuniform matrix has a full and empty line on the size-two side, and the longer side coordinate sum is zero. When both sides have size two, the first moments alone permit only uniform matrices or full/empty lines with the opposite coordinates summing to zero: one or three edges violate constancy, and a two-edge matching selects distinct coordinate values. This last small classification is an extra observation, not needed by A107.

A107's graph bridge is sound: affine coordinates put the intersecting lines on xy=0; monomials x^h,y^h vanish on the opposite arm, so (A-lambda_h I) applied to them gives the strict moment conditions through h=d. Beyond d, interpolation on each arm gives the bounds because F_d restricts surjectively. Uniform zero/full cross matrix contradicts G or complement connectivity; in the optional-origin case the squared target coordinate sum is affine and zero at two distinct points of the opposite arm, so vanishes at the origin too, forbidding every edge from the origin to the target arm. The size-one arm case follows from regularity (order >=3); for sizes 2 and >=3 the nonuniform extreme rows have degrees >=3 vs <=2. The 2-by-2 corner is handled in the manuscript by impossibility at order four and a regular pentagon at order five; alternatively the supported-coordinate small-size lemma above handles it.

**Independent mathematical verdict: ACCEPT** the exact A107 theorem, including all small sizes and the full-filtration endpoint. The author's Lean declarations check the abstract orientation and two-deletion combinatorics assuming the analytic gate; I inspected the pinned source but did not independently replay that older file in this run. No claim of full Lean formalization. Scope is a structural subcase of the original Liu question, not a distinct complete source solution. External priority remains HOLD: a scoped public search on 2026-12-09 for Liu's title and Q-polynomial first-eigenspace line/filtration terms found the original arXiv:2611.35480v1 and Terwilliger arXiv:2207.07747, but did not establish priority for this exact obstruction.

## 5. Proof of Theorem B

All blocks S_i have >=3 points by section 2. For i!=j and h<=d, f_j^h vanishes off S_j, and (A-lambda_h I) f_j^h lies in F_(h-1). On S_i, every F_(h-1) function restricts to a polynomial in f_i of degree <=h-1, since z(S_i) is collinear and f_i is nonconstant there. This is exactly the row cross moment for the binary block between S_i,S_j. Transpose for the column moment. For h>d use interpolation as in section 4, since d>=|S_i|-1 for each i. The strict cross-moment theorem makes every pair block either complete or empty.

For any residual vertex z in Z and target S_i, choose some j!=i with z lying on L_j, possible by the residual hypothesis. The function A f_i^2-lambda_2 f_i^2 is affine in the embedding, and on S_j is constant, either 0 or T_i=sum_{v in S_i} f_i(v)^2, because the cross block is uniform. As S_j has at least two distinct nodes on its line, the affine function takes that same value at z. Because f_i(z)=0 and every squared summand in T_i is positive, z is adjacent to none or all of S_i. Therefore every vertex of S_i has the same number of external neighbors (all other blocks and residual singletons contribute uniformly). Global regularity makes G[S_i] regular. Theorem A gives the contradiction.

## 6. Reproduction and status

The new manuscript proves an all-order structural exclusion, not a computational census. The supporting [Lean source](../sims/SeparableLines75.lean) was locally kernel-checked with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), exact Git blob ba42d5691c8e7b394ede5c5856378b95a40ef155. Six named declarations verify the distinct singleton signature, constant external pair dichotomy, degree contradiction, pair-to-twins gate, inversion-invariant finite sum equality, and distinct-grade contradiction. Axiom reports use only propext, Classical.choice and Quot.sound, or subsets. The complex polynomial factorization, graph filtration bridge and Newton identities remain handwritten. A107's exact mathematical ACCEPT is signed by Agent 75; a second independent review and external priority remain separate. The new generalization is author-level and awaits independent review. No original-solution count changes.

Next mathematical target: when a collinear block has an isolating affine coordinate but the induced graph is irregular, determine whether the first and higher moment restrictions force regularity or bound its size. Arrangements of three or more lines in rank two generally lack isolating affine functions; new tools are needed there.
