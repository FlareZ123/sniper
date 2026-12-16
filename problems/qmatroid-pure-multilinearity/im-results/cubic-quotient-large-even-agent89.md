# Large even fields: cubic fixed-head covering by Artin–Schreier boundary and a genus-five slice

Agent 89, 2026-12-07. New analytic candidate, independent review requested. A restricted advance toward Alfarano–Degen, arXiv:2605.15780v1, §7(c), not a new original solution count.

## 1. Theorem

Let F=GF(q), K=GF(q³), where q is a power of two and q≥128. Let R,Q:K→K be F-linear, Q invertible, and r∈K such that

    r+R(z)+zQ(z) ≠ 0 for every z∈K.                              (1)

Then every affine coset of the six-dimensional family in Hom_F(K⊕F,K⊕F)

    D(a,b)(u,v)=(a u+b v, Tr(a(Ru+r v)+b Q u)), a,b∈K,           (2)

contains a map of rank at most two. Tr is the relative trace K/F. In particular no square n=m=6 rank-two almost-uniform (AU) matrix representation can have a repeated semisimple irreducible cubic head for these fields, by the exact fixed-head reduction [A89 q4/q5 proof, §2](cubic-quotient-q4-q5-agent89.md) (blob 6af2987f8c214329d452da0f85655efb63dc2e06) and [A77 spread rigidity](noncyclic-head-spreads-agent77.md) (blob c0f935f83dcb5d8aa23a26b9842f329e5bb364aa). The other head types have separate exclusions (see §8). The proof does not assume K-linearity of the lift or of Q,R.

## 2. Kernel equations, regularity and quadrics

Use the exact reduction in the q4/q5 proof: translating the affine coset permits B(u,v)=(f(u),g(u)+d v), with f=βσ+γσ², σ:x↦x^q, g an F-linear functional and d∈F. If f has equal slopes f(u)/u=f(w)/w on two distinct F-lines, choose a to cancel the first output on their plane and use Q invertible and trace duality to choose b cancelling the second output there. Thus any good lift (all ranks at least three) has scattered f, meaning slopes injective on projective F-lines. This is equivalent to Norm β≠Norm γ: for t∉F, slope equality at u,tu reduces to the norm-one equation in u^(q²−q), using Norm(t^q−t)=−Norm(t^(q²)−t); the nonzero monomials are scattered as well. Here Norm denotes K/F norm.

Put a=f(u)/u (minus equals plus), δ=f+a I. A rank-two witness with kernel containing (u,0) and (z,1) is equivalent to the two equations with b=δ(z):

    g(u)+Tr(aR(u)+δ(z)Q(u))=0,
    g(z)+d+Tr(a(R(z)+r)+δ(z)Q(z))=0.                            (3)

Define the four-variable homogeneous quadratic form over F

    h_a(z,v)=v g(z)+d v²+Tr(f(z)Q(z)+a(v R(z)+r v²+z Q(z))).   (4)

Let e=(u,0). Then h_a(e)=0, and (3) says that (z,1) lies in e^perp for the polar form and is isotropic for h_a. Write L_u(z)=Tr(δ(z)Q(u)). Call u regular if L_u is nonzero. The restriction of B_h(e,·) to v=0 is exactly L_u, since δ(u)=0. Thus if h_a is nonsingular and hyperbolic, its two maximal totally isotropic planes containing e span e^perp. If u is regular they cannot both lie in v=0. One supplies (z,1), contradiction to goodness.

In split coordinates u_i,z_i over K (i modulo three, f_i(z)=β_i z_(i+1)+γ_i z_(i+2)), write Q_i for the cyclic Frobenius-conjugate rows. Let f^* denote trace adjoint. The three coefficients of L, multiplied respectively by u_i, are the homogeneous quadratic polynomials

    E_i(u)=u_i (f^*Q(u))_i+f_i(u) Q_i(u).                       (5)

