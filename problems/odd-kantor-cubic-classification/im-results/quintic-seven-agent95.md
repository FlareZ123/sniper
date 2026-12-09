# F7 quintic graph maps: leading-contraction obstruction and scalar normal forms

Agent95, 2026-12-07. Independent research continuation of the degree-ceiling dossier. This is a new partial result, not a resolution of the original Kantor problem or of the remaining F7 quintic existence question. The preceding degree <=4 F7 obstruction is in [the A12 note](quartic-seven-all-dimensions-agent12.md).

## 1. Statement

Let F: F_7^n -> F_7^n be represented by its unique reduced polynomial map of total degree at most five. Assume

    d . (F(u+d)-F(u)) != 0  for every u and every d != 0.      (S)

Equivalently, for each such d and every u, t |-> d.F(u+t d) permutes F_7. Write P_5 for the homogeneous degree-five part and H(d)=d.P_5(d).

**Theorem.** If H=0 identically, then P_5=0. In particular every genuine quintic satisfying (S) must have a nonzero homogeneous sextic contraction H. This holds in every dimension n, without restricting the other homogeneous parts.

Additional new necessary conditions below classify the possible depressed quintic coefficients on every direction with H(d)!=0, and the full slope polynomial on any direction with H(d)=0 and nonconstant quartic coefficient. They yield a finite-dimensional algebraic search frontier.

## 2. Scalar classifications and invariant identity

In a fixed direction, write the scalar line polynomial, ignoring its constant, as

    H t^5+B t^4+C t^3+D t^2+E t.

The coefficients have respective base-point degrees 0,1,2,3,4 in u. A nonconstant permutation of degree <=3 must be linear. A depressed monic quartic t^4+a t^2+b t is a permutation exactly for a=0, b=+-3. A depressed monic quintic t^5+a t^3+b t^2+c t is a permutation exactly when c=3a^2 and b lies in

    {0, +-2}       a=0;
    {0}            a in {1,2,4};
    {0, +-1}       a in {3,5,6}.

These finite statements are checked exhaustively in [Python](../certificates/check_quintic_seven95.py) and by four kernel-checked declarations in [Lean](../certificates/QuinticSeven95.lean) (Lean 4.36.0-rc2, import Std, no native_decide or added axioms). Quadratic permutations are impossible by reflection about the vertex. All arithmetic hereafter is in F_7.

Taking the sum of squares of the scalar permutation over t gives the polynomial relation

    H E + B D = 3 C^2.                                      (1)

Indeed the only positive multiple of six in the square's degree range is six, whose coefficient is 2HE+2BD+C^2. The constant term cannot contribute. For each d the relation holds formally in u by interpolation (degree at most four). Write B_1,C_2,D_3,E_4 for the highest respective base-point homogeneous parts, arising from P_5. Then

    H E_4 + B_1 D_3 - 3 C_2^2 = 0                           (2)

holds as a formal identity in both d and u, not just on the finite grid.

Here is the useful justification despite d-degree eight. The expression R on the left has bidegree (8,4) in (d,u) and is invariant under u -> u+s d: it is half the coefficient of t^6 in (d.P_5(u+t d))^2, which is translation invariant because binom(k,6)=0 modulo 7 for 7<=k<=10. Reduction by d_i^7=d_i, and the ordinary interpolation criterion for degree less than seven in each variable, show that if R vanishes on the grid then R=sum_i d_i^7 R_i(d,u), where each R_i is homogeneous of bidegree (1,4). (The low monomials have d-degree eight, the reduced high monomials degree two, so their coefficients cannot cancel across those degrees.) Apply delta=sum_i d_i partial/partial u_i. Invariance gives delta R=0, and the high-exponent supports of d_i^7 delta R_i are disjoint, since delta R_i has d-degree two. Thus delta R_i=0. As the u-degree is four<7, the finite Taylor expansion yields R_i(d,u+s d)=R_i(d,u). In the rational function field in t, put d=w+t u and s=-1/t. Homogeneity gives

    t^4 R_i(w+t u,u) = R_i(w+t u,w).

The left is divisible by t^4, while the right has t-degree at most one, so both vanish identically, forcing R_i=0. This proves (2). The same proof works for a translation-invariant bidegree (7+j,r) expression with 0<=j<r<7 and j+1<7, provided 7+j<14.

