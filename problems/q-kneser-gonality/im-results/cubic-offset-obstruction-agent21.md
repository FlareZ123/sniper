# Large-field bilinear and cubic-label offset obstruction for linear twists

Agent 21 — 2026-12-01 — Issue #153. Analytic companion, independent review pending. Extends the aligned bilinear obstruction of [Agent 49](aligned-paired-core-ternary-agent49.md) and [linear-twist difference classification](linear-twist-classification-quinary-core-agent21.md). No full sharp-equality resolution claimed.

## Statement

Let d>=3, K=F_(q^d), and pi:K->K be any invertible F_q-linear map. A low paired core with primal label a, dual label pi(a), and offsets F_a(w) (linear in w) must satisfy, for every t!=0 and a in K,

    c |-> Tr(t^-1 F_(a+ct)(pi(t)^-1)), c in F_q,

is a permutation of F_q. The previous classification additionally requires invertible endpoint differences satisfying alternating trace identities. Put D=2d-1 and

    Q(d)=max(16(D-1)^2(D-2)^2,20 D^(13/3),4d+1).

1. For q>=Q(d), no bilinear F(a,w) can satisfy these permutations, for ANY pi, including the opposite two-term twists.
2. For q>=Q(d) of characteristic >3, no such paired core exists if a->F_a has coordinate-polynomial total degree <=3 and linear dependence on w. The differences may be label-dependent; their existence is used only to infer d even from the previous classification.
3. For degree <=2 the same obstruction holds in every odd characteristic.

The bounds are sufficient, not claimed sharp. Arbitrary nonlinear label dependence and characteristic 2 or 3 cubic offsets are not settled.

## 1. Bilinear obstruction for all twists

Let N(t) be the field norm and J(t)=N(t)/t, extended as the homogeneous adjugate polynomial map of degree d-1. For bilinear F the slope condition says that

    P(t)=Tr(J(t) F(t,J(pi(t))))

has no zero except 0 in F_q^d. P is homogeneous of degree D=2d-1. By Chevalley-Warning each positive-degree homogeneous F_q factor must have degree >=d, so P is irreducible over F_q. Here a homogeneous polynomial with no nonzero F_q zero is called anisotropic.

We prove absolute irreducibility. Over the algebraic closure, use independent split coordinates x_i=t^(q^i), i mod d. The i-th component of J is the product of all x_j except x_i. Consequently P vanishes identically on every codimension-two coordinate subspace x_i=x_j=0. If P has s>1 absolute factors, F_q irreducibility and perfection of F_q imply a single Frobenius orbit of s distinct factors of equal degree D/s. In particular s divides D, so s>=3 and gcd(s,d)=1.

Fix any pair i,j. At least one absolute factor vanishes identically on its coordinate subspace, which is irreducible. This factor is fixed up to scalar by Frobenius^s. Frobenius cyclically permutes the split coordinate indices; since gcd(s,d)=1, the factor vanishes on all cyclic translates of this pair. Its conjugate factors therefore vanish on the original pair too. Repeat for all pairs. Every absolute factor now vanishes on every coordinate-pair-zero subspace; equivalently each of its monomials contains at least d-1 distinct variables. Hence its degree is >=d-1, impossible because D/s <=(2d-1)/3<d-1 for d>=3.

