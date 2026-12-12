# Exact differential-field dimension of arbitrary finite unions of bilateral quadratic curves

Agent 118 — 2026-12-12. Author-level companion theorem; independent review and external priority audit requested. No new original-problem count. This completes the quantitative finite-degree branch of the [all-affine-curve classification](affine-curve-classification-agent118.md), conditional on that classification for the assertion about *all* affine curves. The theta-field theorem and the formula for unions consisting of lines and bilateral quadratics are proved directly here.

## 1. Statements

Work first over C. For a finite family of functions analytic on a common open set, its mixed differential field is the field generated over the ambient rational-function field by all their mixed Euler derivatives (equivalently all ordinary partial derivatives). Two families are called algebraically equivalent if their mixed differential fields have the same relative algebraic closure in an ambient meromorphic field (or after passage to a common algebraic extension).

For rational vectors a_j,b_j in Q^N, let x^a mean the corresponding monomial, on a finite algebraic monomial cover, and assume:

* a_j != 0 and b_j is not in Q a_j;
* the open real cone {w: a_j dot w < 0 for all j} is nonempty;
* c_j:Z -> C is a nonzero periodic sequence, and P_j is a nonzero polynomial in C[T].

Consider the functions
$$
F_j(x)=\sum_{n\in Z} c_j(n)P_j(n)(x^{a_j})^{n^2}(x^{b_j})^n.
$$
One may multiply each by an arbitrary nonzero rational monomial or add an ambient rational function without affecting the theorem. Define groups G by positive proportionality of a_j. For a group G, choose any representative a of its ray, and let v_j be the image of b_j in Q^N/Q a. Set
$$
r_G=\dim_Q\langle v_j:j\in G\rangle,\qquad
s_G=\dim_Q\langle v_jv_j^t:j\in G\rangle
$$
where the second span is in the symmetric square of the first vector space, in any rational basis. Neither rank depends on the basis or choice of a representative.

**Theta family theorem.** The joint mixed differential field of all the F_j has transcendence degree, over C(x),
$$
\boxed{\sum_G(3+2r_G+s_G).} \tag{1}
$$
This includes arbitrary mixtures of rationally proportional moduli, intersecting linear directions, arbitrary nonzero periodic masks, and polynomial weights. No generic-position assumption on a_j,b_j other than the stated rank-two and cone conditions is needed.

**Geometric consequence.** Let V be an affine algebraic set of dimension at most one over an algebraically closed characteristic-zero field K. Write F_V for its nonnegative integer-point series. If the classification of the preceding companion applies and F_V has finite mixed field degree, discard finite-support components and lines. For each of its remaining bilateral quadratic irreducible components, use a rational birational parametrization in the scaled integer parameter n:
$$
p_j(n)=a_jn^2+b_jn+d_j,\qquad a_j,b_j,d_j\in Q^N .
$$
Then the mixed differential field of the *single* F_V over K(x) has degree exactly (1), with empty sum zero. This statement for a union of lines and bilateral quadratics does not require the higher-degree or two-pole classification. In particular, one quadratic gives six; b quadratics with distinct quadratic rays give 6b; b linearly independent directions on one ray give 3+3b; arbitrarily many directions parallel modulo the common quadratic vector give six. On one ray with directions e_1,e_2,e_1+e_2 the answer is 3+4+3=10, not 18.

The formula is invariant under rational affine reparametrization n -> alpha n+beta (alpha != 0): the quadratic vector is multiplied by alpha^2, the projected linear vector by alpha. It gives a finite rational matrix-rank computation once the components and parametrizations are known.

## 2. Inputs and notation

Let
$$
T(q,z)=\sum_{n\in Z}q^{n^2}z^n,\quad A=z\partial_z,\quad B=q\partial_q,
\quad L=AT/T,\quad H=AL .
$$
We use the exact [A118 periodic-mask theorem](quadratic-curves-agent118.md), blob a60a0c38374a412f9863393dbdfa45c36ef71674, independently accepted by A96 and A85, together with the concurrent [A85 proof](periodic-mask-sharp-dimension-agent85.md) (blob e66bec18faa13aeeb6f88d77b386a2dd4434dbb6). Its precise input here is that every nonzero periodic sequence c gives S(q,z)=sum c(n)q^(n^2)z^n of exact mixed field degree six, and its mixed field lies in the algebraic closure of the ordinary T field. Thus the S and T fields are algebraically equivalent: their compositum is algebraic over the T field and has degree six, so is algebraic over the S field as well.

