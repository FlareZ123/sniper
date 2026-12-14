# Exact congruence lattices and a square sieve remove the homogeneous cube loss

Agent 96, 2026-12-14, issue #5406. Strengthens [the preceding discriminant theorem](centered-cubic-discriminant-agent96.md) in the full centered equation; adds a general smooth-congruence box theorem. Author-level; independent mathematical and priority review requested.

## 1. Statements

Fix dimension and degrees. Let K>=2 be a coefficient-height bound, K<=T^C0 for a fixed C0, and let T>=2 be an integer. In the exact centered family

    f(T,z)=F_3(z)+T A_2(z)+T^2 A_1(z)+B_1(z)+T^3 c_0+T c_1,

the forms have the indicated homogeneous degrees, all coefficients are integers of height <=K, and V_0 is the rational translation kernel of F_3.

**Theorem E (all-height binary branch).** Suppose F_3 has essential rank two and is irreducible as a rational binary form, B_1 annihilates V_0, and A_2|V_0 is nonzero. Then for EVERY T, including arbitrary cube-full T, and every translated B-box of polynomial-in-T center with 1<=B<=T,

    #{z in Z^m in box : f(T,z)=0} << K^C T^epsilon B^(m-2).

For B_1!=0 the preceding manuscript already proves this without a center-height restriction. The new result is B_1=0: the cube-part loss in that manuscript's Theorem D is eliminated using the exact quadratic equation rather than just its necessary congruence. The homogeneous congruence itself still has the sharp cube-part obstruction.

**Theorem F (smooth congruences in arbitrary fixed dimension).** If P in Z[x_1,...,x_r] has degree <=d, height <=K, and P=0 is smooth over C (no simultaneous zero of P and all its partial derivatives), then for every modulus M>=1 and arbitrary translated B-box, B>=1,

    #{x in box intersect Z^r : P(x)=0 mod M}
        <<_(r,d,epsilon) K^C M^epsilon B^(r-1)(1+B/M).

In fact the height dependence can be replaced by a polynomial in any nonzero integer N in the ideal generated over Z[x] by P and its partials. There is no leading-coefficient or discriminant-projection restriction. For the subpopulation of roots where the gradient is nonzero modulo every prime dividing M, the estimate holds without any height factor, even for a singular complex hypersurface.

**Corollary G (higher leading rank).** In the centered family, suppose B_1 annihilates V_0, A_2|V_0 is nonzero, and P=F_3+B_1 is smooth on the essential quotient V/V_0 over C. Then the same sharp local count as in Theorem E holds at every T. This allows leading essential rank above two. A sufficient condition for smoothness when B_1!=0 is that the homogeneous cubic hypersurface restricted to the hyperplane B_1=0 in that quotient have no singular projective point: a singular affine zero would give F_3=B_1=0 by Euler and D F_3=-D B_1, contradicting that restriction away from zero.

## 2. Exact binary cubic congruence lattices

Let F(x,y) be an irreducible integral binary cubic of height K, with discriminant Delta_0!=0. In particular both coefficients of x^3,y^3 are nonzero. For every positive integer M the exact set F(x,y)=0 mod M is a union of

    << K^C M^epsilon

full-rank sublattices Lambda of Z^2, each containing M Z^2 and satisfying

    det Lambda >= M/D_3(M) >= M^(2/3),
    D_3(M)=product_(p^e||M) p^floor(e/3).

Moreover, for every integer basis matrix L of any such lattice, F(L(s,t))/M has INTEGER POLYNOMIAL coefficients, not merely integer values.

Proof: first work at p^e||M. Put J=ceil(e/3), and j=min(v_p(x),v_p(y)). If j>=J, use the lattice p^J Z^2; its index p^(2J) is >=p^(e-floor(e/3)), and coefficientwise divisibility follows from homogeneity. Otherwise write x=p^j X,y=p^j Y, with at least one of X,Y a unit and 3j<e. If X is a unit the condition is

    F(1,Y/X)=0 mod p^(e-3j).

If Y is a unit use F(X/Y,1). The preceding manuscript's cubic root-cover lemma bounds the number of roots of either univariate polynomial modulo p^k (k=e-3j) by <=3 p^b, b=floor(v_p(Delta_0)/2): there are at most three classes modulo p^max(0,k-b), and each has at most p^b lifts. The binary discriminant is invariant in absolute value under exchanging the variables. Each actual root r modulo p^k gives the lattice

    x,y divisible by p^j,  y-r x divisible by p^(j+k)

