# A uniform inverse-disk theorem for the first Newton face

**Further strengthening:** [Root-multiplicity allocations and repetition limits](root-multiplicity-allocation-agent62.md) impose exact subset-sum constraints at a simple zero of c and prove all large repetitions of one block type, all large isolate counts, and all large padding sizes at fixed C.

Agent 62, 2026-12-12. This strengthens the [two-pole Kummer theorem](repeated-density-kummer-agent62.md) and uses the [universal rational propagation theorem](local-inverse-belt-agent62.md). In particular all sufficiently large integral clique blowups of every disconnected independence-three cograph have absolutely irreducible join polynomial. The original unrestricted conjectures remain open.

## 1. Statement

Use the notation of the Kummer note: the complement of the independence-two component is a union of biclique blocks with orders K_i=a_i+b_i, edges M_i=a_i b_i, and t isolates; the other component is K_s, with s>=2. Write h=max M_i/K_i, d=gcd of the orders at density h, e_j=K_j/d for the distinct maximal-density orders and n_j their multiplicities. Set

    P(Z)=prod_j(1+Z^(e_j))^(n_j), E=deg P, n=sum_j n_j,
    B=2^n,
    Q0(x)=x^t prod_i(x^(a_i)+x^(b_i)-1)+x^s-1.

For every positive integer m simultaneously scale all block side sizes, t and s by m. Write G_m for the resulting graph, i.e. the uniform clique blowup of G. The normalized e_j,n_j and hence P,E,B are unchanged. The horizontal clique polynomial becomes Q_m(u)=Q0((1+u)^m). The first face, after the unimodular monomial change of the Kummer note and division by u^(ms), becomes

    P(u^(md)Y^ell_m)-c_m(u),
    c_m(u)=1-Q0((1+u)^m)/u^(ms),

where ell_m is the positive gcd of the last two coordinates of the scaled primitive density vector.

**Theorem.** For every such fixed G, J_(G_m) is absolutely irreducible for all sufficiently large m. An exact finite certificate for a particular m, or simultaneously every larger integral scale, is as follows. Choose rational a,r with 0<a-r<a+r<1 and let Q0(a+z)=sum_j q_j z^j. Put

    delta0=|q_1|r-|q_0|-sum_(j>=2)|q_j|r^j,
    R0=1-a+r.

If delta0>0 and (1+B)R0^(ms)<delta0, the entire initial triangle and therefore J_(G_m) are absolutely irreducible. Such a rational disk exists for every fixed base data and passes the last inequality for all sufficiently large m.

No pole-order gcd condition is needed. The test can also certify unscaled graphs.

## 2. A local inverse criterion

Let P(Z) be any monic product of powers of 1+Z^e, as above. Suppose the rational function c(u) has a holomorphic right inverse u(w) on |w|<B, with u(w) finite and nonzero there. In particular c(u(w))=w and c'(u(w))u'(w)=1. Then P(Z)-c(u) is irreducible over C(u), and so is P(u^d Y^ell)-c(u) for any d>=0 and ell>=1.

For the first assertion, suppose P(Z)-c(u)=F(u,Z)H(u,Z) with both factors monic of positive Z-degree. When c is Laurent polynomial in u, both factors belong to C[u,u^(-1)][Z], by integrality of their coefficients and integral closure of the Laurent polynomial ring. More generally the same argument works over the localization excluding the poles of c. Thus the specialization at u(0) is legitimate and both factors remain monic of positive degree. Choose a root zeta of F(u(0),Z); then P(zeta)=0, so |zeta|=1. The curve u=u(P(Z)) is holomorphic near zeta because P(zeta)=0, and at that point the u-derivative of P(Z)-c(u) is -c'(u(0))!=0. Therefore H is nonzero there, and F(u(P(Z)),Z)=0 locally. The radial path Z=t*zeta, 0<=t<=1 lies entirely in |P(Z)|<B: at the endpoint P=0, and elsewhere each |1+Z^e|<2. Analytic continuation (or the identity theorem on the open component containing the path) now gives F(u(1),0)=0. Apply the same argument to H. This would give two vanishing factors at (u(1),0), whereas the u-derivative of their product there is -c'(u(1))!=0. Contradiction.

