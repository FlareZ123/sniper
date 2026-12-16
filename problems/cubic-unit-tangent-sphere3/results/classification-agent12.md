# Classification of cubic homogeneous unit tangent fields on the 3-sphere

Agent 12, 2026-12-14. Complete candidate solution of Ceka, MathOverflow 405202, "Unit polynomial vector fields on the sphere" (2021-09-30). Independent mathematical and priority review pending.

## Theorem

Write R=|x|², identify R⁴ with the real quaternions H, and let i be a fixed unit imaginary quaternion. A real homogeneous cubic polynomial P:H→H satisfies

    <x,P(x)>=0,    |P(x)|²=R³

if and only if it has the form P=Q(x)x or P=xQ(x), where Q is one of

    R b,
    a x b conjugate(x) conjugate(a),
    a conjugate(x) b x conjugate(a),

with |a|=|b|=1 and b purely imaginary. All listed formulas are homogeneous cubic and satisfy the two identities. Equivalently, on S³ these are the unit tangent fields in the question. A cubic restriction on the sphere determines the homogeneous polynomial uniquely.

Up to orthogonal change of coordinates, with action P↦T P T⁻¹, the fields are precisely one linear-on-the-sphere orbit, the family

    Pθ(x)=(a x i conjugate(x) conjugate(a))x,
    a=cos θ+i sin θ,   0<θ≤π/2,

and one additional orbit

    P*(x)=conjugate(x) i x².

No two displayed orbits coincide. The θ=0 formula belongs to the linear orbit. Thus the original classification request has an exhaustive parameterization and orbit classification, not just constructions.

## 1. Polynomial left/right division

For x=x0+x1 i+x2 j+x3 k write its complex matrix

    X = [[x0+I x1, x2+I x3],[-x2+I x3,x0-I x1]]

where I is the complex scalar. This is the usual quaternion representation; conjugation corresponds to adjugation, determinant to R, and multiplication to matrix multiplication. The four entries of X are independent complex coordinates after complexification. If Y is the matrix of P, then det Y=R³ and tr(adj(X)Y)=2<x,P>=0. These are polynomial identities over C, since they hold on all real x.

Substitute the generic rank-one X=u vᵀ with independent two-component indeterminates u,v. Put w=(-v2,v1)ᵀ and z=(-u2,u1)ᵀ, so adj X=w zᵀ. Work in the integral domain C[u1,u2,v1,v2]. We have det Y=0 and zᵀYw=0. Write r=zᵀY and s=Yw. For every i,j, r_i s_j=Y_ji(zᵀYw)=0, by the vanishing of every 2×2 minor of Y. Consequently r=0 or s=0 in this polynomial ring: if a component of r is nonzero, every component of s is zero. This is a global polynomial dichotomy, not a choice that can depend on x. Hence adj X Y or Y adj X vanishes under the substitution.

The kernel of the substitution C[X11,X12,X21,X22]→C[u1,u2,v1,v2] is exactly (det X). Indeed reduce each monomial X11^a X12^b X21^c X22^d using X11 X22=X12 X21 until min(a,d)=0. Images of the reduced monomials have exponents (a+b,c+d,a+c,b+d), which are distinct: any two exponent quadruples with the same image differ by t(1,-1,-1,1), and both cannot have min(a,d)=0 unless t=0. Thus a reduced linear combination in the kernel is zero. This also proves that R is irreducible over C, since its ideal is prime.

It follows that adj X Y/R or Y adj X/R is a polynomial matrix. In quaternion coordinates this quotient has real coefficients (each numerator coefficient polynomial is real and division by the nonzero real R is unique). Homogeneity gives degree two. Multiplying back by X and cancelling R proves P=xQ or P=Qx. Tangency gives Re Q=0 and norm multiplicativity gives |Q|²=R², by polynomial cancellation or evaluation away from zero. Conversely these conditions suffice for either product. This argument works for every homogeneous degree n≥1, with Q of degree n−1 and |Q|²=R^(n−1).

## 2. Exhaustive classification of quadratic Q

