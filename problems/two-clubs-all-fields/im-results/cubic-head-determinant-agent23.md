# Cubic-subfield tangent obstruction: absolute irreducibility in every odd rank

Agent 23, 7 December 2026 UTC. This strengthens the [first determinant obstruction](determinant-obstruction-agent23.md), immutable blob f5eeb674e72bd1ba65fd03e8c884d4826b3584c0. Author-level mathematical theorem, independent review and scoped priority pending. No new original count.

## Statements

Let F=GF(q), K=GF(q^n), n>=5. Suppose a full-rank 2-club U exists, with normalized vertical head W=span_F(1,alpha), V=W^perp, and s=[F(alpha):F]. Use the scalar-displacement determinant Delta on K/F defined in the first manuscript.

**Theorem 1. For every odd n>=5, Delta is absolutely irreducible. Consequently no full-rank 2-club exists for any odd n>=5 and q>=20n^5, with NO exception for the degree-three head.** This includes all odd composite ranks as well as primes. The determinant is irreducible over F by the zero-free-space argument in the first manuscript. For s>=4 its rational multiplicity-two point already implied absolute irreducibility. The new proof handles s=3 (necessarily n>=9).

**Theorem 2. For even n>=8 with head degree exactly three, no such U exists for q>=20n^10.** (Such n is necessarily divisible by six.) The previously possible square-tangent residual is impossible in this head type. Rank six is covered independently by the all-q theorem of A11 and Critic, not counted here.

Through A65's exact normalized covering-lift criterion, every dimension-one length-n rank-metric code over GF(q^n) of distance n-2 has radius n-2 for odd n>=5 and q>=20n^5. For even n, the same statement holds on the cubic-head slice (the trace dual of its generator image is a two-space of degree-three ratio). These are partial answers to the all-rank/all-q 2-club problem, not a resolution of all fields.

## 1. Local expansion for a cubic-subfield head

Write E=F(alpha)=GF(q^3), d=n/3, and X=ker Tr_(K/E). The Lagrange trace basis from the first manuscript gives V=X direct_sum F z0 for some z0 with nonzero relative trace, and T=T_alpha=X. On X the nonsingular displacement is

  D(x,y)=A(x,alpha y)-A(alpha x,y),

where A(x,y)=Tr_(K/F)(y f(x)) for the normalized graph section. This is nonsingular because the kernel of scalar displacement at alpha is exactly the one-dimensional vertical intersection (alpha W intersect W). Use the block Schur formula (2) in the first manuscript. Its top-left pivot b has b(alpha)=1 after normalization; the remaining C'(alpha)=C0 is D transposed, nonsingular; b'(alpha)=0. Along t=alpha+epsilon h, expand in the formal power series ring:

  C'(t)=C0+epsilon C1(h)+O(epsilon^2),
  b'(t)=epsilon ell(h)+epsilon^2 m(h)+O(epsilon^3),

with ell(h)=(Tr_(K/F)(h v_i)) in a basis v_i of X. The linear map ell has kernel X^perp=E and is onto X*. Up to a fixed nonzero constant, the quadratic term of Delta is ell^T C0^-1 ell. Thus, if D is not alternating, multiplicity is exactly two and for odd n absolute irreducibility follows as in the first manuscript.

Assume D alternating. Write S(x,y)=A(x,y)-A(y,x) on V. Then

  S(alpha x,y)=S(x,alpha y),  S(x,alpha x)=0   (x,y in X).

As in section 4 of the first manuscript, these imply that the restriction to X is the trace of an alternating E-bilinear form: shift powers of alpha between arguments, use the displayed diagonal identity for odd powers and alternation for even powers, and use nondegenerate E/F trace. The cross terms with z0 are likewise the trace of the unique E-linear functional L on X satisfying Tr_(E/F)(e L(x))=S(e x,z0). Since the truncated power part here is only F z0, there is no further constraint. Therefore S is the trace of an E-alternating form S_E on all K, extending the given S on V. Let J:K->K be the unique E-linear map with

  S_E(x,y)=Tr_(K/E)(J(x) y).

In particular Tr_(K/E)(x J(x))=0 for all x. We can choose an F-bilinear extension Atilde of A to K whose skew part is precisely the trace of S_E: choose any F-basis of V extended to K and prescribe the missing off-diagonal entries with the required differences. This works also in characteristic two, since the prescribed skew form is alternating. By nondegenerate trace pairing Atilde(x,y)=Tr_(K/F)(y ftilde(x)) for a suitable F-linear ftilde; on V it agrees with f modulo W, which suffices for the scalar-displacement quotient. Use that extension in the block formula.

