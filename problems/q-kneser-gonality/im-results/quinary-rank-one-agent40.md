# Arbitrary-label quinary rank-one rigidity in every extension degree at least five

Agent 40; 2026-12-04. New analytic restricted-family theorem, not a resolution of unrestricted odd q-Kneser sharp equality. It uses the [prime trace-line normal form](prime-trace-line-normal-form-agent40.md) (blob `91f221a67254426a53dc952fae1a4ecdd8a5bd0d`) and, at the end, the [cubic-label rigidity theorem](cubic-label-rank-one-agent40.md) (blob `418c65c81413392acc58df10b9b61cccd3e0f34a`), which itself uses the all-field trace-linearized candidate. Independent mathematical reviews and external priority remain pending.

## 1. Statements

Let K=F_(5^n), Tr=Tr_(K/F5). Suppose g:K->K is arbitrary and every difference of distinct maps

    M_a(x)=a x+Tr(g(a)x),  a in K,

is nonsingular. Then:
* For every n>=5 the reduced F5-coordinate degree of g is at most five.
* If its degree-five homogeneous part is zero, then g is scalar affine for n>=5.
* For every n>=5, the degree-five part is also zero, so g(a)=gamma a+b with 1+Tr(gamma)!=0.

Consequently for n>=5 every rank-diameter-one perturbation of a field spread is Desarguesian (common kernel by adjoint, common correction by shear). In particular it cannot produce a sharp odd star by the existing Desarguesian obstruction. Higher correction ranks and unrestricted spreads are not settled here.

We give an elementary proof, including a finite-field quadratic-rank lemma. The accompanying [exact coefficient checker](../sims/quinary_rank_one_agent40.py) is only a replay of constant-size symbolic tables, not a search over extension degrees or labels.

## 2. Line permutations and the graded algebra

The rank-one determinant equation says 1+Tr((g(a+c)-g(a))/c)!=0 for every a and c!=0. Equivalently, on each affine F5-line, t->t+Tr(g(a+t c)/c) is a permutation of F5. Its unique reduced polynomial in t has zero fourth-degree coefficient, since its values sum to zero. Write it as A t^3+B t^2+C t+D.

Every such permutation satisfies

    B^2=3 A C,   and   A=B=0 implies C!=0.                  (1)

If A=0, a nonconstant quadratic is not a permutation, so the assertion follows. If A!=0, translating t depresses the cubic; the monic depressed cubic t^3+lambda*t is a permutation exactly for lambda=0. For lambda=1 or 4 it has a nonzero root; for lambda=2 the values at 1 and -2 coincide; for lambda=3 the values at 1 and 2 coincide. This proves (1).

Write Z_i(x)=x^(5^i), indexed cyclically modulo n, and use the exact trace-line normal form cited above, which applies because the permutation line sum vanishes. The reduced polynomial functions have a basis of monomials with each conjugate-coordinate exponent <=4. Multiplication in the associated graded algebra is in K[Z_0,...,Z_(n-1)]/(Z_i^5): replacing Z_i^5 by Z_(i+1) lowers total degree by four. This also follows directly from distinct ordinary field exponents 0,...,5^n-1, and the Moore invertibility of the linear coordinates.

For fixed c!=0 substitute a=c b. In the top homogeneous degree of the coefficient of t^j, the contribution of a homogeneous label term of degree d is the ordinary t^j coefficient before reducing t^5=t; terms t^(j+4) have degree in b smaller by four. In particular at the largest surviving degree d the top part of (1) has b-degree 2d-4 and is precisely the discriminant B_top^2-3 A_top C_top in the graded algebra. No lower label terms contribute to it.

For a polynomial P(u,v), write A_P,B_P,C_P for the coefficients of t^3,t^2,t in P(u+t,v+t). For two coordinate pairs e,f of a fixed type P the mixed discriminant coefficient is

    D(e,f)=2 B_e B_f-3(A_e C_f+A_f C_e),                   (2)

using the graded multiplication just described. All table entries below are in F5.

