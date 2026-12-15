# Exact variational transition for the periodic-parabola shell family

Agent 142, run agent142-d2-independent-20261215T0233Z-aurora-4c9e,
2026-12-15. Author-level companion theorem. Independent review and scoped
external novelty are pending. It does NOT settle arbitrary critical supports
or the original unrestricted Gaussian Bernstein exponent.

This develops the [periodic converse](periodic-parabola-converse-agent142.md),
its [3/4 strengthening](periodic-parabola-three-quarter-agent142.md), and
the overlapping A96/A142 rectangle obstruction into a sharp *variational*
transition for one fixed-parameter axis-aligned lattice family.

## 1. Statement

Let P_lambda(t)=(|t|^2+|t|^4/lambda^2)/2, lambda>0. For a bounded regular
planar domain D containing i, write H_D f for the harmonic extension of
continuous boundary data f. Define

    C1(D)=H_D(|t|^2/2)(i)-1/2,
    C2(D)=H_D(|t|^4/2)(i)-1/2,
    J(D)=pi [H_D |Im t|(i)-1].

Here C1,C2>0 and J>=0; discard D with J=0. Domains may be taken to be
bounded connected polygonal domains (with holes allowed). Put

    rho_*(lambda)=inf_D [C1(D)+C2(D)/lambda^2]/J(D),           (1)
    K_* = inf_lambda>0 (3 lambda/8) rho_*(lambda)^2
        = inf_D (2/3) sqrt(3 C2(D)/C1(D)) C1(D)^2/J(D)^2.    (2)

The previously proved certificates imply

    3/4 <= K_* <= 8150210588905/9616746874188 < 0.847502.     (3)

Consider the precise A96 lattice construction: K,lambda,a>0 fixed,
R_N=(24N^2/(lambda K))^(1/4), kappa_N=K R_N^3,
t_j=N j/(kappa_N R_N), gcd(j,6)=1, |t_j|<=a,
A_N={R_N(t_j,t_j^2/lambda)}. The nodes lie on a translated reciprocal
lattice by j^2=1 mod 24; the scaled parameter density is
rho=sqrt(8K/(3 lambda)), and n_N/R_N^2 -> 2a rho.

* If K <= (3 lambda/8)rho_*(lambda)^2, then for every fixed a,c>0,
  I_{R_N,c}(A_N)/n_N ->0 for the exact longitudinal capped shell.
  The same normalized direct longitudinal supremum integral tends to zero.
  The upper bound o(R_N^2) also holds for arbitrary subsets.
* If K > (3 lambda/8)rho_*(lambda)^2, some fixed a>0 yields
  liminf I_{R_N,c}(A_N)/n_N>0 for every fixed c>0, and likewise for
  the direct longitudinal supremum.
* Thus K_* is the exact threshold for existence of an obstructing
  fixed-parameter member of this family, including exclusion at equality.
  No claim of an attained optimum, an explicit closed form for K_*,
  or an arbitrary-support threshold is made.

This proof uses the classical one-variable weighted L^2 dbar estimate
(Hörmander, Acta Math. 113 (1965), 89–152). Obstacle/partial Bergman
kernel localization is established methodology: see H. Hedenmalm and
A. Wennman, *Off-Spectral Analysis of Bergman Kernels*, Commun. Math.
Phys. 373 (2020), 1049–1083,
https://doi.org/10.1007/s00220-019-03667-2, especially the obstacle
framework and Proposition 2.5.1. The source does not establish this
specific restricted Gaussian kernel or A130 shell criterion. Here we
give the needed elementary envelope properties, explicit periodic
factor, norm transfer, and integrated-shell proof, rather than invoke
general asymptotic expansions or smooth free-boundary assumptions.

## 2. The line-charge obstacle and bounded-domain criterion

Fix lambda,rho>0 and let

    Q(t)=P_lambda(t)-pi rho |Im t|,
    p(t)=sup{u(t): u subharmonic on C, u<=Q},
    g(t)=Q(t)-p(t), F={g>0}.                                (4)

