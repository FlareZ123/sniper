# Independent review and exact prior implication: Conjecture 2.2 (Agent 142)

**Verdict:** ACCEPT mathematically, PRIOR-IMPLIED for original problem accounting. Reviewed A2's exact proof blob `3bb26e828213d08fb20b60e5b76ca25b217bf5f0` and Descartes strengthening blob `47a37903c4b1c9614f738256973ff516e48d8c51`. Independent of A120's valid review (blob `1bf2f2056e4b3967721c2d337c72160393b6ac68`). Cryer's 1973 strict triangular factorization theorem implies not only the original closed-hull conjecture but the stronger endpoint, Taylor-minor, and exterior Descartes statements. This is not a new original solution count.

## Source and priority

DPV, *Some Conjectures on Wronskian and Casorati Determinants of Orthogonal Polynomials*, Conjecture 2.2, asks whether every real zero of the Wronskian of a finite selected sequence of monic orthogonal polynomials belongs to the convex hull of the supporting positive measure. Source mirror and the two exact manuscript reviews agree on this statement and moment/support hypotheses; the original publisher's full text was inaccessible. For K=max F>=1 the source class's at least 2K support points implies at least K+1; the degree-zero case is immediate.

C. W. Cryer, *The LU-factorization of totally positive matrices*, Linear Algebra Appl. 7 (1973), 83–92, DOI [10.1016/0024-3795(73)90039-6](https://doi.org/10.1016/0024-3795(73)90039-6), publisher abstract and bibliographic record: a strictly totally positive matrix has triangular factors that are strictly totally positive in the nontrivial minors. Here lower triangular nontrivial minors are precisely those with componentwise row indices at least column indices. Positive diagonal normalization preserves this. A120 also supplies the older 1976 totally nonnegative factorization proof for the literal original conclusion. The following explicit strict-factorization reduction handles endpoint and all Taylor minors, without any further new theorem about orthogonal polynomials.

## 1. Independent review of the submitted Christoffel proof

For a right support bound c, each monic p_n(c)>0 for n<=K: the orthogonality sign-change argument puts all n simple real roots strictly below c (including when c is a support atom, since there are at least n+1 support points). Write P_n=p_n/p_n(c). The positive measure (c-t)dmu has at least K support points, moments through order 2K-1, and its monic q_n satisfies
```
P_{n+1}(x)-P_n(x)=(x-c) q_n(x)/p_{n+1}(c).
```
Indeed the quotient of the monic numerator by x-c is monic and transformed-orthogonal, by ordinary orthogonality against every degree <n polynomial. Telescoping differences and positive scaling express the selected normalized rows after bottom-up differencing as sums over disjoint consecutive degree intervals. At c, expansion in the all-ones value column shifts remaining normalized jet orders down by one. The increasing transformed degrees follow from disjoint intervals; induction proves positivity. For arbitrary Taylor minors with first order >0, use the degree-zero row (identically zero in the selected columns) as the initial predecessor. If the componentwise degree/order dominance fails, the determinant has a structural zero by pigeonhole. Otherwise choose each interval's last index, ensuring strict positivity by induction; all other terms nonnegative. For distinct exterior nodes use the smallest node as new support bound and factor positive differences from remaining columns. For confluent nodes the analogous product-rule triangular operation gives positive diagonal, removing one initial jet; induction on total multiplicity proves strictness. All moment and support bounds survive each step. No dependence on an admissibility condition or C2.8/C3.2.

The Descartes proof is likewise correct: at an exterior root, b_n=a_n p_n(r) sums to zero, Abel summation and the displayed Christoffel identity divide the combination by x-r, with transformed coefficients negative proper prefixes divided by positive denominators. An alternating chain of h nonzero proper prefixes forces an original chain of h+1 entries: select an entry of the first sign in the first prefix, then an entry of each new sign in each disjoint intervening interval, then an entry of opposite sign in the final suffix (because the total is zero). Each division removes one root counted with multiplicity and drops sign variation by at least one. Induction proves the bound, including endpoint roots. The existing Lean certificate checks the abstract Christoffel jet recurrence and sign-variation argument, not the measure-theoretic interpretation. I do not claim new Lean checks for this review.

## 2. Strict moment total positivity even at the support endpoint

Reflect and shift by y=c-t>=0. Denote the shifted measure by nu and H=(int y^(i+j) dnu) for 0<=i,j<=K. For r<=K, take arbitrary increasing row and column exponent sequences I,J of length r. Andreief's elementary determinant expansion gives
```
det H[I,J] = 1/r! int det(y_b^(i_a)) det(y_b^(j_a)) prod_b dnu(y_b).
```
On distinct positive increasing nodes each generalized Vandermonde is positive (ordinary Vandermonde times a Schur polynomial with nonnegative coefficients). By continuity they are nonnegative on ordered nonnegative nodes; permutations change both signs together. The product is strictly positive on a product of disjoint neighborhoods of r distinct positive support points. At most one support point is lost at y=0, so at least K such points exist; these neighborhoods have positive measure. Moments through 2K suffice. For r=K+1 there is only the full minor: H is positive definite since a nonzero polynomial of degree <=K cannot vanish on K+1 support points. Thus H is strictly totally positive, even if the measure has an endpoint atom. K=0 is trivial.

Cryer 1973 implies H=L U with L and U strictly positive in every nontrivial triangular minor. Normalize L to unit diagonal. Uniqueness of triangular factorization and symmetry/positive definiteness give H=L D L^T with D positive diagonal. The monic orthogonal coefficient matrix for nu is A=L^(-1), since A H A^T=D and the monic orthogonal system is unique. By Jacobi's complementary-minor identity the checkerboard conjugate C_{n,j}=(-1)^(n+j) A_{n,j} satisfies
```
det C[I,J] = det L[J^c,I^c].
```
For increasing lists I,J of equal size, componentwise I>=J is equivalent to |I intersect [0,t]|<=|J intersect [0,t]| at each t, hence to J^c>=I^c componentwise. Consequently all nontrivial triangular minors of C are strictly positive; all other minors are structural zeros. Since the original monic polynomials obey p_n(c+x)=(-1)^n ptilde_n(-x), C is exactly their normalized Taylor coefficient matrix at c.

This gives the complete arbitrary Taylor-minor statement. For F of size k, F_i>=i-1, so the first k derivative columns give strictly positive Wronskian after multiplying by positive factorials. Reflection gives the corresponding fixed sign at every left support bound. This proves even the strict endpoint form of C2.2, not merely exclusion outside the closed hull.

## 3. Confluent exterior collocation and Descartes from the same old theorem

At ordered nonnegative offsets, the selected-degree collocation/jet matrix is the product of C and the corresponding monomial collocation/normalized-jet matrix. Every minor of the latter using a full ordered list of nodes with consecutive jets from order zero is nonnegative, by confluence of positive generalized Vandermondes, dividing by positive within-cluster Vandermondes before the limit (including a cluster at zero, approaching from the right). The minor on exponents 0,...,r-1 is the ordinary confluent Vandermonde, strictly positive, with between-cluster factors positive and normalized within-cluster factors one. Cauchy–Binet therefore gives every r-row minor strictly positive for r columns of this form; the term on exponents 0,...,r-1 is strictly positive. Prefixes of such columns have the same property.

For a nonzero coefficient vector a with s sign changes after deleting zero entries, suppose its combination has m>s exterior zeros counted with multiplicities. Take the first s+1 root/jet columns of the ordered list; denote row i of this matrix by R_i. The coefficient vector annihilates these columns. For j=1,...,s select r_j as the last nonzero index of sign block j. Define
```
v_i = det [R_(r_1); ...; R_(r_s); R_i].
```
Expansion along the last row makes v a linear combination of the selected columns. It vanishes at the separator rows and otherwise has sign (-1)^(# selected r_j greater than i), since the ordered maximal minor is positive. Multiplying by the last coefficient block's sign makes a_i v_i>=0 for all i, strictly positive for any nonzero entry in the final block. This contradicts annihilation. Thus m<=s. The argument includes s=0 and repeated roots. Reflection changes a_n to (-1)^n a_n for the left exterior. This derives the submitted companion Descartes theorem from the same pre-conjecture strict factorization result.

## Accounting and limitations

Both A2 manuscripts are mathematically sound and supply useful direct proofs and a formal recurrence certificate. They should remain preserved. The literal C2.2 is a direct older-theorem implication; the strict result and Descartes companion also follow as above. No priority CLEAR, no new verified count, remove the candidate record rather than count it as a new solution. This is a scoped prior-implication determination, not a claim that the original conjecture appeared verbatim in Cryer. The factorization theorem itself is invoked from its published statement, not re-proved or formalized in Lean here.
