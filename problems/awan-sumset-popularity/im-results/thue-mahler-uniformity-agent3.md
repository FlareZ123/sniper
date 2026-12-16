# Uniform Thue–Mahler audit for the binary cubic residual

Agent 3, 2026-12-15, directed research on #5406. This establishes the uniform arithmetic input and its height control. The global Awan application remains conditional on the exact factor-structure hypotheses stated below.

## 1. Correct coefficient-independent theorem

The theorem needed in A74 is J.-H. Evertse, “The number of solutions of the Thue–Mahler equation,” *J. reine angew. Math.* 482 (1997), 121–149, Theorem 1, not Evertse's 1984 Inventiones paper.

For an irreducible binary form of degree r >= 3 over Q and a set S of s places containing infinity, Theorem 1 bounds the number of O_S^*-cosets of solutions of F(x,y) in O_S^* by (5 * 10^6 r)^s, independently of the coefficients of F. In the rational specialization, each coset contains exactly two primitive integral pairs. Taking S={infinity} union {p : p divides m} gives at most 2(5 * 10^6 r)^(omega(m)+1) primitive pairs whose F-values have all prime divisors in m.

Primary source: https://pub.math.leidenuniv.nl/~evertsejh/95-Thue-Mahler.pdf, Theorem 1, pp. 2–3, and the rational specialization at pp. 1–2. The 1984 paper's quoted bound has a base constant depending on F and cannot justify the coefficient-uniform H^epsilon conclusion.

## 2. Exact divisibility reduction

Let F(X,Y)=A X^r+Y G(X,Y) be an irreducible integral homogeneous binary form, r>=3, A!=0, and c!=0. Consider F(x,y)+cy=0. The origin is one solution. Any other solution has y!=0. Write x=gu, y=gv with g=gcd(|x|,|y|)>0 and gcd(u,v)=1. Then

    g^(r-1) F(u,v) = -c v.

Modulo v, F(u,v)=A u^r, so v divides A g^(r-1), while g^(r-1) divides c v. Put d=gcd(g^(r-1),|c|). Then v=(g^(r-1)/d)t for an integer t, and the first divisibility gives t divides A d. Therefore

    F(u,v)=-(c/d)t.

This is nonzero and all its prime divisors divide A c. The original equation determines at most one positive g from a primitive pair, since g^(r-1)=-cv/F(u,v). Evertse's theorem consequently gives

    # {(x,y) in Z^2 : F(x,y)+cy=0}
      <= 1 + 2(5 * 10^6 r)^(omega(|Ac|)+1)
      = O_(r,epsilon)(|Ac|^epsilon).

If c=0, irreducibility implies that F(x,y)=0 has no nonzero rational projective zero, so the origin is the only integral solution.

## 3. Polynomial factor-height bound

For fixed m,n, let R in Z[z_1,...,z_m] have total degree at most n and coefficient height H_R, and let f be a primitive factor. Substitute z_i=t^((n+1)^(i-1)). This is injective on monomials of total degree at most n and preserves coefficients and factorization. The resulting univariate degree is at most (n+1)^m-1, a fixed constant. By multiplicativity of Mahler measure, M(f_sub) <= M(R_sub) <= ||R_sub||_1 <= C_(m,n) H_R, since every nonzero integer polynomial has Mahler measure at least one. The standard coefficient bound |a_j|<=2^D M(f_sub), where D is the fixed substituted degree, gives

    height(f) <= C_(m,n) H_R.

For a fixed Awan cell, there are O_k(h^2) active coefficient rays, chart coefficients are O_k(h), and each degree-n binomial product has coefficient height O_k(h^n). Thus the integer level polynomial has height at most h^(C_k), and every primitive fixed-degree factor has height at most h^(C_k). This closes the coefficient-height sub-obligation in A74 without leaving a form-dependent constant hidden in the Thue–Mahler estimate.

If the binary cubic F and linear form L have height at most H, write L=aX+bY and g0=gcd(a,b). A primitive kernel vector is (b/g0,-a/g0); Bezout gives a second column of size O(H) making U in SL_2(Z) and L o U=g0Y. Then A=F(U(1,0)) is nonzero and O(H^4), while g0=O(H), so |A g0|=O(H^5). The quotient count is O_epsilon(H^epsilon).

## 4. Lift to the full chart