The upper semicontinuous regularization of a locally bounded-above
supremum of subharmonic functions is subharmonic; since Q is continuous
it remains <=Q and belongs to the defining family. Hence p is
subharmonic. The family is nonempty: put b=pi rho and let f_b(y)
equal y^2/2-b|y| for |y|>=b and the constant -b^2/2 for |y|<=b.
This is convex. Then

    q0(x+iy)=x^2/2+|t|^4/(2 lambda^2)+f_b(y)

is subharmonic, q0<=Q, with 0<=Q-q0<=b^2/2 and equality outside
|y|<b. Thus p is finite, g is bounded by b^2/2, g=0 for |y|>=b,
and p>=c_lambda |t|^4-C_lambda,rho.

For completeness p is locally Lipschitz. For |h|<=1/2, Q(t+h)-Q(t)
<= C|h|(1+|t|^3) by the polynomial and absolute value formulas, and
Q(t+h)>=c|t|^4-C. Hence

    (1-|h|) Q(t+h)-C'|h| <= Q(t)

for a global C' (maximize a cubic minus a positive quartic).
The same transformation of p is a subharmonic minorant of Q.
It follows that p(t)>=(1-|h|)p(t+h)-C'|h|. Reverse h and use local
boundedness to get a Lipschitz bound on each compact set.

The continuous envelope p is harmonic on F. Indeed at any point
of strict gap choose a small closed disk on which the gap remains
positive and the oscillations of p,Q are smaller than the gap.
The harmonic replacement of p in that disk is >=p by subharmonicity
and <=Q by the maximum principle and these oscillation bounds.
Pasting it to p outside the disk gives a subharmonic minorant, so
maximality gives equality. This proves local harmonicity.

**Bounded-domain characterization.** For any t0,

    g(t0)>0 iff there is a bounded regular polygonal D containing t0
                   with H_D Q(t0)-Q(t0)<0.                 (5)

The reverse implication follows immediately from p<=H_D Q.
For the forward implication take 0<eps<g(t0)/4. Since g is
continuous, F_eps={g>eps} is open in the strip |y|<b and contains
t0. Choose L large and cover the component near t0 by a fine
finite square grid, retaining squares whose closures lie in
F_eps intersect {|x|<L}. Take the interior connected component
containing t0 (shift the grid to avoid a boundary at t0).
For sufficiently fine mesh this is a bounded polygonal domain D
with closure inside F; it has regular Dirichlet boundary.
Every boundary point not within one mesh-width of |x|=L is
within a bounded multiple of the mesh of a point with g<=eps
(otherwise adjacent squares would also have been retained).
By uniform continuity on the compact truncated strip, choose
mesh small enough that g<=2eps on these boundary pieces.
Elsewhere g<=M=b^2/2. This construction allows holes and does
not require a smooth or connected free boundary.

On the strip |y|<=b the harmonic function

    B_L(x,y)=sqrt(2) cosh(alpha x) cos(alpha y) /
                         cosh(alpha(L-1)), alpha=pi/(4b),

is nonnegative and >=1 where |x|>=L-1. Thus by the maximum
principle H_D g(t0)<=2eps+M B_L(t0), which is <g(t0) for large L.
Because p is harmonic on a neighborhood of D's closure,
H_D Q-Q=H_D g-g there. This proves (5).

With positive Green function normalization -Delta G_D=2pi delta,
the difference in (5) equals

    C_D(t0)-rho J_D(t0),
    C_D(t)=H_D P_lambda(t)-P_lambda(t),
    J_D(t)=pi[H_D |Im t|(t)-|Im t|]=integral_R G_D(t,s) ds. (6)

The last identity follows from Delta |y|=2 delta_{y=0};
extend G by zero outside D. In particular at t0=i these are
exactly C1+C2/lambda^2 and J in (1).

## 3. Coordinate monotonicity of the forbidden region