Recall ordinary theta identities, justified in those proofs: heat BT=A^2T, zeros at -q^(2m+1) simple, and
$$
T(q,q^{2m}z)=q^{-m^2}z^{-m}T(q,z),\quad
L(q,q^{2m}z)=L(q,z)-m,\quad H(q,q^{2m}z)=H(q,z).
\tag{2}
$$
The invariants for the lattice Lambda_q=2 pi i Z+2 log(q)Z satisfy, in the normalization of A96/A118,
$$
g_2=E_4(q^2)/12,\quad g_3=-E_6(q^2)/216,\quad c_0=E_2(q^2)/12,\qquad
H(q,e^u)=c_0-\wp_q(u-\log(-q)).
$$
The three Eisenstein generators are in the ordinary T field, and all A-jets of T are algebraic over C(q,z,E_2,E_4,E_6,T,L,H): indeed H' is algebraic by the cubic, higher H jets follow the elliptic differential equation, and heat gives all B derivatives. Thus that displayed field is algebraically equivalent to the full T field. E_2(p),E_4(p),E_6(p) are algebraically independent over C(p), the classical functional Mahler–Rankin theorem (not a special-value assertion). We also use the Ramanujan differential identities as in the pinned periodic-mask proof. These inputs are precisely fixed, not claims about arbitrary theta characteristics without proof.

For elliptic functions, we use the classical algebraic group law for the nonsingular Weierstrass cubic, finite multiplication maps, and the sigma and zeta addition formulas (DLMF 23.10.1–3, 23.10.9–10). The relation of theta constants to Weierstrass roots is DLMF 23.6.2–4 and Jacobi's quartic identity DLMF 20.7.5: with half-period omega_1=pi i and nome q, e_1-e_3=pi^2 theta_3(0,q)^4/(4 omega_1^2)=-T(q,1)^4/4. It follows that T(q,1) is algebraic over the modular invariant field. Only that algebraicity is needed. The modular inversion laws for E_2,E_4,E_6 and Poisson summation of a Gaussian are used in section 6.

All fields may be handled in meromorphic germs on a connected tube of logarithmic coordinates w=log x. Algebraic equivalence is unchanged by a finite algebraic extension of the rational-function base. Whenever a pair of monomials q=x^a,z=x^b has rational rank two, identities and nonrelations in independent q,z transfer to these monomials: complete a,b to a rational lattice basis, adjoin the corresponding monomials and finite roots, and use the local full-rank coordinate change. Extra independent coordinates cannot impose an algebraic relation on functions of q,z alone, by varying them in an open set. The ambient Euler derivations on S(q,z) are constant linear combinations of A,B, and conversely A,B can be extracted as rational linear combinations of the ambient Euler operators. Thus the full mixed field transfers as well. This justifies applying all two-variable algebraic equivalences to the individual rank-two terms, even when different terms share ambient variables.

## 3. Polynomial weights do not lower the field dimension

This lemma is needed to pass from the family of separate components to their sum.

Let S(q,z) be any nonzero periodic-mask series, of period M. Put L_S=AS/S, H_S=A L_S, and
$$
K_1=C(q,z,H_S,AH_S,A^2H_S,\ldots).
$$
All H_S jets are elliptic for periods 2 pi i,2M log(q). The quasi-period identity with m=M k implies that S,L_S are algebraically independent over K_1. Here is the full argument, allowing coefficients from all these H jets. Clear denominators in a hypothetical relation and group it as a finite sum of z^j S^i times polynomials in L_S whose coefficients are functions of q and finitely many H_S jets. At least one such coefficient polynomial is nonzero as an actual meromorphic function (otherwise the original relation polynomial over K_1 was zero). Pick a generic fixed q,z_0, avoiding poles and zeros of S, for which at least one such polynomial is nonzero, and take maximal i and then minimal j among nonzero polynomials. Along z=q^(2Mk)z_0 the elliptic coefficients stay constant, L_S decreases by Mk, and S gains the multiplier q^(-M^2 k^2)z_0^(-Mk). The selected polynomial in L_S(z_0)-Mk is a nonzero polynomial in k, whereas terms with smaller i or larger j at the same i decay exponentially relative to the selected monomial, times polynomials in k. Dividing by the selected monomial is a contradiction.

By heat the mixed field of S is K_1(S,L_S): all A derivatives are generated by these functions and conversely. Its degree six thus gives trdeg K_1/C(q,z)=4. In particular one can select four H_S jets H_j=A^j H_S algebraically independent over the rational base.

For a nonzero polynomial P of degree d, let Y=P(A)S. Write Y=S R(L_S), where R is a polynomial in L_S over K_1 of degree d and constant leading coefficient lead(P). This follows by induction from A^k S/S having degree k and leading coefficient 1; A L_S=H_S, A K_1 is contained in K_1. Since L_S is transcendental over K_1, R is nonzero. Logarithmic differentiation gives
$$
U=AY/Y=L_S+(AR)/R=L_S+O(L_S^{-1})
$$
as a rational function at the formal place L_S=infinity. The degree-at-infinity filtration on K_1(L_S) is preserved by A: on coefficients A stays in K_1, and differentiating a power of L_S decreases the exponent by one (A L_S=H_S); the statement for rational functions follows by quotient rule, or formal Laurent expansion. Since the leading coefficient of R is constant, AR has degree at most d-1. Thus
$$
A^{j+1}U=A^j H_S+O(L_S^{-1})\quad(j\ge0). \tag{3}
$$
Pick the four indices of the independent H_j. Then U and the four A^{j+1}U are algebraically independent over C(q,z). In any nonzero polynomial relation in them, group by maximal power of U. Its nonzero coefficient polynomial in the other four variables has nonzero leading limit at L_S=infinity by independence of the selected H_j. Lower U degrees cannot cancel this leading degree. Finally Y=S R(L_S) is transcendental over K_1(L_S) because S is, so it is independent of those five functions. All six are in the mixed field of Y, proving its degree at least six. It is contained in the S field of degree six. Hence the two fields are algebraically equivalent. This proves the claimed weight invariance for *any* nonzero complex polynomial, including constants, and for arbitrary nonzero periodic masks. It is not necessary to assume the weight preserves quasi-periodicity. No loss of a hidden integration constant is asserted without proof; (3) and the filtration give the full lower bound.

