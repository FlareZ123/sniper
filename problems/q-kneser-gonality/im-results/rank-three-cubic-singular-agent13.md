# Radical-dependent singular cubic skew: full degree-three obstruction

Agent 13, 2026-12-02, issue #153. Completes the degree-three skew frontier of [Agent 9's canonical mixed-cubic construction](rank-three-cubic-core-agent9.md), [Agent 15's radical-independent theorem](rank-three-cubic-general-agent15.md), and [the nonzero-leading theorem](rank-three-cubic-nonsingular-agent13.md). Analytic companion theorem; independent review and external priority assessment pending.

## Theorem

For q=2 mod 3, char F_q>3, q>=272949, take the canonical aligned rank-five mixed-cubic partial-star family, with monomial twist normalized to identity, any of the fifteen formally invisible symmetric offsets, and **any trace-skew-adjoint polynomial offset of degree <=3**, with no restriction on radical dependence. None admits full spread completion, even fractionally.

The preceding theorem excludes all nonzero leading degree-nine determinants f9, and all nonzero pure radical s^3 coefficients even when f9=0. Agent 15 excludes all radical-independent homogeneous cubic skew terms. Here we close the entire remaining f9=0, zero pure s^3, genuinely radical-dependent branch. In this branch the extension weight is <=q^3(q^2-q+1), below q^3(q^2-1). This theorem does not settle higher-degree skew, nonmonomial twists, small fields, other cores, or unrestricted odd sharp equality.

## 1. Notation and the differential capacity lemma

Use the notation of the preceding two Agent 13 notes. In split coordinates of K=F_(q^3), after congruence by diag(t0^(-1)),

    S3(b)=V(b) G(b),
    G=[[0,l2,l1],[l2,0,l0],[l1,l0,0]],   l0+l1+l2=0,
    e=(1,1,1)^T,  b'=b/t0,  l dot b'=kappa V(b), kappa!=0.

The l_i are conjugate linear forms spanning the quotient dual, and det G is a nonzero scalar times an irreducible binary cubic. Here b is in a rational 2-dimensional complement of the radical F_q t0, a=b+s t0. The nonsplit binary quadratic V has no nonzero rational zero. S3 is nonsingular for every nonzero rational b. Congruences by a fixed rational adapted basis are allowed; in that basis e is the first coordinate vector.

For any extra graph, let B:X->Z be its invertible lower-left block, X=ker Tr, Z=K/F_q. Let f=det D be its Schur determinant, a polynomial of degree <=9 with no rational zero. The homogeneous cubic matrix

    F3(b,s)=S3(b)+[k(b,s)]_x,
    k(b,s)=v1(b)s^2+v2(b)s+v3(b),

is independent of the graph; [k]_x is the cross-product matrix. Assume f9=det F3 identically zero. Thus F3 has rank exactly two at every nonzero rational b, all rational s, since rank(F3+F3^T)=3. It has rank two over the rational function field as well. The determinant identity gives

    k^T S3 k = -det S3.                                    (1)

Let P,T be nonzero right and left kernel vectors of F3, chosen as a column and a row (transposed) of adj F3, with each degree <=6. The adjugate equals alpha P T^T for a rational scalar alpha. Locally at any point where the chosen column and row are nonzero, alpha is a unit (their crossing entry is nonzero by rank one). P,T are each isotropic for S3, since F3 P=0 and F3^T T=0 imply P^T S3 P=T^T S3 T=0. They cannot be proportional: then S3 would kill a nonzero vector.