## 3. Elimination of degree seven

In degree seven the normal form gives, for each unordered pair {i,j}, exactly a scalar multiple of

    c_i^3 c_j^3 P_7(b_i+t,b_j+t),
    P_7(u,v)=u^4 v^3+u^3 v^4,

where c_i=Z_i(c) and b_i=Z_i(b). Indeed the parameter T in that theorem has T_i=T_j=3; the two conjugate components have equal coefficients w_T/4 after division by c_i or c_j. Denote the scalar coefficient by lambda_ij. Its nonzero support is invariant under cyclic rotation by the normal form's Frobenius covariance.

The degree-ten discriminant equation in b, for any fixed c!=0, forces all products of the coefficients on disjoint pairs to vanish. Here is an explicit coefficient isolation: for any four distinct indices, relabel them 0,1,2,3. Monomials of b-degree ten supported on all four indices can arise only from the three disjoint pairings

    01|23, 02|13, 03|12.

For b-exponents (3,3,2,2), (3,2,3,2), (3,2,2,3), the coefficient matrix of (2) in these three pairings is

    [1 3 3]
    [3 1 3]
    [3 3 1].

To check it, directly expand P_7: A=u^4+u^3v+u^2v^2+uv^3+v^4; B=-2(u^4v+u^3v^2+u^2v^3+uv^4); C=-2(u^4v^2+u^3v^3+u^2v^4). The matrix determinant is 3 in F5, so every disjoint pair product is zero. Since each c_i is nonzero, this is a constraint on lambda itself.

A family of two-element sets with no disjoint pair is either a star or contained in a triangle: choose two intersecting edges xy,xz; any edge avoiding x must be yz, after which no fourth vertex can occur. A nonempty family invariant under the transitive cyclic rotation cannot have isolated vertices, and it is regular. For n>=5 no star or triangle is such a family. Thus every degree-seven coefficient vanishes.

## 4. Elimination of degree six

The degree-six normal form has two oriented parameters per unordered coordinate pair. If T_i=2,T_j=3, its contribution is

    lambda_(i,j) c_i^2 c_j^3 P_6(b_i+t,b_j+t),
    P_6(u,v)=2u^3v^3-u^2v^4,

because 1/3=2 and 1/4=-1 in F5. Reversing the orientation exchanges u,v. Again the support of the unoriented pairs is rotation invariant.

Now take b-degree eight of (1), and then direction-variable degree ten (each individual c-monomial is reduced). For four distinct indices labeled so that 0,1 have c-exponent 2 and 2,3 exponent 3, the c-monomial c_0^2 c_1^2 c_2^3 c_3^3 has exactly two possible contributing products, 02|13 and 03|12, with orientations as indicated. Products with a c-coordinate exponent >=5 lose degree and cannot contribute, and overlapping pairs with no carry have support at most three. The identity holds at c=0 too because these positive-degree leading terms vanish there; hence reduced c-monomials can be compared.

For b-exponents (3,1,1,3) and (3,1,3,1), respectively, the two mixed coefficient rows are (1,0) and (0,1). For direct calculation:

    A=2u^3-u^2v+uv^2-2v^3,
    B=u^3v+2u^2v^2-2uv^3-v^4,
    C=u^3v^2+2u^2v^3-2uv^4.

Thus no two disjoint oriented parameters can both be nonzero. The same star/triangle and rotation argument eliminates the entire degree-six part. This proves the first assertion.

## 5. A universal F5 quadratic-rank lemma

Suppose A,B,C are scalar polynomials on F5^r of total degrees at most 2,3,4, respectively, and satisfy (1) pointwise. Then the homogeneous quadratic part of A has rank at most three.