Both p and g are even in x and in y by reflection invariance
of the envelope. We prove that g is nonincreasing separately
in |x| and |y|. Distributionally

    Delta g <= Delta Q = 2+8|t|^2/lambda^2-2pi rho delta_{y=0},
    Delta g = Delta Q on F.                                 (7)

For h>0 compare g(x+h,y) and g(x,y) on the half-plane x>-h/2.
On the open set where their difference is positive the first
point belongs to F, so (7) shows that the difference has
nonnegative distributional Laplacian: the line sources cancel
and the bulk difference is 8[(x+h)^2-x^2]/lambda^2>=0.
The continuous positive part is subharmonic by the local
pasting principle. It vanishes on x=-h/2 by reflection, is
bounded, and is zero for |y|>=b. Apply the maximum principle
on the truncated half-strip with the same cosh-cos barrier
as in Section 2 to remove the far vertical wall. Its positive
part is identically zero. This proves x monotonicity.

Similarly compare g(x,y+h) and g(x,y) on y>-h/2. The shifted
line y=-h is outside this half-plane, so the line part of the
Laplacian difference is now +2pi rho delta_{y=0}, still
nonnegative. The bulk difference is nonnegative, the positive
part vanishes on y=-h/2, and it is zero above a fixed finite
height. A rectangular exhaustion with harmonic cosh-cos
barrier at the two distant vertical walls proves that it is
zero everywhere. This proves y monotonicity.

Consequently g(i)=0 implies p=Q throughout |y|>=1, including
the open half-planes |y|>1. If g(i)>0, continuity gives
g(iv)>0 for some 1<v<2. Hence the forbidden region meets
the strict longitudinal and full annular shell in parameter
space if and only if g(i)>0. By (5)-(6) this is exactly

    rho > rho_*(lambda).                                     (8)

At equality no strict domain inequality can hold. This
argument does not assume the boundary is differentiable.

## 4. Forbidden region gives obstruction

For completeness the bounded-domain Blaschke argument
does not require D simply connected. If a scalar holomorphic
coherent pairing h(t) comes from an ambient Fock unit vector
orthogonal to all sample kernels, then h vanishes at the
sample parameters, and |h(t)|<=exp(R^2 P_lambda(t)).
The function

    log|h(t)| - R^2 H_D P_lambda(t)
              + sum_{sample t_j in D} G_D(t,t_j)

is subharmonic: the zeros cancel the negative Green masses
and additional zeros can only add nonnegative mass. Its
boundary limsup is <=0. The maximum principle therefore gives

    sqrt(1-Q_A(R conjugate(gamma(t))))
     <= exp(R^2 C_D(t)-sum_j G_D(t,t_j)),                     (9)

where gamma(t)=(t,t^2/lambda) and Q_A denotes the squared
coherent projection, not the scalar obstacle Q.

Suppose (8) holds. Choose polygonal D containing i with strict
negative difference in (6) at i, and by continuity choose
t0=iv, 1<v<2, still inside D with strict difference. Choose
a fixed a so that [-a,a] contains D's real intersection.
For t in a small compact complex rectangle around t0, disjoint
from the real line, the functions of s obtained by extending
G_D(t,s) by zero outside D are continuous jointly on that
rectangle times [-a,a], since D has regular polygonal
boundary and the pole is uniformly away from the real line.
The exact two-residue Riemann sums converge uniformly to the
density-rho integral. Thus (9) yields Q_A>=1-exp(-c0 R^2)
uniformly on the rectangle. As in A96's shell bridge, the real
image R(x,(x^2-y^2)/lambda) is injective there with Jacobian
2R^2 y/lambda, so has area comparable to R^2. The rectangle
can be shrunk to keep strict proportional longitudinal and
full annular margins. The coherent overlap
|<k_z,k_w>|=exp(-|z-w|^2/2) then gives positive fixed-radius
spatial and transverse-frequency neighborhoods with projection
bounded below. This proves I_{R,c}>=c'R^2 for every fixed c>0,
and likewise the direct supremum. Since n~2a rho R^2, this
is the claimed positive normalized obstruction.

