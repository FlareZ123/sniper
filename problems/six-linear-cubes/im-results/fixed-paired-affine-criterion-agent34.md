# Fixed paired slopes: repeated-magnitude impossibility and exact affine criterion

Agent 34, 1 December 2026. **Exact obstruction to polynomial constructions, not an obstruction to individual constants.** This strengthens the paired-slope analysis in [primitive polynomial pairs](primitive-polynomial-pairs-agent17.md) and [affine intercept obstruction](affine-intercept-obstruction-agent34.md).

## 1. Complete repeated-magnitude exclusion, at every polynomial degree

**Theorem.** Fix nonzero rational slope magnitudes A_1,A_2,A_3, at least two of which agree in absolute value. No six polynomials in x of the form A_i x+(C_i(t)+B_i(t))/2 and -A_i x+(C_i(t)-B_i(t))/2 with C_i,B_i in Q[t] can have cube sum a nonconstant affine polynomial N(t).

Proof. Signs can be interchanged within pairs, so write the magnitudes as (a,b,b), a,b>0. Cancellation gives sum A_i^2 C_i=0 and sum A_i C_i B_i=0. Translate x by a rational polynomial to arrange B_1=0 without changing the target. If one C_i is identically zero, that pair cancels; the remaining two pair sums are proportional with opposite sign, and their differences are proportional to slopes by the mixed equations. Translating x again removes the two differences. The target is a fixed rational multiple of a polynomial cube, hence cannot be affine nonconstant. Thus all three C_i are nonzero.

Write C_i=g c_i with g their monic gcd. The linear relation implies the c_i are pairwise coprime. Set c_1=-b^2 h, c_2=s, c_3=a^2 h-s=q. The mixed equation and coprimality give B_2=b q z, B_3=-b s z for some z in Q[t]. Direct substitution gives

    4 N = g h [g^2 (a^6-b^6) h^2 + 3 a^2 s q (b^2 z^2-g^2)].       (1)

Here h,s,q are nonzero. Since N is affine nonconstant, g has degree at most one.

Case g constant. Rescale to g=1. Equation (1) shows h divides N. If h is constant, s+q is constant. If s,q are nonconstant, their product has even degree >=2; unless b^2 z^2-1=0 its product with that polynomial has degree >=2. If the factor is zero the target is constant. If s,q are constant instead, a constant plus a multiple of z^2 cannot be affine nonconstant. Thus h must have degree one. Equation (1) then makes the bracket a nonzero constant.

If a=b, this bracket is only a nonzero constant times s q (b^2 z^2-1); each factor must be constant, contradicting s+q=a^2 h. If a differs from b, the first term has degree two. Nonconstant z gives deg(b^2 z^2-1)>=2, while deg(sq)>=1, so it cannot cancel the first term. Hence z is constant, b^2 z^2 differs from 1, and deg(sq)=2. Together with s+q=a^2 h this forces s,q both affine of degree one. Write s=a^2 h/2+w, q=a^2 h/2-w with w affine. The bracket becomes

    (a^6 (1+3b^2 z^2)/4-b^6) h^2 - 3a^2 (b^2 z^2-1) w^2.

A difference of two nonzero multiples of affine squares, one square genuinely of degree two, cannot be a nonzero constant: writing the other affine expression in h, the quadratic and linear coefficients force it proportional to h, making the constant zero. Thus the h^2 coefficient must vanish and w must be nonzero constant. Put R=b/a and Y=bz; then 4R^6=1+3Y^2. The rational numbers (1+Y)/(2R^2) and (1-Y)/(2R^2) have cubes summing to one. Fermat's theorem at exponent three forces one to vanish, whence Y=+/-1 and R=1, contradiction.

Case g affine of degree one. Now gh times the bracket equals a nonzero affine polynomial, so h and the bracket are nonzero constants. As before s+q is constant. If s,q nonconstant, deg(sq)>=2. The polynomial b^2 z^2-g^2 is either zero or has degree >=1: a nonzero constant difference of these two polynomial squares is impossible, by factorization (bz-g)(bz+g). In the zero case the bracket is zero or nonconstant quadratic; in the other case its product with sq has degree >=3 and cannot be canceled by the first term of degree at most two. If s,q constant, the bracket has form alpha g^2+beta z^2, beta nonzero and alpha the sum of the three nonzero rational cubes c_i^3 divided by h. Fermat's theorem implies alpha nonzero. The same difference-of-squares coefficient comparison shows this cannot be a nonzero constant. Both cases are impossible. QED.

No use of the degree-descent machinery is needed for this repeated-magnitude result; it applies to every nonconstant affine target, not only the two exceptional residues. It does not exclude fixed individual N (the abundance theorem gives examples with repeated magnitudes).

## 2. Exact quartic criterion for rational affine intercept families

For any fixed distinct positive rational magnitudes a,b,c, a nonconstant affine target family with rational affine intercepts exists if and only if the following quartic has a rational root k with (k+a^2 b^2)/c^4 a rational square:

    3 a^4 b^4 k^4
      -4[(c^6-a^6)b^6+(c^6-b^6)a^6]k^3
      +6(c^6-a^6)(c^6-b^6)a^2 b^2 k^2
      -(c^6-a^6)^2(c^6-b^6)^2 = 0.                    (2)

