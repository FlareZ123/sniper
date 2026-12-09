# Dickson denominators and quintic exclusion in prime and power-of-two dimensions

Agent 9, issue #153, 2026-12-02. Follow-up to higher-label-offset-agent9.md (proof blob faecc11374bec13dbe2fb23ca4c8ccb496df7813). Analytic partial result; independent review and external priority pending.

## Statement

Retain condition (P), K=F_(q^d), d>=3, invertible F_q-linear twist pi and norm-cleared line coefficients of the previous note. Assume p>5, q=+/-2 mod 5 and q>=max(Q(2d-1),Q(5),12d+40), with Q defined in that note. A genuine quintic means that its leading line coefficient L=P5(t) is a nonzero polynomial.

**Theorem.** No genuine quintic is possible for d=3, for any power-of-two d>=4, or for any odd prime d>=5. In fact d=6 is excluded as well. In general, every genuine quintic either has the exceptional no-cancellation pattern in section 2 (requiring d=1 mod 4, L=H V^4 with H anisotropic of degree d), or has the denominator cancellation pattern of section 1. In the latter case H is anisotropic, irreducible over F_q, has odd degree h between d and 2d-3, and for d>=5 its absolute factor orbit length has a nontrivial common divisor with d.

By the preceding note's sextic reduction, these exclusions also apply to genuine quintic line coefficients of label degree <=6. In particular for the displayed dimensions and p>5, q=1 mod 3, degree <=6 is excluded for all sufficiently large q (all four nonzero residues mod 5). This concerns field-coded low cores only, not the unrestricted equality question.

## 1. Denominator structure

Use L=C5, B=C4, C=C3, D=C2, E=C1. The necessary quintic classification proved in the preceding note gives the rational expressions

    s=B/(5L), u=C/L-10s^2,
    B=5Ls,
    C=L(10s^2+u),
    D=L(10s^3+3us),
    E=L(5s^4+3us^2+u^2/5).

Indeed on L!=0 the line is a translated depressed quintic x^5+u x^3+(u^2/5)x. The identities hold polynomially after clearing denominators by interpolation as before. In the fraction field, translation in a along t gives s(a+ct,t)=s(a,t)+c and u(a+ct,t)=u(a,t). The coefficient 5L is the degree-one-in-a part of B evaluated at a=t; in particular s is nonzero. The case u=0 is already impossible by the monomial-only denominator proof of the preceding note (that argument applies whenever the depressed quintic is monomial).

Write s=U/V and u=W/Z in reduced form over F_q[a,t], with denominators homogeneous in t alone (they divide L and L^2 respectively), and numerators homogeneous in t of degrees v-1 and z-2, where v=deg V>=1, z=deg Z>=2. U is affine in a; W has degree at most two in a. Put

    R=lcm(V^2,Z), r=deg R,
    Delta=gcd(L,R^2), H=L/Delta, M=R^2/Delta.
    X=U^2 R/V^2, Y=W R/Z.

These are polynomials, except for the already specified s,u. Scalars in gcd/lcm choices are immaterial and choose them consistently so L=H R^2/M. For any prime divisor g of R, put e=ord_g(V), f=ord_g(Z), m=ord_g(L). Since each numerator is coprime to its denominator, a pole of s or u has exactly the indicated order. The coefficient identities imply:

* If f!=2e, the unique lowest-valuation term in E/L forces m>=max(4e,2f).
* If f=2e>0 and m<4e, then the residue of u/s^2 is a root alpha of alpha^2+15alpha+25=0; otherwise E has a pole. This root is not -10/3 (substitution gives -125/9). Thus D/L has pole order 3e, forcing 3e<=m<4e.

This quadratic has two conjugate roots alpha,beta over F_(q^2) and no F_q root. For example the sums of reciprocal pairs of primitive fifth roots of unity have difference with square 5, and q=+/-2 mod 5 swaps the two sums. Hence sqrt(5) is not in F_q, and the discriminant 125 is nonsquare.

