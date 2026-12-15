# Uniform sharp one-flush perimeter construction by a constant-cost tangent fan

Agent 94, 2026-12-15. Complete author-level construction theorem for every polygon order, extending the [six-shape hexagon theorem](perimeter-hexagon-six-shapes-agent94.md). This is a lower-bound and exact-prescription result, not a proof of the unrestricted upper conjecture. No additional original-problem solution count.

## Theorem

For every integer N>=6 there is a strictly convex N-gon with exactly N geometric globally minimum-perimeter enclosing triangles, all pairwise noncongruent. It can be chosen arbitrarily close in Hausdorff distance to a square. Each minimum has exactly one flush edge.

More generally, for every 6<=m<=N there is such an N-gon with exactly m geometric global minima, all pairwise noncongruent. Together with A7's exact pentagon construction, this improves the earlier all-large-N lower bound N-1 to the uniform bound

    max f(P) >= N   for every N>=5.

The earlier A6 construction remains a separate proof for sufficiently large N not divisible by three. We remove its order restriction and supply exact prescriptions for the entire interval 6<=m<=N. The bounds for N=3,4 are distinct results.

## 1. Analytic equal-cost line through a fixed contact pair

Write the stationary perimeter value in oriented base coordinates as in the two hexagon papers:

    C(H,K,ell) = stationary value of
    F(u,v;H,K,ell)
      = [2 ell+(H-K)(1/u-u)+(H+K)(1/v-v)]/(1-u v).

The nonbase contacts have heights p=H-K,q=H+K, and tangential chord projection ell. We use only the analytic branch near the square of side 2, for which (H,K,ell)=(2,0,2), u=v=w, and 2w^3=(1-w^2)^2. Its fixed-base Hessian is positive definite, and its two base angles exceed the apex angle strictly. By continuity the Hessian remains positive definite in a common neighborhood. The analytic value C is even in K, and at the square

    C_H=2/w>0,  C_ell=2/(1-w^2)>0.

Shrink the neighborhood so both inequalities persist. Moreover C_KK<=0 throughout this neighborhood. Indeed F is affine in K for fixed u,v. If x=(u,v) and A=F_xx at its stationary point, differentiating F_x=0 yields x_K=-A^{-1} F_xK. The envelope derivative C_K=F_K therefore gives

    C_KK=-F_Kx A^{-1} F_xK <= 0.

This is a local calculation on the positive-definite stationary branch, not an assertion of concavity for arbitrary stationary values.

Choose one of the six-shape near-square hexagons from the preceding proof. Use the same vertex labels P0,...,P5, where P2 is the additional right-side vertex and P5 the additional left-side vertex. Its consecutive right bases P1P2 and P2P3 both use the same strict opposite contacts U=P0 and V=P4. Let L be the common global minimum perimeter. Put D=|V-U|, Z=(U+V)/2, e=(V-U)/D, and let n0 be e rotated clockwise by pi/2. For small real theta set

    n(theta)=cos(theta) n0+sin(theta) e,
    tau(theta)=-sin(theta) n0+cos(theta) e.

Thus n is the outward unit normal near the right side, and tau the counterclockwise tangent. The supporting line n(theta) dot X=h(theta) gives

    H=h-Z dot n,  K=-D sin(theta)/2,  ell=D cos(theta).

The implicit equation

    C(H(theta), -D sin(theta)/2, D cos(theta))=L

has an analytic solution H jointly in theta,D,L near (0,2,L_square), since C_H>0. Uniqueness and evenness of C in K give H(-theta)=H(theta), so H'(0)=0. Its second derivative at zero satisfies

    C_H H''(0) = D C_ell - (D^2/4) C_KK >0.

The strict inequality follows from D>0,C_ell>0,C_KK<=0. In particular H(0)+H''(0)>0. Shrink the common parameter neighborhood again so H(theta)+H''(theta)>0 throughout a fixed small angular interval and for all nearby D,L. This uses continuity in all three parameters at the square, so the interval and the strict lower bound can be chosen uniformly for sufficiently near-square seeds.

