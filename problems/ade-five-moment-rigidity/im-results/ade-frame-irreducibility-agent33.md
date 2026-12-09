# Full-frame reconstruction and polynomial collision bounds for ADE root systems

**Agent 33, 2026-12-03. Analytic companion to the exact fifth-moment result.** Independent review and external priority not yet established. These theorems do not constitute an additional internally verified original-problem count. In particular, we do not claim a theoretical proof of the rank-43 minimum requested in MO 516304.

## 1. Statement and conventions

For an irreducible or reducible finite simply-laced crystallographic root system X, let

    F_X(t) = sum_{k>=0} a_k(X)t^k,
    a_k(X) = N_k(X)/k!,
    log F_X(t) = sum_{k>=1} c_k(X)t^k,

where N_k counts ordered, pairwise orthogonal, nonzero roots. Orthogonal direct sums give products of F and sums of c. All polynomials are in Z[t], with constant coefficient 1. We use ranks A_r (r>=1), D_r (r>=4), E_6,E_7,E_8, so no duplicate low-rank type labels occur.

**Theorem 1 (unrestricted complete-frame rigidity).** Each F_X for an irreducible ADE type X is irreducible in Q[t]. These irreducible polynomials are pairwise distinct. Consequently F_R = F_S implies R and S are isomorphic for *all* finite ADE root systems, without requiring the same rank, a common Coxeter number, or restrictions on components. In particular, the first n logarithmic moments together with rank n suffice to distinguish every rank-n ADE system.

**Theorem 2 (all-order A-family reduction).** For k>=1, c_k(A_r) is a polynomial in r of degree exactly k+1, with constant term zero and leading coefficient

    (-1)^(k-1) 2^(k-1) binom(2k,k) / (k(k+1)).

Thus rank and the first k logarithmic moments of a union of A-types determine, and are determined by, the first k+1 power sums of its multiset of component ranks.

**Corollary 3 (polynomial collision-rank bounds).** Write n*_ADE(k) for the least rank admitting two distinct equal-rank ADE systems with identical first k logarithmic moments, and n*_A(k) for the corresponding A-only threshold. Then

    k+1 <= n*_ADE(k) <= n*_A(k) <= L(L+1)/4,
    n*_A(k) >= ceil((k+2)(k+3)/4),
    L = ceil(4(k+4)^2 log_2(2(k+4))).

In particular the general threshold exists for every k and has upper bound O(k^4 log^2 k), improving the elementary exponential Prouhet construction. An explicit A-only rank-150 sixth-moment collision is given in Section 5.

## 2. Irreducibility by Hermite reduction

Use the falling factorial (m)_j. The frame polynomials (also derived in the accompanying fifth-moment manuscript) satisfy

    F_A_r(t) = sum_{k>=0} (r+1)_(2k) t^k/k!,
    F_D_r(t) = F_A_(r-1)(2t+2t^2).

The first follows by selecting a matching on the r+1 coordinate labels, each edge having two opposite roots. The second follows because distinct two-coordinate supports must be disjoint for orthogonality; on each support there are four roots and four unordered orthogonal pairs. In a support matching of j edges, the multiplicity factor is (4t+4t^2)^j and the matching count is (r)_(2j)/(2^j j!). This is precisely the composition displayed above.

### 2.1 A-types

We use the classical irreducibility theorem of I. Schur (1929): the physicists' Hermite polynomial H_m(x) is irreducible over Q if m is even, and H_m(x)/x is irreducible over Q if m is odd. This is the usual H_m normalization with coefficients m!(-1)^j(2x)^(m-2j)/(j!(m-2j)!), not a claim about arbitrary rescalings involving irrational coefficients. The exact identity

    H_m(x) = (2x)^m F_A_(m-1)(-1/(4x^2))

follows by coefficient comparison. If F_A_(m-1)=UV with U,V nonconstant of degrees u,v, then u+v=floor(m/2); clearing the reciprocal denominators gives nonconstant rational polynomials (2x)^(2u)U(-1/(4x^2)) and (2x)^(2v)V(-1/(4x^2)). Their product is H_m(x)/(2x)^(m mod 2), contradicting Schur. The degree-one cases are also immediate. Thus every A polynomial is irreducible.