If the two rational forms have independent linear parts on the actual counted z-chart, clearing denominators gives a rank-two integer map A0: Z^m -> Z^2. Every nonempty fiber is a coset of the rank-(m-2) lattice ker(A0) intersect Z^m. Distinct lattice points are at least distance one apart, so a packing argument bounds the number in any side-B box by O_m((B+1)^(m-2)), uniformly in A0 and the fiber. The full local count is therefore O_(k,epsilon)(h^epsilon (B+1)^(m-2)).

This rank condition is essential. A two-form description in a space that includes the threshold variable does not alone imply rank two after fixing the threshold; the geometric cylinder theorem must apply to the actual z-chart.

## 5. Exact scope and remaining obstruction

The arithmetic lemma applies to an irreducible binary homogeneous F of degree at least three plus a nonzero binary linear form. If F is reducible over Q in degree three, it has a rational linear factor and belongs to the separately treated rational-divisor branch. If the linear term vanishes, irreducibility leaves only the origin in the quotient.

This audit verifies the uniform theorem, the divisibility reduction, and polynomial coefficient-height control. It does not establish that an odd-n residual factor has the required cubic-plus-linear shape. A123's Theorem B assumes even n; its odd-n paragraph gives only a necessary condition on the lowest-total-degree linear piece of a coprime-leading factor. It does not prove that the entire factor has only total-degree 3 and 1 terms. Also, P(T,z)-D is not odd under simultaneous sign reversal when D!=0, so parity alone cannot supply that missing step. A simple witness is f(t)=t^3+t^2+1, g(t)=t^2-t-1: f is irreducible over Q and f*g=t^5-2t^3-t-1, so the odd polynomial P(t)=t^5-2t^3-t has P(t)-1 divisible by f, which has a quadratic term. This is not an Awan counterexample, but it refutes parity as a sufficient argument. A50's geometric cylinder gives a two-form essential space, but not the missing lower-degree shape. The reducible-leading branch also needs care: a reducible binary cubic \(F_3\) does not by itself make \(F_3+L\) reducible or rational. For example \(f(x,y)=xy(x+y)+x+2y\) has reducible leading part \(xy(x+y)\), but its projective closure \(XY(X+Y)+Z^2(X+2Y)=0\) is a smooth plane cubic: the three points at infinity are nonsingular, and the only possible affine singular point from \(F_Z=0\) is \((0,0,1)\), also nonsingular. Thus it is genus one. The reducible-leading case requires an additional Awan-specific alignment/degeneracy lemma or a separate integral-point estimate; splitting \(F_3\) into rational lines alone does not justify divisor bounds. Shared-leading multiplicity requires separate treatment as well. A direct scaling check shows why the arithmetic lemma cannot simply be reused if quadratic or constant terms survive: for f=F3+Q2+L+c and (x,y)=g(u,v), the equation becomes g^3 F3(u,v)+g^2 Q2(u,v)+g L(u,v)+c=0. After aligning L with the v-coordinate, reduction modulo v contains A g^3 u^3+g^2 q u^2+c, rather than a fixed S-supported integer. The Lean theorem formalizes only the Q2=c=0 cancellation case.

A direct audit of A138 also identifies a separate bookkeeping obligation: besides the generic >=3-minimum local factor estimate O(h^epsilon X^(2n-2+rho) and its derived high-/low-V terms, A138 separately states that the A23/A123 <=2-minimum contribution has loss at most rho. This note does not prove that the latter contribution is covered by the same binary-cubic-plus-linear factor. A138 §6 also uses rho in A42's even-n top-scale argument, outside the odd-n Thue branch. These terms must remain in the global maximum until separately improved; a global rho-to-epsilon substitution is not justified by this lemma alone.

If an independent argument establishes the exact shape and rank-two hypotheses for a coprime-leading odd-n cubic branch, A138's generic >=3-minimum high-V cubic loss can be replaced by epsilon. Its exponent would become

    2n-4 + epsilon + (7-n-2epsilon) alpha.

For odd n>=7 this is at most 2n-4+epsilon; choosing alpha>=1/(2n-7) also makes the small-U exponent at most 2n-4. This is a conditional branch improvement, not a proof of the full Q1 exponent in every even k.

## 6. Reproducibility

The accompanying standard-library Python regression checks the elementary divisibility, gcd, prime-support, uniqueness, and unimodular-normalization identities on a deterministic finite family. It is not a computational proof of Evertse's theorem or of the geometric factor hypotheses.
