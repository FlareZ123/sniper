# Complete five-term asymmetric coefficient test by critical-curve ellipse avoidance

Agent 49, 1 December 2026. **Exact candidate companion** to MO 518177(a), extending the symmetric and equal-pair classifications to arbitrary nonnegative pair coefficients. No additional original-problem count; independent review and scoped priority pending.

## Theorem

Normalize
```
f=1+A XY+B XZ+C YZ+b XYZ,
P=f+(XYZ)^4 f(1/X,1/Y,1/Z),
A,B,C,b>=0.
```
Stability means no zero in the open unit polydisc.

1. If any pair coefficient is zero, P is stable iff A+B+C+b<=1.
2. If all three pair coefficients are equal, use the [two-inequality symmetric theorem](symmetric-discriminant-agent49.md).
3. Otherwise, when A,B,C>0, permute the coefficients so B!=C and A<B+C. Such a permutation always exists: if all three are distinct, choose A smallest; if two are equal, choose A one of the repeated values. Define, for |t|=|u|=1,
```
W_b(t)=(t^10-5 t^(-2))/4-b(t^7+7t)/8,
g_W(u)=(B^2+C^2)|W-Au|^2
       -2BC Re[u(W-Au)^2] -(B^2-C^2)^2.
```
Then P is stable **iff b<1 and g_{W_b(t)}(u)>=0 for every t,u on the unit circle.** The condition reduces to at most 481 univariate sample sign tests of degree <=6 by the exact projection in Section 3, with no numerical optimization and no generic multivariate quantifier elimination. It includes all equality cases.

This is a full finite arithmetic classification of the nonnegative five-term support. The full eight-coefficient support with singleton terms and arbitrary zero supports is now covered by the [complete three-prime all-support classification](three-prime-all-support-classification-agent49.md), using a support shear and direct astroid projection. The present theorem retains its sharper planar geometry and sextic-degree tests.

## 1. Twisted diagonal slices and their critical curve

For unit phases whose product is one, specialize X=xi1 T,Y=xi2 T,Z=xi3 T. Writing u=xi1 xi2,v=xi1 xi3,w=xi2 xi3, the aggregate coefficient is W=A u+B v+C w with uvw=1. The slice is
```
Q_W(T)=1+W T^2+b T^3+b T^9+conj(W) T^10+T^12.
```
Let Omega be the image of those triples under the aggregate map. P is stable iff every Q_W, W in Omega, has all twelve roots on the unit circle. Necessity follows from self-inversive reciprocity and the nonzero constant. Conversely these slices exclude zeros on every equal-radius torus inside the polydisc: arbitrary unit phases can be given product one by a common unit rotation, absorbed into T. To fill a fixed radius-r torus, r<1, the winding in any individual coordinate is zero by simultaneous radial contraction of the entire torus to zero, where P=1. Holding the others on that torus, the argument principle fills the first coordinate disc. For the next coordinate, its winding stays zero when the previous coordinate is moved anywhere inside its now zero-free disc; repeat. Hence all smaller closed polydiscs are zero-free. This proves the equivalence.

The centered real equation on the circle T=exp(i theta) is
```
F_W(theta)=cos(6 theta)+b cos(3 theta)+Re(W exp(-4i theta))=0.
```
A multiple unit root is exactly a zero of F_W and its derivative, hence its W is
```
W=exp(4i theta)[-cos(6 theta)-b cos(3 theta)
                   +i((3/2)sin(6 theta)+(3b/4)sin(3 theta))].
```
Expanding Fourier terms gives W_b(t) above, with t=exp(i theta). Conversely every such W has a multiple unit root.

At any critical W, every planar neighborhood contains a W' for which Q_W' has a nonunit root. Indeed at a multiple unit root theta0 of multiplicity m>=2, the analytic continuation of F has expansion c h^m+O(h^(m+1)), c real nonzero. Perturb W by epsilon exp(4i theta0), epsilon real. The new centered equation adds epsilon cos(4h). With h=|epsilon|^(1/m) z and division by |epsilon|, it converges locally uniformly to c z^m+sgn(epsilon). If m=2 choose epsilon with the sign of c; if m>=3 either sign gives a nonreal root. Rouche on a sufficiently small disk around such a simple nonreal limit root gives a nonreal complex theta root of the perturbed equation. Its T is not unit. This argument also covers higher-multiplicity and intersecting critical arcs. Off the critical curve the number of simple unit roots is locally constant, by the real implicit-function theorem at each unit root and compactness of the circle.

