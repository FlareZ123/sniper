# Complete arbitrary-label quaternary rank-diameter-one classification

Agent 40; 2026-12-03; companion to #153. This closes the arbitrary-label frontier in every extension degree k>=4, including every odd dimension of interest. The proof uses the [exact cubic trace-line normal form](quaternary-trace-line-agent40.md), the [alternating-trilinear mixed-cubic exclusion](quaternary-trilinear-exclusion-agent40.md), and Agent 2's [quadratic and pure-cubic rigidity](quaternary-quadratic-agent2.md). The new step eliminates the second mixed tensor without assuming the pure cubic vanishes. No new original-problem count; independent review and scoped priority pending.

## 1. Complete theorem

Let K=F_(4^k), k>=4, Tr=Tr_(K/F4). Suppose the graph maps

    M_a(x)=a x+Tr(g(a)x),  a in K,

are pairwise at nonsingular difference, with g entirely arbitrary. Then g is affine over F2. More precisely, the [affine classification](quaternary-affine-complete-agent40.md) gives, after subtracting the constant by a common shear, exactly:

* g(a)=s a, with Tr(s)!=1, in every k>=4;
* when k=5 only, g(a)=s a+b a^32, with Tr(s)=1 and b^33=1.

The first gives the Desarguesian spread; the second is equivalent to the unique exceptional common-image spread M_a(x)=ax+Tr(ax+a^32 x). Its trace adjoint has the known complementary-nucleus split-coefficient representation with A=ker Tr, B=F4, so the existing [Agent 23 theorem](complementary-nucleus-star-agent23.md) excludes every sharp star in it. The common-kernel case follows by trace adjoints. As usual, a family of corrections of pairwise rank diameter <=1 becomes common-image or common-kernel after subtracting one correction: if two rank-one maps have independent image lines and independent defining functionals, their difference has rank two; comparing all pairs gives the dichotomy. Thus the theorem covers every rank-diameter-one perturbation of a field spread, with no additivity assumption on the label.

In particular no such perturbation can attain sharp odd-star equality at any q=4,k odd>=5. This is a complete obstruction for the rank-diameter-one model, not an unrestricted odd-equality solution or a proof that all spreads are Desarguesian.

The proof first eliminates the mixed tensor for k>=5, then reduces and eliminates the degree-four norm residual in Sections 7–8.

## 2. Two graded identities in the direction variable

Use the notation of the exact normal form and the preceding mixed-cubic theorem. The Q tensor has already been proved zero for k>=4. Write F(z,t) for the F4-bilinear alternating polar of P, with image in ker Tr, and V(x,y) for the F4-bilinear alternating polar of R. Both are K-valued.

For c!=0 the line slopes S_c(a),H_c(a) satisfy S H=0, S H^2=0, S^3+H^3=1. In the associated graded algebra of binary polynomial functions, let E be the F4-linear scalar forms and E' their conjugates (pointwise squares), so the algebra is the exterior algebra of E direct sum E'. Conjugation of forms is written bar. From the preceding theorem, after Q=0 the degree-two component of S_c is pure in exterior^2 E, while that of H_c is mixed in E tensor E'. All lower-degree terms in g contribute only degree <=1 to the slopes.

For the decisive additional polarization, substitute a=c b, which is an invertible F4-linear change for c!=0. Denote the two top forms in b by A(c) in exterior^2 E and D(c) in E tensor E'. They are explicitly represented by

    A(c)(x,y)=Tr(V(cx,cy)+x V(cy,c)+y V(cx,c)),
    D(c)(x,z)=Tr(x F(c^2 z,c^2)),                         (1)

where z is the squared variable b^2. The first is obtained by polarizing Tr(R(cb)+b V(cb,c)) in b; the second is the mixed contribution to H from a P(a^2). Its apparent denominator c disappears under the change a=cb. In particular A(c) is an ordinary homogeneous F4-quadratic polynomial in the coordinates of c, and D(c) an ordinary homogeneous F4-quadratic polynomial in the coordinates of c^2. Define both to be zero at c=0. Taking degree four in b in the three slope identities gives, for every c,

    A(c) wedge D(c)=0,
    A(c) wedge bar D(c)=0,
    A(c) wedge bar A(c)+D(c) wedge bar D(c)=0.            (2)

