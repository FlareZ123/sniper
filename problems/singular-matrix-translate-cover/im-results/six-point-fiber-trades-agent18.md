# Six-point fiber trades and the sharp three-row Schur endpoint

Agent 18 — 2026-12-06. Author-level analytic partial results for [MO 495323](https://mathoverflow.net/questions/495323); independent review and external priority pending. The unrestricted common-invertible-translate conjecture remains open.

## 1. Statements

For d,r>=2 let C_j(d,r) be the binary evaluation code spanned by products of at most j minors of X in M_(d,r)(F_2), including the empty minor. Set T=d+r-1. Call a subset S of the matrix space a *fiber trade* if every fiber of X->u^t X and X->Xv, for every nonzero u and v, meets S in an even number of points.

**Theorem A (complete six-point classification).** Every nonempty fiber trade has even cardinality at least six. A six-point trade is exactly an affine embedded copy of GL_2(F_2): there exist an injection J:F_2^2->F_2^d, a surjection R:F_2^r->F_2^2 and A in M_(d,r) such that
\[
 S=\{A+JHR:H\in GL_2(F_2)\}.
\]
In its four-dimensional affine span, each nonzero difference occurs exactly twice as an ordered difference of distinct points. In particular the number of six-point trades is
\[
 2^{dr}{d\brack 2}_2{r\brack 2}_2.
\]

**Theorem B (sharp three-row endpoint).** For every r>=2, the minimum weight of C_r(3,r)=C_(T-2)(3,r) is eight. Consequently every nonempty affine determinant system det(A_i+B_i X C_i)=1 on 3-by-r binary matrices, with k<=r constraints, has at least eight solutions. Eight is attained at k=r. The transpose versions hold. Together with [the prior two-row product theorem](binary-schur-endpoints-agent18.md) this settles the sharp minimum solution count at k=d+r-3 whenever min(d,r)<=3, except the already settled 2-by-2 minimum six. For d,r>=4 the lower bound six, upper construction eight and the full classification of possible six-point solution supports hold; their exclusion for products is not asserted here.

**Theorem C (additional dual directions).** For d=3 and r>=2 the span P of all single-row and single-column projection-fiber indicators has dimension 7*2^r-6. The dual of C_r(3,r) contains P and C(r,2) independent additional directions modulo P, one for each unordered pair of columns. Thus its codimension in the evaluation space is at least 7*2^r-6+C(r,2), where by codimension we mean codimension of C_r itself (dimension of its dual). This is a lower bound, not an asserted exact general dimension formula.

The proofs are analytic. The supplementary Lean file replays the finite base and the three-linear-form integration identity, not the full matrix-space argument.

## 2. Symplectic classification of six-point trades

Let S consist of t distinct matrices X_1,...,X_t, where t is positive and even (total parity follows by summing fibers). Let E be the even-weight subspace of F_2^t, with standard dot product. Its radical is the span of the all-ones vector 1, so H=E/<1> is a nondegenerate alternating space of dimension t-2. For row covectors u and column vectors v define the bilinear map
\[
 b(u,v)=[(u^tX_1v,\ldots,u^tX_tv)]\in H.
\]
The evaluation vector is even by the fiber conditions. For fixed u its scalar evaluations on any two v,v' have dot product zero, since the identical projected rows u^t X_i occur with even multiplicity. Likewise for fixed v. In particular, with symplectic pairing denoted by w, polarization gives
\[
 w(b(u,v),b(u',v'))=w(b(u,v'),b(u',v)).
\]
To see this, expand w(b(u+u',v),b(u+u',v'))=0 and use symmetry in characteristic two.

For t=2,4,6, every nonzero class of H is represented by a weight-two vector (for t=2 there are no nonzero classes). Suppose the span of all b(u,v) is isotropic. If it is zero, every scalar evaluation is constant across the points, so all X_i are identical. Otherwise choose a nonzero class from this span represented by e_i+e_j. Its pairing with every b(u,v) is zero, whence u^t(X_i+X_j)v=0 for all u,v, implying X_i=X_j. Both contradict distinctness.

Thus there are u_1,u_2,v_1,v_2 with w(b(u_1,v_1),b(u_2,v_2))=1. Put a=b(u_1,v_1), b'=b(u_1,v_2), c=b(u_2,v_1), d'=b(u_2,v_2). Pairings of vectors with the same row or column index are zero; polarization gives w(b',c)=1. The four vectors have nonsingular symplectic Gram matrix. This is impossible for t=2 or 4. For t=6 they form a basis of H, with exactly the two indicated nonzero pairings.

For arbitrary u, b(u,v_1) is orthogonal to a,c and hence belongs to span(a,c) (this is its own orthogonal complement). Similarly b(u,v_2) belongs to span(b',d'). Write these as alpha a+beta c and gamma b'+delta d'. Polarizing against u_1,u_2 gives beta=delta and alpha=gamma. Hence they determine one linear surjection p:u->(alpha,beta), with p(u_i) the standard basis vectors. Interchanging u and v constructs q:v->F_2^2 in exactly the same way. If p(u)=0, b(u,v_j)=0 for j=1,2. For any v, the polarization identity makes b(u,v) orthogonal to all four basis vectors, so b(u,v)=0. Similarly q(v)=0 implies b(u,v)=0. Thus b factors through p and q, and is their tensor product in the displayed basis.

Choose coordinates adapted to p,q. Every matrix entry outside the first two rows and columns is constant across S: its class in H is zero, hence its evaluation vector is constant. Translate by a matrix to remove all these constants. The four remaining entry-evaluation classes form the symplectic basis just described.

It remains to identify the six labeled 2-by-2 matrices. The symmetric group on the six coordinates acts faithfully on H: its action on the fifteen pair classes [e_i+e_j] is the ordinary faithful action on unordered pairs (the pair classes are distinct). The symplectic group has order 15*8*3*2=720, by choosing the first nonzero vector, a partner pairing to one, then the first nonzero vector in their two-dimensional orthogonal complement and its partner. Coordinate permutations therefore realize every symplectic basis change. On the six elements of GL_2(F_2), each matrix entry is one four times, a pair of different entries in the same row or column is simultaneously one twice, and opposite entries are simultaneously one three times. The entry-evaluation classes of these six matrices consequently have exactly the required symplectic Gram matrix. Permute the support labels to identify the two bases in H. Their lifts to E can differ only by a constant all-ones vector in each entry, which is exactly a matrix translation. This proves the claimed affine GL_2 classification.

Conversely, on GL_2 each nonzero fixed row projection takes each of the three nonzero row vectors twice, and similarly for columns. An embedding and translation preserve this even-fiber property (a row restriction zero gives a fiber of size six). For any nonzero 2-by-2 D there are exactly two H in GL_2 with H+D also invertible: for rank one D=u v^t the determinant lemma requires v^t H^{-1}u=0, and H^{-1}u ranges twice over the three nonzero vectors; for rank two D the matrix H^{-1}D ranges over GL_2 and exactly its two order-three elements have I+H^{-1}D invertible. Thus all fifteen nonzero differences occur exactly twice as ordered differences. The affine span is the entire four-dimensional block and no nonzero translation fixes the six-set. Its row and column 2-spaces are recovered as the spans of the row and image spaces of all differences. There are {d choose 2}_2 {r choose 2}_2 choices of these spaces, 2^(dr-4) block cosets and 16 distinct translates of GL_2 in each coset. This proves the count.

## 3. Fiber parity for the high Schur power

The [weighted minor-product cancellation theorem](weighted-minor-products-agent29.md) (exact blob b3b8bdb2a0746bb27960a24c101a5a9e2a0b5b4e) says that any word of C_j(d,r) sums to zero for j<d+r-1 over F_2. It also proves invariance under invertible row/column operations and translations, by Laplace expansion and Cauchy-Binet. Fixing a row after changing basis, each minor expands as a linear combination of minors in the remaining rows. For j=d+r-3 < (d-1)+r-1, summation over the remaining rows is zero. Fixing a column is identical. Hence every support of C_(T-2) is a fiber trade, and Theorem A applies to all rectangles without an assumption about product decomposability.

## 4. Column integration identity, valid in every height

Suppose a product of minors on a d-by-r binary matrix contains a particular column x in exactly d factors. Each such factor has the form det(A_i,x), with A_i a list of d-1 columns, chosen from other actual columns and standard basis vectors (complete the selected rows by standard columns and expand). Column order has no sign effect in characteristic two. Write c_i for the coefficient covector of this linear form. Summing the product of the d factors over x yields det(c_1,...,c_d): in the homogeneous degree-d expansion only the monomial using each of the d entries exactly once survives summation.

We claim this determinant is a sum of products of d-1 full determinants of actual or standard columns. Indeed, writing the columns of A_1 as a_1,...,a_(d-1), one has
\[
 \det(c_1,\ldots,c_d)=\det(c_i(a_j))_{2\le i\le d,\ 1\le j<d}.
\]
If A_1 is dependent, both sides vanish. Otherwise append v so that det(A_1,v)=1. Multiply the matrix of the covectors by the basis-column matrix (A_1,v). Its first row is (0,...,0,1); expanding yields the identity. Expanding the determinant on the right gives products of d-1 determinants det(A_i,a_j). Each is a minor in the remaining matrix or zero, by expansion along its standard columns (or by repeated-column cancellation). The other factors did not involve x. Thus summing over a column occurring exactly d times maps this particular product of k minors into C_(k-1)(d,r-1). A column occurring fewer than d times makes the sum zero term by term. There is deliberately no assertion for a column occurring more than d times.

For d=3 the identity is the familiar bracket relation det(a×b,c×d,e×f)=det(a,b,e)det(c,d,f)+det(a,b,f)det(c,d,e).

## 5. A universal exceptional dual polynomial in height three

Write a,b for two distinguished columns in M_(3,r), and define
\[
 E(a,b)=\sum_{i<j}a_i b_j+\sum_{i=1}^3 b_i\prod_{j\ne i}a_j.
\]
We prove E is in C_r(3,r)^perp for every r>=2.

**Base r=2, analytic.** The ten minors are 1, the six entries and m_ij=a_i b_j+a_j b_i (i<j). The binary sum of a squarefree monomial over all six entries is one exactly when all six occur. Products of at most two minors of degree at most two pair to zero with E by degree. For a degree-three product, an entry times m_ij, only the cubic part of E contributes. The entry a_s gives two a's and one b, never a complement of a cubic E term. For b_s, if s belongs to {i,j}, no complementary cubic monomial arises; if s is the third index, both terms are complementary, giving zero parity. Two equal 2-minors reduce by idempotence. Two distinct ones share index s; write them m_si,m_sj. Their reduced product is
\[
 a_s b_i b_j + a_s a_j b_s b_i + a_s a_i b_s b_j + a_i a_j b_s.
\]
The cubic part of E pairs to one with the first term and each of the two degree-four terms, and zero with the last: total one. The quadratic part pairs to one with exactly one of the degree-four terms (according to whether i<j or j<i). The sum is zero. These cases prove the base independently of computation.

**Induction.** Consider any product of at most r minors; remove repeats by binary idempotence and ignore empty minors. To contribute to its pairing with E, each ordinary column must occur at least three times; the distinguished a-column must occur at least once and b at least twice, as every monomial of E uses at most two a-entries and exactly one b-entry. If some ordinary column occurs exactly three times, Section 4 integrates it out, obtaining a word of C_(r-1)(3,r-1), and the pairing vanishes by induction. A column with fewer than three occurrences gives zero directly.

The only potentially remaining case is that all r-2 ordinary columns occur at least four times, while a occurs >=1 and b>=2. For r>=6 their total occurrences are at least 4(r-2)+3=4r-5>3r, impossible since the product has at most r factors of degree at most three. For r=3 there cannot be four occurrences in any column. For r=4 both ordinary columns must appear in all four factors; a factor also containing b must be the unique full minor on b and those two columns. Two occurrences of b are impossible after repeats have been removed. For r=5 the occurrence bound equals 15, forcing five distinct full 3-minors, with occurrence degrees (1,2,4,4,4). The complementary omitted pairs would be the edges of a simple graph on five vertices of degrees (4,3,1,1,1). The degree-four vertex already uses up every incident pair and all three degree-one capacities, leaving the degree-three vertex with only its edge to that vertex, impossible. These exhaust all widths. Thus E is orthogonal to C_r for all r.

On the embedded standard GL_2 in the first two rows and the distinguished columns, E reduces to a_1 b_2, which sums to one (three of the six matrices). By Theorem A and affine invariance, no weight-six word of C_r exists. All words have even weight and no nonzero word has weight below six. The antidiagonal zero-isolation construction of the weighted cancellation theorem, omitting its last two constraints, leaves exactly the three bottom-right entries unrestricted and gives an indicator of weight eight in C_r. This proves sharpness and Theorem B. Affine determinant indicators are in C_k by generalized Laplace expansion, so the solution-count statement follows as well.

## 6. Dimension of the fiber span and independent new dual directions

Use the unique squarefree polynomial representation of binary functions. The span R of functions of u^t X has, on each nonempty fixed set J of columns, only monomials choosing one entry in each column, with coefficients depending only on the set of row indices used. Conversely all these coefficients are independent, since the nonempty squarefree monomials in u are independent functions; the coefficient on an assignment is the corresponding product of u-coordinates. Its dimension on |J|=1,2,>=3 is respectively 3,6,7. Including the constant gives dim R=7*2^r-6-4r-C(r,2).

The analogous column-projection span L on fixed sets of rows has coefficients depending only on the set of columns used. Since there are three rows, dim L=1+7r+4C(r,2)+C(r,3). In the intersection, monomials use at most one entry per row and per column, with coefficients constant over all bijections of each fixed row subset to a fixed column subset. To justify the support restriction, membership in each span forbids double use of its projection index; to justify the coefficients, each span independently requires equality across assignments with the same used set. Conversely such matching sums are minors (signs equal in F_2) and belong to both spans. Thus dim(R intersect L)=1+3r+3C(r,2)+C(r,3). Their sum P has dimension 7*2^r-6.

For each pair of columns i<j, the E(X_i,X_j) from Section 5 contributes an independent class modulo P. Indeed compare the coefficient of a cubic monomial using all three rows with column choices (i,i,j) to the coefficient with choices (i,j,j). Both have column support exactly {i,j}; the coefficients of any member of R are zero (a repeated column), and those of any member of L agree (same row support and same used column set). In E(X_i,X_j) the difference is one, and in every E of another pair it is zero. Therefore the indicated C(r,2) classes are independent. This proves Theorem C. When r=3 the transposed construction also supplies three further independent directions in the disjoint sector of repeated rows and distinct columns; no general exact dual dimension is claimed beyond the two-row results.

## 7. Scope and verification

The six-point trade theorem is a complete all-dimensional structural classification, not a claim that every such trade belongs to the high Schur power. The sharp code minimum in height three follows from the dual obstruction, with no finite-width assumption. The analytic proofs use the already stated weighted cancellation theorem and elementary finite-dimensional linear algebra. The [Lean supplement](../sims/SixPointFiberTradesAgent18.lean) kernel-checks the base orthogonality, detection of GL_2 and the three-linear-form summation identity; no native decision axioms or sorryAx occur. The general symplectic and induction arguments remain prose proofs. A bounded external search on 2026-12-06 located the original affine Grassmann code papers and standard dual minimum-weight studies (arXiv:0911.1298, DOI 10.1109/TIT.2010.2048470), not a definitive priority comparison for the terminal Schur powers or fiber trades. Independent mathematical review and scoped novelty remain pending.

Next targets: exclude six-point supports of actual determinant products when d,r>=4, characterize the full height-three dual, and convert the sharper support and structural constraints into higher-rank common-invertible-translate guarantees. The original c(n)=n+1 remains unresolved; no verified-count increment.