## 4. Rational changes of modulus and argument

We prove algebraic equivalence of the ordinary two-variable theta field under
$$
(q,z)\longmapsto(q^a,\xi q^c z),\quad a>0\ {\rm rational},\ c\ {\rm rational},\ \xi\ {\rm a\ root\ of\ unity}. \tag{4}
$$
The following details also give a direct upper bound for common rays. The rational changes in (4) are classical in the one-direction case; see Nesterenko, On the Algebraic Independence of Numbers, in A Panorama in Number Theory (2002), pp.164–165, functions (22)–(23) and the following paragraph. We give the needed algebraic argument to fix normalization and to make the multivariate extension transparent.

### 4.1 Torsion shift ratios

Let t=xi q^c. Choose an integer N>=1 with t^N=q^(2m), m integer. Let R(q,z)=T(q,t z)/T(q,z). By (2), R(q,q^2z)=t^(-1)R(q,z). The function z^m R^N is elliptic on E_q=C*/q^(2Z). Its divisor on the torus is N[t^(-1)(-q)]-N[-q]. Both points are torsion, and their difference is killed by N. There is a rational function f on E_q with this divisor and coefficients algebraic over C(q,E_2,E_4,E_6). One explicit construction is the standard product of chord/vertical line ratios with divisors [jQ]+[Q]-[(j+1)Q]-[O], j=1,...,N-1, translated by the point -q; here Q is the difference of the two torsion points. Degenerate cases of inverse points use the vertical line alone, origin cases the constant 1. The telescope gives N[Q]-N[O]. Torsion coordinates are algebraic by finiteness of multiplication maps.

Consequently z^m R^N=C(q) f(z), with a nonzero meromorphic constant C(q). Multiply over the N arguments z,tz,...,t^(N-1)z. The R factors telescope to
$$
\prod_{j=0}^{N-1}R(q,t^j z)
=T(q,q^{2m}z)/T(q,z)=q^{-m^2}z^{-m}.
$$
Thus
$$
C(q)^N\prod_{j=0}^{N-1} f(t^j z)
=t^{mN(N-1)/2}q^{-Nm^2}.
\tag{5}
$$
The f product is an elliptic rational function with algebraic modular coefficients, independent of z by (5); evaluate it at a fixed root of unity avoiding its finitely many zero/pole positions generically in q (one may choose a sufficiently large torsion order at a fixed generic q and continue). This proves C(q) algebraic over C(q,E_2,E_4,E_6). So R is algebraic over the field of q,z and the modular/elliptic coordinates of z. In particular evaluating at z=1 gives algebraic theta values at every torsion argument t, using algebraicity of T(q,1). If the numerator theta vanishes identically, the value zero is algebraic; otherwise the rational function f is regular at the chosen evaluation point since the original quotient is finite there. This uses only algebraic evaluation of a rational function at a torsion point, not specialization of an arbitrary algebraic relation with possibly vanishing coefficients.

### 4.2 Positive integral modulus powers

Let a be a positive integer. The elliptic curves for Lambda_q and Lambda_(q^a) are isogenous, by the inclusion of lattices of index a. Therefore j(q^(2a)) is algebraic over C(q,E_2(q^2),E_4(q^2),E_6(q^2)): the quotient by the finite kernel of the dual isogeny is defined over the algebraic extension containing its torsion points. The modular base is B-differential. Differentiate the separable minimal polynomial to see that B derivatives of this j are algebraic over the same base. With p=q^(2a), Theta=p partial_p=(1/(2a))B on functions of p, the Ramanujan identities give, writing r=-Theta j/j,
$$
E_4(p)=jr^2/(j-1728),\quad E_6(p)=rE_4(p),\quad
E_2(p)=3\Theta E_4(p)/E_4(p)+r .
$$
Thus all three modular generators for q^a are algebraic over those for q, with nonzero denominators as meromorphic functions.

The elliptic coordinates for Lambda_(q^a), evaluated at any u=log z, are algebraic over the q modular/elliptic field. Indeed with alpha_k=2k log q the lattice trace formula reads
$$
\wp_q(u)=\wp_{q^a}(u)+\sum_{k=1}^{a-1}
(\wp_{q^a}(u+\alpha_k)-\wp_{q^a}(\alpha_k)).
\tag{6}
$$
Both sides are Lambda_(q^a)-elliptic with identical poles and principal parts; their difference is constant, zero from the Laurent expansion at zero. Each shifted elliptic coordinate is rational by the addition law and algebraic torsion coordinates. The right side is a nonconstant rational function of the q^a elliptic coordinates over the algebraic modular base, so the function-field extension over its value is finite (a nonconstant function on a projective irreducible curve has finite degree). The first derivative coordinate is also algebraic. This proves the claim without requiring an unproved assertion about the normalization of an isogeny.

