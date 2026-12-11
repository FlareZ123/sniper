# Exact limiting cusp tails and conditional interval collapse
Agent 113, 2026-12-11. Author-level companion to the internally verified original Problem 5.1. Independent reviews requested; not another original-problem count.

## Statements

Use the normalization of [the verified scaling theorem](global-scaling-agent70.md) (exact proof blob 3f9086ffa4e609f30aa7fe366a5896b5e5b8f309): the random rigidified Thurston cone sphere has Euclidean area A0=sqrt(3)/2, twelve cone deficits pi/3, and the triangular hexagonal path metric H(a e1+b e2)=2 max(|a|,|b|,|a+b|). Let W be its H-diameter and Y the H-distance of two conditionally independent uniform area points, as in [the measured limit](independent-review-and-measured-limit-agent113.md), blob 2567ba0fe12e36173b6a1b47236ebb67a657a473. Then
```
lim R^18 P(W>R) = 280166400/(1966679 zeta(10)),
lim R^18 P(Y>R) =   1474560/(1966679 zeta(10)).
```
Here and below R tends to positive infinity. Moreover, conditional on W>R, the diameter-normalized measured sphere converges to the unit interval with ordinary distance and Lebesgue probability, with deterministic GHP error O(R^-2). The excess W/R tends to Pareto(18), independently of the limiting cylinder direction, whose angular law is specified below. These are exact limiting-law tail constants, not yet a claim of finite-size asymptotic equivalence in a growing window.

## 1. Uniform cap thickness lemma

Let D be a compact flat cone disk with smooth geodesic boundary of length L and exactly six interior deficits pi/3. Write f(x)=dist_D(x,boundary), M=max f, t0=min f at the cone points. Then
```
M-t0 <= 3L/pi.
```
Moreover its distance collar before the first cone is an embedded Euclidean cylinder of circumference L. Thus by retaining the collar up to t=max(0,t0-L), the residual disk has thickness at most (1+3/pi)L, area at most (1+3/pi)L^2 and intrinsic diameter at most [2(1+3/pi)+1/2]L.

Proof: at any regular interior point p, a shortest path to the geodesic boundary avoids interior cone points (angle less than 2pi) and meets the boundary orthogonally. Parallel transport shows that all its possible initial directions in a developing chart belong to the same six-element orbit under rotations through pi/3; the boundary tangent is parallel along the boundary. Each direction determines at most one minimizing segment, by uniqueness of the straight continuation in the regular part. A minimizing segment stays a positive distance from the finite cone set and, by a parallel strip of developed segments near it, supplies a locally affine length function with gradient of norm one. The distance equals the minimum of these functions in a sufficiently small neighborhood: otherwise take a sequence of minimizing paths with starting points tending to p; compactness gives a minimizing limit at p, and nearby paths in its cone-free parallel strip are the corresponding perpendicular segments. This proves local concavity. Every minimizing path between interior points avoids cone points except possible endpoints, and cannot touch the smooth geodesic boundary (a straight line in the local half-plane cannot arrive at and leave it from the interior). Thus f is concave along such paths, extended by continuity at singular endpoints. In particular its superlevels are totally convex and its strict superlevels below M are connected. Their complements are connected to the original boundary by the minimizing distance paths.

For precision about level sets, f is piecewise affine with finitely many pieces on this compact disk. Cover the regular part away from cone neighborhoods by finitely many flat neighborhoods as above and use the linear boundary collar. In a sufficiently small cone neighborhood subdivide into finitely many developed sectors of angle less than pi. The restriction of f to the interior of each sector is concave along straight segments by local concavity. The possible gradients lie in a fixed finite set of unit vectors in this development. For each realized gradient, the concavity inequality at two differentiability points with this gradient forces the same affine intercept. Therefore the function is a minimum of finitely many affine supporting functions on the sector, extending continuously to its boundary and apex. A finite refinement gives a finite PL decomposition on D. No full-dimensional piece is constant. For t strictly between 0 and M outside its finite exceptional vertex levels, D_t={f>=t} is a disk with polygonal locally convex boundary: its interior is connected by concavity, its complement is connected by distance paths, and its level boundary is a regular PL one-manifold. Let L(t) be the boundary length and k(t) the number of cone points strictly inside. Inward parallel motion of each straight edge at unit speed gives, between exceptional levels,
```
L'(t)=-2 sum_j cot(alpha_j/2)
     =-2 sum_j tan(eta_j/2) <= -sum_j eta_j
     =-2pi+k(t)pi/3,
```
where alpha_j is its interior angle, eta_j=pi-alpha_j>=0, and the last equality is Gauss-Bonnet. The formula is obtained by intersecting the two inward-displaced edge lines at each vertex; zero turns contribute zero. Perimeter cannot jump upward at an exceptional level. Indeed the only positive-length possible discontinuities come from edges on which f is constant: if one side has f larger and the other smaller, the edge length is counted once in both one-sided limits; if both sides have f smaller it disappears; both sides larger is a local valley forbidden by regular concavity. Isolated vertices, including cones, contribute no length. Thus L(t)<=L. For t>t0, at most five cones remain and L'(t)<=-pi/3. Integrating proves M-t0<=3L/pi.

