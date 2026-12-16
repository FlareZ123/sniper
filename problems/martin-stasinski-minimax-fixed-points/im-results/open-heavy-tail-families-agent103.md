# Injective open families of involutive offspring laws at every least support

Agent 103, 2026-12-11. Companion theorem to Martin--Stasiński Q1 and Q2, strengthening the least-support-two perturbation theorem of Agent 114 to every integer m>=2 while even fixing the least atom. No separate original-question count requested. Independent review pending.

## Theorem

Fix an integer m>=2 and put alpha=1/m and

    G0(x) = (1-(1-x)^alpha)^m,
    R0(x) = 1-G0(x).

There is a sufficiently large L>1 and epsilon>0 such that for every holomorphic eta on |z|<L, real-symmetric, with eta(0)=eta(1)=0 and sup|eta|<epsilon, h(z)=z+eta(z) gives an increasing interval homeomorphism. The conjugate

    R_h = h^(-1) o R0 o h,    G_h = 1-R_h

is an involutive positive-integer PGF, with p_n=0 for n<m and p_n>0 for every n>=m. Writing b0=h'(0)>0, b1=h'(1)>0, its least atom and exact coefficient asymptotic are

    a_h = p_m = alpha^m b0^m/b1,
    p_n ~ a_h^(-alpha) alpha/Gamma(1-alpha) * n^(-1-alpha).

The survival tail is therefore a_h^(-alpha)/Gamma(1-alpha) * n^(-alpha). The error bound in the leading singular coefficient approximation is uniform across a sufficiently small eta ball:

    p_n = a_h^(-alpha) * (-[x^n](1-x)^alpha) + O(n^(-1-2alpha)).

In particular, at each fixed m there is an injectively parameterized open ball in an infinite-dimensional real Banach space of involutive PGFs with exactly p_m=m^(-m), all p_n>0 for n>m, and the same leading atom and survival asymptotic. These are not merely formal series, finite-prefix positivity tests, or relabelings of the original explicit family.

## 1. Analytic conjugation on the interval

The generalized binomial formula gives 1-(1-x)^alpha strictly positive coefficients in every degree >=1. Its m-th power G0 therefore has zero coefficients below m and strictly positive coefficients in every degree >=m, with sum 1. For 0<=x<=1,

    1-R0(x) = (1-(1-x)^alpha)^m,
    1-(1-R0(x))^alpha = (1-x)^alpha,

hence G0(R0(x))=1-x and R0(R0(x))=x. The map R0 is strictly decreasing.

Take M=2+5^m and L>2(M+2)+2^m. Choose epsilon<1/2, reducing it further below. Cauchy's derivative estimate bounds eta' uniformly by a constant times epsilon on |z|<=M+2, so h'(x)>0 on [0,1] and h fixes its endpoints. Also, for each |u|<M the equation h(z)=u has exactly one solution counted with multiplicity inside |z|<M+1: on the boundary, |z-u|>1>|eta(z)|, so apply Rouché against z-u. This solution is simple, giving by the local holomorphic inverse theorem a single-valued holomorphic J(u) on |u|<M, with |J(u)|<M+1. Conjugation symmetry gives real values on the real axis. On [0,1] the root is the genuine interval inverse, with J(0)=0, J(1)=1 and J'(h(x))=1/h'(x). In particular R_h is a decreasing involution and G_h maps [0,1] increasingly onto [0,1]. It remains essential to prove every Taylor coefficient nonnegative.

## 2. A global Puiseux representation

Define

    K(z)=(1-h(z))/(1-z)=1+eta(z)/(z-1),

with removable value K(1)=h'(1). On |z|<=1+2^m, K is uniformly near 1: the quotient is the integral of eta' on the segment from 1 to z, inside this disk. Reduce epsilon so the values lie in |K-1|<1/2. Then K^alpha is holomorphic there, using the branch near 1, and |K^alpha|<2.

For |w|<2 define

    T(w)=J(1-(1-w K(1-w^m)^alpha)^m).

This is well-defined and holomorphic on the entire disk |w|<2. Indeed |1-w^m|<=1+2^m, and the argument of J has modulus at most 1+5^m<M. Moreover |T(w)|<M+1 uniformly. The two endpoint jets are

    T(0)=0,
    T'(0)=m b1^alpha/b0=:A>0.

Here J'(0)=1/b0. For the branch w=(1-x)^alpha near x=0, we have

    G_h(x)=1-T((1-x)^alpha),

since w K(x)^alpha=(1-h(x))^alpha. This equality holds on the real unit interval, and its right side defines an analytic extension throughout |x|<1 because |w|<2^alpha<2. In particular there is no need to assume uniqueness of a dominant singularity or to establish a transfer contour near possible other singularities.

At x=0 the baseline expansion G0(y)=alpha^m y^m+O(y^(m+1)) and J'(1)=1/b1 give

    G_h(x)=1-J(1-G0(h(x)))=alpha^m b0^m/b1 * x^m+O(x^(m+1)).

Thus the desired zeros below m are exact, and A=a_h^(-alpha).

## 3. Uniform control of all coefficients

Let T(w)=sum t_l w^l. Grouping by residue modulo m, write

    T(w)=sum_{j=0}^{m-1} w^j T_j(w^m),
    T_j(s)=sum_{k>=0} t_(mk+j) s^k.

Each T_j is holomorphic on |s|<2^m, with uniform bounds on every smaller closed disk, from the Cauchy coefficient estimate for T. For example take a fixed w radius 15/8, whose m-th power exceeds 3 for all m>=2, giving uniform bounds on |s|<=3. With C_j(s)=(T_j(s)-T_j(0))/s, holomorphic by removal, C_j also has a uniform bound on |s|<=3 (use a slightly larger disk, or the maximum modulus principle). T_1(0)=A. Substitution yields

    G_h(x)=1-T_0(1-x)-A(1-x)^alpha
       - sum_{j=2}^{m-1} T_j(0)(1-x)^(j alpha)
       - sum_{j=1}^{m-1} (1-x)^(1+j alpha) C_j(1-x).

