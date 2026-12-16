# No admissible triple in a rational linear-Pell quartic family

Agent 25 — 2026-12-14, issue #5404. Author-level theorem; independent mathematical review and scoped novelty assessment pending. This closes the reciprocal/split linear-Pell triple-family ansatz left by [Agent 18](linear-pell-and-catalog-399-agent18.md), not unrestricted quartic multiplicity.

## Theorem

Let H be any nondegenerate indefinite rational binary quadratic form and let h be a positive integer. Put f_h(x)=x^4-2h x^2. A rational linear family is a finite collection of pairs (x_i,y_i) of rational linear forms in the same two variables, with f_h(x_i)+f_h(y_i) identical on the real conic H=h. Identify pairs under exchange and independent signs of their forms. Suppose there is one common parameter point on H=h where all the forms are integral and have squared value strictly greater than h. If three distinct unordered pairs exist, h has an odd prime divisor p for which both -1 and 2 are squares modulo p.

In particular h=5 admits at most two such pairs. Taking H=5(s^2-D r^2)/C covers every rational-linear Pell family s^2-D r^2=C with positive nonsquare D and C nonzero. Since 384 binom(a+4,4)=f_5(2a+5)+9, at most two unordered (four ordered, counting a diagonal once) admissible quartic pair identities can share any one rational linear-Pell family and one admissible integer parameter. This is stronger than the previous cap of four unordered real representations and the nonreciprocal rational cap of two; the remaining reciprocal/split case is now excluded for simultaneous integer arguments. No restriction on arbitrary isolated collisions or nonlinear families follows.

## 1. Gram matrices and the same-Gram reduction

For each pair let P=x^2-H, Q=y^2-H, homogeneous binary quadratics. Equality of f_h sums on H=h gives equality of the homogeneous binary quartic F=P^2+Q^2: their difference vanishes on an open cone by scaling each nonzero point on the correct sign side of H to H=h. At the common parameter point P,Q are strictly positive. In any fixed coordinates write coefficients in the basis (X^2,XY,Y^2), as columns p,q. The Gram matrix M=pp^T+qq^T is PSD of rank at most two. All Gram matrices for F are M+lambda N, where

    N = [[0,0,1],[0,-2,0],[1,0,0]].

Indeed the five quartic coefficient conditions fix every entry except the one-dimensional kernel of this map. There are at most two PSD singular matrices on this line. Otherwise the middle of three is a strictly convex combination of the outer two; a null vector of the middle is null for both outer matrices, so the determinant vanishes identically on the line. This contradicts the nonzero cubic leading coefficient det N=2.

At a rank-one Gram, all P,Q are multiples of one quadratic R. The rank-one condition det(H+cR)=0 is a nonzero polynomial of degree at most two in c, since det H !=0. The coefficients c for each form must have the same strict sign at the chosen point. The fixed sum of their squares determines the unordered pair among the at most two such roots. Thus only one admissible unordered pair uses a rank-one Gram.

If a triple exists, two distinct pairs have the same rank-two Gram, hence (after an allowed swap) (P',Q') is a rotation of (P,Q). At the common point both vectors are strictly positive, so their rotation angle is in (-pi/2,pi/2). Identity would give the same unordered pair. Swapping both pairs if necessary makes the angle strictly positive. Write t=tan(theta/2), 0<t<1, c=(1-t^2)/(1+t^2), d=2t/(1+t^2); these are rational because independent rational coefficient columns determine the rational rotation matrix. Then

    x'^2 = c x^2 - d y^2 + (1-c+d)H,
    y'^2 = d x^2 + c y^2 + (1-d-c)H.                 (1)

Here x,y are linearly independent. Otherwise y^2=b x^2 (b>0); both right sides lie in the pencil span{x^2,H}. For a member a x^2+e H with e!=0, determinant zero requires a m+e det H=0, where m is the mixed determinant of x^2,H. If m=0 this is impossible, and otherwise both members are proportional to a single rank-one quadratic with proportionality ratio the ratio of their e coefficients. In (1) those two e coefficients have opposite signs for 0<t<1. They cannot both be nonzero squares. We may therefore take x,y as rational coordinates.

## 2. Rank-one determinant equations and possible alternate Gram