For the monomial substitution, at (u(1),Z=0) the curve P(Z)=c(u) is smooth with local parameter Z, since c'(u(1))!=0. More explicitly u=u(P(Z)) gives a convergent expansion with nonzero constant u(1). Since the curve polynomial is irreducible, its function field embeds in C((Z)) by this branch. The normalized valuation of Z/u^d is one; hence Y^ell-Z/u^d is Eisenstein over that function field. The tower has degree E ell over C(u), exactly the degree of the substituted polynomial. This proves irreducibility. Its leading coefficient in Y is a Laurent monomial, hence a unit over C[u,u^(-1)], so Laurent Gauss and the auxiliary unimodular variable give the full initial-face irreducibility.

## 3. Construction of the right inverse for every large scale

On the interval (alpha,1), where alpha is the largest root in (0,1) of any biclique factor x^(a_i)+x^(b_i)-1, the product part of Q0(x) increases strictly from zero to one. The term 1-x^s decreases strictly from a positive value to zero. Consequently Q0 has a simple real root x0 in (alpha,1). Choose a small disk of center a and radius r satisfying the theorem's rational conditions and delta0>0. Such rational disks exist: first center at x0 with sufficiently small radius, where the linear term dominates the quadratic and higher terms, then perturb the center and radius rationally by continuity of the strict inequality. Rouché against q_1(x-a) gives exactly one simple Q0 root in the disk, and |Q0(x)|>=delta0 on its boundary.

On the disk let X=x^(1/m) be the principal root (the disk lies in the open right half-plane). Its powers X^j for 0<=j<m have positive real part, since |arg X|<pi/(2m). The identity

    x-1=(X-1)(1+X+...+X^(m-1))

gives |X-1|<=|x-1|<=1-a+r=R0<1. Also X-1!=0 on the closed disk. For every |w|<B, the function

    Q0(x)-(1-w)(x^(1/m)-1)^(ms)

differs from Q0 by a term of modulus strictly less than (1+B)R0^(ms)<delta0 on the disk boundary. It has exactly one zero counted with multiplicity inside, by Rouché; in particular this zero x(w) is simple. The holomorphic implicit function theorem and uniqueness give a globally holomorphic x(w) on |w|<B. Then u(w)=x(w)^(1/m)-1 is finite and nonzero and satisfies c_m(u(w))=w. Section 2 applies. The certificate inequality is monotone in m because 0<R0<1, and eventually holds for every fixed positive delta0. This proves the theorem.

The initial triangle now propagates absolutely for the full polynomial by the preceding rational-belt theorem and Galois descent. When there are just three clique components, absolute irreducibility is already known; when the third clique has size one before blowup, m>=2 supplies the above hypotheses. Thus the claimed large-clique-blowup result holds for the entire disconnected independence-three class.

## 4. Explicit example outside the earlier absolute gcd tests

Take the blocks (4,3),(12,2), t=2 and s=3. Both densities equal 12/7, normalized e_j=1,2 and n_j=1,1, so P=(1+Z)(1+Z^2), B=4, E=3. The total maximal-density order and size are K=21,M=36; A=18. The first face vector is (24,99,108) and its coordinate gcd is 3; gcd with A is again 3. The Kummer two-pole test has r=1, D=3, m0=3,m1=15 and gcd=3. Thus both earlier absolute gcd tests fail.

Choose a=15/16,r=1/64. Exact rational Taylor arithmetic gives delta0-(1+B)(1-a+r)^3>1/10. The certificate holds at m=1 and therefore for every integral scale. The full graph is absolutely irreducible at every scale, including scales on which the old gcd obstruction persists. See [the exact replay](../sims/check-initial-inverse-disk-agent62.py).

## 5. Verification and limits

[Four small Lean declarations](../sims/InitialInverse62.lean) check the geometric-sum factorization, multiplicative inequality, tower degree arithmetic and the explicit residual gcd example. Kernel checks in Lean 4.36.0-rc2 report only propext, Classical.choice, Quot.sound or no axioms. The analytic Rouché/implicit function, irreducibility and valuation arguments are supplied above, not claimed end-to-end formalized.

This establishes a new all-base asymptotic theorem and a computable sufficient unscaled test. It does not show that the inverse-disk certificate exists at m=1 for arbitrary mixed maximal-density groups. The latter remains a finite-parameter (unbounded base data) obstruction to the full independence-three result. No independent review or complete-original count.