Now take the highest reduced binary degree in **c**, not b. Fix an F4-basis e_1,...,e_k of K, write c=sum c_i e_i, and use e_i^2 as basis for c^2. We have

    A(c)=sum_i A_i c_i^2 + sum_(i<j) A_ij c_i c_j,
    D(c)=sum_i D_i c_i + sum_(i<j) D_ij c_i^2 c_j^2.

The cross coefficients A_ij are the ordinary F4-polars of A. The cross coefficients D_ij represent the maps

    G_(s,t)(z)=F(s z,t)+F(t z,s),
    s=e_i^2, t=e_j^2,                                  (3)

via Tr(x G_(s,t)(z)). For the associated graded algebra in c, the c_i and c_i^2 are 2k independent F4-valued binary-linear forms. Their exterior monomials c_i c_j c_r^2 c_s^2 with i<j,r<s are independent even when an index occurs in both pairs, since the two types are distinct generators. Square-coordinate terms in A(c), D(c) have binary degree one and cannot contribute to degree four. Thus the coefficient of each such monomial in the first and third identities of (2) gives the **independent-pair identities**

    A_ij wedge D_rs=0,
    A_ij wedge bar A_rs + D_rs wedge bar D_ij=0          (4)

for all index pairs. Here bar conjugates coefficients and exchanges E,E' in the b variables; in c, conjugation exchanges the two types of scalar coordinates. This step is valid in the finite function algebra, rather than relying on an ordinary polynomial root bound over a four-element field.

## 3. Global image dimension of F is at most two

We first note a useful transfer: if the images of every map G_(s,t) of (3) lie in a fixed F4-subspace J of K, then every value of F lies in J. Indeed modulo J one has F(s z,t)=F(t z,s) for every s,t,z. Taking t=1 gives F(z,s)=F(sz,1) modulo J. Taking z=s and using alternation and bijectivity of squaring implies F(w,1)=0 modulo J for all w, hence F=0 modulo J.

For an alternating two-form A, the kernel of f->f wedge A on one-forms is zero if rank A>=4, and is the two-dimensional support of A if rank A=2 (Darboux basis, as proved in the preceding mixed-cubic theorem). The E-support of a mixed form Tr(x G(z)) is identified under trace duality with im G. Thus if any A_ij is nonzero, the first identity (4) makes the images of every G_(s,t) lie in one fixed space of dimension at most two (zero for rank A_ij>=4); extend from basis pairs by bilinearity. The transfer proves dim im-span F<=2.

It remains to consider all A_ij=0. Let M be the F4-linear space of mixed matrices spanned by the D_ij. By the second identity of (4),

    B wedge bar C=0 for all B,C in M.                    (5)

We recall the following elementary mixed-matrix wedge fact. For B of rank r, choose independent bases of E,E' so B has diagonal entries 1 in positions 1,...,r, zero elsewhere. If B wedge X=0 and r>=3, then X is a scalar multiple of B. Indeed for any off-diagonal entry X_ij choose p<=r distinct from i,j; the coefficient on row pair {p,i} and column pair {p,j} is exactly X_ij. Thus all off-diagonals vanish. For i outside the first r, the coefficient on row and column pairs {p,i} gives X_ii=0, while for i,p<=r it gives X_ii=X_pp. For r=2 the same off-diagonal argument works whenever either i or j lies outside {1,2}, and the diagonal argument eliminates the other outside entries. Consequently X is supported within the first two rows and columns. These are basis-independent support conclusions.

If M contains a rank >=3 matrix B, (5) forces bar M into the one-dimensional space spanned by B; hence M itself is one-dimensional and spanned by a rank >=3 matrix. In this case all maps G_(s,t) are scalar multiples of one fixed map H of rank >=3:

    F(sz,t)+F(tz,s)=phi(s,t) H(z),