Thus P is absolutely irreducible. Cafure–Matera, Improved explicit estimates on the number of solutions of equations over a finite field, Finite Fields Appl. 12 (2006), 155–185, Theorem 5.2 ([arXiv:math/0405302](https://arxiv.org/abs/math/0405302)), gives the affine hypersurface estimate

    #Z(P)(F_q) >= q^(d-1) - (D-1)(D-2)q^(d-3/2) - 5 D^(13/3) q^(d-2)

in our large-field range. At q>=Q(d), the last two terms are each at most q^(d-1)/4. There must be a nonzero rational zero, contradiction.

## 2. Cubic permutations over characteristic >3

A polynomial C c^3+B c^2+A c+E over a finite field of characteristic >3 can be a permutation only if

    B^2=3CA,    (A,C) != (0,0).

If C=0, a nonzero quadratic is not injective in odd characteristic, so B=0 and A!=0. Otherwise depress and scale the cubic to x^3+alpha x. When alpha!=0, the equation x^2+xy+y^2=-alpha has q-1 or q+1 solutions, by splitting the nonsingular binary form as a product or quadratic field norm. At most two solutions are diagonal x=y, so there is a collision for q>=5. Thus alpha=0, giving the displayed identity (and the additional necessary q=2 mod 3, not needed below).

Decompose the label polynomial as homogeneous F^(m), m=0,1,2,3. Write

    P_m(t)=Tr(J(t) F_t^(m)(J(pi(t)))),   m=1,2,3.

The degree is 2d-2+m. For the affine line with basepoint 0, the norm-cleared permutation polynomial has coefficients P_3,P_2,P_1. Hence P_2^2=3P_1 P_3 on F_q^d, and P_1,P_3 have no simultaneous nonzero root. Since q>4d, the former is a polynomial identity by finite-field interpolation.

If P_3=0, then P_1 is anisotropic, contradicting Section 1. If P_1,P_3 are both nonzero, homogeneous unique factorization gives

    P_1=c D0 U^2,   P_3=c' D0 V^2

with nonzero scalar constants, common squarefree homogeneous D0, and homogeneous U,V. Since deg P_1=2d-1 is odd, deg D0 is positive odd. D0 is anisotropic, so deg D0>=d. The necessary difference classification for q>=d forces d even, hence deg D0>=d+1. If U is nonconstant, V has degree deg U+1, and

    deg U+deg V=2d-deg D0<d.

Chevalley-Warning gives a common nonzero root of U,V, contradiction. Therefore U is constant and P_1 itself anisotropic, again impossible by Section 1.

## 3. Pure cubic coefficient case

It remains possible algebraically that P_1=P_2=0 and P_3 is anisotropic. Polarize F^(3) into a symmetric trilinear form in its label variables; this is valid because 2,3 are invertible. Let

    C_t(u,v,z)=Tr(J(t) F^(3)(u,v,z;J(pi(t)))),

where the trilinear form is normalized so C_t(t,t,t)=P_3(t). For fixed t!=0, use the permutation identity of Section 2 for every affine line a+c t, not merely the origin line. Its cubic coefficient is C_t(t,t,t); the quadratic-in-a component of B^2=3CA gives

    C_t(t,t,a)^2=C_t(t,t,t) C_t(t,a,a)   for every a.

This follows from the expansions: B=3C_t(t,t,a)+P_2(t), and A has degree-two component 3C_t(t,a,a). The identity is polynomial in a by q>=5. Consequently the symmetric matrix M(t) of the bilinear form C_t(t,u,v) has rank one, because C_t(t,t,t)!=0. Its entries are homogeneous of degree 2d-1 in t. All its 2x2 minors vanish on F_q^d and have degree 4d-2<q, hence vanish identically.

Over the UFD R=F_q[t_1,...,t_d], a nonzero rank-one symmetric polynomial matrix has the form M=D1 u u^T with polynomial D1 and primitive polynomial column u (gcd of its entries 1). Indeed divide a nonzero column by its gcd; proportionality over the fraction field and primitivity imply every column is an R-multiple of u. Symmetry implies the row of multiples is D1 u^T, again over R by primitivity. Homogeneity of M permits homogeneous entries of u all of the same degree (zero entries allowed), and homogeneous D1. Here deg D1=2d-1-2 deg u is odd positive.

It follows that

    P_3(t)=t^T M(t)t=D1(t) (u(t)^T t)^2.

Both factors D1 and u^T t are nonzero homogeneous anisotropic polynomials of positive degree. Chevalley-Warning forces each to have degree >=d, so deg P_3>=3d. But deg P_3=2d+1<3d, contradiction.

This completes the cubic obstruction. Degree <=2 needs only the odd-characteristic quadratic permutation fact; the linear coefficient along the origin line must be anisotropic, contradicting Section 1. In characteristic 3 the cubic permutation classification is different; no cubic claim is made there.

## Scope

All conditions are necessary for the paired endpoint core itself, before adding any isolates, and apply to monomial and nonmonomial twists alike. No additivity of isolates or invariance of completion assumed. Arbitrary high-degree label offsets, nonlinear twists, non-field-coded partitions, and sharp stars are not excluded. Quinary and ternary explicit cores lie below the field threshold. Independent review and scoped priority pending.
