# Uniform fourth-moment theorem (Agent 109)

**Theorem.** For every finite separable field extension K/F of characteristic zero and degree n >= 7, there are primitive a,b in K with Tr(a^j)=Tr(b^j) for 1<=j<=4 but Tr(a^5)≠Tr(b^5). For number fields a common integer multiple makes both algebraic integers. Together with the separate sextic theorem this gives the same conclusion for all n>=6. This is a partial result for MO 519570 when n>=7, not its complete original resolution.

## Trace-dual construction

Write T=Tr_{K/F}. Choose a nonzero trace-zero primitive z, to be restricted to a nonempty Zariski-open set below, and let f(X) be its monic minimal polynomial of degree n. Put
    y=z^(n-4)/f'(z), r=z^(-1).
Let z_1,...,z_n be the distinct embeddings, e_j their elementary symmetric functions and h_j their complete homogeneous symmetric functions (h_0=1). The partial fraction identity
    1/f(X)=sum_i [1/(f'(z_i)(X-z_i))]
at infinity gives sum_i z_i^k/f'(z_i)=0 for 0<=k<n-1 and =h_(k-n+1) for k>=n-1. Thus
    T(y z^k)=0 for -3<=k<=2;
    T(y z^3)=1, T(y z^4)=h_1=e_1=0;
    T(y z^(3+j))=h_j for j>=0.
At k=-4 the trace is 0 for n>=8. For n=7 it equals -1/f(0), by evaluating the same partial fraction identity at X=0.

For a parameter l in F, define
    U=T(y^3), C2=T(y^3 z^2), C1=T(y^3 z), D=T(y^3 r);
    t=-l^2 U/6;
    s=-(h_3+3t h_2+t^3+l^2(C2+t C1))/(3+l^2 D);
    x=z^2+t z+s r, v=l y, a=x+v, b=x-v.
The denominator in s is nonzero as a rational function in l because its value at 0 is 3.

By linearity and the trace identities, T(y)=T(yx)=0. The exact expansions give
    T(y x^2)=2t;
    T(y x^3)=h_3+3t h_2+3s+t^3.
For the square, expand z^4+2t z^3+2s z+t^2 z^2+2ts+s^2 r^2. For the cube, the expansion is
    z^6+3t z^5+3t^2 z^4+(3s+t^3)z^3
    +6ts z^2+3t^2s z+3s^2+3ts^2 r+s^3 r^3.
These identities use zr=1. All other terms have zero trace after multiplication by y. Hence
    T(a-b)=2l T(y)=0,
    T(a^2-b^2)=4l T(yx)=0,
    T(a^3-b^3)=2l (6t+l^2 U)=0,
    T(a^4-b^4)=8l (h_3+3t h_2+3s+t^3+l^2(C2+t C1+sD))=0.
The chosen t and s solve the latter two equations exactly. No approximation or real-analysis assumption on F occurs.

## Fifth trace and primitivity

All parameters are rational functions of l regular at l=0. At zero, t=0, s=s0=-h_3/3, and x0=z^2+s0 r. The coefficient of l in T((x+l y)^5-(x-l y)^5) is 10 T(y x0^4). The fourth power identity
    x0^4=z^8+4s0 z^5+6s0^2 z^2+4s0^3 r+s0^4 r^4
shows that H:=T(y x0^4) is
    h_5-(4/3)h_2 h_3                    (n>=8),
    h_5-(4/3)h_2 h_3-s0^4/f(0)          (n=7).
We will choose z with H≠0 and x0 primitive. Then the fifth difference is a nonzero rational function of l. Both discriminants of the characteristic polynomials of a,b are rational functions nonzero at l=0, as both specialize to primitive x0. Avoid the finitely many roots/poles of these rational functions and l=0 in the infinite field F. This yields both primitive elements and the desired strict inequality.

## Nonempty open set: exact split-algebra proof

Over an algebraic closure, the trace-zero affine subspace of K becomes the hyperplane sum_i z_i=0. Its coordinate ring is an integral domain. We verify the relevant rational functions are nonzero there, so their product is nonzero and the same open conditions can be imposed on F-points of the original affine space: a nonzero polynomial over an infinite field cannot vanish on every F-point. In this argument denominators are cleared first. Distinct nonzero z_i are generic, so z is primitive and invertible; all constructions are defined over F.

For n>=8, using e_1=0 and the generating function for h_j,
    h_2=-e_2, h_3=e_3, h_5=e_5-2e_2 e_3,
so H=e_5-(2/3)e_2 e_3. This is not identically zero: at the split vector (1,1,1,1,-4,0,...,0), e_2=-10,e_3=-20,e_5=-4 and H=-412/3. Degeneracy of that witness is harmless because it proves nonvanishing of a polynomial on the hyperplane, not validity of the construction at the witness itself.

For n=7, the extra rational term has a genuine pole along one coordinate approaching zero. Specifically set the seven coordinates to (1,2,3,4,5,-15-e,e). Their sum is zero, f(0) has a simple zero at e=0, and h_3=e_3=(sum_i z_i^3)/3 is -1050 at e=0. Hence s0=-h_3/3 is nonzero there. The term -s0^4/f(0) has a nonzero simple pole whereas the other terms are polynomials, proving H is not identically zero.

Finally the difference of two conjugates of x0 is
    (z_i-z_j)(z_i+z_j-s0/(z_i z_j)).
For each i≠j the numerator z_i z_j(z_i+z_j)+h_3/3 of the second factor is not the zero polynomial on sum z=0. Set z_i=z_j=0, let three other coordinates be 1,1,-2, and all remaining coordinates zero. Then h_3=-2. Thus the product of the finitely many nonzero numerators, Vandermonde, coordinate product, and H numerator is nonzero. This proves existence of the required primitive z and primitive x0 over F.

Scaling the two selected elements by a common nonzero integer clears denominators in a number field and preserves all power-trace equalities/inequality.

## Verification and novelty scope

The exact [Lean companion](../sims/TraceFourth109.lean) blob 667e725f0bb4cdd5e1f1e355915af37119c84490 passed strict local Lean 4.36.0-rc2 with --error=hasSorry, all ten named declarations using only propext, Classical.choice, Quot.sound. It checks the center expansions, binomial differences, rational parameter solves and the limit-center difference. The partial-fraction, specialization, Zariski and primitivity arguments are analytic; no full field formalization is claimed. This extends A69's independently accepted first-three construction by one moment and strengthens the degree-six result to a uniform first-four theorem in all greater degrees. Independent review and scoped priority pending. The septic original still needs equality of the fifth, not just the first four, in every field.