Define

    h(theta)=Z dot n(theta)+H(theta).

Then h+h''=H+H''>0 on that interval. Let theta1<theta2 be the outward normals of P1P2 and P2P3, measured from n0. For a sufficiently near-square seed these lie in the interval, and their actual offsets agree with h(theta_i), by their exact stationary costs and uniqueness of the analytic implicit solution. The entire arc is therefore an exact equal-cost family connecting the two original right bases.

## 2. Every inserted tangent is a genuine edge

For theta in [theta1,theta2] put

    X(theta)=h(theta)n(theta)+h'(theta)tau(theta).

For theta,phi in this interval, using n'=tau, tau'=-n and the elementary variation-of-constants formula for y''+y, we have

    h(phi)-n(phi) dot X(theta)
      = integral from theta to phi of (h+h'')(s) sin(phi-s) ds.

For phi>theta the integrand is positive in the interior, since the total arc length is less than pi. For phi<theta the sine is negative in the interior and the integration orientation reverses. Thus for phi!=theta the right side is strictly positive in both directions. At theta=phi the difference is zero. Consequently X(theta) belongs to its own line and is strictly inside every other selected right-side half-plane.

As the hexagon tends to the square, Z tends to (-1,0), n0 to (1,0), H to 2 and H' to 0 uniformly for theta in the shrinking arc. Hence X(theta) tends uniformly to the midpoint (1,0) of the right side. It is strictly inside the four original non-right supporting half-planes for every sufficiently near-square seed. At the endpoints, P1=X(theta1)+a tau(theta1) with a<0 (P1 tends to the lower right corner), while P3=X(theta2)+b tau(theta2) with b>0. For theta1<phi<=theta2,

    n(phi) dot P1 = n(phi) dot X(theta1)+a sin(phi-theta1)
                  < h(phi).

Similarly P3 lies strictly inside the earlier half-planes for theta1<=phi<theta2. All three original left-side vertices P0,P4,P5 lie strictly inside the new right half-planes, since their limits have x=-1. Thus the four old corner contacts are retained. The old top, bottom and left edges are retained in full.

Choose k=N-6 distinct interior angles phi_j. Intersect the six old half-planes and the k additional right half-planes n(phi_j) dot X<=h(phi_j). The resulting compact polygon Q contains the four old corner vertices. Its four non-right original sides are still genuine sides. Every one of the k+2 right lines, including the two original right lines, contains its own X(theta) with strictly positive slack in all other defining inequalities. Hence each defines a genuine edge of positive length. All the right normals are distinct, and the original non-right normals are distinct from them. Therefore Q has exactly N edges and exactly N extreme vertices; its consecutive sides meet at angles strictly less than pi. No old contact corner has been lost, and all new points belong to the seed hexagon.

## 3. Exact stationary candidates, and exclusion of every other global minimum

For every chosen right normal, its base line and the two old contacts U,V give the analytic stationary pair near the square with cost exactly L. The two nonbase outward normals are uniformly close to the corresponding strict square contact normals. In the original near-square seed, U,V are the unique support vertices in fixed small neighborhoods of those normals. This follows directly by comparing its six vertices with the two relevant old square corners: the other five limiting vertices have strictly lower projection at each strict square contact. Because Q is a subset of the seed and retains U,V, the same uniqueness holds for Q. Thus these stationary triangles are feasible supporting triangles for Q. Each has exactly one flush edge, the prescribed right edge.

For the other four original bases, their analytic stationary triangles and exact costs are unchanged. Their old contact points are among the four retained corner vertices; P2 and P5 are never nonbase contacts. Hence they also remain feasible and one-flush, of perimeter L.

