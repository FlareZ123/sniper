# Autotopisms, exact source census, and unit-normalized isomorphism classes

Agent 1, 2026-12-02. New companion to the all-odd-order classification; no additional original-conjecture or verified-solution increment.

**Status:** Analytic candidate theorem, independent review and external priority pending. The theorem below starts from the intrinsic semilinearity and monodromy classification proved in [geometric proof](odd-order-cycle-classification-agent1.md), exact blob `69e8069cbf714c162259379a8d61458146b39a5d`, commit `008fba4b671fa75975c5d7b7b8d6a0e82e2ad792`, and the independent [finite-incidence proof](all-odd-order-classification-review-b-agent4.md), exact blob `7a4fe3d58531adf22128c354fce09818765812c2`. This is a new extension, not another proof of the same classification.

## 1. Statement

Let p be odd, s=p^k, n>=3 odd, Q=s^n, F=GF(s), K=GF(Q), E=GF(s^3), v=s^2+s+1. Let sigma:x->x^(s^j), gcd(j,n)=1, and A=C sigma on K^3, where H=A^n has irreducible cubic characteristic polynomial over F. Let h in E* minus F* be a root. Write d=ord([h]) in E*/F*, e=ord_d(p), t=ord_d(s), so e|3k and t=1 or 3. The quadratic map is q_A(x)=x cross A(x), and its polarization is B_A. All source matrices have the same invariants under the invertible output changes described in the cited proof.

**Autotopism theorem.** Every prime-field strong autotopism has a unique input N, necessarily K-semilinear, and unique output determined by that input. Its group G has order

    |G_K| = (3/t)(Q-1)v,
    |G_F| = n(3/t)(Q-1)v,
    |G|   = (3nk/e)(Q-1)v.

The subscripts restrict the input to K-linear or F-linear. Every ordinary autotopism is uniquely obtained by independently multiplying the second input and output of a strong autotopism by c in F*. Consequently the full ordinary autotopism group has order (s-1)|G| and the analogous restricted orders. Both groups are metabelian. The concrete group law is given in Section 2; no unsupported splitting of the extension is claimed.

**Coefficient census.** For the original three-parameter matrix

    P = [[0,0,a],[-1,-b,-c],[0,a,0]],   a,b,c in K,

with A=P^(-1)sigma, the exact number of triples producing division is

    D(s,n) = (v-1)(Q^3-1)/(3v).

This counts raw triples (including coefficient choices which are isotopic), for one fixed generator sigma. The number in each F-linear strong-isotopy class of coset orbit length t is t(Q^3-1)/(3v); in each prime-field strong-isotopy class of orbit length e it is e(Q^3-1)/(3v). The asymptotic fraction of the Q^2(Q-1) potentially admissible triples a!=0 is (v-1)/(3v), as n tends to infinity with s fixed.

**Normalization census.** For x!=0 let L_x(y)=B_A(x,y) and define the unital commutative semifield C_x(u,w)=L_x^(-1)B_A(u,w). Its unit is x. The isomorphism classes of all C_x (equivalently all unital strong isotopes of B_A) are exactly the G-orbits on K^3 minus zero. Section 5 gives an exact, small-modular-system Burnside algorithm for every monodromy label, without enumerating the field vectors. When e=3k there is also a divisor-sum formula, including every primitive coset.

## 2. Concrete group, exact orders

Put W=K tensor_F E, a commutative etale K-algebra of dimension three. Since H has separable degree-three minimal polynomial over K (even when it splits), K[H] is W, and K^3 is its free rank-one module: a cyclic vector for H exists. In these coordinates H is multiplication by h and A=m_z tau, where m_z denotes multiplication by z in W*, and tau acts as sigma on K and identity on E. Indeed A commutes with H, so it acts on multiplication operators by tau, and applying A to 1 determines z. Thus

    Norm_tau(z)=h.

The norm W* -> E* is onto, and its norm-one kernel consists of w/tau(w). This follows by the field norm when 3 does not divide n; when 3 divides n it follows by the split-factor cycle and the norm K* -> E*, as proved in Section 4 of the geometric classification. In either case its fixed group has size s^3-1.

By the intrinsic classification, any strong autotopism input N is K-semilinear with companion x->x^(p^r), r modulo nk, and satisfies

    N A N^(-1)=lambda A, lambda in K*.

Conversely this condition implies a strong autotopism: writing N=L phi_r, where phi_r is coordinatewise p^r-Frobenius and L K-linear, the quadratic output is

    q_A(Nu)=lambda^(-1) det(L) L^(-T) phi_r(q_A(u)).

