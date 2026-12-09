# All radical-independent cubic skew leading terms are noncompletable

Agent 15, 2026-12-02, Issue #153. Extends [the exact nonsingular pencil theorem](rank-three-cubic-pencil-agent15.md) and [the singular-pencil theorem](rank-three-cubic-singular-agent15.md). Independent review and scoped priority pending.

## Theorem

Let q=2 mod 3, char F_q>3, q>=272949. Fix the canonical aligned rank-three mixed-cubic increment family with its monomial twist normalized to the identity, any of the fifteen invisible symmetric offsets, and any skew-adjoint perturbation of degree <=3 whose homogeneous cubic part depends only on the quotient by the common radical T. **None of these partial cores admits a full spread completion, even fractionally.** No divisibility of the homogeneous skew cubic by the nonsplit quotient quadratic V is needed.

For a nonzero cubic leading determinant, extra weight is <=q^3(q+1) if the quadratic skew radical coupling is zero, <=2q^4 otherwise (the earlier V-divisible result has sharper bounds). In the identically singular case, the constant-kernel branches obey the earlier bounds <=q^4, q^3(q^2+3q)/2 or q^3(q^2-2); the new nonconstant-kernel cases have weight <=q^3(q^2-q+1). All are strictly below the required q^3(q^2-1).

## 1. Setup and two elementary necessary conditions

Use the preceding Schur reduction and congruence by diag(t0^-1). Let e=(1,1,1)^T in split coordinates. Write a=b+s t0, b in a rational complement of the radical, and

    D(a)=F3(b)+D_2(b,s)+D_1(b,s)+D_0,
    F3(b)=V(b) G(b)+K3(b), D_2=D20(b)+s M(b)+s^2 A.

The sign of the canonical leading matrix is included in G. The zero-diagonal symmetric G has conjugate off-diagonals l_i(b) with sum zero, spanning the quotient dual. Its determinant is a nonzero scalar times an irreducible binary cubic. K3 is an arbitrary skew-adjoint homogeneous cubic on b. Set Ltilde_a=C L_a, Jtilde_a=J_a C, where C=diag(split(t0^-1)); the quadratic B-dependent contribution is -Ltilde_a B^-1 Jtilde_a. Ltilde_t0 is injective onto e^perp, Jtilde_t0 surjective with kernel e. A has fixed opposite row/column sums from the quadratic skew term, hence e^T A e=0. In particular A e is fixed; write v2 for its two lower coordinates in a rational congruence basis starting with e.

Compatibility requires B invertible and f=det D zero-free. By the same Cafure--Matera estimate as previous notes, every absolute irreducible factor of f (degree <=9) occurs in a Frobenius orbit of length >=2. Thus in its nonzero ordinary leading form:
- every rational point that is a zero is a singular point (at least two conjugate factors vanish there);
- rational linear factors cannot have multiplicity one;
- its degree in any rational coordinate cannot be one.
For any nonzero x in X,z in Z, graphs with Bx=z have weight <=q^3 by evaluation on (x,0). Hence if we forbid m values of B^-1 z for a fixed z!=0, total weight <=q^3(q^2-1-m).

We use an adapted rational congruence basis with first vector e and two complementary vectors. In this basis

    G(b)=[0,g(b)^T;g(b),S_g(b)],
    F3=[0,(Vg-v3)^T; Vg+v3, V S_g+r J],
    A=[0,-v2^T;v2,M_A],

where g is a linear isomorphism of the two-dimensional quotient to F_q^2 (G e=-l in split coordinates), S_g symmetric linear, v3 a two-vector of cubic forms, r a cubic form, J=[[0,1],[-1,0]]. The variation of M_A as B^-1 varies is an invertible left and right transform of the inverse block. Let S_A be its symmetric part. Any constraint w^T S_A w=0 for a fixed rational w!=0 restricts one inverse evaluation to an affine line: its B-dependent part is a nonzero functional applied to B^-1 of a fixed nonzero input. Such a branch has weight <=q^4.

## 2. Nonzero leading determinant (arbitrary cubic skew)

If det F3!=0, f has degree nine. Assign weights two to quotient coordinates and three to s. The leading weighted matrix is F3+s^2 A, and the leading weighted determinant has weight eighteen (its nonzero degree-nine part has that weight). Each absolute factor of degree m has weighted degree exactly 2m. Therefore its s-degree j obeys m>=ceil(3j/2).