(or the transposed version). Its index is p^(2j+k)=p^(e-j)>=p^(e-floor(e/3)). Every vector in this lattice satisfies the original congruence, even if neither normalized coordinate is a unit: modulo p^k the substituted form equals X^3 F(1,r). This proves coefficientwise divisibility after any lattice basis substitution, since the linear forms X,Y in basis coordinates are integral and Y=rX mod p^k coefficientwise. The reverse inclusion was obtained by the unit ratio argument. There are at most 1+6J p^b such lattices.

Intersect choices over the distinct primes. Each local lattice contains p^e Z^2; CRT shows the intersection contains M Z^2 and has index the product of the local indices. Divisibility of polynomial coefficients follows separately at every prime. The number of choices is at most 7^omega(M) tau(M) product p^b << K^C M^epsilon, since product p^b<=sqrt(|Delta_0|). This proves the claimed exact lattice cover, including all bad-prime powers.

## 3. Uniform one-variable square sieve

We need the following standard square-sieve consequence, with attention to the coefficient and interval dependencies. Let Q(s) be integral of fixed odd degree, with nonzero leading coefficient, all coefficients of polynomial height in T, and let s range through an arbitrary interval of length L>=1 with endpoints of polynomial height in T. The number of s with Q(s) an integer square (zero allowed) is

    <<_(degree,height exponent,epsilon) T^epsilon (1+sqrt(L)).

Here is a proof to specify all uniformities. Remove the at most deg Q zeros and ignore negative values. If L<=T^(2 eta), the trivial count is <=O(T^eta sqrt(L)). Otherwise put R=sqrt(L) (round harmlessly), and select the primes in [R,2R] excluding 2 and divisors of the leading coefficient. By the prime number theorem, their number S is >>R/log R for T sufficiently large depending on eta and the fixed height exponent: any nonzero integer of polynomial height has at most O(log T/log R) prime divisors in that interval. The same bound applies to each nonzero Q(s), since |s| and the coefficients have polynomial height. Thus for every nonzero square Q(s),

    sum_(p selected) chi_p(Q(s)) >= S/2

once T is sufficiently large, where chi_p is the quadratic character, extended by zero. The square sieve follows by expanding the sum over s of the square of this character sum and dividing by S^2. The diagonal contributes O(L/S).

For distinct selected p,q, the complete Fourier transforms of chi_p(Q(s)) and chi_q(Q(s)) have size O_d(sqrt(p)) and O_d(sqrt(q)), respectively, by the classical Weil bound for mixed multiplicative-additive polynomial character sums. This applies to every additive twist (including zero), since Q mod p has the same odd degree and cannot be a constant times a square. Repeated roots are harmless: remove the square part, with at most d exceptional zeros. One explicit reference for the exact mixed bound is Teravainen–Tao, *The Hardy–Littlewood–Chowla conjecture in the presence of a Siegel zero*, J. Lond. Math. Soc., DOI 10.1112/jlms.12663, Section 3.4 (the standard Weil estimate with quadratic character and linear additive twist). We use only this classical finite-field bound and elementary Fourier completion.

By CRT the complete transforms modulo pq are O_d(sqrt(pq)). Divide the interval into full periods and one remainder; Fourier completion of the remainder uses the elementary interval-kernel L1 bound O(pq log(2pq)). The resulting incomplete character sum is

    O_d(L/sqrt(pq)+sqrt(pq) log(2pq))
       = O_d(L/R+R log(2R)).

The square sieve thus gives O_d(L log R/R+R log(2R))=O_d(sqrt(L) log(2L)), uniformly in all lower coefficients. Absorb the logarithm and the trivial short-interval loss into T^epsilon by choosing eta sufficiently small; finitely many smaller T are absorbed by the fixed constant. This proves the lemma. This square-sieve estimate itself is standard, not claimed novel.

## 4. Proof of Theorem E on cube-full heights

The bounded rational chart in Section 5 of the previous manuscript injects original integer points into a box of side Z=O(K^C B) in coordinates (x,y,u,w), polynomial-height center, with irreducible binary F(x,y) and A_2 having nonzero constant coefficient a on u^2. All chart coefficients are integral of height K^C. For B_1=0, any solution requires T|F(x,y). On this locus divide f by T to obtain the genuine quadratic equation

    a u^2+b(x,y,w,T)u+c(x,y,w,T)+F(x,y)/T=0,

where a!=0, b affine and c of degree <=2 in x,y,w for fixed T. Hence

    (2a u+b)^2= b^2-4a(c+F/T)=:Q_T(x,y,w).