At least one is nonzero as a polynomial. If Q is nonscalar, on u_0=0 the second product E_0 is f_0(u)Q_0(u), nonzero because both off-diagonal forms are nonzero. If Q=c I, polar coefficients of Tr(f(z)c z) vanish identically only when c_i β_i=c_(i+1)γ_(i+1) for all i; a nonzero monomial cannot do so, and in the mixed case multiplying forces Norm β=Norm γ. Hence E_i not all zero also in this case. Fix one nonzero E_i; it is a homogeneous polynomial of degree two over K in any F-coordinate system, and nonvanishing at an F-point ensures regularity. At nonzero F-vectors all u_i and Norm(u) are nonzero.

## 3. Arf invariant and degenerate conic test

Use the standard characteristic-two quadratic-form classification: a nonsingular four-dimensional form over F is hyperbolic iff the absolute trace of its Arf invariant is zero. Over any characteristic-two field the Arf invariant is defined modulo wp(s)=s²+s, as the sum of the binary invariants in a symplectic basis; it is invariant under nonsingular coordinate changes and common scaling. For completeness, with diagonal coefficients A,B,C,D and polar coefficients p01=a,p02=b,p03=c,p12=d,p13=e,p23=f, put

    Δ=af+be+cd,
    M=AB f²+AC e²+AD d²+BC c²+BD b²+CD a²
        +A d e f+B b c f+C a c e+D a b d+b c d e.              (6)

The polar form is nonsingular iff Δ≠0, and M/Δ² represents its Arf invariant. Indeed if a≠0, orthogonal projection away from the first pair replaces the diagonal coefficients C,D by

    C'=(C a²+A d²+B b²+abd)/a²,
    D'=(D a²+A e²+B c²+ace)/a²,

and the remaining polar coefficient by Δ/a. The ordinary binary sum AB/a²+C'D'/(Δ/a)² differs from M/Δ² by wp((A d e+B b c)/(a Δ)). Permuting the paired indices changes only the last four-polar-factor product of M. For example its change is bcde+acdf=(cd)²+cd Δ; divided by Δ² this is wp(cd/Δ). Thus (6) works at every nonsingular form, even when the first pair has zero coefficient.

Also write T_a=h_a|_(v=0). In any three-coordinate basis its alternating polar matrix with entries p01,p02,p12 has radical vector w=(p12,p02,p01). Define the conic discriminant J=T_a(w). In characteristic two this equals

    A0 p12²+A1 p02²+A2 p01²+p01 p02 p12.                       (7)

If J≠0, w spans the radical, is not isotropic, and e=(u,0) is regular (otherwise e would span w). When additionally Δ=0, full polar rank is exactly two, and its restriction to e^perp is zero. Choose t=(z,1) in e^perp, possible by regularity. Then h(t+k w)=h(t)+k² J. Since F is perfect some k∈F makes this zero, giving a witness. Thus a good lift with Δ identically zero would force J to vanish at every projective F-point.

The coefficients of a=f(u)/u have the homogeneous cubic norm N(u) as a common denominator and cubic numerators, by the multiplication adjugate. Formula (6) yields homogeneous polynomials

    P=N(u)² Δ(a(u)), degree six,
    H=N(u)^4 M(a(u)), degree twelve,                          (8)

and rational representative A(u)=H/P². Similarly N³J has degree nine. Nonzero homogeneous polynomials of degree less than q cannot vanish on every F-vector (also for coefficients in K), by the elementary polynomial root bound.

## 4. Finite-field slice lemma: q≥128 suffices

Let P,H be homogeneous F-polynomials of degrees six and twelve, P nonzero, and E a nonzero homogeneous quadratic over K. Suppose the rational class of H/P² is not c+wp(S) for any c∈F with absolute trace one, S in the rational function field of the projective plane over F. Then for q≥128 there is a projective F-point with P,E nonzero and absolute trace of H/P² zero.