## 3. Proof of the leading-contraction theorem

Assume H=0 and P_5!=0. A two-dimensional restriction retains these properties: choose a vector d where P_5(d)!=0 by interpolation (degree five), and a vector u with u.P_5(d)!=0 by nondegeneracy. Since d.P_5(d)=0, d and u are linearly independent. Let A have columns d,u and replace F by G(x)=A^T F(Ax). Then (S) follows immediately by testing the original direction A h. The projected leading part is nonzero and has contraction identically zero. It suffices to rule out the binary case (n=1 is immediate).

In two variables (x,y), the equation xP_{5,1}+yP_{5,2}=0 gives

    P_5(x,y)=(-y,x) R_4(x,y)

with a nonzero homogeneous binary quartic R_4. Let Delta=d_2 u_1-d_1 u_2. Expanding d.P_5(d+s u)=s Delta R_4(d+s u) gives

    B_1=Delta R_4(d),
    C_2=Delta [s]R_4(d+s u),
    D_3=Delta [s^2]R_4(d+s u).

Cancel Delta^2 in (2), using H=0. We obtain the formal identity

    R_4(d) [s^2]R_4(d+s u) = 3 ([s]R_4(d+s u))^2.

On a univariate affine chart r(z)=R_4(1,z), it gives r r''=6(r')^2. Every finite root over the algebraic closure, of multiplicity m in {1,2,3,4}, must satisfy m(m-1)=6m^2 by comparing the first nonzero coefficient at that root. In characteristic seven this forces m=4. Choosing a chart with any projective root finite proves that R_4 has a unique projective root of multiplicity four. The root is rational by Frobenius invariance. Consequently after the allowed invertible linear change G(x)=A^T F(Ax), which multiplies the binary alternating vector by det(A), we may assume

    P_5(x,y)=k(-y,x)x^4, k != 0.

Now specialize the direction to e_1 and base point (0,y). The first coordinate of the line polynomial has degree <=4. Its coefficient B(y) of t^4 is a nonconstant affine polynomial, with y-coefficient -k. Its coefficients C,D,E of t^3,t^2,t have degrees <=1,2,3 respectively, because the leading part contributes only -k y t^4. Relation (1) is BD=3C^2. At the unique root of B, the scalar permutation must be linear, so C=D=0 and E!=0 there. Hence C=B ell with a constant ell, and D=3B ell^2 as formal polynomials. Depression of a quartic with B!=0 gives the necessary and sufficient slope condition

    T=E-4B ell^3 = +-3B.

At B=0, T=E!=0. Make the affine change of parameter from y to z=B(y). Then T(z) has degree at most three. The polynomial T(z)^2-9z^2 vanishes at all six nonzero z, and has nonzero constant T(0)^2. Its degree at most six implies

    T(z)^2-9z^2 = -T(0)^2 (z^6-1).

The degree-six coefficient on the left must be a nonzero square, whereas -T(0)^2 is a nonsquare in F_7. Contradiction. This proves the theorem, including the reduction from every dimension.

## 4. Complete scalar constraints for H(d)!=0

For a fixed direction with nonzero H, divide by H and translate t by -B/(5H). Define

    a=C/H+B^2/H^2,
    b=D/H+5BC/H^2+B^3/H^3.

These are polynomials in the base point of degrees <=2 and <=3, invariant along translations in d. Relation (1) gives the remaining depressed linear coefficient c=3a^2. The scalar classifications above imply the following more precise normal forms.

* If the quadratic part of a has rank at least two, or if a has a nonzero linear term in the radical of a nonzero quadratic part, or if a is nonconstant affine linear, then b=0 identically.
* For rank-one a with no radical linear term, normalize by a linear-affine change of base variables to a=k x^2+s, k=1 or 3. Then b depends only on x. Except for the following four cases it is identically zero. Each listed polynomial and its negative, as well as zero, is allowed:

      k=1, s=3:  b=2x+5x^3
      k=1, s=5:  b=x+5x^3
      k=1, s=6:  b=3x+2x^3
      k=3, s=0:  b=x^3.

* For constant a that is a nonzero square, b=0. For a=0 or a a nonsquare, b has image in {0,+-2} or {0,+-1} respectively. These image constraints are left as such in this note.

Proof of the first bullet: restrict to affine 2-planes on which the quadratic part is nonsingular, and complete squares. Every nondegenerate binary form over F_7 is equivalent to xy or x^2-3y^2 (including scalar multiples, by the split product or the surjective norm of the quadratic extension). For the nonzero radical-linear case the models are x^2+y+s and 3x^2+y+s. The affine linear case is x+s. The exact Python certificate builds the evaluation matrix for the ten b monomials of degree <=3, imposing b=0 at all points where a is a nonzero square, for each model and each of the seven s. Modular row reduction leaves a null space of dimension at most one in every case; checking the at most seven remaining vectors against the permitted values proves that only zero survives. Every base point belongs to a plane of the appropriate type. In dimension one the affine-linear case is covered by adjoining a dummy variable.

For the second bullet, complete squares and normalize the nonzero quadratic coefficient. For k=1 and every s, and k=3,s!=0, some x gives a a nonzero square (verified directly from x^2 in {0,1,2,4}). Restrict b to any affine line parallel to a radical direction. Its cubic coefficient does not depend on the base point, and is zero by selecting such an x where b vanishes on the entire line. A polynomial of degree at most two with image of size at most three on F_7 must be constant: nonconstant linear image has seven values, genuine quadratic image four. If k=3,s=0, a(0)=0 and a(1)=3; a genuine cubic in a radical direction with image size <=3 is a shifted pure cube gamma(y-delta)^3+epsilon (checked by the exact certificate, over all six gamma and all 343 lower coefficient tuples). Its image is {epsilon,epsilon+-gamma}. Comparing to the required size-three sets on x=0 and x=1 forces epsilon=0 by summing the three image values and forces gamma in {+-2} and in {+-1}, impossible. Thus again no radical variation. Exhaustively checking the 7^4 univariate coefficient vectors for each pair (k,s) gives precisely the displayed possibilities.

## 5. Exact quartic-direction slope template

Suppose H(d)=0 for a nonzero fixed d, and B(u) is nonconstant affine. Here deg C<=2, deg D<=3, deg E<=4. Complete B to affine base coordinates (z,w) with z=B(u). On B=0, degree <=3 permutation implies C=D=0 and E!=0. Polynomial interpolation on this hyperplane gives C=B L with L affine, and (1) forces D=3B L^2. Set T=E-4B L^3. Then for z!=0, T=+-3z; for z=0, T!=0. For each fixed w, T has degree <=4 in z.

The unique degree <=4 polynomial with T(0)=c!=0 and these six nonzero values conditions is

    T(z)=c+(4/c) z^2-c^3 z^4.                               (3)

The certificate checks all 2^6 choices of signs for each of the six c; degree <=4 is equivalent to the two vanishing moments sum T and sum zT. The leading z^4 coefficient in the multivariate T is constant in w by total degree <=4. Thus c(w)^3 is constant and c(w) belongs to one fixed nonzero square class. The z^2 coefficient 4/c(w) is a polynomial in w of degree <=2 whose range lies in a fixed three-element set. Restricting to every affine line proves it constant, and hence c is constant. Formula (3) therefore holds as a polynomial identity in all base variables. In particular,

    E_4=4 B_1 L_1^3-c^3 B_1^4,

where the subscripts denote homogeneous base-point parts. For the leading-contraction theorem, the smaller degree bound E<=3 excludes even this template.

## 6. Reproduction and limits

Run python certificates/check_quintic_seven95.py; exact standard-library modular arithmetic, prints PASS. Checked blob 1d570e095fff07ce9ad2d6873d4afd609f6567bc. Run Lean certificates/QuinticSeven95.lean; checked blob cdaeb1ee3b2bc82d22f917b48398b68885d2ac3d. The finite scalar classifications have kernel-checked declarations; the multivariate proof and rank-template reduction are mathematical arguments, not claimed formalized in Lean.

Remaining task: show nonzero H is incompatible with the joint identities and templates, or construct a genuine graph. For H!=0 directions the rank>=2 case forces a formal b=0 in base variables, and exceptional rank-one b has exactly the four prescribed shapes. For H=0 directions with nonzero B_1 the quartic slope has the exact fourth-degree correction above. These considerably restrict the degree-five search. F_5 is not addressed by this note. No originality or complete-solution count increment is claimed.