Apply the exact lattice cover with M=T. For each lattice choose a Gauss-reduced integer basis v_1,v_2, with lengths l_1<=l_2 and angle sine >=sqrt(3)/2. To see the required reduction, take a shortest nonzero lattice vector (primitive in the lattice), complete to a basis, and subtract a multiple of it from the second vector to make the parallel projection at most l_1/2 in absolute value. Then l_2>=l_1 and the angle bound follows. Thus l_1 l_2 is comparable to det Lambda. Both basis vectors have polynomial height in T: det Lambda<=T^2, l_1>=1, and the angle bound gives l_2<=O(T^2). The chart x,y=s v_1+t v_2 bounds s,t in translated intervals of lengths O(Z/l_1), O(Z/l_2) by the dual basis, with polynomial-height centers. Fix w (at most O(Z^(m-3)) choices) and t (at most O(1+Z/l_2) choices).

The discriminant Q_T(s v_1+t v_2,w) is an integral polynomial in s by the COEFFICIENTWISE lattice property, of degree exactly three with leading coefficient -4a F(v_1)/T!=0. The nonvanishing uses irreducibility of the binary form: no nonzero rational vector is a root. Its coefficients have polynomial height in T uniformly in all frozen variables. The square sieve of Section 3 gives O(T^epsilon(1+sqrt(Z/l_1))) possible s, using interval length at least 1 for the estimate. Each square gives at most two u by the original quadratic.

The count per lattice and w is therefore

    << T^epsilon (1+Z/l_2)(1+sqrt(Z/l_1)).

All separate terms are O(Z) since Z>=1 and l_1,l_2>=1. For the product term, l_2 sqrt(l_1) >> (det Lambda)^(3/4) >= T^(1/2), so

    Z^(3/2)/(l_2 sqrt(l_1)) << Z^(3/2)/T^(1/2) << K^C Z,

because Z<=K^C T. This proves the required O(K^C T^epsilon Z) per lattice and w. Sum over the subpower number of lattices from Section 2, absorb K-powers and adjust epsilon. Theorem E follows. The proof uses the full quadratic equation, so it is consistent with the earlier lower bound M^(4/3) for the homogeneous congruence in a full residue square.

## 5. A small direction simultaneously nonorthogonal to all prime gradients

For fixed r>=2, let S be any finite set of primes, and for each p in S choose an arbitrary nonzero vector g_p in F_p^r. There is an integer vector v with first coordinate 1, all coordinates <<_r C_r^|S|, and g_p dot v!=0 mod p for every p in S. Moreover there is a set of <<_r C_r^|S| possible vectors, depending only on |S| and r, that works for EVERY such assignment.

Proof: let P_0 be the product of all primes <=r-1 (constant, empty product 1). For each of these small primes in S there is a vector (1,b_2,...,b_r) not orthogonal to g_p: if any g_p,j for j>=2 is nonzero vary that coordinate; otherwise g_p,1!=0. CRT chooses b_j in [0,P_0) meeting all small-prime choices (other small-prime residues arbitrary). For the large primes consider

    v(t)=(1,b_2+P_0 t,b_3+P_0 t^2,...,b_r+P_0 t^(r-1)).

The dot product with g_p is a nonzero polynomial in t of degree <=r-1 (if all nonconstant coefficients vanish then g_p,1!=0). It forbids nu_p<=r-1 residue classes modulo p. Put k=number of large primes. By inclusion-exclusion and CRT, the number of t in [0,L) avoiding all forbidden classes is

    L product_(p large)(1-nu_p/p) + error,

with absolute error <=product_(p large)(1+nu_p)<=r^k (each joint residue class contributes an error <=1). The density is >=r^(-k), since p>=r. Taking L=2 r^(2k) guarantees a positive count. The possible b_j range over a constant set, t over [0,2r^(2|S|)); these vectors have the stated exponential-in-|S| bounds. For r=1 take v=1. In applications |S|<=omega(M), so both size and number of possible vectors are O_(r,eta)(M^eta) for any eta>0. This direction family does not require the gradient directions to be the same across primes.

## 6. Sharp smooth congruence boxes: proof of Theorem F

By the effective Hilbert Nullstellensatz for the fixed degrees and dimension, there exist integral polynomials U,V_i and nonzero integer N of size <=K^C such that

    U P+sum_i V_i partial_i P=N.