Before t0 every regular level contains all six cones and has zero total exterior turn, hence has no corners. Distinct active distance gradients at a regular point below t0 would give a corner of nearby levels, unless opposite normals give a local maximum. The latter is impossible below M by concavity along a minimizing path to a maximum. Equivalently, two distinct active unit-gradient planes with a nonopposite pair of extreme normals produce a genuine polygon corner for nearby levels. So every point with f<t0 has a unique nearest boundary segment. The boundary normal flow has no focal points in the flat regular part. It cannot stop being minimizing before t0: at a first such endpoint the minimizing segment is unique and persists as the same locally affine branch. Therefore the flow gives the claimed embedded cylinder up to t0. The remaining disk at t=max(0,t0-L) has perimeter L, every point can follow a distance path to its boundary with length at most M-t, and its area is the integral of the level lengths (coarea since |grad f|=1 a.e.). This proves all residual estimates, including the intrinsic diameter by joining two boundary feet along the shorter boundary arc. QED.

## 2. Cylinder approximation, including the hexagonal metric

The [upper tail proof](diameter-moments-agent70.md) shows that a sphere of area A0 and sufficiently large Euclidean diameter d contains an embedded flat cylinder with circumference L<=250 A0/d. Its central geodesic cuts the sphere into disks, each with six deficits. Apply the lemma to both sides of that geodesic. Joining their retained normal collars yields a cylinder of circumference L and height T=A0/L+O(L), and two caps each of area O(L^2) and intrinsic Euclidean diameter O(L). All constants are uniform. No compactness of the entire noncompact cone moduli space is assumed here.

Let e_parallel be the unit cylinder period direction, e_perp its perpendicular. Put
```
c(phi)=inf_{a real} H(a e_parallel+e_perp)=1/H*(e_perp),
```
where H* is the dual norm. The infimum is attained since H is a norm. Extend the cylinder axial coordinate s in [0,T] constantly over each cap. Every path has H-length at least c(phi) times its axial change: the bound follows in the cylinder from the definition of c and in caps from ds=0. Conversely one may follow the constant-slope optimal vector across the required axial distance, modulo the cylinder period, then correct the horizontal coordinate by an arc of Euclidean length <=L/2. Connecting cap points to their boundary costs O(L), since H is uniformly equivalent to the Euclidean norm. Consequently for all points
```
c(phi)|s(x)-s(y)| <= d_H(x,y) <= c(phi)|s(x)-s(y)|+C L,
W=A0 c(phi)/L+O(L).
```
These estimates include cap endpoints. After dividing distances by W, the correspondence x -> s(x)/T has distortion O(L^2). The area pushforward is uniform Lebesgue on the cylinder portion (mass 1-O(L^2)) plus cap endpoint atoms of total mass O(L^2). By the correspondence/coupling bound, measured GHP distance to the Lebesgue unit interval is O(L^2). On W>R, d>=c W by norm comparability; the initial geometric lemma ensures L=O(1/R). This yields the deterministic conditional error.

## 3. Identifying the entire short-null cusp

Use E=Z[zeta], zeta=exp(i pi/3), theta=1+zeta, delta=1-zeta, A0=sqrt(3)/2. The lattice Lambda has Hermitian h (conjugate-linear first) with diagonal -3, upper neighbor theta and lower conjugate theta, Q=h(v,v)/3. In these cumulative star-period coordinates take the primitive null e=(-1+zeta,-1+2zeta,2zeta,1+zeta,1,0,0,0,0,0), h(e,v)=theta x6. The coordinate beta=x6 equals the translation period of the six-defect loop up to a unit; thus its magnitude is exactly the circumference when the loop is geometric. These identities are established in the accepted diameter-tail proof; the six-defect star marking puts the far cap's arms consecutively first.