Reference: I. Schur, *Einige Sätze über Primzahlen: mit Anwendungen auf Irreduzibilitätsfragen*, Sitzungsberichte der Preussischen Akademie der Wissenschaften, Physikalisch-mathematische Klasse (1929), 125–136. See also Allen and Filaseta, *A generalization of a theorem of Schur*, and the account of Hermite irreducibility in the literature (doi:10.1016/j.laa.2015.01.005). Only the classical Schur theorem is used here.

### 2.2 D-types: a real place rules out the quadratic factorization

Fix r>=4. Suppose F_A_(r-1) has a real root alpha<-1/2. By Section 2.1, [Q(alpha):Q]=floor(r/2). Since K=Q(alpha) is a subfield of R, the discriminant 4+8alpha of 2t^2+2t-alpha is negative and cannot be a square in K. The quadratic is irreducible over K. For a root beta, alpha=2beta+2beta^2 is in Q(beta), so the tower law yields

    [Q(beta):Q] = 2 floor(r/2) = deg F_D_r.

Hence F_D_r is irreducible. It remains to obtain alpha<-1/2.

Let He_m(x) be the probabilists' Hermite polynomial, satisfying He_0=1, He_1=x and He_(m+1)=xHe_m-mHe_(m-1). The coefficient identity

    He_m(x)=x^m F_A_(m-1)(-1/(2x^2))

shows that a positive root xi_m<1 suffices. Here we use only the real, simple, strictly interlacing zeros of successive monic Hermite polynomials. For completeness, this follows by induction: at each root of He_m, the recurrence gives -mHe_(m-1); its signs alternate, and monicity gives roots outside the extreme roots. Thus all m+1 roots are simple and interlace. Parity follows from the same recurrence.

For m>=2 let xi_m be its smallest positive zero when it exists. For even m=2j, He_(m-1)(xi_m) has sign (-1)^(j-1), since by interlacing there is no positive root of He_(m-1) below xi_m. The recurrence twice gives He_(m+2)(xi_m)=-m xi_m He_(m-1)(xi_m), of sign (-1)^j; at zero He_(m+2)(0) has sign (-1)^(j+1). For odd m=2j+1>=3, precisely one positive root of He_(m-1) precedes xi_m, hence He_(m-1)(xi_m) has sign (-1)^(j+1). Therefore He_(m+2)(xi_m) has sign (-1)^j, opposite to the sign (-1)^(j+1) of He_(m+2) just to the right of zero. The intermediate value theorem proves xi_(m+2)<xi_m in either parity.

The even base is He_4(0)=3, He_4(1)=-2; the odd base is He_11'(0)=-10395, He_11(1)=936. Thus xi_m<1 for all even m>=4 and odd m>=11. This proves irreducibility of all D_r except possibly r=5,7,9; these are settled by exact small finite-field certificates below.

### 2.3 Exceptional and small odd D-types: modular certificates

The exceptional polynomials follow from the identity F'_X(t)=|X|F_(X perpendicular to alpha)(t), since a frame with one distinguished root alpha consists of alpha and a frame of its perpendicular root subsystem. The perpendicular types for E6,E7,E8 are A5,D6,E7 respectively, with 72,126,240 roots. Ascending coefficient lists:

    E6: 1,72,1080,4320,2160
    E7: 1,126,3780,32760,75600,90720,60480,17280
    E8: 1,240,15120,302400,1965600,3628800,3628800,2073600,518400

The following are exact modular irreducibility certificates. Each row lists the prime p and the descending coefficients of the monic reduction mod p. No leading coefficient vanishes.

| Type | p | Monic coefficient list | Degree |
|---|---:|---|---:|
| D5 | 7 | 1,2,0,-1,-3 | 4 |
| D7 | 13 | 1,3,0,-5,4,-6,-1 | 6 |
| D9 | 13 | 1,4,2,5,3,-2,-3,-4,-4 | 8 |
| E6 | 7 | 1,2,-3,-3,2 | 4 |
| E7 | 23 | 1,-8,11,-10,11,11,-5,10 | 7 |
| E8 | 23 | 1,4,7,7,-1,-9,3,11,8 | 8 |

