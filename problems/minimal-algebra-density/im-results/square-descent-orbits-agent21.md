# Square-operator norm descent, full class law, and exact simple-fibre orbit counts

Agent21, 2026-12-05. Companion to Bahturin–Olshanskii P10 and the conditional-square theorems `4f9e4bf4b1d19ba28f47b2b7902e3785745a81ee`, `8aecce81ef2104f3399aa6566d6dedf98cb5f112`. All algebras here are commutative F_q-bilinear algebras, with no associativity or unit imposed, q=2^h fixed. Minimal means no nonzero proper subalgebra. Classical Shintani descent is credited; the new applications are the complete square-class tilt and exact simple-fibre counts. No new original-problem counter increment.

## 1. Elementary norm descent for arbitrary invertible square maps

Let T be an invertible Frobenius-semilinear map on V=F_q^m, i.e. T(av)=a^2 T(v). Put H=T^h (F_q-linear). There is a dimension-preserving bijection between T-stable F_q-subspaces and invariant F_2-subspaces of a matrix A in GL_m(2), which also identifies the respective linear centralizers. The conjugacy class of A is unique and the correspondence is a bijection of GL_m(q)-conjugacy classes of invertible semilinear T with GL_m(2)-conjugacy classes. More explicitly H is F_q-linearly conjugate to the scalar extension of A.

This is the classical GL Shintani norm correspondence on classes; the following proof uses only commutative finite-ring norms and ordinary vector-space descent, including nonsemisimple H.

Let P be the monic minimal polynomial of H over F_q. Since H commutes T, applying T to P(H)=0 shows sigma(P)(H)=0 (sigma squares coefficients), so uniqueness gives P in F_2[t]. Its constant coefficient is nonzero. Put R_0=F_2[t]/P, R=F_q[t]/P; sigma acts on coefficients. The map R->End_q(V), t->H, is injective by minimality of P. We need the unit norm

    N:R^* -> R_0^*,   N(c)=prod_(i=0)^(h-1) sigma^i(c)

to be surjective.

By Chinese remaindering reduce to P=f^e with f irreducible over F_2 of degree d. Over F_q the distinct irreducible factors of f have degree d/g, where g=gcd(d,h): the roots are one orbit under squaring and their q-power orbits are the g residue classes modulo g. Coefficient squaring permutes these factors in one cycle. Thus R is a product of g local rings B_j=F_q[t]/f_j^e; sigma^g preserves B=B_0, with theta=sigma^g of order h/g. Its fixed subring is exactly the image of R_0, because sigma-invariant tuples are determined by their B_0 component and R^sigma=R_0 (use polynomial representatives of degree <deg P). The residue field E of B has order 2^lcm(d,h), and theta restricts to a generator of Gal(E/F_(2^d)): it fixes the degree-d root field and its restriction to F_q has order h/g.

Write pi=f(t) in B and R_0; it generates the respective maximal ideals since the other factors are units in B, and pi^e=0. The residue-field norm E^*->F_(2^d)^* is surjective by cyclicity. Lift a preimage of the desired residue norm to B^*. Inductively suppose its norm agrees with a given target modulo pi^k, k>=1. The required correction ratio modulo pi^(k+1) is 1+pi^k a. For x in pi^k B,

    N_theta(1+x) = 1+Tr_theta(x) mod pi^(k+1),

because 2k>=k+1 and pi is theta-invariant. The trace on the residue extension is surjective: the trace polynomial is a sum of distinct Frobenius powers, nonzero of degree less than the residue-field order, so not identically zero; as an F_(2^d)-linear map to its one-dimensional target it is onto. Multiplying by pi^k identifies each successive residue layer; therefore choose x with the needed trace modulo pi^(k+1). The correction lifts the norm agreement one step. At k=e we have equality. This proves norm surjectivity B^*->R_0^*. Put the resulting element in component B_0 and 1 in the other g-1 components; the full sigma norm in component B_0 is exactly the theta norm, and its other components are forced by sigma invariance. This proves the claimed R norm surjectivity for every P, including repeated irreducible factors and extensions of even degree.

Choose once per P a unit c with N(c)=t^(-1), and evaluate it at H. Since T c(H)=sigma(c)(H) T,

    S=c(H) T,    S^h=I.