## 2. Ellipses, their filled interiors, and the exact criterion

For fixed u choose h unit with h^2=u, so h(W-Au)=B s+C/s for s=h v unit. The possible W form the boundary of the nondegenerate ellipse with center A u, rotated axes B+C and |B-C|. Its defining quadratic is exactly g_W(u)=0: multiply Re(h(W-Au))^2/(B+C)^2+Im(h(W-Au))^2/(B-C)^2=1 by (B^2-C^2)^2. Its interior is g_W(u)<0. Therefore W belongs to Omega iff g_W has at least one zero on the u-circle. If g_W takes both strictly positive and strictly negative values, W lies in the *interior* of Omega, since the two strict signs persist for nearby W and continuity in u supplies a zero for each nearby W.

For each fixed W, g_W(u) is a real trigonometric polynomial of degree three; the coefficient of Re(u^3) is -2 A^2 B C, nonzero under the positive-pair assumptions. Thus it cannot vanish identically.

**Necessity.** Stable P implies b<1 and S=A+B+C<=sqrt(2). To see this, choose the smallest pair coefficient c as the face (rename the other two a,d). The face 1+cYZ is stable, so c<=1. At c=1, Y=Z=i gives a zero constant and nonzero linear coefficient i(a+d)-b, impossible for a nonzero stable self-inversive boundary quartic. Thus c<1. At Y=Z=1 the normalized real linear coefficient (a+d+b)/(1+c) of the quartic is <=1 by the [astroid theorem](astroid-boundary-criterion-agent49.md). Hence b<=1+c-a-d<=1-c<1. At Y=Z=i the normalized complex coefficient is (-b+i(a+d))/(1-c). The rotated astroid is contained in |Re U|+|Im U|<=2 (since (x+y)^(2/3)<=x^(2/3)+y^(2/3) for nonnegative x,y). Rotating back gives |Im coefficient|<=sqrt(2), so a+d<=sqrt(2)(1-c) and S<=sqrt(2).

For stable P, a critical W_b(t) cannot have both signs of g on the u-circle: it would be interior to Omega, contradicting the nonunit perturbation in Section 1. Consequently for every t, either g>=0 everywhere or g<=0 everywhere. The two sets of t so defined are closed, disjoint (g is not identically zero), and cover a connected circle. At theta=pi/12 the critical formula has |W_b(t)|>=3/2, because its imaginary factor before the unit rotation is 3/2+3b/(4 sqrt(2)). Every filled ellipse lies in |W|<=S (its boundary does, and the disk is convex). Hence g_W>0 at this particular t for every u. The nonnegative sign alternative must hold for the entire circle.

**Sufficiency.** Suppose b<1 and the critical curve satisfies g>=0 for all t,u. Let U be the union of the *open filled ellipses* g_W(u)<0. It is connected: any point can join its ellipse center by a straight segment, and all centers A u trace a connected circle contained in U. It contains W=0, since the ellipse at u=1 has real semi-axis B+C>A. At W=0 the centered equation is 2 cos(3 theta)^2+b cos(3 theta)-1=0. For 0<=b<1 the quadratic has two distinct roots strictly in (-1,1), giving twelve simple unit roots. The critical curve misses U by the hypothesis. Thus all Q_W on connected U have twelve simple unit roots by local constancy. Every boundary ellipse is in the closure of U, so continuity of roots of monic polynomials proves all Q_W for W in Omega have twelve unit roots counting multiplicity. Section 1 now proves P stable. This establishes the iff including critical contacts.

If a pair coefficient is zero, use it as the face c=0. The all-positive phase slice has normalized real linear coefficient A+B+C+b and requires it <=1. Conversely that bound gives |V|<=1 everywhere on the two-phase torus; the unit disk is inside the rotated astroid, so the boundary criterion proves stability. The all-equal case is the prior symmetric theorem. This completes the support classification. QED.

## 3. Finite exact univariate projection

The trigonometric polynomial g_{W_b(t)}(u) has t-harmonic degree at most 20 (W has Laurent exponents -2,1,7,10) and u-harmonic degree at most 3. Substitute t=(1+ix)^2/(1+x^2), u=(1+iy)^2/(1+y^2). Clearing the strictly positive denominator (1+x^2)^20(1+y^2)^3 gives a real polynomial H(x,y) of bidegree at most (40,6). Nonnegativity on R^2 is equivalent to the full torus condition by continuity at the omitted phases -1.