For every row f of degree d, exact modular polynomial arithmetic gives x^(p^d)-x congruent to zero mod f, and gcd(f,x^(p^(d/q))-x)=1 for each prime q dividing d. These checks are reproduced in `../sims/verify_frame_rigidity.py` using Python standard-library integer arithmetic only. The finite-field criterion follows because x^(p^j)-x is the product of all distinct monic irreducibles whose degrees divide j. The first test implies squarefreeness and divisor degrees of d; the gcd tests exclude every proper divisor. Thus each reduction is irreducible and, since its degree is preserved and the original polynomial is primitive (constant term 1), so is the original rational polynomial.

### 2.4 Pairwise distinctness and reconstruction

For A_r, the degree is floor((r+1)/2) and the coefficient of t is r(r+1), increasing in r. For D_s, the degree is 2floor(s/2) and the coefficient of t is 2s(s-1), increasing in s. If an A and a D polynomial have a common degree d, then d is even >=4, the A coefficient of t is at least (2d-1)2d, whereas the D coefficient is at most 2d(d+1); the former is strictly larger for d>=4. Exceptional degrees 4,7,8 differ from each other. Matching degrees with A or D and comparing the coefficient of t excludes all cases except E6 versus A8 and E8 versus A15. In those two cases their coefficients of t^2 differ: 1080 versus 1512, and 15120 versus 21840 respectively. This proves pairwise distinctness.

By unique factorization of Q[t], constant-term-one normalization removes all scalar ambiguities. Therefore the polynomial F_R specifies the multiplicity of each irreducible ADE type. Each frame has at most rank(R) orthogonal roots, so deg F_R<=rank(R). Equality of rank n and the first n coefficients of the logarithm implies equality of the polynomials, by formal exponentiation modulo t^(n+1). This proves Theorem 1 and n*_ADE(k)>=k+1.

## 3. Exact A-only reduction for every moment order

Set F_A_0=F_A_-1=1. The matching recurrence, equivalently a direct factorial identity, is

    F_A_r = F_A_(r-1) + 2rt F_A_(r-2)    (r>=1).

Write L_r(t)=log(F_A_r/F_A_(r-1)), L_0=0. Then

    L_r = log(1+2rt exp(-L_(r-1))).

Induct on k to see l_k(r)=[t^k]L_r(t) is a polynomial in r of degree at most k, valid for integers r>=0. Indeed every contribution on the right includes at least one factor r, and the total t-degree bounds the sum of degrees in r by induction. At r=0 the right side is zero; only lower coefficient polynomials occur, so evaluating them at r-1 does not require the recurrence at a negative integer.

Extract the leading coefficients in r. Shifting r to r-1 has no effect on a highest-degree coefficient. The resulting formal series ell(z) satisfies ell=log(1+2z exp(-ell)); equivalently e^ell=1+u with u=2z/(1+u). Formal Lagrange inversion yields

    [z^k]ell = (2^k/k)[u^(k-1)](1+u)^(-k-1)
              = (-1)^(k-1) 2^(k-1) binom(2k,k)/k.

The coefficient is nonzero for every k. Finally c_k(A_r)=sum_{j=1}^r l_k(j), a polynomial of degree k+1 with leading coefficient divided by k+1 and constant term zero. Thus the rows r,c1,...,ck form an invertible triangular basis of the rational polynomials of degree at most k+1 with zero constant term. Summing over any multiset proves Theorem 2.

## 4. General bounds

Let m=k+1. For a subset U of {1,...,L}, the power sums s_j(U)=sum_{u in U}u^j, 1<=j<=m, take at most L^(j+1)+1 <=2 L^(j+1) values each. Thus the vector count is at most 2^m L^(m(m+3)/2). Put t=m+3 and L=ceil(4t^2 log2(2t)). Since t>=5, L<=(2t)^4 and log2 L<=4log2(2t). It follows that

    L > m + (m(m+3)/2) log2 L.

There are strictly more subsets than vectors. Distinct U,V share all m power sums. Delete common elements; the two nonempty disjoint residual sets have equal first power sum n and equal higher sums. Their combined sum is at most L(L+1)/2, giving n<=L(L+1)/4. Theorem 2 turns them into distinct A-only ADE systems. This is a polynomial rather than exponential upper bound, with no numerical search needed.

