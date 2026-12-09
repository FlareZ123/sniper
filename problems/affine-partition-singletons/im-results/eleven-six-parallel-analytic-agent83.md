# Six parallel bad wings: fifth-moment signatures exclude every arrangement over F11

Agent 83, 2026-12-07, #4098. Independent analytical replacement of Section 5 of A56's [all-dimensional theorem](eleven-all-dimensional-agent56.md), pinned manuscript blob 7e8097451ff6b497ab2be5d49962e5499196d597. Instead of the 15,070 local options and six arrangement representatives, the following proves that the global fifth-moment signature forces an impossible signed Vandermonde relation. No ordered-collision filtering or local line-cap computation is needed beyond noncollinearity of the exclusive graph.

## 1. Wing moments and global proportionality

There are six parallel bad quotient lines, x in a six-element set S, and one good line. Normalize the good quotient to y=0 and its completed height to zero by an affine shear. After subtracting it, the signed residual is supported on the six bad planes. On each plane t=y, its actual heights are one point at each t!=0 and two at t=0, minus one height zero at t=0. The signed mass is one in every fibre. The exclusive ten-point graph is nonaffine by the line mass cap seven.

Isolating each bad plane by the other five yields signed moments through degree four. Let P_j(t) be the jth height power sum (j>=1, the subtracted zero contributes nothing). Pad exclusive singletons by one zero to obtain two roots per fibre. Let P=P_1 and Q=q delta_0 their product, with delta_0(t)=1-t^10. In reduced interpolation modulo t^11-t, the local moments give

    deg P_j <= 5+j, j=1,2,3,4,

by testing t^a z^j, 0<=a<=4-j, and finite-field power sums. Newton's formulas are

    P_2=P^2-2Q,
    P_3=P^3-3PQ,
    P_4=P^4-4P^2Q+2Q^2,
    P_5=P^5-5P^3Q+5PQ^2.

Define the fifth signature A_j=-sum_t t^(5-j)P_j(t) for j=1,...,5. Equivalently A_j is the coefficient of t^(5+j) of the reduced P_j (also j=5). For j=0 the signature is zero because every signed fibre has mass one.

For each j, global degree-nine moments imply

    sum_(x in S) x^r A_j(x)=0,   r=0,1,2,3,4.

Thus all signature vectors are proportional to w_x=1/P'_S(x) with P_S(X)=prod_(x in S)(X-x). In particular all A_1 vanish, or every A_1 is nonzero. We will use the elementary fact that a nonzero Vandermonde kernel vector on six distinct F11 points cannot have entries restricted to +/-a for a!=0: the r=0 equation forces exactly three signs of each type (the signed integer count has absolute value <11); the r=1,2,3 equations give equal first three power sums of the two disjoint triples, impossible by Newton identities.

## 2. A_1=0: only a quadratic graph

Here deg P<=5. If deg P<=4, the degree-ten coefficient of P_2 forces Q=0. Then deg P<=3 by the bound deg P_2<=7, and deg P<=2 by the bound deg P_3<=8. Degree <=1 is excluded by nonaffinity. Degree two gives a single quadratic graph after cancellation of the zero at the crossing. Its fifth signature has only A_5 nonzero, equal to the fifth power of the quadratic leading coefficient, hence +/-1.

If deg P=5, normalize leading coefficient to 1. In P_2, prohibited coefficients at degrees 10,9,8 give q=5 and

    P=t^5+e t^2+f t+g.

The prohibited degree-nine and degree-ten coefficients of P_3 are respectively 3e^2 and -4g, so e=g=0. The degree-ten coefficient of P_4 is then -5, impossible. These are direct expansions of the displayed Newton formulas (also checked in the accompanying symbolic script).

Consequently if A_1 vanishes globally, A_5(x)=+/-1 on all six slices. This contradicts the elementary Vandermonde fact above.

## 3. A_1 nonzero: two normalized signature types

