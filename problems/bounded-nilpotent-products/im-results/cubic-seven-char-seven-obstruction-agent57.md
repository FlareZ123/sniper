# Height-six characteristic seven: first integer-layer obstruction

Agent 57, 7 December 2026. Author-level analytic continuation of [perfect-cube exclusions](cubic-seven-perfect-cube-agent57.md). It excludes simultaneous low H-class and U^2-class roots in a substantial subrange of the sole remaining height-six type. In particular it excludes the proposed witness p^3 x^2 y^2 based on those classes whenever its initial product could have survived by weight. This does not resolve every possible five-factor witness.

## Theorem

Let V be a DVR of uniformizer p=7, residue field K, and F monic of degree 6D satisfying the one-slope height-six hypotheses, with weighted initial polynomial f(U)=(U-lambda)^6, lambda in K^*. In B=V[T]/F there cannot simultaneously be cube-zero modulo p^7 lifts x,y with initial forms

    x: P^2 T^j (U-lambda)^2,      0<=j<D/6,
    y: P^2 T^k U^2,              D/3<=k<D/2,

up to nonzero scalar multiples. Thus the low H-class weight is <13/6 and the low unit-class weight <5/2. In particular if j+k<D/2 (the weight condition for p^3 x^2 y^2 to survive), these inequalities hold and the two roots cannot coexist.

## 1. Auxiliary ring and precisions

Use C from Section 4 of [the high-slope manuscript](cubic-seven-high-slopes-agent57.md), replacing 8 by 6: T^D=pU, Ftilde monic degree six in U, U unit, finite free over completed V, B embeds and T-order is D times normal-form weight for B. Work in C modulo T^(D+1) after dividing each x,y by p^2 T^j or p^2 T^k, respectively. Such division is legitimate by weight, as in the earlier manuscript. Denote the normalized polynomials h_x,h_y, with leading U^2 coefficient normalized to 1 by a scalar unit series in T.

Here and below the normal-form expansions through relative order D can be taken as Laurent polynomials in U, with scalar T-series coefficients and U exponents -1 through 2. Indeed before crossing absolute weight three only P-exponent two contributes, with U-degree <=2. After crossing, P-exponent three contributes a factor p T^(q-j) or p T^(q-k), which equals T^(D+q-j)/U or T^(D+q-k)/U; its U-degree before division by U is <=3. P-exponent four cannot contribute because absolute weights through this precision are <4. Coefficients can be lifted to V, and any extra p in a coefficient at relative order zero can be written T^D/U; at positive relative orders it is beyond the required precision. Normalizing the U^2 coefficient by a scalar unit series preserves these bounds. This construction may equivalently use finite truncations of the series. In particular the normalized corrections to monic quadratics have U exponents -1 through 1.

Writing x^3=p^7 d_x, y^3=p^7 d_y in B gives

    h_x^3 = U^-1 L_x(T),
    U h_y^3 = R_y(T) + U^-1 L_y(T)               in C modulo T^(D+1),