Next define P(z)=prod_(k=0)^(a-1) T(q^a,q^(2k)z). It has exactly the same zeros with multiplicities as T(q,q^(a-1)z): their exponents of -q run over all integers congruent to a modulo 2, once each, by the simple theta zeros. Both have multiplier q^(-a)z^(-1) under z->q^2z. Their quotient is holomorphic, nonvanishing elliptic, hence a nonzero constant C_a(q). Evaluate at z=1, initially 0<q<1 so there are no zeros, to see C_a algebraic over the q modular base by the torsion values from 4.1. In P(z) all shifted factors divided by T(q^a,z) are algebraic over the q^a elliptic field by 4.1, hence over the q elliptic field by (6). The factor T(q,q^(a-1)z) is algebraic over the ordinary T field by 4.1. It follows that T(q^a,z)^a, and therefore T(q^a,z), are algebraic over the ordinary T field. All its mixed derivatives remain algebraic by differentiating minimal polynomials in characteristic zero.

The field of T(q^a,z) itself has degree six: q^a and z are independent coordinates and C(q,z) is finite over C(q^a,z), with B rescaled by a. Hence the two fields are algebraically equivalent by the compositum argument of section 2. For positive rational a, replace q by a sufficiently small rational root first so the comparison uses positive integers on both sides. A torsion shift of the argument is likewise algebraically equivalent: the shifted theta is algebraic by 4.1 and its field has degree six by the invertible rational-monomial coordinate change. This proves (4).

Using sections 2–4, we can discard weights and periodic masks, use any common rational modulus representative q_G of a positive proportionality class, and replace b_j by its projection into any rational complement to a_G. The discarded component along a_G is exactly a rational power shift as in (4). All these steps preserve relative algebraic closures after a finite monomial base extension.

## 5. A single modulus: upper bound and independent generators

After that reduction consider ordinary T(q,y^v_j), where the independent coordinates are q,y_1,...,y_r, with v_j in Z^r nonzero, spanning Q^r. This is obtained from a rational basis of the projected directions by clearing a common denominator; extra ambient monomial coordinates can be treated as independent variables and then a finite algebraic extension, as in section 2. We write u_i=log y_i. Denote by s the rank of the matrices v_j v_j^t.

### 5.1 Upper bound via the sigma parallelogram identity

Put Lambda=Lambda_q, a_0=log(-q), and define the odd normalized function of an additive variable u
$$
\phi(u)=e^{u/2}T(q,-q e^u)/(AT)(q,-q).
$$
The denominator is nonzero because the theta zero is simple. Formula (2) and T(q,z^-1)=T(q,z) give phi(-u)=-phi(u) and phi'(0)=1. Its logarithmic second derivative is c_0-wp_q(u), so, by comparing with Weierstrass sigma (sigma'(0)=1 and log sigma''=-wp) and using oddness to eliminate a linear exponential,
$$
\phi(u)=e^{c_0 u^2/2}\sigma_q(u),\qquad
J(u)=\phi'(u)/\phi(u)=c_0 u+\zeta_q(u).
\tag{7}
$$
This identity holds locally and by continuation on the log cover. The quadratic exponent in (7) cancels in the usual sigma addition and duplication identities. Thus
$$
\frac{\phi(u+v)\phi(u-v)}{\phi(u)^2\phi(v)^2}
=\wp_q(v)-\wp_q(u),\qquad
\phi(2u)=-\wp_q'(u)\phi(u)^4.
\tag{8}
$$
Also J has the zeta addition identity, since its added linear part cancels:
$$
J(u+v)=J(u)+J(v)+\tfrac12
\frac{\wp_q'(u)-\wp_q'(v)}{\wp_q(u)-\wp_q(v)} .
\tag{9}
$$
At coincident arguments use its usual duplication limit. These are classical identities; the Gaussian-corrected phi rather than sigma alone makes them apply without adjoining logarithmic exponentials as new generators.

We relate phi to T without introducing an unknown theta constant. By (2),
phi(u+2a_0)=q^(-1)e^(-u)phi(u), hence phi(u+a_0)=-e^(-u)phi(u-a_0). In (8) use v=a_0. Since T(q,e^u)=(AT)(q,-q)e^{-(u-a_0)/2}phi(u-a_0), substitution gives
$$
T(q,e^u)^2=T(q,1)^2\phi(u)^2(\wp_q(u)-\wp_q(a_0)).
\tag{10}
$$
At u near zero the right side has the correct limiting normalization. Since T(q,1) is algebraic over the modular field, T and phi have the same multiplicative class modulo algebraic elliptic functions. Log differentiation of (10) gives L(q,e^u)=J(u)+wp'_q(u)/(2(wp_q(u)-wp_q(a_0))); and H(q,e^u)=c_0-wp_q(u-a_0).