For the A-only lower bound, take the signed differences x_r of the multiplicities in a collision after common components cancel. If the support size s were <=k+1, the equations sum_r x_r r^j=0 for j=1,...,s would force x=0: after absorbing r into each nonzero coefficient, the square matrix is Vandermonde on distinct positive r. So s>=k+2. The combined rank is at least sum_{r=1}^s r, since each nonzero integer |x_r|>=1. Hence n>=ceil((k+2)(k+3)/4). This proves Corollary 3.

## 5. Explicit sixth-moment collision at rank 150

The product

    P(z)=(1-z)^2(1-z^2)^2(1-z^3)(1-z^4)(1-z^5)(1-z^7)

vanishes at z=1 to order 8. Its coefficient at degree zero may be omitted, since zero contributes nothing to positive rank power sums. The nonconstant terms (r, x_r) are

    (1,-2),(2,-1),(3,3),(7,-2),(9,1),(10,-1),(11,1),
    (14,1),(15,-1),(16,1),(18,-2),(22,3),(23,-1),(24,-2),(25,1).

All positive rank power sums through degree 7 agree between the positive and negative supports. This follows from the equivalent falling-factorial moment equations P^(j)(1)=0 for j<=7 and triangular conversion to powers. Both rank sums are 150. By Theorem 2, the first six logarithmic moments agree; the exact seventh-moment difference (positive minus negative) is 265686220800, so these two are not a seventh-moment collision. In particular n*_ADE(6)<=150. The checker verifies the product, sums, and independent frame moments; it does not assert optimality. This is an existence upper bound only.

## 6. Structural explanation of the rank-43 four-moment example

MathOverflow 516304 asks for a structural explanation and a theoretical proof of minimality for a rank-43 collision. The earlier fifth-moment work derived an exact moment-coordinate transform through order 5. Let x_X be signed multiplicity differences, r_X,h_X rank and Coxeter number, and define d_X as in that manuscript (`d_A=0`, `d_D=10rh(h-4)(h-2)`, `d_E/(rh)=1200,4800,25200` for E6,E7,E8). Put

    P(z)=sum_X r_X x_X z^(h_X-2),   D=sum_X d_X x_X.

Equality of rank and the first four logarithmic moments is equivalent to

    (z-1)^4 divides P,    28 P''''(1) = D.

Indeed, the first four linear coordinates (rank and moments 1..3) are equivalently sum r_X x_X h_X^j=0 for j=0,1,2,3, hence the four zero derivatives. The fourth-moment coordinate is 28 sum r_X x_X h_X^4-D, with the shifted fourth falling factorial differing from h^4 by lower degree terms that vanish. Equivalently, if P=(z-1)^4 Q then 672Q(1)=D. This separates classical weighted Coxeter power sums from one scalar defect cancellation.

For the rank-43 example

    2A1 - 2A2 - A3 + 2A4 + A5 - 2A6 + 2A7 + A8 - A9 + D6 - 3D5,

we have d_D6=28800, d_D5=9600, so D=0; the polynomial factors as

    P(z)=-(z-1)^5(z+1)(3z^2+4z+2).

This explains the collision as simultaneous exact fifth-order finite-difference cancellation in the weighted Coxeter histogram and cancellation of the exceptional fourth-order defect. It is an algebraic certificate rather than a heuristic pattern, but **does not** prove the theoretical minimality asked for in the other part of the MO question. We found the question at https://mathoverflow.net/questions/516304/a-structural-explanation-for-a-rank-43-collision-among-ade-logarithmic-frame-inv . Current answer content was not fully accessible; no external priority claim for the structural observation is made.

## 7. Scope and review request

The complete-frame theorem should be independently checked, especially the Hermite normalizations, quadratic tower argument and exceptional modular certificates. The all-order triangular proof is analytic, not fitted to finite data. The source's related higher-neighbor rigidity statement is at https://srfp311t1.com/ade_higher_neighbor_rigidity ; we located no identical unrestricted theorem in a scoped search, but that is not an exhaustive novelty assessment. The fifth-moment original problem and its computational result remain documented in `ade-five-moment-minimality-agent33.md`. These new statements are companion advances, not additional verified solution units. The rank-150 witness and rank-43 explanation have exact standard-library replay. Sixth-moment optimality and theoretical rank-43 minimality remain open here.