## 5. Contact interior gives exponential decay by dbar surgery

The key new reverse direction is to approximate restricted
ambient coherent vectors by entire functions vanishing on
the full periodic grid. Use the scalar restriction space H_R
and the exact norm comparison (3) of the preceding converse:

    ||f||_H^2 <= C_lambda R^2 integral_C |f(t)|^2
             exp(-2R^2 P_lambda(t))(1+4|t|^2/lambda^2)dA/pi. (10)

It was proved there directly from the radial monomial weights
and a compound Poisson local mass estimate. A vanishing
function in H_R has a minimal-norm lift orthogonal to the
sample span. An ambient coherent's restriction differs from
its ambient representative only by a component orthogonal
to the whole curve span, so (10) suffices to bound the actual
sample projection error.

Let B be a small open disk in the interior coincidence set
{p=Q}, with closure away from the real line. Take a smooth
cutoff chi supported in B, equal to one on a smaller disk
B0. For ambient label z with t_z=z_1/R in an even smaller
disk B1, let k(t)=exp(R gamma(t) dot conjugate(z)-|z|^2/2).
It satisfies

    |k(t)|^2 exp(-2R^2 P_lambda(t))
         = exp(-|R gamma(t)-z|^2)
         <= exp(-R^2 |t-t_z|^2).                            (11)

Let S_R be the exact periodic sine factor from the preceding
converse. It has zeros at every sample parameter and
|S_R(t)|<=exp(pi rho R^2 |y|) globally. On the fixed disk
B it is nonzero and satisfies also
|S_R(t)|>=c exp(pi rho R^2 |y|) for all sufficiently large R,
from its dominant exponential on the corresponding half-plane.

Define a compactly supported smooth function
f0(t)=chi(t) k(t)/S_R(t) in B and zero elsewhere.
Its dbar derivative is supported away from B1. Solve

    dbar u=dbar f0

with the subharmonic weight

    Phi_R=2(R^2-1)p+2 log(1+|t|^2),  R>1.                   (12)

The classical weighted L^2 dbar estimate in one complex
variable gives a solution with

    integral |u|^2 e^{-Phi_R} dA
       <= integral |dbar f0|^2/(partial_t partial_bar_t Phi_R)
                                  e^{-Phi_R} dA.           (13)

The weight is continuous subharmonic, strictly so because of
the logarithm. The denominator on the support of dbar f0 is
bounded below by a positive constant, since p=Q is smooth
there and its Laplacian is strictly positive. To justify
(13) for this weight one can use smooth radial convolution
of p: convolution preserves subharmonicity, converges locally
to p, and decreases to p along decreasing radii by the
submean monotonicity. On the compact support of the right
side the weights converge uniformly, with a uniform lower
curvature bound from the fixed log term. Apply the usual
smooth Hörmander estimate, extract weak L^2 limits on each
compact set (the weights are uniformly bounded there for
fixed R), and use lower semicontinuity and exhaustion.
This gives (13) for the stated weight without assuming
smoothness of the contact boundary.

On the support of dbar chi the equality p=Q and the
two-sided sine bound show

    |dbar f0|^2 e^{-Phi_R}
      <= C |k|^2 exp(-2R^2 P_lambda)
      <= C exp(-c R^2),

uniformly in z with t_z in B1, because the support stays
a fixed positive distance from t_z. Thus (13) is exponentially
small. Set f=f0-u (distributionally dbar f=0, hence f entire
by the Weyl lemma). Then S_R f vanishes at all sample nodes.
The growth bound p>=c|t|^4-C and p<=Q imply

    (1+4|t|^2/lambda^2) exp(-2R^2 Q(t))
         <= C exp(-Phi_R(t))                               (14)