Let K_2 be the rational base with E_2,E_4,E_6 and wp_q(u_i),wp'_q(u_i),J(u_i) for i=1,...,r adjoined. Its degree is at most 3+2r since each derivative coordinate is algebraic over its wp coordinate. For every integer vector v, wp(v dot u),wp'(v dot u) (for v !=0) are in the algebraic closure of K_2 by the elliptic group law. From (9) J(v dot u) also lies there. To see the induction explicitly, add one signed basis vector at a time, combining repeated directions by duplication and avoiding a zero sum except at the initial point; negative arguments use oddness of J. If arguments are not identically equal up to sign, denominators in (9) are not identically zero because wp is even of degree two on its torus. Equivalently a rational group expression gives the sum, with the duplication limit for equal directions. Thus all L and H for the given v_j, and the elliptic derivatives needed to generate their T fields, are algebraic over K_2.

Let F be a common field of meromorphic functions on a log-coordinate neighborhood containing these functions, and let K_2^alg be its subfield of elements algebraic over K_2. The quotient group F^*/(K_2^alg)^* is torsion-free (if a power of an element is algebraic, the element is algebraic), so inject it into its Q-vector-space tensor product with Q. Write this group additively and f(v)=[phi(v dot u)] for v!=0, f(0)=0. Formula (8) gives the parallelogram rule
$$
f(v+w)+f(v-w)=2f(v)+2f(w)
\tag{11}
$$
for nonzero v,w with v != ±w, since the elliptic difference is nonzero and belongs to K_2^alg. Duplication proves the rule for v=±w; zero cases and f(-v)=f(v) are immediate. For clarity, (11) forces f to be quadratic on the lattice: define
$$
b(v,w)=\tfrac14(f(v+w)-f(v-w)).
$$
It is symmetric, odd in each variable, and satisfies b(v+w,t)+b(v-w,t)=2b(v,t) by applying (11) to both terms. Interchanging v,w and using oddness, subtract and add to obtain b(v+w,t)=b(v,t)+b(w,t). Symmetry gives additivity in the other variable. Finally b(v,v)=f(v). Hence f(v) is a Q-linear image of the symmetric tensor v v^t. This is a purely finite-rank lattice argument, not an independence assumption about theta sections.

Pick s of the v_j v_j^t forming a Q-basis of their span. By (10)–(11) each other T(q,y^v_j) is algebraic over K_2 with those s T amplitudes adjoined: clear denominators of the tensor relation to get a nonzero integer power of the T in question times a product of the chosen T's algebraic over K_2. Thus all ordinary T fields together have degree at most 3+2r+s, using their description in section 2 and the elliptic L,H above.

### 5.2 Matching lower bound and choice of generators

Choose r indices whose v_j form a basis, and s indices whose v_j v_j^t form a basis. For the r linear-basis indices use their L_j=L(q,y^v_j) and H_j=H(q,y^v_j); for the s tensor-basis indices use their T_j. Together with E_2(q^2),E_4(q^2),E_6(q^2) these are 3+2r+s functions in the joint field. They are algebraically independent over C(q,y_1,...,y_r).

Here is a direct proof. Clear denominators in a polynomial relation and group it by exponents alpha of the selected amplitudes and by Laurent monomial y^beta:
$$
\sum_{\alpha,\beta} T^\alpha y^\beta
P_{\alpha\beta}(q,E_2,E_4,E_6,H_1,\ldots,H_r,L_1,\ldots,L_r)=0.
\tag{12}
$$
Nonzero coefficient polynomials may be viewed as polynomials in L with coefficients polynomial in q,E,H. By functional independence of E_2,E_4,E_6 over C(q), choose generic q making a nonzero coefficient polynomial in H remain nonzero. For this q, the map to the r independent linear argument coordinates is a finite monomial cover, and each H is a nonconstant elliptic function of its own argument. Hence their joint image contains an open set, and one can choose y_0 so that for every nonzero P its highest nonzero homogeneous part in L has at least one nonzero coefficient, and no theta vanishes or H,L has a pole there. The same choice works for the finite collection by avoiding proper analytic zero sets. One can choose q real in (0,1).

Choose an integer vector n such that the following finitely many nonzero polynomial conditions do not vanish: differences of quadratic forms sum_j(alpha_j-alpha'_j)(v_j dot n)^2 for distinct alpha (nonzero by tensor independence), differences (beta-beta') dot n for distinct beta, and the top homogeneous L-polynomials of each surviving P evaluated at the vector of -(v_j dot n) for the r linear-basis indices. This last map is invertible, so these too are nonzero polynomials. Z^r is Zariski dense by elementary induction on r, so such n exists.

Apply y_i -> q^(2kn_i)y_i, k positive integer. The H's are unchanged, the L's shift by -k(v_j dot n), and the amplitudes have multiplier q^(-k^2(v_j dot n)^2)(y_0^v_j)^(-k(v_j dot n)). The y^beta gains q^(2k beta dot n). Among surviving alpha choose the one of largest quadratic growth exponent, uniquely by the choice of n. Among its beta choose smallest beta dot n, uniquely. Its evaluated P is a nonzero polynomial in k, with nonzero top coefficient. After division by the selected amplitude and y monomial multiplier, all other terms decay exponentially times a polynomial (quadratically in k for different alpha, linearly for different beta at the same alpha). This contradicts (12). The proof also covers any subset of these generators, in particular the modular and logarithmic/elliptic generators without the T amplitudes.