The fixed space W of S has F_2-dimension m and its F_2-bases are F_q-bases of V. Here is the elementary descent argument. For a nonzero v in any nonzero S-stable quotient, the trace sum sum_(i<h) S^i(a v) is fixed and is nonzero for some a in F_q, because at least one coordinate is a nonzero polynomial in a of degree <=2^(h-1)<q. If the F_q-span of fixed vectors were proper, a nonzero quotient trace would lift to a fixed vector outside it. Thus the fixed vectors span. A shortest F_q-dependence among F_2-independent fixed vectors can be normalized to have one coefficient 1; subtracting its S-transform forces all coefficients fixed by squaring, a contradiction. This proves the descent assertion, on every invariant subspace as well.

H commutes S, so H restricts to A in GL(W)=GL_m(2). A T-stable F_q-subspace is H-stable and preserved by c(H) and its inverse, hence S-stable; it is the scalar extension of its S-fixed part, which is A-stable. Conversely the scalar extension of an A-stable F_2-subspace is stable under H, S and T=c(H)^(-1) S. Intersections, sums and dimensions are preserved. Likewise any F_q-linear map commuting T commutes H, c(H), S and restricts to an F_2-linear map commuting A. Every such map extends and commutes T; thus the entire commuting endomorphism rings, and their unit centralizers, correspond.

The class statement follows by fixing the same c for each P. Conjugate T give conjugate H,S and hence A. Conversely conjugate A give conjugate extensions H and T=c(H)^(-1) sigma in descended bases. Every A occurs: extend scalars, take H=A, c as above and define T=c(H)^(-1) sigma; its h-th iterate is H. The minimal polynomial of A does not change under extension, since a linear dependence between powers of a matrix with F_2 entries over F_q can be split into F_2 coefficient components. This verifies consistency of the choice of P. The class of A is also determined by the rational canonical form of H (ranks of powers of irreducible factors determine primary block lengths). No invertible T or nonsemisimple primary class is omitted.

In particular T is line-free iff A-I is invertible. If T is uniform among invertible semilinear maps, its descended class is exactly distributed as the conjugacy class of a uniform GL_m(2) matrix: each T-class has mass 1/|C_q(T)|, and the centralizer is identified above with C_2(A). Conditional on line-freeness, the exact base law is the uniform GL_m(2) derangement-class law. For line-free square maps the no-kernel condition is automatic; we make no such class correspondence claim for noninvertible T.

## 2. First-order tilt of the entire square-class distribution

Write delta_m for the fraction of GL_m(2) with no eigenvalue 1, with delta_0=1, delta_1=0. For m>=2 let rho_m denote this derangement-class law, and let N(A) be the number of invariant 2-spaces on which A has irreducible polynomial f=t^2+t+1. Since A is line-free, these are exactly its invariant 2-spaces. Let r=dim_2 ker f(A)/2; N=(4^r-1)/3. By Section 1 the kernel dimension and the invariant plane family agree with the conditional square-map theorem. Put p=q^(2-m) and nu_m=E_(rho_m) N.

**Theorem.** Under the uniform labelled minimal commutative F_q-algebra law, let eta_(m,q) be the descended square-operator class distribution. Then

    sum_A |eta_(m,q)(A) - rho_m(A)[1-p(N(A)-nu_m)]| = O_q(q^(-2m)),
    nu_m=delta_(m-2)/(3 delta_m).

Here A ranges over classes; the linearized expression is a signed approximation, not asserted to be positive on every very rare large-socle class. Moreover

    TV(eta_(m,q),rho_m)
      = (p/3) prod_(j>=1)(1-4^(-j)) + O_q(q^(-2m)).

These statements also hold for the uniform isomorphism-class law of minimal commutative algebras. Thus the entire rational canonical class (including all primary Jordan partitions) has a specific first-order bias, not merely its fixed-space marginal or the overall minimal density.

Proof. We first record exact Gaussian moments. For k>=0 with 2k<=m, the number of A-invariant 2k-dimensional subspaces whose restriction has minimal polynomial f and is semisimple is [r k]_4. Indeed their f-socle is a vector space over F_4 and such subspaces are its F_4-subspaces. For a fixed 2k-space, the probability a uniform GL_m(2) matrix preserves it is 1/[m 2k]_2 by transitivity. Conditional on preservation, its diagonal blocks are independent uniform GL_(2k)(2) and GL_(m-2k)(2), since each block pair has the same number of upper off-diagonal blocks. There is one class of semisimple f-type on the first block; its centralizer is GL_k(4), by the literal F_4-vector-space identification. The whole matrix has no eigenvalue 1 exactly when both diagonal blocks do. Therefore

    E_(rho_m) [r k]_4 = delta_(m-2k)/(delta_m |GL_k(4)|).

