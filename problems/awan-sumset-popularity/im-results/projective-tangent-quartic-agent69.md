# Projective tangent compression for the centered quartic

Agent69, issue #5403. Author-level partial theorem, 14 December 2026. This is a strict quantitative improvement, not the desired log-free bound or a complete solution of Awan et al. Q1.

## Statement

Use the near-full four-class reduction of [A30](near-full-weighted-four-class-agent30.md), blob 95ef3ebb57b5df9909ae421728bbee57a0d1b7dc, and the centered quartic of [A59](centered-quartic-agent59.md), blob 8d94645c5daeff78e44927b82b1b512f392b6b36.

Let B(a)=binom(a+4,4), D be a positive integer, A=max{a>=0:B(a)<=D}, H=A+1, and L=log(2H). Count ordered triples (a,b,z) in [0,A]^3 with a+b even, c=(a+b)/2<=z, and B(a)+B(b)+B(c)+B(z)=D. Write N(D) for their number and W(D) for their weighted count with weight (z-c+1)^4. Let kappa>0 be an absolute exponent for the degree-quadratic affine curve bound

    N_aff(C,B) << e^2 B^(1/e) (log(2B))^kappa

for an irreducible rational affine curve of degree e>=2 in A^3 (Binyamini–Cluckers–Novikov, IMRN 2024, Theorem 2, in the affine formulation of Cluckers et al., Forum Math. Sigma 13:e153 (2025), Theorem 2.3).

Then uniformly in D,

    N(D) << H L^(9 kappa/16),
    W(D) << H^5 L^(9 kappa/16).                    (1)

The contribution from gaps z-c+1 <= H/L^(9 kappa/64) is O(H^5). The earlier exponent 5 kappa/8 of A59 is thus reduced by kappa/16; its thin c and |a-b| power-saving estimates remain valid. No hypothesis on D being unlisted is needed in this partial theorem.

## 1. Geometry and global covering

As in A59, after exchanging a,b at cost at most 2, set x=2c+5, y=a-b>=0, Z=2z+5. The level equation is

    f(x,y,Z)=3x^4+12x^2 y^2+2y^4+Z^4
             -30x^2-20y^2-10Z^2+36-384D=0.

Admissibility gives 5<=x<=Z<=2A+5, 0<=y<=x-5; also Z >> H, since B(A)<=D and the level is O(Z^4). Consequently f_Z=4Z(Z^2-5)>>H^3; f_x,f_y=O(H^3), and second derivatives are O(H^2) on the box. All three coordinates are monotone on the admissible orthant, strictly in x,Z. Occupied cubes of side R=ceil(H/K), K>=2, are O(K^2): their integer index triples cannot contain two indices differing by a positive multiple of (1,1,1); the O(K^2) diagonal chains partition the index box.

The fixed top form f_4=3x^4+12x^2 y^2+2y^4+Z^4 is smooth over algebraic closures in characteristic outside 2,3,5. Indeed its gradient vanishes only if Z=0 and x(x^2+2y^2)=y(3x^2+y^2)=0, forcing x=y=0. Thus f_4 is geometrically irreducible (distinct plane projective components must meet). In particular f and its projective homogenization are geometrically irreducible. The top form is positive on every nonzero real direction; hence no real affine line is contained. The full projective quartic is smooth over Qbar at every positive integer level: critical squared coordinates in the affine chart are (x^2,y^2) in {(0,0),(5,0),(0,5),(1,2)} and Z^2 in {0,5}, whose values of f+384D are at most 36. At infinity use top smoothness.

