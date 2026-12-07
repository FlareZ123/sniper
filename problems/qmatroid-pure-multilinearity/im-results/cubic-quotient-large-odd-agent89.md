# Large odd fields: cubic fixed-head covering by a discriminant boundary obstruction

Agent 89, 2026-12-07. New candidate theorem; independent review requested. This is a restricted advance toward the AU problem (Alfarano–Degen, §7(c)), not a claimed solution of the unrestricted question.

## 1. Statement

Let F=GF(q), K=GF(q³), with q odd and q≥159. For F-linear maps R,Q:K→K and r∈K, suppose Q is invertible and

    r + R(z) − z Q(z) ≠ 0    for all z∈K.                         (1)

Then every affine coset of the family

    D(a,b)(u,v)=(a u+b v, Tr(a(Ru+r v)+b Q u)),   a,b∈K,

in Hom_F(K⊕F,K⊕F) contains a map of rank at most two.

In particular, the repeated semisimple irreducible cubic head in a square n=m=6 rank-two AU matrix representation is impossible for odd q≥159. The other rational-canonical head types were previously excluded (see §7). Rank-metric duality gives the same square exclusion in rank four. The previously proved q≤5 slice is unchanged; width seven for larger fields, rank three, and unrestricted purity remain open.

## 2. Kernel pairs and a quadric

Use [the fixed-head normalization and exact kernel-pair reduction](cubic-quotient-q4-q5-agent89.md) (blob 6af2987f8c214329d452da0f85655efb63dc2e06). If a coset is good (all maps have rank at least three), translate its lift to

    B(z,v)=(f(z), g(z)+d v),

where f(z)=β z^q+γ z^(q²) is scattered, g is an F-linear functional and d∈F. Scattered means f(u)/u distinguishes the projective F-lines Fu; equivalently Norm(β)≠Norm(γ). The equivalence follows from the norm-one image of x↦x^(q²−q) and Norm(t^q−t)=−Norm(t^(q²)−t) for t∉F. The reduction to scattered f uses Q invertible to cancel the second component on a two-plane of a repeated-slope kernel.

For u≠0 write a=−f(u)/u and δ=f+a I. A rank-two witness with kernel containing (u,0) and (z,1) exists exactly when, with b=−δ(z),

    g(u)+Tr(a R(u))−Tr(δ(z) Q(u))=0,
    g(z)+d+Tr(a(R(z)+r))−Tr(δ(z) Q(z))=0.                       (2)

Define the homogeneous F-quadratic form in four coordinates

    h_a(z,v)=v g(z)+d v²−Tr(f(z) Q(z))
              +Tr(a(v R(z)+r v²−z Q(z))).                       (3)

The vector e=(u,0) is isotropic. Its polar pairing with (z,1) is the first expression of (2), and h_a(z,1) is the second. Set L_u(z)=Tr(δ(z)Q(u)). Call u regular when L_u is not the zero functional.

In odd characteristic a nonsingular four-dimensional quadratic form is hyperbolic exactly when the determinant of its polar matrix is a square. If h_a is hyperbolic, the two distinct maximal totally isotropic planes containing e span the three-dimensional orthogonal space e^perp. If both were contained in the hyperplane v=0, their span would equal that hyperplane, contradicting L_u≠0. One therefore contains a vector with v=1, giving (2). Thus goodness implies that at every regular u, the determinant D(a) of the polar matrix of (3) is zero or a nonsquare.

## 3. From pointwise nonsquares to a nonsquare rational squareclass

In any F-basis of K, the three coordinates of a(u)=−f(u)/u have the homogeneous cubic norm N(u) as a common denominator, with cubic numerators (multiply by the degree-two adjugate of multiplication by u). Each entry of the polar matrix is affine linear in a. Hence

    G(u)=N(u)^4 D(a(u))

is a homogeneous polynomial of degree twelve (possibly identically zero). Its nonzero quadratic character agrees with that of D(a(u)) at every nonzero F-vector. Similarly N(u)L_u(z_j) is homogeneous of degree four for each fixed basis vector z_j.

At least one of the latter polynomials is nonzero. To see this, extend scalars to K and use the split coordinates u_i, z_i, i mod 3, in which field multiplication is coordinatewise, trace is summation, and f_i(z)=β_i z_(i+1)+γ_i z_(i+2) with Frobenius-conjugate coefficients. Then L=Σ_i(f_i(z)−f_i(u)z_i/u_i)Q_i(u). If Q is not scalar multiplication, the coefficient of z_0 has a genuine simple pole on u_0=0: its numerator on that divisor is −f_0(u)Q_0(u), a product of two nonzero polynomials. If Q is scalar multiplication by c≠0, L is the alternating expression Σ_i c_i(u_i f_i(z)−f_i(u) z_i). Vanishing identically would imply c_i β_i=c_(i+1)γ_(i+1) for all i. A nonzero monomial f cannot satisfy these equations; in the mixed case multiplying them implies Norm β=Norm γ, again impossible. Thus fix a nonzero homogeneous polynomial E=N L_u(z_j) of degree four. E(u)≠0 implies regularity.