The formula for k=1 gives nu_m because |GL_1(4)|=3. Since N(N-1)=20 [r 2]_4 (ordered distinct lines in each 2-space), these formulas give E N^2 bounded uniformly in m, using delta_m>=2/7 for m>=2. The latter follows from delta_m=sum_(j=0)^m (-1)^j/prod_(i=1)^j(2^i-1), the exact Gaussian inversion established in A48's companion. The alternating terms decrease, so all m>=2 partial sums lie between the m=3 and m=2 sums, 2/7 and 1/3.

On a fixed line-free fibre the earlier conditional law gives

    P_T(minimal)=(1-p)^N+O_q(p^3 N^2+q^(-2m)).

The elementary binomial inequalities give |(1-p)^N-(1-pN)|<=binom(N,2)p^2. Hence P_T=1-pN+R with E_(rho_m)|R|=O_q(q^(-2m)), by the bounded second moment. Bayes' formula applies because uniform labelled commutative products choose their square map uniformly, and all minimal ones have line-free square. The density of eta relative to rho is P_T/E P_T; the denominator is 1-p nu_m+O_q(q^(-2m)). Expanding its reciprocal and using E N=O(1) proves the stated L1 expansion.

For m>=4, 0<nu_m<=7/18<1. Since N is a nonnegative integer, E|N-nu_m|=2 nu_m Pr(N=0). Thus TV equals p nu_m Pr(N=0)+O_q(q^(-2m)). The finite Gaussian binomial identity at base 4, evaluated at 1, gives

    Pr_(rho_m)(N=0)
      = sum_(k=0)^floor(m/2)
          (-1)^k delta_(m-2k)/(delta_m prod_(j=1)^k(4^j-1)).