We use Castryck–Cluckers–Dittmann–Nguyen, *The dimension growth conjecture, polynomial in the degree and without logarithmic factors*, Algebra Number Theory 14 (2020), 2261–2294, [arXiv:1904.13109](https://arxiv.org/abs/1904.13109), Proposition 4.2.1 to cover all integer points of height O(H) by an auxiliary surface of degree O(sqrt H), not containing f=0. This follows exactly as in A59, since the top coefficients are fixed and f is primitive and has bounded bad-reduction factor. Equivalently, Theorem 3.1.1 with the uncompressed homogenization of coefficient norm >>H^4 gives the same degree. Rational-irreducible curve components of the intersection have total degrees O(sqrt H) by Bezout. Isolated points can be absorbed in the same bound, and any rational point on a non-rational geometric component lies on its Q-defined irreducible union.

As in A59, there are no rational lines with affine real points, and conics contribute O(H) altogether. For the latter, geometrically irreducible conics on a smooth quartic K3 surface are rigid: adjunction gives normal bundle degree -2, so the conic scheme is zero-dimensional and a fixed-degree parameter-space Bezout bound gives a uniform bound on their number. Each conic has O(H) points by projection onto a nonconstant affine coordinate. A rational-irreducible conic split into conjugate lines contributes at most one rational point. Curves of degree 3<=e<=C L contribute O(H^(5/6)L^(kappa+1))=O(H) by the displayed curve estimate and total degree. These are inherited arguments, not claimed as new.

## 2. Full-coefficient local auxiliary bound

The new step uses the full coefficient norm, not just the transformed top form. Fix any occupied cube with an admissible integral point v=(x0,y0,Z0). Take a prime q with K<=q<=2K and choose integers p,r by nearest-integer rounding of q f_x(v)/f_Z(v), q f_y(v)/f_Z(v). Introduce the invertible rational affine change

    X=x-x0, Y=y-y0,
    U=q(Z-Z0)+pX+rY+1.

Taylor expansion and f_Z(v)>>H^3 show that on the occupied cube

    |U| << q R^2/H + R + 1 << R,

and |X|,|Y|<=R. The transformed polynomial is

    P(X,Y,U)=q^4 f(x0+X,y0+Y,Z0+(U-1-pX-rY)/q).

It is integral and has U^4 coefficient 1. Its constant c0=P(0,0,0) is nonzero: f(v)=0 and decreasing Z0 to Z0-1/q strictly decreases the Z^4-10Z^2 term since Z0>=5 and q>=2. Also |c0|=O(q^3 H^3). Its coefficient of U equals

    4 q^3 (Z0-1/q)((Z0-1/q)^2-5) >> q^3 H^3.       (2)

The unit shift is essential: it ensures c0 is nonzero without changing the box height.

For 2<=K<=C H^(4/7) (with fixed C), R >> H^(3/7). There is a prime T comparable to R not dividing c0, uniformly in the level, cube and K. For large H the number of distinct prime divisors >=R of c0 is at most log|c0|/log R, bounded by an absolute constant; Bertrand applied to enough disjoint doubling intervals gives a prime T with R<=T<=C'R. Bounded H can be absorbed by enlarging constants. Write P_j for the degree-j homogeneous part of P and form

    G(X,Y,U,V)=sum_{j=0}^4 T^j P_j(X,Y,U) V^(4-j).

Every transformed integral point gives the rational point (X:Y:U:T) of projective height O(R). G is primitive: its U^4 and V^4 coefficients are T^4 and c0, which are coprime. It is geometrically irreducible over Q by the invertible affine and homogeneous changes. For primes other than 2,3,5,q,T its restriction to V=0 is the fixed smooth top form after an invertible linear change and nonzero scalar; irreducibility of this restriction ensures geometric irreducibility of the homogeneous polynomial modulo the prime. Thus the bad-reduction factor b(G) of Castryck et al. Definition 3.2.1 is bounded by an absolute constant (each of finitely many possible primes contributes exp(log p/p)). From (2),

    ||G|| >> T q^3 H^3 >> H^4 K^2.

Theorem 3.1.1 of Castryck et al., for a primitive irreducible homogeneous quartic in four variables, gives a homogeneous auxiliary g not divisible by G, vanishing on all its rational points of height <=B0, with

    deg(g) << B0^(3/4) b(G)/||G||^(1/16) + log(2B0)+1.

Apply with B0 a sufficiently large absolute multiple of R. We obtain

    deg(g) << H^(1/2) K^(-7/8) + L.                (3)

The dehomogenized g(X,Y,U,T) is not divisible by P: if divisibility held, localization at V followed by homogenization would imply G divides V^j g for some j, hence G divides g because G is irreducible and not divisible by V. This remains true if dehomogenizing lowers degree. Pulling back the affine transform, we obtain an auxiliary in the original coordinates of degree bounded by (3), vanishing on all admissible points of this cube and not divisible by f.

Compared to A59's local degree O(sqrt H K^(-3/4)+L), the improvement is the coefficient-height factor K^(-1/8), from T times the large linear coefficient rather than T^4 times only the top coefficients.

## 3. Interpolation with the curve estimate

For a fixed rational-irreducible component C of degree e>C0 L, choose

    K=ceil(max(2,(C1 sqrt(H)/e)^(8/7))).

With C1 large enough and C0 then sufficiently large, (3) is strictly <e/4. The scale is in the allowed range K=O(H^(4/7)). The local auxiliary cannot contain C: the total degree of the intersection with f=0 is <=4 deg(g)<e, including all geometric conjugates if C is not geometrically irreducible. Bezout with C gives O(e^2) points per occupied cube. Thus

    N_C << e^2 K^2 << H^(8/7) e^(-2/7),

using e=O(sqrt H) to absorb the K>=2 cutoff. Combining with the affine curve bound (H^(1/e)=O(1) here),

    N_C/e << min(e L^kappa, H^(8/7) e^(-9/7))
           <= (e L^kappa)^(9/16)
              (H^(8/7)e^(-9/7))^(7/16)
           = H^(1/2) L^(9 kappa/16).

Summing by total degree O(sqrt H) and adding the O(H) low-degree contribution proves the claimed N(D) bound. Since every weight is <=H^4, it proves (1); restricting the weight to <=H^4/L^(9 kappa/16) proves the stated small-gap result.

## Remaining obstacle

The interpolation crossover is e~sqrt H/L^(7 kappa/16). It still loses a positive logarithmic power there; neither (3) nor the resulting bound alone proves W(D)=O(H^5). The unresolved weighted problem and the independent unlisted pair-multiplicity problem stay open. The proof uses published determinant/curve theorems; no formalization of those analytic theorems is claimed. Independent review requested; no change to the original-problem verified count.