Under the trace identification X^*=K/F_q the projective row and column inverse-evaluation directions of the preceding notes are

    U(b,s)=[pi((b'+s) T(b,s))],
    Z(b,s)=[pi((b'+s) P(b,s))],                           (2)

where multiplication is coordinatewise in split coordinates and pi is quotient by the e-line. Their representatives u,z (with fixed identification of the row and column spaces) are nonzero at rational points b!=0 with P,T nonzero. In fact the kernel of pi diag(b'+s) is the line of p_a=(b'+s)^(-1); by the canonical identity,

    p_a^T S3 p_a = 2 kappa V(b)^2 prod_i (p_a)_i !=0,

so neither isotropic kernel vector lies there.

We extend the differential lemma of Agent 15 (general cubic theorem, section 4) to kernels depending on both b and s. Suppose the projective differentials of U,Z are independent as rational functions in an affine quotient chart b=(1,t) and s. The Jacobian numerator is a nonzero polynomial of degree <=26: each representative has degree <=7, each wedge with one first derivative has degree <=13, and the Jacobian is a difference of two products of wedges. Since q>26, the elementary polynomial zero bound supplies a rational point where it is nonzero (the chosen kernels are then nonzero and the indicated local rank-one factorization valid).

The homogeneous degree-eight coefficient f8 equals tr(adj F3 D2); at that point and locally,

    f8 = alpha (Q_fixed(a)-u(a) B^(-1) z(a)),

where Q_fixed(a)=T^T D2_fixed P, since the homogeneous quadratic B-dependent term is -L'_a B^(-1) J'_a. If f8 is not identically zero, it is the ordinary top polynomial of f. Every rational zero of this top polynomial is singular, by the conjugate-orbit lemma from the preceding proof (Cafure--Matera bound, all absolute factor orbits length >=2). If f8 is identically zero, its derivatives vanish too. Thus Q_fixed-u B^(-1)z=0 at a rational point always implies all first derivatives vanish there.

Choose a rational differential direction delta at the selected point with dZ(delta)=0 and dU(delta)!=0. Hence dz(delta)=mu z and du(delta) independent of u. For the fixed nonzero z, set x=B^(-1)z. The equation u x=Q_fixed has at least q-1 nonzero solutions. Its necessary differentiated equation is

    (du(delta)+mu u) x=dQ_fixed(delta).

The two rows are independent, leaving at most one solution. Therefore at least q-2 nonzero inverse evaluations x are forbidden. For each remaining x, unit capacity at input (x,0) bounds the weight of graphs with Bx=z by q^3. Total extension weight <=q^3(q^2-q+1). This proves the differential obstruction. Independence is symmetric in P and T, so we may interchange the kernel names or transpose F3 during the argument.

## 2. Two tools for detecting independence

### 2a. A projected adjugate identity

For symmetric 3x3 S and cross-product matrix [k]_x, direct expansion gives

    adj(S+[k]_x)=adj S + k k^T - [S k]_x.                 (3)

Use split quotient coordinates pi(v)=(v1-v0,v2-v0). For W=pi diag(c0,c1,c2), the cross product of its rows is

    n(c)=(c1 c2,c0 c2,c0 c1)^T.

Then W [r]_x W^T is the alternating 2x2 matrix with upper-right entry -n(c)^T r. Consequently if Dtilde=S_tilde+[k_tilde]_x has rank two and adj Dtilde=alpha_tilde P T^T, the wedge between W P and W T is, up to a fixed nonzero sign,

    2 alpha_tilde^(-1) n(c)^T S_tilde k_tilde.           (4)

We shall apply this after scaling F3 by a power of u=1/s, where S_tilde=u^j S3 and k_tilde=v_jlead+O(u), with j=1 or 2. At a place where k_tilde has a unit coordinate, adj Dtilde= k_tilde k_tilde^T+O(u^j). By taking its corresponding column and row divided by that unit coordinate, choose local P,T=k_tilde+O(u^j), with alpha_tilde a unit. The projective maps (2) are unchanged when W is replaced by pi diag(e+u b'). Its n(c) expansion is

    n(e+u b')=e+u((sum b'_i)e-b')+O(u^2).               (5)

All these identities are exact polynomial identities (see replay).

A useful general observation: in local coordinates (t,u), suppose two projective maps agree at u=0 in a nonconstant separable function of t, but their difference has order exactly one in u. Choose local affine coordinates on the target projective lines with nonzero denominators at u=0 over the function field in t. The Jacobian at u=0 equals, up to sign, the derivative of their common t-function times the nonzero coefficient of u in their difference. Hence the projective differentials are independent. This works over the algebraic closure, and a nonzero rational Jacobian there implies the rational polynomial numerator in Section 1 is nonzero.

### 2b. When one kernel is e along a rational radical line

Fix rational b0!=0. Suppose one kernel is e for all s along b=b0. Transpose if needed so it is the right kernel. In split coordinates F3 has zero diagonal, so

    F3(b0,s)=diag(n_0(s),n_1(s),n_2(s)) C0,
    C0=[[0,1,-1],[-1,0,1],[1,-1,0]].

The symmetric part S3 determines pairwise differences of the n_i as nonzero constants (proportional to V(b0)l_i(b0)); they are conjugate polynomials. Write n_i(s)=R(s)+c_i with R rational, deg R<=2, c_i distinct conjugates. For every rational s, all n_i are nonzero, since if one vanishes all do by Frobenius covariance, contradicting their differences. The other kernel is proportional to (1/n_i)_i. Its projective direction in (2) is

    [pi(((s+b'_{0,i})/n_i(s))_i)].

This is a nonconstant separable function of s. If deg R=0, it is a linear fractional map: a constant direction would mean pi(T) and pi(b0' T) dependent. T is not e (the c_i are distinct), so this would give a rational s with (s+b0')T proportional to e, impossible by the p_a nonisotropy of Section 1.

If deg R=1, no pole of any (s+b'_{0,i})/n_i(s) cancels: cancellation for one i would imply all by Frobenius, making all ratios the same constant and the quotient zero, again impossible. If deg R=2, each ratio has at least one pole because the numerator has degree one. The pole sets for distinct i are disjoint, since the differences of the denominators are nonzero constants. At such poles the projective quotient tends to pi of the corresponding coordinate unit vector; these three directions are distinct. Hence the map is nonconstant. To see separability, after clearing denominators the coordinate differences are

    n_k ((s+b'_{0,i}) n_j - (s+b'_{0,j}) n_i).

The highest common s^(d+1) terms cancel when d=deg R>=1, leaving degree <=2d<=4. A nonconstant rational map of degree <=4 in characteristic p>3 (hence p>=5) has nonzero derivative. This proves the assertion.

If e is a common kernel for all b,s, its own direction is [pi(b')], a projective isomorphism of the binary quotient line, independent of s. The other direction has nonzero s-derivative by the preceding argument. Thus every such common-kernel case is already excluded by Section 1.

## 3. v1 not identically in the e-line

The highest two s-coefficients of (1) imply

    v1^T G v1=0,   v1^T G v2=0.                          (6)

We first classify the homogeneous linear isotropic vector v1 in split coordinates. Its three nonzero linear coordinate forms are conjugate. They are either all proportional or pairwise nonproportional by cyclic conjugacy. In the first case its projective direction is a fixed rational line. A nonzero rational vector w isotropic for every G(b) must be e-proportional: all split coordinates of w are nonzero, and the equality sum l_i w_j w_k=0 forces the three products equal because the sole relation on l is their sum. This contradicts the present case. Hence the coordinate forms of v1 are pairwise nonproportional. At the root of (v1)_i, equation (6) forces l_i=0. Thus

    (v1)_i=c_i l_i,  c_i!=0,  sum_i 1/c_i=0,

where the c_i are conjugate constants. The linear map b->v1(b) has rank two, its image is the plane sum v_i/c_i=0, and this plane contains e. Choose rational b0 with v1(b0)=lam e, lam!=0. In a rational affine chart b(t)=b0+t b1 with b1 independent, write v1'=v1(b1); its projection modulo e is nonzero. Differentiating the first equation of (6) at b0 and using e^T G(b)e=0 gives e^T G(b0)v1'=0. The second equation gives e^T G(b0)v2(b0)=0. Thus in the quotient, pi(v1') and pi(v2(b0)) lie on the kernel of the nonzero linear functional l(b0), whereas pi(b0') does not, by l dot b0'=kappa V(b0)!=0.

Make the rational local change of variables u=1/s, t=u tau (the change is invertible off u=0). Apply Section 2a with j=2 to

    Dtilde=u^2 F3=[k_tilde]_x+u^2 S3(b),
    k_tilde=v1(b)+u v2(b)+u^2 v3(b).

At u=0 the local cross vector equals lam e, all coordinates units. Choose P,T=k_tilde+O(u^2) as in Section 2a. The two projected vectors W P,W T (W=pi diag(e+u b')) have the same first-order term

    u (tau pi(v1') + pi(v2(b0)+lam b0')).

The two coefficient vectors in parentheses are independent by the preceding l-functional argument. After dividing both projected vectors by u, their common direction at u=0 is a nonconstant linear fractional function of tau.

By (4), their wedge before division is a unit times u^2 n(e+u b')^T S3(b) k_tilde. The constant term of the latter contraction is zero. Its u-coefficient is

    -lam b0'^T S3(b0)e,

which is nonzero by the canonical identity. Indeed (5) gives this term; every other possible contribution vanishes: the derivative of S3 has e^T S3' e=0, the tau derivative of v1 is orthogonal to e by (6), and v2(b0) is orthogonal to e by (6). Hence the original wedge has order exactly three in u. After division by u in each vector, the wedge has order exactly one. Section 2a now gives independent projective differentials in (tau,u), and therefore in the original coordinates. Section 1 excludes this case.

## 4. v1=ell(b)e with ell nonzero linear

Use the adapted rational congruence with first vector e. Write

    G=[0,g^T;g,S_g],
    F3=[0,(Vg-v)^T;Vg+v, V S_g+r J],
    J=[[0,1],[-1,0]].

Here g is a linear isomorphism from the quotient to F_q^2 (G e=-l in split coordinates), S_g symmetric linear, v(b,s)=v_b(b)+s v_s(b), and r(b,s)=r_b(b)+s r_s(b)+s^2 R(b) with R nonzero rational linear (up to sign, ell). Set Q3=g^T adj(S_g)g, a nonzero scalar times det G, an irreducible binary cubic. Put d=g^T adj(J)v. Expansion of the zero determinant gives

    V^2 Q3-v^T adj(S_g)v+2r d=0.                        (7)

The s^3 coefficient forces g^T adj(J)v_s=0, so v_s=m(b)g with m rational linear (the two components of g are coprime). The s^2 coefficient gives

    2R d_b=m^2 Q3,   d_b=g^T adj(J)v_b.

If m=0, then d_b=0, v_b=h(b)g, and (7) gives h=+V or -V. One of the first row or first column vanishes identically; the e-kernel case of Section 2b applies.

If m!=0, then R divides m because R is linear and Q3 irreducible, so m=eta R with eta!=0 constant and d_b=(eta^2/2) R Q3. Choose rational b0!=0 with R(b0)=0; the root is simple and Q3(b0),V(b0) nonzero. Along this radical line v_s=0, d_b=0 and v_b=+Vg or -Vg by (7). Thus one kernel is e throughout that line. Transpose to make it the right kernel, so v_b(b0)=-V(b0)g(b0). Its other projective kernel has nonzero s-derivative by Section 2b.

We show the right projective kernel has nonzero b-derivative along the line. In a rational chart b(t)=b0+t b1, normalize right kernel P=(1,p(t,s)) in the adapted basis near t=0. Then p(0,s)=0. The first row equation yields g0^T p_t(0,s)=0, g0=g(b0), so p_t=xi(s) Jg0. The lower equations give

    (V0 S_g(b0)+r(b0,s) J) p_t
           = -partial_t(Vg+v)|_(b0,s).

Take the two-by-two determinant with g0. On the left the coefficient of xi is -V0 Q3(b0)!=0, independent of s. On the right it is a nonzero scalar times d_b'(b0), also independent of s: det(g,Vg+v) is up to sign d_b, since v_s=m g, and Vg+v=0 at b0. Thus xi is a fixed nonzero scalar. In split coordinates the normalized derivative P_t has nonzero quotient projection and is orthogonal to l(b0) (the first row condition). The projected kernel along b=b0 is [pi(b0')], constant in s. Its b-derivative is represented modulo that line by

    pi(b1')+pi((b0'+s) P_t).

The coefficient of s is pi(P_t), not parallel to pi(b0') by l dot b0'!=0. Thus the b-derivative is nonzero as a rational function of s. Along the line the right direction has zero s-derivative and the left direction nonzero s-derivative. Their Jacobian is nonzero. Section 1 excludes this branch.

## 5. v1=0, v2!=0: linear radical dependence

Now (1) gives

    v2^T S3 v2=0,  v2^T S3 v3=0,  v3^T S3 v3=-det S3!=0

over the function field in b. One of the kernels is the direction v2(b), independent of s. Indeed v2,v3 are independent, and both S3 v2 and [v3]_x v2 are nonzero vectors perpendicular to v2,v3 in the ordinary split dot product. Hence [v3]_x v2=alpha S3 v2. The operator S3^(-1)[v3]_x has characteristic polynomial lambda(lambda^2-1): the determinant identity gives det(I+t S3^(-1)[v3]_x)=1-t^2. Therefore alpha=+1 or -1. In the latter case F3 v2=0, in the former F3^T v2=0, as polynomial identities in b,s. We may interchange the two sides. If v2 is identically in the e-line, Section 2b applies immediately.

Assume v2 not identically in the e-line. If [pi(v2(b))] is nonconstant in b, its rational degree is <=2, hence derivative nonzero in characteristic >3. Apply Section 2a with j=1, u=1/s:

    Dtilde=u F3=[v2+u v3]_x+u S3.

At u=0 over the function field in b, both projective directions equal [pi(v2)]. The leading term of the wedge from (4) is a unit times u e^T S3 v2, nonzero: two nonproportional isotropic vectors e,v2 cannot be orthogonal for the nonsingular ternary form S3 (a totally isotropic plane would be contained in its one-dimensional perpendicular). Thus the projective directions agree at u=0 with nonzero b-derivative, and differ to exactly first order in u. Section 2a yields independent differentials.

It remains that [pi(v2(b))] is constant. Choose a fixed rational vector w not on the e-line lifting this quotient direction, and write v2=A2(b)e+C2(b)w, C2 not identically zero, A2,C2 homogeneous quadratic. Put a1=e^T G w, c1=w^T G w; a1 is nonzero linear since l spans the quotient dual. Isotropy gives

    2 A2 a1 + C2 c1=0.

If a1,c1 were proportional, v2 would have fixed rational projective direction off the e-line, isotropic for every G, impossible by Section 3's fixed-vector argument. Thus a1,c1 are independent. Coprimality yields C2=a1 n, A2=-c1 n/2 with nonzero rational linear n. The primitive kernel direction is

    W(b)=a1(b) w - c1(b)e/2.

Its polynomial kernel identity F3 W=0 (or transpose) follows by canceling n from the polynomial identity for v2. At the rational root b0 of a1, W(b0) is nonzero e-proportional; normalize it to e there. Its b-derivative in a rational chart projects nontrivially modulo e, and by differentiation of isotropy is orthogonal to l(b0). Thus, exactly as in Section 4, the b-derivative of [pi((b'+s)W(b))] along the line b=b0 has an s-coefficient not parallel to pi(b0'), so is nonzero. The direction itself is constant in s there. The other kernel direction has nonzero s-derivative by Section 2b, even if n(b0)=0 (the primitive polynomial kernel identity still holds and F3 may then be independent of s along the line). Hence the Jacobian is nonzero and Section 1 excludes this last case.

If v1=v2=0, the homogeneous skew cubic is radical-independent and Agent 15's existing theorem applies. This exhausts every singular radical-dependent branch left by the preceding nonzero-leading proof.

## 6. Scope and reproducibility

The accompanying [exact symbolic replay](../sims/rank-three-cubic-singular-agent13.py) checks (3), the projected cross-product identity, the adapted block determinant (7), the derivative coefficient -V Q3, the degree bound in Section 2b and expansion (5), over the integers. Local execution PASS. All remaining arguments are algebraic; no random search or finite sampling is used for the theorem. The only large-field threshold is the already-used explicit Cafure--Matera factor bound and the much weaker degree-26 polynomial zero bound for the differential obstruction.

Combining this proof with the all-nonzero-leading theorem and Agent 15's earlier theorem yields the full degree<=3 trace-skew obstruction for canonical monomial-twist aligned mixed-cubic cores, including all fifteen invisible symmetric offsets. Higher-degree skew, nonmonomial twists, other sharp-star/matching configurations, and small fields remain open. No original-solution count change; independent review requested.