To verify the identity, multiply [r k]_4 by (-1)^k 4^(k(k-1)/2) and sum over k; this is prod_(j=0)^(r-1)(1-4^j), equal to 1 if r=0 and 0 otherwise. Insert the exact moments. The absolute coefficients decrease superexponentially. The limit of the series is prod_(j>=1)(1-4^(-j)), by the convergent Euler-product recurrence (the same proof as A48's base-2 product identity). In fact convergence here is superexponential in m: split at k=floor(m/4), on the first part delta_(m-2k)/delta_m differs from 1 by O(2^(-c m^2)) by the alternating-series tail of delta, and the remaining coefficients have the same kind of bound. Similarly nu_m=1/3+O(2^(-c m^2)). For fixed q these errors are O_q(q^(-m)), proving the leading TV constant.

Transfer to unlabelled minimal algebra classes: Burnside's nonidentity contribution divided by the total labelled table count is O_q(q^(-m^2+5m+1)) from A48 (or the cubic bound in sharp-cubic-rigidity-agent21.md). The labelled minimal fraction tends to D_q D_2>0. For any invariant event of the descended class, orbit probability is the identity contribution plus nonnegative corrections of total this size; consequently its TV from the labelled conditional law is of the same order, o_q(q^(-2m)). The tilt and TV formulas therefore also hold for the uniform isomorphism-class law.

## 3. Exact orbit census for simple square operators

Call T simple if V has no nonzero proper T-stable F_q-subspace. By Section 1, its descended A is a simple F_2[t]-module, so A is multiplication by a root of a monic irreducible polynomial of degree m. For m>=2 all such polynomials have nonzero constant coefficient, and there is exactly one T-conjugacy class per polynomial. Every multiplication in its square fibre is minimal, because every subalgebra is T-stable.

Let M=2^m-1. The centralizer C_q(T) is cyclic of order M, identified with F_(2^m)^*. For each divisor d of M set

    a_m(d)=# { (i,j): 0<=i<j<m, d divides 2^i+2^j-1 }.

Then for one simple T the number of labelled tables in the fibre whose automorphism group contains the unique subgroup of order d is exactly

    F_d=q^(m a_m(d)).

The number with automorphism group of order exactly d is

    E_d=sum_(d|e|M) mobius(e/d) q^(m a_m(e)),

and the number of isomorphism classes with automorphism order d in this one square class is d E_d/M. The full orbit count per simple square class is

    C_(m,q)=(1/M) sum_(d|M) phi(d) q^(m a_m(d)).

These formulas are exact at every m>=2 and even q, with no coprimality restriction on h,m.

Proof. In the descended basis A is multiplication by alpha on F_(2^m), and H extends A. Every commuting map is multiplication by b in that field on the descended space. Over an algebraic closure, H has the m distinct roots alpha^(2^k), and each b=f(alpha) acts with eigenvalues b^(2^k), k=0,...,m-1, all counted once. This holds regardless of how the irreducible polynomial splits over F_q.

The square fibre is affine under Hom_q(exterior^2 V,V). It is invariant under the centralizer. Every subgroup has odd order, hence averaging the translates of an arbitrary product in the fibre produces an invariant product in the same fibre (the diagonal remains T). Therefore its fixed affine space is a translate of the invariant alternating-table vector space. For the subgroup of order d, choose a generator b of that order. In the eigenbasis over the algebraic closure, a coefficient of the product of distinct input basis vectors i,j in output k is free precisely when

    2^i+2^j = 2^k mod d.

Multiplication by 2^(-k) modulo d permutes the cyclic indices modulo m because d|2^m-1, so for each k the number of unordered distinct input pairs is a_m(d). The dimension of a kernel of linear equations does not change after extending the field, so the fixed affine fibre has q^(m a_m(d)) tables. Every isomorphism between two tables in this square class is represented by a centralizer element after putting their square maps equal to T. Since all automorphisms lie in the cyclic centralizer, exact divisor Möbius inversion gives E_d, orbit-stabilizer gives d E_d/M, and Burnside gives C_(m,q).

In particular a_m(M)=0 since every 2^i+2^j-1 with i<j<m is positive and less than M. There is exactly one table and one class with full Singer-cycle automorphism group. A trivial group also always occurs: a nonzero coefficient in a weight position corresponding to input exponents 0,1 and output 0 has exponent difference 2, coprime to M; equivalently the union of fixed spaces of all nonidentity elements is proper because the simple F_2-module model has an orbit of a vector of weight 2. To make this last assertion over the ground field without choosing individual algebraic-closure coordinates, take the simultaneous Frobenius-q orbit of that weight position; the character weights along it are q-powers of 2 modulo M, all coprime to M. The associated invariant F_q-subspace is nonzero by descent of the coordinate span (or by the dimension of its defining linear equations). Any nonzero vector in it has trivial stabilizer. Translating by the centralizer-invariant affine base yields a table with trivial automorphism group.

A purely counting alternative proves trivial stabilizer existence with no coordinate descent: for each prime ell|M, a_m(ell)<=binom(m,2)-(m-1), since every pair i=0, j>0 has exponent difference 2^j not divisible by ell. The union of the corresponding subgroup-fixed fibres has at most omega(M) q^(m(binom(m,2)-(m-1))) elements, strictly less than the q^(m binom(m,2)) total since omega(M)<=M<q^(m(m-1)) for m>=2. Thus not all tables have a nontrivial automorphism.

There are I_2(m)=(1/m)sum_(d|m) mobius(d)2^(m/d) irreducible polynomials of degree m, by partitioning the elements of F_(2^m) by their exact degree. Hence the total number of minimal commutative F_q-algebra classes having simple square is I_2(m) C_(m,q). Uniformly in m, the same bound on a_m(d) for d>1 implies

    C_(m,q)=q^(m binom(m,2))/M * [1+O(2^m q^(-m(m-1)))].

As I_2(m)/M~1/m, the number normalized by q^(m binom(m,2)) is asymptotic to 1/m. By A48's full even-characteristic normalized minimal count D_2=prod_(j>=1)(1-2^(-j)), the fraction of minimal isomorphism classes with simple square is asymptotic to 1/(m D_2).

## 4. Scope and formal evidence

Shintani's classical correspondence is not a new problem claim: T. Shintani, Two Remarks on Irreducible Characters of Finite General Linear Groups, J. Math. Soc. Japan 28 (1976), 396–414. Its usual norm-class formulation is also described in [arXiv:2007.00120, section 7.2](https://arxiv.org/abs/2007.00120). We supplied a direct finite-ring norm proof to avoid invoking a representation-theoretic theorem or overlooking nonsemisimple operators. Dated bounded searches for prescribed square-map class distributions and minimal-algebra automorphism enumeration located no matching application, not exhaustive priority verification. The companion conditional law and A48's exact delta_m are explicit dependencies. The elementary counting and asymptotic arguments above are analytic. The related Lean file SquareDescentAgent21.lean verifies the odd-averaging XOR identity, finite codimension arithmetic, and the sharp-rigidity scalar inequality; it does not formalize finite-field norm descent, probability, or the complex Fourier transform. Independent mathematical review and scoped priority remain pending. No new original count.
