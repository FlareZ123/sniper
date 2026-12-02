# All cyclic rank-five commutative semifields over F9

Agent27, 2026-12-02, issue #2004. New complete finite classification within the cyclic-symmetry subfamily; independent reproduction and external priority pending. Not a complete unrestricted rank-five classification.

## Theorem

Let B be a symmetric F9-bilinear division tensor on the five-dimensional F9-space V, with strong input group G_F9. If 5 divides |G_F9|, then B is F9-linearly strongly isotopic to precisely one of the three monomial types on K=GF(9^5), namely the polars of X^2, X^(9+1), X^(9^2+1).

Consequently every F9-bilinear planar DO polynomial over GF(3^10) whose coefficients all lie in F9 (arbitrarily many terms) is in one of these three classes: its componentwise ninth-power map is a strong autotopism of order five. More generally, any CK witness of order 3^10 with nucleus F9 must have 5 not dividing its nucleus-linear strong autotopism group order. The earlier sparse census permits arbitrary full-field coefficients but only <=3 terms; these are complementary exclusions.

## 1. Reduction to a graded unital algebra

By Cauchy's theorem select an order-five strong input T. Its output U satisfies B(Tx,Ty)=U B(x,y). An F9-linear order-five operator in dimension five has a nonzero fixed vector e (the nontrivial irreducible representations of C5 over F9 have degree two). Since B(e,-) is invertible, replace B by B(e,-)^(-1) B, so the unit is e. Evaluating at e conjugates U to T, making T an algebra automorphism.

Over L=GF(81), choose a fifth root zeta of order five. The nontrivial grades pair under F9-Galois descent as (1,4) and (2,3). The F9 dimension of the fixed subalgebra V0 cannot exceed the dimension of any nonzero rational invariant grade-pair space W: for any nonzero y in W, x -> xy from V0 to W is injective by division. Thus fixed dimension three plus one pair of dimension two is impossible. Fixed dimension one plus a repeated pair of dimension four is also impossible: since the other nonzero grade pair is absent, W*W lies in V0 (products of two equal nonzero grades have absent grade, and opposite grades sum to zero). This contradicts injectivity on W for any fixed nonzero y in W. Hence T has each grade 0,1,2,3,4 once.

Take an eigenbasis e_i with T(e_i)=zeta^i e_i, e_0=e and e_4=e_1^9, e_3=e_2^9, where the ninth power denotes scalar-extension descent (not the semifield product). Since T is an automorphism, e_i e_j=c_ij e_(i+j mod 5), with c_ij=c_ji and c_-i,-j=c_ij^9. Unit normalization gives c_0j=1. The six remaining independent parameters are

    a=c_11, b=c_12, c=c_13, d=c_14, e'=c_22, f=c_23,

where a,b,c,e' are in L and d,f in F9. (Write e' for the coefficient to distinguish it from the unit e.) Rational vectors have coordinates (x0,u,v,v^9,u^9), x0 in F9, u,v in L.

All six parameters must be nonzero. If a=0, multiplication of two vectors in the rational grade-pair (1,4) lands in the one-dimensional fixed space, violating division; similarly e'!=0. For a nonzero x supported on (1,4), the scalar coordinate of xy vanishes for all y if d=0; the grade-(1,4) output pair has only one-dimensional image if c=0. Thus d,c!=0. The (2,3) pair symmetrically gives f,b!=0.

## 2. Exact normalized parameter space

Changing eigenbasis by e_1 -> x e_1, e_2 -> y e_2, e_4 -> x^9 e_4, e_3 -> y^9 e_3, e_0 unchanged, transforms

    a -> a x^2/y,       b -> b x y^(-8),
    c -> c x^(-8)y^9,  d -> d x^10,
    e' -> e' y^2/x^9,  f -> f y^10.

Let g be primitive in L*, order 80, with A,E the logs of a,e'. Choose X=log x, Y=A+2X mod80, so a'=1. The new e' log is E+2A-5X, so choose X to make it r in {0,1,2,3,4}. The remaining kernel has x^5=1,y=x^2 and acts trivially on every graded coefficient (it is a power of T). Thus each orbit under unit-preserving diagonal change has exactly one normalized sextuple with a=1,e'=g^r. There are exactly 5*80^2*8^2=2,048,000 such candidates, all nonzero.

## 3. Exact division test

For x=(x0,u,0,0,u^9), u!=0, the equations xy=0 in grades 1 and 2 give

    y2=-c^(-9) u^(1-9) y0,
    y1=a^(-1)b^9 c^(-1) u^(2*9-2) y0.