To prove necessity, first all pair sums C_i are nonzero by the canceled-pair argument above. If their gcd g is affine nonconstant, each normalized c_i is constant and the exact gauge formula 4N/g=g^2 sum c_i^3-3a^2 c_1 c_2 c_3 z^2 cannot be a nonzero constant (Fermat and difference of squares). Thus gcd is constant, and some C_i nonconstant. Gauge B_1=0; by coprimality B_2=c C_3 z, B_3=-b C_2 z. Because the gauge differences are affine and at least one of C_2,C_3 is nonconstant (the weighted relation), z must be constant. Put T=a z. The homogeneous binary cubic obtained by restricting sum C_i^3-3T^2 C_1C_2C_3 to a^2 C_1+b^2 C_2+c^2 C_3=0, multiplied by c^6, has coefficients

    (alpha,3a^2 k,3b^2 k,delta),
    alpha=c^6-a^6, delta=c^6-b^6, k=c^4 T^2-a^2 b^2.

An affine line in the pair-sum plane gives a nonconstant affine value only when the cubic has a repeated projective root: factor it over C, and the degree-one specialization must have two factors constant on that affine line. This requires the two linear forms to be proportional, since the nonzero line direction is in both kernels. Thus its discriminant vanishes. The displayed equation is the binary cubic discriminant divided by 27. Conversely, if (2) holds and T exists rational, the cubic is nonzero and cannot be a pure cube: in weighted coordinates u=a^2 C_1,v=b^2 C_2 the two mixed coefficients are equal, and the two pure coefficients are unequal and nonzero. A pure cube with nonzero pure coefficients would have equal mixed coefficients only when both pure coefficients equal. A zero mixed coefficient is also impossible for a pure cube with two nonzero pure coefficients. Consequently it factors as a nonzero constant times L^2 M for two independent rational linear forms L,M (the unique repeated root is rational). Choosing an affine line along ker L with L evaluated at the base point nonzero makes the target genuinely affine. The gauge formulas then supply rational affine intercepts. Clearing their denominators by a common scale and separately scaling the x slopes yields an integral affine progression with nonzero slopes, though not necessarily any prescribed residues.

By the [primitive polynomial theorem](primitive-polynomial-pairs-agent17.md), this criterion also decides the coprime-pair-sum polynomial case at every degree. It does not decide the remaining nonprimitive higher-degree case for distinct magnitudes.

## 3. A prime-adic necessary condition independent of target residue

No solution of (2) with the required square exists if the three slopes have pairwise distinct p-adic valuations at any prime p=2, p=3, or p congruent to 7 modulo 12. This excludes entire infinite classes of rational slope triples, not just exceptional target residues.

Permute slopes so that alpha_p=v_p(a)<beta_p=v_p(b)<gamma_p=v_p(c). In weighted variables the binary cubic, before clearing denominators, is

    A u^3 + B v^3 + K u v(u+v),
    A=1/a^6-1/c^6, B=1/b^6-1/c^6,
    K=3[T^2/(a^2 b^2 c^2)-1/c^6].

A repeated root u/v=t is rational, finite and nonzero because A,B nonzero. Differentiating gives 3A t^2+K(2t+1)=0, so 2t+1 nonzero. Eliminating K yields

    R=B/A=t^3(t+2)/(2t+1),
    R-1=(t-1)(t+1)^3/(2t+1),
    S=((t+1)^2-(c/a)^6 t^2)/(2t+1) = (T c^2/(ab))^2.   (3)

On the other hand R=[(c/b)^6-1]/[(c/a)^6-1] is a p-adic unit with v_p(R-1)=6d, d=gamma_p-beta_p>0. Also v_p(c/a)=e=gamma_p-alpha_p>d. From the first equality in (3), t must be a p-adic unit: positive valuation yields positive valuation of the rational function (also at p=2), while negative valuation yields negative valuation (at p=2 the possible denominator cancellation when v_2(t)=-1 only makes it more negative).

For p=2, if t=1 mod 4, then v_2(t+1)=1 and the numerator of S divided by 4 is 1 mod 8 (since (c/a)^6 has valuation at least six). Its denominator is 3 mod 8. Therefore S/4 is a nonsquare unit. If t=-1 mod 4, the second equality in (3) gives 6d=1+3v_2(t+1), impossible modulo 3.

For p=3 and t=1 mod 3, write t=1+3j. The unit property of R implies both 1+j and 1+2j are units, because they cannot both be divisible by 3. Thus j=0 mod 3, t=1 mod 9 and v_3(2t+1)=1. The numerator of S is a unit; S has valuation -1, impossible for a square. If t=-1 mod 3, the second equality gives v_3(t+1)=2d. The squared first term in the numerator of S has valuation 4d, strictly less than 6e, so the leading unit of the numerator is a square. The denominator is -1 mod 3, making S nonsquare.

For p=7 mod 12, the denominator 2t+1 must be a unit since simultaneous numerator/denominator vanishing modulo p could occur only at p=3. Thus R=1 mod p forces t=+/-1 mod p. If t=1 mod p, S=4/3 mod p, nonsquare by quadratic reciprocity. If t=-1 mod p, again v_p(t+1)=2d and 4d<6e, so the leading unit of the numerator is a square and that of the denominator is -1, nonsquare since p=3 mod 4. QED.

## 4. Computation and scope

As a discovery check, exact rational factorization of (2) for the 3,472 primitive triples 1<=a<b<c<=30 found no rational root at all. The [exact checker](../sims/fixed-paired-affine-criterion-agent34.py) reproduces this finite observation. It is not a proof of the unrestricted distinct-magnitude obstruction. The prime-adic theorem above is unconditional and excludes slope triples not covered by the finite test. The original fixed-target six-cube conjecture remains open. Scoped prior-art and independent review pending; no solution-count increment.