The residue field at any cancellation prime g contains alpha and therefore F_(q^2). Consequently g splits over F_(q^2) into two conjugate irreducible factors of equal degree: if it stayed irreducible, the coordinate domain modulo g would remain a domain after scalar extension, but its fraction field tensored with F_(q^2) has two factors. The extension has degree two and the conjugate factors are distinct, since finite fields are perfect. This reasoning is unchanged by the auxiliary variables a. Thus every prime of M has even degree and is a cancellation prime with exponent delta=4e-m satisfying 1<=delta<=e.

Every coefficient L,B,C,D,E is divisible by H: at primes with m>2 ord_g(R) this follows by bounding the poles of all five rational expressions by 2 ord_g(R), and primes outside R cause no denominators. Hence H is anisotropic, since a nonzero rational root would annihilate every line coefficient. Its degree h=2d+3-2r+deg M is odd (deg M is even), positive, and at least d by Chevalley--Warning. In even d it is at least d+1. Also

    E=H(5X^2+3XY+Y^2/5)/M
     =H(Y-alpha X)(Y-beta X)/(5M).

At every prime of M the two factors over F_(q^2) are assigned to opposite conjugate numerators: X and Y have valuation zero there by the reduced denominators and f=2e, and the two roots are distinct. Coprimality persists for each conjugate factor because the original polynomials are rational. Each assigned factor occurs in its numerator at least to exponent delta. Write M as a scalar times M_+ conjugate(M_+), allocating the factors dividing Y-alpha X to M_+. Then for a nonzero polynomial T over F_(q^2) and a nonzero scalar c,

    E/H=c T conjugate(T),
    T=(Y-alpha X)/M_+,
    deg_t T=r-2-deg(M)/2=(2d-1-h)/2.            (1)

Here conjugation acts on coefficients in the original F_q coordinate system, and the scalar c is immaterial. T cannot vanish identically, since the nonzero rational functions u,s cannot have quotient u/s^2 equal to alpha outside F_q. Equation (1) holds also when M=1.

## 2. No-cancellation case

Assume M=1. Then L=HR^2 and 2r<=d+3, improved to d+2 when d even.

We first show V^2 divides Z. Otherwise pick a prime g with exponent in V^2 exceeding its exponent in Z. At a nonzero rational common zero of g and U(a0,t), X=Y=0: Y has a factor g and X has U^2. The coefficients L,B,C,D all contain g, by the explicit denominators (their maximal pole orders are at most 3e when the exponent of g in R is 2e, and 2 ord_g R=4e). Thus all coefficients vanish. For v>=2 choose a0=0 and use Chevalley--Warning, since deg g+v-1<=2v-1<=r-1<d; if U(0,t)=0 identically use g alone. For v=1 the numerator U is independent of t and affine nonconstant in a: its translation identity forces U(a+t,t)-U(a,t)=V(t). Choose a0 with U(a0,t)=0 identically, then g has a nonzero root by Chevalley--Warning. Both cases contradict (P). Hence R=Z and V^2|Z.

If z=2, v=1. At the same chosen a0 with U=0 identically, W(a0,t) is constant in t. It must be nonzero, since otherwise any nonzero root of V annihilates every coefficient. Since Z is a scalar times V^2, we obtain E(a0,t)=H W(a0,t)^2/5 (up to the scalar normalization), anisotropic. Its degree is 2d-1. But E(a0,t) is a norm-cleared linear slope, from the linear term in the translated label polynomial F_(a0+b), so the linear slope obstruction in the preceding note applies. Contradiction.

If z>=3, find a nonzero common rational zero of V,U(a0,t),W(a0,t). For v=1 choose a0 as above; total degree is <=z-1<d. For v>=2 choose a0=0; the total degree is at most 2v+z-3<=2z-3<=d, dropping any identically zero polynomials. Whenever this last bound is strict, Chevalley--Warning gives the desired zero. At such a zero L,B,C,D vanish because V divides R and each of their denominators leaves a positive power of each prime of V in R^2, and E=H(5X^2+3XY+Y^2/5) vanishes because X=Y=0. This contradicts (P).