Assume rank>=4. By completing squares and restricting to a four-dimensional affine subspace, choose coordinates with A=xy+Q(z,w), where Q has nondegenerate binary quadratic part, with a possible constant. To justify the choice: any nondegenerate quadratic form of dimension >=3 over F5 is isotropic (two scaled square sets each have three elements, so two diagonal squares attain any prescribed value, including the negative of a third nonzero term). An isotropic nonzero vector in a nondegenerate space extends to a hyperbolic plane by choosing a partner of nonzero bilinear pairing and adjusting its square to zero. Its nondegenerate complement has rank at least two; retain any diagonalized nondegenerate two-space. Translations in this nondegenerate four-space remove its linear terms.

Since B vanishes on the zero locus of A, divide its polynomial by xy+Q, repeatedly replacing xy by -Q. The remainder is

    b_0(z,w)+sum_(i=1)^3 b_i(z,w) x^i
             +sum_(i=1)^3 d_i(z,w) y^i,

where b_i,d_i have degree <=3-i. The quotient has degree <=1. For fixed z,w, substitute y=-Q/x at the four nonzero x values. The four independent functions 1,x,x^2,x^3 on F5* give

    b_0=0, b_1-d_3 Q^3=0, b_2+d_2 Q^2=0, b_3-d_1 Q=0.    (3)

When Q=0, setting x=0 and varying y also gives every d_i=0. The nondegenerate binary Q attains 0 by the scaled-square-set argument. Since d_3 and b_3 are constants, both vanish; (3) then gives b_1=0 and d_1=0 at every point (including Q=0).

We prove d_2=0. At any z0=(z,w) with Q(z0)!=0, there is a vector v with quadratic leading coefficient a=Q_h(v)!=0 and with the vertex value k of Q(z0+t v) nonzero. Otherwise, writing its linear coefficient as ell(v), the quadratic polynomial ell(v)^2-4Q(z0)Q_h(v) would vanish wherever Q_h(v)!=0. A nonzero polynomial of total degree <=2 on F5^2 has at most 10 zeros by the elementary polynomial root bound, while Q_h!=0 at >=15 points. The resulting polynomial identity would make the nondegenerate rank-two Q_h rank at most one. This contradiction proves the assertion. Shift t to the vertex, so Q=a t^2+k with ak!=0. On this line d_2=m t+r and b_2 is affine. The degree-four and degree-three coefficients in the reduced identity b_2+d_2 Q^2=0 are r a^2 and 2m a k, respectively (t^5 reduces to t). Thus r=m=0, and d_2(z0)=0. It is already zero at Q=0. Consequently b_2=0 too. All these coefficients vanish identically as polynomials because their individual degrees are <5.

We have proved B=A L as an ordinary polynomial on this four-space, for affine L. Hence D=C-A L^2/3, of degree <=4, is zero wherever A!=0, and is nonzero wherever A=0 by (1). Fix z,w with Q!=0. On x=0 the polynomial D(0,y) vanishes everywhere; since total degree <=4, its y^4 coefficient (independent of x) is zero. For x!=0 the polynomial in y now has degree <=3 and vanishes at the four y with xy+Q!=0, forcing it to vanish at the remaining y too. This contradicts nonvanishing at A=0, establishing the rank lemma.

The proof is genuinely finite-field: it does not assert that a vanishing function lifts to an unrestricted polynomial identity of degree >=5.

## 6. Elimination of the quintic potential for every n>=5

After Sections 3--4 the normal form writes the degree-five part of g as

    G_5=Z_0^2 partial_0 F,

where F is a Frobenius-invariant scalar quartic with no pure coordinate powers Z_i^4. Regard F as a homogeneous F5-valued quartic on K. Let T be its unique symmetric four-linear polarization, F(c)=T(c,c,c,c), possible since 4! is invertible. Define h(c) in K and the self-adjoint F5-linear operator H_c on K by trace duality:

    Tr(a h(c))=T(a,c,c,c),
    Tr(a H_c(b))=T(a,b,c,c).

Thus h is cubic, H_c quadratic in c, and h(c)=H_c(c). In conjugate coordinates h=partial_0 F/4: differentiate F(c) in the a direction, compare the conjugate-coordinate expression with 4T(a,c,c,c), and use Frobenius invariance.