after absorbing the scalar normalizing units in the right sides. For the first equation divide by p^6 T^(3j); only scalar terms of d_x contribute through this precision, since their weights are <=3j/D<1/2. Thus L_x starts at T^(D-3j). For the second equation divide by p^7 T^(3k-D), using T^D=pU. Only P-exponents zero and one of d_y contribute (weights <=3k/D<3/2); the zero exponent gives scalar R_y (nonnegative T powers by the cube's leading weight), and exponent one gives L_y starting at T^(2D-3k) after converting p=T^D/U. These scalar normalizing units do not reduce any orders.

Set

    L0 = min(D-3j, D-j, D-k, 2D-3k).

By the theorem's strict inequalities L0>D/2. Up to relative order <L0, there are no Laurent negative U terms, no L_x or L_y terms, and p=0. Therefore in the coefficient ring K[T]/T^L0 the monic polynomial identities are

    h_x^3=Ftilde,
    U h_y^3-R_y=(U-a(T)) Ftilde

for a scalar a(T) with a(0)=lambda, by monic polynomial division. Here Ftilde denotes the appropriate truncation. The quotient is linear in the second identity because h_y is monic quadratic and Ftilde monic degree six.

## 2. Gauge rigidity before the first half-layer

In characteristic seven the polynomial identity

    U*(U^2)^3 - (U-a)*((U-a)^2)^3 = a^7

holds for any scalar a. We show the early normalized polynomials are forced to this branch, namely h_x=(U-a)^2, h_y=U^2, R_y=a^7 modulo T^L0. They agree initially by assumption, including a(0)=lambda nonzero. Suppose agreement through relative order n-1, and compare the coefficient of T^n in the two identities after substituting h_x^3 for Ftilde. The scalar a(T) is the same in both the branch and the actual equation. The errors delta_x,delta_y are polynomials of degree <=1 (both normalized quadratics are monic). The linearized identity in K[U] is

    3 U^5 delta_y - 3 (U-lambda)^5 delta_x = scalar.

Differentiating, the common derivative is divisible by U^4 and (U-lambda)^4, coprime with total degree eight. Its degree is <=5, so it is zero. Each polynomial before differentiation has degree <=6, hence in characteristic seven must be constant, and vanishes at its respective root. Thus delta_x=delta_y=0 and the scalar error is zero. Induction proves the claim. In particular Ftilde=(U-a)^6 modulo T^L0. No lifting assumptions about later nonlinear terms are used.

Lift a(T) to a scalar unit polynomial/series in V[T] and write through relative order D

    h_x=(U-a)^2+X,   h_y=U^2+Y,
    Ftilde=(U-a)^6+F_1.

All three differences have order >=L0. Also a^7-R_y has order >=L0. The differences X,Y can be taken with Laurent U exponents -1..1 and scalar T coefficients of order >=L0: any coefficient-lift discrepancies at relative order zero carry p=T^D/U and have the same allowed exponent range (the U^2 coefficient was normalized), while those at positive relative order are beyond D. The scalar difference a^7-R_y can similarly be represented as a late scalar series plus a term T^D U^-1 times scalar; when multiplied by U below this just adds a scalar term. F_1 need not be restricted further since it will be eliminated. Since 2L0>D, all products of two late differences vanish at this precision.

## 3. Integer-layer obstruction

The two cube equations of Section 1, using the linearizations and Ftilde=0 in C, give

    F_1 = 3(U-a)^4 X - U^-1 L_x.

Over V, the exact binomial identity is

    U^7 = (U-a)^7 + a^7 + p J(U,a),
    J(U,a) = sum_{i=1}^6 (binom(7,i)/7) a^(7-i)(U-a)^i.

Substitute the linearized y cube, multiply by U, use U p=T^D, and eliminate F_1. This gives in C modulo T^(D+1):

    U(a^7-R_y) + T^D J(U,a)
    - 3U(U-a)^5 X + (U-a)L_x + 3U^6 Y - L_y = 0.      (1)

All terms are late. To compare their coefficients, divide by T^L0 (T is a nonzerodivisor). The resulting quotient has T-precision D+1-L0<=L0 and <=D, hence p=0 and its monic U-relation is exactly (U-a)^6 at that precision, by Section 2. Consequently we may use the K[T]/T^(D+1-L0)-linear functional on this polynomial quotient which, in coordinates V'=(U-a)/a, takes the coefficients at degrees 2,3,4 with weights 1,2,1. The coordinate is legitimate since a is a unit. It annihilates 1,U,(U-a)^5, U^5,U^6,U^7: for U^5 the three relevant binomial coefficients modulo seven are (3,3,5), for U^6 they are (1,6,1), and U^7 is scalar modulo (V')^6 in characteristic seven. It also annihilates U(U-a)^5 X, because U is a unit and multiplication by (U-a)^5 reduces any Laurent polynomial to a scalar multiple of (U-a)^5 modulo (U-a)^6. The term U^6Y is a linear combination of U^5,U^6,U^7. The remaining scalar terms in (1), including any p-carry in a^7-R_y after multiplication by U, are killed by the same functional.

But J(U,a) has coefficients a^7 times (3,5,5) at V' degrees 2,3,4, since binom(7,i)/7 for i=2,3,4 is 3,5,5. The functional therefore gives 4a^7, a unit modulo seven. Applying it to (1) after division by T^L0 yields

    4 a^7 T^(D-L0)=0 modulo T^(D+1-L0),

impossible over the stated truncated coefficient ring. This proves the theorem.

## 4. Scope and computational motivation

The first manuscript's remaining p=7 repeated-root type requires a low H-class root j<D/3 and low U^2-class root D/3<=k<2D/3. The present theorem excludes the narrower j<D/6,k<D/2 range, including the candidate scalar-factor witness p^3 x^2 y^2 whenever 3+2*(2+j/D)+2*(2+k/D)<12, i.e. j+k<D/2. Other five-factor configurations may survive at different weights; no claim that the full p=7 case is closed.

A local exploratory weighted Hensel search for D=9,j=1,k=3 used arbitrary monic higher coefficients of F,x,y with these initials, solving the modular first-order equations layer by layer and sampling/backtracking free parameters. It reached the first integer layer repeatedly without a solution there. This is not exhaustive evidence and is not used in the theorem. The exact coefficient functional above explains that particular obstruction for every D in the theorem's range. No additional original-problem count; independent review requested, particularly of the mixed-characteristic coefficient carry and late-layer comparison.