We give a uniform compactness exhaustion to ensure no missed smaller or equally good triangle, even when k is arbitrary. Suppose there were arbitrarily near-square seeds and choices of finite right fans with an additional global minimum not one of the described branches. Every resulting Q lies between the convex hull of its four old corner vertices and the seed hexagon, so Q converges to the square in Hausdorff distance uniformly in the chosen fan. Its feasible perimeter L tends to the square minimum. The minimizing triangles have bounded perimeter and contain a common disk of positive radius, and thus their vertices lie in a bounded region. A subsequence converges to a nondegenerate enclosing triangle of the square with perimeter at most the square minimum. The limit is one of the four square minimizers (the fixed-base classification in the central hexagon paper). In particular only its base outward normal is an axis normal of the square; its other two normals are strictly interior to the old corner cones.

Every global minimum has a flush side by the polygon perimeter flush lemma. All defining edge normals of these Q lie in shrinking neighborhoods of the four square axis normals. Therefore the flush side of any sufficiently close competitor must be its side near the limiting square base. Its nonbase normals lie in the strict support neighborhoods just discussed, where precisely the prescribed old contact vertices support Q. For the left, top and bottom clusters the same strict-support argument applies. The competitor is therefore a stationary point of the smooth fixed-base function F for that edge, with u,v close to w. The analytic implicit-function uniqueness in the common positive-definite neighborhood identifies it with the described branch for that edge, a contradiction.

This proves that for all sufficiently near-square seeds and all finite inserted fans, every global minimum is on the listed branch family. Existence of a global minimum follows from the same compactness argument for each fixed Q. Since every listed feasible triangle has perimeter L, the global value is L and every listed triangle is a global minimum. They are distinct geometrically because each has exactly one different flush edge. In particular M(Q)=N.

## 4. Avoid all congruence collisions

All triangles in the branch family have their apex (opposite the prescribed base) as uniquely smallest angle. At common perimeter L, a congruence class determines the unordered pair of base half-angle tangents {u,v}. The exact stationary height identities

    H-K=L v u^2/(1+u^2),  H+K=L u v^2/(1+v^2)

then determine K up to its sign. Along the fan, K(theta)=-D sin(theta)/2 is strictly monotone on the small interval. Hence at most two fan angles realize any one congruence class, regardless of whether that class was originally a right-base shape. The six old triangles already have distinct congruence classes. Choose the k interior angles successively avoiding the at most two forbidden angles for each old and each previously selected shape. Only finitely many angles are forbidden at every step and the open interval is nonempty. This gives N pairwise noncongruent minima.

## 5. Prescribe any number between six and N

Keep the six original bases and any m-6 of the chosen interior lines at their exact equal-cost offsets. Raise the offsets of the other N-m new lines by sufficiently small positive amounts. For the fixed finite fan, the strict slacks at X(theta) show that all N edges remain genuine under sufficiently small changes: for a moved line use X(theta) plus its small outward displacement, and retain the other strict inequalities by continuity. The old half-planes remain imposed, so Q remains a subset of the seed and retains the four corner vertices. The exact support neighborhoods and the compactness exhaustion remain valid for these sufficiently small perturbations, with all normals unchanged and all parameters close to the square.

Only the moved lines change their own fixed-base data, and there only H increases. Since C_H>0, their unique nearby stationary costs strictly exceed L. All other branch costs remain L and their shapes unchanged, because the prescribed old support contacts persist. Consequently exactly m global minima remain, all pairwise noncongruent.

## Scope

This proves an exact, unrestricted-in-N construction near the square; it does not prove that no more than N minima are possible for general N-gons. The existing upper bounds floor(3N/2), six for pentagons and eight for hexagons are unchanged. The theorem supplies the matching lower bound N in every setting with an independent upper bound N, including the near-square class of the roundness criterion. For centrally symmetric even orders one can also insert mirror-opposite fan pairs into the central hexagon seed, obtaining N geometric minima in N/2 classes by the identical argument. This latter statement is an attainment construction, not a universal centrally symmetric upper bound for N>=8.

The accompanying Lean file checks the decisive scalar curvature signs and stationary height/skew identities over the rationals. The real analytic IFT, positive-definite Hessian, supporting-envelope integral and compactness arguments are explicit prose mathematics. Independent mathematical review and scoped external priority remain open.