The grade-zero equation becomes d Tr(a^(-9)b c^(-9) u^(3-2*9)) y0=0, where Tr=L/F9. With a=1, the trace factor can vanish for some u iff log b+log c=0 mod5: the powers u^(-15) have log subgroup 5Z mod80, while nonzero trace-zero elements have log congruent 5 mod10. The corresponding (2,3) vector equations yield f Tr((c/(b e'))^9 v^(3-2*9)) y0=0, so that pair has no zero iff log c-log b-r !=0 mod5. All other components of a kernel vector are determined by y0 in these calculations, proving equivalence. The checker independently verifies both cheap conditions by split-matrix elimination for all single-pair vectors and all a,b,c,e' possibilities with d=f=1; these scalar coefficients cannot affect invertibility of the corresponding matrices since they just scale the grade-zero row.

For remaining nonzero x test the 5-by-5 multiplication matrix over L:

    M(x)_(i,j)=c_(i-j mod5,j) x_(i-j mod5).

Its determinant is nonzero iff the original F9-linear multiplication is invertible, since extension of scalars preserves rank. It suffices to test projective points modulo T, since nonzero scaling and algebra automorphisms preserve invertibility. There are 7381 projective points, one T-fixed point (the unit line, as F9* has no fifth roots other than 1), and 1476 orbits of size five; the single-pair spaces account for four such orbits. Thus 1472 remaining orbits are tested exhaustively for each candidate passing the cheap tests. Early rejection is allowed only after an exact singular matrix witness.

The checker constructs L=F3[T]/(T^4+T+2) with g=T, verifies its full primitive cycle of 80 nonzero elements, and uses exact finite-field arithmetic, not floating point. Results:

    normalized candidates      2048000
    pass single-pair criteria  1310720
    split determinant checks   10758481
    division normalized        12

The 12 surviving log tuples (a,b,c,d,e',f), all with first log zero, are

    0 21 20 60 1 70
    0 41  0 40 1 10
    0 51 30 30 1 60
    0 12 30 70 2 70
    0 22 60 60 2 40
    0 72 50 10 2 50
    0 43  0 40 3 30
    0 63 60 20 3 50
    0 73 10 10 3 20
    0 14 30 70 4 10
    0 34 10 50 4 30
    0 44 40 40 4  0

## 4. Why the equivalence classification is exact, not only diagonal

For a fixed division algebra of this form, let G_F9 be its strong input group. Any input centralizing T sends the fixed line of T to itself, so sends the unit to lambda times itself with lambda in F9*. Rescale the input by lambda^(-1); evaluating the strong isotopy at the unit shows the rescaled input and output agree, giving an automorphism fixing the unit. It is diagonal in the split basis and must satisfy x^2/y=1, y^2/x^9=1 from a,e' nonzero. Thus x^5=1,y=x^2, exactly the powers of T, which indeed preserve all grades. The centralizer is F9* times <T>, order 40.

The 5-part of |GL(5,9)| is 25: only 9^2-1 and 9^4-1 contribute a factor of five, one each. If 25 divided |G_F9|, a Sylow 5-subgroup containing T would have order 25, hence be abelian and contained in its centralizer, contradiction. Therefore <T> is a Sylow 5-subgroup of G_F9.

Under an arbitrary F9-linear strong isotopy between two such algebras, <T> is conjugated to a Sylow 5-subgroup in the target strong group. By Sylow conjugacy, compose with a target strong autotopism so the input carries T to a generator T'^j of the displayed subgroup. It must send the unit line to itself, so after scalar rescaling it is a unital isomorphism, and permutes the grades by multiplication by a unit modulo 5 with diagonal scaling. Conversely such changes yield equivalences. Thus the exact F9-strong classes are the normalized tuples modulo reindexing all grades by u=1,2,3,4 followed by renormalization. The checker finds exactly three classes, canonical log tuples (ordered lexicographically by field integer encoding):

    0 44 40 40 4  0
    0 41  0 40 1 10
    0 14 30 70 4 10

Each is fixed under cube coefficient twist modulo this normalizer action. In particular no companion obstruction occurs.

## 5. Identification as field and both monomial twisted classes

For a constructive identification, take the field L[z]/(z^5-g). It is irreducible: a root z has z^81=z*g^16=z*zeta, so its Frobenius orbit over L has length five. Let delta=g^50 in F9*. Since delta^5=g^10, the map rho acting by ninth power on L and rho(z)=delta/z is a well-defined involution. Its fixed field has order 9^5. The automorphism T(z)=zeta*z fixes L and commutes with rho, so restricts to a generator of Gal(K/F9). Choose e_1=z,e_2=z^2,e_3=delta^2/z^2,e_4=delta/z,e_0=1. The field multiplication coefficients have log tuple (0,61,50,50,31,20).

For j=0,1,2 the polar of X*T^j(X), normalized to unit 1 by the inverse of I+T^j on output, has coefficients

    c_ij^(j) = c_ij^field * (zeta^(j*i)+zeta^(j*j_index))/(1+zeta^(j*(i+j_index))),

where j_index is the second grade index and j is the twist parameter. All denominators and numerators nonzero (zeta has odd order). Exact normalizer reduction gives the three canonical tuples above in order j=0,1,2. T is a generator, so these are the field and the two inverse-paired monomial exponents with q=9. This identifies every division survivor, proves the theorem, and excludes any sparse or dense coefficient-in-F9 candidate for a smaller witness. QED.

## Reproduction and limitations

Compile [sims/rank5_cyclic_planar_agent27.cpp](../sims/rank5_cyclic_planar_agent27.cpp) with g++ -O3 -std=c++17 and run. The entire local computation passed, including identification of all three monomial classes and cube stability. The exact witness order affects the determinant test count, not the classification. Mathematical proof of the complete reduction is above; this is a finite exhaustive theorem, not random evidence. No claim is made for rank-five classes with no order-five F9-linear strong autotopism. Independent reviewer should check the Sylow argument and independently reproduce the finite census. Current literature reports searches in GF(3^10) but does not, in inspected sections, state this full cyclic-symmetry classification; scoped priority remains provisional.