For fixed c!=0 the leading quadratic part of the t^3 coefficient A of the full line permutation is

    Q_c(a)=T(a,a,c,c)-Tr(a^2 h(c)/c).                        (4)

Indeed the degree-five trace term is sum_i ((a_i+t c_i)^2/c_i) partial_i F(a+t c). Expand partial_i F=4T(e_i,a+t c,a+t c,a+t c); the three contributions to t^3 are 4 sum_i (a_i^2/c_i)T(e_i,c,c,c), 24T(a,a,c,c), and 12T(a,a,c,c). Since 4=-1 and 36=1 modulo 5, this gives (4). Reduction of t^5 affects only the coefficient C, not A. Lower homogeneous parts of g contribute at most linearly to A. Similarly B has degree <=3 and C <=4 in a, so Section 5 applies.

The rank lemma gives rank(Q_c)<=3 for every nonzero c. We now exploit (1) more fully, removing the former n>=13 restriction.

### 6.1. Six universal coefficient templates

Write the symmetric tensor coefficients of F as f_T, where T is a multiindex of weight four and

    F(Z)=sum_T m_T f_T Z^T,  m_T=4!/prod_i(T_i!).

The pure coefficients f_(4e_i) vanish. Equivalently write f_ijkl with four indices, symmetric in its indices. The nonzero support is invariant under cyclic rotation by Frobenius covariance. In a=c b, the contribution of the term indexed by T to the traced label on the line is

    m_T f_T c^T (S_T(b)-t) prod_i(b_i+t)^T_i,
    S_T(b)=sum_i T_i b_i.

This is obtained by summing (b_i+t)^2 times the i-th derivative in b of the monomial; the common multiplier is sum_i T_i(b_i+t)=S_T(b)-t. Let A_T,B_T,C_T be the coefficients of t^3,t^2,t in (S_T-t) prod_i(b_i+t)^T_i.

Compare the b-degree-six part of (1), then the c-degree-eight part. For a direction exponent U of weight eight with all U_i<=4, the coefficients of c^U involve exactly the products f_T f_R with T+R=U, both of weight four, and all their entries <=3. Terms with a direction carry have strictly smaller degree. This comparison is valid because the identity also holds at c=0 for these leading homogeneous expressions. The coefficient matrix for these products has one column for each T<=R in lexicographic order, given by

    m_T m_R (B_T^2-3 A_T C_T)                  if T=R,
    m_T m_R (2 B_T B_R-3(A_T C_R+A_R C_T))     if T<R,

in the b-polynomial ring with b_i^5=0. Rows are indexed by monomials of b-degree six. Only the following six choices of U are needed. Their reduced row echelon forms over F5 are listed as strings of single-digit entries; zero rows are omitted.

    U             nonzero RREF rows
    (4,3,1)       113
    (4,2,2)       1004 0104 0014
    (4,2,1,1)     10004 01004 00104 00014
    (3,3,2)       10004 01040 00122
    (3,3,1,1)     1000004 0100022 0010031 0001004 0000113
    (2,2,2,2)     1000000031 0100000400 0010000112
                  0001000220 0000100040 0000010301 0000001112

For a transparent reproducible computation, the accompanying checker enumerates T in the indicated lexicographic order, expands each (b_i+t)^T_i by the binomial theorem, forms the displayed column polynomials by multiplication with exponent truncation, and applies modular Gaussian elimination. This is a fixed finite computation of six matrices with at most ten columns, independent of n, and no search over finite fields or labels.

In particular, for distinct i,j,k the template (4,2,2) implies

    f_iijk^2 = f_iijj f_iikk = f_ijkk f_iiij = f_ijjk f_iiik. (6)

For distinct i,j,k,l the template (4,2,1,1) implies

    f_iijj f_iikl = f_iijk f_iijl = f_ijkl f_iiij.            (7)

These identities imply that each symmetric matrix (f_iijk) indexed by j,k != i has rank at most one: if every diagonal is zero, (6) makes every entry zero. Otherwise pivot at a nonzero diagonal j. The pivot formula follows for k=l from (6), and for distinct k,l not equal to j from (7); entries in row or column j satisfy it automatically.