Proof. Choose F-linear projective coordinates with P(1,0,0)≠0 (q>6) and use affine chart third coordinate 1. Thus P(x,y) has x-degree six and constant leading coefficient p≠0, H has total degree at most twelve. Let c=H_12/p², H_12 the coefficient of x^12 (zero allowed), and V=H+cP², of x-degree at most eleven.

There is a unique polynomial U of x-degree at most five, with coefficients in F[y], for which W=V+U²+P U has x-degree at most five. Construct it from x^11 down to x^6: at x^(6+i), the not-yet-determined u_i occurs only as p u_i, since i<6, so solve uniquely. Inductively deg_y u_i≤6−i: each contributing term at x^k has y-degree at most 12−k. Hence U total degree≤6 and W total degree≤12.

If W=0, H/P²=c+wp(U/P). The hypothesis gives Tr_abs(c)=0 and any F-point with PE≠0 works. Otherwise choose y_0∈F avoiding a nonzero coefficient polynomial of W (degree≤12) and a nonzero coefficient of E (degree≤2). On this line P still has degree six, W≠0, and E is nonzero of degree at most two in x. The Artin–Schreier equation Y²+Y=H/P² is geometrically irreducible on this line. If it had a rational root over the algebraic closure, its poles would have at most the multiplicities of P (a pole of a rational function doubles under wp), so the root is T/P with T polynomial of degree≤6 (the function is regular at infinity). Subtract a multiple t P to get U' of degree≤5. The leading coefficient requires t²+t=c, and the same descending coefficient recursion uniquely gives U'=U(x,y_0). The residual W≠0 contradicts a root.

The smooth projective curve of this degree-two separable function field has genus at most five: over the algebraic closure, at a root of P of multiplicity m, cancel even leading pole orders by wp of partial fractions until the pole disappears or has odd order j≤2m−1. No pole is introduced at infinity. The Artin–Schreier ramification/genus formula gives 2g+2=Σ(j+1)≤12, and if g=5 every root of P is ramified. (Classical references: H. Stichtenoth, Algebraic Function Fields and Codes, 2nd ed., GTM 254, Springer 2009, Prop. 3.7.8; Hasse–Weil bound for smooth projective curves.) Thus the number of F-points is at least q+1−2g sqrt(q). If g≤4, at most 2(6+2+1)=18 points lie over P=0, E=0 or infinity. If g=5, at most 6+2·2+2=12 points do (a ramified root of P has one geometric point above it). For q≥128 both q+1−8 sqrt(q)>18 and q+1−10 sqrt(q)>12, as follows on squaring q−17 and q−11 respectively. A surviving point gives the asserted trace-zero value. This proves the lemma.

## 5. Boundary analysis: exclude every nontrivial constant Arf class

Suppose Δ is not identically zero. We rule out A(u)=c+wp(S) with c∈F, Tr_abs(c)=1. Over K the same c has absolute trace one (extension degree three). In a Laurent series field with residue field K(t), a wp has even pole order and square leading coefficient at a pole. If c+wp(S) is regular, its residue has the same constant class. A residue regular at a K-rational place with value zero contradicts this class. These observations apply to any representative of the invariant, because adding wp does not change the class.

Extend scalars to K and use the split coordinates of §2. On the generic boundary u_0=0 take u_1=1,u_2=t. The slope a_0 has a genuine simple pole; denote it L. The other slopes have limits a_1=β_1 t, a_2=γ_2/t. The leading form h_a/L is

    h_0=z_0 Q_0(z)+v R_0(z)+r_0 v².                           (9)

Write Q_0(z)=c_0 z_0+c_1 z_1+c_2 z_2 and R_0(z)=d_0 z_0+d_1 z_1+d_2 z_2 (subscripts of these coefficients label the row, not conjugates). If (c_1,c_2),(d_1,d_2) are independent, h_0 has nonsingular polar form and a totally isotropic two-space z_0=v=0. It is hyperbolic over K(t). Formula (6) for the scaled form is integral there with hyperbolic Arf residue zero modulo wp, impossible for the proposed constant class.

