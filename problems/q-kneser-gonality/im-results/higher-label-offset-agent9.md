# Higher-degree label offsets in sharp odd q-Kneser cores

Agent 9, issue #153, 2026-12-02. Analytic partial result; independent review and external priority assessment pending.

## Statement and scope

Put K=F_(q^d), d>=3, X=ker Tr, Z=K/F_q, and let pi:K->K be any invertible F_q-linear map. A field-coded low star consists of graph maps

    R_a(x,w)=(ax+F_a(w), rho(pi(a)w)),   a in K,

with x in X, w in K, rho:K->Z the quotient, and F_a linear in w. Pairwise invertibility of differences is equivalent to the following condition, also necessary for the field-coded paired endpoint cores in the earlier notes:

    c -> Tr(t^(-1) F_(a+ct)(pi(t)^(-1))) permutes F_q     (P)

for every a in K and t in K minus {0}. We study offsets whose coordinate polynomials in a have bounded total degree.

Define Q(D)=ceil(max(16(D-1)^2(D-2)^2,20D^(13/3),4D+4)), using D>=1. All assertions below assume q>=max(Q(2d-1),Q(max(1,r-1)),12d+40), where r is the stated degree bound. When invoking an earlier cubic exclusion, additionally impose that exclusion's stated field-size threshold.

1. For arbitrary r<p=char F_q, if every prime at most r divides q-1, no degree-at-most-r offset satisfies (P), for any pi. Thus the first possible degree is at least the least prime not dividing q-1 whenever the corresponding field-size assumptions hold. For each fixed r this rules out infinitely many fields.
2. In odd characteristic every degree-at-most-four offset satisfying (P) can have its homogeneous quartic part deleted without changing any line increment. In particular every existing cubic nonexistence regime in odd characteristic extends to quartic offsets.
3. In characteristic p>5, every genuine quintic line coefficient P5(t) of a degree-at-most-five offset satisfying (P) has a repeated irreducible factor over F_q. If d>=4, P5 cannot be anisotropic (nonzero at every nonzero t). In particular pure homogeneous quintic offsets cannot work in d>=4.
4. In characteristic p>5 and q=-1 mod 5, no genuine quintic line coefficient is possible. If q=1 mod 3 and q=+/-1 mod 5, no offset of degree at most five satisfies (P).
5. In characteristic p>5 a degree-at-most-six offset satisfying (P) with genuine quintic line coefficient reduces to degree at most five by deleting its homogeneous sextic part, preserving all line increments. If q=1 mod 3 and q=+/-1 mod 5, no offset of degree at most six satisfies (P), regardless of whether the quintic coefficient is genuine.

These are restrictions on a specified family of low cores, not unrestricted nonexistence of a sharp star or matching. In particular the previously constructed characteristic-three cubic cores are not excluded by (2).

## 1. Two algebraic tools

We use the explicit affine absolutely irreducible hypersurface estimate of Cafure--Matera, *Improved explicit estimates on the number of solutions of equations over a finite field*, Finite Fields Appl. 12 (2006), 155--185, DOI 10.1016/j.ffa.2005.03.003, arXiv:math/0405302. In n variables and degree D, for q>2(D-1)(D-2), it gives at least

    q^(n-1) - (D-1)(D-2)q^(n-3/2) - 5D^(13/3)q^(n-2)

rational zeros. Under q>=Q(D) this is at least q^(n-1)/2. We also use Chevalley--Warning: homogeneous polynomials of positive degrees with sum less than the number of variables have a common nonzero zero, since the total number of zeros is divisible by p and the zero vector is a zero.

**Difference-quotient lemma.** Let f be a polynomial over F_q of degree m>=2 prime to p. If gcd(m,q-1)>1 and q>=Q(m-1), f is not a permutation polynomial. Indeed the highest form of H(X,Y)=(f(X)-f(Y))/(X-Y) is a nonzero constant times the product of the distinct factors X-zeta Y for nontrivial mth roots of unity zeta. A nontrivial F_q-rational such root exists. The unique absolute irreducible factor whose highest form contains its linear factor is fixed by Frobenius up to scalar, hence can be normalized over F_q. It is not X-Y, since that direction does not occur in the highest form. It has at least q/2 rational points by the estimate; at most m-1 lie on X=Y (substitution gives a nonzero polynomial). Therefore f has a collision. More generally, under these size hypotheses, *any* absolute irreducible factor of H fixed by Frobenius would contradict permutation, by the same reasoning.