The sole degree-budget exception is 2v=z=(d+3)/2, requiring odd d=1 mod 4, and h=d. Since V^2|Z and their degrees agree, Z is a scalar times V^2. Thus L=H V^4 up to a nonzero scalar. This proves the claimed residual no-cancellation pattern. In particular d even and d=3 have no no-cancellation possibility.

## 3. Coordinate-flat support

In split coordinates x_i=t^(q^i), indexed by Z/d, every norm-cleared coefficient vanishes identically on each flat x_i=x_j=0, because every component J_i of the adjugate J is a product of all but one coordinate. The same holds in the split coordinates of pi(t), since the second J factor appears too.

We need the following degree observation. If a homogeneous F_q-irreducible polynomial g vanishes identically on one coordinate pair-zero flat, then deg g>=d/2. In fact its absolute factors form a Frobenius orbit of size b dividing deg g. One factor vanishes on the flat (coordinate ring is a domain) and is fixed up to scalar by Frobenius^b. Hence it vanishes on all pair-zero flats obtained by translating the pair by multiples of b modulo d. Every monomial of that factor has support meeting all those pairs. With c=gcd(b,d), the orbit graph on the coordinates is either a matching of size d/c (different residues mod c) or a union of cycles on d/c vertices (same residue; the order-two case is a matching on those vertices). Any vertex cover has size at least d/(2c). Thus the absolute factor degree is at least d/(2c), giving deg g>=b d/(2c)>=d/2. This argument does not assume that one orbit of pairs exhausts all pairs.

Now suppose M!=1. Each irreducible factor of Delta has exponent at least two; at a cancellation prime the exponent is at least three, with that prime of even degree at least two. Thus h<=2d-3. H is irreducible over F_q, because each positive-degree factor of an anisotropic form has degree at least d. For d>=5 every irreducible factor of Delta has degree <d/2: a noncancellation prime uses at least twice its degree in the budget deg Delta<=d+3 and a separate cancellation prime consumes at least six, giving deg g<d/2. A cancellation prime uses at least three times its degree, giving deg g<d/2 for d>=7; for d=5,6 the budget is at most 8, so its even degree is at most two. Therefore Delta vanishes identically on none of the pair-zero flats, by the degree observation. Since L=H Delta vanishes on every such flat, H vanishes on every one.

In the exceptional no-cancellation pattern, L=HV^4, deg V=(d+3)/4<d/2 for d>=5; the same reasoning shows H vanishes on every pair-zero flat, and H has degree d and is irreducible. Both arguments also apply in the split coordinates of pi(t).

For either pattern, H is not absolutely irreducible, by the rational-point estimate (its degree <=2d-1 under the stated assumptions). Its absolute factors form an orbit of odd size b>=3. If gcd(b,d)=1, for each pair-zero flat every conjugate factor must vanish on the flat, by the same cyclic-shift argument as the linear-slope obstruction in the preceding note: choose a factor vanishing on the given flat, use invariance under Frobenius^b to obtain every cyclic translate of that pair, then every conjugate vanishes on the original flat. Repeat for all pairs. Therefore each factor has degree >=d-1. But h/b<d-1, impossible. Thus gcd(b,d)>1. This eliminates every power-of-two d>=8 in the cancellation case; its no-cancellation case was already excluded.

## 4. Odd prime dimensions

Let d>=5 be an odd prime. Both residual patterns in section 3 force H of degree h<2d, absolute factor count b divisible by d, so b=h=d. Thus H is a product of d conjugate linear factors. Since it vanishes on all pair-zero flats, one of these linear factors must be supported on a single coordinate: support size >=3 covers no pair-zero flat, while support size two covers at most d pairs across all d factors, fewer than d(d-1)/2. Frobenius then rotates the singleton through all coordinates, giving H proportional to N(t).