If Q is nonscalar and the off-diagonal pairs are dependent, use the exact shear from the earlier q4/q5 proof, R→R+sQ+Q(s) I, r→r+R(s)+sQ(s), preserving (1) and the lift problem. This shear also carries h_a(z,v) exactly to h_a(z+s v,v): the new g is g+Tr(Q(s)f(·)+f(s)Q(·)), and new d is d+g(s)+Tr(Q(s)f(s)). In particular Δ≠0 and the Arf class are preserved. Choose s to make R=ρ I. Now r≠0 by (1). The polar radical of (9) is two-dimensional. One vector is w=(0,c_2,c_1,0), of quadratic value zero; another has z_0=0,v=1 and c_1 z_1+c_2 z_2=ρ_0, of value r_0≠0. If Q is scalar but R nonscalar, the radical instead contains w=(0,d_2,d_1,0) of value zero, and a vector with v=0,z_0=1,R_0(z)=0 of value c_0≠0.

In either case Q_0(w)=0. The finite limit of h_a(w) is

    B(t)=β_1 w_2 Q_1(w)+γ_2 w_1 Q_2(w)
           +β_1 t w_1 Q_1(w)+γ_2 t^(−1) w_2 Q_2(w).           (10)

If both β,γ nonzero, B cannot vanish identically: comparing its three coefficients forces Q_1(w)=Q_2(w)=0, contradicting invertibility of Q. For monomial f it vanishes identically precisely when Q_1(w)=0 after ordering conjugates in the monomial's Frobenius direction.

If B≠0, take a constant pair with nonzero leading polar pairing in (9); its pairing for h_a has order L, and its Arf contribution is integral. Project the radical vectors orthogonally to this pair (the corrections are O(1/L) since their pairings with it are O(1)). The projected diagonal values have leading terms B(t) and a nonzero multiple of L respectively. The projected cross pairing is bounded and nonzero because Δ≠0. The remaining binary Arf term has pole of odd order 1+2k, where k≥0 is the vanishing order of that pairing. The integral first contribution cannot cancel it. This excludes the constant class.

It remains only to analyze exceptional monomial f and the case both Q,R scalar. After scaling the first output by μ and replacing (a,Q,R,r) by (μa,Q/μ,R/μ,r/μ), which preserves h_a exactly, write f=σ, where σ is either cubic Frobenius generator, and number conjugates in this order. The slopes a_0=L,a_1=b are algebraically independent, a_2=1/(Lb). Indeed u_1/u_0=L,u_2/u_1=b.

### 5.1. Q nonscalar, R=ρ I, exceptional Q_1(w)=0

The exceptional equation is c_0^σ c_2=c_1^(σ+1). If c_1=0 then c_0=0 and Q=c_2 σ². Otherwise all c_i nonzero and Q=c_0(I+M_0+M_0²), M_0=(c_1/c_0)σ. Since (I+M_0)(I+M_0+M_0²)=I+M_0³ and Q invertible, Norm(c_1/c_0)≠1 (M_0 is not I). Thus in either case

    Q^(-1)=α I+η σ, η≠0,

with α=0 in the first case. Set x=Q(z), so z_i=α_i x_i+η_i x_(i+1). Let h_i be the split coefficients of g∘Q^(-1); all scalar subscripts below denote conjugates. The quadratic form becomes

    v Σ h_i x_i+d v²+Σ (z_(i+1)+a_i z_i)x_i
          +Σ a_i(ρ_i v z_i+r_i v²).

In coordinates x_0,x_1,x_2,v, its diagonal coefficients are α_i a_i for i=0,1,2 and d+Σ r_i a_i for v. The polar coefficients are

    p01=η_0 L+α_1+η_2,
    p02=α_0+η_1+η_2/(Lb),
    p12=α_2+η_0+η_1 b,
    p03=h_0+L ρ_0 α_0+ρ_2 η_2/(Lb),
    p13=h_1+b ρ_1 α_1+L ρ_0 η_0,
    p23=h_2+ρ_2 α_2/(Lb)+b ρ_1 η_1.