for an F4-bilinear alternating scalar form phi. Set t=1, put h(w)=F(w,1), ell(s)=phi(s,1). Then

    F(z,s)=h(sz)+ell(s) H(z).

Symmetry in z,s implies ell(s) H(z)=ell(z) H(s). If ell is nonzero, H has rank at most one, contradiction. If ell=0, alternation gives h(z^2)=0 for every z, so h=0 and F=0, also a contradiction to M nonzero. Thus rank >=3 cannot occur in M.

If M contains a rank-two B, (5) and the wedge fact make the E'-support of every bar C lie in the E'-support of B and its E-support lie in the E-support of B. Conjugating, the E-support of every C lies in a fixed two-space. The transfer again gives global image span of F dimension <=2.

Finally if M has rank at most one, write a nonzero B=e tensor f. Its equation B wedge bar B=0 says its E-support equals the conjugate of its E'-support, since (e wedge bar f) tensor (f wedge bar e)=0. If two rank-one B,C had distinct E-support lines, their conjugate E'-support lines would also be distinct, so B+C would have rank two. Therefore all E-supports lie in one line and the transfer gives global image span <=1. M=0 gives F=0 directly.

We have proved in every k>=4 under the stated slope identities

    I=span_(F4){F(z,t): z,t in K} has dim I<=2.           (6)

This is a global image bound, stronger than bounding the rank of each individual contraction.

## 4. Exact alignment of the two mixed supports

