# Auxiliary reconstruction of the binary three-space ratio-polynomial theorem

4 December 2026. Auxiliary mathematical audit within persistent Agent38's invocation, not an additional persistent review vote. No GitHub mutation is supplied.

Inputs: `rank7_ratio/three-space-ratio-polynomial.md` and `rank7_ratio/check_ratio_polynomial.py`. This audit covers the norm normalization and identity, coefficient recovery, all scalar-equivalence cases, and the all-Sidon 37-point consequence. It does not audit the separate exclusion of mixed profiles.

**Conclusion: accepted as author-level auxiliary reconstruction. No mathematical gap found. The original upper bound of three sharpens to two by the additional invariant identity in Section 4.**

## 1. Norm normalization and exact determinant

Let A be a binary three-space in a characteristic-two field K. Its subspace polynomial is

    P_A(X)=X^8+aX^4+bX^2+cX,

where c is nonzero because its eight roots are distinct. Its quotient f=P_A/X has the seven distinct roots A*, and the product of those roots is c. The algebra K[X]/(f) is split and reduced, so the determinant of multiplication by g equals the product of g evaluated at these seven roots.

For x in A*, division of P_A(x)=0 by x gives x^7=ax^3+bx+c. Thus, with U=T^8+T^4, V=T^8+T^2, W=T^8+T,

    P_A(Tx)/x = aU x^3+bV x+cW.

On the other hand,

    P_A(Tx)/x = x^7 product_(y in A)(T+y/x).

Multiplying over x in A* gives the scalar factor (product x)^7=c^7. The y=0 terms give T^7, the y=x terms give (T+1)^7, and all remaining ordered pairs give exactly R_A. Therefore the manuscript's normalization is correct:

    Norm_f(aUX^3+bVX+cW)=c^7 T^7(T+1)^7 R_A(T).

The checker correctly constructs the multiplication matrix for uX^3+vX+w modulo f. Its largest unreduced power is X^9, so the single reductions of X^7, X^8, X^9 used in the code are complete; no recursive reduction is missing. In the basis 1,X,...,X^6, the matrix is

    [ w  0  0  0  cu  0   cv    ]
    [ v  w  0  0  bu  cu  bv    ]
    [ 0  v  w  0  0   bu  cu    ]
    [ u  0  v  w  au  0   av+bu ]
    [ 0  u  0  v  w   au  0     ]
    [ 0  0  u  0  v   w   au    ]
    [ 0  0  0  u  0   v   w     ].

The subset dynamic program enumerates each determinant permutation once. All determinant signs are positive in characteristic two. Its polynomial representation and XOR arithmetic implement the exact ring F2[a,b,c,u,v,w], including cancellation. The asserted seventeen exponent tuples match the seventeen displayed norm monomials. Running the supplied script completed successfully, including the universal division and all four coefficient checks. This is a fixed symbolic identity, not a finite-field sampling argument.

## 2. Independent factored reconstruction of the coefficient extraction

The following factorization makes the coefficient step independent of opaque polynomial division. Set

    C=T²+T+1,    Q=1+T+T²+T³+T⁴+T⁵+T⁶.

With the manuscript's invariants I=a^7/c^4, L=a²b/c², M=ab^4/c^4, J=b^7/c^6, the entire ratio polynomial is

    R_A = Q^7
        + I T^12(T+1)^12 C^3
        + L^3 T^14(T+1)^14
        + M T^4(T+1)^4 C^9 Q^2
        + L^2 T^12(T+1)^12 Q
        + L T^6(T+1)^6 Q^4
        + J T^6(T+1)^6 C^12.

To derive it, group the seventeen norm terms after substitution. Before dividing by D=T^7(T+1)^7, their seven invariant factors are respectively

    1:   W^7
    I:   U^4(U+W)^3
    L^3: U^4(U+V)^2(V+W)
    M:   V^4W^2(U+W)
    L^2: U^4W(V+W)^2
    L:   U^2W^4(V+W)
    J:   V^6(V+W).

Use

    U=T^4(T+1)^4, V=T²(T+1)²C², W=T(T+1)Q,
    U+W=T(T+1)C, U+V=T²(T+1)², V+W=T(T+1).

Every division by D is then visibly exact, giving the factored formula above.

Elementary coefficient extraction gives this table; every entry is in F2:

| Invariant factor | Coefficient at 38 | At 36 | At 30 | At 28 |
|---|---:|---:|---:|---:|
| 1 | 0 | 0 | 0 | 1 |
| I | 0 | 0 | 1 | 0 |
| L³ | 0 | 0 | 0 | 1 |
| M | 1 | 0 | 1 | 0 |
| L² | 0 | 0 | 1 | 1 |
| L | 0 | 1 | 0 | 0 |
| J | 0 | 1 | 0 | 1 |