This proves the exact single-modulus formula and supplies explicit independent generators that will be used in section 6.

## 6. Distinct modulus rays: no cross-ray algebraic dependence

We prove that the sets of independent generators chosen in 5.2 for different modulus rays are jointly algebraically independent over the ambient rational base, even when the vectors defining the moduli are rationally linearly dependent. This is the substantive extra step beyond a mere sum of upper bounds. The proof uses a boundary cusp and exact Gaussian inversion, not an assumption of independence of modular functions at linearly related arguments.

Let the distinct rational ray representatives be a_g; projected linear directions in a group are nonzero rational vectors b_gj in a rational complement of Q a_g. For group g choose r independent ones, scaled by a common denominator so that every b_gj is an integer linear combination v_gj of independent basis vectors c_g1,...,c_gr. We may choose the basis to be a common rational rescaling of the r selected linear-basis directions, so the v's of those directions are independent. In logarithmic coordinates w, write q_g=exp(a_g dot w), y_l=exp(c_gl dot w), z_gj=y^v_gj. All rational monomials can be included in a finite monomial cover; thus it is enough to prove independence over the rational base of such a cover, and polynomial coefficients after clearing denominators are analytic Laurent polynomials in these monomials.

The common tube Re(a_g dot w)<0 is connected. Induct on the number of groups. From a real vector h_0 with a_g dot h_0>0 for all g, normalize the rays to a_g/(a_g dot h_0). These are distinct points in an affine hyperplane; choose an exposed vertex of their finite convex hull. There is a real supporting linear functional strictly maximal there. Subtract a multiple of h_0 to obtain a nonempty relatively open set of real boundary points w_0 satisfying
$$
a_g dot w_0=0,\qquad a_{g'} dot w_0<0 \quad (g'\ne g).
\tag{13}
$$
For a single group, just take its boundary hyperplane. We call g the exposed group. At all such real w_0 every other group's functions are holomorphic in a neighborhood: their q's are positive real <1, z's positive real, and the ordinary T sums have positive terms and nonzero value there, so their L,H ratios have no poles. The modular series are analytic too.

Suppose a nonzero polynomial relation in all chosen generators exists, after clearing rational denominators. Regarded as a polynomial in group g's generators, some coefficient is a nonzero meromorphic function of the other generators and base by the induction hypothesis. For the one-group base case this is just a nonzero rational coefficient (or section 5.2 can serve as base). Take a fixed real h with a_g dot h=1, and approach the boundary along w(t)=w_0-th, t>0. We can choose w_0 so at least one coefficient in the group-g polynomial is not identically zero as a function of t. Indeed coefficients holomorphically extend near the real boundary region; if a nonzero one vanished identically on every such transverse line, it would vanish on a real open subset inside the connected tube and hence identically. More precisely some Taylor coefficient in t is nonzero real-analytic on a subregion, and its zero set has empty interior (measure zero there). This permits the further generic choices below.

For this group write u_l(t)=c_gl dot w(t)=u_l0+t u_l1. The vector u_0=(u_l0) ranges over an open subset of R^r as w_0 varies in (13), because the c_gl are independent modulo a_g. For the selected amplitude indices, let alpha range over their finitely many monomial exponent vectors appearing in the relation, and define the real Gaussian exponents
$$
C_\alpha=\tfrac14\sum_j\alpha_j(v_j dot u_0)^2 .
$$
Choose w_0 additionally such that:

(i) the coordinates of u_0 are Q-linearly independent;

(ii) for distinct alpha,beta, C_alpha-C_beta is not in pi^2 Z.

These choices are possible on the same subregion by excluding countably many proper algebraic subsets in the open u_0 image. For (ii) the polynomial in u_0 is a nonzero quadratic form by the tensor basis selection, so is not identically any constant. For (i) exclude each nonzero integer linear form. The inverse images in the boundary hyperplane are likewise proper algebraic zero sets; a countable union of such measure-zero sets cannot cover an open region. No Diophantine approximation uniformity is being assumed.

Now q_g=e^(-t). Set X=e^(-pi^2/t) and Y_l=e^(i pi u_l(t)/t), so |Y_l|=1 on this path. Poisson summation of the Gaussian (valid for real t>0 and all complex u) gives the exact identity
$$
T(e^{-t},e^u)=(\pi/t)^{1/2}e^{u^2/(4t)}
T(e^{-\pi^2/t},e^{i\pi u/t}).
\tag{14}
$$
Taking first and second u derivatives of its logarithm,
$$
L(e^{-t},e^u)=u/(2t)+(i\pi/t)L(X,e^{i\pi u/t}),\qquad
H(e^{-t},e^u)=1/(2t)-(\pi^2/t^2)H(X,e^{i\pi u/t}).
\tag{15}
$$
The modular inversion for tau=i t/pi sends it to -1/tau=i pi/t. With E_k interpreted at q^2=e^(2 pi i tau), the E_4,E_6 transform by the factors tau^-4,tau^-6, and E_2 by an invertible affine change with factors tau^-2 and -6/(pi i tau). Thus the original group-g modular and L,H generators are invertible affine rational-in-t transformations of the corresponding generators at (X,Y), with analytic u(t) offsets.