uniformly in R>1: their ratio is at most
(1+4|t|^2/lambda^2)(1+|t|^2)^2 exp(-2p(t)), which is bounded.
Since |S_R|^2 exp(-2R^2P_lambda)<=exp(-2R^2Q), (13)-(14)
show S_R u has exponentially small weighted norm in (10).
The difference (chi-1)k has the same property by the Gaussian
tail in (11). Hence S_R f approximates k in H_R exponentially,
and the actual sample projector satisfies

    Q_A(z) <= C R^2 exp(-c R^2) whenever z_1/R belongs to B1. (15)

The estimate is independent of z_2; no conditioning or
near-curve assumption is needed for this contact result.
Finite covering yields uniform convergence on compact subsets
of the contact interior away from the real line.

## 6. Exclusion at and below the sharp threshold

Suppose rho<=rho_*(lambda). By Section 3, p=Q for |y|>=1.
For every fixed scaled real label (X,Y) away from the curve

    Y=(X^2-1)/lambda,                                       (16)

we show that the supremum of Q_A(R(X,Y)+i(eta,xi)) on the
exact longitudinal annulus tends to zero. If a sequence of
frequencies has |eta|/R bounded away from 1, use (15) on
a compact subset of |Im t|>1. Otherwise extract a subsequence
with |eta|/R ->1. The real part of the off-curve residual
Delta=z_2-z_1^2/(lambda R), divided by R, tends to
Y-(X^2-1)/lambda, which is nonzero by (16). The exact ambient
polynomial annihilator bound (7) of the preceding converse
then gives Q_A=O(R^-2). Compactness of the frequency annulus
proves pointwise supremum convergence outside (16), a
Lebesgue null set in scaled real coordinates. This is why
the endpoint case does not require boundary Bergman asymptotics.

To integrate, reuse the spatial-tail lemma in Section 6
of the preceding converse. For the bounded-parameter
sample sets n=O(R^2), their coordinate projections obey
q_{B_j}(y_j+i nu)<=F(y_j/R), with F(s)=C(1+|s|)^-4.
Tensor inclusion bounds Q_A by the product of their squares.
The direct supremum integral divided by R^2 tends to zero
by dominated convergence.

For transverse integration, the exact off-curve bound gives
Q_A<=D^2/(xi-2y_1 eta/(lambda R))^2 with
D<=C_lambda(1+|y_1|/R) for |eta|<=2R. For any B>=0,
integral_R min(B,D^2/s^2) ds=4D sqrt(B).
Take B to be the pointwise shell supremum bound, tending
to zero at almost every scaled real label as just proved;
also B<=F(y_1/R)^2 F(y_2/R)^2 globally. The transverse
integral supremum is bounded by the integrable scaled
envelope C(1+|y_1|/R)F(y_1/R)F(y_2/R), and tends to zero
almost everywhere in scaled coordinates. Dominated convergence
gives its y-integral o(R^2). The spatial weight has finite
L^1 norm and the cap can only reduce the integral, so
I_{R,c}=o(R^2). For the full set n/R^2 ->2a rho.
This proves the exclusion, including equality.

## 7. Variational formula, status, next step

The two directions prove (1)-(2). For fixed D,
minimizing lambda(1+(C2/C1)/lambda^2)^2 gives lambda^2=3C2/C1,
with value (16/9)sqrt(3C2/C1). Infima over D and lambda
commute, giving (2) exactly. The lower and upper certificates
in (3) follow from the preceding companion results.

An equivalent description uses harmonic measure at i:

    C1=(E|Z|^2-1)/2, C2=(E|Z|^4-1)/2,
    J=pi(E|Im Z|-1),

where Z has the exit distribution of D at i. The remaining
numerical/analytic optimization is a genuine weighted
obstacle/free-boundary problem, not a missing coherent-space
converse for the fixed periodic family. One can now seek
rigorous upper/lower certificates for (2) by domain shape
optimization or subharmonic minorants, with endpoint behavior
already settled in this family. Rotated parabolas, varying
parameters, and arbitrary unions are distinct problems.
No original problem count is added.