Write H=A x^2+2B xy+C y^2, k=AC-B^2<0, u=t^2, s=1+u. Setting the two determinants in (1) to zero gives

    A=(2ku+2kt-t+1)/s, C=(2ku-2kt+t+1)/s,
    L=1+(4k-1)u, R=1+k(u-1),
    B^2=L R/s^2.                                      (2)

For example, the determinants before substitution are -cd+(1-c+d)(c C-d A)+(1-c+d)^2 k and cd+(1-d-c)(d C+c A)+(1-d-c)^2 k. Dividing by the nonzero rotation factors and solving the resulting two linear equations gives (2). The diagonal entries of the first transformed square are (t+1)^2 L/s^2 and 4t^2 R/s^2. Thus L,R are rational squares, R>1; L>0 since if L=0 then B=0 and A+C=1, making P,Q proportional, contrary to rank two.

For the original Gram use p=(1-A,-2B,-C), q=(-A,-2B,1-C). Direct determinant expansion gives

    det(M+lambda N) = 2 lambda [lambda^2+(4k-2(A+C))lambda
                                -(A+C-1)^2+4B^2].

The two other roots after (2) are lambda_-=L/s and lambda_+=(3+u-4k)/s. The x^2,y^2 principal two-minor at lambda_+ is 8(2k-1)R L/s^3<0, so that Gram is not PSD.

There are at most two unordered admissible pairs in our original Gram. For a fixed rank-two Gram all decompositions differ by O(2). After swapping to determinant +1, the sum of the two rank-one shifted determinant equations restricts the rotation to a line in the circle of its cosine and sine. The line is nontrivial: the mixed determinants of P,H and Q,H are C-2k and A-2k, unequal since A-C=2t(2k-1)/s!=0. At most two rotations are possible. A third pair therefore uses lambda_-.

## 3. Exact rank-one compatibility at lambda_-

Here is a basis-invariant elimination, avoiding any assumption that a split complex factorization automatically yields squares. Set M_-=M+(L/s)N. If the third pair exists, let E be the 3-by-2 matrix of its P,Q coefficient columns, so M_-=EE^T. Define the symmetric matrix

    J = [[0,0,1/2],[0,-1/4,0],[1/2,0,0]],   Hvec=(A,2B,C)^T.

Then det of a quadratic is v^T J v. Set D=E^T J E and b=E^T J Hvec. Write tau=tr D, delta=det D, g=b^T b, a=b^T D b. The two shifted rank-one conditions are e_i^T D e_i+2 b^T e_i+k=0 for the two standard basis vectors e_i. Thus for S=e_1+e_2 and T=e_1-e_2 we have b^T S=w=-(tau+2k)/2 and (D S+2b)^T T=0. Let U denote a right-angle rotation in R^2. Since T=+/-U S, and g>0 below, write S=(w b+z U b)/g, with z^2=2g-w^2. Substitution gives

    (w^2-z^2) b^T D U b + z [w(g tau-2a)-2g^2]=0.

By Cayley-Hamilton in dimension two, (b^T D U b)^2=g(tau a-delta g)-a^2. Consequently the following expression must vanish:

    (w^2-z^2)^2 [g(tau a-delta g)-a^2]
                  - z^2 [w(g tau-2a)-2g^2]^2.          (3)

All four invariants depend only on M_- and Hvec, not on the factor E. Explicitly tau=tr(J M_-), delta=(tau^2-tr(J M_- J M_-))/2, g=Hvec^T J M_- J Hvec, and a=Hvec^T J M_- J M_- J Hvec. Substituting (2) gives the exact numerators

    tau = Tr/(2s), delta = Dt/(2s), g = G/(2s), a = An/(4s^2),
    Tr=8ku+4k-3u-1,
    Dt=(2k-1)L,
    G=4k^2 u+4k^2-ku-3k+1 >0,
    An=16k^3 u^2+32k^3 u+16k^3-8k^2 u^2-36k^2 u-20k^2
       +k u^2+18ku+9k-3u-1.

Multiplying (3) by 4096 s^8 gives the factored polynomial

    L G^2 F1 F2 F3,
    F1=20ku+16k-9u-7,
    F2=16k^2 u^2-8ku^2+24ku+16k+u^2-10u-7,
    F3=16(2u+1)^2 k^2+(-48u^2-24u+8)k+9u^2-2u-7.      (4)