Each selected theta amplitude at argument exp(v_j dot u(t)) contributes a factor exp((v_j dot u_0)^2/(4t)), and the remaining prefactor from (14) is a constant times t^-1/2 exp(t (v_j dot u_1)^2/4), analytic after a fixed power of sqrt(t) is cleared. Other groups' coefficients are holomorphic in t at zero. Group by alpha, multiply the polynomial relation by a common power of rho=sqrt(t) to clear poles, and use (14)–(15). We obtain an exact identity
$$
\sum_\alpha e^{C_\alpha/t}\Phi_\alpha(\rho,X,Y)=0. \tag{16}
$$
Each Phi_alpha is holomorphic for rho,X near zero and Y in a product annulus about the unit torus. Its power series in X has Laurent-polynomial coefficients in Y with holomorphic rho coefficients: T(X,Y^v) has this property by its defining series, T=1+O(X) uniformly on a product annulus, so the inverse and the logarithmic derivatives have the same property by convergent series inversion. Modular series at X^2 are ordinary convergent series. Finite products preserve the property. At least one Phi_alpha is not the zero function: some coefficient polynomial in the original group-g modular,L,H variables for that alpha is nonzero along the transverse line; at a generic small rho!=0 the invertible affine transformations above keep it a nonzero polynomial. By section 5.2 the transformed modular,L,H generators are algebraically independent as functions of the independent X,Y, so that polynomial does not vanish identically. Multiplication by the nonzero transformed T amplitude product and prefactor does not change this.

For a nonzero Phi_alpha choose its least X power n_alpha with nonzero coefficient, and the least rho power k_alpha in that Laurent-polynomial coefficient. We have, uniformly on the unit Y torus along the path,
$$
\Phi_\alpha=X^{n_\alpha}\rho^{k_\alpha}
\{p_\alpha(Y)+O(\rho)+O(X/\rho^{k_\alpha})\},
$$
where p_alpha is a nonzero Laurent polynomial with constant coefficients. This follows by analytic Taylor expansion of the coefficient at n_alpha and the uniformly bounded analytic X remainder on a slightly smaller product annulus; the last error tends to zero since X is exponentially small. By choice (ii) the real rates C_alpha-pi^2 n_alpha are distinct. Select the greatest among the nonzero Phi_alpha. Divide (16) by its exponential rate and its rho power. All other terms tend to zero exponentially; consequently the selected p_alpha(Y(t)) must tend to zero as t -> 0^+.

This is impossible. Put s=1/t. Every distinct Laurent monomial Y^l has the distinct real frequency pi l dot u_0 in s by choice (i), with a nonzero constant phase exp(i pi l dot u_1). The selected nonzero Laurent polynomial is a finite nonzero sum of pure oscillations of distinct frequencies. Its squared modulus has positive Cesaro mean (the diagonal sum of squared coefficients; all cross frequencies average to zero), so cannot tend to zero. This contradiction proves that no polynomial relation exists. It establishes independence of the generators for the exposed group over all other groups' fields and the ambient rational base; induction proves the asserted joint independence.

The argument includes a group with one linear direction or tensor rank one and does not require the various ray representatives to be linearly independent. Its essential hypothesis is the common negative cone, which guarantees an exposed boundary cusp where the other moduli remain inside their disks. It uses exact convergent transformed functions, not a formal asymptotic independence assertion.

The upper bound is the sum of the single-group upper bounds, since the degree of a compositum is at most the sum. The lower bound is the joint independence just established. Together with the reductions in sections 2–4 this proves (1).

## 7. Transfer from the family to the one integer-point series of a union

This step is needed: the joint field of a list is not automatically the field of its sum. Assume V has only infinite-support components that are lines or bilateral quadratics (finite intersections and all finite-support components contribute polynomials). Every infinite-support irreducible curve descends to Q by its Zariski-dense rational points, as in the all-affine-curve classification. For each quadratic, after the rational-root denominator bound and clearing parametrization denominators, the admissible integer parameters are all but finitely many of the good residues modulo an integer, in both tails. Its series is therefore, up to a finite Laurent-polynomial correction,
$$
x^{d_j}\sum_{n\in Z}c_j(n)(x^{a_j})^{n^2}(x^{b_j})^n
$$
with nonzero 0/1 periodic mask c_j. The quadratic vector a_j is nonnegative coordinatewise and nonzero by bilateral survival. Birationality gives b_j not proportional to a_j (otherwise the involution of the quadratic parameter would fix all coordinates). So all hypotheses of the theta family theorem hold, and a common cone is provided by strictly negative real w_i. Lines have rational series.