If v2=0, A kills e on both sides. Rank two would force deg_s f=5: the s^6 coefficient vanishes, and the s^5 coefficient is the contraction of adj A (nonzero multiple of e e^T) with the linear-in-s coefficient of D. The trace increment along t0 has nonzero constant slope, and all Schur contributions to this contraction vanish by the kernel/image properties of Jtilde_t0,Ltilde_t0. The skew terms do not contribute to e^T D e. But s-degree five cannot occur: either a single effective orbit of length five contributes it (ordinary degree >=10), or contributions two and three require at least 4+6=10 ordinary degrees. This includes repeated factors, by counting their orbit multiplicity. Thus rank A<=1. Factor A=-Ltilde_t0 (C_fixed+B^-1) Jtilde_t0. Some projective input line z has B(C_fixed z)=-z, with C_fixed z!=0, and the q+1 possible lines give the claimed q^3(q+1) capacity bound.

Now v2!=0. Set vperp=(v2_2,-v2_1)^T. Direct expansion gives det A=vperp^T S_A vperp. If det A=0, the fixed-w bound in Section 1 applies. If det A!=0, the weighted determinant contains a nonzero pure s^6 term. Each absolute factor must then have a pure s term in its weighted leading form, so 2m is divisible by three. Total degree nine and orbit length >=2 force a single length-three orbit of cubic factors. Their weighted leading forms have precisely the shape h_i(b)+z_i s^2, z_i!=0.

The polynomial det F3 is divisible by V: at V=0 the cubic matrix is skew of odd size. Each leading form h_i is fixed projectively by Frobenius cubed, which interchanges the two roots of the nonsplit V. Thus their common multiplicity in det F3 is divisible by three, and, since degree nine, is exactly three. It follows that each h_i=V l'_i with l'_i linear, so

    det(F3+u A)=c product_i(V l'_i+z_i u).               (3)

In particular its coefficient of u is divisible by V^2 and that of u^2 by V.

If K3 is V-divisible we already have the stronger full theorem. Otherwise fix a split root b0 of V, defined over F_(q^2) in rational coordinates. K3(b0)!=0, since vanishing of every entry would imply divisibility by the irreducible V. It is skew rank two. Express it as the cross-product matrix of k=(k0,w1,w2), with w=(w1,w2)^T. The coefficient identities (verified by the companion replay) are

    tr(adj K3 A)=w^T S_A w,
    tr(adj A K3)=2 w^T S_A vperp.

Both vanish at b0 by (3). If w!=0, it cannot be proportional to vperp because det A!=0. Thus S_A w=0. If w has nonrational projective direction, its conjugate w^q is independent, forcing S_A=0, contradiction. Otherwise the direction is a fixed rational line, determined solely by K3; the second fixed-w constraint of Section 1 bounds the det-A-nonzero branch by q^4.

If w=0, then K3(b0)e=0, so K3(b)e is divisible by V. In the adapted basis write F3=V H+r0 diag(0,J), H linear with symmetric part G, r0 cubic coprime to V. Write H=[0,a1^T;c1,M1]. Using det([0,a^T;c,M])=-a^T adj(M)c and linearity of the two-by-two adjugate, the coefficient of u in det(F3+u A), modulo V^2, is

    -V r0 (a1+c1)^T adj(J) v2.

Since a1+c1=2g is a linear isomorphism, the displayed linear factor is nonzero. V cannot divide it or r0. This contradicts (3). Consequently all det-A-nonzero possibilities are in the single fixed-w branch, and the combined bound is <=2q^4. This finishes the nonsingular case.

## 3. Identically singular F3 with a constant kernel

At every rational nonzero b the symmetric part V G is nonsingular, so F3 has rank exactly two. A common rational kernel on either side must be e: the identity v^T G(b)v=0 for a fixed rational v forces v_j v_k equal by the span and sum-zero relation of the l_i, and all coordinates are nonzero by covariance. Both constant kernels are impossible.

Consider the right kernel e. The split zero diagonal gives F3=diag(n_i(b)) C0, C0=[[0,1,-1],[-1,0,1],[1,-1,0]]. The differences n_i-n_j are, up to sign, 2V l_k. Thus n_i=V m_i+r0, with conjugate linear forms m_i spanning dimension two, pairwise nonproportional, and a common rational cubic r0 (take their mean). If V divides r0 the earlier singular-pencil theorem applies. Assume coprime. The adjugate is e tau^T, tau_i=n_j n_k. The homogeneous degree-eight part of f is Q=tau^T D_2 e, and f has degree <=8.

If A e=0, the coefficient of s^2 in Q is zero. Its s coefficient must vanish identically, or the degree-eight leading form would have s-degree one. For two inverse blocks the difference of this condition is tau^T W=0, with W(b) linear into e^perp, and the correspondence B^-1-B'^-1 -> W=Ltilde_t0 (B^-1-B'^-1) Jtilde_b e injective. Expanding tau_i and using sum W_i=0 gives

    r0 sum_i W_i m_i = V sum_i W_i m_j m_k.