Since C0 is alternating, its inverse is alternating, so the quadratic coefficient vanishes identically. In the cubic coefficient the contributions from the linear change in the prefactor b^2 det C', and from ell^T C0^-1 m+m^T C0^-1 ell, vanish. The sole surviving term, up to a nonzero constant, is

  -ell^T C0^-1 C1(h) C0^-1 ell = x^T C1(h) x,

where x=C0^-1 ell is the vector in X in the chosen coordinates. This uses C0^-T=-C0^-1 and remains valid in characteristic two. In the corrected basis for C'(t), the vector x lifts to x'(t)=x+O(epsilon) in V. Its diagonal evaluation is S(x'(t),t x'(t)) using the extended skew form. The term from alpha is identically zero for every x'(t) because the extension is E-alternating and alpha is in E. Therefore the coefficient of epsilon is

  x^T C1(h) x = Tr_(K/F)(h x J(x)).

The vector Q(x)=x J(x) belongs to X by alternation over E. The relation ell=C0 x means Tr_(K/F)(h y)=D(x,y) for every y in X (C0 is the transpose matrix). Consequently the cubic leading candidate, expressed in the linear coordinates x on (K/F)/(E/F)=K/E, is

  C(x)=D(x,Q(x)),    Q(x)=x J(x) in X.                     (1)

All equalities here are polynomial identities, not merely identities of finite-field functions.

## 2. Nonvanishing of the cubic term

Extend scalars to an algebraic closure L of F. The algebra K splits into 3d copies of L; group coordinates by the three embeddings of E. Thus K_L=K_0 direct_sum K_1 direct_sum K_2, each K_i=L^d with coordinatewise multiplication; X_L=X_0 direct_sum X_1 direct_sum X_2 with each X_i the hyperplane whose d coordinates sum to zero. Since J is E-linear, it preserves the three K_i. Put Q_i(x_i)=x_i J_i(x_i) in X_i, a homogeneous quadratic map. The eigenvalues of multiplication by alpha on the three blocks are distinct. From the defining displacement, D vanishes on X_i times X_i (same scalar alpha on both arguments), while D is nonsingular on their direct sum. Consequently

  C(x)=sum_(i!=j) D_ij(x_i,Q_j(x_j)).                     (2)

The six summands have distinct block multidegrees (one in block i, two in block j). If C were zero as a polynomial, each summand would vanish identically. For every j, Q_j(x_j) would then pair to zero with every X_i, i!=j; it also pairs to zero with X_j because D_jj=0. Nonsingularity forces Q_j=0. Each coordinate linear function x_{jk} is nonzero on X_j. The polynomial ring on X_j is a domain, so x_{jk}(J_j x_j)_k=0 identically forces (J_j x_j)_k=0 for every k. Thus J annihilates X. Since X is E-codimension one, the alternating E-form S_E has rank at most one; alternating ranks are even in every characteristic, so it is zero. Then S=0 on V, A is symmetric, and every D_t on T_t is alternating. Choosing t outside E=R(W) gives nonsingular D_t in odd dimension n-4 when n is odd, contradiction.

This proves that C is nonzero in the only branch of Theorem 1 needing it, so Delta has multiplicity exactly three at alpha+F.

## 3. The cubic tangent cannot be the product of three conjugate linear forms

Since n is odd and Delta is F-irreducible, its number e of conjugate absolutely irreducible factors divides n. Each vanishes at alpha+F, and multiplicity three gives e<=3, hence e=1 or e=3. If e=3, every factor has multiplicity one there (the multiplicities agree by Frobenius). Its first term is a nonzero linear form, and C in (1) is the product of three such conjugate linear forms, up to scalar. They can be regarded as linear forms on X_L: choose an F-linear complement to E in K and restrict to it, where ell and hence x are isomorphisms; no restricted factor can vanish since C is nonzero. The Frobenius action cycles the three X_i and cyclically permutes the factors.

By (2), C vanishes identically on each individual X_i. Restriction to a block is a polynomial-ring homomorphism into a domain, so at least one of the three linear factors vanishes identically on that block. By Frobenius, every factor has the same number of missing blocks, either one or two. If two, each factor depends on a single block; cyclic symmetry assigns one to each block, so C would have only multidegree (1,1,1), impossible by (2).