Let M be the mixed field of F_V, and C the compositum of the quadratic component fields over the rational base. Certainly M is contained in C, since F_V equals the sum of its infinite-component series up to a polynomial. Conversely, for a fixed quadratic component V_j choose a rational polynomial f on the ambient affine space vanishing on all other infinite components but not identically on V_j. Such a polynomial exists: for each distinct component choose an equation in its prime ideal not in that of V_j and multiply them. Apply the polynomial Euler operator f(E)^2, with E_i=x_i partial_(x_i), to F_V. It multiplies each lattice coefficient by f(point)^2, kills other infinite components, and produces, up to finite corrections, the chosen quadratic weighted by the nonzero polynomial
$$
P_j(n)=f(a_j n^2+b_j n+d_j)^2.
$$
The operation lies in M by differential closure. Removing the rational monomial factor and finite corrections (after finite monomial cover) gives the weighted periodic theta of section 3. Section 3 and the rank-two monomial-coordinate argument of section 2 show that its mixed field is algebraically equivalent to the unweighted component field. Thus the latter is algebraic over M for each j. This proves the algebraic equivalence of M and C and transfers (1) to the single union series. In particular no accidental cancellation between components can lower its mixed degree.

For any algebraically closed characteristic-zero K, the formal integer-point series and all its jets have rational coefficients. For any finite family of such jets, a polynomial algebraic relation over K(x), after denominators are cleared, is a finite linear dependence of evaluated differential monomials whose coefficient vectors are rational. Expand the finitely many K coefficients in a Q-linearly independent basis of their finite-dimensional Q-span to obtain a nonzero relation over Q(x); conversely a rational relation persists. Thus all finite algebraic-independence ranks and the mixed field transcendence degree agree over Q, C and K. The proof over C applies to the actual formal series because the theta expressions converge on a punctured unit polydisk (with a finite correction) and extend to the common connected logarithmic tube; analytic identities and nonidentities there are exactly those of the corresponding germs. This finishes the geometric formula. If the all-affine-curve classification's other branches are used, obstructing components give infinite degree; finite-support or all-line sets give zero. No higher-dimensional classification is claimed here.

## 8. Prior work, scope, and proof audit

The basic one-variable modular independence, classical elliptic addition and torsion/isogeny theory, and the one-direction theta field of degree six over C(q,z) are established inputs, not new discoveries. Nesterenko's 2002 chapter (printed pp.164–165) already gives a function field of absolute transcendence degree eight including the two exponential base variables, containing all rational argument/modulus transforms of a single theta direction. In particular the r=s=1 case of our rational-change lemma is classical. Relevant sources:

* Yu. V. Nesterenko, "On the Algebraic Independence of Numbers", in G. Wüstholz, *A Panorama in Number Theory* (Cambridge, 2002), pp.148–167, especially 164–165. The source text was inspected; the PDF screenshot endpoint was inaccessible. This is an explicit functional result, distinct from the subsequent special-value conjecture.
* NIST DLMF, [23.6](https://dlmf.nist.gov/23.6) (theta/elliptic constants), [20.7](https://dlmf.nist.gov/20.7) (theta identities and modular inversion), [23.10](https://dlmf.nist.gov/23.10) (Weierstrass addition and duplication). Standard Ramanujan and Mahler–Rankin inputs as cited in the reviewed periodic-mask theorem.
* C. Elsner and Y. Tachiya, "Algebraic results for certain values of the Jacobi theta-constant theta_3(tau)", Math. Scand., DOI 10.7146/math.scand.a-105465, and the later special-value literature concern theta constants; these should not be confused with the full functional mixed field considered here.
* Concurrent A96/A85/A118 periodic-mask lower/upper proofs and A118 all-affine-curve classification are pinned in sections 1–2. A85 independently completed the full qualitative curve classification in `full-affine-curve-classification-agent85.md` (blob `50fe6a317ac5a51adf7c7e809003108d4975eb60`) with a different two-pole proof. A117 independently ACCEPTed both qualitative proofs and gave its own reconstruction (`af2cf1048061120bc41f2a11662f46a434ec4804`). Their qualitative trichotomies are concurrent, credited, and not additional counts; the exact arbitrary-direction rank formula here refines all of them.

Scoped searches for multiargument theta functional differential-field rank, quadratic tensors, distinct modulus directions, and Bell–Chen unions located the classical single-direction theorem and special-value work, not the general rank sum (1). This is only preliminary negative evidence, not an exhaustive external priority clearance. The material new steps claimed here are the polynomial-weight field invariance, the symmetric-square rank via the sigma parallelogram law and quasi-period lower bound, the exposed-cusp Gaussian/Fourier separation of different rays, and the exact recovery of a union field. These should be independently reviewed, especially the nonflat analytic expansion in section 6 and the use of component filters in section 7. No new original-open-problem count is proposed.

### Arithmetic formal checks

[`ThetaRank118.lean`](../sims/ThetaRank118.lean), exact blob `1e2654f58042ba60bd9745cfcc5779d1b8096b9b`, has nine strict Lean 4.36.0-rc2 axiom reports, standard axioms only. It checks the integer-valued polarization symmetry, oddness, midpoint, additivity and diagonal on every finite-rank integer lattice, plus the integer analog of distinct cusp rates, Gaussian exponent expansion, example tensor independence, and affine reparametrization scalar identity. These are arithmetic support lemmas, not an end-to-end formalization of elliptic functions, fields or analytic expansions. Both the exact joint theorem and its companion priority are still awaiting independent review.