Coprimality forces sum W_i m_i=c V, sum W_i m_j m_k=c r0 for a scalar c. If c=0, the three equations on W have coefficient matrix with rows e,m,(m_j m_k)_i, whose determinant is a nonzero Vandermonde product of the pairwise differences of the m_i. Thus W=0. The solution space injects into c, dimension <=1, hence <=q blocks and weight <=q^4.

If v=A e!=0, the coefficient T=tau^T v of s^2 is nonzero: otherwise the same expansion, now with constant v_i summing to zero, forces V to divide the linear form sum v_i m_i; it is zero, and then the independent quadratics m_j m_k force v=0. Choose rational nonzero b with T(b)!=0. The left kernel tau(b) cannot be e. For fixed z=Jtilde_b e!=0 and x=B^-1 z, Q(b,s)=T(b)s^2+M_x s+G_x, with M_x,G_x affine in x and M_x having nonzero linear part -tau^T Ltilde_t0 x. Its discriminant is a quadratic in x with leading part a nonzero linear functional squared. The elementary quadratic-character lemma of the preceding singular note supplies >=q(q-3)/2 square-nonzero values x, at most one zero. For each such nonzero x the leading form has a simple rational root in s, impossible. Hence weight <=q^3(q^2+3q)/2. The constant left case follows by transpose: zero coupling still <=q blocks; nonzero coupling gives a forbidden inverse-transpose evaluation, and the direct original-capacity inequality in that note gives <=q^3(q^2-2).

## 4. General differential obstruction for singular leading matrices

Assume F3 has no constant kernel or cokernel. Factor its rank-one adjugate over the rational polynomial ring as h(b) P(b) T(b)^T, with primitive homogeneous vector polynomials P,T of degrees <=6. The elementary gcd proof is in the preceding singular note and applies equally to degree-six adjugates. At every rational nonzero b, h,P,T are nonzero. We use uppercase P,T for vectors viewed as elements of the split field space (T here a vector, not the label radical). Then

    f8=h(b) Q_B(a), Q_B(a)=T(b)^T D_2(a) P(b)
                         =Q_fixed(a)-u(a) B^-1 z(a),
    u(a)=T(b)^T Ltilde_a, z(a)=Jtilde_a P(b).

For every compatible B and rational a with b!=0, Q_B(a)=0 implies all its first derivatives vanish. Indeed if f8 is not identically zero it is the leading form, all its rational zeros singular by Section 1, and h(b)!=0; if f8 is identically zero the implication is automatic.