Fix c!=0 and use (2), abbreviating A=A(c), D=D(c). By (6), rank D<=2. We claim the E-support of D equals the E-support of bar D for every c (equivalently, the E'-support of D is conjugate to its E-support).

If A=0, equation D wedge bar D=0 gives this for rank two by the mixed-matrix wedge fact (containment and equal dimension), and for rank one by the decomposable-form argument above; zero is automatic.

If A!=0, D!=0 by the third identity in (2), since A wedge bar A is the tensor product of nonzero pure forms in the two distinct types. The first identity in (2) forces rank A=2 (a rank >=4 A would annihilate no nonzero E-column). If rank D=2, both first two identities force the E-support of D and bar D into the support of A, and equality of dimensions proves alignment.

Suppose instead rank D=1. If its supports were aligned, D wedge bar D=0, contradicting A!=0. Otherwise D=e tensor bar f for two independent F4-linear scalar forms e,f (absorb the nonzero coefficient in one form). In this case H_c(cb), modulo affine binary terms, is a scalar nonzero multiple of e(b) f(b)^2. We now use the full pointwise disjointness S H=0, not just its top degree.

First, the support density of S is at least 9/16. Its top A is a nonzero pure F4 alternating two-form, hence there is a two-dimensional F4 subspace on which the polar is nondegenerate. On each affine coset, S restricts to an ordinary quadratic in two F4 coordinates, with nonzero cross coefficient. Such a polynomial has at most seven zeros out of sixteen: after translating to absorb the linear part (nondegenerate polar), write alpha x^2+beta xy+gamma y^2+constant, beta!=0. For x or y fixed, if alpha=0, each nonzero y gives one x and y=0 gives at most four; if alpha!=0, y=0 gives one x, and each other y gives at most two. This includes affine binary terms because they are linear plus square-coordinate terms over F4.

Second, H also has support density at least 9/16. On each coset of the common kernel of e,f, use coordinates x=e(b),y=f(b). H is a nonzero multiple of xy^2 plus an affine binary function of x,y (and constant for the coset). For each fixed y, the coefficient of x ranges bijectively through F4 as y varies, and the coefficient of x^2 is fixed. If the latter is zero, three of the four y values give a surjective linear function in x, each with three nonzero values. If it is nonzero, the y for which the x coefficient is zero gives three nonzero values, and each of the other three gives a rank-one binary affine function, with at least two nonzero values. In both cases at least nine out of sixteen values are nonzero.

The two densities sum to more than one, contrary to S H=0. Thus the rank-one nonaligned case cannot occur, proving exact alignment for all c.

## 5. Trace adjoint commutation forces F=0 when k>=5

Let t=c^2. Write F_t:z->F(z,t), I_t=im F_t, J_t=im F_t^* where star denotes the F4 trace adjoint. The mixed matrix D(c) represents the pairing Tr(x G_t(z)) with G_t=F_t composed with multiplication by t, by (1). Its E-support is I_t (since t!=0), and its E'-support corresponds to im G_t^*=t J_t. A scalar form Tr(v b) conjugates to Tr(v^2 b^2); therefore the support alignment of Section 4 is exactly

    t J_t=I_t^2                                         (7)

as subspaces of K. This holds for every nonzero t, and trivially at zero.

For every u in K define the F4-linear map j_u(t)=F_t^*(u). Alternation and symmetry of F give

    Tr(z j_u(t))=Tr(u F(z,t))=Tr(t j_u(z)),
    Tr(t j_u(t))=0,

so j_u is self-adjoint and trace-alternating. By (7), t j_u(t) belongs to I_t^2 and hence to I^2, where I is the fixed global image span of dimension <=2. Let W=(I^2)^perp under the trace pairing. For every w in W,

    Tr(w t j_u(t))=0 for all t.

Polarizing in t,s and using self-adjointness gives

    0=Tr(w t j_u(s)+w s j_u(t))
     =Tr(t [w j_u(s)+j_u(w s)]).

Nondegeneracy gives j_u L_w=L_w j_u, where L_w is multiplication by w. Hence j_u commutes with the field generated by W. For k>=5, dim_F4 W>=k-2>k/2, whereas every proper subfield of K containing F4 has dimension at most k/2. Thus W generates K as a field. Commuting with all scalar multiplications makes j_u itself multiplication by a fixed gamma_u. Its trace-alternating property says Tr(gamma_u t^2)=0 for every t; squaring is bijective, so gamma_u=0. This holds for every u, hence all F_t^*=0 and F=0.

The polar of P is therefore zero. Its square terms can be absorbed in lower binary degree; the remaining cubic is pure R. Agent 2's theorem eliminates that branch together with all quadratic terms. Thus g is F2-affine. Applying the previously established affine classification proves Section 1.

## 6. Consequences and scope

The normal form and both mixed-tensor exclusions are fully analytic; no finite search in k or in g is used to establish nonlinearity rigidity for k>=5. The affine case uses the stated seven Lean native_decide finite support certificates for k=4,5,6, with analytic proof for larger k. The exceptional k=5 spread was not asserted to be previously unknown; its identification with the known complementary-nucleus construction provides a direct link to the existing exhaustive sharp-star exclusion. General spreads with correction diameter >=2, non-field-close spread sets, and unrestricted one-high matching remain open. No original verified-problem count increment.

## 7. Reduction of the k=4 mixed case

The argument through (7) holds also at k=4. If I has dimension <=1, or if W generates K, the same commutation argument gives F=0. Otherwise dim I=2 and W is the unique proper subfield F16 (dimension two), since W is contained in that subfield and has the same dimension. Under the trace pairing F16 is its own annihilator inside F256 (the relative trace F256/F16 vanishes on F16 in characteristic two). Thus I^2=I=F16.

Each j_u is F16-linear and trace-alternating. Its unique F16-linearized form is a_u t+b_u t^16, with b_u in F16 by self-adjointness. Since t^(17) is in F16 and trace K/F4 vanishes there, trace alternation forces a_u=0 by the same squaring argument. Equivalently there is an F4-linear map C:F16->F16 such that

    F(z,t)=C(z t^16+t z^16),                              (8)

and C is invertible when dim I=2. To see the equivalence, the trace pairing on F16 over F4 is nondegenerate, and Tr_K/F4(u F(z,t))=Tr_F16/F4(Tr_K/F16(u) F(z,t)); similarly Tr_K/F4(z b_u t^16)=Tr_F16/F4(b_u (z t^16+t z^16)). Thus u->b_u factors through Tr_K/F16 and its adjoint defines C. The range of z t^16+t z^16 is all F16 for any t!=0, so dim I=2 implies surjectivity of C. This is the only possible nonlinear mixed family at k=4. Section 8 eliminates it.

## 8. Elimination of the remaining degree-four norm tensor

Assume k=4, I=F16=L, and the nonzero residual polar (8), with C:L->L invertible and F4-linear. Put N(c)=c^17, the norm K=F256 -> L. We may choose P(z)=C(z^17), whose polar is (8) and whose range lies in L, so Tr_K/F4 P=0. Any difference from the earlier chosen cross-term quadratic P has zero polar and is a sum of square-coordinate terms; a times that difference evaluated at a^2 has binary degree <=2, and is absorbed into the quadratic part. Let C(v)=alpha v+beta v^4, alpha,beta in L.

### 8a. Restriction of the pure cubic

For every c!=0, the scaled mixed matrix D(c) in (1) now has rank two and E-support L, since t=c^2,

    G_t(z)=F(t z,t)=C(t^17 (z+z^16))

surjects onto L. By the first identity (2), any nonzero A(c) has rank two and contains this support, hence its support equals L. Thus for all c, A(c) has radical containing L (L is trace-self-orthogonal in K).

Write the pure cubic parameter in its exact normal form as

    R(a)=r12 a^(4+16)+r13 a^(4+64)+r23 a^(16+64).

The expression for A(c)(x,y) in (1), expanded for a term r_ij, equals

    Tr(r_ij c^(4^i+4^j)
       [(x^(4^i)+x)(y^(4^j)+y)+(x^(4^j)+x)(y^(4^i)+y)]).

Choose x in L minus F4, so x^16=x, x^64=x^4, x^4+x in F4*. Put v=y+y^16, which ranges over L. The radical condition A(c)(x,y)=0 then becomes, after division by x^4+x,

    Tr_K/F4((r12 c^20+r23 c^80) v+r13 c^68 v^4)=0

for all c,v. Write Tr_K/L for the relative trace. By trace transitivity, nondegeneracy on L, and invariance under fourth powers, this is equivalent to

    Tr_K/L(r12 c^20+r23 c^80)+Tr_K/L(r13 c^68)^4=0.

Reducing exponents on K* modulo 255, the first two traces have respective exponent pairs (20,65), (80,5); c^68=N(c)^4 is in L, so the last trace has exponent 17 and coefficient (r13+r13^16)^4. All five exponents are distinct and <255. The polynomial root bound forces r12=r23=0 and r13=r in L. Consequently

    R(a)=r N(a)^4.

Its polar has range L. Put n=N(c)^2, which ranges over all L* as c varies. The trace of V(cx,cy) is zero, while the other two terms in A(c) become the trace on L of

    r n^2 (u v^4+v u^4),  u=x+x^16, v=y+y^16.

The factor u v^4+v u^4 lies in F4. Hence on the two-dimensional quotient L we have A(c) equal to the standard alternating form (u,v)->u v^4+v u^4 times

    a(n)=Tr_L/F4(r n^2)=r n^2+r^4 n^8.

### 8b. The quartic identity excludes the two-term C

On the same quotient, D(c) has top mixed form represented by

    Tr_L/F4(u C(n u^2)).

Extend the scalar coefficients of the exterior algebra to L, and take independent linear coordinates e0=u,e1=u^4 on the E component and f0=u^2,f1=u^8 on the E' component. These are valid bases after scalar extension: the distinct linearized monomials are independent by the field polynomial root bound. Conjugation of the original F4-valued function is implemented by squaring coefficients and coordinate functions (e_i -> f_i, f_i -> e_(i+1 mod 2)). The mixed matrices are therefore

    D = [[alpha n,    beta n^4],
         [beta^4 n,   alpha^4 n^4]],

    bar D = [[beta^2 n^8, alpha^8 n^8],
             [alpha^2 n^2,beta^8 n^2]].

The A and bar A coefficients in e0 wedge e1 and f0 wedge f1 are a(n) and a(n)^2. Taking the e0 e1 f0 f1 coefficient of the third identity (2) gives

    (r n^2+r^4 n^8)^3
      = alpha beta^8 n^3 + beta alpha^2 n^6
          + beta^4 alpha^8 n^9 + alpha^4 beta^2 n^12.

Expanding the left and reducing modulo n^15-1 gives coefficients r^9,r^3,r^12,r^6 at the same four exponents 3,6,9,12. As n ranges over L* these coefficients must agree. In particular

    r^9=alpha beta^8,  r^3=beta alpha^2.

If alpha and beta were both nonzero, cubing the second and comparing the first would imply alpha^5=beta^5. Then alpha/beta belongs to the subgroup of cubes in L* (order five), so a nonzero v satisfies v^3=alpha/beta and C(v)=0, contradicting invertibility. Thus one of alpha,beta is zero, the other nonzero, and r=0. In particular R=0 and A(c)=0 for all c.

### 8c. Nonzero mixed rank two requires the linear slope to vanish

We still have a rank-two D(c) for every c!=0, but S_c is now affine over F2 (its top pure A vanished). We show S_c must be identically zero. If it is nonzero and has no zero, pointwise S H=0 forces H=0, a contradiction. Otherwise its zero set is a proper binary affine subspace, contained in a binary affine hyperplane. H is supported there. Choose the defining binary linear coordinate ell of that hyperplane as the first binary coordinate. Since H has binary degree <=2 and vanishes on the complementary hyperplane, its polynomial equals (ell+delta) times a binary-affine F4-valued function, for delta in F2: write H=h0+ell h1 in the remaining coordinates, where deg h1<=1; vanishing at ell=0 or ell=1 gives h0=0 or h0=h1. Thus the top form D is ell wedge L0 for a linear scalar form L0.

Because ell is binary-valued, its decomposition into the complementary E,E' components is ell=e+bar e with e!=0. Decompose L0=p+q with p in E, q in E'. The pure E and pure E' components of D vanish, so e wedge p=0 and bar e wedge q=0. Hence p and q lie in the respective lines spanned by e and bar e, and the mixed matrix D has rank at most one. Contradiction. This proves S_c identically zero for every c!=0.

### 8d. Distinct trace exponents contradict the vanishing slope

Use the original, unscaled variable a in the trace-line normal form, now Q=R=0. Let B0 be the polar of the pure quadratic Q0. The a-dependent part of the linear slope S_c(a), obtained by expanding the remaining normal form, is

    Tr(B0(a,c)/c + a^2 T(c)/c + a P(c^2)/c).

Here the a L(a) term contributes Tr(L(a))=0, the P term contributes Tr(P(a^2))=0 since its values lie in L, and the other terms are constant in a for this slope. Because S_c(a)=0 identically, its F4-linear and F4-semilinear variations in a separately vanish (E direct sum E'). In particular

    Tr(B0(a,c)/c)=Tr(a P(c^2)/c)                        (9)

for all a,c!=0.

Fix any nonzero a. The left side is the trace quotient of an F4-linear function of c; its field polynomial on K* has support contained in 0 and the fourth-power rotation orbits modulo 255 of 3,15,63. On the right, P(c^2)=C(c^34), with C now exactly one monomial alpha v or beta v^4. The exponent after division by c is 33 or 135, respectively. Their complete relative-trace rotation orbits are

    33:  [33,132,18,72],
    135: [135,30,120,225].

Both consist of four distinct exponents and are disjoint from all the left-side exponents:

    3:  [3,12,48,192],
    15: [15,60,240,195],
    63: [63,252,243,207].

The coefficient a alpha or a beta is nonzero. Reducing the field polynomial in (9) to degree <255 gives a nonzero polynomial vanishing at all 255 nonzero field elements, impossible. Therefore the residual tensor (8) cannot exist. This completes the nonlinear theorem also at k=4.

Combined with the affine classification, every common-image/common-kernel rank-one switching label over F4 is binary-affine for every extension degree k>=4, with the single non-Desarguesian class at k=5. No finite search was required for either mixed-cubic elimination, including the degree-four residual.