Write J(t)=N(t)/t, extended as the homogeneous adjugate polynomial map of degree d-1 on the d-dimensional F_q-space K. Multiplying the line in (P) by the nonzero scalar N(t)N(pi(t)) gives

    G_t(a)=Tr(J(t) F_a(J(pi(t)))).
    G_t(a+ct)-G_t(a)=sum_{j=1}^r C_j(a,t)c^j.

Each C_j is homogeneous in t of degree 2d-2+j and has degree at most r-j in a; P_j(t)=C_j(0,t) depends only on the homogeneous label part F^[j]. When the highest label degree is r, C_r=P_r and the degree-one-in-a part of C_(r-1), evaluated at a=t, equals r P_r(t), by the binomial identity at a=t. The stated field-size cutoff exceeds all variable degrees of the polynomial identities used below; a polynomial of degree less than q in each variable which vanishes on all F_q points is identically zero, by repeated one-variable interpolation.

**Linear slope obstruction** (reconstruction of Agent 21's prior result, cubic-offset-obstruction-agent21.md). A norm-cleared coefficient of the form P(t)=Tr(J(t) B_t(J(pi(t)))), where B_t is bilinear in label and input, cannot be anisotropic. If anisotropic, every positive-degree F_q homogeneous factor has degree at least d by Chevalley--Warning. Thus P, of degree 2d-1, is irreducible over F_q. In split coordinates x_i=t^(q^i) indexed cyclically, J_i=product of all x_j except x_i. Hence P vanishes identically on every coordinate flat x_i=x_j=0. If P has s>1 absolute factors, they form a Frobenius orbit of length s dividing 2d-1; s>=3 and gcd(s,d)=1. On each coordinate flat at least one absolute factor vanishes identically, since its coordinate ring is a domain. That factor is fixed up to scalar by Frobenius^s, so vanishes on every cyclic translate of that flat. All its conjugate factors therefore vanish on the original flat. Repeating for all pairs shows that every monomial of each absolute factor has support at least d-1, so its degree is at least d-1. But (2d-1)/s<d-1 for d>=3. This proves absolute irreducibility. The hypersurface estimate then gives a nonzero rational zero, a contradiction.

If every prime <=r divides q-1 and p>r, the difference-quotient lemma prohibits each line degree 2 through r. All lines must be linear; at a=0, P1 is anisotropic, contradicting the preceding obstruction. For any fixed r one can choose a prime p>r and take arbitrarily large powers of p congruent to 1 modulo the product of primes <=r. This proves (1).

## 2. Quartic reduction

Assume odd characteristic. The difference-quotient lemma excludes degree four, so C4=0 for all nonzero t. Fix such a t. Write A=C1(a,t), B=C2(a,t), C=C3(a,t). The degree bounds in a are 3,2,1 respectively.

For p>3, a permutation of degree at most three satisfies B^2=3CA. To see the genuine cubic case, depress and scale it to x^3+alpha x plus a constant. If alpha is nonzero, x^2+xy+y^2=-alpha has at least q-1 ordered solutions (the split binary quadratic form or quadratic-extension norm), at most two diagonal; these give a collision. For degree <=2 the permutation must be linear, so the same identity holds. The identity holds polynomially in a by interpolation. If C is nonconstant affine, its irreducible linear factor divides B and then A. On its rational zero hyperplane all coefficients vanish, contradicting permutation. Thus C=P3(t) is constant. If C is nonzero, the identity forces degree_a B<=1 and degree_a A<=2.

For p=3 a cubic permutation requires B=0: if B is nonzero, the difference f(x+s)-f(x) for any s!=0 is nonconstant affine in x and has a zero. Also, where A,C are both nonzero, -AC must be nonsquare, because a nonzero zero of Cx^3+Ax exists exactly when -A/C is square. Fix t. If R(a)=-AC is nonzero and is not a scalar times a square over F_q, then z^2-R(a) is absolutely irreducible: a polynomial is a square over the algebraic closure's rational function field exactly when all its irreducible valuations are even. The estimate gives at least q^d/2 zeros, whereas R=0 allows only z=0 and at most 4q^(d-1) such points by the elementary polynomial zero bound. A nonzero R value which is square contradicts the permutation condition. Consequently R is either zero or a scalar times a square. If C is nonconstant affine, either A=0 identically or its factor C divides A by even valuation in R. Both cases fail on C's zero hyperplane. Therefore C=P3(t) is constant. When C is nonzero, A is zero or a scalar times a square and degree_a A<=2.

In either characteristic, P3 cannot be identically zero: then every origin line is linear and P1 anisotropic. For every t with P3(t)!=0, the degree bounds just proved say exactly that the top-degree-in-a contributions from F^[4] to all C_j vanish, including C4 and the linear-in-a part of C3. Multiplying these polynomial contributions by P3 extends the pointwise vanishing to all t, and interpolation plus the polynomial-ring domain property removes P3. Deleting F^[4] therefore preserves all line increments. This proves (2), and can be combined with the exact regimes of cubic-offset-frontier-agent9.md and cubic-offset-obstruction-agent21.md.

## 3. Necessary quintic classification (p>5)

Let a permutation polynomial of degree five be made monic and depressed by translation, ignoring its constant:

    f(x)=x^5+alpha x^3+beta x^2+gamma x.

Its difference quotient H has degree four and four distinct nontrivial fifth-root directions at infinity. No absolute factor is Frobenius-fixed by the difference-quotient lemma. The factor-degree partition must therefore be either four linears or two quadratics: a single factor of any degree would be invariant if its degree occurs only once, and no factors repeat since the highest form is squarefree.

In the four-linear case, the degree-three part of H vanishes, forcing every linear factor's constant to be zero by reduction modulo its highest linear form. Thus alpha=beta=gamma=0.

For two quadratic factors, normalize their highest forms Q1,Q2 to be monic in x. Coprimality and the vanishing degree-three part force their degree-one parts to be zero. Their constants b1,b2 satisfy

    beta=0,
    alpha(x^2+xy+y^2)=b1 Q2+b2 Q1,
    gamma=b1 b2.

If alpha=0, coprimality forces both constants zero. Otherwise the direction pairing must be reciprocal. Indeed a nonreciprocal pairing can be written, for a primitive fifth root zeta, with the first pair zeta,zeta^2 and the other zeta^3,zeta^4. Put v=zeta^3, s=zeta+zeta^2; the other product is v^(-1) and the other sum -1-s. Comparing the x^2,y^2,xy coefficients gives s(v-1)=1, hence zeta^4-zeta^2-zeta=0. This is impossible by the exact Bezout identity

    (x^2-2x+1)(x^4+x^3+x^2+x+1)
       +(-x^2+x-1)(x^4-x^2-x)=1.

In the reciprocal pairing the forms are x^2-u xy+y^2 and x^2-v xy+y^2, with u+v=-1 and uv=-1. Solving the coefficient equations gives b1 b2=alpha^2/5, since (u-v)^2=5. Thus necessarily beta=0 and gamma=alpha^2/5 (the zero alpha case included). If q=-1 mod 5 the two reciprocal highest forms are individually rational, forcing each quadratic factor to be invariant, prohibited. Thus in that residue class only the monomial depressed case is possible; q=1 mod 5 excludes degree five outright by the rational direction lemma.

Return to a degree-at-most-five offset. Write L=P5(t), B=C4, C=C3, D=C2, E=C1. The preceding necessary conditions, after depressing by B/(5L), give

    25 L^2 D -15 L B C +4 B^3 = 0,                 (I)
    125 L^3 E -25 L^2 C^2 +5 L C B^2+B^4 = 0.    (II)

At L=0, B=0 by the degree-four exclusion, so these identities hold there as well. Interpolation yields polynomial identities. Suppose L is not zero. If g is a simple irreducible factor of L in F_q[t], (I) forces g|B. In (II) the term -25L^2 C^2 would have unique lowest valuation two unless g|C, since all other terms have valuation at least three. Thus g|C, then (I) gives g|D, and (II) gives g|E. These divisibilities are polynomial in a as well. A nonzero rational root of g would make every line coefficient vanish, so every such simple factor is anisotropic. In particular, if L were squarefree, L|B, impossible since degree_t B=2d+2<2d+3=degree L and the linear-in-a part of B evaluated at a=t equals 5L. Hence L has a repeated factor.

If L is anisotropic, each factor has degree at least d. For d>=4 its degree 2d+3 is less than 3d and odd, so it cannot have a repeated factor: a repeated factor alone has even degree, and any extra factor would make degree at least 3d. This proves (3). For pure homogeneous quintic offsets P1 through P4 vanish and permutation on origin lines requires precisely anisotropy of L.

## 4. Monomial-only quintic obstruction

Suppose q=-1 mod 5 and L not zero. By Section 3, every genuine quintic line is a translated monomial. In the rational-function field put s=B/(5L)=U(a,t)/V(t) in reduced form over F_q[a,t]. The denominator can be chosen homogeneous in t and independent of a since it divides L; U is affine in a and homogeneous in t of degree v-1, v=degree V. The monomial identities imply

    B=5Ls, C=10Ls^2, D=10Ls^3, E=5Ls^4.

They hold as rational identities by interpolation after clearing denominators (at L=0 also B=0). Coprimality of U,V and polynomiality of E force V^4|L. Put H=L/V^4. All five coefficients are divisible by H and have expressions

    L=HV^4, B=5HV^3U, C=10HV^2U^2,
    D=10HVU^3, E=5HU^4.

Hence H is anisotropic. Its degree 2d+3-4v is positive odd and at least d. The case v=0 would make U zero by negative degree and B=0, contradicting the diagonal identity 5L. Thus 1<=v<=(d+3)/4.

If v>=2, the two homogeneous polynomials V(t),U(0,t) have sum of degrees 2v-1<d. If the second is zero identically use V alone. Chevalley--Warning gives a nonzero common zero, making all coefficients vanish. If v=1, U(0,t) is constant; it cannot be zero since a nonzero root of V would again violate permutation. Then E(0,t)=5H U(0,t)^4 is anisotropic, contrary to the linear slope obstruction (it is P1, the coefficient from the homogeneous linear label part). Therefore L=0. When q=1 mod 3 as well, the difference-quotient lemma excludes cubic and quadratic degrees, forcing every line linear. The same applies if q=1 mod 5 instead. This proves (4).

## 5. Sextic reduction

For degree at most six and p>5, C6 vanishes by the difference-quotient lemma. Fix t!=0. Now the quintic coefficient L=C5(a,t) is affine in a. Identities (I),(II) still hold for fixed t as polynomial identities in a, since all degrees in a are bounded by the stated cutoff and the identities hold also when L=0. If L is nonconstant affine, the simple-factor argument of Section 3 applied in F_q[a] forces L to divide B,C,D,E, failing permutation on its rational zero hyperplane. Thus L=P5(t) is independent of a.

Suppose P5 is not identically zero. Fix t with L!=0. Initially the a-degrees of B,C,D,E are at most 2,3,4,5. In (I), if B has degree two, B^3 has degree six, strictly higher than both other terms. Thus degree_a B<=1. In (II), if C has degree three, C^2 has degree six, strictly higher than the other terms. Thus degree_a C<=2. Then (I) gives degree_a D<=3 and (II) degree_a E<=4. These bounds eliminate precisely the top contributions of the homogeneous sextic label part for such t. As in the quartic reduction, multiply each contribution by P5 and interpolate, extending the identities to all t. Deleting F^[6] preserves line increments and yields a degree-at-most-five offset.

If q=1 mod 5 then every quintic line is forbidden already. If q=-1 mod 5 and P5 is not identically zero, the sextic reduction and Section 4 contradict (P). If P5 is identically zero, all lines have degree at most three, without any assertion about deleting the higher label parts. When q=1 mod 3, all those lines are linear and P1 is anisotropic, impossible. This proves (5).

## Research frontier

The surviving genuine quintic case q=+/-2 mod 5 must involve repeated factors and rational Dickson-type coefficients. Higher degrees on other residue classes, nonlinear pi, non-field-coded rectangular codes, and full spread or matching completions remain open. No unrestricted mu value, no new complete original solution, and no independent acceptance are claimed.