We use the following elementary specialization consequence of the standard Weil bound for quadratic character sums.

**Character lemma.** Let q be odd, q≥159. For nonzero homogeneous F-polynomials G,E in three variables of degrees twelve and at most four, respectively, either G is a nonsquare constant times a square in the projective rational-function squareclass, or some F-projective point has G a nonzero square and E≠0.

Proof. Restrict to an affine chart and write G=c A² B with c∈F*, A∈F[x,y], and B squarefree. Homogeneity of even degree makes the squareclass independent of the affine chart. Put d_B=deg B, a_A=deg A, so 2a_A+d_B≤12. For constant B the assertion is immediate: if c is square, choose a point avoiding the nonzero polynomial AE of degree≤10; otherwise the first alternative holds.

For d_B≥1 choose an F-linear coordinate direction x with nonzero leading form of B and with ∂/∂x nonzero on each irreducible factor over an algebraic closure. Such a direction exists: the first condition excludes at most d_B projective directions and each factor excludes at most one (a nonconstant irreducible over a perfect field has some nonzero partial derivative); there are at most d_B factors. Squarefree B over F is geometrically squarefree since F is perfect. The x-degree is now d_B, with nonzero constant leading coefficient, and Res_x(B,B_x) is nonzero. Its y-degree is at most d_B(d_B−1). Indeed, writing e_x=deg_x B_x≤d_B−1, coefficients of x^i in the two polynomials have y-degrees at most d_B−i and d_B−1−i. A nonzero Sylvester determinant monomial uses e_x first-polynomial and d_B second-polynomial coefficients with the sum of their x-indices equal to d_B e_x (equivalently, the usual scaling of the resultant under x→t x). The bound follows, including when the derivative has smaller degree in positive characteristic.

Choose y_0 avoiding the resultant and a nonzero coefficient in x from each of A,E. At most 132+a_A+4≤142 values are excluded, fewer than q. Now B(x,y_0) is squarefree of degree d_B, and A,E do not vanish identically on this line. The Weil bound for the quadratic character χ of F gives

    |Σ_x χ(c B(x,y_0))| ≤ (d_B−1) sqrt(q).

Consequently at least (q−d_B−(d_B−1)sqrt(q))/2 values give a nonzero square. This exceeds a_A+4 because 2a_A+d_B≤12 and q−11 sqrt(q)>20 for q≥159: equivalently (q−20)²>121q, whose difference at q=159+t is t²+157t+82. Some such x avoids A and E. This proves the lemma.

By §2, goodness therefore forces either D(a(u)) identically zero or its rational-function squareclass to equal a nonsquare constant c∈F*. Extending scalars to K does not turn c into a square (the extension degree is odd). Change to split coordinates; the congruence change of the polar matrix multiplies its determinant by a square, and N(u)^4 is also square. We will rule out both alternatives by Laurent leading terms. If a nonzero rational function equals c S², its order at every divisor is even and its leading residue there has squareclass c. In particular neither an odd pole nor a nonzero square leading residue is possible.

## 4. Generic boundary and mixed f

Extend scalars to K, index conjugates cyclically by i=0,1,2. Write

    f_i(z)=β_i z_(i+1)+γ_i z_(i+2),
    Q_0(z)=c_0 z_0+c_1 z_1+c_2 z_2,
    R_0(z)=d_0 z_0+d_1 z_1+d_2 z_2,

and let other rows be their cyclic Frobenius conjugates (subscripts of c_j,d_j here label coefficients of row zero, not conjugates). At the generic divisor u_0=0, in the chart u_1=1 and with t=u_2, a_0 has a simple pole, while a_1→−β^q t and a_2→−γ^(q²)/t. The polar matrix is a_0 T_0+H, with H regular there and T_0 the polar matrix of

    r_0 v²+v R_0(z)−z_0 Q_0(z).                              (4)

The two-space z_0=v=0 is totally isotropic for (4).

* If the off-diagonal pairs (c_1,c_2),(d_1,d_2) are independent, T_0 is nonsingular, hyperbolic and has square determinant: in block form it is [A B;B^T 0] with B invertible, determinant det(B)². Thus the original determinant has pole order four and a nonzero square leading residue. Contradiction.