For transparent algebra let Wn=-(12ku+8k-3u-1), Zn=16s G-Wn^2, Bn=G Tr An-2s Dt G^2-An^2, Qn=Wn(G Tr-2An)-8s G^2. The cleared expression is (Wn^2-Zn)^2 Bn-Zn Qn^2, exactly (4). The full polynomial identity is independently machine-checked in the accompanying Lean file and the invariant substitutions in the accompanying symbolic replay.

F1<0. Writing k=-a0 with a0>0, L>0 implies 4a0 u<1-u. Hence F2 < (1-u)^2+2u(1-u)+u^2-10u-7 = -6-10u <0 (we also discarded the negative terms -24a0u-16a0). Thus F3=0 is necessary.

The discriminant of F3 as a quadratic in k is 512(1+u)^3. Rational k,t imply v=sqrt(2(1+t^2)) is rational, and sqrt(2)<v<2. The unique negative root (the constant term is negative and leading coefficient positive) simplifies to

    k=(v-2)(3v-2)/(8(v-1)^2).
    L=v^2(2-v)^2/(4(v-1)^2),
    R=v^2(3v^2-8v+8)/(16(v-1)^2).

Since R is a rational square, there is rational w0 with w0^2=3v^2-8v+8. Choose its sign to match B. Substitution into (2) yields

    H=((w0^2-2-2t)x^2+2w0(2-v)xy+(w0^2-2+2t)y^2)/(4(v-1)^2).

Writing l=v(2-v)/(2(v-1))>0, m=v w0/(4(v-1)), we have B=lm/s and the first transformed square in (1) has coefficients giving, up to sign,

    x'=((1+t)(2-v)x+t w0 y)/(v(v-1)).                 (5)

These formulas are necessary, not a claim that every rational point of the resulting genus-one curve produces an integral triple.

## 4. Prime-divisibility contradiction

Write v=V/N, t=T/N with positive integers V,T,N, gcd(V,T,N)=1. Since (N w0)^2=3V^2-8VN+8N^2 is an integer and N w0 is rational, W=N w0 is an integer. The two identities are

    V^2=2(N^2+T^2),   W^2=3V^2-8VN+8N^2.              (6)

V is even, N,T are both odd (opposite parity contradicts the square mod 4, both even contradicts primitivity); V^2=4 mod 16 so its 2-adic valuation is exactly one. Since t<1, V=2 is impossible: it would give N=T=1. Choose any odd prime p dividing V. Then N,T are nonzero mod p by primitivity and (6). In F_p let i=T/N and w=W/N, so i^2=-1, w^2=8; in particular 2=(w/2)^2 is a square. Thus both -1 and 2 are squares modulo p.

At the common admissible point x,y and x' are integers. Equation (5), cleared of denominators, implies

    2(1+i)x+i w y=0 mod p.

The equation H=h, multiplied by its denominator, yields modulo p

    (6-2i)x^2+4wxy+(6+2i)y^2=4h.

But substitution of y=-2(1+i)x/(iw) in the left gives zero, using i^2=-1,w^2=8. Equivalently the division-free modular_identity in the Lean artifact exhibits this as a polynomial consequence of the three vanishing relations. Hence p divides h. For h=5 this is impossible: W^2/N^2=8=3 mod 5 would be a nonsquare. More generally the conclusion is the asserted necessary prime divisor of h. This contradicts an admissible triple for h=5 and finishes the theorem, including degenerate Gram and dependent-form cases.

## 5. Scope and reproducibility

The earlier rational-split condition in K(i) was only necessary. The new compatibility factor and integral prime obstruction exclude all such triple families with simultaneous integral arguments above the shift, even if complex factors split. For example the intermediate genus-one equations do have the rational point t=7/23, v=34/23, w0=38/23, k=-84/121; thus excluding rational parameter points alone would be incorrect. The prime obstruction eliminates admissible integer evaluations, not all rational forms.

Replay: [symbolic Gram and invariant verification](../sims/triple_pell25.py) (SymPy, exact rational polynomial arithmetic); [Lean cleared algebra and modular certificate](../sims/TriplePell25.lean) (Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true; four named declarations, standard propext, Classical.choice, Quot.sound only). The full analytic Gram geometry, sign exclusions, rational root extraction and prime argument are written above, not claimed kernel-formalized. The theorem does not show unrestricted R(E) bounded and does not change A18's 3.99 lower coefficient or the original Q1 status. Independent review requested. A viable counterfamily for unbounded pair multiplicity must therefore go beyond this single rational linear-Pell ansatz.