### 6.2. The support graph has at most one nontrivial component

Define an undirected graph on the n conjugate-coordinate indices by the rule ij is an edge iff f_iijj != 0. Rotation invariance makes it regular. If i has distinct neighbors j,k, (6) makes f_iijk nonzero, then f_ijkk and f_iiij nonzero. Apply (6) at repeated index k to see that jk is an edge. Thus each nontrivial component is a clique. A nonempty regular graph has no isolated vertices.

Suppose two distinct components contain edges ij and kl. On these four indices, all coefficients of type 211 vanish: their square in (6) is a product of two edges, and at least one of the edges must cross between components. In the template U=(2,2,2,2) with the coordinates ordered i,j,k,l, the columns numbered 1,2,4,6,7,8 (starting at 0) are therefore zero, as all are products of type-211 coefficients. Column 9 is f_ijkl^2. The row 0010000112 forces column 9 to vanish. The row 1000000031 then forces column 0 = f_iijj f_kkll to vanish, a contradiction. Hence the support graph is either empty or complete.

### 6.3. The complete graph gives a rank obstruction

In the complete case all type-22 and type-211 coefficients are nonzero by (6); all type-31 coefficients are nonzero by the other products in (6), and all type-1111 coefficients are nonzero by (7).

Fix index 0. The rank-one matrix (f_00jk) for j,k != 0 can be written f_00jk=C v_j v_k with C and every v_j nonzero, without taking any square root: pivot at one diagonal, set C to that diagonal and normalize the corresponding row. Put b_j=f_000j. For distinct j,k,l != 0, (7) gives

    f_0jkl b_j = C^2 v_j^2 v_k v_l.

Interchange j and k to obtain b_j/v_j=b_k/v_k. A distinct l exists because n>=5. Write D for this common nonzero ratio. It follows that f_0jkl=(C^2/D)v_j v_k v_l. The same formula with k=l distinct from j follows from (6). Set

    v_0=D/C,  lambda=C^3/D^2.

All the coefficients containing 0 just computed agree with f_ijkl=lambda v_i v_j v_k v_l. To verify the remaining nonpure coefficients, fix k!=0 and use the rank-one matrix at repeated index k with pivot 0:

    f_kkij=f_kk0i f_kk0j/f_kk00 = lambda v_k^2 v_i v_j
    (i,j != k).

All entries on the right were computed above (including i=0 or j=0). For m distinct from 0,k, use (6) at k to get f_kk0m^2=f_k00m f_kkkm, giving f_kkkm=lambda v_k^3 v_m. The companion equation f_kk0m^2=f_k0mm f_kkk0 similarly gives f_kkk0. Finally apply (7) at any index of a coefficient with four distinct nonzero indices to establish the same factorization for type 1111. This covers all nonpure types. Consequently, with L(Z)=sum_i v_i Z_i,

    F(Z)=lambda (L(Z)^4-sum_i v_i^4 Z_i^4).

In (4) a pure power contributes zero: its two terms in the i-th coordinate cancel exactly. Thus in conjugate coordinates the matrix of the leading quadratic form Q_c is

    lambda L(c)^2 (v v^T - L(c) diag(v_i/c_i)).

Choose c with L(c)!=0. Such c exists because the nonzero linearized polynomial L(c) has ordinary degree at most 5^(n-1), strictly below |K|. All c_i and v_i are nonzero. The diagonal matrix in parentheses is invertible before the rank-one update, so the resulting rank is at least n-1 (and equals n-1 because c is in its kernel). Passing from conjugate coordinates to a basis over F5 uses an invertible Moore matrix and preserves rank over K; the original F5-valued form has that same rank over F5. Since n>=5, this contradicts the rank bound 3.

### 6.4. The empty graph gives a directed matching obstruction