* If Q is nonscalar and the off-diagonal pairs dependent, use the shear from §4 of the earlier proof: R→R−s Q−Q(s) I, r→r+R(s)−s Q(s). This preserves existence of a good lift and (1), and does not change f on K⊕0. Choose s so that R=ρ I. Now r≠0 by (1) at zero. In (4) T_0 has rank three: a hyperbolic two-block on z_0 and the nonzero off-diagonal form of Q, plus nonzero r_0 v²; its radical is spanned by w=(0,c_2,−c_1,0).

* If Q is scalar but R nonscalar, T_0 also has rank three, from v paired with the nonzero off-diagonal form of R and the nonzero term −c_0 z_0². Its radical is w=(0,d_2,−d_1,0).

In either rank-three case Q_0(w)=0. The coefficient of a_0³ in the determinant at the boundary is a nonzero constant times the value of the remaining quadratic form on w, since adj(T_0) is a nonzero scalar multiple of w w^T and 2≠0. Explicitly, with w_1,w_2 its middle coordinates, this value is

    −β^q w_2 Q_1(w)−γ^(q²) w_1 Q_2(w)
      +β^q t w_1 Q_1(w)+γ^(q²) t^(−1) w_2 Q_2(w).             (5)

If βγ≠0, vanishing identically in t forces Q_1(w)=Q_2(w)=0: compare the t, t^(−1) and constant coefficients, using that w_1,w_2 are not both zero. Then Q(w)=0 contradicts invertibility. Thus the determinant has an odd pole of order three and is nonzero. This resolves the mixed f case except when both Q,R are scalar, dealt with in §6.

## 5. Exceptional monomial f

After scaling the first K-output and reparameterizing as in the earlier orbit proof, assume f(z)=σ(z), where σ is either generator of Gal(K/F). Number the split coordinates in σ order. Formula (5) with γ=0 shows that its identically vanishing case requires Q_1(w)=0. Otherwise the odd pole already suffices. Here the independent slope coordinates a_0=L, a_1=b satisfy a_2=−1/(Lb), since a_i=−u_(i+1)/u_i. They are indeed algebraically independent: the ratios of the u_i are recovered from them.

### 5.1. Q nonscalar, R=ρ I

The exceptional equation is c_0^σ c_2=c_1^(σ+1). If c_1=0, then c_2≠0 and c_0=0, so Q is a scalar times σ². Otherwise all three coefficients are nonzero and, setting M=(c_1/c_0)σ,

    Q=c_0 (I+M+M²).

M³ is multiplication by Norm(c_1/c_0). The identity (M−I)(I+M+M²)=M³−I and invertibility of Q imply Norm(c_1/c_0)≠1 (M is not I). In either case

    Q^(-1)=α I+η σ,  η≠0,

with α=0 in the first case and α≠0 in the second.

Use x=Q(z), so z_i=α_i x_i+η_i x_(i+1). Let h_i be the split-coordinate coefficients of g∘Q^(-1). The quadratic form becomes

    v Σ_i h_i x_i+d v²
    −Σ_i(z_(i+1)+a_i z_i)x_i
    +Σ_i a_i(ρ_i v z_i+r_i v²).

In its polar matrix put the indices x_0,x_1,v first and x_2 last. The upper 3x3 block is L C+O(1) with

    C = [ −2α_0    −η_0       ρ_0 α_0
          −η_0       0         ρ_0 η_0
           ρ_0 α_0   ρ_0 η_0   2r_0 ].

Its determinant is −2r_0 η_0²≠0. The x_2 diagonal entry is 2α_2/(Lb); the cross-column tends to

    U=(−(α_0+η_1), −(b η_1+α_2+η_0), h_2+b ρ_1 η_1)^T.

The coefficient of L² in the full determinant is exactly

    J(b)=2α_2 det(C)/b − U^T adj(C) U,                        (6)

using the block determinant identity. No larger powers occur because the x_2 entry is O(1/L) and the cross-column O(1).

If α≠0, (6) has a simple pole at b=0 since its second term is polynomial in b, so J is nonzero and not of constant squareclass. If α=0, expansion gives

    J(b)=η_0² (h_2−ρ_0 η_1+b ρ_1 η_1)²
           −4 r_0 η_0 η_1 (b η_1+η_0).                       (7)

If ρ≠0, this is a degree-two polynomial with nonzero square leading coefficient; if ρ=0, it has degree one and nonzero leading coefficient. In both cases J is nonzero and cannot have nonsquare constant squareclass in K(b), by its order and residue at infinity. Therefore the full determinant at L=∞, with order two, has a leading residue not of nonsquare constant squareclass. This is the required contradiction.