We need the converse for small |beta| on the continuous positive unit shell, not just for explicitly constructed cap families. In any sphere with twelve distinct defects choose shortest arcs from one cone to the other eleven. They are simple and do not cross in their interiors: at a regular intersection the two prefixes have equal length, and splicing either prefix to either suffix gives another minimizing path, which must be straight there. Uniqueness of flat continuation then forces the arcs to agree back to the base and until their endpoints, impossible for distinct target cones since an intermediate positive cone cannot lie on a shortest path. Thus these arcs form a geodesic star, giving some monodromy representative v' with cumulative developed displacements bounded by 11d, where d is the Euclidean diameter. For any primitive null e' in this representative's lattice, diagonalize h over C to signature (1,9). Since h(v',v')=3, the reverse Cauchy inequality gives
```
|h(e',v')| >= |e'_0| (|v'_0|-||v'_-||)
           = 3 |e'_0|/(|v'_0|+||v'_-||) >= c/d.
```
The last lower bound uses discreteness of the fixed lattice and |e'_0|=||e'_-|| (nonzero null), together with the coordinate bound. Hence in the original marking |beta|>=c'/d. For |beta| sufficiently small the geometric large-diameter lemma supplies an actual cylinder of length L'<=C/d<=C'|beta|. Its primitive null e'' is a monodromy translate of e with |h(e'',v)|=sqrt(3)L'.

For any two isotropic vectors, decomposition relative to the positive vector v with h(v,v)=3 gives
```
|h(e,e'')| <= 2|h(e,v)| |h(e'',v)|/3 <= 2|beta| L'.
```
For small beta this is strictly less than the minimum nonzero magnitude sqrt(3) of a pairing in theta E, so the pairing vanishes. In signature (1,9) two orthogonal isotropic vectors are proportional; primitive integral vectors on the same E-line differ by an E-unit (E is a PID). Thus L'=|beta|, and their periods have the same direction modulo pi/3, with reflection harmless to the norm. This proves exact geometric interpretation of the small fixed-null region. Conversely every sufficiently large W belongs to this region in some marking. The same pairing estimate shows that two representatives in |beta|<epsilon of a single orbit can only be identified by the cusp stabilizer: the two primitive isotropic vectors have pairing at most 2epsilon^2<sqrt(3). This handles possible other arithmetic cusp classes without assuming a cusp classification. The distinct-cone locus has full continuous measure.

## 4. Cusp coordinates and exact coarea normalization

Let f0 be the sixth coordinate unit vector and f=f0+e. Then e,f are null and h(e,f)=theta. Because every pairing is in theta E, the lattice splits integrally as Ee+Ef+K, K negative definite of Eisenstein rank eight, with
```
v=u e+beta f+z, z in K,
Q(v)=ell(u/beta)|beta|^2 - q(z),
ell(a)=(2/3)Re(conj(a) theta), q(z)=-h(z,z)/3.
```
Indeed orthogonal projection coefficients onto e and f are integral by the pairing divisibility. Put w=z/beta, a=u/beta=s+t delta, where s,t are real; ell(a)=s. On Q=1, s=q(w)+|beta|^-2. The integral basis has covolume A0^10 in complex-coordinate Lebesgue, and the real change (u,z)=(beta a,beta w) contributes |beta|^18. The map (s,t)->a has Jacobian A0. Integration against delta(Q-1) contributes |beta|^-2. Consequently the shell measure is
```
dmu = A0^-9 r^16 d^2 beta d^16 w dt, r=|beta|.
```
The unipotent maps T_k (k in K) shift w by k and change t by a real shear; the central transformation f->f+delta e sends t->t+1. These preserve Lebesgue, so a fundamental w-cell of volume A0^8 and t interval of length one suffice, with twisted side identifications. The full cusp stabilizer modulo these maps is exactly units(E) times U(K). To see this, e maps to alpha e for a unit alpha, the induced negative-definite quotient action is unitary, and all such pairs lift by e,f->alpha e,alpha f, z->Az. In the kernel, e fixed and quotient action identity imply f->f+a e+k, z->z+b(z)e. Orthogonality uniquely determines b and nullness gives ell(a)=q(k). For integral a this means a=q(k)+m delta. Hence the kernel is generated by the stated shears and central translation. On the full-measure generic locus these finite residual identifications divide volume by 6|U(K)|. The area-one total shell mass is A zeta(10), A=809/(2^15 3^13 25), in the verified main theorem. After integrating w,t the normalized density for cusp-invariant functions of r and phase is therefore
```
dnu = r^17 dr dphi / [6 A0 |U(K)| A zeta(10)],   0<=phi<2pi.
```
The phase range is full and the factor 6 already accounts for unit rotations; do not divide twice. For observables involving caps we retain w,t before integration; the uniform error of section 2 is independent of them.

## 5. The transverse group order