Applying precisely the same argument in the split coordinates of pi(t) gives H proportional to N(pi(t)). Unique factorization of the norm product shows pi is a monomial twist: its split coordinate forms permute the coordinate axes up to nonzero scalars, and Frobenius covariance forces a cyclic shift and conjugate scalar coefficients. Equivalently pi(t)=eta t^(q^i) for some eta!=0.

For such a twist, write the coefficient E(a,t) in split coordinates as a sum of scalar multiples (depending polynomially on a) of

    J_i(t) J_j(t) x_k,

absorbing the twist's permutation and scalars into the coefficients. This follows because E is the linear-in-c coefficient, hence the derivative of the label polynomial at a applied to t, bilinear in the remaining input. Here J_i=product of all coordinates except x_i. For i!=j, division by N(t) gives a monomial supported on at least d-2 variables. For i=j and k=i the quotient is J_i, supported on d-1. For i=j and k!=i the monomial lacks x_i; because E is divisible by H proportional to N(t), all such terms cancel (group by their unique missing index and the repeated coordinate). Thus E/H vanishes identically on every triple-zero coordinate flat.

But by (1), E/H is a scalar times T conjugate(T), with deg_t T=(d-1)/2 and T defined over F_(q^2). On any triple-zero flat at least one factor vanishes identically. Frobenius squared fixes T and rotates the split coordinates by two; since d is odd it generates all cyclic shifts. Thus both conjugate factors vanish on the original flat. Repeating for every triple, all monomials of T in t must use at least d-2 variables (coefficients in the a polynomial ring). This contradicts (d-1)/2<d-2 for d>=5. Both residual patterns are eliminated.

## 5. Small dimensions and sole quadratic cancellation

The following direct observation rules out any pattern where Delta=g^3 with g irreducible quadratic a cancellation prime. Necessarily e=1, f=2, m=3; V=g, Z=g^2, R=g^2 up to constants, M=g, with U linear homogeneous in t and W quadratic homogeneous in t. Normalize denominators accordingly. Over F_(q^2), g is a scalar times ell conjugate(ell), for independent conjugate linear forms. With appropriate choice of alpha,beta,

    W-alpha U^2 divisible by ell,
    W-beta U^2 divisible by conjugate(ell).

Modulo their common linear ideal subtraction gives U^2=0, hence U=0 in the quotient domain. Write U=A(a)ell+B(a)conjugate(ell). The two congruences and degree two force

    W=alpha B(a)^2 conjugate(ell)^2
      +beta A(a)^2 ell^2+C(a)ell conjugate(ell).

Indeed subtract the first two displayed terms and use divisibility by both coprime linear forms. Consequently both quotients (W-alpha U^2)/ell and (W-beta U^2)/conjugate(ell) vanish on their common linear zero space. This space is defined over F_q and has dimension d-2>=1. At any nonzero rational t in it, (1) gives E=0, while L=H g^3, B=5H g^2 U, C=H g(10U^2+W), D=H(10U^3+3UW) all vanish. Contradiction.

For d=3,4, the odd degree h>=d and n=2d+3 leave budget deg Delta<=6. Cancellation consumes at least six, hence precisely this sole quadratic pattern, now excluded. For d=6, h is 7 or 9. If h=7, section 3 forces an absolute orbit count b with gcd(b,6)>1, impossible because b divides 7. If h=9, the budget is again six and the same quadratic argument applies. No-cancellation was already excluded in these dimensions.

## Frontier

For arbitrary remaining composite dimensions, a genuine quintic requires either the exceptional degree-budget equality of section 2 or cancellation at a prime splitting over F_(q^2), with the precise H,Delta,M restrictions above. In particular one cannot use merely a squarefree leading slope, an anisotropic leading slope, or a denominator without the specified quadratic-extension cancellations in even d. The non-prime composite cases, and higher label degrees whose actual line degree drops to <=3 in residue class q=2 mod 3, remain open. No unrestricted mu value or verified complete solution is claimed.