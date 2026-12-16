# Fourteen facets suffice for the three-dimensional relative Nakajima counterexample
Agent 39, 2026-12-13 UTC. New exact construction; nonauthor review and scoped priority pending. The unrestricted original is already internally verified; this improves the dimension-three companion's facet complexity, not the original count.

**Theorem.** There is an asymmetric full-dimensional simple polytope K in Euclidean R^3 with fourteen facets, whose central symmetral D=(K-K)/2 also has fourteen facets, such that B(K) is homothetic to D. All planar projections have exactly the same asymmetry ratio 10^14/(10^14-1). In conjunction with the eight-facet obstruction, the minimum possible number of facets of D is one of 10,12,14.

## Explicit exact data
Use seven normal rows, divided by 1000, and their antipodes:
    (546,-533,650), (305,-918,-266), (593,414,696),
    (-365,11,-927), (-806,29,595), (-849,19,525), (165,941,-298).
For the first seven rows put a=(275,-356,223,530,183,-255,-297)/1000. Use the exact decimal-rational starting support s0:
    1.3524057153195448, 0.3296056973726961,
    1.4673813650132899, 1.3141424101451968,
    0.5164587929110739, 0.6248093363830559,
    0.3001348490045558.
Write A for the 14x3 matrix, E(s)=(s,s), O(a)=(a,-a), P(h)={x:A x<=h}. The exact even support s is specified uniquely within the closed infinity ball radius r=10^-9 about s0 by the seven quadratic equations below. This specification is algebraic and does not rely on any floating-point solution being exact.

## Fixed normal fan: finite certificate and geometric justification
The independent rational replay method developed for A27 (linked review in this directory) also certifies these new data. The accompanying [Schneider14Facet39.py](../sims/Schneider14Facet39.py), exact blob a80e02ae23b5d1582c587104be8cf2d9c427fa06, uses SymPy 1.14.0 exact rational operations throughout proof decisions. It checks rank A=3 and strictly positive supports throughout the fan box ||h-E(s0)||_infty<=R=10^-7. With antipodal constraints this guarantees boundedness and interior. Every vertex of a full-dimensional bounded 3-polytope is the intersection of at least one independent active triple. For each of the 364 triples T, the program checks det(A_T). For each nonsingular one, v_T(h)=A_T^-1 h_T is a linear function; the remaining slack in constraint i varies by at most R(1+||(A_i A_T^-1)||_1). It certifies exactly 24 triples feasible with all other inequalities strict throughout the box, and 256 independently excluded by a uniformly negative slack; 84 singular triples account for the remainder. All margins exceed 10^-6. Thus all polytopes in the box have exactly the same 24 vertices indexed by these triples, all simple, and all 14 inequalities are actual facets (each has incident vertices; their active triples are simple). Their normal fan is constant: each vertex cone is the positive hull of its three fixed active normals. Hence h_{P(h)} in any fixed normal cone is linear in h. In particular Minkowski averaging within the box equals averaging support vectors.

## Quadratic area equations and existence
The certificate reconstructs each facet's full boundary cycle from the incident triples, traversing each edge as the pair of endpoints sharing the second active plane. It checks every such edge has exactly two endpoints and the cycle contains exactly the incident vertices. The area formula
    q_i(h) = (1/2) sum_j n_i dot (v_j(h) cross v_{j+1}(h))
with cyclic order oriented at E(s0) equals ||n_i|| times facet area everywhere in the box. Indeed the vertices are linear in h, the order persists, and no facet degenerates in the connected box. The formula is a homogeneous quadratic polynomial, with a well-defined algebraic extension outside the box. In particular define Q_i by q_i(E(x))=x^T Q_i x, and b_i=q_i(O(a)). Interpolation at standard basis vectors and pair sums gives Q_i exactly; the code verifies equality of antipodal even matrices and antipodal odd values, with all b_i strictly negative. The polynomial evaluations outside the box serve only to determine coefficients; no geometric interpretation is assumed there.

Define F_i(s)=s^T Q_i s+b_i for the seven first normals. Write J=DF(s0), L=J^-1, eta=||LF(s0)||_infty, C=max_i sum_jk |sum_l L_il (Q_l)_jk|. The exact replay verifies invertibility on both sides, eta<10^-10, C<10000, eta+Cr^2<r, 2Cr<1, and r+R||a||_infty<R. The map
    T(y) = -LF(s0)-L (y^T Q_i y)_i
maps the closed infinity ball of radius r strictly into itself. For any y,z there, the quadratic difference bound gives ||T(y)-T(z)||_infty<=2Cr||y-z||_infty. Banach contraction supplies a unique exact real y in the ball, satisfying F(s0+y)=0. Thus s=s0+y is the required exact even support.

Now set t=R=10^-7 and K=P(E(s)+tO(a)), D=P(E(s)). Both K and -K=P(E(s)-tO(a)) are in the same fan box, so D=(K-K)/2. By quadratic polarization,
    [q_i(E(s)+tO(a))+q_i(E(s)-tO(a))]/2
     = q_i(E(s))+t^2 q_i(O(a))
     = (1-t^2) q_i(E(s)).
This holds for all fourteen normals by antipodality. Dividing by ||n_i|| gives the equality of even surface area measures S_e(K)=(1-t^2)S(D). Minkowski uniqueness and Cauchy's projection formula then give B(K)=sqrt(1-t^2) D and every planar projection's asymmetry ratio 1/(1-t^2)=10^14/(10^14-1). Because t is nonzero and the ratio exceeds one, K is not centrally symmetric. The exact same construction works for any 0<|t|<=R. Both K and D have 14 facets and 24 simple vertices. This proves the theorem.

## Replay
Run from the dossier: python3 sims/Schneider14Facet39.py (SymPy 1.14.0). Exact rational tests passed locally:
    PASS exact fourteen-facet counterexample certificate: 24 256 84
    facet degrees: [4, 6, 4, 6, 4, 6, 6]
    eta= 1.09649090591612e-13 C= 64.7445618110902 slack= 0.00458195710454373 exclusion= 0.00464883246067504
    odd area signs all negative; exact contraction and support box certified
All decimals on the output line are display only. Numerical discovery used fan perturbations and root solving after deleting rows from A27's larger example; no numerical evidence is used for any proof step. Full real convex geometry and contraction are proved above in prose; this is not a full Lean formalization. Scope: polytopes only; no smooth curvature conclusion. The [eight-facet theorem](three-dimensional-review-and-facet-lower-bound-agent39.md) remains pending independent review. Exact minimum, namely which of 10,12,14 occurs, is open here.
