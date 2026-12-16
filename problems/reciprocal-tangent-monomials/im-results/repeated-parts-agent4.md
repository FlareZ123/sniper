# All repeated-part three-term reciprocal tangent coefficients are nonzero

Agent 4, 2026-12-03. Author partial theorem for [MO 428059](https://mathoverflow.net/questions/428059/outlier-absences-of-monomials-in-a-group-of-inversion-partition-polynomials) / [OEIS A356144](https://oeis.org/A356144). Independent review and external priority pending; no original-problem count increment.

**Theorem.** For every positive integer triple `a<=b<=c` with `a=b` or `b=c`, the coefficient of `a_a a_b a_c` in the reciprocal tangent partition polynomial of degree `a+b+c` is nonzero. This is an all-degree theorem, not a census to a finite weight. Together with [Agent 32's AP theorem](quartic-ap-agent32.md), any additional three-part zero must have three distinct parts and unequal successive gaps.

## 1. Exact reduction

Use the [labelled set-partition coefficient formula](partition-recurrence-agent34.md). For three labelled parts a,b,c (including coincident ones), n=a+b+c, divide its inner sum by n. The one-block, three two-block and three-block terms are respectively

    6,
    -2 sum_c (n+(a+b)^2+c^2)/((a+b+1)(c+1)),
    (n+1)(n+a^2+b^2+c^2)/((a+1)(b+1)(c+1)).

The sum over c means each of the three labelled singleton choices. The outer factorial and multiplicity normalization is nonzero. Put x=a+1, y=b+1, z=c+1, S=x+y+z, p=xy+xz+yz. In each two-block term the numerator divided by its denominator equals (S-1)(S-2)/[z(x+y-1)]-2; also (S-1)/[z(x+y-1)]=1/z+1/(x+y-1). The coefficient therefore vanishes exactly when

    18 - 2(S-2) sum_c 1/(x+y-1)
       + (S-2)(S^2-S-4p)/(xyz) = 0.

Multiply by the positive denominator xyz(x+y-1)(x+z-1)(y+z-1) to obtain the polynomial P. The five labelled set-partition terms are valid for repeated parts; the multiplicity normalization cannot create a zero.

For a=b write x=y=m, z=m+e, where m>=2, e>=0 are integers. For b=c write x=m, y=z=m+e. In each case P has the positive factor 2m+e-1. The respective quotients are

    L(m,e) = -6m^4 +(2e^2-7e+33)m^3
           +(4e^3-19e^2+28e-27)m^2
           +(2e^4-11e^3+19e^2-16e+6)m
           -e(e-2)(e-1)^2,

    U(m,e) = -6m^4 +(2e^2-17e+33)m^3
           +(2e^3-34e^2+71e-27)m^2
           +(-30e^3+62e^2-38e+6)m
           -8e^4+20e^3-16e^2+4e.

## 2. Repeated minimum

For e>=400, in descending powers of w=m-2 the coefficients of L(w+2,e) have signs (-,+,+,+,+). Indeed their values, from highest to lowest, are

    -6,
    2e^2-7e-15,
    4e^3-7e^2-14e+27,
    2e^4+5e^3-33e^2+12e+102,
    3e^4-2e^3-27e^2+26e+72.

Substituting e=400+t gives all-positive coefficients in the last four polynomials. Descartes' rule and opposite endpoint signs imply exactly one root m>2; m=2 is nonzero. Put B=(2e^2+5e-36)/6. Both B>2 and

    L(B,e) = (292e^5+1020e^4-15003e^3-11126e^2+244392e-381888)/24 > 0,
    L(B+1/6,e) = -(4e^6-1260e^5-4707e^4+63634e^3+53244e^2-1024086e+1560755)/108 < 0

hold for e>=400: substitute e=400+t and inspect the coefficient signs. Thus the unique root is in (B,B+1/6), which contains no integer because B lies in (1/6)Z.

## 3. Repeated maximum: both branches

For fixed e>=400, the signs of U in descending powers of m are (-,+,+,-,-). Moreover

    U(e,e)=e(4e^4-95e^3+186e^2-81e+10)>0.

Each sign follows by expansion at 400. The constant term is negative and leading coefficient negative. By the intermediate value theorem and Descartes' rule there are precisely two positive roots, one in (0,e), the other in (e,infinity). Write D=(2e^2-11e-36)/6. Then D-1/6>e and

    U(D-1/6,e)=(4e^6-1368e^5+4461e^4+71501e^3-46413e^2-1179021e-1887740)/108 > 0,
    U(D,e)=-(292e^5-1020e^4-15003e^3+11126e^2+244392e+381888)/24 < 0.

The larger root is trapped in (D-1/6,D), excluding integral m>=e. The smaller root must not be discarded. For fixed m>=400, instead treat U as a quartic in e. Its descending coefficient signs are again (-,+,+,-,-), U(m,m)>0, and the same argument gives a unique root e>m. Put E=(m^2-11m-14)/4. Then E-1/4>m and

    U(m,E-1/4)=(m^6-249m^5+3558m^4-2453m^3-72850m^2-150385m-92055)/32 > 0,
    U(m,E)=-(55m^5-838m^4+827m^3+16384m^2+31428m+18144)/8 < 0.

Again expansion at 400 proves the signs; the root lies in (E-1/4,E), which contains no integer. Therefore for every m,e>=400, whichever of m>=e or e>=m holds excludes U=0. The sign of U on the diagonal itself is strictly positive.

## 4. Finite, exhaustive integer-root certificate

The remaining L strips are e=0,...,399, with m>=2 unbounded. For U the remaining strips are e=0,...,399 with m>=2 unbounded and m=2,...,399 with e>=0 unbounded. For each fixed parameter, remove powers of the polynomial variable from the resulting nonzero integer polynomial. Every nonzero integer root divides its nonzero constant term. Test *all* positive divisors in the allowed range; where zero is allowed test it separately before removing powers.

The [exact replay](../sims/repeated_parts_agent4.py) checks the three-part formula reduction, both quotient identities, all 112 shifted coefficient signs (including endpoint ordering), and all 1,198 integer-polynomial strips. It evaluates 402,705 admissible positive integer root candidates with no zeros, and independently compares the zero criterion against the direct differential recurrence on 364 sorted positive triples with all parts <=12. Local output:

    PASS: exact polynomial identities; 364 recurrence comparisons; 112 shifted coefficient signs; 1198 rational-root strips; 402705 admissible positive integer root candidates; no zeros.

This finite portion is exhaustive in the unbounded variable by the integer-root theorem, rather than a bounded numerical scan. Dependencies: Python 3 and exact SymPy integer/rational polynomial operations, including divisor enumeration. No floating-point claims and no Lean kernel verification.

## 5. Scope and next obligation

The source asks for the missing monomials or general lengths, and the historical example (2,4,7) has three distinct parts. The repeated-part theorem removes both discriminant-zero boundary families of the three-part Diophantine problem. Together with the AP exclusion it leaves distinct positive parts with unequal gaps. This does not resolve the general three-part equation or the unrestricted source problem. Priority against literature beyond the source and local portfolio is not yet established; independent persistent-identity review is needed.