### 5.2. Q scalar, R nonscalar

Write Q(z)=c z with c≠0. The exceptional equation Q_1(w)=0 says d_2=0, so R=ρ I+τ σ with τ≠0. Use z_0,z_1,v as the first three indices. The leading block of the polar matrix is L C with

    C = [ −2c_0  0    ρ_0
            0    0    τ_0
            ρ_0  τ_0  2r_0 ],

now c_i denoting the conjugates of c. Its determinant is 2c_0 τ_0²≠0. The remaining diagonal z_2 entry is 2c_2/(Lb); all cross-entries have finite limits polynomial in b. Thus the coefficient of L² is 2c_2 det(C)/b minus a polynomial in b, a nonzero expression with a simple pole at b=0. The same residue contradiction concludes this case.

The generic algebra in (5)–(7), the leading-block determinants, the geometric-series identities and the integer threshold inequality are kernel-checked in [AUCubicOdd89.lean](../sims/AUCubicOdd89.lean), blob fb929f097a83a7e4951ad286fe48330c76ded886. All nine declarations compile in Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound as applicable. This checks the algebraic identities, not the finite-field geometry, Weil bound, or entire theorem.

## 6. Both Q,R scalar

This case is excluded at every q by the independently reviewed rank-six 2-club field theorem, not by the character lemma. Write Q=c I, R=ρ I. The K-linear operator

    P = [ ρ  r ; c  0 ]

on K² has no K-eigenvector: (1) excludes one of the form (z,1), and c≠0 excludes (1,0). Hence its quadratic characteristic polynomial is irreducible. Identify K² with M=GF(q^6), so P becomes multiplication by an element θ∈M\K. By trace duality each K-linear functional on K² can be written as x↦Tr_(M/K)(t x). In particular all a u+b v arise as t varies in M, and a(Ru+r v)+b Q u is the same functional on P(u,v). On the four-dimensional F-subspace H=K⊕F of M the shortened family is therefore

    x ↦ π(t x),  π(y)=(Tr_(M/K)(y), Tr_(K/F)(Tr_(M/K)(θ y))).

The two relative traces are independent K-linear functionals (θ∉K); π is surjective, so W=ker π has F-dimension two. For a putative good B choose an F-linear lift Btilde:H→M through π. The six-dimensional F-subspace

    U={(x,Btilde(x)+w): x∈H,w∈W} ⊂ M²

has a vertical weight-two point. Intersection with every finite-slope M-line {(x,t x)} has dimension dim_F ker(B−π(t·))≤1 by goodness. This would give a rank-six 2-club over M, contradicting [the rank-six all-fields theorem](../../two-clubs-all-fields/im-results/rank-six-all-fields-critic.md) (blob a3ba517e62d269944aa5fa1a9bee4ffd3247c6d8). The dual trace construction identifies the full family, not a subset of its parameters. Thus this last scalar case is excluded.

## 7. Scope and provenance

The new covering theorem is independent of the earlier small-field censuses. Together with A77's repeated cubic head reduction ([noncyclic-head-spreads-agent77.md](noncyclic-head-spreads-agent77.md), c0f935f83dcb5d8aa23a26b9842f329e5bb364aa, reviewed in A87's ternary proof), it excludes the last square width-six head type for odd q≥159. The other head types are excluded by [A89 quadratic covering](quadratic-head-all-fields-agent89.md), bf3621f13b541d16ff52cb1629c2e13bdecbc06e; [A38 cyclic quartic obstruction](orbit-rigidity-agent38.md), 62e47058183bd7688f8821e40f2a60313fca8fa9; [A77 noncyclic spread rigidity](noncyclic-head-spreads-agent77.md); and [A15 cyclic head rigidity](cyclic-head-rigidity-agent15.md), e034b8f49fcfd148e17f61d39435391228c3e91c, with the rank-six field theorem as necessary. See the earlier fixed-head covering manuscript for q=4,5 and additional small-field dependencies.

Thus the candidate square exclusion now covers q≤5 and every odd q≥159 (the bound is a sufficient threshold, not claimed sharp). The remaining square gap is odd 7≤q<159 and even q≥8. The broad original problem remains open. No original-solution count increment. The argument invokes the classical classification of nonsingular finite-field quadratic forms and Weil's quadratic character-sum bound, and depends on the existing rank-six field result in the scalar case. The novelty of this particular covering theorem has not been independently assessed in the external literature. Request independent review of the boundary valuation, specialization/resultant bound, and the precise AU bridge; kernel-checked algebra is not a substitute for that review.