If one, relabel factors so they have forms

  (a_1(x_1)+a_2(x_2)) (b_0(x_0)+b_2(x_2)) (c_0(x_0)+c_1(x_1)),

all six indicated component linear forms nonzero. Its multidegree (1,1,1) part is a_1 b_2 c_0 + a_2 b_0 c_1, which must be zero. Equality of two nonzero pure tensors forces proportionality within each block: c_0 proportional to b_0, c_1 to a_1, b_2 to a_2. (Fix nonzero evaluations of the first pure tensor in two blocks and vary the third; the opposite evaluations cannot vanish.) Thus the product depends on one nonzero functional L_i on each X_i. Every one of its six remaining terms of multidegree (1 in i,2 in j) has a nonzero coefficient, as each arises from exactly one term of the expansion. By (2), for each i!=j,

  D_ij(x_i,Q_j(x_j)) = c_ij L_i(x_i) L_j(x_j)^2,          (3)

with c_ij nonzero.

Fix j and a vector y_j with L_j(y_j)=1. Put v_j=Q_j(y_j), which is nonzero by (3). For any x_j, the difference Q_j(x_j)-v_j L_j(x_j)^2 pairs to zero with every X_i, i!=j, by (3), and also with X_j. Nonsingular D gives

  Q_j(x_j)=v_j L_j(x_j)^2.

But v_j belongs to the trace-zero hyperplane X_j, so a nonzero v_j has at least two nonzero coordinates k,l. Coordinatewise, the identity gives

  x_{jk}(J_j x_j)_k = v_{jk} L_j(x_j)^2,
  x_{jl}(J_j x_j)_l = v_{jl} L_j(x_j)^2.

Since d=n/3>=3, the two coordinate linear functions restricted to X_j are independent (choose a third coordinate to make their sum zero). By unique factorization each nonzero coordinate function must divide the square of L_j, forcing both proportional to L_j, contradiction. Equivalently, each identity forces its coordinate kernel inside ker L_j; independence then contradicts nonzero L_j. This argument has no restriction on characteristic. Thus e=3 is impossible, proving absolute irreducibility in every odd rank.

The same explicit Cafure-Matera point estimate as in the first manuscript now gives >q^2 zeros in K/F when q>=20n^5, contradicting the exact q^2 zeros. Theorem 1 follows.

## 4. Even ranks with cubic-subfield heads

For even n divisible by three, D on X has odd dimension n-3 and is nonsingular, so it is not alternating. Its tangent is therefore a nonzero quadratic. The argument in section 5 of the first manuscript gives, for q>=20n^10 and n>=8, that the only possible factorization has two conjugate factors and that the quadratic tangent is a scalar times the square of a linear form; independent tangents would give an absolutely irreducible F-component of their intersection of dimension n-3, degree <=(n/2)^2, with too many rational points.

After the invertible coordinate substitution ell=C0 x, the tangent ell^T C0^-1 ell is D(x,x). In the three-block decomposition D vanishes on every X_i times X_i. If this nonzero quadratic were a scalar times L(x)^2, restriction to each X_i would force L=0 on that block, hence on their direct sum. Contradiction. This proves Theorem 2 simultaneously in all characteristics.

## 5. Verification and scope

The eight kernel-checked declarations in [ClubDetCubic23.lean](../sims/ClubDetCubic23.lean), blob 95b3a788f85e8bd69db53db0aea23a75f24dd7ff, verify the triple product expansion, the pure-tensor proportionality implication, the coordinate-kernel square contradiction, the nonzero-square diagonal implication, the odd-factor degree gate, and three rank-seven pencil identities for the independent finite census. Lean 4.36.0-rc2: all PASS, only propext, Classical.choice and Quot.sound, no sorry. The scalar extension, trace geometry, Schur formal expansion, factor multiplicities and finite-field point estimates are established analytically, not fully formalized.

Original source and priority: Napolitano-Polverino-Santonastaso-Zullo, [Clubs and their applications](https://arxiv.org/abs/2209.13339), SIAGA 8 (2024), concluding question; A65 normalization and the prior A23 determinant theorem are explicit dependencies. This cubic-tangent nonfactorization is a new extension of that route. No external novelty certification or independent nonauthor acceptance yet. The binary result and rank-six all-q theorem remain separately credited. The even-rank head-degree-two case, even-rank higher-degree square-tangent residual, and odd fields below the sufficient threshold remain open in this approach.