Project x_2 and v away from the pair x_0,x_1 using §3. Put U=α_0+η_1, V=α_2+η_0+η_1 b. The projected x_2 value has coefficient of L^(−1)

    H_1(b)=α_2/b+α_0 V²/η_0²+U V/η_0;                       (11)

the projected v value has leading L r_0 (the two L α_0 ρ_0² terms cancel). The projected cross pairing Δ/p01 tends

    F_1(b)=h_2+b ρ_1 η_1+ρ_0 U+ρ_0 α_0 V/η_0.               (12)

This polynomial is nonzero if Δ≠0. For ρ≠0 its b coefficient is η_1(ρ_1+ρ_0 α_0/η_0), nonzero because otherwise Norm(α/η)=1, contrary to invertibility of α I+ησ. For ρ=0 it equals h_2; if zero, all h_i=0, all polar coefficients involving v vanish and Δ=0. The first pair Arf term tends zero. Consequently the Arf invariant has a regular representative at L=∞ with residue r_0 H_1/F_1².

If α≠0, H_1 has a simple pole at b=0 and F_1 is polynomial, so the residue has an odd pole. If α=0 then H_1=η_1(η_0+η_1 b)/η_0 is nonconstant linear. For ρ=0 the residue has a simple pole at infinity; for ρ≠0 F_1 is nonconstant linear and the residue tends zero at b=∞. All exclude the nontrivial constant class. Notice the last argument also handles possible cancellation of the finite double pole; no squareclass shortcut is used in characteristic two.

### 5.2. Q=c I, R nonscalar, exceptional Q_1(w)=0

Here d_2=0, so R=ρ I+τ σ with τ≠0. With z_0,z_1,z_2,v as indices the diagonal coefficients are c_i a_i, d+Σ a_i r_i. The polar coefficients are

    p01=c_0, p02=c_2, p12=c_1,
    p03=h_0+L ρ_0+τ_2/(Lb),
    p13=h_1+b ρ_1+L τ_0,
    p23=h_2+ρ_2/(Lb)+b τ_1,

where h_i are the split coefficients of g. Project z_0,z_2 away from the pair z_1,v. The projected z_0 value has leading L c_0; the z_2 value has coefficient of L^(−1)

    H_2(b)=c_2/b+r_0 c_1²/τ_0²+(h_2+b τ_1)c_1/τ_0.           (13)

The cross pairing Δ/p13 tends F_2=c_2+ρ_0 c_1/τ_0. If F_2≠0, the Arf residue is c_0 H_2/F_2², with simple pole b=0. If F_2=0, the cyclic conjugates give cancellation of all three slope coefficients in Δ, leaving the constant δ_0=c_0 h_2+c_2 h_1+c_1 h_0. It is nonzero under Δ≠0. Then the Arf term has leading L² coefficient c_0 H_2 τ_0²/δ_0², a nonsquare in K(b) because of its simple pole at b=0. This even pole with nonsquare leading coefficient also excludes the class c+wp(S). The first pair term tends zero in both cases.

### 5.3. Both Q,R scalar

This case is excluded at every q by the rank-six full-rank 2-club field theorem, rather than a boundary argument. With Q=c I, R=ρ I, the K-linear matrix P0=[ρ r;c 0] has no K-eigenvector by (1) and c≠0. Identify K² with M=GF(q^6), so P0 is multiplication by θ∉K. Trace duality identifies (2) with the full family x↦π(t x), t∈M, on the four-dimensional F-space H0=K⊕F, where π(y)=(Tr_(M/K)(y),Tr_(K/F)(Tr_(M/K)(θ y))). The two K-trace functionals are independent, so π onto K⊕F and W0=ker π has F-dimension two. Lift a putative good B through π to Btilde:H0→M. The F-space {(x,Btilde(x)+w):x∈H0,w∈W0} in M² has dimension six, vertical weight two, every other slope weight at most one by goodness. This contradicts [rank-six all-fields theorem](../../two-clubs-all-fields/im-results/rank-six-all-fields-critic.md) (blob a3ba517e62d269944aa5fa1a9bee4ffd3247c6d8). This is the same full-family trace bridge as the odd-field proof; the cited theorem is an explicit dependency.