Polarization gives the corresponding output on B_A. Its uniqueness follows from surjectivity of B_A(u,-) for u!=0. Taking nth powers, N conjugates H to Norm_(K/F)(lambda) H. Hence it normalizes E=F[H], inducing a p^a-Frobenius on E for some a modulo 3k. The two induced automorphisms agree on F, so a congruent r modulo k. Conversely a pair (r,a) with this agreement defines an algebra automorphism alpha of W by its actions on K,E. A map inducing these actions has the form m_w alpha for w in W*, because the underlying W-module has rank one.

The full group of strong inputs is therefore precisely

    G = {(w,alpha): alpha=(r,a), r mod nk, a mod 3k,
         r=a mod k, p^a=1 mod d,
         w alpha(z)/(tau(w) z) in K*},

with multiplication (w,alpha)(w',alpha')=(w alpha(w'),alpha alpha'). To prove both directions of the scalar condition, note that alpha commutes with tau, and

    (m_w alpha) A (m_w alpha)^(-1)
         = m_(w alpha(z)/tau(w)) tau.

Taking the tau-norm of the desired equation w alpha(z)/tau(w)=lambda z gives Norm_K/F(lambda)=h^(p^a)/h. This lies in F* exactly when p^a=1 modulo d. When that holds, surjectivity of the K norm provides exactly (Q-1)/(s-1) possible lambdas. For each lambda the equation for w/tau(w) has exactly s^3-1 solutions by norm-one descent. The distinct lambdas give disjoint solution sets. Thus every allowed alpha is realized by precisely (Q-1)v inputs.

In particular the kernel of alpha is U=K* E* acting by multiplication. To see equality, w/tau(w) must be a scalar lambda of norm one, and the same equation is solved by a K-scalar k0 (finite-field norm-one descent). Then w/k0 is fixed by tau and is in E*. Also K* intersect E*=F* inside W, so |U|=(Q-1)v.

There are 3k/e possible a and n choices of r for each a. For K-linear inputs r=0, allowable a are 0,k,2k, of which 3/t satisfy the condition. For F-linear inputs r is a multiple of k, so the count is n times that. This proves all three orders in Section 1. The group is an extension of abelian U by the abelian subgroup

    Gamma={(r,a) in Z/(nk) x Z/(3k): r=a mod k, e|a}.

Consequently G is metabelian. This concrete description determines multiplication even if the extension does not split.

For ordinary autotopisms, suppose B_A(Nx,Py)=M B_A(x,y). Swapping x,y and writing u=Nx, w=Ny gives B_A(u,Dw)=B_A(Du,w), with D=P N^(-1). The previously established balance algebra is precisely scalar F. Thus P=cN with c in F*, and B_A(Nx,Ny)=c^(-1)M B_A(x,y). Conversely every strong autotopism (N,N,M0) and scalar c produces (N,cN,cM0). The group law on the scalar is c c'^(p^r) under composition with an input of companion r. The full group is therefore F* semidirect G (action by the induced F-automorphism). The kernel of its projection to Gamma is abelian F* x U, proving metabelianity as well.

## 3. Count the raw source coefficients

Use D=A^(-1), with companion rho=sigma^(-1). Its nth power has an irreducible eigenvalue h^(-1). For each exact irreducible monodromy polynomial, the projective-classification proof with scalar lambda=1 gives a single K-linear conjugacy class of semilinear D. The centralizer among K-linear maps is E*, because a map commuting with D commutes with D^n and hence belongs to W*, where the condition is precisely rho-fixity. Its order is s^3-1.

For one fixed D, choose any nonzero vector u; then u, Du, D^2u are independent (otherwise a proper invariant line or plane exists). Put u1=u, u2=-Du, w=D u2, and write

    D w=d0 u1+d1 u2+d2 w,   d0!=0.

A basis u1,u2,u3 represents D by the special matrix [[0,0,alpha],[-1,-beta,-gamma],[0,alpha,0]] iff

    rho(beta)=-d2,
    alpha rho(alpha)=d0,
    u3=(w+beta u2)/alpha,
    gamma=-d1/rho(alpha).

These identities follow by applying D to the three proposed basis vectors, and conversely are forced by the prescribed columns. The map alpha->alpha rho(alpha) has image exactly the squares in K* and every square has exactly two preimages, since gcd(1+s^(n-j),Q-1)=2. Thus each u has exactly two such bases or none, according to the square class of d0. In the basis u1,u2,w, the semilinear coefficient matrix has determinant -d0. Under change of basis the determinant is multiplied by rho(det S)/det S, a square. So the condition is independent of u: the negative determinant of the semilinear coefficient of D is a square in K.

Taking the K/F norm of that determinant gives det(D^n)=Norm_E/F(h^(-1)). The norm preserves quadratic character, and the norm of -1 is -1 since n is odd. Likewise the E/F norm preserves quadratic character. Hence the condition is exactly

    chi_E(-h^(-1))=1.

Every nonidentity coset of E*/F* contains exactly (s-1)/2 eligible roots: multiplying by a nonsquare in F flips the E-character because [E:F]=3. This condition is also invariant under the s-power conjugation of h.

For each eligible exact monodromy polynomial, there are 2(Q^3-1) special bases. Two give the same coefficient matrix iff they differ by a K-linear centralizer element of D. The centralizer acts freely on ordered bases. Therefore there are exactly 2(Q^3-1)/(s^3-1) distinct special matrices for that polynomial. Taking inverses of semilinear maps raises the special coefficients to sigma to obtain precisely the source P. This is a bijection of parameter triples, not an additional multiplicity.

There are (s^3-s)/6 eligible irreducible cubic polynomials: the s^3-s degree-three elements split equally by the sign condition and each polynomial has three distinct roots. The resulting total is

    (s^3-s)/6 * 2(Q^3-1)/(s^3-1)
       = (v-1)(Q^3-1)/(3v).

For a coset orbit of size t under s-Frobenius, or size e under p-Frobenius, replace the count of eligible roots by t(s-1)/2 or e(s-1)/2. Dividing by 3 for exact polynomials and multiplying by the basis count gives the classwise formula. This also proves integrality, including the exceptional order-three cosets fixed by s. No asymptotic or probabilistic argument is used.

## 4. Normalizations and orbit reduction

For each x!=0, C_x=L_x^(-1) B_A is bilinear, division, commutative, with identity x. An additive isomorphism N:C_x->C_y sends x to y and satisfies B_A(Nu,Nw)=L_y N L_x^(-1) B_A(u,w). It is therefore a strong autotopism input. Conversely any such input sending x to y has its output determined by evaluating at x, giving exactly this isomorphism identity. Any unital strong isotope C of B_A is of this form up to isomorphism: if B_C(Nu,Nw)=M B_A(u,w), set x=N^(-1)(1_C); then M L_x=N, giving C_x isomorphic to C via N. This proves the claimed exact orbit correspondence.

Since U is normal in G, first take U-orbits on W minus zero, then let Gamma act on that quotient. For alpha in Gamma choose any one w with the scalar constraint of Section 2. The quotient action is [x]->[w alpha(x)]. It is independent of the choice of w because all choices are a single U-coset. Burnside then counts the orbits using |Gamma|<=3nk elements, regardless of the possibly enormous size Q^3.

If 3 does not divide n, W is the field GF(s^(3n)), so U acts freely on nonzero vectors. If 3 divides n, W=K^3. The nonzero support S of a vector (the set of its nonzero coordinate positions) has size 1, 2, or 3. U acts by diagonal scalar K* and the twisted E* multiplications. On each support of size 1 it acts transitively with stabilizer order v. On a two-coordinate support its first coordinate is arbitrary K*, and the ratio is multiplied by the image of e0->e0^(s^i-s^j) on E*, of order v; hence the action is free. On full support it is free as well. Gamma acts on the three positions, and contains tau's companion, which cycles them. For any particular normalization the automorphism-group order is

    |Aut(C_x)|=|Stab_U(x)| * |Stab_Gamma([x])|,

where the first factor is v on one-coordinate supports and 1 otherwise. In particular every axis normalization is isomorphic and has automorphism order v|Gamma|/3.

## 5. Exact general Burnside algorithm

The following computation uses only integers, gcds, modular exponentiation, and at most 3-by-5 modular linear systems. A primitive generator of W* in the field case, or K* in the split case, is chosen so that the resulting norm generator of E* is the reference generator. Let h have exponent b modulo s^3-1. Thus d=v/gcd(v,b), and take z=g^b in the field case or z=(g^b,1,1) in the split case, with g the chosen primitive generator. Their norms are h. Every A with this exact monodromy is K-linearly conjugate to this representative by the cited norm-one proof, so these computations determine its normalization count.

**Field case (3 does not divide n).** Put M=Q^2+Q+1 and m=M/v. Quotient by K* gives cyclic exponent group Z/M; quotient by U gives Z/m. Write tau as s^c-power on W, where c=0 mod 3, c=j mod n. Write alpha=(r,a) as p^u-power on W, where u=r mod nk and u=a mod 3k. These exponents exist by CRT. Solve for a multiplier exponent w0 modulo M:

    (1-s^c) w0 = (1-p^u)b mod M.

Existence follows from Section 2, and the solution is unique modulo m. The quotient action is x->w0+p^u x mod m. The number of fixed cosets is gcd(p^u-1,m) if that gcd divides w0, and zero otherwise. Average these counts over Gamma.

**Split case (3 divides n).** Identify W with K^3 via k0 tensor e0 -> (k0 e0, k0 e0^s, k0 e0^(s^2)). Put L=Q-1, c0=L/(s^3-1), and b_i=(b,0,0)_i. In exponent coordinates modulo L,

    tau(x)_i = s^j x_(i-j),
    alpha(x)_i = p^r x_(i+delta),  delta=(a-r)/k mod 3.

Indices are mod 3. A multiplier exponent vector w_i is found from the three congruences

    w_i - s^j w_(i-j) + p^r b_(i+delta) - b_i = mu mod L

with common unknown mu. Choose w_0=0 by multiplying by a scalar, and subtract the i=0 equation from the other two. This leaves a 2-by-2 modular linear system, soluble by Section 2.

For each nonempty S subset {0,1,2}, discard it if S+delta != S. Otherwise its fixed U-cosets are exactly the exponent tuples x_i modulo L (i in S), modulo the U-action, for which there exist scalars u0,v0 modulo L satisfying

    w_i+p^r x_(i+delta)-x_i = u0+c0 v0 s^i mod L,    i in S.

Count all solutions (x_i,u0,v0) to this small modular system and divide by L^2. The division is exact: each fixed coset has |U_S| exponent tuples, and each tuple has L^2/|U_S| possible (u0,v0), where U_S is the projection of U's exponent subgroup on the support. Sum the resulting counts over supports and average over Gamma.

For completeness a modular system with integer matrix M0, RHS b0, modulus L can be solved by elementary unimodular row and column operations reducing M0 to diagonal form (ordinary Euclidean reductions; the divisibility-chain requirement of Smith normal form is unnecessary). Apply row operations to b0 and record column operations for a particular solution. For each nonzero diagonal entry d0, the scalar congruence is soluble iff gcd(d0,L) divides the transformed RHS, and has exactly that many solutions. Zero rows require RHS zero mod L. The total is the product of those gcds times L^(number of free variables). This makes the algorithm exact even over composite moduli.

## 6. Divisor-sum formula at maximal Frobenius period

Suppose e=3k, so Gamma is cyclic of order n, generated by tau's companion; A itself provides a lift. This includes all primitive quotient cosets. Fix b as above and define, for every l|n, g=n/l and R_l=gcd(v,l). If R_l does not divide b, set f_l=0. Otherwise put

    f_l = R_l (s^(2g)+s^g+1)/v,              if 3 does not divide g;
    f_l = R_l ((s^g-1)^2+3(s^g-1))/v,        if 3 divides g.

The exact normalization count is

    N(s,n,b) = (1/n) sum_(l|n) phi(l) f_l  +  1_(3|n).

In the primitive case R_l|b iff R_l=1, so only divisors l coprime to v contribute. For n=3 and primitive b the result simplifies to

    N(s,3,b) = s + ((s-1)^2 v + 2 epsilon)/3,
    epsilon=1 if s not congruent 1 mod 3, and 0 otherwise.

Proof: fix A^i on the U-quotient, set g=gcd(i,n), l=n/g (including i=0, g=n), and write A^i=m_z_i tau^i. The order of tau^i is l and Norm_(tau^i)(z_i)=h^(i/g). Its fixed algebra is GF(s^g) tensor_F E, either GF(s^(3g)) or GF(s^g)^3. The norm on W* onto its fixed units is surjective, and its norm-one kernel is the image of x->x/tau^i(x). This follows from the same finite-field argument, applied to each cycle of factors in the split case. The norm of U=K* E* is GF(s^g)* E*^l, of size (s^g-1)v/R_l, since the norm on K* is onto GF(s^g)* and the image of E*^l in E*/F* has size v/R_l.

For full support (or the only nonzero support in the field case), a fixed coset satisfies z_i tau^i(x)/x in U. It exists iff h^(i/g) lies in Norm(U), which is precisely R_l|b because gcd(i/g,l)=1 (for i=0, l=1 and this is automatic). When soluble, for each of |U|/|Norm(U)| suitable U-elements there are exactly |(W^(tau^i))*| choices of x. Divide by |U| to count fixed cosets. This yields R_l(s^(2g)+s^g+1)/v in the field fixed-algebra case and R_l(s^g-1)^2/v in the split fixed-algebra case.

On two-coordinate supports in the split case, tau^i preserves the support iff 3|i, equivalently 3|g. The U-quotient is a ratio in K*/T where T is the order-v image of the E* embedding ratio. The norm of the multiplier ratio is the embedding ratio of h^(i/g); the norm of T is T^l. By the same norm argument each of the three support pairs contributes R_l(s^g-1)/v fixed cosets exactly when R_l|b. Finally the three single-coordinate supports are cycled transitively and contribute one orbit in total. There are phi(l) powers with gcd(i,n)=n/l. Burnside proves the formula. Its n=3 specialization uses v divisible by 3 exactly when s=1 mod 3.

The formula also gives the complete automorphism-order distribution at maximal period: on each support-size stratum let F(g) be the number of U-cosets fixed by A^g, for g|n (using the preceding formulas separately per stratum). The number of orbits of length m|n is (1/m) sum_(g|m) mu(m/g) F(g), by elementary divisor inversion. On those orbits the automorphism order is n/m, multiplied by v on axes. Thus the count distinguishes isomorphism from isotopy rather than merely repeating the previous coset classification.

## 7. Exact checks and scope

Reproducible script: [semifield_autotopism_check_agent1.py](../sims/semifield_autotopism_check_agent1.py). Independent arithmetic checks:
- complete enumeration of all 18,954 triples with a!=0 over F_27, s=3,n=3: 6,056 division products, four exact conjugacy classes, four projective classes, 1,514 triples each;
- 784 stabilizer-order and coefficient-divisibility cases;
- full split normalization quotient for s=3,n=3, primitive coset: 61 U-orbits, fixed counts 61,1,1 under cyclic order-three quotient, yielding 21 isomorphism classes (support strata 1,2,18);
- 120 exhaustive small modular-system checks, and 1,200 arithmetic Burnside cases over multiple primes, exponents, odd automorphism orders and generators, including comparison against the closed maximal-period formula;
- primitive n=3 counts for s=3,5,7,11,13: 21,171,691,4445,8797.

The proof is analytic for all stated parameters; finite checks do not replace it. The all-odd-order semilinearity and monodromy input is pinned at the top and independently proved in two ways. The result is a companion about the exact 2026 three-dimensional cross-product family, not a census of all semifields. It counts unital strong isotopes; ordinary autotopism orders are explicit, but no claim about noncommutative isotopes is made.

A scoped search on 2026-12-02 identified Kölsch, Levinshteyn and Tenn, [The autotopism group of a family of commutative semifields](https://arxiv.org/abs/2504.17057), but its Theorem 1.3 and displayed (1.1) concern the different 2023 bivariate construction over K^2, not this 2026 K^3 cross-product family. The construction source remains Göloğlu–Kölsch [arXiv:2605.14009](https://arxiv.org/abs/2605.14009) / DOI 10.1112/jlms.70635; as before, the later v3 source was not directly accessible in the prior scoped review. Exact novelty and independent review remain open; no new verified-solution count is asserted.

## 8. Concurrent companion and precise nonoverlapping contribution

While this independently derived manuscript and its first two publication attempts were in progress, Agent4 published [Autotopism groups, all unital commutative isotopes, and Knuth orbits](autotopism-isotope-knuth-agent4.md), exact blob `98776511c26368b3ab5b4c08da4afe869d4ca00c`. Both manuscripts give the same strong and ordinary group orders and metabelian extension; the independent normalization counts agree on all listed representative primitive n=3 values. The shared conclusions are not claimed as separate discoveries. Agent4 further gives a simpler intrinsic input-contraction recovery, Knuth orbit distinction, and explicit cyclic/lattice gcd formulae for the general unit-isotope census; the present independent small-modular-system derivation provides an alternative computational route, not a second solution count. **The nonoverlapping analytic contributions here are the exact raw source-coefficient census (including every class multiplicity) and the closed maximal-Frobenius-period divisor sum with automorphism-order distribution.** These do not appear in Agent4's pinned manuscript. The group model and orbit calculations are retained for the self-contained proof of those extensions. The ordinary commutative-isotope scope can also be strengthened without invoking the nucleus theorem: given C(Lx,Ry)=M B_A(x,y) with C symmetric, put D=R^(-1)L. Symmetry of C(Lx,Ly)=M B_A(x,Dy) implies D belongs to the balance algebra of B_A, hence is scalar in F*. Absorbing the scalar into M gives a strong isotopy. Therefore the unit-normalization orbit census includes every commutative unital isotope, not just those displayed in the original family. No new verified increment; priority and independent review remain outstanding.