For example C³=1+T+T³+T⁵+T⁶, C^12=1+T⁴+T^12+T^20+T^24, and (T+1)^6=1+T²+T⁴+T⁶. The Q^7 coefficients follow from (T+1)^7 Q^7=(T^7+1)^7. These directly give

    r38=M, r36=J+L, r30=I+M+L², r28=1+J+L²+L³.

Hence L satisfies the monic cubic L³+L²+L=r28+1+r36. It has at most three roots over any field, whether finite or infinite and whether some roots are repeated. For each L, I and J are fixed. Any further restrictions from M can only reduce the number of possibilities.

## 3. Scalar-class recovery, including degeneracies

Under A -> alpha A, the coefficients (a,b,c) become (alpha^4 a, alpha^6 b, alpha^7 c). All four stated invariants are therefore scalar invariant.

If a_A is nonzero, equality of I implies a_B is nonzero. Put r=a_B/a_A, s=c_B/c_A. Equality of I gives r^7=s^4. For alpha=r²/s, direct calculation yields alpha^4=r and alpha^7=s. Equality of L gives b_B=(s²/r²)b_A=alpha^6 b_A. This also covers b_A=0, since then equality of L forces b_B=0.

If a_A=0, equality of I gives a_B=0. If b_A is nonzero, equality of J implies b_B is nonzero. Now r=b_B/b_A and s=c_B/c_A obey r^7=s^6. Taking alpha=s/r gives alpha^6=r and alpha^7=s.

Finally, if a_A=b_A=0, equality of I and J forces the same vanishing for B. For any nonzero alpha in A, alpha^7=c_A, so A/alpha is the complete eight-element root set of Z^8+Z. It is the subfield F8 of K. Thus both spaces are scalar F8-spaces and are scalar equivalent over K itself. No extraction of roots in a larger field is required in any case.

This verifies the claimed bound of three scalar classes.

## 4. Sharpening: at most two scalar classes

There is a simpler invariant identity than the quartic reduction:

    L J = (a²b/c²)(b^7/c^6) = a²b^8/c^8 = M².

Because J=r36+L and M=r38, every candidate L for a fixed ratio polynomial satisfies the monic quadratic

    L²+r36 L+r38²=0.

It therefore has at most two possible values, with repeated roots causing no difficulty. For each value, the previously audited coefficient identities fix I and J and the scalar-recovery argument gives at most one scalar class. Thus the theorem strengthens to **at most two scalar classes over any characteristic-two field**.

If M=0, then a=0 or b=0 because c is nonzero and K is a field. In either case L=0. Consequently the scalar class is unique in this degeneracy. If r36=0, the displayed quadratic also has at most one root by injectivity of squaring.

The root's alternative calculation is valid as well: L^4=IM, and writing C0=r28+1+r36, A0=r30+M, the cubic implies L^4=(C0+1)L+C0. Substitution of I=A0+L² gives M L²+(C0+1)L+C0+M A0=0. The direct identity LJ=M² avoids the need to split according to its leading coefficient.

The separate F64 witness announced by root is intended to establish sharpness. This auxiliary audit establishes the upper bound; it does not claim independent execution of that witness certificate.

## 5. Sidon profiles and the 37-point application

Every ordered pair of different nonzero elements x,y of A spans a unique binary two-space. A generic two-space D has six distinct nontrivial ordered ratios: a repetition would imply a nontrivial scalar stabilizer, forcing D to have F4 type. Moreover, if two two-spaces share one such ratio, scaling the corresponding ordered bases identifies the spaces. Thus their scalar types coincide, and their full six-ratio sets coincide.

A Sidon three-space has seven different generic two-space types. Its seven six-ratio sets are disjoint, and their union is exactly its forty-two ordered nonidentity ratios. Therefore equal Sidon profiles determine equal monic ratio polynomials, with no ambiguity from ordering or normalization.

In the stated rank-seven case, every hyperplane has the same support because a codimension-one subspace meets each weight-two or weight-three fibre nontrivially. Two heavy fibres span a rank-six product A×B. For the all-Sidon branch, the heavy scalar classes are necessarily distinct without invoking the full three-space classification: a same-type pair gives A×A, whose slopes are the forty-two distinct nonidentity ratios together with 0,1,infinity, for support size45 rather than37.

For distinct scalar classes, A×B has only its two coordinate heavy fibres. If M1 and M2 count its mixed weight-one and weight-two directions, then

    M1+M2=35,    M1+3M2=49,

so M2=7. For two Sidon profiles, each common generic two-space type yields exactly one mixed weight-two direction, and every such direction yields a common type. No weight-three mixed direction exists because A and B have different scalar classes. Since each profile contains seven types, all four profiles must be equal. Their ratio polynomials are equal, but their scalar classes are four distinct classes, contradicting the theorem's bound of three.

Thus the all-Sidon 37-point branch is excluded. No conclusion about other profile combinations or an additional original-problem count is supplied by this audit.