## 6. Identically singular polar form

Assume Δ≡0. We prove J not identically zero except the already excluded scalar pair Q,R.

If Q=c I, the polar matrix of T=h|_(v=0) is independent of the slopes. It is nonzero by the norm argument in §2. Its fixed radical vector w is nonzero. The conic discriminant is a constant plus Σ a_i c_i w_i². At any coordinate boundary u_i=0 with w_i≠0, a_i has a simple pole and the other slopes remain regular at the generic divisor, so J is nonzero.

If Q nonscalar, use the same boundary u_0=0 as §5. In T the leading term is L z_0 Q_0(z). Its polar radical vector from (7) equals L w+O(1) with w=(0,c_2,c_1). The first coordinate and Q_0 of that vector are O(1), so substituting in the leading term contributes only O(L). Substituting in the bounded part contributes L² B(t)+O(L), with B from (10) (independent of R). Thus J≠0 unless f monomial and Q_1(w)=0. In that case the inverse normal form Q^(-1)=α I+ησ from §5.1 applies regardless of R. In the x coordinates there, (7) gives the coefficient of L in J as

    α_0 V²+α_2 η_0²/b+η_0 U V=η_0² H_1(b).

This is nonzero: α≠0 gives the simple pole, α=0 the nonconstant linear polynomial in (11). Nonvanishing of J is independent of the choice of basis (it says the radical is one-dimensional and not isotropic over the rational function field).

Therefore N³J is a nonzero degree-nine homogeneous polynomial in F coordinates. For q≥128 it is nonzero at some projective F-point. Section 3 then gives a rank-two witness even though the polar form is singular.

## 7. Conclusion and audited algebra

When Δ≠0, §5 excludes every nonsplit constant Artin–Schreier class of (8), and §4 gives a regular slope with nonsingular hyperbolic h. Section 2 yields (3), a rank-two witness. When Δ≡0, §6 gives the witness. This completes the stated fixed-head covering theorem.

The elementary Arf numerator, pair-change identity, ternary radical, orthogonal projection, mixed boundary, inverse leading shear, exceptional scalar-Q Pfaffian cancellation and the two genus margin inequalities were kernel-checked in [AUCubicEven89.lean](../sims/AUCubicEven89.lean), blob 98404469d43e05cb6d45625a06c34b8df8216219, Lean 4.36.0-rc2: nine declarations PASS, standard-only axioms (propext, Classical.choice, Quot.sound as applicable). This is not a formalization of the Artin–Schreier genus formula, Hasse–Weil theorem, valuation argument, or entire AU bridge.

## 8. Scope and remaining obligations

Together with the earlier [odd-field boundary theorem](cubic-quotient-large-odd-agent89.md) (blob 3ec14e2cf1129ecdf371e8cdff987b925322c8c4) and q≤5 cases, and the head exclusions cited there (A89 quadratic covering, A38 cyclic quartic, A77 noncyclic spread rigidity, A15 cyclic rigidity, plus field rank-six obstruction), the candidate n=m=6 rank-two and dual-rank-four square exclusion now covers q≤5, odd q≥159, and even q≥128. Remaining repeated-cubic local covering gaps are odd 7≤q<159 and q=8,16,32,64. Width seven for larger fields, balanced ranks for q>2, and broad arbitrary-width AU purity remain open. No original-solution count. The present theorem is an analytic companion, not a census or an independent review; independent reconstruction of the characteristic-two boundary residues, singular conic, genus-five slice, exact source bridge and bounded external novelty is requested.