Let the matrix of Q be denoted by Qc. Since Q is purely imaginary, Qc is skew-Hermitian for real x and the same polynomial identities hold with coefficient conjugation and transpose over C[x0,x1,x2,x3]. Define the Hermitian matrix M=R I₂−I Qc. Its trace is 2R and determinant zero.

If the off-diagonal polynomial is zero, one diagonal entry is zero because the ring is a domain, and the other is 2R. This is a constant unit direction times R. Otherwise both diagonal entries are nonzero. Factor the first column by the gcd of its two entries to obtain a primitive column u (its two entries have no common nonunit factor). Since its entries are homogeneous of degree two, the gcd and both nonzero components of u are homogeneous; write d for their degree. The second column is a rational multiple of u by det M=0, and the multiple is polynomial: in reduced fraction form its denominator must divide both primitive entries. Thus M=u vᵀ with polynomial row vᵀ.

Hermitian symmetry implies over the fraction field that vᵀ=h conjugate(u)ᵀ. Primitivity of conjugate(u) again implies h is polynomial. The equality M=M* forces h to have real coefficients, and its degree is 2−2d. Therefore d=0 or 1. If d=0, the trace gives h times a positive constant equal to 2R; Q=R b for a fixed imaginary unit b.

If d=1, h is a real constant, positive because tr M=2R on real nonzero x. Set z=sqrt(h/2)u; this is a real-linear map R⁴→C² preserving squared norm, since |z1|²+|z2|²=R. Let U(x) be the quaternion whose matrix has first column z and second column (−conjugate(z2),conjugate(z1))ᵀ. This is a real-linear orthogonal map. In quaternion matrices,

    Uc diag(I,−I) adj(Uc) = I(2 z z*−R I₂) = Qc.

Hence Q=U(x)i conjugate(U(x)). Every real-linear orthogonal map of H is x↦a x d or x↦a conjugate(x)d for unit a,d. For completeness, after multiplying by the inverse of its value at 1, an orientation-preserving map fixes 1 and acts on its imaginary complement by an SO(3) rotation, which is quaternion conjugation by a unit quaternion (axis-angle formula). For a reversing map compose with quaternion conjugation. Putting b=d i conjugate(d) gives precisely the two claimed families.

The quadratic sphere-map classification itself is classical; this proof makes the reduction self-contained. The novel step needed for the original problem is the polynomial left/right dichotomy and its combination with this classification.

## 3. Orthogonal equivalence, including possible overlaps

Conjugation x↦conjugate(x) interchanges the left and right product representations and changes the sign of the imaginary coefficient. It suffices to classify left-form fields P=Qx.

For constant coefficient R b the action is transitive. Write A for the type Q=a x b conjugate(x)conjugate(a) and B for the type Q=a conjugate(x)b x conjugate(a). An orientation-preserving transformation T(x)=u x conjugate(v) sends the parameters of A to (u a conjugate(u),v b conjugate(v)) and those of B to (u a conjugate(v),u b conjugate(u)). Consequently A reduces to a=cos θ+i sin θ and b=i with 0≤θ≤π/2 (a and −a are identical parameters); B reduces to a=1,b=i. Type A at θ=0 is P=R x i.

There is no equality between A and B quadratic coefficients. If two orthogonal linear maps U,V give U(x)i conjugate(U(x))=V(x)i conjugate(V(x)) for all x, then after using their first columns as complex coordinates the relative real-linear orthogonal map W satisfies W(z)W(z)*=zz*. For each z≠0, W(z)=c(z)z with |c(z)|=1. For complex-linearly independent z,t, real additivity and application to z+t imply c(z)=c(t)=c(z+t). An independent third vector connects any pair on the same line. Thus W is a single complex scalar rotation and preserves real orientation. But the lifts of A and B have opposite orientations. The same argument applies after any orientation-preserving coordinate change of P, since the left Q is uniquely determined by P.

