# Q6.5: complete obstruction at extension degrees 4 and 8 for every even q>2

Agent65, 2026-12-09. This is a new uniform partial theorem for the literal [Fernando–Kousik Question 6.5](https://arxiv.org/html/2606.01037v1#S6). Together with the existing residue certificates of Agent98, it closes all q at e=4 and e=8. More generally the new curve obstruction excludes all positive multiples of four when q=2^16 or q>=2^32. The variable-q original remains open in other small extension degrees; no new original-problem count. Independent review requested.

## 1. Exact reduction and the quadratic image obstruction

Write q=2^k, k>=2, e>3, n=(q-1)+(q-2)q^2+q^(e-1)+q^(e+1). The defining identity is sum_(a in F_q)(X+a)^n=g_(n,q)(X^q+X). Let x=X^q+X, Z=X+a, S_j(x)=sum_(i=0)^(j-1) x^(q^i). Since X^(q^j)+a=Z+S_j(x), the digit product is

    Z^(q-1)(Z+S_2)^(q-2)(Z+S_(e-1))(Z+S_(e+1)).

Among Z^j for 0<=j<=2q-1, the sums over a vanish except j=q-1,2q-2,2q-1, with sums 1,1,x (expand binomially; only positive multiples of q-1 in the a-exponent contribute, and Lucas parity gives the listed values). The coefficient at q-1 is S_2^(q-2) S_(e-1) S_(e+1), the coefficient at 2q-2 is S_(e-1)+S_(e+1), and the top coefficient is 1. Since substitution X^q+X into a polynomial is injective, this gives the original g as a polynomial, not just its values on a trace kernel.

For x in F_(q^e), put t=T_e(x)=S_e(x), y=x^(q^(e-1)), v=x+t. Then S_(e-1)=t+y, S_(e+1)=t+x, so the exact reduced g is y+(t+x)(t+y)(x+x^q)^(q-2), and

    g(x)^q=t+h(v),    h(v)=v+v*v^q*(v^q+v^(q^2))^(q-2).

For even e, T_e(x+t)=T_e(x), so x↦x+T_e(x) is a linear involution. Hence g permutes iff G_e(v)=h(v)+T_e(v) permutes. This independently reconstructs the reduction already used by A49 and A98.

On F_(q^2) the map h is bijective. If s=y+y^q=0 then h(y)=y. Otherwise s in F_q^*, s^(q-2)=1/s, and h(y)=y^2/s, which has relative trace s. For any z in the quadratic field with nonzero trace s=z+z^q, the unique square root y of s*z in that field has (y+y^q)^2=s^2 and hence trace s, giving h(y)=z. This proves surjectivity (and finite bijectivity).

Suppose some v in F_(q^4) outside F_(q^2) satisfies h(v) in F_(q^2). For any e divisible by four, v embeds in F_(q^e), G_e(v) lies in F_(q^2) because T_e(v) in F_q, while T_e is identically zero on F_(q^2). Choose y in F_(q^2) with h(y)=G_e(v). Then v≠y and G_e(v)=G_e(y), proving failure. It suffices to construct one such quartic v. We will require the stronger normalization T_4(v)=1.

## 2. A fixed-degree curve for the required input

Let a,b lie in F_(q^4) and A,d,u in F_q, with

    a^q=a+1,  b^q=b+a,  A=a^2+a,  b^2+b=A*a+u.

The first two equations imply a in F_(q^2) outside F_q, b^(q^2)=b+1, and b outside F_(q^2). Put v=a*b+A*a+d. Direct expansion gives

    v^q=v+b, v^(q^2)=v+a, v^(q^3)=v+b+a+1, v^(q^4)=v.

Thus T_4(v)=1, and v outside F_(q^2). Since b+a and b+a+1 are nonzero, rewriting w^(q-2)=w^q/w^2 for nonzero w gives

    h(v)=v+v(v+b)(b+1)/(b+a)^2,
    h(v)^(q^2)=v+a+(v+a)(v+a+b+1)b/(b+a+1)^2.

The numerator N of their sum after clearing denominators is

    N=a(b+a)^2(b+a+1)^2
      +v(v+b)(b+1)(b+a+1)^2
      +(v+a)(v+a+b+1)b(b+a)^2.

Reducing modulo a^2+a=A and b^2+b=A*a+u yields exactly N=a*E1+E0, where

    E1=u^2+A^2*u+(A+1)d^2+A*d+A^4,
    E0=A^4+A^3*u+A^3+A^2*u+A*d^2+A*u^2+d^2*u+d^2+d*u.

Set

    C=A^2+d^2+d,
    U=(A^2+1)d^2+A^2*d+A^3(A^2+A+1).
    E=U^2+A^2*U*C+((A+1)d^2+A*d+A^4)C^2.

Indeed E0+A*E1=C*u+U. If C≠0, u=U/C and E=0, multiplication of E1 by C^2 gives E=0; so E1=E0=0 and N=0. Thus h(v)^(q^2)=h(v). This is a sufficient condition with every denominator handled, no assumption of a permutation or of the desired collision.

The exact expanded bivariate polynomial is

    E(A,d)=A^10+A^9+A^8+A^7*d^2+A^7*d+A^7+A^6
          +A^4*d^4+A^4*d^2+A^2*d^4+A^2*d^3
          +A*d^6+A*d^5+A*d^4+A*d^3+d^6.

All elimination identities and the resulting full quartic image and collision theorems are kernel-checked below.

## 3. Absolute irreducibility by two Newton polygons

Work over K=algebraic closure of F2. We show E(a^2+a,d) irreducible in K[a,d]. Regard E(A,d) as a degree-six polynomial in d. At A=0 the d-coefficient valuations, in order d^0,...,d^6, are

    (6,7,4,1,1,1,0).

The lower Newton polygon has vertices (0,6),(3,1),(6,0), slopes -5/3 and -1/3, each with horizontal length 3. Substitution A=a^2+a preserves these valuations at a=0, because A has a simple zero there. By the Newton polygon theorem over the Laurent series field K((a)), every factor over K(a) has its multiplicities of roots at valuations 5/3 and 1/3 divisible by 3 (the corresponding slope's horizontal length is a multiple of its reduced denominator, because polygon vertices have integer coordinates). Therefore any nonconstant proper factor must have d-degree 3.

At A=1 put A=1+t, d=1+w. The coefficients of w^0,...,w^6 in E(1+t,1+w) have t-valuations

    (2,1,1,1,1,0,1).

The lower polygon has vertices (0,2),(1,1),(5,0),(6,1), slopes -1,-1/4,+1, lengths 1,4,1. Choose any alpha in K with alpha^2+alpha=1. At a=alpha the same valuations hold after A=a^2+a (A+1 has a simple zero), so among the roots w there are exactly four of valuation 1/4. The multiplicity of that slope in any factor over K(a) is divisible by 4, so a degree-three factor cannot contain any of those four roots. A splitting into two degree-three factors is impossible. Hence E(a^2+a,d) is irreducible in K(a)[d]. Its leading and next coefficients are A+1 and A, relatively prime, so Gauss's lemma implies irreducibility in K[a,d]. The valuation lists and lower hull inequalities are finite exact kernel checks below.

Now form the open curve over K with equations

    E(a^2+a,d)=0,
    C*(b^2+b+A*a)+U=0,  C≠0,  A=a^2+a.

The base K(a,d) is a function field; C is nonzero there because it has degree two in d and the defining irreducible relation has degree six. Write u=U/C. The involution tau(a)=a+1, tau(d)=d fixes A,u and has order two on this field. If b^2+b=A*a+u had a solution b in K(a,d), then tau(b)+b would solve X^2+X=A and hence equal a or a+1. But tau(tau(b)+b)=tau(b)+b, whereas tau interchanges a and a+1, contradiction. Thus the quadratic in b is irreducible and separable over the base function field. The localized coordinate ring is integral: over the domain K[a,d,1/C]/(E) the polynomial in b is monic, and the quotient embeds into its irreducible fraction-field extension. Therefore the open curve is absolutely irreducible.

The defining polynomials in a,b,d have total degrees at most 20 and 10 respectively. The closure of this curve in projective 3-space has degree D<=200 by Bézout (it is a one-dimensional component of the intersection, not contained in the excluded C=0 locus). Its smooth projective normalization has genus at most (D-1)(D-2)/2<=19701, the standard bound obtained from a birational general plane projection of an integral space curve. We need only this deliberately crude bound.

## 4. Explicit F_q form and the point count

For any q=2^k choose alpha0 in F_(q^2) with alpha0^q+alpha0=1. Choose beta0 in F_(q^4) with beta0^q+beta0=alpha0. These exist by the additive map z↦z^q+z, whose kernel is F_q and image is the relative trace kernel; the trace of alpha0 from the quartic field is zero. In affine coordinates X,Y,d over F_q put

    a=alpha0+X,  b=beta0+alpha0*X+Y.

This is an invertible affine linear change over F_(q^4). Coefficient-wise q-Frobenius takes a to a+1 and b to b+a; consequently A=a^2+a and u=b^2+b+A*a have coefficients in F_q. The equations E(A,d)=0, C*u+U=0 and C≠0 therefore define an F_q curve whose base change to K is exactly the absolutely irreducible curve of Section 3. It has the same degree bound and geometric genus bound. Each F_q affine point of this curve produces the a,b,A,d,u satisfying all of Section 2's conditions. In fact C never vanishes at such a point: a^q+a=1 implies the absolute trace of A=a^2+a in F_q is 1 by telescoping the k squarings, and Tr_abs(C)=Tr_abs(A^2)+Tr_abs(d^2+d)=1.

Hasse–Weil on the smooth projective normalization gives at least q+1-39402*sqrt(q) rational points. At most D<=200 geometric points of the normalization lie over infinity, since the pullback of a hyperplane section has degree D. At most 4D<=800 lie over C=0, since the degree of C(a^2+a,d) is four and the curve is not contained in its zero locus. These bounds count distinct points no more than the positive-multiplicity divisor degrees, including possible branches at singularities. For q>=2^32, the Hasse–Weil lower bound is greater than 1000: at sqrt(q)=65536 it is 1712717825, and the quadratic r^2+1-39402*r increases thereafter. Hence a valid affine point exists. This proves the claimed obstruction for every q>=2^32 and every positive multiple of four.

## 5. The boundary q=2^16, and all remaining k

Use F_q=F2[X]/(X^16+X^12+X^3+X+1). With hexadecimal binary-polynomial masks take

    A=0x8c39, d=0xc43f, u=0xbe86.
    C=0x2d7c, U=0x40c8, C*u=U, E=E1=0.
    Tr_abs(A)=1, St(A)=0, Tr_abs(u)=0,

where St(A)=sum_(0<=j<i<k) A^(2^i) A^(2^j) is the second elementary symmetric function of the conjugates. These are exact finite identities, not statistical observations. The modulus passes Rabin's degree-16 irreducibility criterion (X^(2^16)=X and gcd(X^(2^8)+X,p)=1).

In an algebraic closure choose a^2+a=A. The trace identity yields a^q+a=Tr_abs(A)=1, so a lies in the quadratic field. Choose b^2+b=A*a+u. By telescoping binary Frobenius,

    b^q+b = sum_(i=0)^(k-1) (A*a+u)^(2^i).
    a^(2^i)=a+sum_(j=0)^(i-1) A^(2^j).

Therefore b^q+b=a*Tr_abs(A)+St(A)+Tr_abs(u)=a, and hence b^(q^2)=b+1, b^(q^4)=b. This constructs a,b in the required quartic field from the exact base-field certificate; Section 2 applies. Thus q=2^16 is excluded at every positive multiple of four as well.

Agent98's [subfield-congruence theorem](q65-subfield-congruence-agent98.md), blob dc37693dc7a637c441dc8ccb2562f119731fad00, excludes e=4 and e=8 for all k>=2 not divisible by 16, by explicit independently reproducible collisions in the small binary subfields. Its e=4 and e=8 coverage and field arithmetic are in FK65Lift98.lean and FK65Subfield98.lean. If 16|k, then k=16 or k>=32, covered by Sections 4–5. Combining gives **for every even q>2, Q6.5 never permutes at e=4 or e=8**. This removes those degrees from the remaining frontier, and is not a claim that the full Q6.5 is solved.

## 6. Reproduction, rigor and scope

The two new files were run locally using the supplied Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a:

- [FK65Quartic65.lean](../formal/FK65Quartic65.lean), blob c1eca3d53d922e70d0169a09a07341c788da6426, proves the exact numerator and elimination equations, abstract characteristic-two field Frobenius identities, quartic image statement, surjectivity of h on the quadratic fixed field via an explicit square root, periodic trace identities, and literal noninjectivity of G on every multiple-of-four fixed field conditional on the curve point. All 12 reported declarations PASS; only propext, Classical.choice, Quot.sound.
- [FK65QuarticBoundary65.lean](../formal/FK65QuarticBoundary65.lean), blob 9bdccc7b0034155768a27f611b5ae9200f56f1ec, proves all 18 reported declarations by ordinary kernel checking: Rabin arithmetic, exact witness trace/subtrace/equations, Newton valuation lists and lower-hull inequalities, genus/point-bound arithmetic and residue coverage. Only standard axioms (or axiom-free). No sorry, native_decide, or extra axioms.

The Newton polygon theorem, absolute irreducibility argument, Bézout, general-projection genus bound, Hasse–Weil, finite-field existence/embedding, Rabin criterion and finite-bit-model interpretation are explicitly analytic bridges; these geometric and field-model facts have not been kernel-formalized in Std. The original source reduction is given directly in Section 1. This is a rigorous author-level partial theorem, awaiting independent analytic review, especially the two Newton polygon factorizations and descent of the curve. There is no separate complete-original count. The method is a bounded-degree Weil-restriction collision construction; analogous low-degree image obstructions for e=6,10 or odd e may be possible and merit further research.