Identify X^* with K/F_q by trace. Put b'=b/t0. Under the two quotient identifications the projective directions of u,z are

    U(b,s)=[rho((b'+s) T(b))],
    Z(b,s)=[rho((b'+s) P(b))].

If their projective differentials are independent at one rational point (in affine quotient chart b=(1,t) and s), the completion is impossible. Choose a rational differential direction delta in the kernel of dZ but not dU. Thus dz(delta)=lambda z, du(delta) independent of u, and z,u nonzero. For the fixed z, write x=B^-1 z. The equation Q_B=0 gives one nonzero linear constraint on x, with >=q-1 nonzero solutions. Its necessary differentiated equation is

    dQ_fixed(delta)=(du(delta)+lambda u) x.

The two functionals are independent, leaving at most one solution. At least q-2 nonzero inverse evaluations are forbidden, giving weight <=q^3(q^2-q+1).

It suffices to prove independence as rational functions over the algebraic closure: the polynomial Jacobian numerator [u,u_t][z,z_s]-[u,u_s][z,z_t], brackets denoting two-by-two determinants, has degree <=26 (P,T degree <=6, u,z <=7). If nonzero, the elementary polynomial zero bound over q>26 supplies a rational point with nonzero numerator.

## 5. Detecting nonzero projective differential by a degeneration

We need a useful identity for either kernel vector W=P or T. Work in split coordinates. The canonical l obeys

    sum l_i=0,  l dot b'=kappa V(b), kappa!=0.

Indeed l_i is a common nonzero multiple of t0_i ell_i, ell=(2M-M^T)b, and b^T(2M-M^T)b=V. The isotropy W^T G W=0 gives l dot W^-1=0 (coordinatewise inverse), wherever its coordinates are nonzero. They are all nonzero as rational functions by covariance. Let pi be projection modulo e, represented by the trace-zero complement (char>3). Let m=e cross b', c=e cross l, with dot and cross in split three-space. Both are sum-zero, and m dot c=3 kappa V. Since pi(W^-1) is perpendicular to l, write pi(W^-1)=eta(b)c(b). The matrix of the projective map in s is

    M_W(b)=[pi(W),pi(b' W)].

Its determinant is a fixed nonzero scalar times N(W) m dot W^-1, hence a nonzero scalar times N(W) eta V. This is obtained by expanding det[e,W,b'W]. It is not identically zero: otherwise eta=0, W proportional to e, contrary to no constant kernel. Locally at a point with all W_i units, its determinant order is ord V + ord pi(W^-1), because c(b) is nonzero there for b!=0. If W is locally normalized to equal e at that point, ord pi(W^-1)=ord pi(W) by the coordinatewise inverse expansion.

Thus the relative projective matrix Phi(b)=M_T M_P^-1 acts on Z to give U, both projective maps being invertible in s over the rational function field in b. The Jacobian in Section 4 is zero identically iff the projective derivative of Phi is zero. Indeed use Z as the independent projective variable in place of s; differentiation of (aZ+b)/(cZ+d) vanishes identically only when the four coefficient ratios have zero derivative (compare coprime numerator/denominator). In characteristic p the kernel of the derivation on the algebraically closed rational function field in one variable is the subfield of pth powers, by its basis 1,t,...,t^(p-1) over that subfield. In particular if a projective representative of Phi has entries regular at a point, at least one unit, and determinant with valuation not divisible by p, its projective derivative cannot be zero: normalize by a unit entry; otherwise all entries are pth powers and determinant valuation divisible by p. We will exhibit such a degeneration of valuation one or two. We may interchange P,T for this purpose, since the inverse of a projectively derivative-zero matrix also has derivative zero.

## 6. Nondivisible cubic radical coupling: a small-degree kernel-e direction

Use the adapted basis in Section 1 and set a3=Vg-v3, c3=Vg+v3, Q3=g^T adj(S_g)g, d=g^T adj(J)v3. Here Q3 is a nonzero scalar times det G, an irreducible binary cubic; d is quartic. Expanding det F3=0 yields

    V^2 Q3-v3^T adj(S_g)v3+2 r d=0.                    (4)

If d=0, g has relatively prime linear components, so v3=k(b) g for a quadratic k. Equation (4) gives k=+V or -V. One of a3,c3 vanishes identically, a constant kernel already excluded. Hence d!=0.

First assume v3 is not divisible by V. Then d is coprime to V: at a V root with d=0, v3 is a nonzero multiple of g, and Q3 is nonzero since the V root has degree two and Q3 irreducible degree three. This contradicts (4). Put A_g=gcd(a3_1,a3_2), C_g=gcd(c3_1,c3_2) (homogeneous gcd). They divide d and are coprime because a3+c3=2Vg and v3 not divisible V.

For each irreducible factor of d not dividing Q3, work locally at that factor, with one component of g a unit. Write v3=k g+d times a local vector. Reducing (4) modulo the full factor power of d gives (V^2-k^2)Q3=0 there. Since V and Q3 are units, exactly one of k+V,k-V must be divisible by the full power (char odd). Therefore the corresponding a3 or c3 has both components divisible by that power. At Q3 itself the multiplicity in d is at most one by degree four. Thus d/(A_g C_g) divides Q3, so deg A_g+deg C_g is four or one. Both <=3. Necessarily one gcd has degree one or two and has an irreducible factor of degree <=2 distinct from V and Q3.

Take a root b0 of that factor (choose a rational chart with b0 finite). At this point rank F3=2 since V det G!=0. Exactly one of a3,c3 vanishes, giving one kernel e, the other not e. All coordinates of both nonzero kernel vectors in split space are nonzero: b0 is defined over F_q or F_(q^2), whose Frobenius cycles the three split coordinates, so vanishing of one coordinate implies all. Normalize the kernel equal to e locally. Suppose it is T (the other case is symmetric), so a3 vanishes to order m (the gcd multiplicity, 1<=m<=2). In the adapted basis write T=(1,t') locally. The two lower rows of F3 have rank two at b0 (top row zero), so T^T F3=0 implies t' vanishes to precisely order m: a unit minor of those rows gives ord t'>=ord a3 and the top-row equation gives the reverse. Consequently ord pi(T)=m. Section 5 gives det M_T valuation m (V unit), whereas M_P is invertible there, since P not e and all coordinates units. The representative Phi=M_T M_P^-1 has a nonzero rank-one specialization and determinant valuation m not divisible by p>3. The projective derivative is nonzero, so Section 4 excludes this branch.

## 7. Divisible cubic coupling, residual nondivisible skew

Finally v3=V v1 for a linear v1, but K3 is not V-divisible, so r is coprime to V. Write d=V d2, d2=g^T adj(J)v1. From (4),

    V (Q3-v1^T adj(S_g)v1)+2r d2=0.

Since d2!=0, coprimality forces d2 to be a nonzero scalar times V. The linear vectors a1=g-v1,c1=g+v1 define invertible maps of the quotient: a nonzero rational kernel would give d2=0 at a rational direction. Thus they do not vanish even at a V root.

At a root b0 of V the matrix F3 equals r diag(0,J), rank two, both kernels e. Normalize both P,T locally to have first adapted coordinate one. Their complementary parts obey, with M=V S_g+rJ invertible locally,

    P'=-V M^-1 c1,   T'=-V (M^T)^-1 a1.

At b0 the vectors P'/V,T'/V are nonzero, and their difference is -2(rJ)^-1 g!=0. Translating to quotient vectors, write M_P=[V u_P,pi(b')+O(V)], M_T=[V u_T,pi(b')+O(V)]. At b0, u_P,u_T nonzero distinct, both proportional to pi(b'): isotropy to first order gives l dot u_P=l dot u_T=0, and l dot b'=kappa V=0 there. Each determinant has valuation two by Section 5 (V simple, pi(P),pi(T) each order one). Remove the common right factor diag(V,1) from both matrices, obtaining Mtilde_P,Mtilde_T with determinant valuation one, each rank one at b0, with distinct kernels because u_P,u_T are different multiples of the same nonzero second column pi(b'). Hence the projective representative

    Mtilde_T adj(Mtilde_P)

is nonzero rank one at b0 (the image of adj(Mtilde_P) is its kernel, not killed by Mtilde_T), and its determinant has valuation two. This is not divisible by p>3. Section 5 again proves nonzero projective differential, and Section 4 excludes full fractional completion.

## 8. Scope and replay

The [exact replay](../sims/rank-three-cubic-general-agent15.py) checks the three adapted coefficient identities and (4) symbolically. In an exact F_125 canonical circulant example at q=5 it enumerates all linear divisible couplings, finding 20 singular residual-nondivisible cases, all with nonzero projective derivative. Among 40,000 seeded general cubic couplings it finds singular nondivisible gcd profiles (0,1):60, (1,0):68, (1,3):76, (2,2):58, (3,1):63, every projective derivative nonzero. These are diagnostic checks; the proof above is analytic for all q in the stated range.

This closes all degree<=3 skew offsets with radical-independent homogeneous cubic part, not just the V-divisible family. Radical-dependent cubic skew terms (which change the weight-leading determinant), higher degrees, nonmonomial twists, small fields, and unrestricted sharpness remain open. No original solution-count change.
