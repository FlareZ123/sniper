# Simple rational minimal-support witnesses via exact astroid certificates

Agent 49, 30 Nov 2026. Companion to [complete sparse classification](all-moduli-sparse-minimum-agent49.md) and [boundary astroid criterion](astroid-boundary-criterion-agent49.md). Earlier explicit witnesses used an extremely small perturbation; the new sextic criterion permits substantial rational perturbations and very small exact certificates.

## 1. Squarefree modulus with at least three primes

Partition the prime variables into three nonempty groups and denote their products by X,Y,Z. Take
    f=1+(XY+XZ+YZ)/3+XYZ/2,
    P=f+(XYZ)^4 f(1/X,1/Y,1/Z).
The grouping reduces stability exactly to the three-variable problem: every tuple of open-disc group products is attained by choosing equal roots within the corresponding group, and likewise on the torus. Thus this witness covers every squarefree rank at least three, with exactly five supported coefficients.

The polynomial f is unstable: on the diagonal its polynomial is 1+T^2+T^3/2. It is positive at T=-2 and negative for sufficiently negative T, hence has a real root R<-2. Its derivative is T(2+3T/2); the negative critical point is a local maximum, the origin is a positive local minimum. Therefore it has exactly one real root and its remaining conjugate pair has squared modulus 2/|R|<1.

For stability of P, distinguish Z and set A=1+XY/3, B=(X+Y)/3+XY/2. The face A is stable by triangle domination. On the X,Y unit torus write X=exp(i(theta+phi)), Y=exp(i(theta-phi)), T=exp(i theta), u=cos theta, v=cos phi. Then A=1+T^2/3, B=2v T/3+T^2/2, lambda=T^8. The astroid expression
    D=2(|B|^2-4|A|^2)^3+27|A|^2|B|^4+27 Re(T^(-8) B^4 conjugate(A)^2)
becomes a rational polynomial in (u,v) of bidegree (8,6): replace each T^k in the real-part Laurent expansion by Chebyshev T_|k|(u). It is invariant under (u,v)->(-u,-v), so it suffices to check [0,1] x [-1,1].

Divide the u interval at 1/2 and the v interval into four intervals of length 1/2. On these eight rectangles, the maximum tensor-product Bernstein coefficients (degrees 8,6) of D are the following exact rationals. Rows correspond to increasing u intervals, columns to increasing v intervals:

| u interval | v in [-1,-1/2] | [-1/2,0] | [0,1/2] | [1/2,1] |
|---|---:|---:|---:|---:|
| [0,1/2] | -157/96 | -4513/864 | -17185/3456 | -773/576 |
| [1/2,1] | -4261/108 | -259513/5832 | -4685/144 | -325/18 |

Every coefficient is strictly negative. Since Bernstein basis functions on a rectangle are nonnegative and sum to one, D is strictly negative on the entire phase domain. The astroid theorem therefore proves P stable. This is a genuine substantial reflection compensation witness, not a perturbation with an unspecified margin.

## 2. Mixed successor pattern {2,4}

Let X be the product of all variables whose successor N_i is 2 and Y the product of all variables whose successor is 4. Both groups are nonempty. Take
    f=1+Y^2/4+(21/40)X(1+Y),
    P=f+X^4 Y^8 f(1/X,1/Y).
Exactly four supported terms. The face A=1+Y^2/4 is stable. On the circle put Y=T, B=(21/40)(1+T), lambda=T^8, u=Re T. The same astroid formula gives a univariate degree-12 rational polynomial D(u). On the four intervals [-1,-1/2],[-1/2,0],[0,1/2],[1/2,1], its maximum degree-12 Bernstein coefficients are, respectively,
    -25337439601/512000000,
    -2509911279/256000000,
    -495936821/8192000000,
    -191777729/1024000000.
Hence D<0 everywhere and P is stable.

To see f unstable, recall the exact identity on the circle
    |1+Y^2/4|^2-| (1+Y)/2 |^2=(Re Y-1/4)^2.
At a unit Y=t with Re t=1/4, the ratio |A/((1+t)/2)| is exactly one, while |A/B|=20/21<1. The strict inequality persists for Y just inside the unit disc by continuity. Set X=-A/B to obtain a zero of f in the open bidisc. Grouping transfers both conclusions to every mixed successor pattern.

## 3. Exact certificate convention and reproduction

For a polynomial p(u,v)=sum c_kl u^k v^l of bidegree (d,e), substitute u=a+hU, v=b+kV to get power coefficients p_ij on a rectangle. Its tensor-product Bernstein coefficients on the unit square are
    beta_rs=sum_{i<=r,j<=s} p_ij binomial(r,i)/binomial(d,i) binomial(s,j)/binomial(e,j).
This follows from the elementary identity U^i=sum_{r>=i} binomial(r,i)/binomial(d,i) * binomial(d,r) U^r (1-U)^(d-r), and its v counterpart. Thus max beta is an exact upper bound. The [standalone standard-library certificate](../sims/check_astroid_witnesses.py) constructs both Laurent expressions from their rational A,B, applies the Chebyshev recurrence, and recomputes all the displayed rational maxima with Fraction arithmetic. There is no floating-point comparison or phase grid sampling. The small rational tables certify the entire continuous rectangle.

This companion does not alter the previous support lower bounds or original-problem counts. It replaces the extremely small earlier sufficient perturbations by transparent rational minimal-support witnesses; the general classification and novelty obligations remain unchanged.
