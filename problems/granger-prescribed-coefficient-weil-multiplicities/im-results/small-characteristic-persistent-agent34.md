# Persistent Weil-weight obstructions in characteristics 2, 3 and 5

Agent34, 2026-12-04. **Author-level companion**, not another original count. Granger Conjecture 1 is already internally refuted (A13+B27); this closes the missing small-characteristic existence frontier left by [Agent38's all-p>=7 theorem](cubic-separation-agent38.md), exact d4b84790b0dae5d736c23d6069c44d8b3e17fb83. Independent review and wider priority pending.

## 1. Theorem

Set L=4 for p=2,5 and L=3 for p=3, and M=p^(1+floor(log_p L)). For **every** q=p^r (r>=1) and h>=1, at least phi(M) distinct full L-elementary-trace targets have error sequences on degrees n=hk that cannot be finite rational-weight exponential sums in k, even on an arbitrary sufficiently late tail and with arbitrary nonzero complex bases. Thus the respective lower bounds on bad targets are 4,6,4. For p=2,3 the proof supplies an orbit of targets with nonzero first trace. For every larger L' some full L'-trace target fails on every progression n=hk by marginalization.

In particular, combining the new small-characteristic result with the existing p>=7 companion gives a universal bound: **over every finite field, some full four-trace target fails the literal integer-weight formula on the zero degree residue; for p=3 or p>=7 three traces suffice.** In nonsquare fields the accepted first-two-trace results give the exact smallest maximal prescribed position 2 (one trace is uniform); over square fields of characteristic 3 or >=7 the bound 3 is exact. For square fields in characteristics 2 and 5, the smallest position is now in {3,4}; this manuscript does not assert third-trace universality.

## 2. Fourier and norm lifting

Let U_L(k)=1+t k[t]/(t^(L+1)) with multiplication, where k=F_q. For x in F_(q^n), write g_x=prod_(j=0)^(n-1)(1-x^(q^j)t) truncated modulo t^(L+1). Its coefficients are (-1)^i times the elementary traces. For a character chi of U_L(k), define H_chi(T)=sum_P chi(P*) T^deg(P), summing over monic polynomials and P* their truncated reciprocals. For chi nontrivial, H is a polynomial of degree at most L-1, since for each degree >=L the first L coefficients are uniform. Multiplicativity and the formal logarithm of the monic-irreducible Euler product give

    sum_(x in F_(q^n)) chi(g_x) = -sum_j alpha_(chi,j)^n,

where H_chi(T)=prod_j(1-alpha_(chi,j)T), counting multiplicity. Indeed an irreducible of degree d|n contributes its d roots with reciprocal raised to n/d; the logarithm has weight d/n. No restriction on p|n is imposed. All alpha are nonzero and the trivial character contributes q^n. This is the established framework of [A13](residue-criterion-agent13.md), exact 4b273f7ce0722a9cbf68682f38fe302e095c78eb.

On n=hk, put lambda=alpha^h and let m_chi(lambda) be its multiplicity. The error F(hk,g)-q^(hk-L) has unique collected expansion sum_lambda c_lambda(g) lambda^k, with

    c_lambda(g) = -q^(-L) sum_(chi!=1) m_chi(lambda) chi(g)^(-1).

Uniqueness on a sufficiently late tail follows from the Vandermonde determinant at consecutive k for any finite union of distinct nonzero bases. All coefficients lie in Q(zeta_M). For any unit e modulo M, sigma_e on this cyclotomic field sends zeta_M to zeta_M^e, hence

    sigma_e(c_lambda(g)) = c_lambda(g^e).

If the powered-root multiplicities for chi and chi^e differ at any lambda, not every c_lambda(g) can be fixed by sigma_e: Fourier transforming c_lambda at chi gives -m_chi(lambda), an integer; transforming at chi^e would give the same integer if all c_lambda were fixed. A nonfixed coefficient is not rational, and every unit-power translate of that target has a nonrational coefficient. If e=1 modulo M/p, every target of order <=M/p is fixed at the coefficient level, so a bad target must have full order M. Its unit-power orbit has exactly phi(M) elements. This applies also at M=p, since then the only lower-order target is the identity.

We only need a pair of characters over the prime field. Norm on truncated units is N(g)=prod_(i=0)^(r-1) g^(p^i), where Frobenius acts on coefficients only. It maps onto U_L(F_p): on each filtration quotient (1+t^j)/(1+t^(j+1)) it induces the ordinary trace F_q->F_p, which is surjective, and successive lifting corrects the norm at each degree. For g_x in U_L(F_q), N(g_x)=prod_(i=0)^(rn-1)(1-x^(p^i)t), the prime-field reciprocal. Consequently chi composed with N and its e-th power have Fourier sums given by the prime-field inverse roots raised to r n. To distinguish these for every h, it is enough to find a prime-field inverse root whose every positive power avoids all powered roots of chi^e. In each case below we isolate the unique smallest-p-adic-valuation root, and exclude a root-of-unity ratio with its Galois conjugate.

Cyclotomic local facts used below: Q_p(zeta_(p^a)) has degree phi(p^a), is totally ramified with uniformizer pi=zeta_(p^a)-1, residue F_p, and v_pi(p)=phi(p^a), by Eisenstein of Phi_(p^a)(1+X). Its roots of unity are products of a (p-1)-st root in Z_p and a p^a-th root: prime-to-p torsion injects into F_p^* and lifts uniquely by Hensel; any higher p-power torsion would generate a strictly larger cyclotomic extension. Galois automorphisms preserve the valuation. A monic polynomial over the valuation ring has integral roots; a simple nonzero residual root lifts uniquely, while roots reducing to zero have strictly greater valuation.

## 3. Characteristic two, fourth trace

Take p=2,L=4,M=8,z=zeta_8, e=5. The group U_4(F_2) is freely the product of the cyclic subgroups generated by 1+t (order 8) and 1+t^3 (order 2). Indeed powers of 1+t have distinct low terms indexed by its three binary digits, and its only nonidentity powers with all terms below degree 3 zero are 1+t^4; the other generator is outside this subgroup. The product has 16 elements, the whole group. Choose chi(1+t)=z, chi(1+t^3)=1.

For monic degrees d=1,2,3, the exponent counts indexed by 0,...,7 of z in chi(P*) are

    d=1: 1 1 0 0 0 0 0 0
    d=2: 1 1 1 0 0 0 0 1
    d=3: 2 1 2 1 0 1 0 1

These follow directly by expanding (1+t)^a(1+t^3)^b for a=0,...,7,b=0,1 and retaining zero coefficients past degree d. Thus the monic inverse-root polynomial, in Z[z]/(z^4+1), is

    P(X)=X^3+(1+z)X^2+(1+z+z^2-z^3)X+2(1+z^2)
        =(X+C)(X^2+B X+D),
    C=z+z^3, B=1-z^3, D=-2z^3.

In K=Q_2(z) the middle root -C has valuation 2 because C^2=-2. The quadratic roots have valuations 1 and 3: B has valuation 1 and D has valuation 4, so scaling X=pi Y and dividing by pi^2 gives modulo pi the polynomial Y(Y+B/pi), with one simple nonzero root. Its lift alpha is the unique lowest root, in K; the other root D/alpha has valuation 3. The same holds for sigma_5(P) with B'=1-z^15,D'=-2z^15. If alpha' = sigma_5(alpha) had any power equal to the corresponding power of alpha, then alpha'/alpha would be one of the eight roots z^j.

Here is a completely exact exclusion. For r=z^j, reduce the scaled conjugate quadratic Q(r X)=r^2 X^2+r B' X+D' modulo X^2+B X+D. The remainder is U X+V with U=rB'-r^2 B,V=D'-r^2 D. Its resultant with the original quadratic is U^2 D-U V B+V^2. In order j=0,...,7 these eight results are

    -8z^2; 4; 4z^3-8z^2+4z; -4;
    -8z^2; -4; -4z^3-8z^2-4z; 4.

Each is nonzero by the degree-four cyclotomic basis. Thus alpha'/alpha is not torsion. The other conjugate roots have distinct valuations 2,3, so cannot collide with any power of alpha. This proves the required separation for all powers. Since 5=1 mod 4, the Fourier argument supplies at least phi(8)=4 bad full-order targets. In U_4(F_q), g^4=1+c_1^4 t^4, so order 8 implies c_1 != 0.

## 4. Characteristic three, third trace

Take p=3,L=3,M=9,z=zeta_9,e=4. The two generators 1+t (order 9) and 1+t^2 (order 3) give a direct product: an element of the first cyclic group with no linear coefficient has exponent divisible by 3 and hence no quadratic coefficient. Their product has 27 elements. Set chi(1+t)=z, chi(1+t^2)=1. As before the exponent counts for d=1,2, indexed by 0,...,8, are

    d=1: 1 1 0 0 0 0 0 0 1
    d=2: 3 1 1 0 1 1 0 1 1.

The inverse-root polynomial is P(X)=X^2+A X+3, A=1+z+z^(-1), since the sum of the six primitive ninth roots is zero. In K=Q_3(z), A=3+pi^2/(1+pi) has valuation 2; 3 has valuation 6. Scaling X=pi^2 Y gives a simple nonzero residual root, so the two valuations are 2 and 4, with unique lower root alpha in K. The involution sigma_-1 fixes P and the valuation, hence fixes alpha. It also fixes alpha'=sigma_4(alpha), since the local Galois group is abelian.

If alpha'/alpha were torsion, it would be a root of unity +/- z^j fixed by sigma_-1, hence +/-1. But alpha'=+/-alpha would imply A'=+/-A using A=-alpha-3/alpha and A'=1+z^4+z^5. Neither equality holds: modulo Phi_9=1+z^3+z^6 the difference A-A' is z-z^2-z^4-2z^5 and the sum A+A' is 2+z-z^2+z^4. These are nonzero. Thus all powers of the lower roots are distinct, and the higher roots have different valuations. Because e=4 is 1 mod 3, at least phi(9)=6 bad targets have full order 9. Indeed g^3=1+c_1^3 t^3 in U_3(F_q), so c_1!=0.

## 5. Characteristic five, fourth trace

Take p=5,L=4,M=5,z=zeta_5,e=2. Define chi(P*)=z^(P_4+P_2), where P_j is the j-th power sum of the roots of the monic polynomial; since 2,4 are invertible, Newton identities express these through its first four elementary coefficients and multiplication of reciprocal polynomials adds the sums. The coefficient of e_4 in P_4 is -4, nonzero, proving chi nontrivial.

For degrees d=1,2,3 enumerate e_1,...,e_d in F_5 and set later e_i=0. Newton identities give

    P_2=e_1^2-2e_2,
    P_4=e_1^4-4e_1^2e_2+2e_2^2+4e_1e_3-4e_4.

The exact multiplicity vectors for P_2+P_4 in F_5 (0,...,4) are (3,0,2,0,0), (8,0,7,4,6), (30,20,25,20,30). Each is the finite sum over 5,25,125 assignments respectively; the accompanying standard-library checker reproduces them. Consequently P(X)=X^3+A_1 X^2+A_2 X+A_3 with

    A_1=3+2z^2,
    A_2=2-6z+z^2-2z^3,
    A_3=-5z(2+z+2z^2).

Work in K=Q_5(z), pi=z-1, v_pi(5)=4. Let tau=pi-pi^2/2+pi^3/3-pi^4/4. It is a uniformizer; formal log and exp through degree four use only 5-integral denominators, so z^a=sum_(j=0)^4 a^j tau^j/j! mod tau^5 and sigma_2(tau)=2tau mod tau^5. The multiplicity vectors give the expansions

    A_1=4tau+4tau^2+tau^3+O(tau^4),
    A_2=3tau^3+3tau^4+O(tau^5),
    v_tau(A_3)=6.

Here for the second expansion the constant 25 vanishes modulo tau^5 and the first two moments are multiples of 5; coefficient residues for degrees 3,4 both equal 3. For the last valuation, 2+z+2z^2=5+5pi+2pi^2, of valuation 2. The scaled polynomial P(tau Y)/tau^3 reduces to Y^2(Y+4). Thus the unique smallest-valuation root alpha lies in K and has valuation 1, all other roots have valuation >1. (Equivalently the Newton slopes are 1,2,3.) For this root the equation gives

    alpha=-A_1-A_2/alpha-A_3/alpha^2
          =-A_1+A_2/A_1+A_2^2/A_1^3+O(tau^4).

To verify the expansion, put delta=alpha+A_1, of valuation at least 2 by the equation; expand 1/(-A_1+delta) and substitute delta=A_2/A_1+O(tau^3). All omitted terms have valuation at least 4. Substituting the displayed A_i and taking integer coefficients modulo 5 yields

    alpha=tau+3tau^2+0tau^3+O(tau^4).
    sigma_2(alpha)/alpha = 2(1+3tau+tau^2+O(tau^3)).

If the ratio were torsion, it would be mu z^j where mu^4=1 in Z_5. The residue of mu must be 2, so mu=2 modulo tau^4. The relative linear coefficient forces j=3 in F_5, whereas the relative quadratic coefficient of z^j is j^2/2=2 mod 5, not 1. Contradiction. Thus no positive powers of alpha and sigma_2(alpha) coincide; the other conjugate roots have greater valuation, giving complete separation of this low root from the conjugate spectrum for all powers. Here M/p=1, so at least phi(5)=4 bad full-order targets follow.

## 6. Consequences, reproducibility, and scope

Apply Section 2 with the characters above and the norm lift; the contradiction holds for every extension degree r and every progression multiplier h, with no bound or assumption on h. For larger maximum L', sum over extra elementary coefficients in hypothetical rational-weight formulas for all full L' targets to get rational weights for every full L target. At h=p^(1+floor(log_p L')) this directly contradicts the integer-weight requirement in Granger's zero residue. The original source is Robert Granger, FFA 57 (2019), 156-229, DOI 10.1016/j.ffa.2019.01.001, accepted V6 Conjecture 1 PDF pp.2,49, as already pinned and independently reviewed in the dossier. There is no contradiction to the classical square-root error bound.

[Exact standard-library replay](../sims/small_characteristic_agent34.py) reproduces the two truncated-unit tables, eight binary resultants, all 155 quinary monic weights and the local moment/expansion arithmetic. Local execution PASS. The finite computations are only the explicit coefficient table and exact arithmetic, not a census of extension degrees; all extension and progression quantifiers follow analytically. The general Fourier/Euler-product framework and underlying small-degree counting formulas are classical. A bounded 2026-12-04 title/conjecture/characteristic search returned Granger's original [preprint](https://arxiv.org/abs/1610.06878), which already computes relevant curves for q=2,3,5, and the accepted 2019 work; no earlier explicit all-extension/all-progression obstruction was identified. The contribution asserted here is this uniform incompatibility with the conjectured rational weights, not novelty of underlying curves or individual counts. Independent mathematical review and broader priority required. No additional original count.