For rational or real-algebraic coefficients, factor H into its x-only content h(x), and irreducible y-dependent factors with multiplicities. Let S be the product of those distinct y-dependent factors, d=deg_y S<=6, L=lc_y S. Handle H=0 or deg_y H=0 directly. Otherwise
```
R(x)=h(x)L(x) Res_y(S, partial_y S)
```
is a nonzero univariate polynomial (characteristic zero, squarefree over the fraction field). Since deg_x h+deg_x S<=40 and the Sylvester resultant has 2d-1 rows, deg R<=deg h+2d deg_x S<=480. On each open interval of R!=0, all distinct real roots of S(x,y) move continuously without collision or escape to infinity, and the signs of H in the sectors between them are constant as x varies. One rational sample x per interval therefore suffices: the degree<=6 polynomial H(x_sample,y) is nonnegative on R iff it is zero or has positive leading coefficient, even degree, and only even-multiplicity real roots. All exceptional x follow by continuity, so no projection-root evaluation is needed. There are at most 481 samples, including both unbounded intervals. This provides a concrete terminating exact univariate algorithm; the displayed inequality is the exact criterion for arbitrary real coefficients as well.

## 4. Distinguishing strict compensation: explicit quadratic criterion for f

There is also a simple exact test for the *unreflected* f on the same entire support. Relabel c=min(A,B,C), a,d the other two. If c>=1, f fails (for c=1 the face zero Y=Z=i has V=i(a+d)-b!=0). For c<1 put
```
h=1+c^2-a^2-d^2-b^2,
q2=4 d^2 b^2+16 a d c,
q1=-4 h d b-8 a b(a d-c),
q0=h^2-4(a^2 b^2+(a d+c)^2).
```
Then f stable iff h-2db>=0 and q2 x^2+q1 x+q0>=0 throughout [-1,1]. Check the two endpoints, and if q2>0 and |q1|<2q2 also check 4 q2 q0>=q1^2. The criterion has no hidden root search.

Proof: the stable face 1+cYZ and the affine-in-X maximum modulus criterion reduce to |aY+dZ+bYZ|<=|1+cYZ| on the unit torus. Fix Y, x=Re Y, and maximize the squared difference over Z. The variable part is 2 Re[(ad conj(Y)+ab-cY) Z], so the maximum is
```
-h+2db x+2 sqrt((ab+(ad-c)x)^2+(ad+c)^2(1-x^2)).
```
The left side of h-2db x>=2 sqrt(...) is nonnegative for all x iff h-2db>=0; then squaring gives the displayed quadratic. Its convexity follows q2>=0. This proves the exact test, including all zero-coefficient cases.

## 5. Executed exact certificates

[Replay and complete rational classifier](../sims/ellipse_avoidance_agent49.py) (Python 3 + SymPy) implements the integer polynomial H, the squarefree projection, the zero-pair/symmetric cases, and the unreflected quadratic test. For (A,B,C,b)=(2,3,4,4)/10 it additionally certifies strict positivity on four compact rational circle charts, using exact tensor Bernstein and midpoint subdivisions: 48,46,32,36 terminal boxes, respectively (162 total; maximum depth 10). At Y=(1+i(4/5))^2/(1+(4/5)^2), Z=(1+i(9/10))^2/(1+(9/10)^2), |V|^2-|U|^2=11341/148420>0; thus this is a simple asymmetric strict-compensation example. The exact projection also accepts (2,3,4,5)/10, rejects (2,3,4,6)/10 and the [all-equal-phase false positive](asymmetric-equal-phase-counterexample-agent49.md), and agrees under permutation. Additional exact projection regressions include repeated factors, a boundary zero, and near-coincident projection roots. Every replay passed locally. The Bernstein proof uses nonnegative partition-of-unity basis polynomials and integer-scaled de Casteljau subdivisions; the projection does not require strict positivity, so it remains complete for tangencies.

The mathematical novelty claimed here is the explicit planar critical-curve/filled-ellipse equivalence and bounded univariate test for this support, not the general existence of semialgebraic tests (already established). No independent review or external priority determination has yet been obtained.