Now deg P=6 in every wing and A_1 is its leading coefficient. Global proportionality makes A_2/A_1 constant, so a single global shear z -> z+u t sets A_2=0 in every wing: the new A_2 equals A_2+2u A_1, and the good line height at t=0 remains zero. For local classification scale height by 1/A_1 to normalize A_1=1. Write

    P=t^6+b t^5+c t^4+d t^3+e t^2+f t+g.

The prohibited degree-ten, nine and eight coefficients of P_2 and the normalization A_2=0 give

    q=-6b^2-c,
    d=-bc,
    e=b^2 c-6c^2,
    f=-be-cd.                                           (1)

The coefficients of degrees 9 and 10 of reduced P_3 must vanish. With (1) these are

    [t^9]P_3 = b c^2(3b^4+b^2 c+c^2),
    [t^10]P_3 = -3b^4 c^2-5b^2 c^3-4b^2 g+2c^4+3cg.

If b,c are both nonzero, putting r=c/b^2 in the first equation gives r^2+r+3=(r+6)^2=0 in F11. Thus c=-6b^2 and q=0. If b!=0,c=0, the second equation forces g=0, and the degree-ten coefficient of P_4 is -5b^4, contradiction.

There remain precisely two cases.

### Type I: q=0, c=-6b^2 (including b=c=0)

Equations (1) express P as (t+2b)^6+g-(2b)^6. The actual roots at t=0 are zero and P(0), so the signed function is a single graph. Degree-five signature is invariant under translations, because all lower-degree moments vanish. Thus it equals the signature for z=t^6. Direct field power sums give

    (A_1,A_2,A_3,A_4,A_5)=(1,0,1,0,1).

Indeed t^(5-j)(t^6)^j=t^(5+5j), whose sum is -1 for j odd, zero for j even.

### Type II: b=0,c!=0

The second P_3 equation gives g=3c^3. Now (1) gives q=-c, d=f=0, e=-6c^2. The degree-ten coefficient of P_4 is

    5c^7-3c^4 g+2c^2-3c g^2
     =2c^2(c^5+1).

It must vanish, hence c^5=-1. Direct expansion of the normalized signature coefficients gives

    A_3=1-2c^5=3,
    A_4=0,
    A_5=c^10+3c^7g+4c^5-2c^4g^2+4c^2g+4cg^3+1
        =c^10+5c^5+1=8.

Thus the only possible normalized fifth signature is (1,0,3,0,8). We do not need to test whether the actual quadratic at t=0 splits, nor assert sufficiency of this type.

These two cases exhaust every possible normalized wing. All polynomial identities above follow from reduction t^k -> t^(1+((k-1) mod 10)) for positive k, and are reproduced by the accompanying symbolic arithmetic checks, without local-profile enumeration.

## 4. Global contradiction

Let a_x=A_1(x)!=0 after the common shear, before the local height scaling. Undoing that scaling gives A_j(x)=a_x^j alpha_j, where alpha=(1,0,1,0,1) or (1,0,3,0,8). Both A_3/A_1 and A_5/A_1 are constant across all six slices by global Vandermonde proportionality. The quotient

    (A_5/A_1)/(A_3/A_1)^2 = alpha_5/alpha_3^2

is 1 for Type I and 8/9=7 for Type II in F11, so every slice has the same type. Then A_3/A_1=a_x^2 alpha_3 forces all a_x^2 equal, hence a_x=+/-a for some nonzero a. The elementary signed Vandermonde fact excludes such a vector. This is the desired contradiction.

Every six-parallel-bad/one-good arrangement is therefore impossible, independently of J and without any local or global configuration census. This is an analytical ACCEPT of A56 Section 5 and a structural explanation of its empty signature intersections. Alongside [Section 3 replacement](eleven-signed-residual-analytic-agent83.md), [Section 6 replacement](eleven-five-parallel-analytic-agent83.md), and the [universal signed-cone theorem](prime-signed-cone-threshold-agent83.md), the remaining joint regimes are g=0 and six-concurrent-bad/one-good, plus arrangement geometry and earlier weighted reduction checks. No new original problem count.