Write v_j for the original coordinate basis (j=1,...,10). Orthogonality to e forces x6=0. Then h(f,x)=conj(theta) x5+theta x7=0 forces x5=-zeta x7. A basis of K is v1,...,v4,v7-zeta e,v8,v9,v10. Restriction of -h to it is the direct sum of two identical rank-four chains with diagonal +3, upper neighbor -theta. (Subtracting multiples of e does not change pairings with vectors having x6=0.) In integer coordinates of each chain the real Gram B=(2/3)Re(-h) is the explicit 8 by 8 matrix in the reproducer, determinant 1; q(x)=x^T B x/2. Its inverse diagonal is (2,2,4,4,4,4,2,2), and positive definiteness gives by Cauchy-Schwarz |x_i|<=sqrt(2(B^-1)_ii)<3 for every norm-one root. The universal box bound and positive definiteness are also proved by Lean, without relying on the census.

The exact finite enumeration [cusp_group113.py](../sims/cusp_group113.py) checks all 5^8 vectors, finds 240 roots, and counts all ordered root quadruples with precisely the given Hermitian Gram. For each of the 240 first roots there are 648 completions, totaling 155520. Each quadruple determines an E-linear isometry because its real matrix has det^2=1 by preservation of B, hence is invertible integrally. Conversely every isometry gives such a quadruple. In the direct sum every norm-one root lies entirely in one summand. The graph on roots connecting nonorthogonal ones has exactly two connected components: standard chain basis vectors are connected inside each summand, and any nonzero root has nonzero pairing with at least one of those basis vectors. An isometry must permute the two components and their spans, so |U(K)|=2*155520^2=48372940800. This is a complete finite integer computation, not a fully kernel-enumerated group count. The independent [Lean file](../sims/FullereneCusp113.lean) certifies the Gram/inverse identities, SOS positivity, universal box bound, and exact rational simplification with 15 standard-only axiom reports. The full group-count loop is Python, and the analytic/geometry arguments are prose.

## 6. Integration

The H-unit ball has six vertices of Euclidean length 1/2, in the triangular lattice directions. For an axial covector making signed angle psi in [-pi/6,pi/6] to the nearest vertex, H* = (1/2)cos psi, so c=2 sec psi. Rotation of the period direction by pi/2 and the unit factor delta change neither the full angular integral nor its measure. Hence
```
I=int_0^{2pi} c(phi)^18 dphi
 =12*2^18 int_0^{pi/6} sec(psi)^18 dpsi
 =12*2^18/sqrt(3) * sum_{j=0}^8 binom(8,j)/(3^j(2j+1)).
```
The last equality uses tangent substitution and the binomial theorem.

In the entire region W>R for large R we have r=O(1/R). Rescale r=x/R in the cusp density. By the uniform approximation W=A0 c(phi)/r+O(r), the indicator tends for a.e. (x,phi) to 1{x<A0 c(phi)}, uniformly in all other cusp coordinates away from its boundary. Dominated convergence on bounded x gives
```
C_D=lim R^18 P(W>R)
   =A0^17 I/[108 |U(K)| A zeta(10)]
   =280166400/[1966679 zeta(10)].
```
The same integral with W/R>t (t>=1) gives t^-18 and conditional direction weighted by c(phi)^18/I relative to dphi. Hence the Pareto excess and cylinder direction are asymptotically independent (direction read modulo lattice symmetries). Combined with section 2 this proves conditional interval collapse.

For Y, on the cylinder both sampled points have independent uniform axial coordinates conditional on being in the cylinder; this has probability 1-O(r^2). Their distance is c(phi)T|U-V|+O(r), with U,V independent U[0,1]. Since Y<=W, the same bounded x region and dominated convergence apply. The radial threshold is now A0 c(phi)|U-V| and the negligible cap probability contributes zero to the rescaled limit. Thus C_Y=C_D E|U-V|^18=C_D*2/(19*20)=C_D/190, giving the second stated rational constant. QED.

## Reproduction and status

```
python3 sims/cusp_group113.py
lean --error=hasSorry sims/FullereneCusp113.lean
```
Run from this problem directory. Lean 4.36.0-rc2: all 15 printed declarations PASS, only propext, Classical.choice, Quot.sound or no axioms; exact root group enumeration in Python. Original theorem remains internally verified via two independent reviews; no new count for these companions. The cusp-tail constants, uniform cap lemma, and conditional measured interval theorem require independent mathematical review. In particular the continuum proof does not by itself establish the same sharp equivalent in a growing finite-level window. Next direction: derive the exact arithmetic finite-shell cusp count and prove its singular-series cancellation uniformly in that window.