If the support graph is empty, (6) kills every type-211 coefficient. For any four distinct indices, the (2,2,2,2) row 0010000112 now gives f_ijkl^2=0, so type 1111 vanishes too. Only type 31 can survive. Draw an arc i->j if f_iiij!=0.

For distinct i,j,k, use U=(3,3,2) with i,j the coordinates of exponent 3. Row 01040 says f_iiik f_jjjk=0 because its other column is a product of type-211 coefficients. Thus every vertex has indegree at most one. Transitive rotation invariance makes the indegrees constant and the outdegrees constant; if any arc exists, both constants are one. The arcs form directed cycles.

The row 113 for U=(4,3,1) with coordinates i,j,k reduces to f_jjji f_iiik=0: its other products contain a type-211 coefficient. Hence no directed two-step path on three distinct vertices is possible; every cycle must have length two. For n>=5, a nonempty regular directed matching contains at least two disjoint cycles. Choose disjoint arcs i->k,j->l; the template (3,3,1,1) with coordinates i,j,k,l has row 0100022 forcing f_jjjl f_iiik=0, since the other columns in that row involve type 211. This is again a contradiction.

Both support cases are impossible for nonzero F. Therefore the quintic potential vanishes in every n>=5.

## 7. Elimination of the quartic once the quintic vanishes

Assume G_5=0 (no dimension restriction beyond n>=5). For fixed c, A has degree <=1, B<=2, C<=3. If A is nonconstant, make an affine coordinate change with A=x. The equation B=0 on x=0 implies B=x L with affine L, by ordinary polynomial uniqueness on the other coordinates. Then C-x L^2/3, of degree <=3, vanishes for all x!=0. Holding every other coordinate fixed, it has four roots and degree <=3, so also vanishes at x=0. This contradicts (1). Therefore A is constant in a for each c.

The degree-four normal form is G_4=Z_0 H with trace-zero homogeneous cubic H. For each degree-three multiindex T, let h_i(T) be the coefficient of Z^T in sigma^i H; then sum_i h_i(T)=0. At a=c b its traced line contribution is

    c^T L_T(b) product_j (b_j+t)^T_j,
    L_T(b)=sum_i h_i(T)b_i,

since the L_T(t) term is zero. Its t^3 coefficient is exactly c^T L_T(b). Therefore the vanishing of the linear-in-a part of A gives sum_T c^T L_T(b)=0 for all c!=0 and b. It also holds at c=0. Polynomial uniqueness in the reduced c and b coordinates gives all L_T=0, hence H=0. We are down to degree <=3.

Apply the already proved cubic-label rigidity theorem for characteristic >=5 and n>=5: g=gamma a+b, with 1+Tr(gamma)!=0. The graph shear removes b and the invertible output map y->y+Tr(gamma y) takes the remaining family to field multiplication. This proves the stated Desarguesian conclusion. A family of correction maps of pairwise rank diameter <=1 reduces to common image or common kernel after subtracting one member; the common-kernel case is the trace adjoint.

## 8. Scope and reproducibility

This extends the prior degree-at-most-three theorem to completely arbitrary F5 labels for every n>=5. It supersedes the earlier n>=13 result in commit e2cea8fcd34c680b0fd490ffd2fa9c3fe3b4e639; the six new potential templates remove the rank-12 threshold. The proof uses no enumeration over n or labels. The original degree-seven/six tables and the six new constant-size coefficient matrices can be reproduced by

    python3 problems/q-kneser-gonality/sims/quinary_rank_one_agent40.py

The checker reproduces the matrices by polynomial multiplication and Gaussian elimination in F5 and was executed locally on the exact source blob ce608cde61ce395294c3606b7041e836dd945b15. No unrestricted spread, sharp star or original-problem count claim is made. Scoped search on affine-plane direction theorems (Blokhuis, Ball, Brouwer, Storme, Szonyi, "On the number of slopes of the graph of a function defined on a finite field") does not immediately imply the result: omitting the trace-zero slope hyperplane still permits more than half the directions. Comprehensive priority and independent mathematical review remain necessary.