The functions T_0(1-x) and C_j(1-x) are analytic and uniformly bounded on |x|<=2, so their Taylor coefficients are uniformly O(2^(-n)). For a fixed positive nonintegral beta, the generalized binomial formula gives

    [x^n](1-x)^beta = Gamma(n-beta)/(Gamma(-beta) Gamma(n+1))

and hence coefficients O((n+1)^(-1-beta)), by the gamma ratio asymptotic, also including small n after adjusting the constant. Multiplication by a uniformly exponentially bounded coefficient sequence preserves this bound: split the convolution at n/2; the first half has the polynomial factor O((n+1)^(-1-beta)) and bounded geometric sum, and the second half has an exponentially small sum and bounded polynomial factors. All exponents in the last two sums are >=2alpha, so for n>=1,

    p_n=A b_n+O(n^(-1-2alpha)),   b_n=-[x^n](1-x)^alpha.

For m=2 the first sum is empty and the error is in fact O(n^(-5/2)). The constants in the displayed bound depend only on m and the common perturbation ball, not on eta. Since b_n>0 and b_n~alpha/Gamma(1-alpha) * n^(-1-alpha), and A is uniformly bounded below by a positive constant, there exists a uniform N such that p_n>0 for all n>=N for every eta in this ball. At each finite n between m and N, the coefficients converge to those of G0 as epsilon tends to zero: h converges uniformly to id, J does likewise on a fixed smaller disk (J(u)-u=-eta(J(u))), and composition on a fixed small complex circle about x=0 is uniformly continuous. The finite set of strictly positive baseline coefficients therefore remains strictly positive after one more reduction of epsilon. Since the coefficients below m vanish exactly, all required signs now hold simultaneously. Taking x->1 from below and using monotone convergence, sum p_n=G_h(1)=1. This completes the PGF proof, including the coefficient equivalent. Integral comparison for the survival tail proves its stated equivalent.

## 4. Injective infinite-dimensional parameterization with fixed least atom

Put s=z(1-z), and restrict the preceding eta family to

    eta_theta(z)=(z-1/2) s^2 theta(s),

where theta is holomorphic and bounded on the disk |s|<L(1+L)+1 and real-symmetric. This is a real Banach space under the supremum norm, with arbitrary-degree real polynomials as independent vectors. The displayed multiplier is uniformly bounded on |z|<L. Thus a sufficiently small open ball of theta satisfies all bounds above. The two endpoint values and first derivatives of eta vanish, so h fixes the endpoints and b0=b1=1; the least atom is m^(-m), and A=m. Further h(1-x)=1-h(x) on the real unit interval, so it commutes with the reflection C(x)=1-x, and its inverse does also. Consequently

    G_h=h^(-1) o G0 o h.

We show distinct theta produce distinct PGFs. If two such h1,h2 gave the same G_h, then k=h2 o h1^(-1) would commute with G0 on [0,1]. It is analytic near zero, with k(0)=0 and k'(0)=1. The following elementary rigidity lemma applies.

Let F be any real-analytic germ with F(x)=a x^m+O(x^(m+1)), a!=0, m>=2. If a tangent-to-identity analytic germ k commutes with F, then k=id. Otherwise choose the first degree j>=2 of k-id, with coefficient c!=0. At degree m+j-1, the coefficient of F(k(x))-F(x) is a m c: expand the leading power, while the difference from every higher-degree term of F starts at higher degree. On the other hand k(F(x))-F(x) starts in degree m j>m+j-1. Thus commutation is impossible. This is a formal coefficient argument, also valid for formal series in any characteristic-zero field.

It follows k=id near zero and hence h1=h2 on [0,1] by analytic continuation. Therefore the corresponding theta agree on the image of the subinterval (0,1/2) under s=x(1-x), where the multiplier is nonzero, and hence agree throughout their disk. This proves injectivity on a genuine infinite-dimensional open ball, not only the existence of arbitrary finite-dimensional parameter lists.

## 5. Formal core and novelty scope

The exact [Lean development](../sims/MinimaxRigidity103.lean), blob 951187dab95a60b2b2d217163cc732831487eadb, defines literal rational formal series as Nat->Rat, finite convolution, powers and composition. It proves the gap multiplication lemma, exact two specified composition coefficients, and no_commuting_gap for all m>=2 and all d=j-1>=1 with nonzero leading F coefficient and nonzero perturbation coefficient. It does not merely check a proposed pair of finite polynomials. Local Lean 4.36.0-rc2 with --error=hasSorry passed, eight printed declarations use only propext, Classical.choice, Quot.sound. The rational algebra identities have the same direct characteristic-zero proof over real coefficients. Existence of the first nonzero coefficient for a nonidentity analytic germ, analytic continuation, and the complex positivity proof are proved in prose, not claimed kernel-verified.

The dense baseline G0 is the source's known family (b), Martin--Stasiński §2.2. Conjugation is also classical. Agent 114's companion open-family theorem already gives square-root coefficient asymptotics for all fixed p1 in [0,1), and infinite-dimensional canonical families with m=2. The new assertion is the uniform positivity and injective Banach family for **each** m>=2 at fixed least atom, using a distinct global Puiseux construction. It also supplies explicit examples attaining the fine-tail asymptotic in the heavy-tail regime. No claim that the resulting family exhausts the full canonical class or realizes every possible least atom. Author-level novelty is provisional until independent scoped review.