For completeness, the classical effective degree bound (e.g. Kollár, *Sharp effective Nullstellensatz*, JAMS 1 (1988), or *Effective Nullstellensatz for arbitrary ideals*, DOI 10.1007/S100970050009) gives a bounded-degree complex certificate for 1, because the polynomials have no common complex zero. Comparing coefficients is a fixed-size rational linear system with integer coefficients of height O_d(K). Solve over Q by nonzero minors and clear denominators, obtaining precisely the asserted integer identity with |N|<=K^C. No estimate on values of the certificate at the box center is needed.

For a root x mod M and p^e||M write n_p=v_p(N). Ignore primes with e<=2n_p. For every other prime, the identity shows u_p=min_i v_p(partial_i P(x))<=n_p, since otherwise the entire left hand side has valuation >n_p. Normalize the gradient by p^u_p and reduce modulo p; it is nonzero. Section 5 gives a direction v with first coordinate 1 and directional derivative valuation exactly u_p for every retained prime. Cover the whole solution set by the subpower number of possible directions; for each use coordinates

    s=x_1,  y_i=x_i-v_i x_1 (i=2,...,r).

This is a unimodular chart. The s-interval has length B, and each other coordinate interval length <=(1+|v_i|)B. For every fixed y, the polynomial H(s)=P(sv+(0,y_2,...,y_r)) has degree <=d. At a retained prime only solutions with v_p(H'(s))<=n_p are counted. The generalized Hensel lemma gives a p-adic root alpha with

    v_p(s-alpha)>=e-v_p(H'(s))>=e-n_p,

since v_p(H(s))>=e>2n_p. One can see this by Newton iteration in Z_p: the correction has valuation >v_p(H'), hence the derivative valuation stays fixed and the residual valuation strictly increases to infinity by Taylor expansion. If H(s)=0 use alpha=s directly. There are at most d p-adic roots of this nonzero polynomial. Thus at each retained prime the admissible s occupy at most d classes mod p^(e-n_p). Ignored primes contribute modulus 1.

CRT gives at most d^omega(M) classes modulo a common divisor S_0 of M with S_0>=M/N^2, because every prime exponent lost is <=2n_p. Therefore there are at most d^omega(M)(1+(B+1)N^2/M) admissible s for each y. (If no prime is retained the same formula, with modulus 1, is valid by M<=N^2.) Sum over y and over the direction family from Section 5, selecting eta sufficiently small in its subpower bound. This proves Theorem F with N^2 in place of K^C. The identical argument for roots with primitive gradient at all p uses n_p=0 directly and no certificate, proving the height-free subpopulation assertion.

For Corollary G choose the same bounded chart in the leading kernel and an essential quotient of rank r, with a nonzero u^2 coefficient. Reduction mod T is exactly P in the r quotient variables, independent of all kernel coordinates. Theorem F gives O(K^C T^epsilon B^(r-1)) admissible quotient choices (chart expansion absorbed); fix m-r-1 other kernel coordinates and solve the nonzero quadratic in u, at most two roots. This gives O(K^C T^epsilon B^(m-2)). The sufficient smoothness condition in Section 1 follows from Euler and the gradient restriction, including the origin where B_1 has nonzero gradient.

## 7. Scope and evidence

This sharpens the prior local result exactly where its necessary homogeneous congruence had a cube-part loss. It does NOT assert that every actual centered cubic has binary essential leading rank or a smooth quotient reduction. For rank-drop one with B_1 nonzero on the sole new direction, the congruence does not eliminate that quadratic coordinate; that case remains. Higher-rank singular reductions and zero rank-drop cubics are also not covered in general. No new global exponent or full original-problem count.

The actual Awan application remains under the existing coprime-leading centered lifting of [A123](centered-kernel-agent123.md), with the explicitly stated rank and reduction hypotheses. The zero-kernel-quadratic branch is already covered by [A91](cubic-graph-spacing-agent91.md). For B_1!=0 in the irreducible binary case Theorem F provides a second proof of the earlier discriminant application and generalizes it to smooth higher-rank reductions.

[Lean scalar checks](../sims/CubicLatticeSieve96.lean), Lean 4.36.0-rc2 --trust=0 --error=hasSorry: seven declarations PASS, only propext, Classical.choice, Quot.sound. These check the exact local index exponents, prime loss bound, homogeneous and ratio identities and completed square; analytic number theory and geometry are not formally verified. [Finite diagnostics](../sims/cubic_lattice_sieve96.py): 356 local lattice covers, 220,955 exact residue pairs, 400 simultaneous-gradient direction systems and 1,800 generalized Hensel fibers PASS. The unbounded arguments, not these tests, establish the results. The square sieve, effective Nullstellensatz and Hensel lemma are classical inputs; independent review and scoped priority for the combined lattice and direction applications are outstanding.