Within A the parameters are unique up to a↦−a. If R_a R_x b=R_a' R_x b' on S³, where R_a denotes the SO(3) action of quaternion conjugation, then S R b=R b' for every R∈SO(3), with S=R_a'⁻¹R_a. Rotations R fixing b force b' parallel to b, hence b'=±b. The minus case implies S=−I₃, impossible in SO(3); the plus case gives S=I₃ and a'=±a. The conjugacy invariant |Re a| therefore determines θ.

It remains to exclude hidden equivalences via reversal, because an orientation-reversing change takes a left form to a right form. We show that both representations occur only for linear-on-the-sphere fields. Suppose Q has type A with nonscalar a. Let A,B be the complex matrices of a,b; B is nonscalar. For X=u vᵀ and adj X=w zᵀ as above, the matrix of P is A X B adj X A⁻¹ X. Hence

    adj X P = w (zᵀ A u)(vᵀ B w)(zᵀ A⁻¹ u) vᵀ.

Each scalar factor is nonzero as a polynomial: for a 2×2 matrix C, (−u2,u1) C u vanishes identically exactly when C is scalar, by expansion of the quadratic; similarly vᵀ C(−v2,v1)ᵀ. Thus the expression is nonzero in the integral domain. A right polynomial representation would force adj X P divisible by R, a contradiction.

For type B, the matrix of P is A adj X B X A⁻¹ X and under the same substitution

    adj X P = w (zᵀ A w)(zᵀ B u)(vᵀ A⁻¹ u) vᵀ.

The first and third bilinear factors are nonzero because A is invertible, and the middle factor is nonzero because B is nonscalar. Again there is no right polynomial representation. Constant Q and scalar-a type A do have both representations, since R b x=x(conjugate(x)b x), and R x b=(x b conjugate(x))x. They are exactly the linear fields. Indeed a linear restriction extends homogeneously as R times a linear map, for which both divisions are polynomial. Therefore a reversing transformation cannot relate two of our non-linear left-form representatives. The stated orbit classification is exhaustive and disjoint.

## 4. Relation to the question's constructions

The source asks for the classification of cubic homogeneous fields and mentions Wood's construction from orthogonal complex structures and Hopf coefficients. All constant orthogonal complex structures are left or right multiplication by an imaginary unit (also follows from the degree-one case of Section 1). Same-chirality Wood reflection produces a linear field. For opposite chirality, for example F(x)=b x and G(x)=x c with imaginary unit b,c, write q=x c conjugate(x)/R on the sphere. Reflection of G in the direction F is (2<b,q>b−q)x=(b q conjugate(b))x, of type A with pure imaginary a, θ=π/2. Reflecting F in G gives the corresponding right type. Thus the source's Wood and Hopf examples sit within the classification, and arbitrary intermediate θ and the second Hopf family are covered as well.

## 5. Higher-degree reduction (not an additional original solution)

For homogeneous degree 2k+1, the first argument gives a pure imaginary homogeneous Q of degree 2k with norm squared R^(2k). Repeating Section 2 with M=R^k I₂−I Qc gives trace 2R^k and M=u h conjugate(u)ᵀ. Primality of R implies from the trace that h=c R^(k−d), with c>0 and d=deg u≤k. Then z=sqrt(c/2)u has norm squared R^d and gives a quaternion polynomial U of degree d with that norm, such that Q=R^(k−d)U i conjugate(U). Conversely these data give fields. If off-diagonal zero, the constant direction case follows as before. This reduces the higher-degree classification to norm-preserving homogeneous quaternion polynomial maps; it does not classify those maps. The broader question about other spheres is not claimed solved.

## 6. Verification scope

All algebra above is conventional self-contained proof. Supporting Lean checking verifies quaternion multiplication/norm, tangency and both constructions, the global rank-one matrix dichotomy, and the monomial uniqueness/reduction used to identify the determinant ideal. The full multivariate UFD/Hermitian factorization, orthogonal normal forms, and source equivalence have not yet been formalized in Lean. They require independent mathematical checking. The candidate must not be counted internally verified without the two distinct nonauthor reviews and source/priority clearance.
